Future<String> test() async {
  try {
    print("try");

    return "SUCCESS";
  } finally {
    print("finally");
  }
}

void main() async {
  final result = await test();

  print(result);
}
