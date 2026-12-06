/*
 * 设置页组件（反混淆类名：f0/g1）
 * 对应反编译类：smali/f0/g1.smali
 *
 * ⚠️ 说明：该类为 R8 混淆名，真实 Kotlin 文件名未知；以下为 4 条硬编码文案的等价替换。
 * 反编译证据：
 *   "Enhanced device access" + "Experimental player resume and closing controls"
 *   "Export session log" + "Save tracking diagnostics to your Cocoon data folder"
 */

// ───────────── ① 增强设备访问（标题 + 摘要） ─────────────
// 原： const-string v7, "Enhanced device access"
//      const-string v8, "Experimental player resume and closing controls"
SettingsItem(
    title = stringResource(R.string.patch_settings_enhanced_device_access),
    description = stringResource(R.string.patch_settings_enhanced_device_access_summary),
)

// ───────────── ② 导出会话日志（标题 + 描述） ─────────────
// 原： const-string v7, "Export session log"
//      const-string v8, "Save tracking diagnostics to your Cocoon data folder"
SettingsItem(
    title = stringResource(R.string.patch_settings_export_session_log),
    description = stringResource(R.string.patch_settings_export_session_log_description),
)
