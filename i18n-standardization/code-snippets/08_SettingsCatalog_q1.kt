/*
 * 设置目录（对应 tf/q1.<clinit>）与设置行渲染（对应 ff/j0.d1）
 *
 * 反编译事实（官方 Cocoon 3.11，apktool 3.0.3）：
 *  - smali_classes4/tf/q1.smali:11   <clinit>，.locals 107
 *  - smali_classes4/tf/q1.smali:5919 sput-object v0, Ltf/q1;->a:Ljava/util/List;
 *  - smali_classes4/tf/z.smali:29    <init>(String,String,String,Lhf/b;II,String,List,I)V
 *  - SettingsActivity.smali:5371     static n2(...)；5465 读 tf/z.a；5652 构造 ff/lo
 *  - ff/so.smali:994                 invokeSuspend；3269 读 ff/lo.a；3254 构造 ee/f1
 *  - ff/j0.smali:66536               d1(Lee/f1;Lig/l0;Ly0/e0;I)V；67238 读 ee/f1.b
 *
 * 结论：列表在 <clinit> 静态构造，没有 Context，不能在那里 getString；
 *       采用“数据层存 @StringRes Int、渲染点解析”的路线。
 *       smali 兼容补丁不直接改 a:String 的类型（会打断 76 个构造点 + 5 个读取点），
 *       而是给 tf/z 新增 k:I，原 a:String 保留作默认语言 fallback。
 *
 * tf/z 字段：a=title:String, b=description:String, c=sectionTitle:String, d=hf/b,
 * e=int, f=int, g=key:String, h=children:List, i=boolean, j=boolean。
 * 构造 9 参：title / description / sectionTitle / section / sectionIcon /
 * id / key / children / flags。
 */

// 说明：这是 i18n 视图，不是官方 SettingsEntry.kt；包名/类名以真实源码为准。

import androidx.annotation.StringRes
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.res.stringResource

/**
 * 目标数据类：对应 tf/z 的 9 参构造。
 * 原 9 参：title / description / sectionTitle / section / sectionIcon /
 * id / key / children / flags；这里只把 title 从 String 改为 @StringRes Int。
 * description / sectionTitle 暂保留 String；确认是静态文案后再按同法迁移。
 * section 原为 hf/b 枚举，i18n 不涉及，保留 Enum<*> 占位，合入时换回真实枚举类型。
 */
data class SettingsEntry(
    @StringRes val titleRes: Int,
    val description: String? = null,
    val sectionTitle: String? = null,
    val section: Enum<*>? = null,
    val sectionIcon: Int = 0,
    val id: Int = 0,
    val key: String? = null,
    val children: List<SettingsEntry> = emptyList(),
    val flags: Int = 0,
)

/**
 * 对应 tf/q1.<clinit> 的静态 List<tf/z>。
 * 原实现每条 title 都是 const-string；这里全部换成 R.string。
 * 81 条上屏标题：75 条复用官方键，6 条 patch_ 新键。
 */
val settingsCatalog: List<SettingsEntry> = listOf(
    SettingsEntry(R.string.settings_appearance_title_accent_color), // Accent Color
    SettingsEntry(R.string.settings_appearance_title_cursor_style), // Cursor Style
    SettingsEntry(R.string.settings_appearance_title_highlight_thickness), // Highlight Thickness
    SettingsEntry(R.string.settings_appearance_title_surface_material), // Surface Material
    SettingsEntry(R.string.settings_appearance_title_icon_style), // Icon Style
    SettingsEntry(R.string.settings_appearance_title_wallpapers), // Wallpapers
    SettingsEntry(R.string.wallpaper_title_video_performance), // Video Performance
    SettingsEntry(R.string.single_screen_settings_title_per_folder_rows), // Per-folder rows
    SettingsEntry(R.string.app_icon_style_title), // App Icon Style
    SettingsEntry(R.string.settings_appearance_title_app_icon_pack), // App Icon Pack
    SettingsEntry(R.string.hero_settings_title), // Hero Settings
    SettingsEntry(R.string.single_screen_settings_title_always_wallpaper), // Always use No-Split mode
    SettingsEntry(R.string.single_screen_settings_title_wallpaper_start_rows), // No-Split mode starts at
    SettingsEntry(R.string.single_screen_settings_title_hero_wallpaper), // Hero Wallpaper
    SettingsEntry(R.string.single_screen_settings_title_custom_split), // Custom hero split
    SettingsEntry(R.string.single_screen_settings_title_hero_split), // Hero split
    SettingsEntry(R.string.dock_style_title), // Dock Style
    SettingsEntry(R.string.dock_style_icon_shape_title), // Dock icon shape
    SettingsEntry(R.string.dock_style_icon_count_title), // Number of icons on dock
    SettingsEntry(R.string.dock_style_hide_background_title), // Hide dock background
    SettingsEntry(R.string.patch_settings_put_dock_on_top), // Put dock on top
    SettingsEntry(R.string.dock_style_auto_hide_title), // Auto-hide dock
    SettingsEntry(R.string.theme_apply_label_sound_effects), // Sound Effects
    SettingsEntry(R.string.jingle_repos_title), // Jingles
    SettingsEntry(R.string.animation_style_title), // Animation Style
    SettingsEntry(R.string.now_playing_settings_title), // Now Playing
    SettingsEntry(R.string.settings_appearance_title_fullscreen_folders), // Fullscreen Folders
    SettingsEntry(R.string.settings_appearance_title_battery), // Battery Percentage
    SettingsEntry(R.string.settings_appearance_title_corner_hints), // Corner Hints
    SettingsEntry(R.string.settings_library_title_default_sort), // Default Sort
    SettingsEntry(R.string.settings_dialog_title_hidden_games), // Hidden Games
    SettingsEntry(R.string.settings_library_title_rescan), // Rescan Libraries
    SettingsEntry(R.string.settings_library_title_clear_media), // Clear Downloaded Media
    SettingsEntry(R.string.scrape_title_platform_filter), // Platform filter
    SettingsEntry(R.string.scrape_toolbar_title), // Game Scraper
    SettingsEntry(R.string.scrape_title_scrape_type), // Scrape type
    SettingsEntry(R.string.scrape_title_region_language), // Region/Language
    SettingsEntry(R.string.scrape_title_scrape_metadata), // Scrape metadata
    SettingsEntry(R.string.scrape_title_scrape_media), // Scrape media
    SettingsEntry(R.string.scrape_title_media_types), // Types of media
    SettingsEntry(R.string.common_achievements), // Achievements
    SettingsEntry(R.string.patch_settings_title_export_data), // Export Data
    SettingsEntry(R.string.esde_migration_title), // ES-DE Integration
    SettingsEntry(R.string.settings_library_title_smart_subfolders), // Smart Subfolders
    SettingsEntry(R.string.settings_library_title_refetch), // Refetch Platforms
    SettingsEntry(R.string.settings_library_title_rom_folder), // Default Games Folder
    SettingsEntry(R.string.settings_library_cd_add_platform), // Add Platform
    SettingsEntry(R.string.settings_integrations_title_steamgrid), // SteamGridDB API Key
    SettingsEntry(R.string.settings_integrations_title_screenscraper), // ScreenScraper Login
    SettingsEntry(R.string.settings_integrations_title_retroachievements), // RetroAchievements Login
    SettingsEntry(R.string.patch_settings_title_restricted_settings), // restricted settings
    SettingsEntry(R.string.settings_dialog_title_notification_access), // Notification and conversation access
    SettingsEntry(R.string.settings_integrations_title_conversations), // Conversations in the friends pill
    SettingsEntry(R.string.settings_integrations_title_discord), // Discord Rich Presence
    SettingsEntry(R.string.settings_system_title_disable_animated_assets), // Disable Animated Assets
    SettingsEntry(R.string.settings_system_title_single_screen), // Single Screen Mode
    SettingsEntry(R.string.settings_system_title_smaller_main), // Reverse Display Roles
    SettingsEntry(R.string.settings_system_title_external_display_docking), // External Display Docking
    SettingsEntry(R.string.settings_system_title_controller_prompts), // Controller Prompts
    SettingsEntry(R.string.settings_system_title_swap_ab), // Swap A/B
    SettingsEntry(R.string.settings_system_title_swap_xy), // Swap X/Y
    SettingsEntry(R.string.settings_system_title_game_sessions), // Game Sessions
    SettingsEntry(R.string.settings_system_title_android_settings), // Android Settings
    SettingsEntry(R.string.settings_system_title_grid_mode), // Smart Folders Mode
    SettingsEntry(R.string.settings_system_title_backup), // Backup
    SettingsEntry(R.string.patch_settings_title_restore_layout), // Restore Layout
    SettingsEntry(R.string.settings_system_title_startup_splash), // Startup Splash Screen
    SettingsEntry(R.string.settings_system_title_restart), // Restart
    SettingsEntry(R.string.settings_system_title_logcat_capture), // Capture Cocoon logs
    SettingsEntry(R.string.settings_system_title_logcat_export), // Export Cocoon log
    SettingsEntry(R.string.settings_system_title_clear_launchbox_cache), // Clear LaunchBox Cache
    SettingsEntry(R.string.settings_system_title_reset_data), // Reset App Data
    SettingsEntry(R.string.patch_settings_empty_no_results), // No results found
    SettingsEntry(R.string.patch_settings_search_settings), // Search settings...
    SettingsEntry(R.string.common_search), // Search
    SettingsEntry(R.string.settings_appearance_title_theme), // Theme
    SettingsEntry(R.string.settings_tab_personalization), // Personalization
    SettingsEntry(R.string.grid_settings_title), // Grid
    SettingsEntry(R.string.settings_library_title_scrape), // Scrape
    SettingsEntry(R.string.settings_tab_integrations), // Integrations
    SettingsEntry(R.string.settings_tab_system), // System & Advance
)

/**
 * 对应 ff/j0.d1(Lee/f1;Lig/l0;Ly0/e0;I)V。
 * 原读取 ee/f1.b:String；改造后读取 ee/f1.f:I，用 stringResource 解析。
 */
@Composable
fun SettingsRow(item: SettingsEntry) {
    Text(text = stringResource(item.titleRes))
}

/*
 * Smali 落点（官方 3.11）：
 *
 * 1) tf/q1.smali:11 <clinit>，.locals 107，5919 sput-object ->a
 *    → 无 Context；每个 new-instance Ltf/z; 后插入
 *      const v107, 0x7f......   # R.string.patch_xxx / 官方复用键
 *      iput  v107, v11, Ltf/z;->k:I
 *      （v11 是该条 tf/z 的对象寄存器；.locals 改 108 给 v107 用）
 *
 * 2) SettingsActivity.smali:5371 n2(...) 是 static，没有 this；
 *    5465 读 tf/z.a，5652 构造 ff/lo。 → 把 z.k 写入 ff/lo 新增字段 e:I
 *      iget vX, v8, Ltf/z;->k:I
 *      iput vX, v2, Lff/lo;->e:I
 *
 * 3) ff/so.smali:994 invokeSuspend；3269 读 ff/lo.a，3254 构造 ee/f1。
 *    → 把 lo.e 写入 ee/f1 新增字段 f:I
 *      iget vX, v0, Lff/lo;->e:I
 *      iput vX, v2, Lee/f1;->f:I
 *
 * 4) ff/j0.smali:66536 d1(...)，.locals 24；Composer 在 v5（66541: move-object/from16 v5, p2）
 *    67238 读 ee/f1.b。 → 新增 v24 取 LocalContext（.locals 改 25）：
 *      sget-object v24, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Ly0/j2;
 *      invoke-virtual {v5, v24}, Ly0/e0;->j(Ly0/l1;)Ljava/lang/Object;
 *      move-result-object v24
 *      check-cast v24, Landroid/content/Context;
 *    → 标题改为（f == 0 时回退原 b:String）：
 *      iget v1, v0, Lee/f1;->f:I
 *      if-eqz v1, :title_fallback
 *      invoke-virtual {v24, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;
 *      move-result-object v1
 *      goto :title_done
 *      :title_fallback
 *      iget-object v1, v0, Lee/f1;->b:Ljava/lang/String;
 *      :title_done
 *
 * 参考取 LocalContext 的现成写法：smali/f0/t.smali:1030
 */
