void main() {
  Person person = Person(
    name: "女神大人",
    age: 30,
    gender: "female",
  ); // ? dart特性不用new就創建了一個對象其他語言基本都是new一個對象

  // person.name = "女神大人";
  person.study();

  Person p2 = Person.createPersonTest(name: "sb", age: 30, gender: "female");
  p2.study();

  Child c = Child(name: "生可可", age: 27);
  c.study();

  print(Test.instance);
  print(Test.instance);
  print(Test.instance);
}

// 1. 基本
/*** 私有屬性方法用_作為開頭同文件可以存取, 不同文件則無法存取 ***/
class Person {
  // property
  String? name = "sheng";
  String? gender = "男";
  int? age = 27;

  // ? 默認 constructor 函數
  /*Person({String? name, String? gender, int? age}) {
    this.name = name;
    this.age = age;
    this.gender = gender;
  }*/
  // ! 語法糖等同上面
  Person({this.name, this.age, this.gender});

  // ? 命名 constructor 函數可以和默認constructor同時存在
  // Person.createPersonTest({String? name, String? gender, int? age}) {
  //   this.name = name;
  //   this.age = age;
  //   this.gender = gender;
  // }
  // ! 語法糖等同上面
  Person.createPersonTest({this.name, this.age, this.gender});

  // methods
  void study() {
    print("$name 在學習");
  }
}

// 2. 繼承
class Parent {
  String? name;
  int? age;

  Parent({this.name, this.age});

  void study() {
    print("$name父類學習");
  }
}

// 子類繼承了父的所有屬性跟方法
class Child extends Parent {
  // ! 必續透過super call paraent的constructor
  Child({String? name, int? age}) : super(name: name, age: age);

  // 覆寫
  @override
  void study() {
    // TODO: implement study
    super.study(); // call paraent study方法
    print("$name子類學習");
  }
}

// 3.類的多態可以用繼承重寫來達成, 也可以用抽象類之後implements他兩種方式

// 4. 也可以使用mixin混入, 使用mixin關鍵字定義一個基類, 其他類別可以with關鍵字做使用, 可以混入多個mixin, 基本上就是用組合的概念而非繼承

// extra
class Test {
  Test._() {
    print("constructor");
  }

  static final Test instance = Test._();
}
