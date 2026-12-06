/*
 * OnboardingV2Activity.kt
 * 对应反编译类：smali_classes4/rip/moth/cocoonshell/ui/activity/onboarding/OnboardingV2Activity.smali
 *
 * ⚠️ 说明：按反编译调用点还原的等价片段，供 review；真实类名/函数名以源码为准。
 * 反编译证据：仅 1 条硬编码 "Failed to pause music"，出现在 Activity 的回调路径。
 */

// ───────────── Composable 内（推荐，符合 stringResource 规范） ─────────────
// 原： const-string v2, "Failed to pause music"
Text(text = stringResource(R.string.patch_onboarding_pause_music_failed))

// 或作为 Snackbar 文案：
// snackbarHostState.showSnackbar(stringResource(R.string.patch_onboarding_pause_music_failed))

// ───────────── 非 Composable 回调（Toast / 普通方法） ─────────────
// stringResource 只能在 @Composable 中调用；此场景必须用 getString（与资源同一来源）：
Toast.makeText(
    this,
    getString(R.string.patch_onboarding_pause_music_failed),
    Toast.LENGTH_SHORT,
).show()
