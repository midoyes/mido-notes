import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import '../i18n.dart';

/// 內文圖片：筆記內文（Markdown）裡用一行 `![圖片](mido-img:<代號>@寬x高)` 表示，
/// 圖片本身和一般附件一樣加密存放、記在筆記的 imageIds，所以備份、同步、刪除都沿用原本機制。
/// 編輯時，內文裡每張圖片用「一個」特殊字元（U+FFFC）佔位，編輯框把它畫成圖片。
const String kInlineChar = '￼';

final RegExp kInlineMarker = RegExp(
  r'!\[[^\]\n]*\]\(mido-img:([0-9a-fA-F-]{8,64})(?:@(\d{1,5})x(\d{1,5})(?:#(\d{1,3}))?)?\)',
);

class InlineImg {
  InlineImg(this.id, this.w, this.h, [this.pct = 60]) : pf = pct.toDouble();

  final String id;
  final int w;
  final int h;

  /// 顯示寬度占可用寬度的百分比（10～100），可以用拖曳調整。
  int pct;

  /// 拖曳調整時的精確值（避免每次移動不到 1% 被四捨五入掉）。
  double pf;

  String get marker => '![圖片](mido-img:$id@${w}x$h#$pct)';
}

int countInline(String s) {
  var n = 0;
  for (var i = 0; i < s.length; i++) {
    if (s.codeUnitAt(i) == 0xFFFC) n++;
  }
  return n;
}

/// 內文裡用到的圖片代號。
Set<String> inlineIdsOf(String body) =>
    {for (final m in kInlineMarker.allMatches(body)) m.group(1)!};

/// 把內文圖片標記換成「[圖片]」，用在首頁卡片預覽、搜尋、匯出純文字。
String bodyPlain(String body) =>
    body.contains('mido-img:') ? body.replaceAll(kInlineMarker, tr('[圖片]')) : body;

/// 複製筆記時，內文裡的圖片代號要換成新複製出來的代號。
String remapInlineIds(String body, Map<String, String> map) {
  if (!body.contains('mido-img:')) return body;
  return body.replaceAllMapped(kInlineMarker, (m) {
    final id = m.group(1)!;
    final n = map[id];
    if (n == null) return '';
    final w = m.group(2);
    final h = m.group(3);
    final pc = m.group(4);
    return '![圖片](mido-img:$n${w != null && h != null ? '@${w}x$h' : ''}${pc != null ? '#$pc' : ''})';
  });
}

/// 圖片太大就縮小（最長邊 [maxSide]），並回傳最後的寬高。
Future<({Uint8List bytes, int w, int h})> prepareInlineImage(
  Uint8List bytes, {
  int maxSide = 1920,
}) async {
  var codec = await ui.instantiateImageCodec(bytes);
  var frame = await codec.getNextFrame();
  var img = frame.image;
  final w = img.width;
  final h = img.height;
  if (math.max(w, h) <= maxSide && bytes.length <= 6 * 1024 * 1024) {
    img.dispose();
    codec.dispose();
    return (bytes: bytes, w: w, h: h);
  }
  img.dispose();
  codec.dispose();
  final scale = maxSide / math.max(w, h);
  final tw = math.max(1, (w * math.min(scale, 1.0)).round());
  final th = math.max(1, (h * math.min(scale, 1.0)).round());
  codec = await ui.instantiateImageCodec(bytes, targetWidth: tw, targetHeight: th);
  frame = await codec.getNextFrame();
  img = frame.image;
  final bd = await img.toByteData(format: ui.ImageByteFormat.png);
  final rw = img.width;
  final rh = img.height;
  img.dispose();
  codec.dispose();
  if (bd == null) return (bytes: bytes, w: w, h: h);
  return (bytes: bd.buffer.asUint8List(), w: rw, h: rh);
}
