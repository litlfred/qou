#!/usr/bin/env python3
"""Flag maths in doc comments that Markdown mangles before KaTeX sees it.

    python3 scripts/check-doc-math.py [--strict] [DIR ...]   (default: crates)

rustdoc (and any CommonMark renderer) reads backslash + ASCII punctuation as
an escape and drops the backslash, so `$q\\,x$` reaches KaTeX as `$q,x$` and
`$\\{0\\}$` as `${0}$`. In a doc comment write the backslash twice:
`$q\\\\,x$`. Scans Rust `///` and `//!` comments and Python docstrings. Each
hit prints file:line, the maths span and the escapes to double. Warns only;
--strict exits 1 on any hit.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

# An odd run of backslashes before punctuation: the last one is an escape.
BAD = re.compile(r"(?:^|[^\\])(?:\\\\)*\\([,;:!{}|#%&_<>])")
MATH = re.compile(r"(?<!\\)(\$\$?)(.+?)(?<!\\)\1")


def doc_lines(p: Path):
    text = p.read_text(encoding="utf-8", errors="ignore")
    if p.suffix == ".rs":
        for i, line in enumerate(text.splitlines(), 1):
            m = re.match(r"\s*(?:///|//!)(.*)", line)
            if m:
                yield i, m.group(1)
    elif p.suffix == ".py":
        for m in re.finditer(r'("""|\'\'\')(.*?)\1', text, re.S):
            base = text.count("\n", 0, m.start()) + 1
            for k, line in enumerate(m.group(2).splitlines()):
                yield base + k, line


def main() -> int:
    args = [a for a in sys.argv[1:] if a != "--strict"]
    strict = "--strict" in sys.argv[1:]
    hits = []
    for root in args or ["crates"]:
        for p in sorted(Path(root).rglob("*")):
            if p.suffix not in (".rs", ".py") or "/target/" in str(p):
                continue
            for i, line in doc_lines(p):
                for mm in MATH.finditer(line):
                    esc = sorted({"\\" + c for c in BAD.findall(mm.group(2))})
                    if esc:
                        hits.append(f"{p}:{i}: {mm.group(0)[:90]}  (double the backslash in {' '.join(esc)})")
    print(f"check-doc-math: {len(hits)} doc line(s) with maths Markdown will mangle")
    for h in hits:
        print("  " + h)
    return 1 if strict and hits else 0


if __name__ == "__main__":
    sys.exit(main())
