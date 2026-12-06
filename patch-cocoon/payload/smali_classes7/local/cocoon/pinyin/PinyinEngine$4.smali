.class Llocal/cocoon/pinyin/PinyinEngine$4;
.super Ljava/lang/Object;
.source "PinyinEngine.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/PinyinEngine;->insertBounded(Ljava/util/List;Llocal/cocoon/pinyin/PinyinEngine$Path;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Llocal/cocoon/pinyin/PinyinEngine$Path;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 189
    check-cast p1, Llocal/cocoon/pinyin/PinyinEngine$Path;

    check-cast p2, Llocal/cocoon/pinyin/PinyinEngine$Path;

    invoke-virtual {p0, p1, p2}, Llocal/cocoon/pinyin/PinyinEngine$4;->compare(Llocal/cocoon/pinyin/PinyinEngine$Path;Llocal/cocoon/pinyin/PinyinEngine$Path;)I

    move-result p1

    return p1
.end method

.method public compare(Llocal/cocoon/pinyin/PinyinEngine$Path;Llocal/cocoon/pinyin/PinyinEngine$Path;)I
    .locals 2

    .line 191
    iget-wide v0, p2, Llocal/cocoon/pinyin/PinyinEngine$Path;->score:D

    iget-wide p1, p1, Llocal/cocoon/pinyin/PinyinEngine$Path;->score:D

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Double;->compare(DD)I

    move-result p1

    return p1
.end method
