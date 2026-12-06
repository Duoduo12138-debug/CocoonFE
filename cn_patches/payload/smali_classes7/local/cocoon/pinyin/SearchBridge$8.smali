.class Llocal/cocoon/pinyin/SearchBridge$8;
.super Ljava/lang/Object;
.source "SearchBridge.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/SearchBridge;->render()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$word:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 103
    iput-object p1, p0, Llocal/cocoon/pinyin/SearchBridge$8;->val$word:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 103
    iget-object p1, p0, Llocal/cocoon/pinyin/SearchBridge$8;->val$word:Ljava/lang/String;

    invoke-static {p1}, Llocal/cocoon/pinyin/SearchBridge;->access$1100(Ljava/lang/String;)V

    return-void
.end method
