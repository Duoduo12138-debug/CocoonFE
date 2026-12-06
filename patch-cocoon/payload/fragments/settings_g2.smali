    # >>> patch_cocoon: ime settings handler >>>
    iget-object v0, p1, Ltf/z;->g:Ljava/lang/String;

    if-eqz v0, :patch_cocoon_ime_continue

    const-string v1, "open_ime_settings"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :patch_cocoon_ime_continue

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.INPUT_METHOD_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lrip/moth/cocoonshell/ui/activity/SettingsActivity;->j2(Landroid/content/Intent;)V

    return-void

    :patch_cocoon_ime_continue
    # <<< patch_cocoon: ime settings handler <<<
