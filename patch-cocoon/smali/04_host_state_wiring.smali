# 04_host_state_wiring.smali
# 不是可独立汇编的类，而是两处宿主接线补丁实体。
# patch_cocoon.py 按特征字符串定位，不依赖行号；行号仅用于 review。

# ---------------------------------------------------------------------------
# [1] eg/a.smali  （IME ComposeView 宿主）
# 文件: smali_classes4/eg/a.smali
# 方法: .method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
# 原指令（约 line 804）:
#   iget-object v2, v1, Lrip/moth/cocoonshell/ui/keyboard/CocoonInputMethodService;->m:Ly0/e1;
# 说明: v1 = CocoonInputMethodService，v2 = 原 MutableState；后续 806 getValue，
#       810 move-object/from16 v18, v2，1072 作为 qb/z.l 的候选 List 参数。
# 替换为：
# ---------------------------------------------------------------------------
    sget-object v2, Llocal/cocoon/pinyin/PinyinCandidateStore;->INSTANCE:Llocal/cocoon/pinyin/PinyinCandidateStore;

    iget-object v2, v2, Llocal/cocoon/pinyin/PinyinCandidateStore;->candidates:Ly0/e1;

# ---------------------------------------------------------------------------
# [2] w8/g.smali  （搜索页键盘宿主）
# 文件: smali/w8/g.smali
# 方法: .method public static final a(...)V
# 原指令序列（约 line 12663）:
#   .line 86
#   sget-object v4, Lta/r;->a:Lta/r;
#   invoke-static {v4}, Ly0/p;->F(Ljava/lang/Object;)Ly0/e1;
#   move-result-object v4
#   .line 87
#   invoke-virtual {v0, v4}, Ly0/e0;->m0(Ljava/lang/Object;)V
# 说明: v4 是局部 MutableState，随后 12672 move-object/from16 v36, v4；
#       13620 作为 qb/z.l 的候选 List 参数。
# 替换为：
# ---------------------------------------------------------------------------
    .line 86
    sget-object v4, Llocal/cocoon/pinyin/PinyinCandidateStore;->INSTANCE:Llocal/cocoon/pinyin/PinyinCandidateStore;

    iget-object v4, v4, Llocal/cocoon/pinyin/PinyinCandidateStore;->candidates:Ly0/e1;

    .line 87
    nop
