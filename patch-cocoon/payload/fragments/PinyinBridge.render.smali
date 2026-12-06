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
