#!/usr/bin/env python3
"""Every content block that names an empirical data source cites it.

Issue #11025 (owner, 2026-12-03): "references to CODATA, AME etc should be
linked back to their source (via biblio)". A block that compares a model value
with CODATA, PDG, AME, NUBASE or ENSDF in plain text gives the reader no way to
reach the evaluation it means. The fix is one ``\\cite{key}`` per block and
source, at the first prose mention; the bibliography entry carries the DOI.

What counts as a mention
------------------------
The source name in **prose** of a content block (a ``.md`` with a sibling
``.ts``). Masked first, so never matched and never edited: fenced and inline
code, inline and display math (``B_{\\mathrm{AME}}`` is a symbol, not a
citation site), link text and targets, ``:refterm``/``:defterm`` directives,
HTML comments and heading lines. A block title copied into a link (the volume
indices) is therefore not a mention.

Which entry a mention means
---------------------------
=================================  ==============
``CODATA 2010`` / ``CODATA-2010``  ``codata2010``
``CODATA 2018`` / ``CODATA-2018``  ``codata2018``
``CODATA 2022`` / bare ``CODATA``  ``codata2022``
``AME2020`` / bare ``AME``         ``ame2020``
``PDG`` / ``PDG 2024``             ``pdg2024``
``NUBASE`` / ``NUBASE2020``        ``nubase2020``
``ENSDF`` / ``NNDC``               ``nndc2024``
=================================  ==============

A bare ``CODATA`` in a block that names only the 2018 vintage is read as 2018.
A year with no entry (``AME2016``, ``CODATA 2014``) is reported and never
guessed. A block is satisfied for a source when its ``.md`` already holds a
``\\cite{}`` or ``[..](#cite:key)`` link naming any of that source's keys (``ame2020tables`` satisfies AME).

Usage::

    python3 scripts/data-source-cite-audit.py            # report
    python3 scripts/data-source-cite-audit.py --check    # exit 1 on any finding
    python3 scripts/data-source-cite-audit.py --fix      # insert the citations
    python3 scripts/data-source-cite-audit.py --check a.md b.ts   # only these blocks

``scripts/check-sidecars.sh`` runs ``--check`` on the blocks a change touches.

``--fix`` inserts `` \\cite{key}`` after the first clean prose mention (one
not glued to a following word by a hyphen, such as ``AME-inverted``, when a
clean one exists) and adds the key to the block's ``.ts`` ``cites:`` array
when it has one. It changes no number and no claim.
"""
from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CONTENT = ROOT / "folio"

# source -> (mention regex, keys that satisfy it)
SOURCES: dict[str, tuple[re.Pattern[str], tuple[str, ...]]] = {
    "CODATA": (re.compile(r"\bCODATA(?:[\s\-]?(\d{4})\b)?(?![A-Za-z_])"), ("codata2022", "codata2018", "codata2010")),
    "AME": (re.compile(r"\bAME(?:[\s\-]?(\d{4})\b)?(?![A-Za-z_])"), ("ame2020", "ame2020tables")),
    "PDG": (re.compile(r"\bPDG(?:[\s\-]?(\d{4})\b)?(?![A-Za-z_])"), ("pdg2024",)),
    "NUBASE": (re.compile(r"\bNUBASE(?:[\s\-]?(\d{4})\b)?(?![A-Za-z_])"), ("nubase2020",)),
    "ENSDF": (re.compile(r"\b(?:ENSDF|NNDC)\b()"), ("nndc2024",)),
}
EDITION = {
    ("CODATA", "2010"): "codata2010",
    ("CODATA", "2018"): "codata2018",
    ("CODATA", "2022"): "codata2022",
    ("AME", "2020"): "ame2020",
    ("PDG", "2024"): "pdg2024",
    ("NUBASE", "2020"): "nubase2020",
}
DEFAULT = {"CODATA": "codata2022", "AME": "ame2020", "PDG": "pdg2024",
           "NUBASE": "nubase2020", "ENSDF": "nndc2024"}

MASKS = [
    re.compile(r"```.*?```", re.S),
    re.compile(r"<!--.*?-->", re.S),
    re.compile(r"\{\{.*?\}\}", re.S),
    re.compile(r"\$\$.*?\$\$", re.S),
    re.compile(r"(?<!\\)\$(?:\\.|[^$\\])+\$", re.S),
    re.compile(r"\\\(.*?\\\)", re.S),
    re.compile(r"`[^`\n]*`"),
    re.compile(r":(?:ref|def)term\[[^\]]*\](?:\{[^}]*\})?"),
    re.compile(r"!?\[[^\]\n]*\]\([^)\n]*\)"),
    re.compile(r"\\cite[tp]?(?:\[[^\]]*\])?\{[^}]*\}"),
    re.compile(r"^#{1,6} .*$", re.M),
]
CITE = re.compile(r"\\cite[tp]?(?:\[[^\]]*\])?\{([^}]*)\}")


def mask(text: str) -> str:
    out = text
    for pat in MASKS:
        out = pat.sub(lambda m: " " * len(m.group(0)), out)
    return out


def cited_keys(text: str) -> set[str]:
    keys: set[str] = set()
    for m in CITE.finditer(text):
        keys.update(k.strip() for k in m.group(1).split(","))
    # The link form [key](#cite:key) is another citation spelling in the corpus.
    keys.update(re.findall(r"#cite:([\w.\-]+)", text))
    # Pandoc citation brackets [@key1; @key2] are also valid in block prose.
    for m in re.finditer(r"\[([^\]]*@[^\]]*)\]", text):
        keys.update(re.findall(r"@([\w.\-]+)", m.group(1)))
    return keys


def resolve(src: str, year: str, block_years: set[str]) -> str | None:
    if year:
        return EDITION.get((src, year))
    if src == "CODATA" and block_years == {"2010"}:
        return "codata2010"
    if src == "CODATA" and block_years == {"2018"}:
        return "codata2018"
    return DEFAULT[src]


def token_end(text: str, end: int) -> tuple[int, bool]:
    """Extend a mention over a glued compound and closing emphasis."""
    clean = True
    m = re.match(r"(?:'s|’s|[\-–][\w\-–]+)?", text[end:])
    if m and m.group(0) and m.group(0)[0] in "-–":
        clean = False
    end += len(m.group(0)) if m else 0
    m = re.match(r"\*{1,2}|_{1,2}", text[end:])
    if m:
        end += len(m.group(0))
    return end, clean


def scan(md: Path) -> list[dict]:
    text = md.read_text(encoding="utf-8")
    # Generated volume/notation indices copy block titles into table cells and
    # are not hand-edited prose (regenerated by scripts/gen-volume-indices.ts).
    if text.startswith("<!-- Generated by scripts/gen-volume-indices.ts."):
        return []
    prose = mask(text)
    have = cited_keys(text)
    findings: list[dict] = []
    for src, (pat, keys) in SOURCES.items():
        hits = list(pat.finditer(prose))
        if not hits:
            continue
        years = {h.group(1) for h in hits if h.group(1)}
        wanted: dict[str, list[tuple[int, bool, str]]] = {}
        for h in hits:
            key = resolve(src, h.group(1) or "", years)
            if key is None:
                findings.append(dict(src=src, key=None, mention=h.group(0), pos=h.start()))
                continue
            end, clean = token_end(prose, h.end())
            wanted.setdefault(key, []).append((end, clean, h.group(0)))
        for key, sites in wanted.items():
            if key in have or (src == "AME" and have & set(keys)):
                continue
            end, _, mention = next((s for s in sites if s[1]), sites[0])
            findings.append(dict(src=src, key=key, mention=mention, pos=end))
    return findings


def add_ts_cite(ts: Path, key: str) -> None:
    """Append ``key`` to the block's ``cites: [...]`` array, if it has one."""
    s = ts.read_text(encoding="utf-8")
    m = re.search(r"\bcites:\s*\[", s)
    if not m:
        return
    close = s.index("]", m.end())
    body = s[m.end():close]
    if re.search(r"[\"']" + re.escape(key) + r"[\"']", body):
        return
    head = body.rstrip()
    tail = body[len(head):]
    sep = "" if not head.strip() or head.endswith(",") else ","
    if "\n" in body:
        pad = re.search(r"\n([ \t]*)\S", body)
        new = head + sep + "\n" + (pad.group(1) if pad else "    ") + f'"{key}",' + tail
    else:
        new = head + (sep + " " if head.strip() else "") + f'"{key}"' + tail
    ts.write_text(s[:m.end()] + new + s[close:], encoding="utf-8")


def blocks() -> list[Path]:
    return sorted(p for p in CONTENT.rglob("*.md")
                  if p.with_suffix(".ts").is_file() and "node_modules" not in p.parts)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--check", action="store_true", help="exit 1 on any finding")
    ap.add_argument("--fix", action="store_true", help="insert the missing citations")
    ap.add_argument("paths", nargs="*", help="limit to these .md/.ts files (default: every block)")
    args = ap.parse_args()
    targets = blocks()
    if args.paths:
        wanted = {(ROOT / p).resolve().with_suffix(".md") for p in args.paths}
        targets = [md for md in targets if md.resolve() in wanted]

    total = 0
    unknown = 0
    for md in targets:
        found = scan(md)
        if not found:
            continue
        rel = md.relative_to(ROOT)
        if args.fix:
            text = md.read_text(encoding="utf-8")
            for f in sorted((f for f in found if f["key"]), key=lambda f: -f["pos"]):
                text = text[:f["pos"]] + f" \\cite{{{f['key']}}}" + text[f["pos"]:]
                add_ts_cite(md.with_suffix(".ts"), f["key"])
            md.write_text(text, encoding="utf-8")
        for f in found:
            total += 1
            if f["key"] is None:
                unknown += 1
                print(f"{rel}: '{f['mention']}' names an edition with no bibliography entry")
            else:
                verb = "cited" if args.fix else "uncited"
                print(f"{rel}: {verb} {f['src']} mention '{f['mention']}' -> \\cite{{{f['key']}}}")
    print(f"data-source-cite-audit: {total} finding(s), {unknown} unknown edition(s)"
          + (" (fixed)" if args.fix else ""))
    if args.check and total:
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
