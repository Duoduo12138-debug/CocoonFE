.class Llocal/cocoon/pinyin/PinyinBridge$5;
.super Ljava/lang/Object;
.source "PinyinBridge.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$at:I

.field final synthetic val$s:Landroid/inputmethodservice/InputMethodService;


# direct methods
.method constructor <init>(Landroid/inputmethodservice/InputMethodService;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Llocal/cocoon/pinyin/PinyinBridge$5;->val$s:Landroid/inputmethodservice/InputMethodService;

    iput p2, p0, Llocal/cocoon/pinyin/PinyinBridge$5;->val$at:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 230
    iget-object p1, p0, Llocal/cocoon/pinyin/PinyinBridge$5;->val$s:Landroid/inputmethodservice/InputMethodService;

    iget-object v0, p0, Llocal/cocoon/pinyin/PinyinBridge$5;->val$s:Landroid/inputmethodservice/InputMethodService;

    invoke-static {v0}, Llocal/cocoon/pinyin/PinyinBridge;->access$900(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    iget v1, p0, Llocal/cocoon/pinyin/PinyinBridge$5;->val$at:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p1, v0}, Llocal/cocoon/pinyin/PinyinBridge;->access$1100(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V

    return-void
.end method
