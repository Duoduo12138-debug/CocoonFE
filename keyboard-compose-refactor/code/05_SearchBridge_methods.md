# SearchBridge 去 UI 化

`SearchBridge` 保留类名和公开方法签名，避免改 `w8.g` / `pf.x0` / `CocoonInputMethodService` 的调用点；
只把“画 PopupWindow”这一段换成“写 PinyinCandidateStore”。

以下方法/字段整段删除，不保留任何 `PopupWindow`、`View.inflate`、`Handler` 定时器：

```
字段：
  IDLE_TIMEOUT
  KEYBOARD_TOP_RATIO
  box / label / row / popup / mode
  host / context
  handler / watchdog / lastAlive

方法：
  card(F)
  ensureShown()
  keepAlive()
  show()
  hide() 改成只清状态
  render() 改成只发布状态

内部类：
  SearchBridge$1   // 8 秒 watchdog
  SearchBridge$2   // ensureShown post
  SearchBridge$6   // 旧“中/英”按钮
  SearchBridge$7   // 旧“R1 选词”按钮
```

`SearchBridge$3/$4/$5/$8` 是 `attach` 的 Compose 状态监听和 `render` 调用，保留。

## render：只发布状态

```kotlin
private fun render() {
    PinyinCandidateStore.publish(
        words = words,
        index = index,
        selecting = selecting,
    )
}
```

原实现对应 smali `SearchBridge.smali -> .method private static render()V`：

- `label.setText(...)`
- `mode.setText("中 / 英")`
- `row.removeAllViews()`
- 每个候选 `new Button()`、`setTextSize(20f)`
- 选中项 `setBackgroundColor(rgb(111,226,194))`
- `post(...)` 滚动到选中项

全部删除。

## hide：只清状态

```kotlin
private fun hide() {
    PinyinCandidateStore.clear()
    buffer = ""
    selecting = false
    index = 0
    words = emptyList()
}
```

原实现：

```kotlin
handler.removeCallbacks(watchdog)
popup?.dismiss()
popup = null
label = null
row = null
buffer = ""
selecting = false
words = emptyList()
```

`PopupWindow.dismiss()` 是“幽灵残留”的根源：dismiss 发生在下一帧，且和候选数据不同步。
现在清的是 Compose state，和 `qb.z.b(...)` 在同一个重组周期里生效。

## attach：删两行调用

原 `attach(composer, visible)` 里有两处 UI 驱动：

```kotlin
ensureShown()
keepAlive()
```

直接删除这两行，其他反射找 `textState / changedState / rawState` 的逻辑保持不动。
`attach` 不再依赖 `host/context/popup`。

## input/key/backspace/confirm/selectCurrent

这些方法里的 `keepAlive()` / `ensureShown()` 调用全部删除；
`query()` 和 `render()` 保留，因为候选数据仍然来自 `PinyinEngine`。
`show()` 删除后，`SearchBridge$6/$7` 没有存在意义，一起删除。

## 与输入法服务的关系

`CocoonInputMethodService.onFinishInput()` / `onFinishInputView()` 原本就有：

```smali
invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->reset(...)
invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->hide()V
```

`reset()` 会 `render()` 空列表，`hide()` 现在也直接 `clear()`。
两条路径都在主线程同步执行，不需要 `IDLE_TIMEOUT`。

