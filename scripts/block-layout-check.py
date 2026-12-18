#!/usr/bin/env python3
"""Content blocks carry structured content, never their own layout.

Owner, 2026-12-15: blocks whose bodies used Markdown headings rendered them
larger than the real chapter and section titles around them (an ``# h1`` is
also centred by the site CSS), and that made the paper hard to read.  "Content
blocks should not try to handle their own layout and formatting; focused on
structured content presentation."  The renderer owns sizes, centring and the
heading hierarchy; a block body only ever says what its content is.

This check finds, in the ``.md`` body of every content block under ``folio/``
(an ``.md`` beside a ``.ts``), the formatting a block must not do itself:

  heading      an ATX heading (``#`` to ``######``) or a setext heading
               (a line underlined with ``===`` or ``---``).  Use a bold
               paragraph label (``**Part I: ...**``) instead.
  html-layout  raw HTML that sets layout or size: ``<h1>``–``<h6>``,
               ``<center>``, ``align=center``, ``text-align``, ``<font>``,
               ``font-size``.
  centring     ``\\begin{center}``, ``\\centering``, ``\\centerline``.
  font-size    ``\\tiny`` ... ``\\Huge`` and ``\\normalsize`` (inside a
               ``tikzpicture``, which is a drawing and sizes its own labels,
               these are allowed).

Fenced code is skipped except ``tex`` fences, which are rendered.  Display
maths is skipped for the heading rule (a ``-``/``=`` line there is maths).

Usage
  scripts/block-layout-check.py            # list findings, exit 1 if any
  scripts/block-layout-check.py --count    # print the count only (lint-gates)
  scripts/block-layout-check.py --fix      # rewrite: headings -> bold labels,
                                           # drop centring and size switches
  scripts/block-layout-check.py --json F   # also write findings as JSON

The fix is formatting only: it never changes a word of the text or the maths.
It is a hard ratchet at zero (``scripts/lint-baseline.json`` ``block-layout``).
"""
import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FOLIO = ROOT / "folio"

ATX = re.compile(r"^( {0,3})(#{1,6})[ \t]+(.*?)(?:[ \t]+#+)?[ \t]*$")
ATX_EMPTY = re.compile(r"^ {0,3}#{1,6}[ \t]*$")
SETEXT = re.compile(r"^ {0,3}(=+|-+)[ \t]*$")
HTML = re.compile(
    r"<h[1-6]\b|<center\b|\balign\s*=\s*[\"']?center|text-align\s*:|<font\b|font-size\s*:",
    re.I,
)
CENTRE = re.compile(r"\\begin\{center\}|\\end\{center\}|\\centering\b|\\centerline\b")
SIZE = re.compile(r"\\(tiny|scriptsize|footnotesize|small|normalsize|large|Large|LARGE|huge|Huge)(?![A-Za-z])")
FENCE = re.compile(r"^ {0,3}(`{3,}|~{3,})\s*([\w-]*)")


def blocks():
    for md in sorted(FOLIO.rglob("*.md")):
        if "node_modules" in md.parts:
            continue
        if md.with_suffix(".ts").exists():
            yield md


def setext_candidate(prev):
    """Is `prev` a paragraph line that an underline below would turn into a heading?"""
    s = prev.strip()
    if not s:
        return False
    if re.match(r"^([-*+>|]|\d+[.)]\s|\$\$|```|~~~|<|:::)", s):
        return False
    if SETEXT.match(prev) or ATX.match(prev):
        return False
    return True


def scan(text):
    """Yield (line_no, rule, line) for each finding."""
    lines = text.split("\n")
    fence = None  # (marker, lang)
    math = False
    tikz = 0
    prev = ""
    for i, line in enumerate(lines, 1):
        m = FENCE.match(line)
        if m and (fence is None or line.strip().startswith(fence[0])):
            if fence is None:
                fence = (m.group(1), m.group(2).lower())
            else:
                fence = None
            prev = ""
            continue
        rendered_tex = fence is not None and fence[1] in ("tex", "latex")
        if fence is not None and not rendered_tex:
            continue
        tikz += line.count("\\begin{tikzpicture}") - line.count("\\end{tikzpicture}")
        in_tikz = tikz > 0 or "\\end{tikzpicture}" in line
        if CENTRE.search(line):
            yield i, "centring", line
        if not in_tikz and SIZE.search(line):
            yield i, "font-size", line
        if rendered_tex:
            continue
        if line.strip().count("$$") % 2 == 1:
            math = not math
            prev = ""
            continue
        if math:
            continue
        if HTML.search(line):
            yield i, "html-layout", line
        if ATX.match(line) or ATX_EMPTY.match(line):
            yield i, "heading", line
        elif SETEXT.match(line) and setext_candidate(prev) and (
            "=" in line or len(line.strip()) >= 2
        ):
            # `---` under a paragraph line is a setext h2 in CommonMark.
            yield i, "heading", prev + " / " + line
        prev = line


def label(heading_text):
    t = heading_text.strip().replace("**", "")
    t = t.strip()
    return f"**{t}**" if t else ""


def fix(text):
    findings = {(n, r) for n, r, _ in scan(text)}
    if not findings:
        return text
    lines = text.split("\n")
    out = []
    for i, line in enumerate(lines, 1):
        if (i, "heading") in findings:
            m = ATX.match(line)
            if m:
                new = label(m.group(3))
                if not new:
                    continue
                if out and out[-1].strip():
                    out.append("")
                out.append(new)
                # a label is its own paragraph: blank line after it
                if i < len(lines) and lines[i].strip():
                    out.append("")
                continue
            if ATX_EMPTY.match(line):
                continue
            # setext: the underline is this line, the text is the previous one
            if out:
                out[-1] = label(out[-1])
            if i < len(lines) and lines[i].strip():
                out.append("")
            continue
        if (i, "centring") in findings:
            stripped = CENTRE.sub("", line)
            if not stripped.strip():
                continue
            line = stripped
        if (i, "font-size") in findings:
            line = re.sub(SIZE.pattern + r"\s*", "", line)
            if not line.strip():
                continue
        out.append(line)
    return "\n".join(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--count", action="store_true")
    ap.add_argument("--fix", action="store_true")
    ap.add_argument("--json")
    a = ap.parse_args()

    if a.fix:
        changed = 0
        for md in blocks():
            text = md.read_text(encoding="utf-8")
            new = fix(text)
            if new != text:
                md.write_text(new, encoding="utf-8")
                changed += 1
        print(f"block-layout: rewrote {changed} block(s)", file=sys.stderr)

    found = []
    for md in blocks():
        for n, rule, line in scan(md.read_text(encoding="utf-8")):
            found.append({"file": str(md.relative_to(ROOT)), "line": n, "rule": rule, "text": line.strip()[:120]})
    if a.json:
        Path(a.json).write_text(json.dumps(found, indent=1) + "\n")
    if a.count:
        print(len(found))
        return 0
    for f in found:
        print(f"{f['file']}:{f['line']}: [{f['rule']}] {f['text']}")
    by = {}
    for f in found:
        by.setdefault(f["rule"], set()).add(f["file"])
    for rule, files in sorted(by.items()):
        n = sum(1 for f in found if f["rule"] == rule)
        print(f"block-layout: {rule}: {n} in {len(files)} block(s)", file=sys.stderr)
    print(f"block-layout: {len(found)} finding(s)", file=sys.stderr)
    return 1 if found else 0


if __name__ == "__main__":
    sys.exit(main())
