# Cocoon 3.11 界面多语言规范化改造包（补齐版）

> 目标：把「二改 APK 里已经汉化但没汉化干净」的部分，按 Android 标准多语言规范重建为可直接合入官方源码的资源 + 代码改造方案。
>
> 本包不改动 `app/src/main/res/values/strings.xml`，不把中文写进代码；新增键放独立文件 `values/strings_i18n.xml`（同目录资源会被 AAPT 合并，引用方式与写在 strings.xml 完全一致）。

---

## 0. 打回后的两处修订（2026-12-06）

1. **命名空间隔离**：114 个新增键全部改为 `patch_` 前缀，官方复用/原有键一律不加。`audit/hardcoded-ui-mapping.csv` 现在 204 行 = 新增 119 行（114 个唯一 `patch_` 键，含上一版 22 个）+ 复用 82 行 + 原有 3 行；复用/原有中带 `patch_` 的条目为 **0**。
2. **设置目录的 Context 链路**：`tf/q1` 的列表在 `<clinit>` 静态构造，没有 Context；改成 `tf/z` 持有 `@StringRes Int`（smali 新增字段 `k:I`），在 `ff/j0.d1` 用 `LocalContext` 解析。具体文件、方法、寄存器见第 6.1 节；`08_SettingsCatalog_q1.kt` 已重写，不再使用 `item(R.string.xxx)` DSL。

---

## 1. 这版补了什么（针对“之前偷懒”的部分）

上一版只处理了 7 个类里的 34 条显眼硬编码，漏掉了 Cocoon **设置目录**等一批真正上屏的文案。本次全量复查结果：

| 漏译位置 | 实际情况 | 本版处理 |
|---|---|---|
| `tf/q1`（设置目录，81 条已映射标题） | 设置页绝大多数标题是硬编码英文；上一版只改了 `Put dock on top`、`Search` 等 2 条 | 75 条复用官方已有中文资源键；6 条使用 `patch_` 新键；分页名/内部标识符单列 |
| `ff/j0` 动画 + 日志导出 | `UI Animation Speed`、`Hero BG Transition Style`、`Hero BG Animation Speed`、`Glass needs Android 13+`、导出成功/失败提示 | 3 条复用，4 条新建 |
| `ff/p2` 玻璃选项 | `Blur`、`Refraction`、`Tint`、`Rim highlight`、`Rim strength`、`Glass on game tiles` 及两条说明 | 9 条新建 |
| `tf/n1` 音频 / 背景音乐 | `Password`、`Reset to default`、`Save audio debug log`、`Morning/Afternoon/Evening/Night`、`Add new background music`、`Add new time slot` | 10 条新建 + 1 条复用 |
| `ff/pv` 主题商店 | 下载/解压/安装进度、搜索占位、空态、失败提示、关联素材失败 | 13 条新建 |
| `ff/hk`、`ff/zj` 刮削 | `Box Art`、`Time to Beat`、`Change Name & Rescrape`、`Preparing scrape`、`Search term cannot be blank` 等 | 5 条新建 + 8 条复用 |
| `ff/ib` 游戏统计 | `Date last played`、`Date first played`、`Achievements done`、`Play frequency` 等 | 2 条新建 + 4 条复用 |
| `ff/v5` 精彩回顾 | `On this day`、`Recent highlights`、`High achiever`、`Favourite game/shot`、成就解锁 | 7 条新建 |
| `ff/z0` 封面类型 | `Title Screens`、`3D Boxes`、`Back Covers`、`Mix Images`、`Physical Media` | 5 条新建 |
| `ff/fi`、`ff/a0`、`ff/nh` 截图 | `View session info in Log`、`Pen color`、`Shape color`、未选择/不可分享/分享失败 | 7 条新建 |
| `ff/bp`、`ff/sa` 备份/导出 | `ROM Sources Need Access`、重新添加文件夹提示、`Theme exported successfully` | 3 条新建 + 1 条重连计数 |
| `BackupUserMessages` 备份失败提示 | 23 条完整用户提示（创建失败、分类写入失败、备份损坏、还原中断、会话保存失败等） | 23 条新建，全部改为带 `%1$s` 的完整模板 |
| 资源层残留 | `Theme Plaza`、`%1$d percent.`、4 条 `Discord Rich Presence` | 6 条资源覆盖（仅改 locale 值） |

> 审计口径：扫描 `ff/*`、`tf/*` 共 200 个类、1,949 条人类可读字面量；排除日志、SQL、异常消息、Intent/prefs 键后，锁定 16 个 UI 目录/消息类、约 180 条上屏文案。数据库/SAF/日志类纯内部异常未纳入翻译。

---

## 2. 约束核对

| 你的要求 | 落实情况 |
|---|---|
| 严禁修改 `app/src/main/res/values/strings.xml`，保持纯英文基准 | ✅ 未提供/未改动该文件；新增键全部放 `res/values/strings_i18n.xml`（同目录合并，原文件零改动） |
| 新建 `values-zh-rCN`、`values-zh-rTW`，放入 `strings.xml`、`plurals.xml`、`arrays.xml` | ✅ 三个文件齐全；`strings.xml` 各 1,857 条，`plurals.xml` 20 条（40 item），`arrays.xml` 7 项 |
| 34 条硬编码全部提取到资源，禁止直接写中文，Compose 用 `stringResource(R.string.xxx)` | ✅ 34 条全部资源键化；另补齐 92 条漏译；代码片段统一用 `stringResource` / `getString` |
| 新增键做补丁命名空间隔离 | ✅ 114 个新增键全部 `patch_` 前缀；复用/原有 85 行保持官方键原名，零改动 |
| 输出修改后的 Compose 代码片段供 review | ✅ `code-snippets/` 下 13 个 `.kt`，覆盖原 7 个类 + 6 个新增目录/消息类 |

---

## 3. 目录结构

```
i18n-standardization/
├─ res/
│  ├─ values/
│  │  └─ strings_i18n.xml          # 114 个 patch_ 新增键的英文基准（strings.xml 不动）
│  ├─ values-zh-rCN/
│  │  ├─ strings.xml               # 1,857 条简体译文
│  │  ├─ plurals.xml               # 20 条复数
│  │  ├─ arrays.xml                # EXO 播放速度 7 项
│  │  └─ strings_i18n.xml          # 114 个 patch_ 新增键的简体
│  └─ values-zh-rTW/
│     ├─ strings.xml               # 1,857 条繁体（zhconv + 台湾用词，建议审校）
│     ├─ plurals.xml
│     ├─ arrays.xml
│     └─ strings_i18n.xml
├─ code-snippets/                  # 13 个还原片段，见第 6 节
├─ audit/
│  ├─ hardcoded-ui-mapping.csv     # 204 行：原英文 → 处置 → 资源键 → 中文
│  └─ new-keys.csv                 # 114 个新键：key / en / zh-rCN / zh-rTW
└─ README.md
```

---

## 4. 数量与校验

| 项目 | 数值 |
|---|---|
| 官方 `values/strings.xml` | 1,932 键（未改动） |
| `values-zh-rCN/strings.xml` | 1,857 条（剩余 75 条为品牌/平台/格式占位，回退英文） |
| `values-zh-rTW/strings.xml` | 1,857 条 |
| `plurals.xml` | 20 条 / 40 item |
| `arrays.xml` | 7 项（`exo_controls_playback_speeds`） |
| 新增键 | 114（全部 `patch_` 前缀；上一版 22 + 本轮 92） |
| 资源覆盖 | 6 条（Theme Plaza、percent 模板、4 条 Discord） |
| 映射表 | 204 行 = 新增 119 行（114 个唯一键）+ 复用 82 行 + 原有 3 行 |

校验结论（脚本全绿）：

- 114 个新键在 en / zh-rCN / zh-rTW 三份文件中数量一致，无缺键；
- 114 个键与官方 1,932 键零冲突，且全部带 `patch_`；`values/strings.xml` 未被修改；
- 映射表里“复用/原有”两列带 `patch_` 的条目为 **0**；
- 新键与全量 strings 的占位符（`%1$s` / `%1$d` / `%d`）不一致数均为 **0**；
- 默认英文文件不含任何中文字符；
- 繁体抽样：`長按以重置`、`往年今日`、`輸入以搜尋主題`、`儲存音訊偵錯日誌`、`玻璃效果需要 Android 13 及以上`；
- 所有 XML 可被 `ElementTree` 正常解析，无重复键。

---

## 5. 资源层 6 条覆盖

这 6 条不是新增键，而是原版官方键在中文包里仍是英文，直接改 locale 值：

| 键 | 原英文 | 简体 | 繁体 |
|---|---|---|---|
| `badge_browser_section_browse` | Theme Plaza | 主题广场 | 主題廣場 |
| `template_percent` | %1$d percent. | 百分之 %1$d。 | 百分之 %1$d。 |
| `discord_presence_channel_name` | Discord Rich Presence | Discord 动态状态 | Discord 動態狀態 |
| `discord_presence_notification_title` | Discord Rich Presence | Discord 动态状态 | Discord 動態狀態 |
| `settings_integrations_title_discord` | Discord Rich Presence | Discord 动态状态 | Discord 動態狀態 |
| `settings_integrations_discord_rich_presence` | Rich Presence | 动态状态 | 動態狀態 |

> 仍保留英文的 75 条均为品牌/平台/格式占位：`Cocoon`、`Android`、`Pod/Pods`、`Silk Pod`、`RetroAchievements`、`Discord`、`Steam`、`GameNative`、`Ko-Fi`、`A–Z`、`CC`、`OLED`、各平台名、`%d%%` 等。`Pod/Pods` 是 Cocoon 的产品概念，按品牌词保留；若要译成“组件/Pods”，只需在 `new-keys` 之外补两条覆盖。

---

## 6. 代码片段索引

| 文件 | 对应反编译类 | 内容 |
|---|---|---|
| `01_SettingsActivity.kt` | `ui/activity/SettingsActivity` | 原 7 条：增强设备访问、Dock 置顶、搜索框、确认弹窗、长按重置 |
| `02_OnboardingV2Activity.kt` | `ui/activity/onboarding/OnboardingV2Activity` | 暂停音乐失败（Composable 与非 Composable 两种写法） |
| `03_e3_j_Search.kt` | `e3/j` | 搜索入口 |
| `04_f0_g1_Settings.kt` | `f0/g1` | 增强设备访问 + 导出会话日志 |
| `05_tf_q1_Dock.kt` | `tf/q1` | Dock 置顶 + 搜索 |
| `06_tf_r1_EnhancedAccess.kt` | `tf/r1` | 增强设备访问 |
| `07_yd_l0_PodsTour.kt` | `yd/l0` | 6 组 Pods 标题/描述（18 处 → 12 键） |
| `08_SettingsCatalog_q1.kt` | `tf/q1`、`ff/j0` | 设置目录 81 条标题 + `SettingsEntry` 数据类 + `ff/j0.d1` 的 `stringResource` 渲染；含 Context 链路注释 |
| `09_AnimationGlassAudio.kt` | `ff/j0`、`ff/p2`、`tf/n1` | 动画速度、玻璃选项、音频/背景音乐 |
| `10_ThemeStoreScrape.kt` | `ff/pv`、`ff/hk`、`ff/zj` | 主题商店状态、游戏编辑、刮削选项 |
| `11_StatsHighlightsArtworkShare.kt` | `ff/ib`、`ff/v5`、`ff/z0`、`ff/fi`、`ff/a0`、`ff/nh` | 统计、精彩回顾、封面类型、截图分享 |
| `12_BackupExport.kt` | `ff/bp`、`ff/sa` | 备份 ROM 源提示、主题导出成功 |
| `13_BackupUserMessages.kt` | `backup/BackupUserMessages` | 23 条备份创建/还原失败完整提示（`%1$s` 模板，避免中文语序被拼接打断） |

> ⚠️ Cocoon 未公开源码，这些 `.kt` 是按 smali 调用点还原的等价写法，不是官方原文件；真实类名/函数名以源码为准。合入时只取 `stringResource(...)` / `getString(...)` 的替换部分。

### 6.1 tf/q1 的 Context 链路（为什么不在列表生成处 getString）

| 位置 | 反编译事实 |
|---|---|
| `tf/q1.smali:11` | `<clinit>`，`.locals 107`；整个 `List<tf/z>` 在类加载时构造，5919 行 `sput-object v0, Ltf/q1;->a`。**没有 Context，也没有生命周期**；路线 A 的字面做法（把 Activity 传给列表生成方法）在这里不成立。 |
| `tf/z.smali:29` | 构造签名 `(String,String,String,Lhf/b;II,String,List,I)V`。`a:String` 有 5 处读取：`SettingsActivity` 5465 / 10752 / 40292、`tf/r1:1200`、`f0/n1:435`；直接把 `a` 改成 `Int` 会全部断。 |
| `SettingsActivity.smali:5371` | `public static n2(...)`；5465 读 `tf/z.a`，5652 起构造 `ff/lo`。static 方法没有 `this`。 |
| `ff/so.smali:994` | `invokeSuspend`；3269 读 `ff/lo.a`，3254 构造 `ee/f1`。 |
| `ff/j0.smali:66536` | `public static final d1(Lee/f1;Lig/l0;Ly0/e0;I)V`，`.locals 24`；Composer 在 `v5`（66541 `move-object/from16 v5, p2`），67238 读 `ee/f1.b`。**这里是最终绘制设置行的节点**，被 `ff/np.smali:222`、`ag/i.smali:1116` 调用。 |

`ff/j0.d1` 里取 `LocalContext` 的实际写法（同款见 `smali/f0/t.smali:1030`）：

```smali
# 先把 .locals 24 改成 25，v24 作 Context
sget-object v24, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Ly0/j2;
invoke-virtual {v5, v24}, Ly0/e0;->j(Ly0/l1;)Ljava/lang/Object;
move-result-object v24
check-cast v24, Landroid/content/Context;
```

因此补丁链路是：

```text
tf/z 新增 k:I（q1.<clinit> 每条构造后 iput）
  → SettingsActivity.n2 把 z.k 写入 ff/lo 新增 e:I
  → ff/so.invokeSuspend 把 lo.e 写入 ee/f1 新增 f:I
  → ff/j0.d1 用 v24 (Context) 调 getString(f)
```

没有直接改 `tf/z.a:String` 的类型：那会打断 76 个 `new-instance Ltf/z;` 构造点和 5 个读取点。`a` 继续作为默认语言 fallback，`k != 0` 时优先用资源。`08_SettingsCatalog_q1.kt` 末尾按文件/方法/寄存器写了逐段落点。

---

## 7. 集成步骤

1. 把 `res/values/strings_i18n.xml` 复制到 `app/src/main/res/values/`（与 `strings.xml` 同目录，AAPT 自动合并）；所有新键已带 `patch_`，不会覆盖官方键。
2. 把 `res/values-zh-rCN/`、`res/values-zh-rTW/` 整个目录复制到 `app/src/main/res/`。
3. 按 `code-snippets/` 替换硬编码文案：Composable 内用 `stringResource(R.string.xxx)`，非 Composable（Toast/回调）用 `context.getString(R.string.xxx)`。
4. 编译后可用 `aapt2 dump resources` 核对键是否存在；若与官方后续版本键冲突，以本包 `audit/new-keys.csv` 为准确认。
5. 繁体已做「字形 + 台湾用词」两层转换（搜尋、設定、儲存、音訊、偵錯、資料夾、檔案），仍建议母语者过一遍 `values-zh-rTW/strings.xml`。

---

## 8. 已知限制

1. **设置页是混淆后的 Compose，不是自绘**：设置行最终落在 `ff/j0.d1(..., Ly0/e0;)V`，通过 `AndroidCompositionLocals_androidKt->b` 取 `LocalContext`；`tf/q1` 只是静态数据目录。片段是按混淆 smali 还原的等价 Kotlin，不是官方原文件。
2. **设置目录的复用键**：`tf/q1` 75 条直接复用官方已有资源键（如 `settings_appearance_title_accent_color`），可能与你记忆中“某个设置项原本用另一套文案”不一致，review 时重点看 `08_SettingsCatalog_q1.kt`。
3. **品牌词**：`Pod/Pods`、`Silk Pod`、`Theme Plaza`（已译）等存在争议；当前按“产品名保留、功能名翻译”处理。
4. **内部错误文案未译**：备份用户提示（`BackupUserMessages`）已纳入；数据库、SAF、日志、后台调度的约 1,600 条异常文本仍不在本次范围。如果这些也会弹给用户，需要再单独做一轮“错误消息本地化”。

---

## 9. 复核方式

- 逐条对照：`audit/hardcoded-ui-mapping.csv`（204 行，含来源文件、原英文、处置、资源键、中文、备注）。
- 新键清单：`audit/new-keys.csv`（114 行，含繁体）。
- 资源文件：`res/values*/strings_i18n.xml`。
- 代码：`code-snippets/08_SettingsCatalog_q1.kt` 是这次补漏的核心，建议先看它。
