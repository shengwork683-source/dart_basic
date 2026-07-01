import 'dart:async';

void main() async {
  print("start");

  final completer = Completer<String>();

  // 模擬 action()
  Future<String> action() async {
    print("action begin");

    await Future.delayed(Duration(seconds: 2));

    print("action done");

    return "VIN_OK";
  }

  // 不寫 await
  completer.complete(action());

  print("waiting result...");

  final result = await completer.future;

  print("result: $result");
}
