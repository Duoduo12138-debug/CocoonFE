# Cocoon 3.11 改版 vs 官方原版 改动对比报告

- 对比对象：`Cocoon-3.11-输入修复-优化版.apk`（246,135,921 B，SHA-256 `c533c41a…6d676f`）
- 基准：官方 `beta-3.11` 原版 APK `cocon-311.apk`（217,774,019 B，SHA-256 `e460300a…5378`，与官方更新源 `updates.json` 记录完全一致）
- 中间版（二改基版）：`Cocoon-3.11-简体中文-输入修复.apk`（218,762,091 B，SHA-256 `0359e9b8…e7d78`）
- 工具：apktool 3.0.3（8 线程）+ 全量文件 SHA-256 比对，日期 2026-12-06

> 先澄清一个前提：GitHub 上的 **CocoonFE 仓库只有平台目录（android/*.yaml）和更新清单（updates.json / tools），没有 App 源码**——Cocoon 前端本体是闭源的。所以这里说的"原版源码"，实际基准 = 官方 3.11 APK 的完整反编译树（与源码等价）。以后"还原到纯净源码"= 把下面 A/B/C 三类改动重放到这份官方基线上。

---

## 0. 一分钟结论

相对官方 3.11，这个包只做了三大块改动，**没有加权限、没有加组件、没有改玩法逻辑**：

| 类别 | 内容 | 规模 |
|---|---|---|
| **A. 界面汉化** | 资源字符串整体中文化 + 34 条代码内硬编码文案替换 | `values/strings.xml` 1932 条中 1851 条被改写；zh-CN/HK/TW 三套补齐；7 个类里 34 条 `const-string` |
| **B. 中文输入法补丁** | 新增拼音引擎模块 + 往官方自带输入法/搜索界面埋钩子 | 27 个新类（classes7.dex，32,952 B）+ 1.9 MB 拼音词典 + 5 个挂钩文件 + Manifest 1 行 |
| **C. 你的本地修复** | 修闪退（光标越界钳制）、修选词框残留 | `z2/k0` 4 个方法（+101/−5 行）；2 处 `SearchBridge.hide()` |

一句话：**汉化几乎全在资源层（干净、易移植）；输入法是一个独立附加模块；你的两处修复与《修改记录.md》逐条对得上。**

---

## 1. 对比方法与总账

对两棵完整反编译树（含 manifest、res、assets、lib、8 个 smali 目录）逐文件做 SHA-256 比对：

| 指标 | 官方原版 | 优化版 |
|---|---|---|
| 解码后文件总数 | 26,561 | 26,591 |
| 仅官方独有（被删/消失） | — | **0 个** |
| 仅优化版独有（新增） | — | **30 个**（27 smali + 2 assets + 1 个多余 dex） |
| 同名但内容不同 | — | **363 个**（340 res + 21 smali + Manifest + apktool.yml） |
| 资源条目总数（public.xml） | 3,161 | 3,161（一一对应，无删减） |

新增 30 个文件的内容：

- `smali_classes7/local/cocoon/pinyin/` 下 27 个类（PinyinEngine 8 个、PinyinBridge 10 个、SearchBridge 9 个）
- `assets/local_pinyin/pinyin.tsv`（1,922,556 B，65,105 行）+ `assets/local_pinyin/NOTICE`（10,690 B，AOSP Apache-2.0 许可）
- APK 根目录 `assets.dex`（46,952 B）——重打包残留，见第 6 节

363 个"内容不同"里，**真正有语义的只有 25 个文件**（12 个 values 资源 + 13 个 smali），外加 Manifest 1 行标签；其余全是重编译噪声（第 6 节解释了怎么判定）。

---

## 2. 改动地图

```
官方 Cocoon 3.11
├─ A. 界面汉化
│   ├─ res/values/strings.xml            1851/1932 条 → 中文（保留 81 条品牌/占位符）
│   ├─ res/values-zh-rCN                 70 → 1932 条（1862 新增，32 条改词）
│   ├─ res/values-zh-rHK / -zh-rTW       同样补满 1932 条（内容是简体，64 条改词）
│   ├─ res/values/plurals.xml            20 条复数 → 中文
│   ├─ res/values/arrays.xml             EXO 倍速选项 → 中文（7 项）
│   └─ 34 条代码内硬编码文案（7 个类，smali 层替换 const-string）
├─ B. 中文拼音输入法
│   ├─ classes7.dex 新增 local.cocoon.pinyin 27 类
│   ├─ assets/local_pinyin/pinyin.tsv（词典，1.9MB）
│   ├─ CocoonInputMethodService（官方自带 IME）15 个方法改动
│   ├─ 搜索/按键路径 4 个类挂钩：w8/g、eg/b、eg/c、pf/x0
│   └─ AndroidManifest.xml：IME 标签 "Cocoon Keyboard" → "Cocoon 键盘"
└─ C. 你的本地修复（相对二改版）
    ├─ z2/k0 的 a/c/g/i 四个方法：offset 越界钳制（防闪退）
    └─ onFinishInput / onFinishInputView：立刻隐藏选词框
```

---

## 3. A. 界面汉化

### 3.1 资源层（主体，约 96% 的文案）

| 文件 | 官方 | 优化版 | 说明 |
|---|---|---|---|
| `res/values/strings.xml`（默认语言） | 1932 条英文 | **1851 条改成中文**（95.8%） | 默认资源直接中文化 → 任何系统语言下界面都显示中文 |
| `res/values-zh-rCN/strings.xml` | 仅 70 条（AndroidX/ExoPlayer 库字符串） | 1932 条 | 1862 条新增 + 32 条改词 |
| `res/values-zh-rHK/strings.xml` | 70 条 | 1932 条 | 1862 新增 + 64 改词，**内容为简体** |
| `res/values-zh-rTW/strings.xml` | 70 条 | 1932 条 | 同上，**内容为简体** |
| `res/values/plurals.xml` | 20 条英文复数 | 20 条全中文 | 例：`%1$d new games found` → `发现 %1$d 款新游戏` |
| `res/values/arrays.xml` | EXO 倍速 `0.25x…Normal…2x` | `0.25 倍…正常…2 倍` | 仅此 1 组数组被译 |
| zh-rCN/HK/TW 的 plurals、arrays | 2 条 / 1 条 | 20 条 / 4 条 | 复数与数组同步补齐 |

翻译风格示例（默认 strings）：

- `Add Games` → `添加游戏`
- `Failed to load achievements` → `无法加载成就`
- `Hero animation speed` → `英雄图动画速度`
- `App not hidden` → `应用未隐藏`

**保留未译的 81 条**全部是品牌名、平台名、格式占位符，例如：`Cocoon`、`RetroAchievements`、`Nintendo Switch`、`Sega Saturn`、`Discord Rich Presence`、`%1$d × %2$d`、`IGDB`、`LaunchBox`。这部分处理是合理的。

> 设计含义：因为默认 `values/` 被换成了中文，等于**锁定中文界面**（英文系统、日文系统也会显示中文）。如果以后要回官方纯净树，建议改成"默认英文 + 仅 `values-zh-rCN` 全量中文"的多语言结构——否则英文用户会看到中文。

### 3.2 代码内硬编码文案（34 条，smali 层逐条替换）

资源化不彻底的字符串写死在 Compose 代码里，所以二改直接在 smali 里把 `const-string` 的英文换成了中文（smali 中显示为 `\uXXXX` 转义）。完整清单：

| 类文件 | 条数 | 原文 → 译文 |
|---|---|---|
| `smali/e3/j.smali` | 1 | `Search` → `搜索` |
| `smali/f0/g1.smali` | 4 | `Enhanced device access` → `增强设备访问`；`Experimental player resume and closing controls` → `实验性播放器恢复与关闭控制`；`Export session log` → `导出会话日志`；`Save tracking diagnostics to your Cocoon data folder` → `将跟踪诊断保存到 Cocoon 数据文件夹` |
| `smali_classes4/tf/q1.smali` | 2 | `Put dock on top` → `将 Dock 置顶`；`Search` → `搜索` |
| `smali_classes4/tf/r1.smali` | 1 | `Enhanced device access` → `增强设备访问` |
| `SettingsActivity.smali` | 7 | `Resume running games without relaunching…` → `无需重启即可恢复正在运行的游戏…`；`Enhanced device access` → `增强设备访问`；`Put dock on top` → `将 Dock 置顶`；`Search settings` → `搜索设置`；`Search` → `搜索`；`This action cannot be undone` → `此操作无法撤销`；`HOLD TO RESET` → `长按以重置` |
| `OnboardingV2Activity.smali` | 1 | `Failed to pause music` → `暂停音乐失败` |
| `smali_classes4/yd/l0.smali` | 18 | Pods 导览 6 组标题+描述：`Silk`→`主题商店`、`Flutter`→`手柄键盘`、`Leaflet`→`传单`、`Log`→`游玩记录`、`Picnic`→`游戏截图`、`Settings`→`设置`，以及对应 6 段介绍文案全译 |

合计 **7 个类、34 条**。这类改动重放时最容易漏，第 7 节给了逐条清单。

---

## 4. B. 中文拼音输入法补丁

### 4.1 新增模块

**代码：**`classes7.dex`（32,952 B），包名 `local.cocoon.pinyin`，共 27 个类：

- `PinyinEngine`（+ `$Entry`/`$Path`/`$TrieNode`/4 个内部类）——前缀树词典引擎，按词频排序候选
- `PinyinBridge`（+ 9 个内部类，含 `$Session`）——IME 层桥接：会话状态、候选词渲染、按键/退格/回车处理、下屏路由
- `SearchBridge`（+ 8 个内部类）——搜索框桥接：反射操作 Compose 文本框状态，候选弹窗（PopupWindow）

**词典：**`assets/local_pinyin/pinyin.tsv`（1,922,556 B，65,105 行），格式为 `汉字<TAB>词频<TAB>拼音`；许可文件 `NOTICE` 为 AOSP 版权、Apache-2.0。

### 4.2 官方自带 IME 服务上的钩子（`CocoonInputMethodService`，15 个方法：14 处桥接调用 + 1 个禁用全屏 override）

官方 3.11 **本身就带**这个输入法服务（Manifest 里 `android.view.InputMethod` + `BIND_INPUT_METHOD` 都是官方的），二改只是在里面埋钩子：

| 方法 | 钩子 | 行为 |
|---|---|---|
| `e(String)` | `PinyinBridge.override` | 文本提交入口，拼音态下接管 |
| `f(String)` | `PinyinBridge.beforeRaw` | 原文插入前记录状态 |
| `i()` | `PinyinBridge.backspace` | 退格键，拼音态下消费 |
| `k(ILKeyEvent;)` | `PinyinBridge.key` | 物理/虚拟按键分发 |
| `o(II)` | `PinyinBridge.openCandidates` | 打开候选面板 |
| `p()` | `PinyinBridge.enter` | 回车键，拼音态下消费 |
| `onCreateInputView()` | `PinyinBridge.wrap` ×2（两条 return 路径） | 包装键盘视图，插入候选行/下屏路由 |
| `onStartInput(...)` | `PinyinBridge.start` | 会话建立 |
| `onStartInputView(...)` | `PinyinBridge.resume` | 恢复会话 |
| `onFinishInput()` | `PinyinBridge.reset` + **`SearchBridge.hide`** | 结束输入；hide 是你的修复 |
| `onFinishInputView(...)` | `PinyinBridge.reset` + **`SearchBridge.hide`** | 同上 |
| `onDestroy()` | `PinyinBridge.destroy` | 清理 |
| **新增** `onUpdateSelection(...)` | `PinyinBridge.selection` | 同步光标选区（官方原类没有此 override） |
| **新增** `pyInput(String)` | `PinyinBridge.character` | 拼音感知的字符输入入口（`eg/c` 的提交路径从 `f()` 改调它） |
| **新增** `onEvaluateFullscreenMode()` | 直接 `return false` | 禁用全屏提取模式，保证双屏键盘布局稳定 |

### 4.3 搜索/按键路径的 4 个挂钩

| 文件 | 方法 | 调用 | 作用 |
|---|---|---|---|
| `smali/w8/g.smali`（搜索界面 Compose） | `a(...)` | `SearchBridge.attach(state, Z)` | 把搜索框的 Compose 文本状态注册给拼音桥 |
| 同上 | `i(...)` | `SearchBridge.backspace()` | 搜索框退格拦截 |
| 同上 | `l(...)` | `SearchBridge.input(4 参)` | 搜索框文本输入拦截（拼音组合入口） |
| `smali_classes4/eg/b.smali` | `invoke()` | `PinyinBridge.openCandidates(service)` | IME 事件 → 打开候选 |
| `smali_classes4/eg/c.smali` | `invoke(Object)` | `PinyinBridge.override(...)`；提交改调 `service.pyInput(...)` | IME 文本提交路径 |
| `smali_classes4/pf/x0.smali` | `invoke()` | `SearchBridge.confirm()` | 搜索动作确认时先提交拼音组合 |

### 4.4 机制与先天缺陷

- 候选词条是 `SearchBridge` 里的 `PopupWindow`，靠 **8 秒空闲 watchdog**（`IDLE_TIMEOUT = 0x1f40`）兜底隐藏——这就是"选词框残留 8 秒"的来源。
- `SearchBridge` 通过反射 `androidx.compose.ui.platform.AndroidCompositionLocals_androidKt`、`setValue` 等方法直接改写 Compose 文本状态，**不更新光标位置**；文本变长后下一帧绘制按旧布局算光标矩形 → `offset is out of bounds` → 闪退。这正是你这一版修掉的问题（见第 5 节）。
- 反射目标全是 3.11 这个混淆版本的具体类名/字段名（`y0.l1`、`y0.i2`、`y2.k0` 等），**跨版本（比如 3.12）必然失效**，需要重新适配。

### 4.5 清单/资源层

- `AndroidManifest.xml` 仅 1 行差异：IME 服务标签 `Cocoon Keyboard` → `Cocoon 键盘`（服务、权限、intent-filter 全部沿用官方）。
- 无新增权限（badging 对比：READ/WRITE_EXTERNAL_STORAGE、BLUETOOTH 与官方完全一致）。
- 包名、`versionCode=1`、`versionName=3.11` 均未改动。

---

## 5. C. 你的本地修复（相对二改基版）

与 `修改记录.md` 完全一致，且经代码级核验：

### 修复 1：光标越界闪退（`smali/z2/k0.smali`，+101/−5 行）

对 `a(I)`、`c(I)`、`g(I)`、`i(I)` 四个"取光标矩形"方法，在越界校验 `z2/o;->l(I)` 之前插入钳制逻辑：读取当前文本长度，把 `offset` 限制在 `[0, length]`，各方法新增 1 个临时寄存器（v2/v5/v2/v6）并 `.locals +1`。`h(II)` 自带边界检查，未动。

- 性质：**治标方案**——消除闪退，但 `SearchBridge.commit()` 不同步光标的根因仍在（光标偶发跳到末尾/闪一下）。

### 修复 2：选词框残留（`CocoonInputMethodService.smali`，2 处）

在 `onFinishInput()` 与 `onFinishInputView(Z)` 的 `PinyinBridge.reset(...)` 之后各加一行：

```smali
invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->hide()V
```

8 秒空闲兜底保留（防止打字中途停顿误隐藏）。

---

## 6. 重打包噪声：这些**不是**改动（很重要）

如果直接看文件 diff，会有 300 多个"改动"，其中大部分是重打包工具造成的，不代表功能变化：

| 现象 | 数量 | 判定 |
|---|---|---|
| drawable/color XML 差异 | 325 个 | **纯写法差异**：`#212121` → `#ff212121`（aapt2 补全 alpha）。归一化后 325/325 完全等价 |
| `values/attrs.xml` | 1 个 | 属性定义集 120=120 完全一致，仅排序/格式不同 |
| `values/colors.xml` | 1 个 | 同上，`#f5f5f5` → `#fff5f5f5` 写法差异 |
| `values/public.xml` | 1 个 | 3161 条映射一一对应；仅 8 个 `$` 混淆 drawable 的 ID 偏移 1 位 |
| `.field = null / = false` 写法差异 | 8 个 smali | baksmali 版本差异（二改用的版本不写默认值），字节不同、语义相同 |
| 资源文件路径去混淆 | 1050 条 | 官方 APK 用 `res/-4.xml` 这类混淆名；重打包后恢复为 `res/drawable/xxx.xml` 规范名 |
| APK 体积 217.8 → 246.1 MB | +27.0 MiB | ① 重打包把 dex 设为"不压缩存储"（`doNotCompress: dex`），官方是压缩的；② dex 重新汇编后 35.1→39.3 MiB（+4.2 MiB，汇编器编码差异）；③ 新增词典 1.9 MB |
| 根目录 `assets.dex`（46,952 B） | 1 个 | 与官方 `assets/enhanced-access/classes.dex`（47,072 B）内容几乎相同的**重复残留**，apktool 重打包时掉出来的，无用途 |
| 签名 | — | 由官方签名换成本地 `cocoon-zh-local.keystore`（证书 SHA-256 `09:06:5C:…:33`），覆盖安装官方版需先卸载 |

---

## 7. 如果要"还原/重放"到官方纯净树：可执行清单

按顺序执行即可得到与这个包等价的构建树（已用本次对比验证过每一步的文件来源）：

**Step 0 基线**：取官方 3.11 APK（校验 SHA-256 `e460300a…5378`），`apktool d` 完整反编译。

**Step 1 资源层（A）**
1. 用本包解出的 `res/values/strings.xml`、`plurals.xml`、`arrays.xml` 覆盖基线同名文件；
2. 覆盖 `res/values-zh-rCN/`、`-zh-rHK/`、`-zh-rTW/` 三套（strings/plurals/arrays）；
3. 按 3.2 节表格，在 7 个类里替换 34 条 `const-string`（英文 → 中文，smali 里写成 `\uXXXX`）。

**Step 2 输入法层（B）**
1. 拷入 `smali_classes7/local/cocoon/pinyin/` 全部 27 个类（放哪个 dex 都行，apktool 构建会自动分包）；
2. 拷入 `assets/local_pinyin/`（pinyin.tsv + NOTICE）；
3. 按 4.2 表重放 `CocoonInputMethodService` 的 15 个方法改动（其中 3 个方法是新增：`onUpdateSelection`、`pyInput`、`onEvaluateFullscreenMode`）；
4. 按 4.3 表重放 `w8/g`（3 处）、`eg/b`（1 处）、`eg/c`（2 处，含 `f()`→`pyInput()` 的调用替换）、`pf/x0`（1 处）；
5. Manifest 里改 IME 标签一行。

**Step 3 稳定性修复（C）**
1. `z2/k0` 的 `a/c/g/i` 四方法钳制（片段见 `修改记录.md`，注意各方法临时寄存器不同）；
2. `onFinishInput` / `onFinishInputView` 各加一行 `SearchBridge.hide()`。

**Step 4 构建与签名**
```
apktool b <tree> -o patched-unsigned.apk
zipalign -f -p 4 patched-unsigned.apk patched-aligned.apk
apksigner sign --ks cocoon-zh-local.keystore ... --out 成品.apk patched-aligned.apk
```
（密钥与密码见 `签名信息.txt`）

**Step 5 验收**
- 重新跑一遍本报告的对比流程：预期只剩 A/B/C 三类差异，不再出现其他语义差异；
- 装机自测：中文界面完整性、拼音输入/选词/退格/回车、搜索框输入、快速连打不闪退、键盘关闭选词框立即消失。

**已知风险/取舍**
- 反射强绑定 3.11 混淆名：升级 3.12+ 必须重新适配（这是补丁方式的天生限制，不是 bug）；
- 默认语言被改成中文：如需保留多语言，建议改为"英文默认 + 全量 zh-rCN"，但这会改变现状（英文系统将显示英文）；
- zh-HK/TW 用的是简体文案，繁体用户会看到简体；
- 重签名后无法覆盖官方版安装，升级需卸载（会丢应用数据，注意先备份配置）。

---

## 8. 附录 A：21 个被改 smali 文件的分类

| 文件 | 类别 | 说明 |
|---|---|---|
| `smali/w8/g.smali` | 功能（输入法） | 搜索界面：attach 注册输入框、拦截退格、拦截输入（3 处） |
| `smali_classes4/eg/b.smali` | 功能（输入法） | IME 事件 → openCandidates |
| `smali_classes4/eg/c.smali` | 功能（输入法） | 文本提交 → override；提交路径 `f()`→`pyInput()` |
| `smali_classes4/pf/x0.smali` | 功能（输入法） | 搜索确认 → `SearchBridge.confirm()` |
| `smali_classes4/rip/moth/cocoonshell/ui/keyboard/CocoonInputMethodService.smali` | 功能（输入法） | 15 个方法改动（14 处桥接 + 全屏 override；含你加的 2 处 hide） |
| `smali/z2/k0.smali` | **修复（你）** | 4 个方法 offset 钳制，修闪退 |
| `smali/e3/j.smali` | 文案 | `Search` → `搜索` |
| `smali/f0/g1.smali` | 文案 | 4 条设置/诊断文案 |
| `smali_classes4/tf/q1.smali` | 文案 | 2 条 |
| `smali_classes4/tf/r1.smali` | 文案 | 1 条 |
| `smali_classes4/rip/moth/cocoonshell/ui/activity/SettingsActivity.smali` | 文案 | 7 条 |
| `smali_classes4/rip/moth/cocoonshell/ui/activity/onboarding/OnboardingV2Activity.smali` | 文案 | 1 条 |
| `smali_classes4/yd/l0.smali` | 文案 | Pods 导览 6 组标题+描述（18 条） |
| `smali/a4/q0.smali` | 噪声 | `.field` 默认值写法差异 |
| `smali/a4/x0.smali` | 噪声 | 同上 |
| `smali/a4/z.smali` | 噪声 | 同上 |
| `smali/v3/g.smali` | 噪声 | 同上 |
| `smali_classes3/qb/z.smali` | 噪声 | 同上 |
| `smali_classes4/org/bouncycastle/pqc/crypto/newhope/NewHope.smali` | 噪声 | 同上 |
| `smali/com/google/protobuf/ExtensionRegistryLite.smali` | 噪声 | 同上 |
| `smali/com/discord/DiscordDecoderStreamManager.smali` | 噪声 | 同上 |

## 9. 附录 B：证据与复现

- 对比方式：两 APK 各自 `apktool d` 完整反编译 → 26,561 / 26,591 个文件逐一 SHA-256 → 逐文件 diff → 语义级过滤（XML 归一化、字段写法归一化、资源 ID 映射核对）。
- 关键数字：纯新增 30 文件、零删除、语义改动 25 文件（12 资源 + 13 smali）+ Manifest 1 行、34 条代码文案、27 个拼音类、15 个 IME 方法改动、5 个挂钩文件。
- 所有中间产物（完整逐行 diff、字符串对照表、原始/优化解码树、官方 APK）均保留在工作副本中，可随时展开核对或用于重放构建。

## 10. 补充说明（后续复查）

第 3.2 节的 34 条是「二改版实际改动过」的数量，不代表官方源码里只有 34 条硬编码。后续复查发现 `tf/q1` 设置目录、`ff/j0` 动画、`ff/p2` 玻璃、`tf/n1` 音频、`ff/pv` 主题商店、`BackupUserMessages` 备份提示等 16 个 UI 目录/消息类还有约 180 条上屏英文未汉化；已在 `i18n-standardization/README.md` 与同目录资源包中补齐（新增 114 个资源键、`values-zh-rCN|TW` 各 1,857 条译文）。
