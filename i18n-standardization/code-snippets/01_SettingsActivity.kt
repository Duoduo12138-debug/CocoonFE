/*
 * SettingsActivity.kt
 * 对应反编译类：smali_classes4/rip/moth/cocoonshell/ui/activity/SettingsActivity.smali
 *
 * ⚠️ 说明：Cocoon 未公开源码，以下为按反编译调用点还原的等价 Compose 片段，供 review。
 *    合入真实源码时只取 stringResource(...) 的替换部分，类名/参数名以源码为准。
 *
 * 反编译证据：设置项构造为 <init>(title, description, section, key)；
 * 7 条硬编码文案分别出现在设置项、搜索框、确认弹窗与长按重置按钮中。
 */

// ───────────── ① 增强设备访问（标题 + 描述） ─────────────
// 原： const-string v5, "Enhanced device access"
//      const-string v2, "Resume running games without relaunching, and optionally close the previous background player in Auto mode."
SettingsItem(
    title = stringResource(R.string.patch_settings_enhanced_device_access),
    description = stringResource(R.string.patch_settings_enhanced_device_access_description),
    section = SettingsSection.SETTINGS,
    key = null,
)

// ───────────── ② Dock 置顶 ─────────────
// 原： const-string v5, "Put dock on top"
SettingsItem(
    title = stringResource(R.string.patch_settings_put_dock_on_top),
    section = SettingsSection.SETTINGS,
    key = SettingsKeys.DOCK_ON_TOP,
)

// ───────────── ③ 搜索框提示语（两个分支） ─────────────
// 原： const-string v6, "Search settings"（聚焦/展开时）
//      const-string v6, "Search"（收起时）
val searchPlaceholder = stringResource(
    if (isSearchActive) R.string.patch_settings_search_settings else R.string.common_search
)
SearchField(
    value = query,
    onValueChange = { query = it },
    placeholder = searchPlaceholder,
)

// ───────────── ④ 危险操作确认弹窗 ─────────────
// 原： const-string v0, "This action cannot be undone"
AlertDialog(
    onDismissRequest = { /* … */ },
    text = { Text(stringResource(R.string.patch_settings_action_cannot_be_undone)) },
    confirmButton = { /* … */ },
)

// ───────────── ⑤ 长按重置按钮 ─────────────
// 原： const-string v0, "HOLD TO RESET"
Button(onClick = { /* 长按逻辑保持不变 */ }) {
    Text(text = stringResource(R.string.patch_settings_hold_to_reset))
}
