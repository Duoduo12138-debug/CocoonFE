# 02_PinyinBridge_headless.smali
# 三个方法的实体补丁；由 patch_cocoon.py 按方法签名替换。

.method private static render(Landroid/inputmethodservice/InputMethodService;)V
    .locals 4

    # patch_cocoon: headless render
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    iget v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    iget-boolean v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    invoke-static {v1, v2, v3}, Llocal/cocoon/pinyin/PinyinCandidateStore;->publish(Ljava/util/List;IZ)V

    return-void
.end method

.method public static wrap(Landroid/inputmethodservice/InputMethodService;Landroid/view/View;)Landroid/view/View;
    .locals 0

    # patch_cocoon: headless wrap
    return-object p1
.end method

.method public static override(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)Z
    .locals 3

    # patch_cocoon: headless override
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


