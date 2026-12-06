.class Llocal/cocoon/pinyin/PinyinEngine$3;
.super Ljava/lang/Object;
.source "PinyinEngine.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llocal/cocoon/pinyin/PinyinEngine;->candidates(Ljava/lang/String;)Ljava/util/List;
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


# instance fields
.field final synthetic this$0:Llocal/cocoon/pinyin/PinyinEngine;


# direct methods
.method constructor <init>(Llocal/cocoon/pinyin/PinyinEngine;)V
    .locals 0

    .line 163
    iput-object p1, p0, Llocal/cocoon/pinyin/PinyinEngine$3;->this$0:Llocal/cocoon/pinyin/PinyinEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 163
    check-cast p1, Llocal/cocoon/pinyin/PinyinEngine$Path;

    check-cast p2, Llocal/cocoon/pinyin/PinyinEngine$Path;

    invoke-virtual {p0, p1, p2}, Llocal/cocoon/pinyin/PinyinEngine$3;->compare(Llocal/cocoon/pinyin/PinyinEngine$Path;Llocal/cocoon/pinyin/PinyinEngine$Path;)I

    move-result p1

    return p1
.end method

.method public compare(Llocal/cocoon/pinyin/PinyinEngine$Path;Llocal/cocoon/pinyin/PinyinEngine$Path;)I
    .locals 4

    .line 165
    iget-wide v0, p2, Llocal/cocoon/pinyin/PinyinEngine$Path;->score:D

    iget-wide v2, p1, Llocal/cocoon/pinyin/PinyinEngine$Path;->score:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Double;->compare(DD)I

    move-result v0

    .line 166
    if-eqz v0, :cond_0

    return v0

    .line 167
    :cond_0
    iget-object p1, p1, Llocal/cocoon/pinyin/PinyinEngine$Path;->text:Ljava/lang/String;

    iget-object p2, p2, Llocal/cocoon/pinyin/PinyinEngine$Path;->text:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method
