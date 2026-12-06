# PinyinBridge 三个方法的 smali 替换

目标文件：
`smali_classes7/local/cocoon/pinyin/PinyinBridge.smali`

## 1. render

替换 `.method private static render(Landroid/inputmethodservice/InputMethodService;)V`
到对应 `.end method` 的整段。

```smali
.method private static render(Landroid/inputmethodservice/InputMethodService;)V
    .locals 4

    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    iget v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    iget-boolean v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    invoke-static {v1, v2, v3}, Llocal/cocoon/pinyin/PinyinCandidateStore;->publish(Ljava/util/List;IZ)V

    return-void
.end method
```

## 2. wrap

整段替换为：

```smali
.method public static wrap(Landroid/inputmethodservice/InputMethodService;Landroid/view/View;)Landroid/view/View;
    .locals 0

    return-object p1
.end method
```

## 3. override

整段替换为：

```smali
.method public static override(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)Z
    .locals 3

    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    iget-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    if-eqz v1, :cond_reject

    iget-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->allowed:Z

    if-eqz v1, :cond_reject

    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_reject

    invoke-static {p0, p1}, Llocal/cocoon/pinyin/PinyinBridge;->commit(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_reject
    const/4 p0, 0x0

    return p0
.end method
```

## 不要动的部分

- `commit()`：原本就会 `commitText` + `finishComposingText` + `choices = emptyList()` + `render()`。
- `reset()`：原本就会 `choices = emptyList()` + `render()`；`root/overlayManager` 分支在 `wrap` 改成恒等返回后自然为 null。
- `character/backspace/key/start`：拼音 buffer 与 engine 逻辑保持不变。

## 要删的 Session 字段

`PinyinBridge$Session.smali` 中删除：

```smali
.field mode:Landroid/widget/Button;
.field overlayManager:Landroid/view/WindowManager;
.field placeholder:Landroid/view/View;
.field preview:Landroid/widget/TextView;
.field root:Landroid/widget/LinearLayout;
.field row:Landroid/widget/LinearLayout;
```

`destroy()` / `resume()` / `reset()` 里对 `root`、`overlayManager`、`placeholder` 的读写分支一并删除。
`wrap()` 不再创建这些对象，留着也永远是 null，但按“一个字都不许留”的要求应删干净。
