import 'dart:io';

void main() {
  test();
}

void test() async {
  List<NetworkInterface> networkInterfaces = await NetworkInterface.list(
    includeLinkLocal: true,
    type: InternetAddressType.IPv4,
  );

  print(networkInterfaces);
}
