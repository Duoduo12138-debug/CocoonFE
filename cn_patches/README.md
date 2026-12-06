# patch-cocoon — Cocoon 3.11 汉化 + 原生拼音候选条自动化补丁

面向 GitHub Actions / 本地批处理的 apktool 解包树补丁包。输入一个 `apktool d` 后的目录，脚本完成：

- 建立 `res/values-zh-rCN/`、`res/values-zh-rTW/`，合入 1857 条全量翻译 + 114 条 `patch_` 新键；
- 默认 `res/values/strings.xml` **完全不动**，英文基准单独落在 `res/values/strings_patch.xml`；
- 复制 27 个原有拼音类 + 新增 `PinyinCandidateStore`（合计 28 个 `.smali`）；
- 迁移 `assets/local_pinyin/pinyin.tsv` 与 `NOTICE`；
- 把 `PinyinBridge.render/wrap/override`、`SearchBridge.render/hide/show/ensureShown/keepAlive` 替换为 headless 实体；
- 把 `eg/a.smali`、`w8/g.smali` 的候选 `MutableState` 接到 `PinyinCandidateStore.candidates`；
- 在 `CocoonInputMethodService` 四个生命周期方法注入幂等 Hook；
- 在 `tf/q1.<clinit>` 追加 `Keyboard` 设置项，在 `SettingsActivity.g2` 注入 `open_ime_settings` 跳转；
- 二次运行保留已打补丁的桥类，不重复插 Hook、不重复资源、不堆叠注释。

**不包含、不注入 `z2/k0.smali` 光标 offset 钳制旧修复。** 脚本只做上述输入通道与资源补丁。

## 用法

```bash
python3 patch_cocoon.py /path/to/apktool/decoded
# 可选
python3 patch_cocoon.py /path/to/apktool/decoded --dry-run
python3 patch_cocoon.py /path/to/apktool/decoded --no-overwrite-pinyin
```

回编译：

```bash
java -jar apktool.jar b /path/to/apktool/decoded -o Cocoon-patched.apk
zipalign -f -p 4 Cocoon-patched.apk Cocoon-patched-aligned.apk
apksigner sign --ks cocoon-zh-local.keystore \
  --ks-key-alias cocoon-zh-local \
  --ks-pass pass:cocoon-zh-local-pass \
  --key-pass pass:cocoon-zh-local-pass \
  --out Cocoon-patched-signed.apk Cocoon-patched-aligned.apk
```

GitHub Actions 片段：

```yaml
- uses: actions/checkout@v4
- uses: actions/setup-java@v4
  with:
    distribution: temurin
    java-version: '17'
- uses: actions/setup-python@v5
  with:
    python-version: '3.11'
- run: python patch-cocoon/patch_cocoon.py decoded
- run: java -jar tools/apktool.jar b decoded -o Cocoon-patched.apk
```

## 目录

```
patch-cocoon/
├── patch_cocoon.py
├── payload/
│   ├── smali_classes7/local/cocoon/pinyin/   # 27 原有类 + PinyinCandidateStore
│   ├── assets/local_pinyin/pinyin.tsv
│   ├── res/values/strings_patch.xml          # 114 个 patch_ 英文基准
│   ├── res/values-zh-rCN/                    # strings/plurals/arrays
│   ├── res/values-zh-rTW/
│   └── fragments/                            # 方法/生命周期/Hook 实体片段
├── smali/
│   ├── 01_PinyinCandidateStore.smali
│   ├── 02_PinyinBridge_headless.smali
│   ├── 03_SearchBridge_headless.smali
│   ├── 04_host_state_wiring.smali
│   ├── 05_CocoonInputMethodService_hooks.smali
│   ├── 06_tf_q1_hook.smali
│   ├── 07_SettingsActivity_g2_hook.smali
│   └── patched/                              # 已替换后的完整桥类，供 review
└── audit/verify_patch.py
```

## 关键接线

### 候选状态唯一源

`PinyinCandidateStore` 持有三个 `Ly0/e1`：

- `candidates: State<List<String>>`
- `selectedIndex: State<Int>`
- `selecting: State<Boolean>`

`PinyinBridge.render()` 与 `SearchBridge.render()` 只调用 `publish(list, index, selecting)`；不再碰任何 `View`。

### 两个键盘宿主

- `eg/a.smali`：原来读 `CocoonInputMethodService.m`，现在读 `PinyinCandidateStore.candidates`；
- `w8/g.smali`：原来在 `.line 86` 新建局部 `MutableState`，现在直接读同一个 `candidates`。

`qb/z.smali` 的原生候选 `LazyRow`（`b(List, I, Z, ...)`）本来就只在 `suggestions.isEmpty()==false` 时进入组合；因此 `emptyList()` 等于下一帧整行消失，不需要任何 `AnimatedVisibility` 或定时器。

### 为什么 `PinyinBridge.wrap` 返回原 View

`CocoonInputMethodService.onCreateInputView()` 只把 `wrap()` 的返回值当作 InputView 返回。身份返回让 ComposeView 留在原父容器，不再被摘下来塞进自绘 `LinearLayout`；`PinyinBridge.reset/resume/destroy` 里对 `root/overlayManager` 的分支因为字段为 null 自然跳过。

### `SearchBridge` 的兼容性取舍

`SearchBridge` 是 49KB 的旧大类，内部 `$1..$8`、`access$000...access$1100` 与 UI 字段互相引用。直接删字段/内部类会在运行时触发 `VerifyError`。本包采用**运行期旁路**：

- `show()`、`ensureShown()`、`keepAlive()` 全部替换为空实现；
- `render()` 只 publish，`hide()` 只清状态；
- `PopupWindow` 字段仍存在于类文件中，但运行期永远不会被 `new`，`Handler.postDelayed` 也不会被调用。

这样既终结了悬浮选词条和 8 秒 watchdog，又不会因为删 synthetic accessor 导致校验崩溃。若后续要做“符号级零残留”的第二阶段，建议单独重写 `SearchBridge` 并用 `apktool b` + 真机回归验证，不要在第一阶段直接删字段。

### 设置入口

`tf/q1.<clinit>` 在 75 个 `tf/z` 之后追加：

```smali
new-instance v0, Ltf/z;
const-string v1, "Keyboard"
const-string v2, "Open system input method settings"
const-string v3, "System & Advance"
sget-object v4, Lhf/b;->SETTINGS:Lhf/b;
...
const-string v7, "open_ime_settings"
```

`SettingsActivity.g2` 开头按 `tf/z.g == "open_ime_settings"` 跳 `android.settings.INPUT_METHOD_SETTINGS`。标题/描述目前是英文硬编码：`tf/z` 构造只接收 `String`，此处没有 `Context` 可调 `getString()`；要本地化需要给 `tf/z` 增加 `@StringRes Int` 字段或改 `SettingsActivity` 的渲染层，属于第二阶段。

## 验证记录

- 以官方 Cocoon 3.11 完整 apktool 树为夹具，`patch_cocoon.py` 首次运行：28 个拼音类、1971 条载荷字符串（合入官方原有条目后 `zh-rCN` / `zh-rTW` 各 1976 条）、4 个生命周期 Hook、1 个 `q1` 设置项、1 个 `g2` 分支；
- 同目录二次运行：`PinyinBridge`/`SearchBridge` 保留已打补丁版本，Hook 全部 `已注入，跳过`，资源 `新增 0 / 覆盖 1971`；
- `apktool 3.0.3` 回编译两次均成功（`Built apk into ...`）；
- `patch_cocoon.py` 与补丁载荷、以及所有被脚本修改的文件中，`z2/k0` 旧修复引用为 0；官方树自带的 `z2/k0.smali` 类未被触碰。

## 已知边界

- 27 个原有拼音类按原样分发；`PinyinBridge`/`SearchBridge` 的方法体由脚本替换，`payload` 里保留的是替换前原文，`smali/patched/` 是替换后实体。
- `tf/q1` 的 `Keyboard` 标题/描述是英文；中文需要第二阶段资源化。
- `SearchBridge` 旧 UI 符号是死代码（见上），不是运行期路径。
- 需要目标树具备 `AndroidManifest.xml`、`apktool.yml`、`res/`；仅有 smali 的“半解码树”不能直接回编译。

<!-- CI rebuild heap verification: 2026-12-06 -->

<!-- CI apktool 3.0.3 verification -->
