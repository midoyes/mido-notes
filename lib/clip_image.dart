import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';

import 'ocr.dart';

const MethodChannel _clip = MethodChannel('mido_notes/clip');

/// 讀取剪貼簿裡的圖片（Windows：截圖或複製的圖片；Android：從其他 App 複製的圖片）。
/// 沒有圖片回傳 null。
Future<Uint8List?> readClipboardImageAny() async {
  try {
    if (Platform.isWindows) return await readClipboardImage();
    if (Platform.isAndroid) {
      final r = await _clip.invokeMethod<Uint8List>('clipboardImage');
      if (r == null || r.isEmpty) return null;
      return r;
    }
  } catch (_) {}
  return null;
}

bool isImagePath(String path) {
  final p = path.toLowerCase();
  return p.endsWith('.png') ||
      p.endsWith('.jpg') ||
      p.endsWith('.jpeg') ||
      p.endsWith('.gif') ||
      p.endsWith('.webp') ||
      p.endsWith('.bmp');
}

/// 診斷用：剪貼簿目前放的是什麼（只給「沒有圖片」的提示用）。
Future<String> clipboardInfo() async {
  try {
    if (Platform.isAndroid) {
      return await _clip.invokeMethod<String>('clipboardInfo') ?? '';
    }
  } catch (_) {}
  return '';
}
