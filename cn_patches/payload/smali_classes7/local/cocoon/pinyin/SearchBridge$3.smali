.class Llocal/cocoon/pinyin/SearchBridge$3;
.super Ljava/lang/Object;
.source "SearchBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/SearchBridge;->setSystemImeVisible(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 29
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->access$500()Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->access$600()Z

    move-result v1

    invoke-static {v0, v1}, Llocal/cocoon/pinyin/SearchBridge;->attach(Ljava/lang/Object;Z)V

    return-void
.end method
