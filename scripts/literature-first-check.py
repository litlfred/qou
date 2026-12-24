#!/usr/bin/env python3
"""literature-first-check.py: a new gap, derivation or probe write-up says
what literature it checked first.

Standing rule from the owner (2026-12-03, ~22:15Z, relayed by the project
coordinator): look at the literature first, always, before deriving or
exploring a gap. Ruling row: docs/coordination/owner-rulings.md. Skill:
skills/local/corpus-grep-checklist.md section "Literature first".

WHAT IT CHECKS
--------------
Every audit doc ADDED in the change (docs/audits/*.md, status A) must carry a
literature section: a markdown heading whose text contains "Literature",
"Prior art" or "Prior work", or a line starting "Literature:" (bold allowed).
The section names what was searched (library/INDEX.md, library sections and
ocr, corpus_search, external databases) and what was found, including "nothing
on point". Existing docs are not checked (95 of 99 audit docs dated
2026-12-0x had no such heading when this was added), so this is a ratchet on
new write-ups only.

  --base REF    added files in REF...HEAD (default origin/main)
  --staged      added files staged for the next commit
  --warn        report but exit 0
  --selftest

Exit: 0 clean, 1 missing section, 2 could not run.
"""
from __future__ import annotations

import argparse
import os
import re
import subprocess
import sys
import tempfile

PAT = re.compile(r"^(#+\s.*\b(literature|prior art|prior work)\b|\s*(\*\*)?literature(\*\*)?\s*:)", re.I | re.M)


def git(root, *a):
    r = subprocess.run(["git", *a], cwd=root, capture_output=True, text=True)
    if r.returncode:
        raise RuntimeError(r.stderr.strip())
    return r.stdout


def added(root, base, staged):
    if staged:
        out = git(root, "diff", "--cached", "--name-only", "--diff-filter=A")
    else:
        mb = git(root, "merge-base", base, "HEAD").strip()
        out = git(root, "diff", "--name-only", "--diff-filter=A", mb, "HEAD")
    return [p for p in out.splitlines() if re.fullmatch(r"docs/audits/[^/]+\.md", p)]


def has_section(text: str) -> bool:
    return bool(PAT.search(text))


def selftest() -> int:
    ok = has_section("# T\n\n## Literature checked\nnone on point\n")
    ok &= has_section("**Literature:** Kassel ch. 10\n")
    ok &= has_section("## Prior art\n")
    ok &= not has_section("# T\n\nWe derive the literature-free bound.\n")
    with tempfile.TemporaryDirectory() as t:
        git(t, "init", "-q")
        os.makedirs(os.path.join(t, "docs/audits"))
        open(os.path.join(t, "docs/audits/a.md"), "w").write("# A\n")
        open(os.path.join(t, "docs/audits/b.md"), "w").write("## Literature\nx\n")
        git(t, "add", "-A")
        got = added(t, None, True)
        ok &= sorted(got) == ["docs/audits/a.md", "docs/audits/b.md"]
    print("SELFTEST PASS" if ok else "SELFTEST FAIL")
    return 0 if ok else 1


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--base", default="origin/main")
    ap.add_argument("--staged", action="store_true")
    ap.add_argument("--warn", action="store_true")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    try:
        root = git(".", "rev-parse", "--show-toplevel").strip()
        files = added(root, a.base, a.staged)
    except Exception as e:  # noqa: BLE001
        print(f"literature-first-check: could not run: {e}", file=sys.stderr)
        return 2
    missing = []
    for f in files:
        if a.staged:
            text = git(root, "show", f":{f}")
        else:
            text = open(os.path.join(root, f), encoding="utf-8").read()
        if not has_section(text):
            missing.append(f)
    for f in missing:
        print(f"no literature section: {f}  (add '## Literature checked': what you searched first and what you found)")
    print(f"literature-first-check: {len(missing)} of {len(files)} new audit doc(s) lack a literature section")
    return 0 if (a.warn or not missing) else 1


if __name__ == "__main__":
    sys.exit(main())
