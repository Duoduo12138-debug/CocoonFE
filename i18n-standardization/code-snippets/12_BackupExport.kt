/*
 * 备份提示 / 主题导出反馈
 * 对应反编译类：ff/bp（备份恢复提示）、ff/sa（主题导出）
 *
 * ⚠️ 说明：按 smali 上下文还原的等价 Compose 写法，供 review；真实类名以源码为准。
 */

// ═════════════ ff/bp：备份恢复时 ROM 源失联 ═════════════
// 原 "ROM Sources Need Access"
Text(text = stringResource(R.string.patch_backup_rom_sources_need_access))

// 原 "Re-add the affected folders in Library settings, then retry the backup restore."
Text(text = stringResource(R.string.patch_backup_rom_sources_readd_folders))

// ═════════════ ff/sa：主题导出成功 ═════════════
// 原 "Theme exported successfully"
Toast.makeText(
    context,
    context.getString(R.string.patch_theme_export_success),
    Toast.LENGTH_SHORT,
).show()
