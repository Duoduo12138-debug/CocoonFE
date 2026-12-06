/*
 * 备份失败 / 还原失败的用户提示
 * 对应反编译类：rip/moth/cocoonshell/backup/BackupUserMessages
 *
 * ⚠️ 说明：该类是专门的“用户可见文案工厂”（creationFailure / restoreFailure /
 *    restoreFailureMessages），不是日志。原实现把英文句子与分类名拼接；下面还原为
 *    带 %1$s 占位符的完整模板，避免中文语序被拼接打断。
 */

// ───────── 创建备份失败 ─────────
// 原 "Cocoon couldn't create the backup. Check your Cocoon data folder, then try again."
fun backupCreateFailed(context: Context): String =
    context.getString(R.string.patch_backup_create_failed)

// 原 "Cocoon couldn't add " + category + " to the backup. …"
fun backupAddCategoryFailed(context: Context, category: String): String =
    context.getString(R.string.patch_backup_add_category_failed, category)

// 原 "Cocoon couldn't write " + category + " to your data folder. …"
fun backupWriteCategoryFailed(context: Context, category: String): String =
    context.getString(R.string.patch_backup_write_category_failed, category)

// 原 category + " changed while Cocoon was backing it up. …"
fun backupCategoryChanged(context: Context, category: String): String =
    context.getString(R.string.patch_backup_category_changed_during_backup, category)

// 原 "Cocoon couldn't safely save " + category + ". …"
fun backupSaveCategoryFailed(context: Context, category: String): String =
    context.getString(R.string.patch_backup_save_category_failed, category)

// 原 "There is more " + category + " data than this backup format supports."
fun backupMoreDataThanFormat(context: Context, category: String): String =
    context.getString(R.string.patch_backup_more_data_than_format, category)

// ───────── 还原备份失败 ─────────
// 原 "Cocoon couldn't restore this backup. Try again or choose another backup."
fun restoreFailed(context: Context): String =
    context.getString(R.string.patch_backup_restore_failed)

// 原 "This backup is larger than this version of Cocoon supports."
fun restoreTooLarge(context: Context): String =
    context.getString(R.string.patch_backup_too_large)

// 原 "Cocoon couldn't safely finish the restore. …"
fun restoreUnsafe(context: Context): String =
    context.getString(R.string.patch_backup_restore_unsafe)

// 原 "The backup changed while Cocoon was restoring it. …"
fun restoreChanged(context: Context): String =
    context.getString(R.string.patch_backup_changed_during_restore)

// 原 "Cocoon is still finishing an earlier restore. …"
fun restoreInProgress(context: Context): String =
    context.getString(R.string.patch_backup_restore_in_progress)

// 原 "Cocoon is still finishing an earlier " + category + " restore. …"
fun restoreInProgressForCategory(context: Context, category: String): String =
    context.getString(R.string.patch_backup_restore_in_progress_category, category)

// 原 "This backup is damaged or isn't supported…"
fun restoreDamaged(context: Context): String =
    context.getString(R.string.patch_backup_damaged_or_unsupported)

// 原 "This backup is incomplete or its files are missing. …"
fun restoreIncomplete(context: Context): String =
    context.getString(R.string.patch_backup_incomplete_or_missing)

// 原 "Cocoon can't read this backup. …"
fun restoreUnreadable(context: Context): String =
    context.getString(R.string.patch_backup_unreadable)

// 原 "Cocoon couldn't finish saving the active game session. …"
fun restoreSessionSaveFailed(context: Context): String =
    context.getString(R.string.patch_backup_session_save_failed)

// 原 "Cocoon couldn't finish saving… restoring Play History again."
fun restorePlayHistorySessionSaveFailed(context: Context): String =
    context.getString(R.string.patch_backup_session_save_failed_play_history)

// 原 "Cocoon couldn't restore " + category + ". That part of the backup was skipped…"
fun restoreCategoryFailed(context: Context, category: String): String =
    context.getString(R.string.patch_backup_restore_category_failed, category)

// 原 "This backup contains more " + category + " data than this version…"
fun restoreTooMuchCategoryData(context: Context, category: String): String =
    context.getString(R.string.patch_backup_too_much_category_data, category)

// 原 category + " changed while the restore was running…"
fun restoreCategoryChanged(context: Context, category: String): String =
    context.getString(R.string.patch_backup_changed_restore_kept_newer, category)

// 原 category + " data is damaged or isn't supported…"
fun restoreCategoryDataDamaged(context: Context, category: String): String =
    context.getString(R.string.patch_backup_category_data_damaged, category)

// 原 "This backup doesn't contain usable " + category + " data. …"
fun restoreNoUsableCategoryData(context: Context, category: String): String =
    context.getString(R.string.patch_backup_no_usable_category_data, category)

// 原 "Cocoon can't read the " + category + " files. …"
fun restoreReadCategoryFilesFailed(context: Context, category: String): String =
    context.getString(R.string.patch_backup_read_category_files_failed, category)

// ───────── ff/bp：已恢复但仍需重连的 ROM 源数量 ─────────
// 原 count + " restored ROM source folder(s) still need to be reconnected."
fun romSourcesReconnectCount(context: Context, count: Int): String =
    context.getString(R.string.patch_backup_rom_sources_reconnect_count, count)
