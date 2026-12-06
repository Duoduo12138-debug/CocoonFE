# SearchBridge 去 UI 的 smali 替换

目标文件：
`smali_classes7/local/cocoon/pinyin/SearchBridge.smali`

## 1. render

整段替换 `.method private static render()V`：

```smali
.method private static render()V
    .locals 3

    sget-object v0, Llocal/cocoon/pinyin/SearchBridge;->words:Ljava/util/List;

    sget v1, Llocal/cocoon/pinyin/SearchBridge;->index:I

    sget-boolean v2, Llocal/cocoon/pinyin/SearchBridge;->selecting:Z

    invoke-static {v0, v1, v2}, Llocal/cocoon/pinyin/PinyinCandidateStore;->publish(Ljava/util/List;IZ)V

    return-void
.end method
```

## 2. hide

整段替换 `.method private static hide()V`：

```smali
.method private static hide()V
    .locals 1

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
```

> 如果 `hide()` 仍被 `CocoonInputMethodService` 跨类调用，把 `.method private static` 改成
> `.method public static`，调用点不需要动。

## 3. attach

在 `.method public static attach(Ljava/lang/Object;Z)V` 中删除：

```smali
invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->ensureShown()V
```

以及任何 `keepAlive()` 调用。其余反射逻辑（`textState` / `changedState` / `rawState` / `words`）不动。

## 4. input / key / backspace / confirm / selectCurrent

删除这些方法里的：

```smali
invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->keepAlive()V
invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->ensureShown()V
```

`query()` / `render()` 保留，候选数据仍然来自 `PinyinEngine`。

## 5. 整段删除的字段

```smali
.field private static final IDLE_TIMEOUT:J = 0x1f40L
.field private static final KEYBOARD_TOP_RATIO:F = 0.537f
.field private static box:Landroid/widget/LinearLayout;
.field private static context:Landroid/content/Context;
.field private static final handler:Landroid/os/Handler;
.field private static host:Landroid/view/View;
.field private static label:Landroid/widget/TextView;
.field private static lastAlive:J
.field private static mode:Landroid/widget/Button;
.field private static popup:Landroid/widget/PopupWindow;
.field private static row:Landroid/widget/LinearLayout;
.field private static final watchdog:Ljava/lang/Runnable;
```

## 6. 整段删除的方法

```smali
.method private static card(F)Landroid/graphics/drawable/Drawable;
.method private static ensureShown()V
.method private static keepAlive()V
.method private static show()V
```

`hide()` 不是删除，是按上面第 2 节重写。
`access$000/100/200/300/400/800/900/1000` 这些为旧 UI 内部类服务的 synthetic 方法一并删除；
如果删除内部类后 `access$` 仍被其他类引用，保留方法但改成空实现不是本次方案，应同步改调用点。

## 7. 整段删除的内部类

```
SearchBridge$1.smali   // watchdog，8 秒超时
SearchBridge$2.smali   // ensureShown 的 post
SearchBridge$6.smali   // 旧“中/英”按钮
SearchBridge$7.smali   // 旧“R1 选词”按钮
```

保留 `SearchBridge$3/$4/$5/$8`：它们是 `attach` 的 Compose 状态监听和 `render` 调用。

## 8. 删除后的调用链

```
SearchBridge.input / key / backspace / query
  -> words / index / selecting
  -> render()
  -> PinyinCandidateStore.publish(...)
  -> w8.g.a 的 LazyRow 重组

SearchBridge.hide()
  -> PinyinCandidateStore.clear()
  -> 下一帧 LazyRow 不再进入组合
```
