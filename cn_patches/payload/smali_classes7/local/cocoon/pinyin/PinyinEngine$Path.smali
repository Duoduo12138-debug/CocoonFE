.class final Llocal/cocoon/pinyin/PinyinEngine$Path;
.super Ljava/lang/Object;
.source "PinyinEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/cocoon/pinyin/PinyinEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Path"
.end annotation


# instance fields
.field final parts:I

.field final score:D

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;DI)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Llocal/cocoon/pinyin/PinyinEngine$Path;->text:Ljava/lang/String;

    .line 45
    iput-wide p2, p0, Llocal/cocoon/pinyin/PinyinEngine$Path;->score:D

    .line 46
    iput p4, p0, Llocal/cocoon/pinyin/PinyinEngine$Path;->parts:I

    .line 47
    return-void
.end method
