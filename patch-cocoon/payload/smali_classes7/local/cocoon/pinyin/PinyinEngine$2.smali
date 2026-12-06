.class Llocal/cocoon/pinyin/PinyinEngine$2;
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
        "Llocal/cocoon/pinyin/PinyinEngine$Entry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Llocal/cocoon/pinyin/PinyinEngine;


# direct methods
.method constructor <init>(Llocal/cocoon/pinyin/PinyinEngine;)V
    .locals 0

    .line 130
    iput-object p1, p0, Llocal/cocoon/pinyin/PinyinEngine$2;->this$0:Llocal/cocoon/pinyin/PinyinEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 130
    check-cast p1, Llocal/cocoon/pinyin/PinyinEngine$Entry;

    check-cast p2, Llocal/cocoon/pinyin/PinyinEngine$Entry;

    invoke-virtual {p0, p1, p2}, Llocal/cocoon/pinyin/PinyinEngine$2;->compare(Llocal/cocoon/pinyin/PinyinEngine$Entry;Llocal/cocoon/pinyin/PinyinEngine$Entry;)I

    move-result p1

    return p1
.end method

.method public compare(Llocal/cocoon/pinyin/PinyinEngine$Entry;Llocal/cocoon/pinyin/PinyinEngine$Entry;)I
    .locals 2

    .line 130
    iget-wide v0, p2, Llocal/cocoon/pinyin/PinyinEngine$Entry;->frequency:D

    iget-wide p1, p1, Llocal/cocoon/pinyin/PinyinEngine$Entry;->frequency:D

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Double;->compare(DD)I

    move-result p1

    return p1
.end method
