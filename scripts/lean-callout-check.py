#!/usr/bin/env python3
"""QA: narrative prose must not call out Lean declarations or files.

    python3 scripts/lean-callout-check.py          # list call-outs
    python3 scripts/lean-callout-check.py --count  # print the count (lint-gates ratchet)
    python3 scripts/lean-callout-check.py --check  # exit 1 if any

Owner ruling 2026-11-28: "lean links dont need to be called out in narrative.
linked in node metadata and on RHS grill". A block's Lean declaration lives in
its node's `lean.ref`; the viewer shows it beside the block. So narrative .md
files should not name Lean declarations (`QOU.Foo.bar`), Lean file paths
(`QOU/Foo.lean`), "(Lean: ...)" parentheticals, "proved in Lean as ..." or a
"## Lean structure" section.

Exempt: chapters whose subject is the formalisation itself
(appendix-formalisation-notes), the authors' note, the notation chapter, and
lean/ audit reports. Statements about proof method that name no declaration
("checked by kernel evaluation") are not call-outs.
"""
import re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EXEMPT = {"appendix-formalisation-notes", "authors-note", "notation", "lean"}
PKG = r"(?:QOU|UGB|Leitner2005)"
PATTERNS = [
    ("lean-parenthetical", re.compile(r"\(\s*Lean\s*[:,]")),
    ("lean-label", re.compile(r"(?:^|[.;]\s+|\*)Lean:\s")),
    ("proved-in-lean-as", re.compile(r"\bin Lean as\b")),
    ("lean-structure-section", re.compile(r"^#{1,6}\s+Lean structure\b", re.M)),
    ("lean-structure-sentence", re.compile(r"\bThe Lean structure is\b")),
    ("lean-decl-name", re.compile(r"`" + PKG + r"\.[A-Za-z0-9_.']+`")),
    ("lean-file-path", re.compile(r"`?" + PKG + r"/[A-Za-z0-9_/]+\.lean`?")),
]

def hits():
    for paper in sorted((ROOT / "folio").iterdir()):
        if not paper.is_dir():
            continue
        for md in sorted(paper.glob("*/**/*.md")):
            rel = md.relative_to(paper).parts
            if rel[0] in EXEMPT or "audit" in rel[:-1]:
                continue
            t = md.read_text()
            for name, rx in PATTERNS:
                for m in rx.finditer(t):
                    line = t.count("\n", 0, m.start()) + 1
                    yield md.relative_to(ROOT), line, name

found = sorted(set(hits()))
if "--count" in sys.argv:
    print(len(found)); sys.exit(0)
for f, line, name in found:
    print(f"{f}:{line}: {name}")
print(f"{len(found)} Lean call-out(s) in narrative prose")
if "--check" in sys.argv and found:
    sys.exit(1)
