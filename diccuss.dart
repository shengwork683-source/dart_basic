import 'dart:async';

Future<void> serviceQueue = Future.value();

void enqueue(String name, {int delayMs = 500}) {
  serviceQueue = serviceQueue.then((_) async {
    print('[$name] 開始');
    await Future.delayed(Duration(milliseconds: delayMs));
    print('[$name] 結束');
  });
}

void resetQueue() {
  print('[reset] serviceQueue 重設');
  serviceQueue = Future.value(); // 只是換指向
}

void main() async {
  enqueue('A');
  enqueue('B');
  enqueue('C');

  await Future.delayed(Duration(milliseconds: 100)); // 讓 A 開始跑

  print('--- reset 前，新增 D ---');
  resetQueue();
  enqueue('D'); // D 接在新的 Future.value() 後面

  await Future.delayed(Duration(milliseconds: 3000));
  print('--- 結束 ---');
}
