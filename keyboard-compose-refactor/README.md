# Cocoon 键盘候选条改造：销毁旧悬浮 UI，接回官方 Compose LazyRow

> 先澄清前提：`Duoduo12138-debug/CocoonFE` 仓库里没有 App 源码，`SearchBridge.kt` / `PinyinBridge.kt`
> 只存在于反编译树的 smali：
> `smali_classes7/local/cocoon/pinyin/SearchBridge.smali`、`PinyinBridge.smali`。
> 下面的 `.kt` 是按 smali 还原的等价源码，smali 注入点单独列在 `smali/` 里。

## 0. 先给结论

这次不是“再往键盘里插一条 LazyRow”。核完官方键盘后，结论是：

**官方 `qb.z` 本来就有一条候选 LazyRow，叫 `qb.z.b(List, I, Z, ...)`。**

- 它在 `qb.z.l(...)` 里被调用，位置在按键区上方；
- 调用前先判断 `suggestions.isEmpty()`，为空时整条 LazyRow 不进入组合；
- 每个候选是一个 40dp 宽、8dp 圆角、带上下渐变描边的拟物按键；
- 颜色全部来自 `Leg.m0`（官方键盘色包），不是 Material 默认白底黑字。

旧方案的问题不是“PopupWindow 样式旧”，而是**把官方已经画好的候选条又用 Android Button 画了一遍**，
还额外加了 8 秒定时器和 WindowManager 悬浮层，所以才有幽灵残留。

正确改法只有三步：

1. 删掉 `SearchBridge` 的 PopupWindow / Button 行 / watchdog，删掉 `PinyinBridge.wrap` 的自绘头；
2. 建一个 `PinyinCandidateStore`，只存 `MutableState<List<String>>`；
3. 让两个键盘宿主（IME 的 `eg.a`、搜索页的 `w8.g.a`）都读这个 State，官方 `qb.z.b` 原样不动。

---

## 1. 旧 UI 审计：到底删什么

### 1.1 SearchBridge

| 符号 | 位置 | 现状 | 处置 |
|---|---|---|---|
| `IDLE_TIMEOUT = 0x1f40L` | `SearchBridge.smali:7` | 8000ms | 删 |
| `watchdog` | 字段 + `SearchBridge$1` | 每 1000ms 检查一次，超过 8s 调 `hide()` | 删 |
| `popup: PopupWindow` | 字段 | `show()` 里 `new PopupWindow(...)` | 删 |
| `box/label/row/mode` | 字段 | 自绘候选行 / 中英按钮 / 预览 | 删 |
| `KEYBOARD_TOP_RATIO = 0.537f` | 字段 | `show()` 按屏幕高度 53.7% 定位 | 删 |
| `handler/lastAlive` | 字段 | watchdog 计时 | 删 |
| `card(F)` | 方法 | 画 Popup 背景 | 删 |
| `ensureShown()` / `keepAlive()` / `show()` | 方法 | 延迟 show / 续命 / 创建 Popup | 删 |
| `render()` | 方法 | 每个候选 `new Button()`、20sp、选中背景 RGB(111,226,194) | 重写为 `publish` |
| `hide()` | 方法 | `popup.dismiss()` + 清空 View | 重写为 `clear()` |
| `$1/$2/$6/$7` | 内部类 | watchdog / post show / 中英按钮 / R1 选词 | 删 |

`show()` 的关键参数（从 smali 直接读出来的）：

- 宽度 = host 宽度 × `0.94f`
- 高度 = `52dp`
- y = host 高度 × `0.537f`
- `setOutsideTouchable(true)` + `setClippingEnabled(false)`
- 内容是一个 `LinearLayout`，每个候选 `Button` 的 `setTextSize(20f)`

这就是“安卓 4.0 观感”的来源：它和 Cocoon 的 Compose 键盘完全不在一个绘制体系里。

### 1.2 PinyinBridge

| 符号 | 位置 | 现状 | 处置 |
|---|---|---|---|
| `Session.preview: TextView` | `PinyinBridge$Session.smali` | 17sp 拼音预览 | 删 |
| `Session.mode: Button` | 同上 | 16sp 中/英切换 | 删 |
| `Session.row: LinearLayout` | 同上 | 横向候选行 | 删 |
| `Session.root: LinearLayout` | 同上 | 包住 ComposeView 的自绘根 | 删 |
| `Session.overlayManager` | 同上 | WindowManager 悬浮 | 删 |
| `Session.placeholder` | 同上 | overlay 占位 | 删 |
| `wrap()` | 方法 | 把 ComposeView 摘下来塞进 LinearLayout | 改成 `return view` |
| `render()` | 方法 | 操作 preview/row，new Button | 改成 `publish` |
| `override()` | 方法 | 只 `openCandidates()`，不提交被点的词 | 改成 `commit(word)` |

`wrap()` 里自绘头的背景是 `Color.rgb(237, 244, 241)`，和 Cocoon 键盘的 `Leg.m0` 色包没有任何关系。
删掉后，`CocoonInputMethodService.onCreateInputView()` 拿到的就是原始 `p2.h1` ComposeView。

---

## 2. 官方键盘真实结构

### 2.1 IME 键盘

```
CocoonInputMethodService.onCreateInputView()
  -> p2.h1 (ComposeView)
  -> setContent(eg.a)
     -> eg.a 读 CocoonInputMethodService.m: MutableState<List<String>>
     -> qb.z.l(..., suggestions = list, ...)       // smali_classes4/eg/a.smali:1072
        -> if (suggestions.isNotEmpty())
             qb.z.b(list, index, selecting, onSelect, colors, ...)   // :7337
        -> KeyboardGrid(...)                        // :14782
```

关键 smali：

- `eg/a.smali:804`：`iget-object v2, v1, ...CocoonInputMethodService;->m:Ly0/e1;`
- `eg/a.smali:806`：`invoke-virtual {v2}, Ly0/e1;->getValue()...`
- `eg/a.smali:810`：`move-object/from16 v18, v2`
- `eg/a.smali:1072`：`v18` 作为 `qb.z.l` 第 12 个参数
- `qb/z.smali:14579`：`qb.z.b` 调用前先 `Collection.isEmpty()`
- `qb/z.smali:7337`：`b(List, I, Z, Ljb/c, Leg/m0, Lo1/p, Ly0/e0, I)V`

### 2.2 搜索页键盘

```
w8.g.a(currentText, onTextChange, ...)
  -> remember { mutableStateOf(emptyList<String>()) }   // smali 行 12663, .line 86-88
  -> qb.z.l(..., suggestions = list, ...)              // :13620
     -> qb.z.b(...)                                    // 同一条官方 LazyRow
```

关键 smali：

- `w8/g.smali:12663`：`invoke-static {v4}, Ly0/p;->F(Ljava/lang/Object;)Ly0/e1;`
- `w8/g.smali:12670`：`move-object/from16 v36, v4` + `check-cast v36, Ly0/v0`
- `w8/g.smali:13303`：`v36.getValue()` 得到 `List`
- `w8/g.smali:13620`：作为 `qb.z.l` 第 12 个参数

### 2.3 官方候选 LazyRow 的样式

`qb.z.b` 内部：

- `Ly/t0;->a(...)` 创建 LazyRow/Surface 容器；
- `Lo2/f;->b` 是 `LazyListScope`；
- `ff/n;->n(...)` 对 `List` 做 `items` 迭代；
- 每个 chip 调 `qb.z.t(...)`；
- chip 固定 `40dp` 宽（`const/16 v6, 0x28`）；
- 圆角 `8dp`（`Ly/i;->g(8f)`）；
- 横向间距 `8dp`（`Ly/b;->s(8f, ...)`）；
- 颜色字段：

| `Leg.m0` 字段 | 用途 | smali 证据 |
|---|---|---|
| `h` | 按下态底色 | `iget-wide v8, v3, Leg/m0;->h:J` |
| `e` | 常态底色 | `iget-wide v8, v3, Leg/m0;->e:J` |
| `c` / `d` | 上下渐变描边 | `iget-wide v10, v3, Leg/m0;->c:J` / `d:J` |
| `i` / `j` | 文字双层色 | `iget-wide v8, v3, Leg/m0;->i:J` / `j:J` |

所以 Compose 片段里不出现 `MaterialTheme.colorScheme.surface`，而是直接用 `Leg.m0` 的
`c/d/e/h/i/j`。这不是“默认白底黑字”。

---

## 3. 新状态模型

新增 `PinyinCandidateStore`（完整源码见 `code/01_PinyinCandidateStore.kt`）：

```kotlin
object PinyinCandidateStore {
    @JvmField val candidates: MutableState<List<String>> = mutableStateOf(emptyList())
    @JvmField val selectedIndex: MutableState<Int> = mutableStateOf(0)
    @JvmField val selecting: MutableState<Boolean> = mutableStateOf(false)

    @JvmStatic fun publish(words: List<String>?, index: Int, selecting: Boolean) { ... }
    @JvmStatic fun clear() { candidates.value = emptyList(); ... }
}
```

- `PinyinBridge.render()` -> `publish(session.choices, session.index, session.selecting)`
- `SearchBridge.render()` -> `publish(words, index, selecting)`
- `PinyinBridge.commit()` / `reset()` 原本就会清 `choices` 再 `render()`，所以自动清空
- `SearchBridge.hide()` 改成 `clear()`
- `CocoonInputMethodService.onFinishInput()` / `onFinishInputView()` 原本已经调用
  `PinyinBridge.reset` + `SearchBridge.hide`，不需要新增生命周期钩子

---

## 4. Compose 键盘布局片段

完整文件：`code/02_CocoonKeyboardCandidateRail.kt`、`code/03_CocoonKeyboardHost.kt`。

### 4.1 官方 LazyRow 的等价还原

```kotlin
@Composable
fun CocoonCandidateRail(
    candidates: List<String>,
    selectedIndex: Int,
    selecting: Boolean,
    colors: CocoonKeyboardColors,
    onPick: (String) -> Unit,
    modifier: Modifier = Modifier,
) {
    // 关键：直接 return，不留占位高度，不做退出动画。
    if (candidates.isEmpty()) return

    LazyRow(
        modifier = modifier.fillMaxWidth(),
        horizontalArrangement = Arrangement.spacedBy(8.dp),
        verticalAlignment = Alignment.CenterVertically,
        contentPadding = PaddingValues(horizontal = 8.dp),
    ) {
        itemsIndexed(
            items = candidates,
            key = { index, word -> "$index:$word" },
        ) { index, word ->
            CocoonCandidateChip(
                text = word,
                selected = selecting && index == selectedIndex,
                colors = colors,
                onClick = { onPick(word) },
            )
        }
    }
}
```

`CocoonCandidateChip` 的拟物部分（完整见 `02`）：

```kotlin
Box(
    modifier = Modifier
        .width(40.dp)
        .height(36.dp)
        .clip(RoundedCornerShape(8.dp))
        .background(Color(if (pressed) colors.h else colors.e))
        .border(
            BorderStroke(
                1.dp,
                Brush.verticalGradient(listOf(Color(colors.c), Color(colors.d))),
            ),
            RoundedCornerShape(8.dp),
        )
        .clickable(onClick = onClick),
    contentAlignment = Alignment.Center,
) {
    Text(
        text = text,
        color = Color(if (selected) colors.i else colors.j),
        fontSize = 16.sp,
        maxLines = 1,
        overflow = TextOverflow.Ellipsis,
    )
}
```

### 4.2 键盘内部：候选条在按键区上方

```kotlin
@Composable
fun CocoonKeyboard(
    colors: CocoonKeyboardColors,
    suggestions: List<String>,
    selectedIndex: Int,
    selecting: Boolean,
    onSuggestion: (String) -> Unit,
    keyboardGrid: @Composable () -> Unit,
) {
    Column(Modifier.fillMaxWidth()) {
        if (suggestions.isNotEmpty()) {
            CocoonCandidateRail(
                candidates = suggestions,
                selectedIndex = selectedIndex,
                selecting = selecting,
                colors = colors,
                onPick = onSuggestion,
            )
        }
        keyboardGrid()
    }
}
```

`keyboardGrid()` 只包含按键区（原 `qb.z.l` 里 14782 行之后的 KeyGrid），**不包含** `qb.z.b`。
这样全键盘只有一条 LazyRow；不要在外层 Host 再放第二条。

### 4.3 宿主：只喂状态

```kotlin
@Composable
fun CocoonKeyboardHost(
    service: CocoonInputMethodService,
    colors: CocoonKeyboardColors,
    keyboardGrid: @Composable () -> Unit,
) {
    val candidates = PinyinCandidateStore.candidates.value
    val selectedIndex = PinyinCandidateStore.selectedIndex.value
    val selecting = PinyinCandidateStore.selecting.value

    CocoonKeyboard(
        colors = colors,
        suggestions = candidates,
        selectedIndex = selectedIndex,
        selecting = selecting,
        onSuggestion = { word ->
            if (!PinyinBridge.override(service, word)) {
                service.currentInputConnection?.commitText(word, 1)
            }
            PinyinCandidateStore.clear()
        },
        keyboardGrid = keyboardGrid,
    )
}
```

没有重画任何按键，也没有再包一层 `HorizontalScrollView`。

---

## 5. 一帧内消失的保证

旧方案的残留来自两个异步点：

1. `PopupWindow.dismiss()` 本身要等窗口事务；
2. `watchdog` 每 1s 才检查一次，最多拖 8s。

新方案没有任何异步调度：

```kotlin
onPick = { word ->
    PinyinBridge.override(service, word)   // commitText + finishComposingText
    PinyinCandidateStore.clear()           // 同一主线程 turn 写 emptyList()
}
```

`PinyinCandidateStore.clear()` 是 `candidates.value = emptyList()`，Compose 在下一帧重组时
`if (candidates.isEmpty()) return` 直接让 LazyRow 不进入组合。没有 `AnimatedVisibility`，
没有退场动画，没有占位高度。

`onFinishInput` 路径同样同步：

```kotlin
override fun onFinishInput() {
    PinyinBridge.reset(this)   // choices = emptyList(); render() -> store.clear()
    SearchBridge.hide()        // -> store.clear()
    super.onFinishInput()
}
```

对应 smali：

- `CocoonInputMethodService.smali:2756` `onFinishInput()`
- `CocoonInputMethodService.smali:2807` `onFinishInputView(Z)`
- 两处原本就有 `PinyinBridge.reset` + `SearchBridge.hide`，不需要新增代码

---

## 6. Smali 注入点总表

| # | 文件 | 方法/位置 | 动作 | 具体替换 |
|---|---|---|---|---|
| 1 | `smali_classes4/eg/a.smali` | `invoke`，`.line 380`（smali 行 804） | 改读共享状态 | `v2 = PinyinCandidateStore.candidates`，`v18` 位置不变 |
| 2 | `smali/w8/g.smali` | `a(...)`，`.line 86-88` | 去掉本地 `remember` | `v36 = PinyinCandidateStore.candidates` |
| 3 | `PinyinBridge.smali` | `render()` | 重写 | `publish(choices,index,selecting)` |
| 4 | `PinyinBridge.smali` | `wrap()` | 重写 | `return-object p1` |
| 5 | `PinyinBridge.smali` | `override()` | 重写 | `commit(word)` |
| 6 | `SearchBridge.smali` | `render()` | 重写 | `publish(words,index,selecting)` |
| 7 | `SearchBridge.smali` | `hide()` | 重写 | `PinyinCandidateStore.clear()` + 清 buffer |
| 8 | `SearchBridge.smali` | `attach/input/key` | 删调用 | 删 `ensureShown()` / `keepAlive()` |
| 9 | `SearchBridge.smali` | 字段/方法/内部类 | 删 | 见 `smali/03_SearchBridge_replacements.smali.md` |
| 10 | `PinyinBridge$Session.smali` | 6 个 UI 字段 | 删 | `mode/preview/row/root/overlayManager/placeholder` |

完整的可复制 smali：

- `smali/01_PinyinCandidateStore.smali.md`（新增类骨架）
- `smali/02_PinyinBridge_replacements.smali.md`
- `smali/03_SearchBridge_replacements.smali.md`
- `smali/04_host_state_wiring.smali.md`

---

## 7. 删除清单（按“一个字都不许留”）

### 必须为 0 的 grep

在 `smali_classes7/local/cocoon/pinyin/` 下：

```bash
rg -n "PopupWindow|IDLE_TIMEOUT|View;->inflate|0x1f40|watchdog|ensureShown|keepAlive" .
```

在 `PinyinBridge$Session.smali` 下：

```bash
rg -n "mode|preview|row|root|overlayManager|placeholder" PinyinBridge\$Session.smali
```

在 `eg/a.smali` 下：

```bash
rg -n "CocoonInputMethodService;->m:Ly0/e1;" eg/a.smali
```

以上都应为 0。`qb/z.smali` 的 `b(List,...)` 必须保留，不在删除范围。

### 不要误删

- `qb/z.smali` 的 `b(List, I, Z, ...)`：官方 LazyRow 本体；
- `qb/z.smali` 的 `l(...)`：官方键盘布局；
- `PinyinBridge.commit()/reset()`：清 `choices` + 调 `render()` 的逻辑；
- `PinyinEngine`、`pinyin.tsv`、`assets/local_pinyin`：输入法数据层。

---

## 8. 验证

已写 `audit/verify_no_legacy_ui.py`，两种模式：

```bash
# 当前解码树：只统计旧 UI 还有多少，不判失败
python audit/verify_no_legacy_ui.py ^
  --root "F:\Desktop Box\游戏整合包\Cocoon 3.11 自编版\decoded" ^
  --code code

# 打完补丁后：旧符号必须为 0，且两个宿主必须读到 PinyinCandidateStore
python audit/verify_no_legacy_ui.py ^
  --root "F:\...\decoded-patched" ^
  --code code ^
  --expect-patched
```

当前跑原始解码树的结果（预期非 0，因为还没重打包）：

```text
SearchBridge.smali: PopupWindow x27, IDLE_TIMEOUT x1, watchdog x5,
                   ensureShown x2, keepAlive x7, ->show()V x1
PinyinBridge.smali: preview x7, row x5, root x17, overlayManager x11, placeholder x5
eg/a.smali: CocoonInputMethodService;->m x1
```

新代码目录 `code/*.kt` 的禁用 API 扫描为 **0**（`PASS: no forbidden UI API in new code`）。

---

## 9. 未做 / 限制

- **没有重打包 APK**。本轮交付的是可 review 的 Compose 源码 + 精确 smali 注入点；
  真正出包还需要 `kotlinc` 编译 `PinyinCandidateStore`、`d8` 生成 classes7.dex、
  `apktool b`、`apksigner` 签回原签名。
- `PinyinCandidateStore.smali` 是手写骨架；更稳的做法是用 kotlinc 编译
  `01_PinyinCandidateStore.kt`，再把生成的 smali 合进 `smali_classes7`。
- `SearchBridge.hide()` 原为 `private static`，但 `CocoonInputMethodService` 跨类调用；
  如果重打包报访问错误，把 `hide()` 改成 `public static`，调用点不变。
- `PinyinBridge.commit()` 原有实现已经清 `choices` 并 `render()`，所以本次不重写它；
  如果你的 smali 版本里 `commit()` 没有清 `choices`，需要在 `commit` 末尾补
  `session.choices = emptyList()` 再 `render()`。
- 没有动 `values/strings.xml`，也没有动上一轮 i18n 资源包；键盘改造与汉化互不影响。

---

## 文件索引

```
keyboard-compose-refactor/
├── README.md
├── code/
│   ├── 01_PinyinCandidateStore.kt
│   ├── 02_CocoonKeyboardCandidateRail.kt
│   ├── 03_CocoonKeyboardHost.kt
│   ├── 04_PinyinBridge_methods.md
│   └── 05_SearchBridge_methods.md
├── smali/
│   ├── 01_PinyinCandidateStore.smali.md
│   ├── 02_PinyinBridge_replacements.smali.md
│   ├── 03_SearchBridge_replacements.smali.md
│   └── 04_host_state_wiring.smali.md
└── audit/
    ├── legacy-ui-inventory.csv
    └── verify_no_legacy_ui.py
```




