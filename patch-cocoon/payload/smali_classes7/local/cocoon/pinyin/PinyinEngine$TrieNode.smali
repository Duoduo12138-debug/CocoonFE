.class final Llocal/cocoon/pinyin/PinyinEngine$TrieNode;
.super Ljava/lang/Object;
.source "PinyinEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/cocoon/pinyin/PinyinEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TrieNode"
.end annotation


# instance fields
.field final children:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "Llocal/cocoon/pinyin/PinyinEngine$TrieNode;",
            ">;"
        }
    .end annotation
.end field

.field entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Llocal/cocoon/pinyin/PinyinEngine$Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;->children:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Llocal/cocoon/pinyin/PinyinEngine$1;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;-><init>()V

    return-void
.end method
