.method private static render()V
    .locals 3

    # patch_cocoon: headless render
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    sget v1, Llocal/cocoon/pinyin/SearchBridge;->index:I

    sget-boolean v2, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    invoke-static {v0, v1, v2}, Llocal/cocoon/pinyin/PinyinCandidateStore;->publish(Ljava/util/List;IZ)V

    return-void
.end method
