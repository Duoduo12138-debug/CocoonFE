.class public final Llocal/cocoon/pinyin/SearchBridge;
.super Ljava/lang/Object;
.source "SearchBridge.java"


# static fields
.field private static final IDLE_TIMEOUT:J = 0x1f40L

.field private static final KEYBOARD_TOP_RATIO:F = 0.537f

.field private static box:Landroid/widget/LinearLayout;

.field private static buffer:Ljava/lang/String;

.field private static changedState:Ljava/lang/Object;

.field private static chinese:Z

.field private static context:Landroid/content/Context;

.field private static volatile engine:Llocal/cocoon/pinyin/PinyinEngine;

.field private static final handler:Landroid/os/Handler;

.field private static host:Landroid/view/View;

.field private static index:I

.field private static label:Landroid/widget/TextView;

.field private static lastAlive:J

.field private static lastComposer:Ljava/lang/Object;

.field private static lastVisible:Z

.field private static loading:Z

.field private static mode:Landroid/widget/Button;

.field private static popup:Landroid/widget/PopupWindow;

.field private static rawState:Ljava/lang/Object;

.field private static row:Landroid/widget/LinearLayout;

.field private static selecting:Z

.field private static systemImeVisible:Z

.field private static textState:Ljava/lang/Object;

.field private static final watchdog:Ljava/lang/Runnable;

.field private static words:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    const-string v0, ""

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, Llocal/cocoon/pinyin/SearchBridge;->chinese:Z

    .line 17
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->handler:Landroid/os/Handler;

    .line 22
    new-instance v0, Llocal/cocoon/pinyin/SearchBridge$1;

    invoke-direct {v0}, Llocal/cocoon/pinyin/SearchBridge$1;-><init>()V

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->watchdog:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/widget/PopupWindow;
    .locals 1

    .line 13
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    return-object v0
.end method

.method static synthetic access$100()J
    .locals 2

    .line 13
    sget-wide v0, Llocal/cocoon/pinyin/SearchBridge;->lastAlive:J

    return-wide v0
.end method

.method static synthetic access$1000()Z
    .locals 1

    .line 13
    sget-boolean v0, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    return v0
.end method

.method static synthetic access$1002(Z)Z
    .locals 0

    .line 13
    sput-boolean p0, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    return p0
.end method

.method static synthetic access$1100(Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-static {p0}, Llocal/cocoon/pinyin/SearchBridge;->commit(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200()V
    .locals 0

    .line 13
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->hide()V

    return-void
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .locals 1

    .line 13
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$400()V
    .locals 0

    .line 13
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->show()V

    return-void
.end method

.method static synthetic access$500()Ljava/lang/Object;
    .locals 1

    .line 13
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->lastComposer:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 13
    sget-boolean v0, Llocal/cocoon/pinyin/SearchBridge;->lastVisible:Z

    return v0
.end method

.method static synthetic access$702(Llocal/cocoon/pinyin/PinyinEngine;)Llocal/cocoon/pinyin/PinyinEngine;
    .locals 0

    .line 13
    sput-object p0, Llocal/cocoon/pinyin/SearchBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    return-object p0
.end method

.method static synthetic access$800()Z
    .locals 1

    .line 13
    sget-boolean v0, Llocal/cocoon/pinyin/SearchBridge;->chinese:Z

    return v0
.end method

.method static synthetic access$802(Z)Z
    .locals 0

    .line 13
    sput-boolean p0, Llocal/cocoon/pinyin/SearchBridge;->chinese:Z

    return p0
.end method

.method static synthetic access$900()V
    .locals 0

    .line 13
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->render()V

    return-void
.end method

.method public static attach(Ljava/lang/Object;Z)V
    .locals 6

    .line 31
    if-nez p1, :cond_0

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->hide()V

    return-void

    .line 32
    :cond_0
    sput-object p0, Llocal/cocoon/pinyin/SearchBridge;->lastComposer:Ljava/lang/Object;

    sput-boolean p1, Llocal/cocoon/pinyin/SearchBridge;->lastVisible:Z

    .line 33
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->keepAlive()V

    .line 34
    sget-boolean p1, Llocal/cocoon/pinyin/SearchBridge;->systemImeVisible:Z

    if-eqz p1, :cond_1

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->hide()V

    return-void

    .line 36
    :cond_1
    :try_start_0
    const-string p1, "androidx.compose.ui.platform.AndroidCompositionLocals_androidKt"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 37
    const-string v0, "b"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 38
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "j"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-string v4, "y0.l1"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 39
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    .line 40
    move-object p1, p0

    :goto_0
    instance-of v0, p1, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_2

    instance-of v0, p1, Landroid/app/Activity;

    if-nez v0, :cond_2

    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_0

    .line 41
    :cond_2
    instance-of v0, p1, Landroid/app/Activity;

    if-nez v0, :cond_3

    return-void

    .line 42
    :cond_3
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 43
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->host:Landroid/view/View;

    if-eq v0, p1, :cond_4

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->hide()V

    sput-object p0, Llocal/cocoon/pinyin/SearchBridge;->context:Landroid/content/Context;

    sput-object p1, Llocal/cocoon/pinyin/SearchBridge;->host:Landroid/view/View;

    .line 44
    :cond_4
    sget-object p1, Llocal/cocoon/pinyin/SearchBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    if-nez p1, :cond_5

    sget-boolean p1, Llocal/cocoon/pinyin/SearchBridge;->loading:Z

    if-nez p1, :cond_5

    sput-boolean v2, Llocal/cocoon/pinyin/SearchBridge;->loading:Z

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Llocal/cocoon/pinyin/SearchBridge$4;

    invoke-direct {v0, p0}, Llocal/cocoon/pinyin/SearchBridge$4;-><init>(Landroid/content/Context;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 45
    :cond_5
    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    if-nez p0, :cond_6

    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->handler:Landroid/os/Handler;

    new-instance p1, Llocal/cocoon/pinyin/SearchBridge$5;

    invoke-direct {p1}, Llocal/cocoon/pinyin/SearchBridge$5;-><init>()V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    :cond_6
    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "CocoonPinyin"

    const-string v0, "search attach"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 47
    :goto_1
    return-void
.end method

.method public static backspace()Z
    .locals 4

    .line 96
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->keepAlive()V

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    sget-object v2, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->query()V

    return v3
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    const-string v0, "jb.c"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "invoke"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static card(F)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 49
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 50
    const/16 v1, 0xf9

    const/16 v2, 0xfb

    const/16 v3, 0xf7

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v1, p0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p0, v1

    float-to-int p0, p0

    const/16 v1, 0xd6

    const/16 v2, 0xdd

    const/16 v3, 0xce

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 51
    return-object v0
.end method

.method private static commit(Ljava/lang/String;)V
    .locals 7

    .line 87
    :try_start_0
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->textState:Ljava/lang/Object;

    invoke-static {v0}, Llocal/cocoon/pinyin/SearchBridge;->value(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 88
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->changedState:Ljava/lang/Object;

    invoke-static {v0}, Llocal/cocoon/pinyin/SearchBridge;->value(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 89
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, p0}, Llocal/cocoon/pinyin/SearchBridge;->call(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    .line 90
    :cond_0
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->textState:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "setValue"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    array-length v5, v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_3

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->textState:Ljava/lang/Object;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v4, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    :goto_2
    nop

    .line 93
    const-string p0, ""

    sput-object p0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    sput-boolean v1, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    sput-object p0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->render()V

    .line 94
    return-void

    .line 90
    :cond_3
    :try_start_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "query state is not mutable"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 92
    :catch_0
    move-exception p0

    const-string v0, "CocoonPinyin"

    const-string v1, "search commit"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static confirm()V
    .locals 2

    .line 97
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_0
    invoke-static {v0}, Llocal/cocoon/pinyin/SearchBridge;->commit(Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->hide()V

    return-void
.end method

.method private static ensureShown()V
    .locals 0

    # patch_cocoon: disabled legacy UI
    return-void
.end method
.method public static hide()V
    .locals 1

    # patch_cocoon: headless hide
    invoke-static {}, Llocal/cocoon/pinyin/PinyinCandidateStore;->clear()V

    const-string v0, ""

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    sput v0, Llocal/cocoon/pinyin/SearchBridge;->index:I

    sget-object v0, Lta/r;->a:Lta/r;

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    return-void
.end method
.method public static input(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 2

    .line 75
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->keepAlive()V

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->ensureShown()V

    .line 76
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->context:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    if-nez p3, :cond_0

    goto/16 :goto_1

    .line 77
    :cond_0
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->textState:Ljava/lang/Object;

    if-eq v0, p2, :cond_1

    const-string v0, ""

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    sput-object p2, Llocal/cocoon/pinyin/SearchBridge;->textState:Ljava/lang/Object;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p2

    sput-object p2, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    .line 78
    :cond_1
    sput-object p0, Llocal/cocoon/pinyin/SearchBridge;->rawState:Ljava/lang/Object;

    sput-object p1, Llocal/cocoon/pinyin/SearchBridge;->changedState:Ljava/lang/Object;

    .line 79
    sget-boolean p0, Llocal/cocoon/pinyin/SearchBridge;->chinese:Z

    if-nez p0, :cond_2

    return v1

    .line 80
    :cond_2
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_7

    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 p2, 0x61

    if-lt p0, p2, :cond_3

    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 p2, 0x7a

    if-le p0, p2, :cond_5

    :cond_3
    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 p2, 0x41

    if-lt p0, p2, :cond_4

    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 p2, 0x5a

    if-le p0, p2, :cond_5

    :cond_4
    const-string p0, "\'"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    :cond_5
    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p2, 0x30

    if-ge p0, p2, :cond_6

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p2, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    :cond_6
    sput-boolean v1, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->query()V

    return p1

    .line 81
    :cond_7
    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_9

    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_8

    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    goto :goto_0

    :cond_8
    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :goto_0
    invoke-static {p0}, Llocal/cocoon/pinyin/SearchBridge;->commit(Ljava/lang/String;)V

    const-string p0, " "

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    return p1

    .line 82
    :cond_9
    return v1

    .line 76
    :cond_a
    :goto_1
    return v1
.end method

.method private static keepAlive()V
    .locals 0

    # patch_cocoon: disabled legacy UI
    return-void
.end method
.method public static key(I)Z
    .locals 4

    .line 98
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->keepAlive()V

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x6d

    const/4 v2, 0x1

    if-ne p0, v0, :cond_1

    sget-boolean p0, Llocal/cocoon/pinyin/SearchBridge;->chinese:Z

    xor-int/2addr p0, v2

    sput-boolean p0, Llocal/cocoon/pinyin/SearchBridge;->chinese:Z

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->render()V

    return v2

    :cond_1
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 99
    :cond_2
    const/16 v0, 0x67

    if-ne p0, v0, :cond_3

    sget-boolean p0, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    xor-int/2addr p0, v2

    sput-boolean p0, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->render()V

    return v2

    .line 100
    :cond_3
    sget-boolean v0, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    if-eqz v0, :cond_c

    const/16 v0, 0x15

    if-eq p0, v0, :cond_a

    const/16 v3, 0x16

    if-ne p0, v3, :cond_4

    goto :goto_2

    :cond_4
    const/16 v0, 0x60

    if-eq p0, v0, :cond_8

    const/16 v0, 0x17

    if-eq p0, v0, :cond_8

    const/16 v0, 0x42

    if-ne p0, v0, :cond_5

    goto :goto_1

    :cond_5
    const/16 v0, 0x61

    if-eq p0, v0, :cond_6

    const/16 v0, 0x6f

    if-ne p0, v0, :cond_c

    :cond_6
    sput-boolean v1, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    :cond_7
    :goto_0
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->render()V

    return v2

    :cond_8
    :goto_1
    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_9

    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    sget v0, Llocal/cocoon/pinyin/SearchBridge;->index:I

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Llocal/cocoon/pinyin/SearchBridge;->commit(Ljava/lang/String;)V

    :cond_9
    return v2

    :cond_a
    :goto_2
    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    sget v1, Llocal/cocoon/pinyin/SearchBridge;->index:I

    if-ne p0, v0, :cond_b

    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, v2

    goto :goto_3

    :cond_b
    move p0, v2

    :goto_3
    add-int/2addr v1, p0

    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    rem-int/2addr v1, p0

    sput v1, Llocal/cocoon/pinyin/SearchBridge;->index:I

    goto :goto_0

    .line 101
    :cond_c
    return v1
.end method

.method private static query()V
    .locals 2

    .line 84
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {v0, v1}, Llocal/cocoon/pinyin/PinyinEngine;->candidates(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :goto_0
    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    const/4 v0, 0x0

    sput v0, Llocal/cocoon/pinyin/SearchBridge;->index:I

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->render()V

    return-void
.end method

.method private static render()V
    .locals 3

    # patch_cocoon: headless render
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    sget v1, Llocal/cocoon/pinyin/SearchBridge;->index:I

    sget-boolean v2, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    invoke-static {v0, v1, v2}, Llocal/cocoon/pinyin/PinyinCandidateStore;->publish(Ljava/util/List;IZ)V

    return-void
.end method
.method public static selectCurrent()Z
    .locals 1

    .line 95
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->keepAlive()V

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_1

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->render()V

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public static setSystemImeVisible(Z)V
    .locals 1

    .line 29
    sput-boolean p0, Llocal/cocoon/pinyin/SearchBridge;->systemImeVisible:Z

    if-eqz p0, :cond_0

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->hide()V

    return-void

    :cond_0
    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->lastComposer:Ljava/lang/Object;

    if-eqz p0, :cond_1

    sget-object p0, Llocal/cocoon/pinyin/SearchBridge;->handler:Landroid/os/Handler;

    new-instance v0, Llocal/cocoon/pinyin/SearchBridge$3;

    invoke-direct {v0}, Llocal/cocoon/pinyin/SearchBridge$3;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method private static show()V
    .locals 0

    # patch_cocoon: disabled legacy UI
    return-void
.end method
.method private static value(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 72
    const-string v0, "y0.i2"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getValue"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
