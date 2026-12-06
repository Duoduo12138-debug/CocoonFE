.class Llocal/cocoon/pinyin/PinyinBridge$4;
.super Ljava/lang/Object;
.source "PinyinBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/PinyinBridge;->refresh(Landroid/inputmethodservice/InputMethodService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$generation:I

.field final synthetic val$query:Ljava/lang/String;

.field final synthetic val$s:Landroid/inputmethodservice/InputMethodService;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/inputmethodservice/InputMethodService;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 207
    iput-object p1, p0, Llocal/cocoon/pinyin/PinyinBridge$4;->val$query:Ljava/lang/String;

    iput-object p2, p0, Llocal/cocoon/pinyin/PinyinBridge$4;->val$s:Landroid/inputmethodservice/InputMethodService;

    iput p3, p0, Llocal/cocoon/pinyin/PinyinBridge$4;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 208
    invoke-static {}, Llocal/cocoon/pinyin/PinyinBridge;->access$100()Llocal/cocoon/pinyin/PinyinEngine;

    move-result-object v0

    iget-object v1, p0, Llocal/cocoon/pinyin/PinyinBridge$4;->val$query:Ljava/lang/String;

    invoke-virtual {v0, v1}, Llocal/cocoon/pinyin/PinyinEngine;->candidates(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 209
    invoke-static {}, Llocal/cocoon/pinyin/PinyinBridge;->access$600()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Llocal/cocoon/pinyin/PinyinBridge$4$1;

    invoke-direct {v2, p0, v0}, Llocal/cocoon/pinyin/PinyinBridge$4$1;-><init>(Llocal/cocoon/pinyin/PinyinBridge$4;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 214
    return-void
.end method
