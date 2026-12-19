#!/usr/bin/env python3
"""Link the first prose use of each defined term in each block with :refterm.

    python3 scripts/link-defined-terms.py                 # dry run: report counts
    python3 scripts/link-defined-terms.py --apply [--chapters a,b]
    python3 scripts/link-defined-terms.py --check   # QA: exit 1 if any use is unlinked
    python3 scripts/link-defined-terms.py --count   # print only the unlinked count

`--count` is what scripts/lint-gates.sh records as `term-links:unlinked`, a
ratchet against scripts/lint-baseline.json: the count may only fall.

Owner, 2026-11-28: "make sure defined terms are properly linked in narratives".
Owner, same day: '"link the first use in each block" is enough'. That is what
the validator's `term-mention-coverage` rule asks for: one :refterm per
(block, term). Terms come from every :defterm[label]{#slug} in the
paper (the label) and from each slug read as words, as the validator reads them.

Never touched: math ($...$, $$...$$, \\(...\\), \\[...\\]), fenced and inline
code, headings, existing directives and markdown links, HTML comments, and the
block's own defined terms. Terms listed in scripts/link-defined-terms.skip
(one phrase per line) are never linked.
The matched text is kept as the link label. Longer terms are matched first, so
"aether deformation parameter" wins over "aether" where both fit.
"""
import json, re, sys, collections
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAPER = ROOT / "folio" / "quantum-observable-universe"
SKIP = ROOT / "scripts" / "link-defined-terms.skip"

apply = "--apply" in sys.argv
check = "--check" in sys.argv
count_only = "--count" in sys.argv
chapters = None
if "--chapters" in sys.argv:
    chapters = set(sys.argv[sys.argv.index("--chapters") + 1].split(","))

DEF = re.compile(r":defterm\[([^\]]*)\]\{#([^}]+)\}")
skip = set()
if SKIP.exists():
    skip = {l.strip().lower() for l in SKIP.read_text().splitlines() if l.strip() and not l.startswith("#")}

mds = sorted(p for p in PAPER.glob("*/*.md"))
phrases = {}  # lower phrase -> slug
for p in mds:
    for label, slug in DEF.findall(p.read_text()):
        if "$" in label or "\\" in label or ":" in label:
            continue
        phrases.setdefault(label.strip().lower(), slug)
slug_block = {}  # slug -> label of the block that defines it
for e in json.loads((PAPER / "glossary.json").read_text())["entries"]:
    phrases.setdefault(e["slug"].replace("-", " "), e["slug"])
    slug_block.setdefault(e["slug"], e["block"])
MDLINK = re.compile(r"\]\(#([^)\s]+)\)")
phrases = {k: v for k, v in phrases.items() if len(k) >= 4 and k not in skip}
compiled = [(k, v, re.compile(r"(?<![\w\-])" + re.escape(k) + r"(?![\w\-])", re.I))
            for k, v in sorted(phrases.items(), key=lambda kv: -len(kv[0]))]

MASK = re.compile(
    r"```.*?```|~~~.*?~~~|<!--.*?-->|\$\$.*?\$\$|\$[^$\n]+\$|\\\(.*?\\\)|\\\[.*?\\\]"
    r"|`[^`\n]*`|:(?:defterm|refterm|val)\[[^\]]*\](?:\{[^}]*\})?|!?\[[^\]]*\]\([^)]*\)"
    r"|^#{1,6} .*$|<[^>\n]+>|\{#[^}]*\}",
    re.S | re.M)

def masked_spans(t):
    return [(m.start(), m.end()) for m in MASK.finditer(t)]

stats = collections.Counter(); per_term = collections.Counter(); files = 0
for p in mds:
    if chapters and p.parent.name not in chapters:
        continue
    if p.parent.name == "notation" and p.stem.startswith(("volume-index", "notation-sources", "definition-index")):
        continue
    t = p.read_text()
    own = {s for _, s in DEF.findall(t)}
    # A block that already links the term's definition (a markdown link to its
    # block label, or a :refterm) needs no second link.
    linked = set(MDLINK.findall(t)) | set(re.findall(r":refterm\[[^\]]*\]\{#([^}]+)\}", t))
    cov = bytearray(len(t) + 2)
    def mark(a, b):
        cov[max(a, 0):b] = b"\x01" * (min(b, len(cov)) - max(a, 0))
    for a, b in masked_spans(t):
        mark(a, b)
    edits = []
    tl = t.lower()
    for k, slug, rx in compiled:
        if k not in tl:  # cheap prefilter: most terms are absent from most blocks
            continue
        if slug in own or slug in linked or slug_block.get(slug) in linked:
            # Not linked here, but a shorter term must not match inside it.
            for m in rx.finditer(t):
                mark(m.start(), m.end())
            continue
        for m in rx.finditer(t):
            a, b = m.start(), m.end()
            if any(cov[a:b]):
                continue
            edits.append((a, b, slug, k))
            mark(a - 1, b + 1)  # no nested or adjacent second link
            break  # first use per block (owner: "link the first use in each block is enough")
        # Later uses stay plain, but a shorter term must not match inside them.
        for m in rx.finditer(t):
            mark(m.start(), m.end())
    if not edits:
        continue
    files += 1
    for a, b, slug, k in edits:
        per_term[k] += 1
    stats["links"] += len(edits)
    if apply:
        for a, b, slug, _ in sorted(edits, reverse=True):
            t = t[:a] + f":refterm[{t[a:b]}]{{#{slug}}}" + t[b:]
        p.write_text(t)
if count_only:
    print(stats["links"])
    sys.exit(0)
verb = "applied" if apply else ("unlinked" if check else "would add")
print(f"{verb} {stats['links']} links in {files} files; {len(phrases)} terms, {len(skip)} skipped")
for k, n in per_term.most_common(25):
    print(f"  {n:5d}  {k}")
if check and stats["links"]:
    print("term links: first uses above are not wrapped in :refterm; run with --apply")
    sys.exit(1)
