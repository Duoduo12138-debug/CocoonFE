/*
 * 主题商店 / 刮削对话框
 * 对应反编译类：ff/pv（Silk 主题商店）、ff/hk（游戏编辑刮削）、ff/zj（刮削选项）
 *
 * ⚠️ 说明：按 smali 上下文还原的等价 Compose 写法，供 review；真实类名以源码为准。
 */

// ═════════════ ff/pv：主题商店状态与空态 ═════════════
// 原 "Preparing download"
Text(text = stringResource(R.string.patch_theme_store_preparing_download))
// 原 "Downloading theme"
Text(text = stringResource(R.string.patch_theme_store_downloading_theme))
// 原 "Extracting theme"
Text(text = stringResource(R.string.patch_theme_store_extracting_theme))
// 原 "Downloading linked assets"
Text(text = stringResource(R.string.patch_theme_store_downloading_linked_assets))
// 原 "Finishing install"
Text(text = stringResource(R.string.patch_theme_store_finishing_install))

// 原 "Type to search assets" / "Type to search  themes"
SearchField(placeholder = stringResource(R.string.patch_theme_store_search_assets_placeholder))
SearchField(placeholder = stringResource(R.string.patch_theme_store_search_themes_placeholder))

// 原 "No assets match your filters" / "No assets in this category"
Text(text = stringResource(R.string.patch_theme_store_no_assets_match_filters))
Text(text = stringResource(R.string.patch_theme_store_no_assets_in_category))

// 原 "Failed to download theme" / "Error installing theme"
Toast.makeText(context, context.getString(R.string.patch_theme_store_download_theme_failed), Toast.LENGTH_SHORT).show()
Toast.makeText(context, context.getString(R.string.patch_theme_store_install_theme_error), Toast.LENGTH_SHORT).show()

// 原 "These linked assets could not be installed: " + 列表
Text(text = buildString {
    append(stringResource(R.string.patch_theme_store_linked_assets_failed_prefix))
    append(failedAssets.joinToString())
})

// 原 "Your existing theme was left unchanged. Check your connection and try again."
Text(text = stringResource(R.string.patch_theme_store_existing_theme_unchanged))

// ═════════════ ff/hk：游戏编辑 / 刮削 ═════════════
// 原 "Box Art" / "Time to Beat" / "Release Date"
Text(text = stringResource(R.string.patch_scrape_media_box_art))
Text(text = stringResource(R.string.patch_scrape_media_time_to_beat))
Text(text = stringResource(R.string.game_metadata_label_release_date))

// 原 "Change Name & Rescrape"
Button(onClick = { /* … */ }) {
    Text(text = stringResource(R.string.patch_game_edit_change_name_rescrape))
}
// 原 "Edit Game Artwork" / "Edit Game"
Text(text = stringResource(R.string.game_edit_label_artwork))
Text(text = stringResource(R.string.game_edit_dialog_title))

// 原 "Preparing scrape"
Text(text = stringResource(R.string.patch_scrape_preparing))

// 原 "Search term cannot be blank"
Text(text = stringResource(R.string.patch_scrape_search_term_blank))

// ═════════════ ff/zj：刮削选项 ═════════════
// 原 "Scrape jingles" / "Platform filter" / "Scrape type" / "Types of metadata"
Text(text = stringResource(R.string.scrape_title_jingles))
Text(text = stringResource(R.string.scrape_title_platform_filter))
Text(text = stringResource(R.string.scrape_title_scrape_type))
Text(text = stringResource(R.string.scrape_title_metadata_types))

// 原 "Scrape media" / "Types of media" / "Scrape metadata" / "Replace protected fields"
Text(text = stringResource(R.string.scrape_title_scrape_media))
Text(text = stringResource(R.string.scrape_title_media_types))
Text(text = stringResource(R.string.scrape_title_scrape_metadata))
Text(text = stringResource(R.string.scrape_title_replace_protected))
