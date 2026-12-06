.class Llocal/cocoon/pinyin/PinyinBridge$2;
.super Ljava/lang/Object;
.source "PinyinBridge.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/PinyinBridge;->wrap(Landroid/inputmethodservice/InputMethodService;Landroid/view/View;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$s:Landroid/inputmethodservice/InputMethodService;


# direct methods
.method constructor <init>(Landroid/inputmethodservice/InputMethodService;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 81
    iput-object p1, p0, Llocal/cocoon/pinyin/PinyinBridge$2;->val$s:Landroid/inputmethodservice/InputMethodService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 81
    iget-object p1, p0, Llocal/cocoon/pinyin/PinyinBridge$2;->val$s:Landroid/inputmethodservice/InputMethodService;

    invoke-static {p1}, Llocal/cocoon/pinyin/PinyinBridge;->access$700(Landroid/inputmethodservice/InputMethodService;)V

    return-void
.end method
