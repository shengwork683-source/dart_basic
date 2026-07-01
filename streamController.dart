import 'dart:async';

// void main() async {
//   // 建立 controller
//   final controller = StreamController<List<int>>();

//   print("開始監聽 stream");

//   // 監聽 stream
//   controller.stream.listen((data) {
//     print("收到原始 bytes: $data");

//     // bytes -> String
//     final text = String.fromCharCodes(data);

//     print("轉成字串: $text");
//   });

//   // 模擬封包進來
//   controller.add([72, 101, 108, 108, 111]);

//   await Future.delayed(Duration(seconds: 1));

//   controller.add([66, 77, 87]);

//   await Future.delayed(Duration(seconds: 1));

//   // 關閉 stream
//   await controller.close();

//   print("stream 已關閉");
// }

// void main() async {
//   final controller = StreamController<String>.broadcast();

//   // 2秒後送資料進 stream
//   Future.delayed(Duration(seconds: 1), () {
//     print("add: Hello");
//     controller.add("Hello");
//   });

//   Future.delayed(Duration(seconds: 2), () {
//     print("add: Hello2");
//     controller.add("Hello2");
//   });
//   print("等待第一筆資料...");

//   final result = await controller.stream.first;
//   print("收到: $result");

//   final result2 = await controller.stream.first;
//   print("收到: $result2");

//   await controller.close();
// }

void main() async {
  final controller = StreamController<String>.broadcast();

  Future.delayed(Duration(seconds: 1), () {
    controller.add("新資料");
  });

  print("等待資料");

  final result = await controller.stream.first;

  print(result);
}
