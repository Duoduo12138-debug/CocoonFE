.class Llocal/cocoon/pinyin/PinyinBridge$1;
.super Ljava/lang/Object;
.source "PinyinBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/PinyinBridge;->load(Landroid/inputmethodservice/InputMethodService;)V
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

    .line 55
    iput-object p1, p0, Llocal/cocoon/pinyin/PinyinBridge$1;->val$s:Landroid/inputmethodservice/InputMethodService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 57
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Llocal/cocoon/pinyin/PinyinBridge$1;->val$s:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v1}, Landroid/inputmethodservice/InputMethodService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "local_pinyin/pinyin.tsv"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 58
    :try_start_1
    new-instance v2, Llocal/cocoon/pinyin/PinyinEngine;

    invoke-direct {v2, v1}, Llocal/cocoon/pinyin/PinyinEngine;-><init>(Ljava/io/InputStream;)V

    invoke-static {v2}, Llocal/cocoon/pinyin/PinyinBridge;->access$102(Llocal/cocoon/pinyin/PinyinEngine;)Llocal/cocoon/pinyin/PinyinEngine;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_0

    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 60
    :catchall_1
    move-exception v1

    goto :goto_1

    .line 59
    :catch_0
    move-exception v1

    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Llocal/cocoon/pinyin/PinyinBridge;->access$202(Ljava/lang/String;)Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 60
    :goto_0
    invoke-static {v0}, Llocal/cocoon/pinyin/PinyinBridge;->access$302(Z)Z

    .line 61
    invoke-static {}, Llocal/cocoon/pinyin/PinyinBridge;->access$600()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llocal/cocoon/pinyin/PinyinBridge$1$1;

    invoke-direct {v1, p0}, Llocal/cocoon/pinyin/PinyinBridge$1$1;-><init>(Llocal/cocoon/pinyin/PinyinBridge$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 64
    return-void

    .line 60
    :goto_1
    invoke-static {v0}, Llocal/cocoon/pinyin/PinyinBridge;->access$302(Z)Z

    throw v1
.end method
