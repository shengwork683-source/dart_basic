import 'dart:async';

class QueueTester {
  // 這就是你代碼中的 _tail，起點是一個已完成的 Future
  Future<void> _tail = Future.value();

  // 簡化版的 runExclusive
  Future<String> runExclusive(String name, int seconds) {
    // 1. 建立號碼牌 (Completer)
    final completer = Completer<String>();

    print('[$name] 進來排隊了...');

    // 2. 串接隊伍
    _tail = _tail.then((_) async {
      // 3. 模擬任務執行
      print('[$name] 輪到我了，開始工作 (需耗時 $seconds 秒)...');
      await Future.delayed(Duration(seconds: seconds));

      String result = '這是 $name 的結果';

      // 4. 按下號碼牌，把結果交回去
      completer.complete(result);
      print('[$name] 工作完成！');
    });

    // 5. 立刻回傳號碼牌的 Future
    return completer.future;
  }
}

void main() async {
  final tester = QueueTester();

  print('--- 程式開始 ---');

  // 同時呼叫兩個任務，模擬 UI 連點
  // 任務 A 需要 3 秒，任務 B 需要 1 秒

  // 雖然 A 先呼叫，但我們不 await 它，立刻接著呼叫 B
  var futureA = tester.runExclusive('任務 A', 3);
  var futureB = tester.runExclusive('任務 B', 1);

  // 現在我們分別等待它們的結果
  // 你會發現：雖然 B 只需要 1 秒，但它會等 A 的 3 秒跑完後才開始！

  futureA.then((res) => print('>> UI 收到：$res'));
  futureB.then((res) => print('>> UI 收到：$res'));

  print('--- 所有的任務都已經交辦出去了，現在靜候佳音 ---');
}
