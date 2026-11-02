import 'package:flutter/material.dart';
import 'package:lunar/lunar.dart' show Lunar;

import '../app_state.dart';
import '../i18n.dart';

/// 農曆／節氣／節日小字（只在繁體中文介面顯示）。
class DayInfo {
  const DayInfo(this.text, this.kind);

  final String text;

  /// 0 = 一般農曆日、1 = 節氣、2 = 節日（藍色）
  final int kind;
}

const Map<String, String> _term = {
  '惊蛰': '驚蟄', '谷雨': '穀雨', '小满': '小滿', '芒种': '芒種', '处暑': '處暑',
};

String _lunarMonth(Lunar l) {
  final leap = l.getMonth() < 0;
  final m = l.getMonthInChinese().replaceAll('闰', '');
  String name;
  if (m == '正') {
    name = '正月';
  } else if (m == '腊') {
    name = '臘月';
  } else if (m == '冬') {
    name = '冬月';
  } else {
    name = '$m月';
  }
  return leap ? '閏$name' : name;
}

DayInfo dayInfo(DateTime d) {
  final l = Lunar.fromDate(DateTime(d.year, d.month, d.day, 12));
  final lm = l.getMonth();
  final ld = l.getDay();
  // 國曆節日
  const solar = <int, String>{
    101: '元旦', 214: '情人節', 228: '和平紀念日', 404: '兒童節', 501: '勞動節',
    928: '教師節', 1010: '國慶日', 1224: '平安夜', 1225: '聖誕節',
  };
  final s = solar[d.month * 100 + d.day];
  // 農曆節日
  String? f;
  if (lm == 1 && ld == 1) {
    f = '春節';
  } else if (lm == 1 && ld == 15) {
    f = '元宵節';
  } else if (lm == 5 && ld == 5) {
    f = '端午節';
  } else if (lm == 7 && ld == 7) {
    f = '七夕';
  } else if (lm == 8 && ld == 15) {
    f = '中秋節';
  } else if (lm == 9 && ld == 9) {
    f = '重陽節';
  } else if (lm == 12) {
    final next = Lunar.fromDate(DateTime(d.year, d.month, d.day, 12).add(const Duration(days: 1)));
    if (next.getMonth() == 1 && next.getDay() == 1) f = '除夕';
  }
  final fest = f ?? s;
  if (fest != null) return DayInfo(fest, 2);
  var jq = l.getJieQi();
  if (jq.isNotEmpty) return DayInfo(_term[jq] ?? jq, 1);
  if (ld == 1) return DayInfo(_lunarMonth(l), 0);
  return DayInfo(l.getDayInChinese(), 0);
}

/// 月曆式選日期（含農曆、節氣、節日；已有提醒的日子會有小圓點）。
Future<DateTime?> pickCalendarDate(
  BuildContext context, {
  required DateTime initial,
  required DateTime first,
  required DateTime last,
}) {
  return showDialog<DateTime>(
    context: context,
    builder: (_) => _CalendarDialog(initial: initial, first: first, last: last),
  );
}

class _CalendarDialog extends StatefulWidget {
  const _CalendarDialog({required this.initial, required this.first, required this.last});

  final DateTime initial;
  final DateTime first;
  final DateTime last;

  @override
  State<_CalendarDialog> createState() => _CalendarDialogState();
}

class _CalendarDialogState extends State<_CalendarDialog> {
  late DateTime _month = DateTime(widget.initial.year, widget.initial.month);
  late DateTime _sel = DateTime(widget.initial.year, widget.initial.month, widget.initial.day);
  late final Map<int, int> _marks = _buildMarks();

  static int _key(DateTime d) => d.year * 10000 + d.month * 100 + d.day;

  Map<int, int> _buildMarks() {
    final m = <int, int>{};
    for (final n in vault.notes) {
      if (n.isTrashed || !n.remindActive) continue;
      final k = _key(n.remindAt!);
      m[k] = (m[k] ?? 0) + 1;
    }
    return m;
  }

  bool get _zh => uiLang != 'en';

  bool _inRange(DateTime d) {
    final f = DateTime(widget.first.year, widget.first.month, widget.first.day);
    final l = DateTime(widget.last.year, widget.last.month, widget.last.day);
    return !d.isBefore(f) && !d.isAfter(l);
  }

  void _go(int delta) {
    final m = DateTime(_month.year, _month.month + delta);
    final f = DateTime(widget.first.year, widget.first.month);
    final l = DateTime(widget.last.year, widget.last.month);
    if (m.isBefore(f) || m.isAfter(l)) return;
    setState(() => _month = m);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final today = DateTime.now();
    final lead = DateTime(_month.year, _month.month, 1).weekday - 1; // 週一為每週第一天
    final days = DateTime(_month.year, _month.month + 1, 0).day;
    final rows = ((lead + days) / 7).ceil();
    final weekdays = [
      tr('週一'), tr('週二'), tr('週三'), tr('週四'), tr('週五'), tr('週六'), tr('週日'),
    ];
    final selInfo = _zh ? dayInfo(_sel) : null;
    final selLunar = _zh ? Lunar.fromDate(DateTime(_sel.year, _sel.month, _sel.day, 12)) : null;
    const blue = Color(0xFF1E6FD9);

    Widget cell(int index) {
      final dayNum = index - lead + 1;
      if (dayNum < 1 || dayNum > days) return const SizedBox.shrink();
      final d = DateTime(_month.year, _month.month, dayNum);
      final ok = _inRange(d);
      final isSel = d == _sel;
      final isToday = d.year == today.year && d.month == today.month && d.day == today.day;
      final weekend = d.weekday >= 6;
      final info = _zh ? dayInfo(d) : null;
      final marked = (_marks[_key(d)] ?? 0) > 0;
      Color numColor = weekend ? Colors.red : cs.onSurface;
      if (!ok) numColor = cs.onSurface.withOpacity(0.28);
      if (isSel) numColor = cs.onPrimary;
      Color subColor = cs.onSurfaceVariant;
      if (info != null) {
        if (info.kind == 2) subColor = blue;
        if (info.kind == 1) subColor = cs.tertiary;
      }
      if (!ok) subColor = subColor.withOpacity(0.35);
      if (isSel) subColor = cs.onPrimary;
      return InkWell(
        onTap: ok ? () => setState(() => _sel = d) : null,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          margin: const EdgeInsets.all(1.5),
          decoration: BoxDecoration(
            color: isSel ? cs.primary : null,
            borderRadius: BorderRadius.circular(8),
            border: isToday && !isSel ? Border.all(color: cs.primary, width: 1.4) : null,
          ),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$dayNum',
                      style: tt.titleSmall?.copyWith(color: numColor, fontWeight: FontWeight.w600),
                    ),
                    if (info != null)
                      Text(
                        info.text,
                        maxLines: 1,
                        overflow: TextOverflow.clip,
                        style: TextStyle(fontSize: 10, color: subColor, height: 1.1),
                      ),
                  ],
                ),
              ),
              if (marked)
                Positioned(
                  top: 3,
                  right: 4,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: isSel ? cs.onPrimary : Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    return AlertDialog(
      contentPadding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                IconButton(icon: const Icon(Icons.chevron_left), onPressed: () => _go(-1)),
                Expanded(
                  child: Center(
                    child: Text(
                      '${_month.year} / ${_month.month.toString().padLeft(2, '0')}',
                      style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                IconButton(icon: const Icon(Icons.chevron_right), onPressed: () => _go(1)),
              ],
            ),
            Row(
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: Center(
                      child: Text(
                        weekdays[i],
                        style: tt.labelMedium?.copyWith(
                          color: i >= 5 ? Colors.red : cs.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            for (var r = 0; r < rows; r++)
              SizedBox(
                height: 50,
                child: Row(
                  children: [
                    for (var c = 0; c < 7; c++) Expanded(child: cell(r * 7 + c)),
                  ],
                ),
              ),
            const SizedBox(height: 10),
            Text(
              '${_sel.year}/${_sel.month.toString().padLeft(2, '0')}/${_sel.day.toString().padLeft(2, '0')}'
              '${selLunar != null ? '　農曆${_lunarMonth(selLunar)}${selLunar.getDayInChinese()}' : ''}'
              '${selInfo != null && selInfo.kind != 0 ? '　${selInfo.text}' : ''}',
              style: tt.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(tr('取消'))),
        FilledButton(onPressed: () => Navigator.pop(context, _sel), child: Text(tr('確定'))),
      ],
    );
  }
}
