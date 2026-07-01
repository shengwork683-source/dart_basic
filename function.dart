// dart 入口點run的時候會從這塊進入
void main() {
  print("hello world");
  print(sum(1, 2));
  sayHello();
  print(combine("s"));
  print(combine("s", "heng"));
  print(combine("s", "heng", "yi"));
  showPerson("suya", gender: "女", age: 27);
  test();
  onTest(test);
}

// ! return type - function name(params Type params name)
int sum(int a, int b) {
  return a + b;
}

// 無回傳值
void sayHello() {
  print("hello");
}

// 沒寫自動推斷 dynamic 並不推薦
func() {
  print("this is func");
}

// ! 可選參數用[]包起來順序固定, 可以給預設值
String combine(String a, [String? b = "zhen", String? c]) {
  return a + (b ?? "") + (c ?? "");
}

// ! 可選命名參數{}包起來, 傳遞為key:value, 不用關注順序,可以給預設值
void showPerson(String name, {int? age = 18, String? gender = "男"}) {
  print("我是$name, 今年$age歲, 性別是$gender");
}

// 匿名函數使用Function賦值給test變數
Function test = () {
  print("測試匿名函數");
};

void onTest(Function callback) {
  callback();
}

// 箭頭函數可以省略return, 只有一行才能用
int addFuncArrow(int a, int b) => a + b;
