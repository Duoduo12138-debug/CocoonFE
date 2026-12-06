.class Llocal/cocoon/pinyin/SearchBridge$7;
.super Ljava/lang/Object;
.source "SearchBridge.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/SearchBridge;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 61
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->access$1000()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Llocal/cocoon/pinyin/SearchBridge;->access$1002(Z)Z

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->access$900()V

    return-void
.end method
