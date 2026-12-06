/*
 * 游戏统计 / 精彩回顾 / 封面类型 / 截图分享
 * 对应反编译类：ff/ib、ff/v5、ff/z0、ff/fi、ff/a0、ff/nh
 *
 * ⚠️ 说明：按 smali 上下文还原的等价 Compose 写法，供 review；真实类名以源码为准。
 */

// ═════════════ ff/ib：游戏统计标签 ═════════════
// 原 "Date last played" / "Date first played"
Text(text = stringResource(R.string.hero_label_last_played))
Text(text = stringResource(R.string.hero_label_first_played))
// 原 "Achievements done"
Text(text = stringResource(R.string.patch_game_stats_achievements_done))
// 原 "Average play time"
Text(text = stringResource(R.string.log_daily_activity_average_play_time))
// 原 "Play frequency"
Text(text = stringResource(R.string.patch_game_stats_play_frequency))
// 原 "Play time"
Text(text = stringResource(R.string.game_metadata_label_play_time))

// ═════════════ ff/v5：精彩回顾 ═════════════
// 原 "On this day" / "Recent highlights"
Text(text = stringResource(R.string.patch_picnic_highlight_on_this_day))
Text(text = stringResource(R.string.patch_picnic_highlight_recent))
// 原 "High achiever" / "Favourite game" / "Favourite shot"
Text(text = stringResource(R.string.patch_picnic_highlight_high_achiever))
Text(text = stringResource(R.string.patch_picnic_highlight_favourite_game))
Text(text = stringResource(R.string.patch_picnic_highlight_favourite_shot))
// 原 "1 achievement unlocked" / "%d achievements unlocked"
Text(text = stringResource(R.string.patch_picnic_highlight_achievement_unlocked_one))
Text(text = stringResource(R.string.patch_picnic_highlight_achievements_unlocked_many, count))

// ═════════════ ff/z0：封面类型 ═════════════
// 原 "Title Screens" / "3D Boxes" / "Back Covers" / "Mix Images" / "Physical Media"
listOf(
    R.string.patch_artwork_type_title_screens,
    R.string.patch_artwork_type_3d_boxes,
    R.string.patch_artwork_type_back_covers,
    R.string.patch_artwork_type_mix_images,
    R.string.patch_artwork_type_physical_media,
).forEach { Text(text = stringResource(it)) }

// ═════════════ ff/fi：截图编辑/分享 ═════════════
// 原 "View session info in Log" / "Pen color" / "Shape color"
Text(text = stringResource(R.string.patch_picnic_session_info_in_log))
Text(text = stringResource(R.string.patch_picnic_pen_color))
Text(text = stringResource(R.string.patch_picnic_shape_color))

// ═════════════ ff/a0、ff/nh：截图分享反馈 ═════════════
// 原 "No screenshot selected" / "No screenshots to share"
Toast.makeText(context, context.getString(R.string.patch_picnic_no_screenshot_selected), Toast.LENGTH_SHORT).show()
Toast.makeText(context, context.getString(R.string.patch_picnic_no_screenshots_to_share), Toast.LENGTH_SHORT).show()
// 原 "Could not share screenshot" / "Could not share edited screenshot"
Toast.makeText(context, context.getString(R.string.patch_picnic_share_screenshot_failed), Toast.LENGTH_SHORT).show()
Toast.makeText(context, context.getString(R.string.patch_picnic_share_edited_screenshot_failed), Toast.LENGTH_SHORT).show()
