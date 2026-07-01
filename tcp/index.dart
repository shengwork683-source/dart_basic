import 'dart:convert';

void main() {
  // 模擬 TCP 分兩次收到資料
  final tcpChunks = [utf8.encode("HEL"), utf8.encode("LO\nBMW\n")];

  String buffer = "";

  for (final chunk in tcpChunks) {
    // bytes -> string
    final text = utf8.decode(chunk);

    print("收到 chunk: $text");

    // 累積進 buffer
    buffer += text;

    // 持續檢查是否有完整封包
    while (buffer.contains('\n')) {
      final index = buffer.indexOf('\n');

      // 取出一包
      final packet = buffer.substring(0, index);

      print("完整封包: $packet");

      // 移除已解析資料
      buffer = buffer.substring(index + 1);
    }
  }
}
