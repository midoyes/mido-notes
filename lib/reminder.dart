import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_state.dart';
import 'data/models.dart';
import 'data/vault_store.dart';
import 'i18n.dart';
import 'win_alert.dart';
import 'ui/common.dart';
import 'ui/editor_screen.dart';

/// 讓提醒對話框能在任何畫面上跳出來。
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// 記事提醒：App 開著而且已解鎖時，每隔一小段時間檢查有沒有到期的提醒，
/// 到了就響鈴並跳出對話框（只顯示標題，點「開啟」才看內容）。
/// 鎖定中的提醒會在下次解鎖時補上。
class ReminderService with WidgetsBindingObserver {
  static const MethodChannel _alert = MethodChannel('mido_notes/alert');

  Timer? _timer;
  bool _showing = false;
  DateTime _lastRing = DateTime.fromMillisecondsSinceEpoch(0);
  VaultStatus? _prev;
  Timer? _syncTimer;
  bool _nativeOn = false; // Android：系統通知可用（響鈴交給系統通知）
  bool _askedExact = false;
  // Windows：鎖定時看不到記事，所以解鎖期間先記下「提醒時間＋標題」（只放記憶體），
  // 鎖定後時間到仍能響鈴、叫醒視窗。
  List<({String id, DateTime at, String title})> _cache = const [];
  final Set<String> _lockedAlerted = <String>{};

  void init() {
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(const Duration(seconds: 15), (_) => check());
    vault.addListener(_onVault);
    _prev = vault.status;
  }

  void _onVault() {
    final st = vault.status;
    final becameUnlocked = st == VaultStatus.unlocked && _prev != VaultStatus.unlocked;
    _prev = st;
    if (becameUnlocked) {
      Future<void>.delayed(const Duration(milliseconds: 800), check);
    }
    // 只在已解鎖時更新排程（鎖定時看不到記事，不能把排程清空）
    if (st == VaultStatus.unlocked) scheduleNative();
  }

  /// Android：把所有尚未處理的提醒（只含標題）交給系統鬧鐘排程，
  /// App 關閉或螢幕鎖定時也會跳出通知並響鈴。
  void scheduleNative() {
    _refreshCache();
    if (!Platform.isAndroid) return;
    _syncTimer?.cancel();
    _syncTimer = Timer(const Duration(seconds: 2), _pushNative);
  }

  void _refreshCache() {
    if (vault.status != VaultStatus.unlocked) return;
    _cache = [
      for (final n in vault.notes)
        if (!n.isTrashed && n.remindActive) (id: n.id, at: n.remindAt!, title: n.displayTitle),
    ];
    final keys = _cache.map((e) => '${e.id}@${e.at.millisecondsSinceEpoch}').toSet();
    _lockedAlerted.removeWhere((k) => !keys.contains(k));
  }

  Future<void> _pushNative() async {
    if (vault.status != VaultStatus.unlocked) return;
    try {
      _nativeOn = await _alert.invokeMethod<bool>('notificationsEnabled') ?? false;
      final items = <Map<String, Object>>[];
      for (final n in vault.notes) {
        if (n.isTrashed || !n.remindActive) continue;
        items.add({
          'id': n.id.hashCode & 0x7fffffff,
          'at': n.remindAt!.millisecondsSinceEpoch,
          'title': n.displayTitle,
        });
      }
      await _alert.invokeMethod<void>('schedule', {'items': jsonEncode(items)});
    } catch (_) {}
  }

  /// 設定提醒後呼叫：要求通知權限，並（只問一次）引導開啟「鬧鐘與提醒」讓時間更準。
  Future<void> ensureNativePermission(BuildContext context) async {
    if (!Platform.isAndroid) return;
    try {
      await _alert.invokeMethod<void>('requestNotificationPermission');
      final exact = await _alert.invokeMethod<bool>('canScheduleExact') ?? true;
      if (!exact && !_askedExact && context.mounted) {
        _askedExact = true;
        final go = await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            title: Text(tr('讓提醒更準時')),
            content: Text(tr('開啟「鬧鐘與提醒」權限後，提醒會在設定的時間準時響起；沒開也能提醒，但可能延遲幾分鐘。')),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: Text(tr('略過'))),
              FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(tr('前往設定'))),
            ],
          ),
        );
        if (go == true) await _alert.invokeMethod<void>('openExactAlarmSettings');
      }
    } catch (_) {}
    scheduleNative();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) check();
  }

  static bool isDue(Note n, DateTime now) =>
      !n.isTrashed && n.remindActive && !n.remindAt!.isAfter(now);

  Future<void> _ring({bool first = false}) async {
    _lastRing = DateTime.now();
    try {
      if (Platform.isAndroid) {
        // 第一次響鈴已由系統通知負責，避免同時響兩次
        if (first && _nativeOn) return;
        await _alert.invokeMethod<void>('ring');
      } else {
        for (var i = 0; i < 3; i++) {
          WinAlert.beep();
          await SystemSound.play(SystemSoundType.alert);
          await Future<void>.delayed(const Duration(milliseconds: 600));
        }
      }
    } catch (_) {}
  }

  Future<void> _checkLocked(DateTime now) async {
    if (!Platform.isWindows || _showing) return;
    final due = _cache
        .where((e) => !e.at.isAfter(now) && !_lockedAlerted.contains('${e.id}@${e.at.millisecondsSinceEpoch}'))
        .toList();
    if (due.isEmpty) return;
    for (final e in due) {
      _lockedAlerted.add('${e.id}@${e.at.millisecondsSinceEpoch}');
    }
    due.sort((a, b) => a.at.compareTo(b.at));
    WinAlert.raise();
    unawaited(_ring());
    final ctx = navigatorKey.currentContext;
    if (ctx == null) return;
    _showing = true;
    try {
      await showDialog<void>(
        context: ctx,
        builder: (c) => AlertDialog(
          icon: const Icon(Icons.alarm),
          title: Text(tr('記事提醒')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final e in due)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(e.title, style: Theme.of(c).textTheme.titleMedium),
                ),
              const SizedBox(height: 8),
              Text(tr('解鎖後可開啟記事或標示完成。')),
            ],
          ),
          actions: [TextButton(onPressed: () => Navigator.pop(c), child: Text(tr('知道了')))],
        ),
      );
    } finally {
      _showing = false;
    }
  }

  Future<void> check() async {
    final t = DateTime.now();
    if (vault.status != VaultStatus.unlocked) {
      await _checkLocked(t);
      return;
    }
    _refreshCache();
    final now = t;
    if (_showing) {
      // 還沒處理：每分鐘再響一次
      if (now.difference(_lastRing).inSeconds >= 60) unawaited(_ring());
      return;
    }
    final due = vault.notes.where((n) => isDue(n, now)).toList();
    if (due.isEmpty) return;
    final ctx = navigatorKey.currentContext;
    if (ctx == null) return;
    due.sort((a, b) => a.remindAt!.compareTo(b.remindAt!));
    _showing = true;
    if (Platform.isWindows) WinAlert.raise();
    unawaited(_ring(first: true));
    try {
      await showDialog<void>(
        context: ctx,
        barrierDismissible: false,
        builder: (_) => const _ReminderDialog(),
      );
    } finally {
      _showing = false;
    }
  }

  /// 「開啟」：這次提醒視為已處理，並打開那則記事（鎖定的要先輸入鎖定密碼）。
  static Future<void> openNote(String id) async {
    final n = vault.byId(id);
    final ctx = navigatorKey.currentContext;
    if (n == null || ctx == null) return;
    vault.completeReminder(id);
    if (!await ensureNoteAccess(ctx, n)) return;
    navigatorKey.currentState?.push(
      MaterialPageRoute<void>(builder: (_) => EditorScreen(noteId: id)),
    );
  }
}

final ReminderService reminderService = ReminderService();

class _ReminderDialog extends StatefulWidget {
  const _ReminderDialog();

  @override
  State<_ReminderDialog> createState() => _ReminderDialogState();
}

class _ReminderDialogState extends State<_ReminderDialog> {
  static const Duration _snooze = Duration(minutes: 10);

  List<Note> _due() {
    final now = DateTime.now();
    final l = vault.notes.where((n) => ReminderService.isDue(n, now)).toList();
    l.sort((a, b) => a.remindAt!.compareTo(b.remindAt!));
    return l;
  }

  @override
  Widget build(BuildContext context) {
    final due = _due();
    if (due.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) Navigator.of(context).pop();
      });
    }
    final tt = Theme.of(context).textTheme;
    return AlertDialog(
      icon: const Icon(Icons.alarm),
      title: Text(tr('記事提醒')),
      content: SizedBox(
        width: 420,
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final n in due)
              Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n.displayTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      Text(fmtDate(n.remindAt!, full: true), style: tt.labelSmall),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              ReminderService.openNote(n.id);
                            },
                            child: Text(tr('開啟')),
                          ),
                          TextButton(
                            onPressed: () {
                              vault.snoozeReminder(n.id, _snooze);
                              setState(() {});
                            },
                            child: Text(tr('10 分鐘後再提醒')),
                          ),
                          FilledButton.tonal(
                            onPressed: () {
                              vault.completeReminder(n.id);
                              setState(() {});
                            },
                            child: Text(tr('完成')),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
      actions: [
        if (due.length > 1)
          TextButton(
            onPressed: () {
              for (final n in due) {
                vault.completeReminder(n.id);
              }
              setState(() {});
            },
            child: Text(tr('全部完成')),
          ),
        TextButton(
          onPressed: () {
            for (final n in due) {
              vault.snoozeReminder(n.id, _snooze);
            }
            setState(() {});
          },
          child: Text(tr('全部稍後')),
        ),
      ],
    );
  }
}
