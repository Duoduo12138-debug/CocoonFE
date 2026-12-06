/*
 * 动画 / 玻璃 / 音频设置
 * 对应反编译类：ff/j0（动画 + 日志导出）、ff/p2（玻璃）、tf/n1（背景音乐）
 *
 * ⚠️ 说明：按 smali 上下文还原的等价 Compose 写法，供 review。
 *    原实现为数据类 + 自绘 UI，真实类名/函数名以源码为准。
 */

// ═════════════ ff/j0：动画速度 ═════════════
// 原 "UI Animation Speed"
Text(text = stringResource(R.string.animation_style_ui_speed_title))
// 原 "Hero BG Transition Style"
Text(text = stringResource(R.string.animation_style_hero_transition_title))
// 原 "Hero BG Animation Speed"
Text(text = stringResource(R.string.animation_style_hero_speed_title))

// 原 "Glass needs Android 13+"
if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
    Text(text = stringResource(R.string.patch_settings_glass_requires_android_13))
}

// ═════════════ ff/j0：日志导出反馈 ═════════════
// 原 "Couldn't export. Set a Cocoon data folder first"
Toast.makeText(
    context,
    context.getString(R.string.patch_settings_export_log_no_folder),
    Toast.LENGTH_SHORT,
).show()

// 原 "Saved %s to your Cocoon data folder"
Toast.makeText(
    context,
    context.getString(R.string.patch_settings_export_log_saved, savedPath),
    Toast.LENGTH_SHORT,
).show()

// 原 "Import failed"
Toast.makeText(
    context,
    context.getString(R.string.patch_settings_import_failed),
    Toast.LENGTH_SHORT,
).show()

// ═════════════ ff/p2：玻璃选项 ═════════════
@Composable
fun GlassOptions() {
    // 原 "Blur" / "Refraction" / "Tint"
    Text(text = stringResource(R.string.patch_glass_option_blur))
    Text(text = stringResource(R.string.patch_glass_option_refraction))
    Text(text = stringResource(R.string.patch_glass_option_tint))

    // 原 "Rim highlight" + "Bright edge along the glass"
    SettingsRow(
        title = stringResource(R.string.patch_glass_option_rim_highlight),
        subtitle = stringResource(R.string.patch_glass_option_rim_highlight_description),
    )

    // 原 "Rim strength"
    Text(text = stringResource(R.string.patch_glass_option_rim_strength))

    // 原 "Glass on game tiles" + "Heavier on the GPU. Turn off if scrolling stutters"
    SettingsRow(
        title = stringResource(R.string.patch_glass_option_game_tiles),
        subtitle = stringResource(R.string.patch_glass_option_game_tiles_description),
    )
}

// ═════════════ tf/n1：音频 / 背景音乐 ═════════════
@Composable
fun AudioSettings() {
    // 原 "Username" / "Password"
    TextField(label = stringResource(R.string.common_label_username))
    TextField(label = stringResource(R.string.patch_audio_settings_password))

    // 原 "Reset to default"
    Button(onClick = { /* … */ }) {
        Text(text = stringResource(R.string.patch_audio_settings_reset_to_default))
    }

    // 原 "Save audio debug log" + "Writes BGM diagnostics to your Cocoon data folder"
    SettingsRow(
        title = stringResource(R.string.patch_audio_settings_save_debug_log),
        subtitle = stringResource(R.string.patch_audio_settings_save_debug_log_description),
    )

    // 原 "Morning" / "Afternoon" / "Evening" / "Night"
    listOf(
        R.string.patch_audio_time_slot_morning,
        R.string.patch_audio_time_slot_afternoon,
        R.string.patch_audio_time_slot_evening,
        R.string.patch_audio_time_slot_night,
    ).forEach { Text(text = stringResource(it)) }

    // 原 "Background Music "（标题，复用主题选择器的“背景音乐”）
    Text(text = stringResource(R.string.theme_picker_title_music))

    // 原 "Add new background music" / "Add new time slot"
    Button(onClick = { /* … */ }) {
        Text(text = stringResource(R.string.patch_audio_settings_add_background_music))
    }
    Button(onClick = { /* … */ }) {
        Text(text = stringResource(R.string.patch_audio_settings_add_time_slot))
    }
}
