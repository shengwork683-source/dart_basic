void main() async {
  try {
    await connectEcu();
  } catch (e, stack) {
    print("===== catch =====");
    print(e);

    print("");
    print("===== runtimeType =====");
    print(e.runtimeType);

    print("");
    print("===== stack =====");
    print(stack);
  }
}

class EcuException implements Exception {
  final String message;
  final int? errorCode;

  EcuException(this.message, {this.errorCode});

  @override
  String toString() {
    return message;
  }

  String debugString() {
    return "this is debugString";
  }
}

Future<void> connectEcu() async {
  await Future.delayed(Duration(seconds: 1));

  throw EcuException("ECU connection timeout", errorCode: 1001);
}
