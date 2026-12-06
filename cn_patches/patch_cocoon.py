#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
patch_cocoon.py — Cocoon 3.11 中文输入法 / 界面汉化补丁注入器

用法:
    python patch_cocoon.py <apktool_decoded_dir> [--dry-run] [--no-overwrite-pinyin]

设计约束:
  * 目标目录必须是 apktool 解包后的根目录（含 AndroidManifest.xml、apktool.yml、res/）。
  * 只创建/合并 values-zh-rCN、values-zh-rTW；绝不修改默认 values/strings.xml。
  * 新增资源键统一 patch_ 前缀；默认英文基准写入 values/strings_patch.xml。
  * 不创建、不引用、不注入 z2/k0.smali 光标钳制旧修复。
  * 所有修改带 patch_cocoon 标记；重复运行不会重复注入。
"""

from __future__ import annotations

import argparse
import copy
import re
import shutil
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

MARKER = "patch_cocoon"
HEADLESS_MARKER = "# patch_cocoon: headless"
DISABLED_MARKER = "# patch_cocoon: disabled legacy UI"
LIFECYCLE_MARKER = "# patch_cocoon: lifecycle"
Q1_MARKER = "# >>> patch_cocoon: q1 keyboard entry >>>"
SETTINGS_MARKER = "# >>> patch_cocoon: ime settings handler >>>"
FORBIDDEN = re.compile(r"z2[/\\]k0|Lz2/k0;", re.IGNORECASE)

HERE = Path(__file__).resolve().parent
DEFAULT_PAYLOAD = HERE / "payload"


def log(msg: str) -> None:
    print(f"[patch_cocoon] {msg}")


def die(msg: str) -> "NoReturn":
    print(f"[patch_cocoon][ERROR] {msg}", file=sys.stderr)
    raise SystemExit(2)


def read_text(path: Path) -> str:
    try:
        return path.read_text(encoding="utf-8")
    except UnicodeDecodeError:
        return path.read_text(encoding="utf-8-sig")


def write_text(path: Path, text: str, dry_run: bool) -> None:
    if dry_run:
        log(f"dry-run write: {path}")
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_name(path.name + ".patchtmp")
    tmp.write_text(text, encoding="utf-8", newline="\n")
    tmp.replace(path)


def find_one(root: Path, relative: str) -> Path:
    matches = [p for p in root.glob(f"**/{relative}") if p.is_file()]
    if not matches:
        die(f"找不到目标文件: {relative}")
    if len(matches) > 1:
        # apktool 偶尔会保留 original/ 备份；优先非 original 路径
        filtered = [p for p in matches if "original" not in p.parts]
        if len(filtered) == 1:
            return filtered[0]
        die("目标文件不唯一，拒绝猜测: " + ", ".join(str(p) for p in matches[:8]))
    return matches[0]


def find_pinyin_dir(root: Path) -> Path:
    preferred = root / "smali_classes7" / "local" / "cocoon" / "pinyin"
    if preferred.is_dir():
        return preferred
    candidates = []
    for p in root.glob("**/local/cocoon/pinyin"):
        if p.is_dir() and (p / "PinyinBridge.smali").is_file():
            candidates.append(p)
    if len(candidates) == 1:
        return candidates[0]
    if len(candidates) > 1:
        die("发现多个 local/cocoon/pinyin 目录，拒绝猜测: " + ", ".join(str(p) for p in candidates))
    # 官方树没有该模块时，按约定创建
    return preferred


def validate_root(root: Path) -> None:
    if not root.is_dir():
        die(f"输入目录不存在: {root}")
    for name in ("AndroidManifest.xml", "apktool.yml", "res"):
        if not (root / name).exists():
            die(f"目标不像 apktool 解包目录，缺少 {name}: {root}")


def copy_payload(payload: Path, root: Path, dry_run: bool, overwrite_pinyin: bool) -> int:
    src_pinyin = payload / "smali_classes7" / "local" / "cocoon" / "pinyin"
    if not src_pinyin.is_dir():
        die(f"载荷缺少拼音类目录: {src_pinyin}")
    dst_pinyin = find_pinyin_dir(root)
    if not overwrite_pinyin and dst_pinyin.exists() and any(dst_pinyin.glob("*.smali")):
        log(f"保留已有拼音类（--no-overwrite-pinyin）: {dst_pinyin}")
    else:
        if not dry_run:
            dst_pinyin.mkdir(parents=True, exist_ok=True)
        count = 0
        for src in sorted(src_pinyin.glob("*.smali")):
            dst = dst_pinyin / src.name
            # 二次运行时保留已经打补丁的两个桥类，避免“先还原再重打”的无谓抖动
            if (
                src.name in ("PinyinBridge.smali", "SearchBridge.smali")
                and dst.is_file()
                and MARKER in read_text(dst)
            ):
                log(f"保留已打补丁的 {src.name}")
                count += 1
                continue
            if not dry_run:
                shutil.copy2(src, dst)
            count += 1
        log(f"写入拼音类 {count} 个 -> {dst_pinyin}")

    src_assets = payload / "assets" / "local_pinyin"
    if src_assets.is_dir():
        dst_assets = root / "assets" / "local_pinyin"
        if not dry_run:
            dst_assets.mkdir(parents=True, exist_ok=True)
        for src in sorted(src_assets.iterdir()):
            if src.is_file():
                if not dry_run:
                    shutil.copy2(src, dst_assets / src.name)
        log(f"写入 assets/local_pinyin -> {dst_assets}")

    return len(list(src_pinyin.glob("*.smali")))


def parse_xml(path: Path) -> ET.Element:
    try:
        return ET.parse(path).getroot()
    except ET.ParseError as exc:
        die(f"XML 解析失败 {path}: {exc}")


def merge_xml(target: Path, sources: list[Path], dry_run: bool) -> tuple[int, int]:
    """把 sources 里的资源按 (tag, name) 合并进 target；返回 (新增, 覆盖) 数量。"""
    if target.exists():
        root = parse_xml(target)
        if root.tag != "resources":
            die(f"目标不是 <resources>: {target}")
    else:
        root = ET.Element("resources")

    existing: dict[tuple[str, str], ET.Element] = {}
    for child in list(root):
        if not isinstance(child.tag, str):
            continue
        name = child.get("name")
        if name:
            existing[(child.tag, name)] = child

    # 清掉上一次运行留下的合并标记，保证重复运行不堆叠注释
    for child in list(root):
        if child.tag is ET.Comment and MARKER in (child.text or ""):
            root.remove(child)

    added = 0
    replaced = 0
    for source in sources:
        src_root = parse_xml(source)
        if src_root.tag != "resources":
            die(f"载荷不是 <resources>: {source}")
        for child in list(src_root):
            if not isinstance(child.tag, str) or not child.get("name"):
                continue
            key = (child.tag, child.get("name"))
            old = existing.get(key)
            new_child = copy.deepcopy(child)
            if old is not None:
                root.remove(old)
                replaced += 1
            else:
                added += 1
            root.append(new_child)
            existing[key] = new_child

    ET.indent(root, space="    ")
    # 在根节点最前面加一条可审计标记，不覆盖既有注释
    marker = ET.Comment(f" {MARKER}: merged {len(sources)} source(s) ")
    root.insert(0, marker)
    xml_bytes = ET.tostring(root, encoding="utf-8", xml_declaration=True)
    if dry_run:
        log(f"dry-run merge: {target} (+{added}/~{replaced})")
    else:
        target.parent.mkdir(parents=True, exist_ok=True)
        tmp = target.with_name(target.name + ".patchtmp")
        tmp.write_bytes(xml_bytes + b"\n")
        tmp.replace(target)
    return added, replaced


def merge_resources(payload: Path, root: Path, dry_run: bool) -> None:
    # 默认语言：绝不碰 values/strings.xml，只写独立的 strings_patch.xml
    default_patch = payload / "res" / "values" / "strings_patch.xml"
    if not default_patch.is_file():
        die(f"载荷缺少默认英文基准: {default_patch}")
    merge_xml(root / "res" / "values" / "strings_patch.xml", [default_patch], dry_run)

    for locale in ("values-zh-rCN", "values-zh-rTW"):
        full = payload / "res" / locale / "strings.xml"
        patch = payload / "res" / locale / "strings_patch.xml"
        if not full.is_file() or not patch.is_file():
            die(f"载荷缺少 {locale} 的 strings.xml / strings_patch.xml")
        target = root / "res" / locale / "strings.xml"
        added, replaced = merge_xml(target, [full, patch], dry_run)
        log(f"合并 {locale}/strings.xml: 新增 {added} 条，覆盖 {replaced} 条")

        for name in ("plurals.xml", "arrays.xml"):
            src = payload / "res" / locale / name
            if src.is_file():
                merge_xml(root / "res" / locale / name, [src], dry_run)
                log(f"合并 {locale}/{name}")


def load_fragment(payload: Path, name: str) -> str:
    path = payload / "fragments" / name
    if not path.is_file():
        die(f"载荷缺少片段: {path}")
    text = read_text(path).strip("\n")
    if FORBIDDEN.search(text):
        die(f"片段包含被禁用的 z2/k0 旧修复: {path}")
    return text + "\n"


def method_block(text: str, name: str) -> tuple[re.Match[str], str] | None:
    # 用 lookbehind 兼容普通方法名和 <clinit>/<init>，同时避免 renderFoo 误命中
    pattern = re.compile(
        rf"(?ms)^\.method[^\n]*?(?<![A-Za-z0-9_]){re.escape(name)}\([^\n]*\n.*?^\.end method\s*$"
    )
    matches = list(pattern.finditer(text))
    if not matches:
        return None
    if len(matches) > 1:
        die(f"方法 {name} 出现 {len(matches)} 次，拒绝猜测")
    return matches[0], matches[0].group(0)


def apply_pinyin_replacements(root: Path, payload: Path, dry_run: bool) -> None:
    pinyin_dir = find_pinyin_dir(root)
    pinyin_bridge = pinyin_dir / "PinyinBridge.smali"
    search_bridge = pinyin_dir / "SearchBridge.smali"
    for path in (pinyin_bridge, search_bridge):
        if not path.is_file():
            die(f"缺少拼音类: {path}")

    # PinyinBridge: 不再自绘 View，不再只 openCandidates，候选点击直接 commit
    text = read_text(pinyin_bridge)
    changed = False
    for name, frag in (
        ("render", "PinyinBridge.render.smali"),
        ("wrap", "PinyinBridge.wrap.smali"),
        ("override", "PinyinBridge.override.smali"),
    ):
        if HEADLESS_MARKER in text and name in ("render", "wrap", "override"):
            # 逐个方法判断，不能因为一个方法已打补丁就跳过其它方法
            block = method_block(text, name)
            if block and HEADLESS_MARKER in block[1]:
                log(f"PinyinBridge.{name} 已是补丁版本，跳过")
                continue
        fragment = load_fragment(payload, frag)
        found = method_block(text, name)
        if found is None:
            die(f"PinyinBridge.smali: 找不到方法 {name}")
        match, block = found
        text = text[: match.start()] + fragment.strip("\n") + text[match.end() :]
        changed = True
        log(f"PinyinBridge.smali: 替换方法 {name}")
    if changed and not dry_run:
        write_text(pinyin_bridge, text, False)

    text = read_text(search_bridge)
    changed = False
    for name, frag in (
        ("render", "SearchBridge.render.smali"),
        ("hide", "SearchBridge.hide.smali"),
        ("show", "SearchBridge.show.smali"),
        ("ensureShown", "SearchBridge.ensureShown.smali"),
        ("keepAlive", "SearchBridge.keepAlive.smali"),
    ):
        block = method_block(text, name)
        if block is None:
            die(f"SearchBridge.smali: 找不到方法 {name}")
        if HEADLESS_MARKER in block[1] or DISABLED_MARKER in block[1]:
            log(f"SearchBridge.{name} 已是补丁版本，跳过")
            continue
        fragment = load_fragment(payload, frag)
        match, _ = block
        text = text[: match.start()] + fragment.strip("\n") + text[match.end() :]
        changed = True
        log(f"SearchBridge.smali: 替换方法 {name}")
    if changed and not dry_run:
        write_text(search_bridge, text, False)


def insert_after_locals(block: str, hook: str, path: Path, name: str) -> str:
    """优先插到 invoke-super 之后；没有 super 时退回 .locals 之后。"""
    super_match = re.search(r"(?m)^[ \t]*invoke-super[^\n]*$", block)
    if super_match:
        pos = super_match.end()
    else:
        match = re.search(r"(?m)^(?P<indent>[ \t]*)\.locals\s+\d+\s*$", block)
        if not match:
            die(f"{path}: {name} 找不到 .locals / invoke-super")
        pos = match.end()
    return block[:pos] + "\n\n" + hook.strip("\n") + block[pos:]


def ensure_lifecycle_hooks(root: Path, payload: Path, dry_run: bool) -> None:
    service = find_one(root, "rip/moth/cocoonshell/ui/keyboard/CocoonInputMethodService.smali")
    text = read_text(service)

    specs = [
        ("onStartInput", "lifecycle_start.smali", ("PinyinBridge;->start",)),
        ("onStartInputView", "lifecycle_start_view.smali", ("PinyinBridge;->resume",)),
        (
            "onFinishInput",
            "lifecycle_finish.smali",
            ("PinyinBridge;->reset", "SearchBridge;->hide", "PinyinCandidateStore;->clear"),
        ),
        (
            "onFinishInputView",
            "lifecycle_finish.smali",
            ("PinyinBridge;->reset", "SearchBridge;->hide", "PinyinCandidateStore;->clear"),
        ),
    ]

    changed = False
    for name, frag, required in specs:
        found = method_block(text, name)
        if found is None:
            die(f"{service}: 找不到生命周期方法 {name}")
        match, block = found
        if LIFECYCLE_MARKER in block:
            log(f"CocoonInputMethodService.{name} 已注入，跳过")
            continue
        missing = [needle for needle in required if needle not in block]
        if not missing:
            # 已有调用但没 marker：只加一条可审计注释，不重复调用
            hook = f"    # {MARKER}: lifecycle {name} already present"
        else:
            hook = load_fragment(payload, frag)
        new_block = insert_after_locals(block, hook, service, name)
        text = text[: match.start()] + new_block + text[match.end() :]
        changed = True
        log(f"CocoonInputMethodService.{name}: 注入 {len(missing)} 个缺失调用")

    if changed and not dry_run:
        write_text(service, text, False)


def ensure_q1_hook(root: Path, payload: Path, dry_run: bool) -> None:
    q1 = find_one(root, "tf/q1.smali")
    text = read_text(q1)
    found = method_block(text, "<clinit>")
    if found is None:
        die(f"{q1}: 找不到 <clinit>")
    match, block = found
    if Q1_MARKER in block:
        log("tf/q1.<clinit> 已注入，跳过")
        return
    needle = "sput-object v0, Ltf/q1;->a:Ljava/util/List;"
    pos = block.rfind(needle)
    if pos < 0:
        die(f"{q1}: <clinit> 找不到 {needle}")
    end = pos + len(needle)
    hook = load_fragment(payload, "q1_clinit.smali")
    new_block = block[:end] + "\n\n" + hook.strip("\n") + block[end:]
    new_text = text[: match.start()] + new_block + text[match.end() :]
    if not dry_run:
        write_text(q1, new_text, False)
    log("tf/q1.<clinit>: 追加 Keyboard 设置项")


def ensure_settings_hook(root: Path, payload: Path, dry_run: bool) -> None:
    activity = find_one(root, "rip/moth/cocoonshell/ui/activity/SettingsActivity.smali")
    text = read_text(activity)
    if "->j2(Landroid/content/Intent;)V" not in text:
        die(f"{activity}: 找不到 j2(Intent) 跳转方法，无法注入键盘入口")
    found = method_block(text, "g2")
    if found is None:
        die(f"{activity}: 找不到 g2 方法")
    match, block = found
    if SETTINGS_MARKER in block:
        log("SettingsActivity.g2 已注入，跳过")
        return
    hook = load_fragment(payload, "settings_g2.smali")
    new_block = insert_after_locals(block, hook, activity, "g2")
    new_text = text[: match.start()] + new_block + text[match.end() :]
    if not dry_run:
        write_text(activity, new_text, False)
    log("SettingsActivity.g2: 注入 open_ime_settings 分支")


def patch_host_state(root: Path, payload: Path, dry_run: bool) -> None:
    # eg/a: IME Compose 宿主直接读 store
    eg_a = find_one(root, "eg/a.smali")
    text = read_text(eg_a)
    if "PinyinCandidateStore;->candidates" not in text:
        pattern = re.compile(
            r"(?m)^(?P<indent>[ \t]*)iget-object (?P<reg>v\d+), (?P<obj>v\d+), "
            r"Lrip/moth/cocoonshell/ui/keyboard/CocoonInputMethodService;->m:Ly0/e1;\s*$"
        )
        match = pattern.search(text)
        if not match:
            die(f"{eg_a}: 找不到 CocoonInputMethodService.m -> candidates 的读取点")
        reg = match.group("reg")
        indent = match.group("indent")
        replacement = (
            f"{indent}sget-object {reg}, Llocal/cocoon/pinyin/PinyinCandidateStore;->INSTANCE:Llocal/cocoon/pinyin/PinyinCandidateStore;\n"
            f"{indent}iget-object {reg}, {reg}, Llocal/cocoon/pinyin/PinyinCandidateStore;->candidates:Ly0/e1;"
        )
        text = text[: match.start()] + replacement + text[match.end() :]
        if not dry_run:
            write_text(eg_a, text, False)
        log("eg/a.smali: 候选 State 改读 PinyinCandidateStore")
    else:
        log("eg/a.smali: 已接线，跳过")

    # w8/g: 搜索页不再自建局部 MutableState
    w8_g = find_one(root, "w8/g.smali")
    text = read_text(w8_g)
    if "PinyinCandidateStore;->candidates" not in text:
        pattern = re.compile(
            r"(?ms)^(?P<i>[ \t]*)\.line 86\s*\n"
            r"(?P=i)sget-object (?P<r>v\d+), Lta/r;->a:Lta/r;\s*\n"
            r"(?P=i)invoke-static \{(?P=r)\}, Ly0/p;->F\(Ljava/lang/Object;\)Ly0/e1;\s*\n"
            r"(?P=i)move-result-object (?P=r)\s*\n"
            r"(?P=i)\.line 87\s*\n"
            r"(?P=i)invoke-virtual \{(?P<comp>v\d+), (?P=r)\}, Ly0/e0;->m0\(Ljava/lang/Object;\)V\s*$"
        )
        match = pattern.search(text)
        if not match:
            die(f"{w8_g}: 找不到 .line 86-87 的候选 MutableState 创建块")
        r = match.group("r")
        i = match.group("i")
        replacement = (
            f"{i}.line 86\n"
            f"{i}sget-object {r}, Llocal/cocoon/pinyin/PinyinCandidateStore;->INSTANCE:Llocal/cocoon/pinyin/PinyinCandidateStore;\n"
            f"{i}iget-object {r}, {r}, Llocal/cocoon/pinyin/PinyinCandidateStore;->candidates:Ly0/e1;\n"
            f"{i}.line 87\n"
            f"{i}nop"
        )
        text = text[: match.start()] + replacement + text[match.end() :]
        if not dry_run:
            write_text(w8_g, text, False)
        log("w8/g.smali: 候选 State 改读 PinyinCandidateStore")
    else:
        log("w8/g.smali: 已接线，跳过")


def assert_no_forbidden(payload: Path) -> None:
    for path in payload.rglob("*"):
        if path.is_file() and path.suffix.lower() in (".smali", ".xml", ".py", ".md"):
            if FORBIDDEN.search(path.name):
                die(f"载荷文件名包含被禁用的 z2/k0: {path}")
            try:
                if FORBIDDEN.search(read_text(path)):
                    die(f"载荷内容包含被禁用的 z2/k0 旧修复: {path}")
            except UnicodeDecodeError:
                pass


def main() -> int:
    parser = argparse.ArgumentParser(description="Cocoon 3.11 汉化 + 拼音键盘补丁注入器")
    parser.add_argument("target", help="apktool 解包后的根目录")
    parser.add_argument("--payload", default=str(DEFAULT_PAYLOAD), help="补丁载荷目录（默认脚本同级 payload/）")
    parser.add_argument("--dry-run", action="store_true", help="只打印计划，不写文件")
    parser.add_argument("--no-overwrite-pinyin", action="store_true", help="目标已有拼音类时保留，不覆盖")
    args = parser.parse_args()

    root = Path(args.target).resolve()
    payload = Path(args.payload).resolve()
    validate_root(root)
    if not payload.is_dir():
        die(f"载荷目录不存在: {payload}")
    assert_no_forbidden(payload)

    log(f"target = {root}")
    log(f"payload = {payload}")
    count = copy_payload(payload, root, args.dry_run, not args.no_overwrite_pinyin)
    log(f"拼音类总数（含 PinyinCandidateStore）= {count}")

    merge_resources(payload, root, args.dry_run)
    patch_host_state(root, payload, args.dry_run)
    apply_pinyin_replacements(root, payload, args.dry_run)
    ensure_lifecycle_hooks(root, payload, args.dry_run)
    ensure_q1_hook(root, payload, args.dry_run)
    ensure_settings_hook(root, payload, args.dry_run)

    log("完成。建议下一步：apktool b <dir> -o cocoon-patched.apk，然后 zipalign + apksigner。")
    log("本脚本未包含、未注入 z2/k0 光标 offset 钳制旧修复。")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
