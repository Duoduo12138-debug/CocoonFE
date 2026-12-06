.class final Llocal/cocoon/pinyin/PinyinEngine$Entry;
.super Ljava/lang/Object;
.source "PinyinEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/cocoon/pinyin/PinyinEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field final frequency:D

.field final word:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;D)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Llocal/cocoon/pinyin/PinyinEngine$Entry;->word:Ljava/lang/String;

    .line 29
    iput-wide p2, p0, Llocal/cocoon/pinyin/PinyinEngine$Entry;->frequency:D

    .line 30
    return-void
.end method
