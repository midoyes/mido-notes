import 'dart:ffi';

import 'package:ffi/ffi.dart';

/// Windows：提醒時間到時，用系統函式叫醒視窗（還原最小化、拉到最前面、工作列閃爍）並發出提示音。
class WinAlert {
  static DynamicLibrary? _lib;

  static DynamicLibrary get _u => _lib ??= DynamicLibrary.open('user32.dll');

  static int _findWindow() {
    final f = _u.lookupFunction<IntPtr Function(Pointer<Utf16>, Pointer<Utf16>),
        int Function(Pointer<Utf16>, Pointer<Utf16>)>('FindWindowW');
    final cls = 'FLUTTER_RUNNER_WIN32_WINDOW'.toNativeUtf16();
    try {
      return f(cls, nullptr);
    } finally {
      calloc.free(cls);
    }
  }

  /// 還原並置前視窗，工作列閃爍。
  static void raise() {
    try {
      final h = _findWindow();
      if (h == 0) return;
      final isIconic = _u.lookupFunction<Int32 Function(IntPtr), int Function(int)>('IsIconic');
      final showWindow =
          _u.lookupFunction<Int32 Function(IntPtr, Int32), int Function(int, int)>('ShowWindow');
      final setFg = _u.lookupFunction<Int32 Function(IntPtr), int Function(int)>('SetForegroundWindow');
      final flash =
          _u.lookupFunction<Int32 Function(IntPtr, Int32), int Function(int, int)>('FlashWindow');
      showWindow(h, isIconic(h) != 0 ? 9 : 5); // SW_RESTORE / SW_SHOW
      if (setFg(h) == 0) flash(h, 1);
    } catch (_) {}
  }

  /// 系統提示音（MB_ICONEXCLAMATION）。
  static void beep() {
    try {
      final f = _u.lookupFunction<Int32 Function(Uint32), int Function(int)>('MessageBeep');
      f(0x30);
    } catch (_) {}
  }
}
