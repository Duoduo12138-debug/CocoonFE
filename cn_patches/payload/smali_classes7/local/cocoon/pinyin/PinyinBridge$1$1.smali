.class Llocal/cocoon/pinyin/PinyinBridge$1$1;
.super Ljava/lang/Object;
.source "PinyinBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/PinyinBridge$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llocal/cocoon/pinyin/PinyinBridge$1;


# direct methods
.method constructor <init>(Llocal/cocoon/pinyin/PinyinBridge$1;)V
    .locals 0

    .line 61
    iput-object p1, p0, Llocal/cocoon/pinyin/PinyinBridge$1$1;->this$0:Llocal/cocoon/pinyin/PinyinBridge$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {}, Llocal/cocoon/pinyin/PinyinBridge;->access$400()Ljava/util/WeakHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/inputmethodservice/InputMethodService;

    if-eqz v1, :cond_0

    invoke-static {v1}, Llocal/cocoon/pinyin/PinyinBridge;->access$500(Landroid/inputmethodservice/InputMethodService;)V

    goto :goto_0

    .line 63
    :cond_1
    return-void
.end method
