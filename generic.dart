void main() {
  // 列表泛型
  List<String> list = [];
  list.add("");
  // list.add(1); // error

  // Map泛型
  Map<String, String> m = {};
  // m["a"] = 1; // error
  // m["b"] = 5; // error
  m["a"] = "1";

  getValue(1);
  printList<String>(["a", "b", "c"]);

  Student<String> s = Student();
  s.name = "is a string";
}

// method 泛型
T getValue<T>(T value) {
  return value;
}

void printList<T>(List<T> list) {
  for (var i = 0; i < list.length; i++) {
    print(list[i]);
  }
}

// class 泛型
class Student<T> {
  T? name;
}
