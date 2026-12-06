.class final Llocal/cocoon/pinyin/PinyinBridge$Session;
.super Ljava/lang/Object;
.source "PinyinBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/cocoon/pinyin/PinyinBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field allowed:Z

.field buffer:Ljava/lang/String;

.field chinese:Z

.field choices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field connection:Landroid/view/inputmethod/InputConnection;

.field generation:I

.field index:I

.field lastDown:J

.field lastKey:I

.field mode:Landroid/widget/Button;

.field overlayManager:Landroid/view/WindowManager;

.field placeholder:Landroid/view/View;

.field preview:Landroid/widget/TextView;

.field root:Landroid/widget/LinearLayout;

.field row:Landroid/widget/LinearLayout;

.field selecting:Z


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const-string v0, ""

    iput-object v0, p0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    .line 31
    const/4 v0, 0x1

    iput-boolean v0, p0, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    iput-boolean v0, p0, Llocal/cocoon/pinyin/PinyinBridge$Session;->allowed:Z

    .line 33
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Llocal/cocoon/pinyin/PinyinBridge$Session;->lastDown:J

    .line 34
    const/4 v0, -0x1

    iput v0, p0, Llocal/cocoon/pinyin/PinyinBridge$Session;->lastKey:I

    .line 35
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Llocal/cocoon/pinyin/PinyinBridge$1;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Llocal/cocoon/pinyin/PinyinBridge$Session;-><init>()V

    return-void
.end method
