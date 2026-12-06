.class public final Llocal/cocoon/pinyin/PinyinEngine;
.super Ljava/lang/Object;
.source "PinyinEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/cocoon/pinyin/PinyinEngine$TrieNode;,
        Llocal/cocoon/pinyin/PinyinEngine$Entry;,
        Llocal/cocoon/pinyin/PinyinEngine$Path;
    }
.end annotation


# static fields
.field private static final MAX_CANDIDATES:I = 0x28

.field private static final MAX_PATHS_PER_POSITION:I = 0x60

.field private static final MAX_PHRASE_PARTS:I = 0x10


# instance fields
.field private final exact:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Llocal/cocoon/pinyin/PinyinEngine$Entry;",
            ">;>;"
        }
    .end annotation
.end field

.field private final initials:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Llocal/cocoon/pinyin/PinyinEngine$Entry;",
            ">;>;"
        }
    .end annotation
.end field

.field private final trie:Llocal/cocoon/pinyin/PinyinEngine$TrieNode;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Llocal/cocoon/pinyin/PinyinEngine;->exact:Ljava/util/Map;

    .line 51
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Llocal/cocoon/pinyin/PinyinEngine;->initials:Ljava/util/Map;

    .line 52
    new-instance v0, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;-><init>(Llocal/cocoon/pinyin/PinyinEngine$1;)V

    iput-object v0, p0, Llocal/cocoon/pinyin/PinyinEngine;->trie:Llocal/cocoon/pinyin/PinyinEngine$TrieNode;

    .line 56
    if-eqz p1, :cond_e

    .line 57
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 59
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    if-eqz p1, :cond_9

    .line 60
    const-string v3, "\\t"

    const/4 v4, -0x1

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 61
    array-length v3, p1

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 62
    :cond_1
    const/4 v3, 0x2

    aget-object v4, p1, v3

    invoke-static {v4}, Llocal/cocoon/pinyin/PinyinEngine;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 63
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_2

    goto :goto_0

    .line 66
    :cond_2
    const/4 v5, 0x1

    :try_start_0
    aget-object v6, p1, v5

    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    nop

    .line 70
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-static {v6, v7}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v8

    if-nez v8, :cond_0

    const-wide/16 v8, 0x0

    cmpg-double v8, v6, v8

    if-gez v8, :cond_3

    goto :goto_0

    .line 71
    :cond_3
    iget-object v8, p0, Llocal/cocoon/pinyin/PinyinEngine;->exact:Ljava/util/Map;

    invoke-interface {v8, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    .line 72
    if-nez v8, :cond_4

    .line 73
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 74
    iget-object v9, p0, Llocal/cocoon/pinyin/PinyinEngine;->exact:Ljava/util/Map;

    invoke-interface {v9, v4, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    :cond_4
    new-instance v4, Llocal/cocoon/pinyin/PinyinEngine$Entry;

    aget-object v9, p1, v2

    invoke-direct {v4, v9, v6, v7}, Llocal/cocoon/pinyin/PinyinEngine$Entry;-><init>(Ljava/lang/String;D)V

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    aget-object v3, p1, v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\s+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 78
    array-length v4, v3

    if-le v4, v5, :cond_8

    .line 79
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 80
    array-length v8, v3

    move v9, v2

    :goto_1
    if-ge v9, v8, :cond_6

    aget-object v10, v3, v9

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_5

    invoke-virtual {v10, v2}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 81
    :cond_6
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 82
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v5, :cond_8

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x10

    if-gt v4, v5, :cond_8

    .line 83
    iget-object v4, p0, Llocal/cocoon/pinyin/PinyinEngine;->initials:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 84
    if-nez v4, :cond_7

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, p0, Llocal/cocoon/pinyin/PinyinEngine;->initials:Ljava/util/Map;

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    :cond_7
    new-instance v3, Llocal/cocoon/pinyin/PinyinEngine$Entry;

    aget-object p1, p1, v2

    invoke-direct {v3, p1, v6, v7}, Llocal/cocoon/pinyin/PinyinEngine$Entry;-><init>(Ljava/lang/String;D)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    :cond_8
    goto/16 :goto_0

    .line 67
    :catch_0
    move-exception p1

    .line 68
    goto/16 :goto_0

    .line 89
    :cond_9
    new-instance p1, Llocal/cocoon/pinyin/PinyinEngine$1;

    invoke-direct {p1, p0}, Llocal/cocoon/pinyin/PinyinEngine$1;-><init>(Llocal/cocoon/pinyin/PinyinEngine;)V

    .line 94
    iget-object v0, p0, Llocal/cocoon/pinyin/PinyinEngine;->initials:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_2

    .line 95
    :cond_a
    iget-object v0, p0, Llocal/cocoon/pinyin/PinyinEngine;->exact:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 96
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 97
    iget-object v4, p0, Llocal/cocoon/pinyin/PinyinEngine;->trie:Llocal/cocoon/pinyin/PinyinEngine$TrieNode;

    .line 98
    move v5, v2

    :goto_4
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_c

    .line 99
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v6

    .line 100
    iget-object v7, v4, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;->children:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;

    .line 101
    if-nez v7, :cond_b

    .line 102
    new-instance v7, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;

    invoke-direct {v7, v1}, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;-><init>(Llocal/cocoon/pinyin/PinyinEngine$1;)V

    .line 103
    iget-object v4, v4, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;->children:Ljava/util/Map;

    invoke-interface {v4, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v4, v7

    goto :goto_5

    .line 101
    :cond_b
    move-object v4, v7

    .line 105
    :goto_5
    nop

    .line 98
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 107
    :cond_c
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    iput-object v3, v4, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;->entries:Ljava/util/List;

    .line 108
    goto :goto_3

    .line 109
    :cond_d
    return-void

    .line 56
    :cond_e
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "stream"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static insertBounded(Ljava/util/List;Llocal/cocoon/pinyin/PinyinEngine$Path;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Llocal/cocoon/pinyin/PinyinEngine$Path;",
            ">;",
            "Llocal/cocoon/pinyin/PinyinEngine$Path;",
            ")V"
        }
    .end annotation

    .line 179
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 180
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llocal/cocoon/pinyin/PinyinEngine$Path;

    .line 181
    iget-object v2, v1, Llocal/cocoon/pinyin/PinyinEngine$Path;->text:Ljava/lang/String;

    iget-object v3, p1, Llocal/cocoon/pinyin/PinyinEngine$Path;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 182
    iget-wide v2, p1, Llocal/cocoon/pinyin/PinyinEngine$Path;->score:D

    iget-wide v4, v1, Llocal/cocoon/pinyin/PinyinEngine$Path;->score:D

    cmpg-double v1, v2, v4

    if-gtz v1, :cond_0

    return-void

    .line 183
    :cond_0
    invoke-interface {p0, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 184
    goto :goto_1

    .line 179
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 187
    :cond_2
    :goto_1
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 188
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0xc0

    if-le p1, v0, :cond_3

    .line 189
    new-instance p1, Llocal/cocoon/pinyin/PinyinEngine$4;

    invoke-direct {p1}, Llocal/cocoon/pinyin/PinyinEngine$4;-><init>()V

    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 194
    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0x60

    if-le p1, v0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-interface {p0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_2

    .line 196
    :cond_3
    return-void
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 199
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 200
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xfc

    const/16 v1, 0x76

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 202
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 203
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 204
    const/16 v4, 0x27

    if-eq v3, v4, :cond_4

    const/16 v4, 0x2019

    if-eq v3, v4, :cond_4

    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 205
    :cond_1
    const/16 v4, 0x61

    if-lt v3, v4, :cond_2

    const/16 v4, 0x7a

    if-le v3, v4, :cond_3

    :cond_2
    if-ne v3, v1, :cond_4

    :cond_3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 202
    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 207
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public candidates(Ljava/lang/String;)Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 113
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Llocal/cocoon/pinyin/PinyinEngine;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 114
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 115
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0x28

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 116
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 117
    iget-object v5, v0, Llocal/cocoon/pinyin/PinyinEngine;->exact:Ljava/util/Map;

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 118
    if-eqz v5, :cond_2

    .line 119
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Llocal/cocoon/pinyin/PinyinEngine$Entry;

    .line 120
    iget-object v7, v6, Llocal/cocoon/pinyin/PinyinEngine$Entry;->word:Ljava/lang/String;

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_1

    .line 121
    iget-object v6, v6, Llocal/cocoon/pinyin/PinyinEngine$Entry;->word:Ljava/lang/String;

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ne v6, v3, :cond_1

    return-object v2

    .line 124
    :cond_1
    goto :goto_0

    .line 127
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_7

    .line 128
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 129
    iget-object v7, v0, Llocal/cocoon/pinyin/PinyinEngine;->initials:Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v9, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v5, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 130
    :cond_4
    new-instance v7, Llocal/cocoon/pinyin/PinyinEngine$2;

    invoke-direct {v7, v0}, Llocal/cocoon/pinyin/PinyinEngine$2;-><init>(Llocal/cocoon/pinyin/PinyinEngine;)V

    invoke-static {v5, v7}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 131
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Llocal/cocoon/pinyin/PinyinEngine$Entry;

    .line 132
    iget-object v8, v7, Llocal/cocoon/pinyin/PinyinEngine$Entry;->word:Ljava/lang/String;

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_5

    iget-object v7, v7, Llocal/cocoon/pinyin/PinyinEngine$Entry;->word:Ljava/lang/String;

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    :cond_5
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-ne v7, v3, :cond_6

    return-object v2

    .line 134
    :cond_6
    goto :goto_2

    .line 136
    :cond_7
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    return-object v2

    .line 137
    :cond_8
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v7, 0x30

    if-le v5, v7, :cond_9

    return-object v2

    .line 139
    :cond_9
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v5, v6

    new-array v5, v5, [Ljava/util/List;

    .line 140
    const/4 v7, 0x0

    move v8, v7

    :goto_3
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    if-gt v8, v9, :cond_a

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    aput-object v9, v5, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 141
    :cond_a
    aget-object v8, v5, v7

    new-instance v9, Llocal/cocoon/pinyin/PinyinEngine$Path;

    const-string v10, ""

    const-wide/16 v11, 0x0

    invoke-direct {v9, v10, v11, v12, v7}, Llocal/cocoon/pinyin/PinyinEngine$Path;-><init>(Ljava/lang/String;DI)V

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    move v8, v7

    :goto_4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v8, v9, :cond_12

    .line 143
    aget-object v9, v5, v8

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_b

    move v7, v6

    goto/16 :goto_a

    .line 144
    :cond_b
    iget-object v9, v0, Llocal/cocoon/pinyin/PinyinEngine;->trie:Llocal/cocoon/pinyin/PinyinEngine$TrieNode;

    .line 145
    move v10, v8

    :goto_5
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v10, v11, :cond_11

    .line 146
    iget-object v9, v9, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;->children:Ljava/util/Map;

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v11

    invoke-interface {v9, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;

    .line 147
    if-nez v9, :cond_c

    move v7, v6

    goto/16 :goto_a

    .line 148
    :cond_c
    iget-object v11, v9, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;->entries:Ljava/util/List;

    if-nez v11, :cond_d

    move v7, v6

    goto/16 :goto_9

    .line 149
    :cond_d
    aget-object v11, v5, v8

    .line 150
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    const/16 v13, 0x60

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 151
    move v13, v7

    :goto_6
    if-ge v13, v12, :cond_10

    .line 152
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Llocal/cocoon/pinyin/PinyinEngine$Path;

    .line 153
    iget v15, v14, Llocal/cocoon/pinyin/PinyinEngine$Path;->parts:I

    const/16 v3, 0x10

    if-lt v15, v3, :cond_e

    move v7, v6

    move-object/from16 v18, v11

    move/from16 v17, v12

    goto :goto_8

    .line 154
    :cond_e
    iget-object v3, v9, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;->entries:Ljava/util/List;

    iget-object v15, v9, Llocal/cocoon/pinyin/PinyinEngine$TrieNode;->entries:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    const/16 v6, 0x8

    invoke-static {v6, v15}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-interface {v3, v7, v6}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Llocal/cocoon/pinyin/PinyinEngine$Entry;

    .line 155
    new-instance v15, Llocal/cocoon/pinyin/PinyinEngine$Path;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v3

    iget-object v3, v14, Llocal/cocoon/pinyin/PinyinEngine$Path;->text:Ljava/lang/String;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v7, v6, Llocal/cocoon/pinyin/PinyinEngine$Entry;->word:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v7, v11

    move/from16 v17, v12

    iget-wide v11, v14, Llocal/cocoon/pinyin/PinyinEngine$Path;->score:D

    move-object/from16 v18, v7

    iget-wide v6, v6, Llocal/cocoon/pinyin/PinyinEngine$Entry;->frequency:D

    .line 156
    invoke-static {v6, v7}, Ljava/lang/Math;->log1p(D)D

    move-result-wide v6

    add-double/2addr v11, v6

    iget v6, v14, Llocal/cocoon/pinyin/PinyinEngine$Path;->parts:I

    const/4 v7, 0x1

    add-int/2addr v6, v7

    invoke-direct {v15, v3, v11, v12, v6}, Llocal/cocoon/pinyin/PinyinEngine$Path;-><init>(Ljava/lang/String;DI)V

    .line 157
    add-int/lit8 v3, v10, 0x1

    aget-object v3, v5, v3

    invoke-static {v3, v15}, Llocal/cocoon/pinyin/PinyinEngine;->insertBounded(Ljava/util/List;Llocal/cocoon/pinyin/PinyinEngine$Path;)V

    .line 158
    move-object/from16 v3, v16

    move/from16 v12, v17

    move-object/from16 v11, v18

    const/4 v7, 0x0

    goto :goto_7

    .line 154
    :cond_f
    move-object/from16 v18, v11

    move/from16 v17, v12

    const/4 v7, 0x1

    .line 151
    :goto_8
    add-int/lit8 v13, v13, 0x1

    move v6, v7

    move/from16 v12, v17

    move-object/from16 v11, v18

    const/16 v3, 0x28

    const/4 v7, 0x0

    goto/16 :goto_6

    :cond_10
    move v7, v6

    .line 145
    :goto_9
    add-int/lit8 v10, v10, 0x1

    move v6, v7

    const/16 v3, 0x28

    const/4 v7, 0x0

    goto/16 :goto_5

    :cond_11
    move v7, v6

    .line 142
    :goto_a
    add-int/lit8 v8, v8, 0x1

    move v6, v7

    const/16 v3, 0x28

    const/4 v7, 0x0

    goto/16 :goto_4

    .line 162
    :cond_12
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    aget-object v1, v5, v1

    .line 163
    new-instance v3, Llocal/cocoon/pinyin/PinyinEngine$3;

    invoke-direct {v3, v0}, Llocal/cocoon/pinyin/PinyinEngine$3;-><init>(Llocal/cocoon/pinyin/PinyinEngine;)V

    invoke-static {v1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 170
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llocal/cocoon/pinyin/PinyinEngine$Path;

    .line 171
    iget v5, v3, Llocal/cocoon/pinyin/PinyinEngine$Path;->parts:I

    const/4 v6, 0x2

    if-lt v5, v6, :cond_15

    iget-object v5, v3, Llocal/cocoon/pinyin/PinyinEngine$Path;->text:Ljava/lang/String;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_13

    goto :goto_b

    .line 172
    :cond_13
    iget-object v3, v3, Llocal/cocoon/pinyin/PinyinEngine$Path;->text:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/16 v5, 0x28

    if-ne v3, v5, :cond_14

    goto :goto_c

    .line 174
    :cond_14
    goto :goto_b

    .line 171
    :cond_15
    const/16 v5, 0x28

    goto :goto_b

    .line 175
    :cond_16
    :goto_c
    return-object v2
.end method
