import 'dart:async';

void main() {
  // 類似於js setTimeOut
  Timer t = Timer(Duration(seconds: 2), () {
    print("2秒後計時器callback被觸發");
  });

  t.cancel(); // 如callback沒有先跑進去則可以取消計時器

  completerTest().then((res) => print("res:$res"));
}

Future<String?> completerTest() async {
  final completer = Completer<String?>();

  print("開始等待...");

  Timer(Duration(seconds: 5), () {
    if (!completer.isCompleted) {
      completer.complete("ok");
    }
  });

  return completer.future.timeout(
    Duration(seconds: 3),

    onTimeout: () {
      print("timeout!");

      // 確保 future 完成
      if (!completer.isCompleted) {
        completer.complete("bcd");
      }

      return "abc"; // ! 這邊retrun才是真的給外部= =
    },
  );
}
