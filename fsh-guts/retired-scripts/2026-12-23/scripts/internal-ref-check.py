#!/usr/bin/env python3
"""QA: references to other parts of the paper are links, not bare numbers.

    python3 scripts/internal-ref-check.py          # list unlinked internal references
    python3 scripts/internal-ref-check.py --count  # print the count (lint-gates ratchet)
    python3 scripts/internal-ref-check.py --check  # exit 1 if any

Owner, 2026-11-28: "things like "Author's Note" and otehr internal refefrnece
sshould be linked". Flags, in narrative .md prose:
  - "Chapter n", "Section n", "Appendix X" or "Volume n" outside a markdown
    link (a bare internal reference);
  - a markdown link whose text is a hard-coded "Chapter n" / "Section n"
    (numbers move when chapters are reordered; link text should name it);
  - "Author's Note" / "authors' note" outside a link.
A reference followed by a citation of another work on the same line
("see Lickorish, Chapter 1", "[kock2004] §3") is a reference into that work and
is not flagged: the check skips a match preceded on its line by a \\cite,
a [cite:...] link, or a capitalised author name followed by a comma.
Exempt: generated index files, lean/ audit reports.
"""
import re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GENERATED = ("volume-index", "notation-sources", "definition-index")
MASK = re.compile(r"```.*?```|<!--.*?-->|\$\$.*?\$\$|\$[^$\n]+\$|`[^`\n]*`", re.S)
LINK = re.compile(r"\[([^\]]*)\]\(([^)]*)\)")
REF = re.compile(r"\b(?:Chapter|Section|Appendix|Volume) (?:[0-9]+[a-z]?(?:\.[0-9]+)*|[IVX]+|[A-Z])\b"
                 r"|\b[Aa]uthor[’']?s[’']? [Nn]ote\b")
EXTERNAL = re.compile(r"\\cite|\(#cite:|\b[A-Z][a-z]+(?:--[A-Z][a-z]+)*(?: et al\.)?,\s*$")

def hits():
    for paper in sorted((ROOT / "folio").iterdir()):
        if not paper.is_dir():
            continue
        for md in sorted(paper.glob("*/**/*.md")):
            rel = md.relative_to(paper).parts
            if rel[0] == "lean" or md.stem.startswith(GENERATED):
                continue
            t = MASK.sub(lambda m: re.sub(r"[^\n]", " ", m.group()), md.read_text())
            linked = []
            for m in LINK.finditer(t):
                linked.append((m.start(), m.end()))
                if m.group(2).startswith("#") and not m.group(2).startswith("#cite:") \
                        and re.fullmatch(r"(?:Chapter|Section) [0-9.]+[a-z]?", m.group(1).strip()):
                    yield md.relative_to(ROOT), t.count("\n", 0, m.start()) + 1, "numbered-link-text", m.group(0)
            for m in REF.finditer(t):
                if any(a <= m.start() < b for a, b in linked):
                    continue
                # An external citation may wrap onto the next line ("Chari--Pressley,\n Chapter 10").
                before = " ".join(t[max(0, m.start() - 80):m.start()].split())
                if EXTERNAL.search(before) or re.search(r"\bsee [A-Z][a-z]+,\s*$", before):
                    continue
                yield md.relative_to(ROOT), t.count("\n", 0, m.start()) + 1, "bare-internal-ref", m.group(0)

found = sorted(set(hits()))
if "--count" in sys.argv:
    print(len(found)); sys.exit(0)
for f, line, kind, text in found:
    print(f"{f}:{line}: {kind}: {text}")
print(f"{len(found)} internal reference(s) not linked")
if "--check" in sys.argv and found:
    sys.exit(1)
