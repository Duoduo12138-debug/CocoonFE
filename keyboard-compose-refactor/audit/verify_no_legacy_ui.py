#!/usr/bin/env python3
"""
Verify the keyboard refactor.

Two modes:
  1) default: audit the decoded tree and print how much legacy UI is still there.
  2) --expect-patched: fail if any legacy UI symbol remains in the patched tree.

Also always checks that the new Kotlin snippets contain no forbidden UI APIs.
"""

from __future__ import annotations

import argparse
import re
from pathlib import Path


FORBIDDEN_IN_CODE = [
    "PopupWindow",
    "IDLE_TIMEOUT",
    "View.inflate",
    "postDelayed",
    "AnimatedVisibility",
    "ensureShown",
    "keepAlive",
]

LEGACY_SMALI = {
    "smali_classes7/local/cocoon/pinyin/SearchBridge.smali": [
        "PopupWindow",
        "IDLE_TIMEOUT",
        "watchdog",
        "ensureShown",
        "keepAlive",
        "->show()V",
    ],
    "smali_classes7/local/cocoon/pinyin/PinyinBridge.smali": [
        "->preview:Landroid/widget/TextView;",
        "->row:Landroid/widget/LinearLayout;",
        "->root:Landroid/widget/LinearLayout;",
        "->overlayManager:Landroid/view/WindowManager;",
        "->placeholder:Landroid/view/View;",
    ],
    "smali_classes4/eg/a.smali": [
        "CocoonInputMethodService;->m:Ly0/e1;",
    ],
}


def count(path: Path, needle: str) -> int:
    if not path.exists():
        return 0
    return path.read_text(encoding="utf-8", errors="ignore").count(needle)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", help="decoded APK root (contains smali/)")
    parser.add_argument("--code", default="code", help="new Kotlin snippets directory")
    parser.add_argument("--expect-patched", action="store_true")
    args = parser.parse_args()

    failures: list[str] = []

    code_dir = Path(args.code)
    for kt in sorted(code_dir.glob("*.kt")):
        text = kt.read_text(encoding="utf-8", errors="ignore")
        for token in FORBIDDEN_IN_CODE:
            if token in text:
                failures.append(f"{kt}: forbidden token {token!r}")

    if args.root:
        root = Path(args.root)
        print(f"audit root: {root}")
        for rel, needles in LEGACY_SMALI.items():
            path = root / rel
            for needle in needles:
                n = count(path, needle)
                mark = "OK" if (n == 0 or not args.expect_patched) else "FAIL"
                print(f"{mark:4} {rel}: {needle!r} x{n}")
                if args.expect_patched and n:
                    failures.append(f"{rel}: still contains {needle!r} x{n}")

        # qb/z.b(...) must stay; this is the official LazyRow.
        qbz = root / "smali_classes3/qb/z.smali"
        sig = "public static final b(Ljava/util/List;IZLjb/c;Leg/m0;Lo1/p;Ly0/e0;I)V"
        if qbz.exists() and sig not in qbz.read_text(encoding="utf-8", errors="ignore"):
            failures.append("qb/z.smali: official b(List,...) LazyRow signature missing")

        # Both keyboard hosts must point at the shared store after patching.
        for rel in ("smali/w8/g.smali", "smali_classes4/eg/a.smali"):
            path = root / rel
            if args.expect_patched and "PinyinCandidateStore;->candidates:Ly0/e1;" not in path.read_text(
                encoding="utf-8", errors="ignore"
            ):
                failures.append(f"{rel}: does not read PinyinCandidateStore.candidates")

    if failures:
        print("\nFAIL")
        for f in failures:
            print(" -", f)
        return 1

    print("\nPASS: no forbidden UI API in new code"
          + ("; patched tree is clean" if args.expect_patched else ""))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

