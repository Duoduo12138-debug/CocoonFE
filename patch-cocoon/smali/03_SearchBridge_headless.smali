# 03_SearchBridge_headless.smali
# 五个方法的实体补丁；show/ensureShown/keepAlive 已变为空实现。

.method private static render()V
    .locals 3

    # patch_cocoon: headless render
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    sget v1, Llocal/cocoon/pinyin/SearchBridge;->index:I

    sget-boolean v2, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    invoke-static {v0, v1, v2}, Llocal/cocoon/pinyin/PinyinCandidateStore;->publish(Ljava/util/List;IZ)V

    return-void
.end method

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

.method private static show()V
    .locals 0

    # patch_cocoon: disabled legacy UI
    return-void
.end method

.method private static ensureShown()V
    .locals 0

    # patch_cocoon: disabled legacy UI
    return-void
.end method

.method private static keepAlive()V
    .locals 0

    # patch_cocoon: disabled legacy UI
    return-void
.end method


