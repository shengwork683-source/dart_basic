//  Dynamic 類型, 允許變量運行時自由改變類型,繞過編譯時的靜態檢查
void main() {
  // ? 類型變化不會引起編譯的檢查, 相當於TS的any
  // ? 與var得差異根據初始值推斷類型, 確定類型後無法改變, 有編譯檢查, 有推斷的屬性和方法
  dynamic free = "123";
  free = 1;
  free = false;
  free = {};
}
