// Map字典類型
// 更多屬性方法請查Docs
void main() {
  // 類似js object
  Map i18n = {"zhTW": "繁體中文", "zhCN": "簡體中文", "EN": "英文"};
  print(i18n);
  print(i18n["zhTW"]); // 取值
  i18n["zhCN"] = "AAA"; // 賦值
  i18n["EU"] = "AAA"; // 賦值不存在的key可以加上不會報錯
  print(i18n);

  // 循環
  i18n.forEach((key, value) {
    print("key: $key, value:$value");
  });

  i18n.addAll({"QQ": "QQ語言"}); // 再追加一個字典可以合併
  print(i18n);

  // i18n.containsKey(key)
  // i18n.containsValue(value)
  // i18n.remove(key)
  // i18n.clear()  // 清空
}
