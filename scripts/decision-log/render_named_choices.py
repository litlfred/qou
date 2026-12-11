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
        REG.write_text("\n".join(lines[:s] + new + lines[e:]))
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
