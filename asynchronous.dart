// ! dart語言是單線程與js相似度之高, 事件循環: 同步代碼->執行微任務隊列->執行事件隊列->結束
// ! 微任務: Future.microtask
// ! 事件隊列: Future, I/O操作, Future.delayed
// ! 與js Promise 87%像
void main() {
  var a = Future<void>.value();
  print(a);
  // 狀態有: 等待 成功 失敗
  Future f = Future(() {
    return "hello future";
    // throw Exception();
  });

  // 接收成功狀態
  // f.then((value) {
  //   print(value);
  // });

  // 捕捉錯誤
  // f.catchError((error) {
  //   print("出現錯誤了");
  // });

  // ! 鏈式調用
  f
      .then((value) {
        // 第一個任務
        return Future(() => "task1");
      })
      .then((value) {
        //第二個任務
        return Future(() => "$value-task2");
      })
      .then((value) {
        //第三個任務
        return Future(() => "$value-task3");
      })
      .then((value) {
        print(value);
        // throw Exception("異常");
      })
      .catchError((error) {
        print("出現錯誤");
      });

  print("1");
  test().then((res) => print(res));
  print("2");

  // 正確示範：排隊的寫法
  var _tail = Future.value();
  _tail = _tail.then(
    (_) => Future.delayed(Duration(seconds: 1), () => print("A")),
  );
  _tail = _tail.then(
    (_) => Future.delayed(Duration(seconds: 5), () => print("B")),
  );
}

// ! async await 語法糖
Future<String> test() async {
  try {
    String result = await Future(() => "ok");
    // throw Exception("發生錯誤");
    // 下方的邏輯永遠是Future成功之後執行
    return result;
  } catch (error) {
    return "發生錯誤";
  }
}
