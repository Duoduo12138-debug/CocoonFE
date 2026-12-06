/*
 * 设置/Dock 组件（反混淆类名：tf/q1）
 * 对应反编译类：smali_classes4/tf/q1.smali
 *
 * ⚠️ 该类是 R8 混淆名，真实 Kotlin 文件名未知。
 * 反编译证据：const-string "Put dock on top"、const-string "Search"。
 *
 * tf/q1 的列表在 <clinit> 静态构造，没有 Context，不能在这里调用 stringResource；
 * 标题只存 @StringRes Int（tf/z 新增 k:I），由 ff/j0.d1 的 SettingsRow 解析。
 * SettingsEntry 定义见 08_SettingsCatalog_q1.kt。
 */

// ───────────── ① Dock 置顶设置项 ─────────────
// 原： const-string v89, "Put dock on top"
SettingsEntry(
    titleRes = R.string.patch_settings_put_dock_on_top,
    key = "dock_on_top",
)

// ───────────── ② 搜索入口 ─────────────
// 原： const-string v4, "Search"
SettingsEntry(
    titleRes = R.string.common_search,
    key = "search",
)
