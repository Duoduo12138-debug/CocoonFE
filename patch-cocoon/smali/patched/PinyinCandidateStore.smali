# patch_cocoon: PinyinCandidateStore
# 新增类：唯一候选状态源，供 eg/a 与 w8/g 两个键盘宿主读取。
.class public final Llocal/cocoon/pinyin/PinyinCandidateStore;
.super Ljava/lang/Object;
.source "PinyinCandidateStore.kt"

.field public static final INSTANCE:Llocal/cocoon/pinyin/PinyinCandidateStore;

.field public static final candidates:Ly0/e1;

.field public static final selectedIndex:Ly0/e1;

.field public static final selecting:Ly0/e1;


.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Llocal/cocoon/pinyin/PinyinCandidateStore;

    invoke-direct {v0}, Llocal/cocoon/pinyin/PinyinCandidateStore;-><init>()V

    sput-object v0, Llocal/cocoon/pinyin/PinyinCandidateStore;->INSTANCE:Llocal/cocoon/pinyin/PinyinCandidateStore;

    sget-object v1, Lta/r;->a:Lta/r;

    invoke-static {v1}, Ly0/p;->F(Ljava/lang/Object;)Ly0/e1;

    move-result-object v1

    sput-object v1, Llocal/cocoon/pinyin/PinyinCandidateStore;->candidates:Ly0/e1;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ly0/p;->F(Ljava/lang/Object;)Ly0/e1;

    move-result-object v1

    sput-object v1, Llocal/cocoon/pinyin/PinyinCandidateStore;->selectedIndex:Ly0/e1;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Ly0/p;->F(Ljava/lang/Object;)Ly0/e1;

    move-result-object v1

    sput-object v1, Llocal/cocoon/pinyin/PinyinCandidateStore;->selecting:Ly0/e1;

    return-void
.end method


.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


.method public static final publish(Ljava/util/List;IZ)V
    .locals 4

    sget-object v0, Llocal/cocoon/pinyin/PinyinCandidateStore;->candidates:Ly0/e1;

    if-eqz p0, :cond_empty

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_copy

    :cond_empty
    sget-object v1, Lta/r;->a:Lta/r;

    goto :goto_set

    :cond_copy
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_set
    invoke-virtual {v0, v1}, Ly0/e1;->setValue(Ljava/lang/Object;)V

    sget-object v0, Llocal/cocoon/pinyin/PinyinCandidateStore;->selectedIndex:Ly0/e1;

    if-gez p1, :cond_index

    const/4 p1, 0x0

    :cond_index
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ly0/e1;->setValue(Ljava/lang/Object;)V

    sget-object v0, Llocal/cocoon/pinyin/PinyinCandidateStore;->selecting:Ly0/e1;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ly0/e1;->setValue(Ljava/lang/Object;)V

    return-void
.end method


.method public static final clear()V
    .locals 2

    sget-object v0, Llocal/cocoon/pinyin/PinyinCandidateStore;->candidates:Ly0/e1;

    sget-object v1, Lta/r;->a:Lta/r;

    invoke-virtual {v0, v1}, Ly0/e1;->setValue(Ljava/lang/Object;)V

    sget-object v0, Llocal/cocoon/pinyin/PinyinCandidateStore;->selectedIndex:Ly0/e1;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ly0/e1;->setValue(Ljava/lang/Object;)V

    sget-object v0, Llocal/cocoon/pinyin/PinyinCandidateStore;->selecting:Ly0/e1;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ly0/e1;->setValue(Ljava/lang/Object;)V

    return-void
.end method
