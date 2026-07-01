// List類型類似js數組
// 更多的屬性方法請查docs
void main() {
  List sutdents = ["sheng", "chen", "zhen"];

  sutdents[1]; // === chen取得索引為1的值
  sutdents.add("s4"); // 新增一個
  sutdents.addAll(["s5", "s6"]); // 新增一個列表追加到原本的裡面
  sutdents.remove("s4"); // 刪除指定值不存在不會報錯
  sutdents.removeLast(); // 刪除最後一個
  // sutdents.removeRange(0, 1); // 刪除範圍內索引資料 - 結束索引不包含在刪除範圍內
  print(sutdents);

  // 循環列表
  sutdents.forEach((item) {
    print(item);
  });

  // 是否都滿足條件
  bool condition = sutdents.every((item) {
    return true;
  });
  print(condition);

  // 列出滿足條件與js filter基本上一樣
  print(
    sutdents.where((item) {
      return true;
    }).toList(),
  );

  // 常用屬性
  sutdents.length; //長度
  sutdents.first; //第一個元素
  sutdents.last; //最後一個元素
  sutdents.isEmpty; // 列表是否為空
}
