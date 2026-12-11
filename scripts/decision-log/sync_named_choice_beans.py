#!/usr/bin/env python3
"""One work item (bean) per open N-table row, nested milestone -> epic -> row.

The beans' own nesting carries the hierarchy and the dependencies: each row's
bean has `parent` = its group's epic (under milestone qou-nt00) and
`blocked_by` = the beans of the open rows in its "Rests on" cell. The decision
record gets `workItem` = the bean id, so the viewer and the rendered table can
show the nesting without a second dependency system.

Usage: sync_named_choice_beans.py <beans-checkout>   (branch cat/cat-harness/beans)
Writes beans/defs/ there and updates decisions/records here. Existing bean
files are left alone except for parent and blocked_by.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
RECORDS = ROOT / "decisions/records"
MILESTONE = "qou-nt00"
EPICS = {  # register group -> epic bean (existing nt02..nt07, new nt11..nt14)
    "Neutral words": ("qou-nt02", None),
    "Fibre": ("qou-nt11", "N-table: Fibre (N46)"),
    "Quark, hadron and lepton words": ("qou-nt04", None),
    "Colour, flavour and generations": ("qou-nt12", "N-table: Colour, flavour and generations (N34, N37)"),
    "Electroweak and antiparticles": ("qou-nt05", None),
    "Mass tower": ("qou-nt06", None),
    "Gravity": ("qou-nt07", None),
    "Nuclear length and conventions": ("qou-nt13", "N-table: Nuclear length and conventions (N45, N47)"),
    "Production nuclear arm": ("qou-nt14", "N-table: Production nuclear arm, selected constants (N50–N54)"),
}
NOW = "2026-12-11T16:30:00Z"


def epic_for(group: str):
    for k, v in EPICS.items():
        if group.startswith(k):
            return v
    return (MILESTONE, None)


def slug(s: str) -> str:
    s = re.sub(r"[^a-z0-9]+", "-", s.lower()).strip("-")
    return s[:50].rstrip("-")


def write_bean(defs: Path, bid: str, title: str, typ: str, parent: str, blocked: list[str], body: str):
    existing = list(defs.glob(f"{bid}--*.md"))
    fm = ["---", f"# {bid}", "$schema: bean/1.0.0", "title: " + json.dumps(title, ensure_ascii=False),
          "status: todo", f"type: {typ}", "priority: normal", "tags:", "    - named-choices", "    - decision-log",
          f"created_at: {NOW}", f"updated_at: {NOW}", f"parent: {parent}"]
    if blocked:
        fm += ["blocked_by:"] + [f"    - {b}" for b in blocked]
    fm += ["---", "", body, ""]
    if existing:
        text = existing[0].read_text()
        text = re.sub(r"^parent: .*$", f"parent: {parent}", text, count=1, flags=re.M)
        text = re.sub(r"^blocked_by:\n(?:    - .*\n)*", "", text, flags=re.M)
        if blocked:
            text = text.replace(f"parent: {parent}\n", f"parent: {parent}\nblocked_by:\n" + "".join(f"    - {b}\n" for b in blocked), 1)
        existing[0].write_text(text)
        return existing[0]
    p = defs / f"{bid}--{slug(title)}.md"
    p.write_text("\n".join(fm))
    return p


def main(argv) -> int:
    defs = Path(argv[0]) / "beans/defs"
    recs = {}
    for f in RECORDS.glob("DR-*.json"):
        r = json.loads(f.read_text())
        if r.get("kind") == "named-choice" and r.get("milestone") == MILESTONE:
            recs[r["id"]] = (f, r)
    open_rows = {rid: r for rid, (f, r) in recs.items() if r["status"] in ("raised", "triaged", "recommended")}
    bean_of_n = {}
    for rid, r in open_rows.items():
        bean_of_n.update({n: "qou-nq%02d" % int(r["extensions"]["ids"][0][1:]) for n in r["extensions"]["ids"]})
    made_epics = set()
    for rid, r in sorted(open_rows.items(), key=lambda kv: kv[1]["extensions"]["order"]):
        ext = r["extensions"]
        epic, new_title = epic_for(ext["group"])
        if new_title and epic not in made_epics:
            write_bean(defs, epic, new_title, "epic", MILESTONE, [],
                       f"Epic for the register group \"{ext['group'].split(' (')[0]}\" of the N-table milestone {MILESTONE}. "
                       "Its children are one task per open named choice (decision-log records, kind named-choice).")
            made_epics.add(epic)
        bid = bean_of_n[ext["ids"][0]]
        rests = re.findall(r"refterm\[(N\d+)\]", ext["restsOnCell"])
        blocked = sorted({bean_of_n[n] for n in rests if n in bean_of_n and bean_of_n[n] != bid})
        title = r["title"] if len(r["title"]) <= 110 else r["title"][:108].rsplit(" ", 1)[0] + "…"
        body = (f"Open question {rid} in the decision log (decisions/records/{rid}.json): can named choice "
                f"{', '.join(ext['ids'])} be derived, merged or retired, or must it stay a choice?\n\n"
                f"Register row: {ext['register']} (group \"{ext['group']}\"). Rests on: "
                f"{', '.join(rests) or 'nothing'}. Changing or retiring the choice needs the owner's card.")
        write_bean(defs, bid, title, "task", epic, blocked, body)
        f = recs[rid][0]
        r["workItem"] = bid
        r["extensions"]["epic"] = epic
        if blocked:
            r["extensions"]["blockedBy"] = blocked
        f.write_text(json.dumps(r, indent=2, ensure_ascii=False) + "\n")
    for rid, (f, r) in recs.items():
        if rid not in open_rows:
            r["extensions"]["epic"] = epic_for(r["extensions"]["group"] or "")[0]
            f.write_text(json.dumps(r, indent=2, ensure_ascii=False) + "\n")
    print(f"{len(open_rows)} row beans, {len(made_epics)} new epics")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
