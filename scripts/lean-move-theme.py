#!/usr/bin/env python3
"""Move one theme's Lean modules into their own library, leaving import shims.

Step 2 of the Lean refactor (epic qou-tcvs; owner ruling 2026-12-28 01:30Z,
"do lean recactor so paper content is light"). `lean-placement-plan.py --write`
assigns every module of the `qou` Lake package a target package; this script
carries out that assignment for ONE target at a time:

1. `git mv` each module's file to its new path under the Lean root;
2. writes a one-line shim at the old path (`import <New>` plus a docstring),
   so every existing `import <Old>` keeps working and no other file has to
   change in the same commit;
3. rewrites imports inside the moved files to the new names, so the new
   library does not depend on its own shims;
4. adds a `[[lean_lib]]` stanza for the target and puts it in `defaultTargets`;
5. re-keys the strangler ledgers (`docs/audits/*.json`: baselines and
   exception lists keyed by file path) from the old paths to the new ones.
   The counts do not change, so this is not growing a baseline; without it the
   ratchets would read each moved file's existing debt as new. A ledger key is
   matched only as a whole quoted path (`"X.lean"` or `"lean/X.lean"`), so a
   file with the same tail under another directory is never touched.

Commit the moves (step 1) on their own, before the shims, so git records them
as renames: `strangler-ratchet-diff.py` follows renames commit by commit.

Declaration names and namespaces are NOT changed: content blocks cite
declarations (`lean.ref = "qou:QOU.Foo.bar"`), not module paths, so a module
move is invisible to them. Renaming namespaces is a separate, later step.

Usage:
  scripts/lean-move-theme.py ElectricalNetworks --strip Electrical          # dry run
  scripts/lean-move-theme.py ElectricalNetworks --strip Electrical --apply
  --exclude PREFIX   leave modules under this prefix where they are (repeatable)
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio" / "quantum-observable-universe" / "lean"
PLAN = ROOT / "docs" / "coordination" / "lean-placement-plan.json"
LAKEFILE = LEAN / "lakefile.toml"
IMPORT = re.compile(r"^(import\s+)([\w.']+)", re.M)


def path_of(module: str) -> Path:
    return LEAN.joinpath(*module.split(".")).with_suffix(".lean")


def mapping(target: str, strip: list[str], exclude: list[str]) -> dict[str, str]:
    plan = json.loads(PLAN.read_text())["modules"]
    out: dict[str, str] = {}
    for old, row in sorted(plan.items()):
        if row["target"] != target or any(old == e or old.startswith(e + ".") for e in exclude):
            continue
        parts = row["new"].split(".")
        head, rest = parts[0], [p for p in parts[1:] if p not in strip] or parts[1:]
        out[old] = ".".join([head, *rest])
    seen: dict[str, str] = {}
    for old, new in out.items():
        if new in seen:
            sys.exit(f"collision: {seen[new]} and {old} both map to {new}; drop a --strip")
        if path_of(new).exists() and new != old:
            sys.exit(f"collision: {new} already exists on disk (from {old})")
        seen[new] = old
    return out


def shim(old: str, new: str) -> str:
    return (f"import {new}\n\n/-!\n# `{old}` (import shim)\n\n"
            f"This module moved to `{new}` in the Lean refactor that keeps the paper\n"
            f"packages light (epic qou-tcvs). This module re-exports it, so existing\n"
            f"`import {old}` lines keep working.\n-/\n")


def add_lib(target: str) -> bool:
    text = LAKEFILE.read_text()
    if re.search(rf'^name\s*=\s*"{target}"', text, re.M):
        return False
    stanza = (f'[[lean_lib]]\nname = "{target}"\nsrcDir = "."\n'
              f'globs = ["{target}", "{target}.+"]\nmoreLeanArgs = ["-s", "65536"]\n\n')
    anchor = text.index("################################################################################\n# Monograph QOU Library")
    text = text[:anchor] + stanza + text[anchor:]
    text = re.sub(r'(defaultTargets = \[[^\]]*?)"QOU"\]', rf'\1"{target}", "QOU"]', text, count=1)
    LAKEFILE.write_text(text)
    return True


def rekey_ledgers(moves: dict[str, str]) -> list[Path]:
    """Step 5. `moves` maps old to new paths relative to the Lean root."""
    pairs = {}
    for old, new in moves.items():
        pairs[f'"{old}"'] = f'"{new}"'
        pairs[f'"lean/{old}"'] = f'"lean/{new}"'
    rx = re.compile("|".join(re.escape(k) for k in sorted(pairs, key=len, reverse=True)))
    changed = []
    for f in sorted((ROOT / "docs" / "audits").glob("*.json")):
        text = f.read_text(encoding="utf-8")
        new_text = rx.sub(lambda x: pairs[x.group(0)], text)
        if new_text != text:
            f.write_text(new_text, encoding="utf-8")
            changed.append(f)
    return changed


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("target")
    ap.add_argument("--strip", action="append", default=[],
                    help="drop this path component from new names (repeatable)")
    ap.add_argument("--exclude", action="append", default=[],
                    help="leave modules under this prefix in place (repeatable)")
    ap.add_argument("--apply", action="store_true")
    a = ap.parse_args()
    m = mapping(a.target, a.strip, a.exclude)
    for old, new in m.items():
        print(f"{old} -> {new}")
    print(f"{len(m)} module(s)", file=sys.stderr)
    if not a.apply:
        return 0
    for old, new in m.items():
        dst = path_of(new)
        dst.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run(["git", "mv", str(path_of(old)), str(dst)], check=True, cwd=ROOT)
    for old, new in m.items():
        f = path_of(new)
        f.write_text(IMPORT.sub(lambda x: x.group(1) + m.get(x.group(2), x.group(2)), f.read_text()))
        path_of(old).write_text(shim(old, new))
        subprocess.run(["git", "add", str(path_of(old)), str(f)], check=True, cwd=ROOT)
    rel = lambda mod: path_of(mod).relative_to(LEAN).as_posix()
    for f in rekey_ledgers({rel(o): rel(n) for o, n in m.items()}):
        print(f"re-keyed {f.relative_to(ROOT)}", file=sys.stderr)
    if add_lib(a.target):
        print(f"added [[lean_lib]] {a.target}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
