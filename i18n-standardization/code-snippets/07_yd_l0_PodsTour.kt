/*
 * Pods 导览组件（反混淆类名：yd/l0）
 * 对应反编译类：smali_classes4/yd/l0.smali
 *
 * ⚠️ 说明：该类为 R8 混淆名，真实 Kotlin 文件名未知；以下为 18 处硬编码（6 组标题×2 + 6 段描述）
 *    还原成 12 个唯一键的等价写法。
 * 反编译证据：每组的标题字段出现两次（name/title 两处），描述出现一次。
 */

@Composable
private fun PodsTourContent() {
    val pods = listOf(
        PodIntro(
            id = "silk",
            name = stringResource(R.string.patch_pods_silk_title),          // 原 "Silk"
            title = stringResource(R.string.patch_pods_silk_title),         // 原 "Silk"
            description = stringResource(R.string.patch_pods_silk_description),
        ),
        PodIntro(
            id = "flutter",
            name = stringResource(R.string.patch_pods_flutter_title),       // 原 "Flutter"
            title = stringResource(R.string.patch_pods_flutter_title),      // 原 "Flutter"
            description = stringResource(R.string.patch_pods_flutter_description),
        ),
        PodIntro(
            id = "leaflet",
            name = stringResource(R.string.patch_pods_leaflet_title),       // 原 "Leaflet"
            title = stringResource(R.string.patch_pods_leaflet_title),      // 原 "Leaflet"
            description = stringResource(R.string.patch_pods_leaflet_description), // 原 "Coming soon."
        ),
        PodIntro(
            id = "log",
            name = stringResource(R.string.patch_pods_log_title),           // 原 "Log"
            title = stringResource(R.string.patch_pods_log_title),          // 原 "Log"
            description = stringResource(R.string.patch_pods_log_description),
        ),
        PodIntro(
            id = "picnic",
            name = stringResource(R.string.patch_pods_picnic_title),        // 原 "Picnic"
            title = stringResource(R.string.patch_pods_picnic_title),       // 原 "Picnic"
            description = stringResource(R.string.patch_pods_picnic_description),
        ),
        PodIntro(
            id = "settings",
            name = stringResource(R.string.patch_pods_settings_title),      // 原 "Settings"
            title = stringResource(R.string.patch_pods_settings_title),     // 原 "Settings"
            description = stringResource(R.string.patch_pods_settings_description),
        ),
    )
    PodsCarousel(pods = pods)
}
