import 'dart:convert';
import 'dart:io';

void main() async {
  // 開 server
  final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 8080);

  print('Server started');

  // 監聽 client 連線
  server.listen((Socket client) {
    print('Client connected');

    client.listen((data) {
      final message = utf8.decode(data);

      print('Server received: $message');

      // 回傳資料給 client
      client.write('pong');
    });
  });

  // 自己連自己
  final socket = await Socket.connect('127.0.0.1', 8080);

  print('Client connected to server');

  // 接收 server 回覆
  socket.listen((data) {
    print('Client received: ${utf8.decode(data)}');
  });

  // 發送資料
  socket.write('ping');
}
