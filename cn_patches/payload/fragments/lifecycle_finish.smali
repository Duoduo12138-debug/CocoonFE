    # patch_cocoon: lifecycle finish
    invoke-static {p0}, Llocal/cocoon/pinyin/PinyinBridge;->reset(Landroid/inputmethodservice/InputMethodService;)V

    invoke-static {}, Llocal/cocoon/pinyin/SearchBridge;->hide()V

    invoke-static {}, Llocal/cocoon/pinyin/PinyinCandidateStore;->clear()V
