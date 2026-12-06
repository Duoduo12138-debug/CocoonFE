# 05_CocoonInputMethodService_hooks.smali
# 生命周期注入片段；finish 片段同时用于 onFinishInput / onFinishInputView。

    # patch_cocoon: lifecycle start
    invoke-static {p0, p1}, Llocal/cocoon/pinyin/PinyinBridge;->start(Landroid/inputmethodservice/InputMethodService;Landroid/view/inputmethod/EditorInfo;)V

    # patch_cocoon: lifecycle start view
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->resume(Landroid/inputmethodservice/InputMethodService;)V

    # patch_cocoon: lifecycle finish
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->reset(Landroid/inputmethodservice/InputMethodService;)V

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->hide()V

    invoke-static {}, Llocal/cocoon/pinyin/PinyinCandidateStore;->clear()V


