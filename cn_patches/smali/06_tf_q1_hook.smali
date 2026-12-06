    # >>> patch_cocoon: q1 keyboard entry >>>
    sget-object v11, Ltf/q1;->a:Ljava/util/List;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v0, Ltf/z;

    const-string v1, "Keyboard"

    const-string v2, "Open system input method settings"

    const-string v3, "System & Advance"

    sget-object v4, Lhf/b;->SETTINGS:Lhf/b;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "open_ime_settings"

    sget-object v8, Lta/r;->a:Lta/r;

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v9}, Ltf/z;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lhf/b;IILjava/lang/String;Ljava/util/List;I)V

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sput-object v12, Ltf/q1;->a:Ljava/util/List;
    # <<< patch_cocoon: q1 keyboard entry <<<
