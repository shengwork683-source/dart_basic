extension ListExt<T> on List<T>? {
  bool get isNotNullOrEmpty => this?.isNotEmpty == true;
}

void main(List<String> args) {
  List? b = ["2123"];

  print(b.isNotNullOrEmpty);
}
