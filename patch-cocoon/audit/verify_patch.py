#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""对 patch_cocoon.py 的输出做静态验收。"""
from __future__ import annotations

import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

FAILS: list[str] = []
CHECKS: list[tuple[bool, str]] = []


def check(ok: bool, msg: str) -> None:
    CHECKS.append((ok, msg))
    if not ok:
        FAILS.append(msg)


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8", errors="replace")


def find_one(root: Path, rel: str) -> Path | None:
    hits = [p for p in root.glob(f"**/{rel}") if p.is_file() and "original" not in p.parts]
    return hits[0] if len(hits) == 1 else None


def main() -> int:
    if len(sys.argv) != 2:
        print("usage: verify_patch.py <apktool_decoded_dir>")
        return 2
    root = Path(sys.argv[1]).resolve()
    if not (root / "AndroidManifest.xml").is_file():
        print("not an apktool tree")
        return 2

    pinyin = find_one(root, "local/cocoon/pinyin/PinyinBridge.smali")
    check(pinyin is not None, "PinyinBridge.smali 存在")
    if pinyin:
        pdir = pinyin.parent
        smalis = sorted(pdir.glob("*.smali"))
        check(len(smalis) == 28, f"拼音类数量 = {len(smalis)}（期望 28 = 27 原有 + Store）")
        check((pdir / "PinyinCandidateStore.smali").is_file(), "PinyinCandidateStore.smali 存在")

        pb = read(pinyin)
        check(pb.count("# patch_cocoon: headless render") == 1, "PinyinBridge.render 已替换且仅一次")
        check(pb.count("# patch_cocoon: headless wrap") == 1, "PinyinBridge.wrap 已替换且仅一次")
        check(pb.count("# patch_cocoon: headless override") == 1, "PinyinBridge.override 已替换且仅一次")

        sb = read(pdir / "SearchBridge.smali")
        for name, marker in (
            ("render", "# patch_cocoon: headless render"),
            ("hide", "# patch_cocoon: headless hide"),
            ("show", "# patch_cocoon: disabled legacy UI"),
            ("ensureShown", "# patch_cocoon: disabled legacy UI"),
            ("keepAlive", "# patch_cocoon: disabled legacy UI"),
        ):
            check(sb.count(marker) >= 1, f"SearchBridge.{name} 已替换")
        check(sb.count("# patch_cocoon: disabled legacy UI") == 3, "SearchBridge 三个旧 UI 入口均为空实现")

    service = find_one(root, "rip/moth/cocoonshell/ui/keyboard/CocoonInputMethodService.smali")
    check(service is not None, "CocoonInputMethodService.smali 存在")
    if service:
        text = read(service)
        check(text.count("# patch_cocoon: lifecycle") == 4, "四个生命周期 Hook 各一次")
        check("PinyinBridge;->start" in text, "onStartInput -> start")
        check("PinyinBridge;->resume" in text, "onStartInputView -> resume")
        check(text.count("PinyinBridge;->reset") >= 2, "finish 两个入口 -> reset")
        check(text.count("SearchBridge;->hide") >= 2, "finish 两个入口 -> hide")
        check(text.count("PinyinCandidateStore;->clear") >= 2, "finish 两个入口 -> clear")

    q1 = find_one(root, "tf/q1.smali")
    check(q1 is not None, "tf/q1.smali 存在")
    if q1:
        text = read(q1)
        check(text.count("# >>> patch_cocoon: q1 keyboard entry >>>") == 1, "q1 设置项仅一次")
        check('"open_ime_settings"' in text, "q1 key = open_ime_settings")

    activity = find_one(root, "rip/moth/cocoonshell/ui/activity/SettingsActivity.smali")
    check(activity is not None, "SettingsActivity.smali 存在")
    if activity:
        text = read(activity)
        check(text.count("# >>> patch_cocoon: ime settings handler >>>") == 1, "g2 分支仅一次")
        check('"android.settings.INPUT_METHOD_SETTINGS"' in text, "g2 跳系统输入法设置")

    for rel, label in (("eg/a.smali", "eg/a"), ("w8/g.smali", "w8/g")):
        path = find_one(root, rel)
        check(path is not None, f"{label} 存在")
        if path:
            check(read(path).count("PinyinCandidateStore;->candidates") == 1, f"{label} 接 store 仅一次")

    for locale in ("values-zh-rCN", "values-zh-rTW"):
        path = root / "res" / locale / "strings.xml"
        check(path.is_file(), f"{locale}/strings.xml 存在")
        if path.is_file():
            tree = ET.parse(path)
            strings = [e for e in tree.getroot() if e.tag == "string"]
            patch = [e for e in strings if (e.get("name") or "").startswith("patch_")]
            check(len(strings) >= 1971, f"{locale} strings = {len(strings)}（期望 >= 1971）")
            check(len(patch) >= 114, f"{locale} patch_ 键 = {len(patch)}（期望 >= 114）")

    default_strings = root / "res" / "values" / "strings.xml"
    if default_strings.is_file():
        tree = ET.parse(default_strings)
        names = [e.get("name") or "" for e in tree.getroot() if e.tag == "string"]
        check(not any(n.startswith("patch_") for n in names), "默认 values/strings.xml 未被注入 patch_ 键")

    # 补丁自身不应出现旧 z2/k0 修复；官方树自带的 z2/k0 类不算
    touched = []
    if pinyin:
        touched += list(pinyin.parent.glob("*.smali"))
    for rel in ("eg/a.smali", "w8/g.smali", "rip/moth/cocoonshell/ui/keyboard/CocoonInputMethodService.smali",
                "tf/q1.smali", "rip/moth/cocoonshell/ui/activity/SettingsActivity.smali"):
        p = find_one(root, rel)
        if p:
            touched.append(p)
    bad = [str(p) for p in touched if re.search(r"z2[/\\]k0|Lz2/k0;", read(p), re.I)]
    check(not bad, "补丁文件不包含 z2/k0 旧修复")

    for ok, msg in CHECKS:
        print(("PASS  " if ok else "FAIL  ") + msg)
    print(f"\n{sum(1 for ok, _ in CHECKS if ok)}/{len(CHECKS)} checks passed")
    return 0 if not FAILS else 1


if __name__ == "__main__":
    raise SystemExit(main())
