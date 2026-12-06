# 两个键盘宿主的状态接线

两条键盘都调用同一个 `qb.z.l(...)` / `qb.z.b(...)`，所以只需要把它们的
`List<String>` 参数从“各自 remember 的本地状态”改成 `PinyinCandidateStore.candidates`。

---

## A. IME 键盘：`eg.a`

文件：
`smali_classes4/eg/a.smali`

方法：
`.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;`

### 当前代码（`.line 380`，smali 文件行 804 附近）

```smali
.line 380
iget-object v2, v1, Lrip/moth/cocoonshell/ui/keyboard/CocoonInputMethodService;->m:Ly0/e1;

.line 382
invoke-virtual {v2}, Ly0/e1;->getValue()Ljava/lang/Object;

move-result-object v2

.line 386
move-object/from16 v18, v2
```

`v18` 后面作为 `qb.z.l(...)` 的第 12 个参数
（`.line 508` 的 `invoke-static/range {v6 .. v27}`）传入，最终成为
`qb.z.b(List, ...)` 的候选列表。

### 改成

```smali
.line 380
sget-object v2, Llocal/cocoon/pinyin/PinyinCandidateStore;->INSTANCE:Llocal/cocoon/pinyin/PinyinCandidateStore;

iget-object v2, v2, Llocal/cocoon/pinyin/PinyinCandidateStore;->candidates:Ly0/e1;

.line 382
invoke-virtual {v2}, Ly0/e1;->getValue()Ljava/lang/Object;

move-result-object v2

.line 386
move-object/from16 v18, v2
```

之后 `v18` 的用法完全不变。`CocoonInputMethodService.m` 可以保留给原生英文候选逻辑，
但 IME 键盘不再读它；如果确认没有其他消费点，再按“旧 UI 清理”单独删。

---

## B. 搜索页键盘：`w8.g`

文件：
`smali/w8/g.smali`

方法：
`.method public static final a(ZLjava/lang/String;Ljb/c;Ljb/c;Ljb/a;Ljb/c;Ljb/a;Ljb/a;ZLjava/lang/String;Leg/l0;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljb/c;Ly0/e0;III)V`

### 当前代码（`.line 86-88` 附近）

```smali
.line 86
sget-object v4, Lta/r;->a:Lta/r;

invoke-static {v4}, Ly0/p;->F(Ljava/lang/Object;)Ly0/e1;

move-result-object v4

.line 87
invoke-virtual {v0, v4}, Ly0/e0;->m0(Ljava/lang/Object;)V

.line 88
:cond_43
move-object/from16 v36, v4

check-cast v36, Ly0/v0;
```

`v36` 在 `.line 153` 被 `getValue()` 读成 `List`，然后作为
`qb.z.l(...)` 的第 12 个参数（`.line 170`）传入。

### 改成

```smali
.line 86
sget-object v4, Llocal/cocoon/pinyin/PinyinCandidateStore;->INSTANCE:Llocal/cocoon/pinyin/PinyinCandidateStore;

iget-object v4, v4, Llocal/cocoon/pinyin/PinyinCandidateStore;->candidates:Ly0/e1;

.line 87
nop

.line 88
:cond_43
move-object/from16 v36, v4

check-cast v36, Ly0/v0;
```

这里删掉了 `remember` 的 `m0` 写入，因为 `PinyinCandidateStore.candidates`
是进程级状态，不随这个 Composable 的 composition 重建；`v36` 后续的
`getValue()` / `qb.z.l(...)` 参数位置完全不变。

---

## C. 为什么不用改 `qb.z`

`qb.z.b(...)` 已经是官方 LazyRow：

```smali
.method public static final b(Ljava/util/List;IZLjb/c;Leg/m0;Lo1/p;Ly0/e0;I)V
```

`qb.z.l(...)` 里 `.line 68` 先做：

```smali
invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z
```

`.line 70` 只在非空时调用 `qb.z.b(...)`。所以：

- `candidates.value = listOf("你", "尼", "泥")` -> LazyRow 进入组合；
- `candidates.value = emptyList()` -> LazyRow 下一帧直接不进入组合。

不需要新增 `visible` 布尔值，也不需要在 `qb.z` 里插第二个 LazyRow。
