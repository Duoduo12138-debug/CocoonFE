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
