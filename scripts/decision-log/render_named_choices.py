#!/usr/bin/env python3
"""Render the N-table (named choices register) from the decision log.

Reads decisions/records/*.json of kind named-choice, milestone qou-nt00, in
extensions.order, and prints the register's markdown table in exactly the
format scripts/named-choices-ratchet.py parses (Group | ID | Choice | Rests
on); --hierarchy adds the nesting milestone -> epic -> row (indented) and
a Work item column with each row's bean and its blockers. --check compares it with the table in the register and exits 1 on any
difference; --write replaces the table in the register (for the owner of the
register to switch on, once records are the source).
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REG = ROOT / "folio/quantum-observable-universe/introduction/intro-named-choices.md"


def render() -> list[str]:
    recs = [json.loads(p.read_text()) for p in (ROOT / "decisions/records").glob("DR-*.json")]
    rows = sorted((r for r in recs if r.get("kind") == "named-choice" and r.get("milestone") == "qou-nt00"),
                  key=lambda r: r["extensions"]["order"])
    head = ["| Group | ID | Choice | Rests on |", "|---|---|---|---|"]
    return head + [f"| {e['groupCell']} | {e['idCell']} | {e['statementCell']} | {e['restsOnCell']} |"
                   for e in (r["extensions"] for r in rows)]


def render_hierarchy() -> list[str]:
    """The same rows nested milestone -> epic -> row, with the work item and
    its blockers: the format to switch to (the ratchet reads columns 1-2 only,
    so it parses this unchanged)."""
    recs = [json.loads(p.read_text()) for p in (ROOT / "decisions/records").glob("DR-*.json")]
    rows = sorted((r for r in recs if r.get("kind") == "named-choice" and r.get("milestone") == "qou-nt00"),
                  key=lambda r: r["extensions"]["order"])
    out = ["| Group | ID | Choice | Rests on | Work item |", "|---|---|---|---|---|",
           "| **N-table to zero** (milestone `qou-nt00`) |  |  |  |  |"]
    for r in rows:
        e = r["extensions"]
        g = e["groupCell"]
        if g:
            g = f"{g} · epic `{e.get('epic', 'qou-nt00')}`"
        wi = f"`{r['workItem']}`" if r.get("workItem") else ""
        if e.get("blockedBy"):
            wi += " blocked by " + ", ".join(f"`{b}`" for b in e["blockedBy"])
        out.append(f"| {g} | &emsp;&emsp;↳ {e['idCell']} | {e['statementCell']} | {e['restsOnCell']} | {wi} |")
    return out


TOP_LEVEL_LIMIT = 19  # owner, 2026-12-11: past 19 top-level open questions, the rest goes behind "see more" / to an appendix
APPENDIX = "folio/quantum-observable-universe/appendix-open-questions/appendix-named-choices-continued.md"


def split_overflow(table: list[str], limit: int = TOP_LEVEL_LIMIT):
    """Keep the header and the first `limit` open (non-Retired) rows inline;
    move the rest, and every retired row, to an overflow table for the website's
    "see more" and the PDF appendix. Returns (inline, overflow); overflow is
    empty when there are at most `limit` open rows."""
    head, body = table[:2], table[2:]
    group, rows = None, []
    for line in body:
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if cells[0]:
            group = cells[0]
        is_open = ":defterm[" in cells[1] and not (group or "").startswith("Retired")
        rows.append((group, cells, is_open))
    open_idx = [i for i, r in enumerate(rows) if r[2]]
    if len(open_idx) <= limit:
        return table, []
    keep = set(open_idx[:limit])
    inline, overflow = list(head), list(head)
    last = {True: None, False: None}
    for i, (g, cells, is_open) in enumerate(rows):
        side = i in keep or (not is_open and ":defterm[" not in cells[1])  # milestone/header rows stay inline
        if ":defterm[" in cells[1] and not cells[0] and last[side] != g:
            cells = [g] + cells[1:]
        if ":defterm[" in cells[1]:
            last[side] = g
        (inline if side else overflow).append("| " + " | ".join(cells) + " |")
    open_rows = open_idx
    more = len(open_rows) - limit
    inline.append("| | | " + f"{more} more open questions and the retired choices: see more on the website, "
                  f"or the appendix [Named choices (continued)](#appendix-named-choices-continued) in the PDF. | | |"
                  + (" |" if head[0].count("|") > 5 else ""))
    return inline, overflow


def split(lines):
    s = next(i for i, l in enumerate(lines) if l.startswith("| Group | ID |"))
    e = s
    while e < len(lines) and lines[e].startswith("|"):
        e += 1
    return s, e


def norm(l: str) -> str:
    cells = [c.strip() for c in l.strip().strip("|").split(" | ")]
    return " | ".join(cells)


def main(argv) -> int:
    lines = REG.read_text().split("\n")
    s, e = split(lines)
    new = render_hierarchy() if "--hierarchy" in argv else render()
    if "--write" in argv:
        inline, overflow = split_overflow(new)
        REG.write_text("\n".join(lines[:s] + inline + lines[e:]))
        if overflow:
            app = ROOT / APPENDIX
            app.parent.mkdir(parents=True, exist_ok=True)
            app.write_text("Named choices beyond the first open ones shown in the introduction, generated from the "
                           "decision log (milestone qou-nt00). On the website this table sits behind the register's "
                           "\"see more\".\n\n" + "\n".join(overflow) + "\n")
        return 0
    if "--check" in argv:
        old = lines[s:e]
        bad = [(i, a, b) for i, (a, b) in enumerate(zip(old, new)) if norm(a) != norm(b)]
        if len(old) != len(new) or bad:
            print(f"register table differs from records: {len(old)} vs {len(new)} rows; first diff {bad[:1]}")
            return 1
        print(f"register table matches {len(new) - 2} records")
        return 0
    print("\n".join(new))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
