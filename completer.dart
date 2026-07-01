import 'dart:async';

void main() {
  Completer<int> completer = Completer<int>();

  // 监听 Future 完成
  completer.future
      .then((value) {
        print("Future 完成，结果: $value");
      })
      .catchError((error) {
        print("Future 报错: $error");
      });

  // 模拟异步操作完成后调用
  Future.delayed(Duration(seconds: 5), () {
    completer.complete(42);
  });
}
