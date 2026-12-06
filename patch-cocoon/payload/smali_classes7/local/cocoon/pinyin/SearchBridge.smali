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
    .locals 2

    .line 28
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    if-nez v0, :cond_1

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->host:Landroid/view/View;

    if-eqz v0, :cond_1

    sget-boolean v0, Llocal/cocoon/pinyin/SearchBridge;->systemImeVisible:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->handler:Landroid/os/Handler;

    new-instance v1, Llocal/cocoon/pinyin/SearchBridge$2;

    invoke-direct {v1}, Llocal/cocoon/pinyin/SearchBridge$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private static hide()V
    .locals 2

    .line 104
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->handler:Landroid/os/Handler;

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->label:Landroid/widget/TextView;

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->row:Landroid/widget/LinearLayout;

    const-string v0, ""

    sput-object v0, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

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
    .locals 4

    .line 27
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Llocal/cocoon/pinyin/SearchBridge;->lastAlive:J

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->handler:Landroid/os/Handler;

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_1

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->handler:Landroid/os/Handler;

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->watchdog:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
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
    .locals 7

    .line 103
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->label:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->mode:Landroid/widget/Button;

    sget-boolean v1, Llocal/cocoon/pinyin/SearchBridge;->chinese:Z

    if-eqz v1, :cond_1

    const-string v1, "\u4e2d / \u82f1"

    goto :goto_0

    :cond_1
    const-string v1, "\u82f1 / \u4e2d"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->label:Landroid/widget/TextView;

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\u62fc\u97f3 \u00b7 R1\u9009\u8bcd"

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Llocal/cocoon/pinyin/SearchBridge;->buffer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    if-eqz v2, :cond_3

    const-string v2, "  \u5de6\u53f3\u9009\u62e9 / A\u786e\u8ba4"

    goto :goto_1

    :cond_3
    const-string v2, ""

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    sget-object v2, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_5

    sget-object v2, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Landroid/widget/Button;

    sget-object v4, Llocal/cocoon/pinyin/SearchBridge;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v5, v1, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v0}, Landroid/widget/Button;->setFocusable(Z)V

    sget-boolean v4, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    if-eqz v4, :cond_4

    sget v4, Llocal/cocoon/pinyin/SearchBridge;->index:I

    if-ne v4, v1, :cond_4

    const/16 v1, 0xe2

    const/16 v4, 0xc2

    const/16 v6, 0x6f

    invoke-static {v6, v1, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setBackgroundColor(I)V

    :cond_4
    new-instance v1, Llocal/cocoon/pinyin/SearchBridge$8;

    invoke-direct {v1, v2}, Llocal/cocoon/pinyin/SearchBridge$8;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v1, v5

    goto :goto_3

    :cond_5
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
    .locals 12

    .line 55
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->host:Landroid/view/View;

    if-eqz v0, :cond_1

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->host:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 56
    :cond_0
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 57
    new-instance v1, Landroid/widget/LinearLayout;

    sget-object v2, Llocal/cocoon/pinyin/SearchBridge;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v1, Llocal/cocoon/pinyin/SearchBridge;->box:Landroid/widget/LinearLayout;

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->box:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->box:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->box:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v3, v0

    float-to-int v3, v3

    invoke-virtual {v1, v3, v2, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 58
    new-instance v1, Landroid/widget/Button;

    sget-object v4, Llocal/cocoon/pinyin/SearchBridge;->context:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sput-object v1, Llocal/cocoon/pinyin/SearchBridge;->mode:Landroid/widget/Button;

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->mode:Landroid/widget/Button;

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setTextSize(F)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->mode:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setMinWidth(I)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->mode:Landroid/widget/Button;

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float/2addr v5, v0

    float-to-int v5, v5

    invoke-virtual {v1, v5, v2, v5, v2}, Landroid/widget/Button;->setPadding(IIII)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->mode:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setFocusable(Z)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->mode:Landroid/widget/Button;

    new-instance v6, Llocal/cocoon/pinyin/SearchBridge$6;

    invoke-direct {v6}, Llocal/cocoon/pinyin/SearchBridge$6;-><init>()V

    invoke-virtual {v1, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->box:Landroid/widget/LinearLayout;

    sget-object v6, Llocal/cocoon/pinyin/SearchBridge;->mode:Landroid/widget/Button;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    new-instance v1, Landroid/widget/TextView;

    sget-object v6, Llocal/cocoon/pinyin/SearchBridge;->context:Landroid/content/Context;

    invoke-direct {v1, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v1, Llocal/cocoon/pinyin/SearchBridge;->label:Landroid/widget/TextView;

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->label:Landroid/widget/TextView;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->label:Landroid/widget/TextView;

    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->label:Landroid/widget/TextView;

    const/16 v7, 0x2d

    const/16 v10, 0x37

    const/16 v11, 0x14

    invoke-static {v11, v7, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->label:Landroid/widget/TextView;

    invoke-virtual {v1, v3, v2, v5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->box:Landroid/widget/LinearLayout;

    sget-object v3, Llocal/cocoon/pinyin/SearchBridge;->label:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    new-instance v1, Landroid/widget/HorizontalScrollView;

    sget-object v3, Llocal/cocoon/pinyin/SearchBridge;->context:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v3, Landroid/widget/LinearLayout;

    sget-object v7, Llocal/cocoon/pinyin/SearchBridge;->context:Landroid/content/Context;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v3, Llocal/cocoon/pinyin/SearchBridge;->row:Landroid/widget/LinearLayout;

    sget-object v3, Llocal/cocoon/pinyin/SearchBridge;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget-object v3, Llocal/cocoon/pinyin/SearchBridge;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    sget-object v3, Llocal/cocoon/pinyin/SearchBridge;->box:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    new-instance v1, Landroid/widget/Button;

    sget-object v3, Llocal/cocoon/pinyin/SearchBridge;->context:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setTextSize(F)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v1, v5, v2, v5, v2}, Landroid/widget/Button;->setPadding(IIII)V

    const-string v3, "R1\u9009\u8bcd"

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setFocusable(Z)V

    new-instance v3, Llocal/cocoon/pinyin/SearchBridge$7;

    invoke-direct {v3}, Llocal/cocoon/pinyin/SearchBridge$7;-><init>()V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v3, Llocal/cocoon/pinyin/SearchBridge;->box:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->host:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3f70a3d7    # 0.94f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 63
    const/high16 v3, 0x42500000    # 52.0f

    mul-float/2addr v3, v0

    float-to-int v3, v3

    .line 64
    new-instance v4, Landroid/widget/PopupWindow;

    sget-object v5, Llocal/cocoon/pinyin/SearchBridge;->box:Landroid/widget/LinearLayout;

    invoke-direct {v4, v5, v1, v3, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    sput-object v4, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    .line 65
    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    invoke-static {v0}, Llocal/cocoon/pinyin/SearchBridge;->card(F)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 66
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v6}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v6}, Landroid/widget/PopupWindow;->setClippingEnabled(Z)V

    .line 67
    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->host:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f0978d5    # 0.537f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 68
    sget-object v1, Llocal/cocoon/pinyin/SearchBridge;->popup:Landroid/widget/PopupWindow;

    sget-object v3, Llocal/cocoon/pinyin/SearchBridge;->host:Landroid/view/View;

    const/16 v4, 0x51

    invoke-virtual {v1, v3, v4, v2, v0}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 69
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->keepAlive()V

    .line 70
    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->render()V

    .line 71
    return-void

    .line 55
    :cond_1
    :goto_0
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
