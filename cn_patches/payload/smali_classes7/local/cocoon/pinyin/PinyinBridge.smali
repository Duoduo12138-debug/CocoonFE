.class public final Llocal/cocoon/pinyin/PinyinBridge;
.super Ljava/lang/Object;
.source "PinyinBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/cocoon/pinyin/PinyinBridge$Session;
    }
.end annotation


# static fields
.field private static volatile engine:Llocal/cocoon/pinyin/PinyinEngine;

.field private static volatile loadError:Ljava/lang/String;

.field private static volatile loading:Z

.field private static final main:Landroid/os/Handler;

.field private static final sessions:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/inputmethodservice/InputMethodService;",
            "Llocal/cocoon/pinyin/PinyinBridge$Session;",
            ">;"
        }
    .end annotation
.end field

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Llocal/cocoon/pinyin/PinyinBridge;->sessions:Ljava/util/WeakHashMap;

    .line 23
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Llocal/cocoon/pinyin/PinyinBridge;->worker:Ljava/util/concurrent/ExecutorService;

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Llocal/cocoon/pinyin/PinyinBridge;->main:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Llocal/cocoon/pinyin/PinyinEngine;
    .locals 1

    .line 21
    sget-object v0, Llocal/cocoon/pinyin/PinyinBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    return-object v0
.end method

.method static synthetic access$1000(Landroid/inputmethodservice/InputMethodService;)V
    .locals 0

    .line 21
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    return-void
.end method

.method static synthetic access$102(Llocal/cocoon/pinyin/PinyinEngine;)Llocal/cocoon/pinyin/PinyinEngine;
    .locals 0

    .line 21
    sput-object p0, Llocal/cocoon/pinyin/PinyinBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    return-object p0
.end method

.method static synthetic access$1100(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-static {p0, p1}, Llocal/cocoon/pinyin/PinyinBridge;->commit(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$202(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    sput-object p0, Llocal/cocoon/pinyin/PinyinBridge;->loadError:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$302(Z)Z
    .locals 0

    .line 21
    sput-boolean p0, Llocal/cocoon/pinyin/PinyinBridge;->loading:Z

    return p0
.end method

.method static synthetic access$400()Ljava/util/WeakHashMap;
    .locals 1

    .line 21
    sget-object v0, Llocal/cocoon/pinyin/PinyinBridge;->sessions:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method static synthetic access$500(Landroid/inputmethodservice/InputMethodService;)V
    .locals 0

    .line 21
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->refresh(Landroid/inputmethodservice/InputMethodService;)V

    return-void
.end method

.method static synthetic access$600()Landroid/os/Handler;
    .locals 1

    .line 21
    sget-object v0, Llocal/cocoon/pinyin/PinyinBridge;->main:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700(Landroid/inputmethodservice/InputMethodService;)V
    .locals 0

    .line 21
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->toggle(Landroid/inputmethodservice/InputMethodService;)V

    return-void
.end method

.method static synthetic access$800(Landroid/inputmethodservice/InputMethodService;)V
    .locals 0

    .line 21
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->select(Landroid/inputmethodservice/InputMethodService;)V

    return-void
.end method

.method static synthetic access$900(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;
    .locals 0

    .line 21
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object p0

    return-object p0
.end method

.method public static backspace(Landroid/inputmethodservice/InputMethodService;)Z
    .locals 5

    .line 253
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 254
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 255
    :cond_0
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    iget-object v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    .line 256
    iput-boolean v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->refresh(Landroid/inputmethodservice/InputMethodService;)V

    return v4
.end method

.method public static beforeRaw(Landroid/inputmethodservice/InputMethodService;)V
    .locals 1

    .line 272
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->chooseFirst(Landroid/inputmethodservice/InputMethodService;)V

    .line 273
    :cond_0
    return-void
.end method

.method public static character(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V
    .locals 6

    .line 182
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 183
    :cond_0
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 184
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 185
    if-nez v1, :cond_1

    return-void

    .line 186
    :cond_1
    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->connection:Landroid/view/inputmethod/InputConnection;

    .line 187
    iget-boolean v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_6

    iget-boolean v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->allowed:Z

    if-eqz v2, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v3, :cond_6

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x61

    if-lt v4, v5, :cond_2

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x7a

    if-le v4, v5, :cond_4

    :cond_2
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x41

    if-lt v4, v5, :cond_3

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x5a

    if-le v4, v5, :cond_4

    :cond_3
    const-string v4, "\'"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "\u00fc"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 188
    :cond_4
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x30

    if-lt v1, v3, :cond_5

    return-void

    .line 189
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/16 v3, 0xfc

    const/16 v4, 0x76

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    .line 190
    iput-boolean v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    .line 192
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->refresh(Landroid/inputmethodservice/InputMethodService;)V

    return-void

    .line 194
    :cond_6
    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8

    .line 195
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->chooseFirst(Landroid/inputmethodservice/InputMethodService;)V

    return-void

    .line 196
    :cond_7
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->chooseFirst(Landroid/inputmethodservice/InputMethodService;)V

    .line 198
    :cond_8
    invoke-interface {v1, p1, v3}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 199
    return-void

    .line 182
    :cond_9
    :goto_0
    return-void
.end method

.method private static chooseFirst(Landroid/inputmethodservice/InputMethodService;)V
    .locals 3

    .line 243
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 244
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Llocal/cocoon/pinyin/PinyinBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    if-eqz v1, :cond_0

    sget-object v1, Llocal/cocoon/pinyin/PinyinBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    iget-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Llocal/cocoon/pinyin/PinyinEngine;->candidates(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    .line 245
    :cond_0
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_0
    invoke-static {p0, v0}, Llocal/cocoon/pinyin/PinyinBridge;->commit(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V

    .line 246
    return-void
.end method

.method private static commit(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V
    .locals 3

    .line 236
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 237
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 238
    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-interface {v1, p1, v2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->finishComposingText()Z

    .line 239
    :cond_0
    const-string p1, ""

    iput-object p1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    iget p1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->generation:I

    add-int/2addr p1, v2

    iput p1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->generation:I

    const/4 p1, 0x0

    iput-boolean p1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    iput p1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    .line 240
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    .line 241
    return-void
.end method

.method public static destroy(Landroid/inputmethodservice/InputMethodService;)V
    .locals 3

    .line 156
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 157
    :try_start_0
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    if-eqz v1, :cond_0

    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    iget-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 158
    :cond_0
    :goto_0
    const/4 v1, 0x0

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->placeholder:Landroid/view/View;

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->connection:Landroid/view/inputmethod/InputConnection;

    const-string v1, ""

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    iget v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->generation:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->generation:I

    .line 159
    const/4 v0, 0x0

    invoke-static {v0}, Llocal/cocoon/pinyin/SearchBridge;->setSystemImeVisible(Z)V

    .line 160
    sget-object v0, Llocal/cocoon/pinyin/PinyinBridge;->sessions:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    return-void
.end method

.method public static enter(Landroid/inputmethodservice/InputMethodService;)Z
    .locals 1

    .line 259
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 260
    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 261
    :cond_0
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->chooseFirst(Landroid/inputmethodservice/InputMethodService;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;
    .locals 4

    .line 44
    sget-object v0, Llocal/cocoon/pinyin/PinyinBridge;->sessions:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llocal/cocoon/pinyin/PinyinBridge$Session;

    .line 45
    if-nez v0, :cond_0

    .line 46
    new-instance v0, Llocal/cocoon/pinyin/PinyinBridge$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Llocal/cocoon/pinyin/PinyinBridge$Session;-><init>(Llocal/cocoon/pinyin/PinyinBridge$1;)V

    .line 47
    const-string v1, "local_pinyin"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/inputmethodservice/InputMethodService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "chinese"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    .line 48
    sget-object v1, Llocal/cocoon/pinyin/PinyinBridge;->sessions:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    :cond_0
    return-object v0
.end method

.method public static key(Landroid/inputmethodservice/InputMethodService;ILandroid/view/KeyEvent;)Z
    .locals 16

    .line 278
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v2

    .line 279
    const/4 v3, 0x0

    if-eqz p2, :cond_1

    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->isMetaPressed()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 280
    :cond_0
    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->beforeRaw(Landroid/inputmethodservice/InputMethodService;)V

    return v3

    .line 282
    :cond_1
    const/16 v4, 0x6d

    const/16 v5, 0x42

    const/16 v6, 0x3e

    const/16 v7, 0x67

    const/16 v8, 0x43

    const/16 v9, 0x36

    const/16 v10, 0x1d

    const/4 v11, 0x1

    if-eq v1, v4, :cond_4

    iget-boolean v12, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    if-eqz v12, :cond_3

    iget-boolean v12, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->allowed:Z

    if-eqz v12, :cond_3

    if-lt v1, v10, :cond_2

    if-le v1, v9, :cond_4

    :cond_2
    iget-object v12, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_3

    iget-boolean v12, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    if-nez v12, :cond_4

    if-eq v1, v7, :cond_4

    if-eq v1, v6, :cond_4

    if-eq v1, v5, :cond_4

    if-ne v1, v8, :cond_3

    goto :goto_0

    :cond_3
    move v12, v3

    goto :goto_1

    :cond_4
    :goto_0
    move v12, v11

    .line 283
    :goto_1
    if-nez v12, :cond_5

    return v3

    .line 284
    :cond_5
    if-eqz p2, :cond_b

    .line 285
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v12

    if-eqz v12, :cond_6

    return v11

    .line 286
    :cond_6
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v12

    if-lez v12, :cond_8

    if-ne v1, v8, :cond_7

    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->backspace(Landroid/inputmethodservice/InputMethodService;)Z

    :cond_7
    return v11

    .line 287
    :cond_8
    if-lt v1, v10, :cond_9

    if-le v1, v9, :cond_a

    :cond_9
    iget-wide v12, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->lastDown:J

    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getDownTime()J

    move-result-wide v14

    cmp-long v12, v12, v14

    if-nez v12, :cond_a

    iget v12, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->lastKey:I

    if-ne v12, v1, :cond_a

    return v11

    .line 288
    :cond_a
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getDownTime()J

    move-result-wide v12

    iput-wide v12, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->lastDown:J

    iput v1, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->lastKey:I

    .line 290
    :cond_b
    if-ne v1, v4, :cond_c

    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->toggle(Landroid/inputmethodservice/InputMethodService;)V

    return v11

    .line 291
    :cond_c
    iget-boolean v4, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    const/16 v12, 0x61

    if-eqz v4, :cond_18

    .line 292
    const/16 v4, 0x15

    if-eq v1, v4, :cond_15

    const/16 v13, 0x16

    if-ne v1, v13, :cond_d

    goto :goto_4

    .line 296
    :cond_d
    const/16 v4, 0x60

    if-eq v1, v4, :cond_13

    const/16 v4, 0x17

    if-eq v1, v4, :cond_13

    if-eq v1, v5, :cond_13

    if-ne v1, v6, :cond_e

    goto :goto_3

    .line 297
    :cond_e
    if-eq v1, v12, :cond_12

    const/16 v4, 0x6f

    if-eq v1, v4, :cond_12

    if-eq v1, v7, :cond_12

    const/4 v4, 0x4

    if-ne v1, v4, :cond_f

    goto :goto_2

    .line 298
    :cond_f
    if-ne v1, v8, :cond_10

    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->backspace(Landroid/inputmethodservice/InputMethodService;)Z

    return v11

    .line 299
    :cond_10
    if-lt v1, v10, :cond_11

    if-gt v1, v9, :cond_11

    iput-boolean v3, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    add-int/2addr v1, v12

    sub-int/2addr v1, v10

    int-to-char v1, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Llocal/cocoon/pinyin/PinyinBridge;->character(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V

    return v11

    .line 300
    :cond_11
    return v11

    .line 297
    :cond_12
    :goto_2
    iput-boolean v3, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    return v11

    .line 296
    :cond_13
    :goto_3
    iget-object v1, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_14

    iget-object v1, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    iget v2, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Llocal/cocoon/pinyin/PinyinBridge;->commit(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V

    :cond_14
    return v11

    .line 293
    :cond_15
    :goto_4
    iget-object v3, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_17

    iget v5, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    if-ne v1, v4, :cond_16

    add-int/lit8 v1, v3, -0x1

    goto :goto_5

    :cond_16
    move v1, v11

    :goto_5
    add-int/2addr v5, v1

    rem-int/2addr v5, v3

    iput v5, v2, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    .line 294
    :cond_17
    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    return v11

    .line 302
    :cond_18
    if-ne v1, v7, :cond_19

    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->select(Landroid/inputmethodservice/InputMethodService;)V

    return v11

    .line 303
    :cond_19
    if-eq v1, v6, :cond_1d

    if-ne v1, v5, :cond_1a

    goto :goto_6

    .line 304
    :cond_1a
    if-ne v1, v8, :cond_1b

    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->backspace(Landroid/inputmethodservice/InputMethodService;)Z

    move-result v0

    return v0

    .line 305
    :cond_1b
    if-lt v1, v10, :cond_1c

    if-gt v1, v9, :cond_1c

    add-int/2addr v1, v12

    sub-int/2addr v1, v10

    int-to-char v1, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Llocal/cocoon/pinyin/PinyinBridge;->character(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V

    return v11

    .line 306
    :cond_1c
    return v3

    .line 303
    :cond_1d
    :goto_6
    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->chooseFirst(Landroid/inputmethodservice/InputMethodService;)V

    return v11
.end method

.method private static load(Landroid/inputmethodservice/InputMethodService;)V
    .locals 2

    .line 53
    sget-object v0, Llocal/cocoon/pinyin/PinyinBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    if-nez v0, :cond_1

    sget-boolean v0, Llocal/cocoon/pinyin/PinyinBridge;->loading:Z

    if-nez v0, :cond_1

    sget-object v0, Llocal/cocoon/pinyin/PinyinBridge;->loadError:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Llocal/cocoon/pinyin/PinyinBridge;->loading:Z

    .line 55
    sget-object v0, Llocal/cocoon/pinyin/PinyinBridge;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Llocal/cocoon/pinyin/PinyinBridge$1;

    invoke-direct {v1, p0}, Llocal/cocoon/pinyin/PinyinBridge$1;-><init>(Landroid/inputmethodservice/InputMethodService;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 65
    return-void

    .line 53
    :cond_1
    :goto_0
    return-void
.end method

.method public static openCandidates(Landroid/inputmethodservice/InputMethodService;)Z
    .locals 2

    .line 264
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 265
    iget-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    if-eqz v1, :cond_1

    iget-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->allowed:Z

    if-eqz v1, :cond_1

    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 266
    :cond_0
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->select(Landroid/inputmethodservice/InputMethodService;)V

    const/4 p0, 0x1

    return p0

    .line 265
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static override(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)Z
    .locals 0

    .line 269
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->openCandidates(Landroid/inputmethodservice/InputMethodService;)Z

    move-result p0

    return p0
.end method

.method private static refresh(Landroid/inputmethodservice/InputMethodService;)V
    .locals 4

    .line 201
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 202
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    .line 203
    iget v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->generation:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->generation:I

    .line 204
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    const/4 v3, 0x0

    iput v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    .line 205
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    .line 206
    sget-object v0, Llocal/cocoon/pinyin/PinyinBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    if-eqz v0, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 207
    :cond_0
    sget-object v0, Llocal/cocoon/pinyin/PinyinBridge;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Llocal/cocoon/pinyin/PinyinBridge$4;

    invoke-direct {v3, v1, p0, v2}, Llocal/cocoon/pinyin/PinyinBridge$4;-><init>(Ljava/lang/String;Landroid/inputmethodservice/InputMethodService;I)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 215
    return-void

    .line 206
    :cond_1
    :goto_0
    return-void
.end method

.method private static render(Landroid/inputmethodservice/InputMethodService;)V
    .locals 8

    .line 217
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 218
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->preview:Landroid/widget/TextView;

    if-nez v1, :cond_0

    return-void

    .line 219
    :cond_0
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->mode:Landroid/widget/Button;

    iget-boolean v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    if-eqz v2, :cond_1

    const-string v2, "\u4e2d / \u82f1"

    goto :goto_0

    :cond_1
    const-string v2, "\u82f1 / \u4e2d"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 220
    sget-object v1, Llocal/cocoon/pinyin/PinyinBridge;->loadError:Ljava/lang/String;

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bcd\u5e93\u52a0\u8f7d\u5931\u8d25 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Llocal/cocoon/pinyin/PinyinBridge;->loadError:Ljava/lang/String;

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_2
    sget-object v1, Llocal/cocoon/pinyin/PinyinBridge;->engine:Llocal/cocoon/pinyin/PinyinEngine;

    if-nez v1, :cond_3

    const-string v1, "\u6b63\u5728\u52a0\u8f7d\u79bb\u7ebf\u8bcd\u5e93\u2026"

    goto :goto_2

    :cond_3
    iget-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->allowed:Z

    if-nez v1, :cond_4

    const-string v1, "\u5f53\u524d\u5b57\u6bb5\u4f7f\u7528\u82f1\u6587"

    goto :goto_2

    :cond_4
    iget-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    if-nez v1, :cond_5

    const-string v1, "\u82f1\u6587 \u00b7 Select\u5207\u4e2d\u6587"

    goto :goto_2

    :cond_5
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "\u62fc\u97f3 \u00b7 Select\u5207\u4e2d\u82f1 \u00b7 R1\u9009\u8bcd"

    goto :goto_2

    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    if-eqz v2, :cond_7

    const-string v2, "  \u2190/\u2192\u9009\u8bcd \u00b7 A\u786e\u8ba4 \u00b7 B\u8fd4\u56de"

    goto :goto_1

    :cond_7
    const-string v2, "  \u7a7a\u683c\u9009\u9996\u8bcd \u00b7 R1\u9009\u8bcd"

    goto :goto_1

    .line 221
    :goto_2
    iget-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->preview:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 223
    const/4 v1, 0x0

    move v2, v1

    :goto_3
    iget-object v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_a

    .line 224
    nop

    .line 225
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 226
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 227
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextSize(F)V

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setFocusable(Z)V

    .line 228
    const/16 v4, 0x2b

    const/16 v6, 0x34

    const/16 v7, 0x12

    invoke-static {v7, v4, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 229
    iget-boolean v4, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    if-eqz v4, :cond_8

    iget v4, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    if-ne v2, v4, :cond_8

    const/16 v4, 0xe2

    const/16 v6, 0xc2

    const/16 v7, 0x6f

    invoke-static {v7, v4, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 230
    :cond_8
    new-instance v4, Llocal/cocoon/pinyin/PinyinBridge$5;

    invoke-direct {v4, p0, v2}, Llocal/cocoon/pinyin/PinyinBridge$5;-><init>(Landroid/inputmethodservice/InputMethodService;I)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 231
    iget-object v4, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->row:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    iget-boolean v4, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    if-eqz v4, :cond_9

    iget v4, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    if-ne v2, v4, :cond_9

    new-instance v2, Llocal/cocoon/pinyin/PinyinBridge$6;

    invoke-direct {v2, v3}, Llocal/cocoon/pinyin/PinyinBridge$6;-><init>(Landroid/view/View;)V

    invoke-virtual {v3, v2}, Landroid/widget/Button;->post(Ljava/lang/Runnable;)Z

    .line 223
    :cond_9
    move v2, v5

    goto/16 :goto_3

    .line 234
    :cond_a
    return-void
.end method

.method public static reset(Landroid/inputmethodservice/InputMethodService;)V
    .locals 2

    .line 174
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 175
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->connection:Landroid/view/inputmethod/InputConnection;

    if-eqz v1, :cond_0

    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->connection:Landroid/view/inputmethod/InputConnection;

    invoke-interface {v1}, Landroid/view/inputmethod/InputConnection;->finishComposingText()Z

    .line 176
    :cond_0
    const-string v1, ""

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    iget v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->generation:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->generation:I

    const/4 v1, 0x0

    iput v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->index:I

    iput-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    .line 177
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->choices:Ljava/util/List;

    const/4 v1, 0x0

    iput-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->connection:Landroid/view/inputmethod/InputConnection;

    .line 178
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    if-eqz v1, :cond_1

    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 179
    :cond_1
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    .line 180
    return-void
.end method

.method public static resume(Landroid/inputmethodservice/InputMethodService;)V
    .locals 8

    .line 163
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 164
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    if-eqz v1, :cond_0

    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    .line 165
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 166
    nop

    .line 167
    :try_start_0
    const-class v1, Landroid/view/View;

    const-string v3, "getDisplay"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getMode"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getPhysicalWidth"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const/16 v1, 0x4d8

    :goto_0
    move v3, v1

    .line 168
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/16 v6, 0x28

    const/4 v7, -0x3

    const/4 v4, -0x2

    const/16 v5, 0x7f6

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 169
    const/16 v2, 0x50

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    iget-object v0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    invoke-interface {v2, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    :cond_0
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    .line 172
    return-void
.end method

.method private static routeLowerScreen(Landroid/inputmethodservice/InputMethodService;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 105
    return-object p1
.end method

.method private static routeLowerScreenDisabled(Landroid/inputmethodservice/InputMethodService;Landroid/view/View;)Landroid/view/View;
    .locals 17

    .line 108
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "CocoonPinyin"

    invoke-static/range {p0 .. p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v3

    .line 110
    :try_start_0
    const-string v4, "AYN Thor"

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    return-object v1

    .line 111
    :cond_0
    const-string v4, "android.provider.Settings"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 112
    const-string v5, "canDrawOverlays"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    const/4 v9, 0x0

    aput-object v8, v7, v9

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    filled-new-array/range {p0 .. p0}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_1

    return-object v1

    .line 113
    :cond_1
    const-string v4, "display"

    invoke-virtual {v0, v4}, Landroid/inputmethodservice/InputMethodService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 114
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v8, "getDisplays"

    new-array v10, v9, [Ljava/lang/Class;

    invoke-virtual {v5, v8, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v8, v9, [Ljava/lang/Object;

    invoke-virtual {v5, v4, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Landroid/view/Display;

    .line 115
    nop

    .line 116
    array-length v5, v4

    move-object v10, v7

    move v8, v9

    :goto_0
    if-ge v8, v5, :cond_3

    aget-object v11, v4, v8

    invoke-virtual {v11}, Landroid/view/Display;->getDisplayId()I

    move-result v12

    if-eqz v12, :cond_2

    const-string v12, "Screen-2"

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    const-string v14, "getName"

    new-array v15, v9, [Ljava/lang/Class;

    invoke-virtual {v13, v14, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v13

    new-array v14, v9, [Ljava/lang/Object;

    invoke-virtual {v13, v11, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    move-object v10, v11

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 117
    :cond_3
    if-nez v10, :cond_4

    return-object v1

    .line 118
    :cond_4
    const-class v4, Landroid/content/Context;

    const-string v5, "createDisplayContext"

    new-array v8, v6, [Ljava/lang/Class;

    const-class v11, Landroid/view/Display;

    aput-object v11, v8, v9

    invoke-virtual {v4, v5, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/Context;

    .line 119
    const-string v5, "window"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/WindowManager;

    .line 120
    invoke-virtual/range {p0 .. p0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    .line 121
    const v8, 0x7f0800c5

    invoke-virtual {v5, v8}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v1, v8, v11}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const v8, 0x7f0800c6

    invoke-virtual {v5, v8}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v8, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 122
    const-string v5, "androidx.lifecycle.o0"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v8, "k"

    const/4 v11, 0x2

    new-array v11, v11, [Ljava/lang/Class;

    const-class v12, Landroid/view/View;

    aput-object v12, v11, v9

    const-string v9, "androidx.lifecycle.v"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v11, v6

    invoke-virtual {v5, v8, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    const/16 v15, 0x28

    const/16 v16, -0x3

    const/16 v12, 0x4d8

    const/4 v13, -0x2

    const/16 v14, 0x7f6

    move-object v11, v5

    invoke-direct/range {v11 .. v16}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 124
    const/16 v7, 0x50

    iput v7, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const-string v7, "Cocoon Pinyin Lower Screen"

    invoke-virtual {v5, v7}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 125
    invoke-interface {v4, v1, v5}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v4, v3, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    .line 126
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setMinimumHeight(I)V

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v4, v3, Llocal/cocoon/pinyin/PinyinBridge$Session;->placeholder:Landroid/view/View;

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Keyboard routed to lower display "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v10}, Landroid/view/Display;->getDisplayId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    return-object v4

    .line 129
    :catch_0
    move-exception v0

    const-string v3, "Lower-display route failed; using normal IME"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private static select(Landroid/inputmethodservice/InputMethodService;)V
    .locals 2

    .line 248
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 249
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 250
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->selecting:Z

    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    .line 251
    return-void
.end method

.method public static selection(Landroid/inputmethodservice/InputMethodService;IIII)V
    .locals 0

    .line 275
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object p1

    iget-object p1, p1, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->reset(Landroid/inputmethodservice/InputMethodService;)V

    .line 276
    :cond_0
    return-void
.end method

.method public static start(Landroid/inputmethodservice/InputMethodService;Landroid/view/inputmethod/EditorInfo;)V
    .locals 5

    .line 139
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->reset(Landroid/inputmethodservice/InputMethodService;)V

    .line 140
    if-eqz p1, :cond_0

    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v1, 0x12000000

    or-int/2addr v0, v1

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 141
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/inputmethodservice/InputMethodService;->setExtractViewShown(Z)V

    .line 142
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->updateFullscreenMode()V

    .line 143
    if-eqz p1, :cond_1

    iget v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v2, 0x10000000

    or-int/2addr v1, v2

    iput v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    invoke-virtual {p0, v0}, Landroid/inputmethodservice/InputMethodService;->setExtractViewShown(Z)V

    .line 144
    :cond_1
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->updateFullscreenMode()V

    .line 145
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v1

    .line 146
    if-nez p1, :cond_2

    move v2, v0

    goto :goto_0

    :cond_2
    iget v2, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 147
    :goto_0
    if-nez p1, :cond_3

    const/4 p1, 0x0

    goto :goto_1

    :cond_3
    iget-object p1, p1, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    .line 148
    :goto_1
    const/4 v3, 0x1

    if-eqz p1, :cond_4

    const-string v4, "rip.moth.cocoonshell"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    move p1, v3

    goto :goto_2

    :cond_4
    move p1, v0

    :goto_2
    invoke-static {p1}, Llocal/cocoon/pinyin/SearchBridge;->setSystemImeVisible(Z)V

    .line 149
    and-int/lit8 p1, v2, 0xf

    and-int/lit16 v2, v2, 0xff0

    .line 150
    if-eqz p1, :cond_6

    if-ne p1, v3, :cond_5

    const/16 p1, 0x80

    if-eq v2, p1, :cond_5

    const/16 p1, 0x90

    if-eq v2, p1, :cond_5

    const/16 p1, 0xe0

    if-eq v2, p1, :cond_5

    goto :goto_3

    :cond_5
    move v3, v0

    :cond_6
    :goto_3
    iput-boolean v3, v1, Llocal/cocoon/pinyin/PinyinBridge$Session;->allowed:Z

    .line 151
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object p1

    iput-object p1, v1, Llocal/cocoon/pinyin/PinyinBridge$Session;->connection:Landroid/view/inputmethod/InputConnection;

    .line 152
    iget-object p1, v1, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    if-eqz p1, :cond_7

    iget-object p1, v1, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_7

    iget-object p1, v1, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 153
    :cond_7
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->load(Landroid/inputmethodservice/InputMethodService;)V

    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    .line 154
    return-void
.end method

.method private static toggle(Landroid/inputmethodservice/InputMethodService;)V
    .locals 3

    .line 132
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 133
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->buffer:Ljava/lang/String;

    invoke-static {p0, v1}, Llocal/cocoon/pinyin/PinyinBridge;->commit(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;)V

    .line 134
    :cond_0
    iget-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    .line 135
    const-string v1, "local_pinyin"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/inputmethodservice/InputMethodService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "chinese"

    iget-boolean v0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->chinese:Z

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 136
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    .line 137
    return-void
.end method

.method public static wrap(Landroid/inputmethodservice/InputMethodService;Landroid/view/View;)Landroid/view/View;
    .locals 10

    .line 67
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->get(Landroid/inputmethodservice/InputMethodService;)Llocal/cocoon/pinyin/PinyinBridge$Session;

    move-result-object v0

    .line 68
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/inputmethodservice/InputMethodService;->setExtractViewShown(Z)V

    .line 69
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->load(Landroid/inputmethodservice/InputMethodService;)V

    .line 70
    iget-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    iget-object v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->placeholder:Landroid/view/View;

    if-eqz p0, :cond_0

    iget-object p0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->placeholder:Landroid/view/View;

    goto :goto_0

    :cond_0
    iget-object p0, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    :goto_0
    return-object p0

    .line 71
    :cond_1
    iget-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    if-eqz v2, :cond_2

    iget-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_2

    :try_start_0
    iget-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    iget-object v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    invoke-interface {v2, v3}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    :goto_1
    const/4 v2, 0x0

    iput-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->overlayManager:Landroid/view/WindowManager;

    iput-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->placeholder:Landroid/view/View;

    .line 72
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 73
    :cond_3
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 74
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 75
    const/16 v4, 0xf1

    const/16 v5, 0xf4

    const/16 v6, 0xed

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 76
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 77
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 78
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->mode:Landroid/widget/Button;

    .line 79
    iget-object v5, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->mode:Landroid/widget/Button;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTextSize(F)V

    .line 80
    iget-object v5, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->mode:Landroid/widget/Button;

    invoke-virtual {v5, v1}, Landroid/widget/Button;->setFocusable(Z)V

    .line 81
    iget-object v5, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->mode:Landroid/widget/Button;

    new-instance v6, Llocal/cocoon/pinyin/PinyinBridge$2;

    invoke-direct {v6, p0}, Llocal/cocoon/pinyin/PinyinBridge$2;-><init>(Landroid/inputmethodservice/InputMethodService;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    iget-object v5, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->mode:Landroid/widget/Button;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->preview:Landroid/widget/TextView;

    .line 84
    iget-object v5, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->preview:Landroid/widget/TextView;

    const/16 v6, 0x2d

    const/16 v8, 0x37

    const/16 v9, 0x14

    invoke-static {v9, v6, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 85
    iget-object v5, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->preview:Landroid/widget/TextView;

    const/high16 v6, 0x41880000    # 17.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 86
    iget-object v5, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->preview:Landroid/widget/TextView;

    const/16 v6, 0xc

    const/16 v8, 0x8

    const/16 v9, 0xa

    invoke-virtual {v5, v6, v9, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 87
    iget-object v5, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->preview:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 89
    const-string v6, "\u9009\u8bcd R1"

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v1}, Landroid/widget/Button;->setFocusable(Z)V

    .line 90
    new-instance v6, Llocal/cocoon/pinyin/PinyinBridge$3;

    invoke-direct {v6, p0}, Llocal/cocoon/pinyin/PinyinBridge$3;-><init>(Landroid/inputmethodservice/InputMethodService;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v4, Landroid/widget/HorizontalScrollView;

    invoke-direct {v4, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {v4, v3}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 95
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->row:Landroid/widget/LinearLayout;

    .line 96
    iget-object v3, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    iget-object v1, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->row:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    iput-object v2, v0, Llocal/cocoon/pinyin/PinyinBridge$Session;->root:Landroid/widget/LinearLayout;

    .line 101
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->render(Landroid/inputmethodservice/InputMethodService;)V

    .line 102
    return-object v2
.end method
