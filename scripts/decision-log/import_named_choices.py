#!/usr/bin/env python3
"""Named choices (the N-table) as open questions in the decision log.

Reads the register folio/quantum-observable-universe/introduction/
intro-named-choices.md (owned by the named-choices work; this script only
reads it) and writes one decision record per table row under milestone
qou-nt00 ("N-table to zero"):

- an active row is an OPEN question (status raised): can this choice be
  derived, merged or retired?
- a "(convention)" row is closed as decided (outcome convention);
- an "(identification)" row is closed as decided (outcome identification);
- a row under "Retired" is closed (outcome merged / derived / cited-premise /
  retired / replaced / relabelled).

`extensions` keeps the row's cells verbatim and its position, so
render_named_choices.py can regenerate the table from the records. Ids are
pinned in decisions/backfill-map.json under "nchoice:<ids>"; hand-cleaned
titles (history entry "clean") are kept.
"""
from __future__ import annotations

import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REG = ROOT / "folio/quantum-observable-universe/introduction/intro-named-choices.md"
OUT = ROOT / "decisions/records"
MAP = ROOT / "decisions/backfill-map.json"
MILESTONE = "qou-nt00"
DEFTERM = re.compile(r":defterm\[(N\d+)\]")
OUTCOMES = [("merged", r"^Merged"), ("derived", r"^Derived"), ("cited-premise", r"^Moved to a cited premise"),
            ("replaced", r"^Replaced"), ("relabelled", r"^Relabelled"), ("retired", r"^Retired")]


def plain(s: str) -> str:
    s = re.sub(r":(?:def|ref)term\[([^\]]+)\]\{[^}]*\}", r"\1", s)
    s = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", s)
    s = s.replace("**", "")
    return re.sub(r"\s+", " ", s).strip()


def first_sentence(s: str, limit: int = 180) -> str:
    m = re.match(r"(.+?[.!?])(\s|$)", s)
    t = m.group(1) if m and len(m.group(1)) >= 20 else s
    if len(t) > limit:
        t = t[:limit].rsplit(" ", 1)[0].rstrip(",;:") + "…"
    return t.rstrip(".")


def table_rows():
    lines = REG.read_text().split("\n")
    start = next(i for i, l in enumerate(lines) if l.startswith("| Group | ID |"))
    group = None
    for i in range(start + 2, len(lines)):
        l = lines[i]
        if not l.startswith("|"):
            break
        cells = [c.strip() for c in l.strip()[1:-1].split(" | ")]
        if len(cells) != 4:
            cells = [c.strip() for c in l.strip().strip("|").split("|")]
            cells = [cells[0], cells[1], " | ".join(cells[2:-1]), cells[-1]]
        g, idc, stmt, rests = cells
        if g:
            group = g
        yield {"line": i + 1, "groupCell": g, "group": group, "idCell": idc, "statement": stmt, "restsOn": rests}


def sha() -> str:
    try:
        return subprocess.check_output(["git", "-C", str(ROOT), "rev-parse", "--short=9", "HEAD"], text=True).strip()
    except Exception:
        return "main"


def main() -> int:
    head = sha()
    idmap = json.loads(MAP.read_text())
    nxt = max(int(v[3:]) for v in idmap.values()) + 1
    rel = REG.relative_to(ROOT).as_posix()
    n = 0
    for order, row in enumerate(table_rows()):
        ids = DEFTERM.findall(row["idCell"])
        key = "nchoice:" + ",".join(ids)
        if key not in idmap:
            idmap[key] = f"DR-{nxt:04d}"
            nxt += 1
        rid = idmap[key]
        retired = (row["group"] or "").startswith("Retired")
        convention = "(convention)" in row["idCell"]
        identification = "(identification)" in row["idCell"]
        text = plain(row["statement"])
        label = ", ".join(ids)
        if retired:
            status = "closed"
            outcome = next((o for o, rx in OUTCOMES if re.match(rx, text)), "retired")
        elif convention:
            status, outcome = "decided", "convention"
        elif identification:
            status, outcome = "decided", "identification"
        else:
            status, outcome = "raised", None
        rec = {
            "$schema": "decision-record/1.0.0",
            "id": rid,
            "status": status,
            "kind": "named-choice",
            "milestone": MILESTONE,
            "title": f"{label}: {first_sentence(text)}",
            "decides": (f"Can named choice {label} be derived, merged or retired, or must it stay a choice?"),
            "statement": f"{label}: {text}",
            "topics": ["named-choices"] + ([re.sub(r'\W+', '-', plain(row['group']).split('(')[0].strip().lower()).strip('-')] if row["group"] else []),
            "participants": [{"id": "github:litlfred", "name": "Carl", "kind": "person", "role": "decider"},
                             {"id": "agent:named-choices-thread", "name": "Named-choices thread agent", "kind": "agent", "role": "recommender"}],
            "sources": [{"kind": "file", "ref": f"{rel}#L{row['line']}",
                         "url": f"https://github.com/litlfred/qou/blob/{head}/{rel}#L{row['line']}"}],
            "history": [{"at": "2026-12-11", "transition": "backfill", "by": "agent:decision-log-backfill",
                         "task": "Process_DecisionLog#Task_Raise", "note": f"from the N-table register, row {order + 1}"}],
            "extensions": {"register": rel, "order": order, "groupCell": row["groupCell"], "group": row["group"],
                           "idCell": row["idCell"], "statementCell": row["statement"], "restsOnCell": row["restsOn"],
                           "ids": ids, "counted": not retired and not convention},
        }
        if outcome:
            rec["outcome"] = outcome
            rec["authority"] = "unrecorded"
            rec["decidedAt"] = "2026-12-11"
        refs = sorted(set(re.findall(r"refterm\[(N\d+)\]", row["restsOn"] + " " + row["statement"])) - set(ids))
        if refs:
            rec["context"] = "Rests on or refers to " + ", ".join(refs) + "."
        path = OUT / f"{rid}.json"
        if path.exists():
            old = json.loads(path.read_text())
            if any(h.get("transition") == "clean" for h in old.get("history", [])):
                for k in ("title", "statement", "decides", "topics", "context"):
                    if k in old:
                        rec[k] = old[k]
            for k in ("authority", "decidedAt", "sources"):
                if k in old and old.get("status") == rec["status"] and k != "sources":
                    rec[k] = old[k]
            rec["history"] = old["history"]
        path.write_text(json.dumps(rec, indent=2, ensure_ascii=False) + "\n")
        n += 1
    MAP.write_text(json.dumps(idmap, indent=1) + "\n")
    print(f"{n} named-choice records under {MILESTONE}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
