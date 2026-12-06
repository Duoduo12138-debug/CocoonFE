.class Llocal/cocoon/pinyin/PinyinBridge$4$1;
.super Ljava/lang/Object;
.source "PinyinBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/PinyinBridge$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llocal/cocoon/pinyin/PinyinBridge$4;

.field final synthetic val$found:Ljava/util/List;


# direct methods
.method constructor <init>(Llocal/cocoon/pinyin/PinyinBridge$4;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 209
    iput-object p1, p0, Llocal/cocoon/pinyin/PinyinBridge$4$1;->this$0:Llocal/cocoon/pinyin/PinyinBridge$4;

    iput-object p2, p0, Llocal/cocoon/pinyin/PinyinBridge$4$1;->val$found:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 210
    iget-object v0, p0, Llocal/cocoon/pinyin/PinyinBridge$4$1;->this$0:Llocal/cocoon/pinyin/PinyinBridge$4;

    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$4;->val$s:Landroid/inputmethodservice/InputMethodService;

    invoke-static {v0}, Llocal/cocoon/pinyin/PinyinBridge;->access$900(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 211
    iget v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->generation:I

    iget-object v2, p0, Llocal/cocoon/pinyin/PinyinBridge$4$1;->this$0:Llocal/cocoon/pinyin/PinyinBridge$4;

    iget v2, v2, Llocal/cocoon/pinyin/PinyinBridge$4;->val$generation:I

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    iget-object v2, p0, Llocal/cocoon/pinyin/PinyinBridge$4$1;->this$0:Llocal/cocoon/pinyin/PinyinBridge$4;

    iget-object v2, v2, Llocal/cocoon/pinyin/PinyinBridge$4;->val$query:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 212
    :cond_0
    iget-object v1, p0, Llocal/cocoon/pinyin/PinyinBridge$4$1;->val$found:Ljava/util/List;

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    const/4 v1, 0x0

    iput v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    iget-object v0, p0, Llocal/cocoon/pinyin/PinyinBridge$4$1;->this$0:Llocal/cocoon/pinyin/PinyinBridge$4;

    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$4;->val$s:Landroid/inputmethodservice/InputMethodService;

    invoke-static {v0}, Llocal/cocoon/pinyin/PinyinBridge;->access$1000(Landroid/inputmethodservice/InputMethodService;)V

    .line 213
    return-void

    .line 211
    :cond_1
    :goto_0
    return-void
.end method
