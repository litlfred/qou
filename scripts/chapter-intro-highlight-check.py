#!/usr/bin/env python3
"""chapter-intro-highlight-check.py: key results and classical-formula
recoveries are remarked and named in their chapter's introduction.

Standing rule from the owner (2026-12-03, relayed by the project coordinator):
where a result derives or recovers a classical formula (for example q0^2 acting
as a spring constant in all but name), say so in a remark; key results in a
chapter, classical recoveries included, are highlighted in the chapter intro.
Ruling row: docs/coordination/owner-rulings.md. Skill:
skills/local/qou-content-architecture.md section "Highlighting key results".

THE AUTHORING STEP THIS CHECKS
------------------------------
  - Tag a chapter's key result `key-result` in its .ts manifest.
  - Write the classical recovery as a `remark` tagged `classical-recovery`
    whose `interprets` names the result it reads classically.
  - Link each from the chapter's introduction block (the first block of the
    chapter manifest's first section) with `[text](#<label>)`. For a
    classical-recovery remark, a link to the remark OR to the result it
    interprets satisfies it.

FINDINGS
--------
  not-in-intro        tagged block is not linked from its chapter intro
  recovery-not-remark `classical-recovery` on a block that is not a remark
  recovery-no-target  `classical-recovery` remark without `interprets`

Exit: 0 clean (or --warn), 1 findings, 2 could not run. --selftest plants each
finding in a scratch chapter and checks it fires, then clears.
"""
from __future__ import annotations

import argparse
import os
import re
import sys
import tempfile

PAPER = "folio/quantum-observable-universe"
TAGS = ("key-result", "classical-recovery")


def parse_block(ts: str) -> dict:
    s = open(ts, encoding="utf-8").read()
    kind = re.search(r"export default\s+(\w+)\s*\(", s)
    label = re.search(r"\blabel:\s*\"([^\"]+)\"", s)
    interp = re.search(r"\binterprets:\s*\"([^\"]+)\"", s)
    tags_m = re.search(r"\btags:\s*\[([^\]]*)\]", s, re.S)
    tags = re.findall(r"\"([^\"]+)\"", tags_m.group(1)) if tags_m else []
    return {"kind": kind.group(1) if kind else "", "label": label.group(1) if label else "",
            "interprets": interp.group(1) if interp else "", "tags": tags}


def intro_of(chapter_dir: str) -> str | None:
    name = os.path.basename(chapter_dir.rstrip("/"))
    man = os.path.join(chapter_dir, f"{name}.ts")
    if not os.path.exists(man):
        return None
    m = re.search(r"blocks:\s*\[\s*\"([^\"]+)\"", open(man, encoding="utf-8").read())
    return m.group(1) if m else None


def check(paper: str) -> list[str]:
    out = []
    for ch in sorted(os.listdir(paper)):
        d = os.path.join(paper, ch)
        if not os.path.isdir(d):
            continue
        blocks = {}
        for f in os.listdir(d):
            if f.endswith(".ts") and f != f"{ch}.ts":
                blocks[f[:-3]] = parse_block(os.path.join(d, f))
        tagged = {k: b for k, b in blocks.items() if set(b["tags"]) & set(TAGS)}
        if not tagged:
            continue
        intro = intro_of(d)
        md = os.path.join(d, f"{intro}.md") if intro else ""
        text = open(md, encoding="utf-8").read() if md and os.path.exists(md) else ""
        linked = set(re.findall(r"\]\((?:[a-z0-9-]+:)?#([^)\s]+)\)", text))
        for k, b in sorted(tagged.items()):
            where = f"{ch}/{k}"
            targets = {b["label"]}
            if "classical-recovery" in b["tags"]:
                if b["kind"] != "remark":
                    out.append(f"recovery-not-remark  {where}: tagged classical-recovery but is a `{b['kind']}`; put the classical reading in a remark")
                elif not b["interprets"]:
                    out.append(f"recovery-no-target   {where}: classical-recovery remark has no `interprets`")
                targets.add(b["interprets"])
            if not (targets - {""}) & linked:
                out.append(f"not-in-intro         {where}: {', '.join(sorted(t for t in targets if t))} not linked from the chapter intro `{intro}.md`")
    return out


def selftest() -> int:
    with tempfile.TemporaryDirectory() as t:
        d = os.path.join(t, "ch")
        os.makedirs(d)
        w = lambda n, s: open(os.path.join(d, n), "w").write(s)
        w("ch.ts", 'export default chapter({ sections: [ section({ blocks: [ "ch-intro", "thm-a", "rem-a" ] }) ] });')
        w("ch-intro.ts", 'export default prose({ label: "sec:ch-intro" });')
        w("ch-intro.md", "Intro.\n")
        w("thm-a.ts", 'export default theorem({ label: "thm:a", tags: ["key-result"] });')
        w("rem-a.ts", 'export default proposition({ label: "prop:x", tags: ["classical-recovery"] });')
        got = check(t)
        kinds = sorted(x.split()[0] for x in got)
        if kinds != ["not-in-intro", "not-in-intro", "recovery-not-remark"]:
            print(f"SELFTEST FAIL (planted): {got}")
            return 1
        w("rem-a.ts", 'export default remark({ label: "rem:a", interprets: "thm:a", tags: ["classical-recovery"] });')
        w("ch-intro.md", "The key result is [the theorem](#thm:a).\n")
        got = check(t)
        if got:
            print(f"SELFTEST FAIL (fixed): {got}")
            return 1
    print("SELFTEST PASS: missing intro link and non-remark recovery flagged; linked remark of a linked result clean.")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--paper", default=PAPER)
    ap.add_argument("--all-papers", action="store_true", help="check all MEQOU paper roots (folio/meqou-*)")
    ap.add_argument("--warn", action="store_true", help="report but exit 0")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    root = os.popen("git rev-parse --show-toplevel 2>/dev/null").read().strip() or "."
    if a.all_papers:
        from pathlib import Path
        sys.path.insert(0, os.path.join(root, "scripts", "lib"))
        from paper_roots import paper_roots
        papers = [str(p) for p in paper_roots(Path(root)) if p.is_dir()]
    else:
        paper = os.path.join(root, a.paper)
        if not os.path.isdir(paper):
            print(f"chapter-intro-highlight-check: no paper at {paper}", file=sys.stderr)
            return 2
        papers = [paper]
    out = []
    for p in papers:
        out.extend(check(p))
    for line in out:
        print(line)
    print(f"chapter-intro-highlight-check: {len(out)} finding(s)")
    return 0 if (a.warn or not out) else 1


if __name__ == "__main__":
    sys.exit(main())
