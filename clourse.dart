Function makeAdder(int addBy) {
  // 這裡回傳的匿名函式「捕捉」了變數 addBy
  return (int i) => addBy + i;
}

void main() {
  // add2 是一個閉包，它記住了當時的 addBy 是 2
  var add2 = makeAdder(2);

  // add4 是一個閉包，它記住了當時的 addBy 是 4
  var add4 = makeAdder(4);

  print(add2(3)); // 輸出 5
  print(add4(3)); // 輸出 7
}
