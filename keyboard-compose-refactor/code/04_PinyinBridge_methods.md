# PinyinBridge 只改这三个方法

其余部分保持原 `smali_classes7/local/cocoon/pinyin/PinyinBridge.smali` 不动：
`sessions`、`engine`、`worker`、`load`、`start`、`character`、`backspace`、`commit`、`reset`、`key`。

`commit()` 原本就会在结尾把 `Session.choices` 置为 `emptyList()` 并调用 `render()`；
`reset()` 同理。所以只要把 `render()` 改成发布状态，提交/重置就会自动清空候选条。

## 1. render：不再碰 View

```kotlin
private fun render(service: InputMethodService) {
    val session = get(service)
    PinyinCandidateStore.publish(
        words = session.choices,
        index = session.index,
        selecting = session.selecting,
    )
}
```

原实现对应 smali：

```smali
.method private static render(Landroid/inputmethodservice/InputMethodService;)V
    # 读取 Session.preview / Session.mode / Session.row
    # new Button(...) + setTextSize(20f) + setBackgroundColor(...)
```

这些 `Session.preview / mode / row` 字段一并删除。

## 2. wrap：直接返回 ComposeView

```kotlin
fun wrap(service: InputMethodService, view: View): View = view
```

原实现把 `p2.h1`（ComposeView）从父容器摘下来，塞进一个自绘 `LinearLayout`：

- 根背景 `Color.rgb(237, 244, 241)`
- 顶部“中 / 英” `Button`，16sp，点按切换
- 中间 17sp 预览 `TextView`
- 下方 `HorizontalScrollView` + `LinearLayout` 候选行
- 还有 `WindowManager` overlay 分支

整段删除，`root / overlayManager / placeholder / mode / preview / row` 六个 `Session` 字段一并删除。

## 3. override：native 候选条点词必须 commit

```kotlin
fun override(service: InputMethodService, word: String): Boolean {
    val session = get(service)
    if (!session.chinese || !session.allowed || session.buffer.isEmpty()) {
        return false
    }
    commit(service, word)   // 原 commit：commitText + finishComposingText + 清 choices + render
    return true
}
```

原实现是：

```kotlin
fun override(service: InputMethodService, word: String): Boolean =
    openCandidates(service)   // 只进入“选词态”，不提交 word
```

这就是为什么旧方案必须靠 PopupWindow 自己处理点击：官方键盘候选条点下去只会进选词态。
把 `override` 改成 `commit(word)` 后，官方 `qb.z.b(...)` 的 `onSelect(String)` 就能直接落词。

## 调用链

```
qb.z.b(...) 点击候选
  -> Leg.j.invoke()
  -> jb.c.invoke(word)
  -> eg.c.invoke(word)
  -> PinyinBridge.override(service, word)
  -> commit(service, word)
  -> PinyinCandidateStore.clear()
  -> 下一帧 qb.z.l(...) 的 suggestions.isEmpty() == true
  -> qb.z.b(...) 不再进入组合
```

`onFinishInput` / `onFinishInputView` 原本已经调用：

```kotlin
PinyinBridge.reset(this)   // choices = emptyList(); render() -> store.clear()
SearchBridge.hide()        // 改成 store.clear()
```

所以不需要在 `CocoonInputMethodService` 里新增任何定时器或 postDelayed。

