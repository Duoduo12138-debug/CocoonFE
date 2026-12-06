/*
 * 搜索相关组件（反混淆类名：e3/j）
 * 对应反编译类：smali/e3/j.smali
 *
 * ⚠️ 说明：该类为 R8 混淆名，真实 Kotlin 文件名未知；此片段仅还原 1 条硬编码文案的替换。
 * 反编译证据：const-string "Search"（单条，位于搜索入口/占位文案处）。
 */

// 原： const-string p0, "Search"
// 说明：直接复用已有键 common_search（values/strings.xml 中已有，英文 "Search"，中文 "搜索"）
Text(text = stringResource(R.string.common_search))

// 若该处是输入框占位符：
SearchField(
    value = query,
    onValueChange = { query = it },
    placeholder = stringResource(R.string.common_search),
)
