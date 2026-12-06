.method public static hide()V
    .locals 1

    # patch_cocoon: headless hide
    invoke-static {}, Llocal/cocoon/pinyin/PinyinCandidateStore;->clear()V

    const-string v0, ""

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    sput v0, Llocal/cocoon/pinyin/SearchBridge;->index:I

    sget-object v0, Lta/r;->a:Lta/r;

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    return-void
.end method
