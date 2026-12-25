#!/usr/bin/env python3
"""Back-fill the decision log (decisions/records/DR-*.json) from the owner
rulings ledger, docs/coordination/owner-rulings.md.

One decision-record/1.0.0 per ledger row (contract: cat-harness
schemas/skills/decision-log/decision-record.schema.json; skill
decision-log; process Process_DecisionLog). The ledger stays the verbatim
source: each record points back to its row and keeps the cleaned statement.

Re-runnable: a record whose `history` holds a `clean` entry (hand-cleaned)
keeps its title/statement; everything else is regenerated. Ids are assigned in
ledger (date, line) order on first run and then pinned by the row fingerprint
stored in decisions/backfill-map.json, so re-running never renumbers.
"""
from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LEDGER = ROOT / "docs/coordination/owner-rulings.md"
OUT = ROOT / "decisions/records"
MAP = ROOT / "decisions/backfill-map.json"
REPO = "https://github.com/litlfred/qou"

SECTION_KIND = {
    "Physics / mathematics rulings": "ruling",
    "Working instructions for agents": "working-instruction",
    "Standing rules migrated from project memory": "standing-rule",
}

TOPICS = {
    "lean": r"\blean\b|sorry|mathlib|axiom",
    "merge": r"\bmerge|merging|merge queue|grant\b",
    "pull-requests": r"\bPRs?\b|pull request",
    "beans": r"\bbeans?\b",
    "decision-cards": r"\bcards?\b|request_decision",
    "knowledge-graph": r"knowledge graph|\bKG\b|json-?ld",
    "paper": r"\bpaper\b|chapter|exposition|narrative|volume",
    "site": r"\bsite\b|\bPDF\b|preview|staging|publish",
    "nuclear": r"nuclear|binding|deuteron|isotope|Q_?β|β|(?-i:AME)",
    "mass": r"\bmass|lepton|muon|electron|proton|neutron|quark",
    "alpha-em": r"α_?EM|fine.structure|alpha",
    "transcendental": r"transcend|archimedean|strangler|analytic",
    "named-choices": r"named choice|N-table|\bN\d{1,2}\b",
    "q0": r"q₀|q_0|\bq0\b|pin\b",
    "accuracy": r"scorecard|accuracy|dashboard|fit(ted|ting)?\b",
    "conjectures": r"conjectur|Conditional",
    "knots": r"knot|braid|4₁|5₂|trefoil|Hopf|Borromean",
    "rh": r"\bRH\b|Riemann|zeta|ζ",
    "terminology": r"terminolog|rename|naming|notation|\bterm\b",
    "swarm": r"\bthread|swarm|sibling|coordinator|session",
}

CMSG = re.compile(r"cmsg_[0-9A-Za-z]{20,}")
PR = re.compile(r"(?<![\w/])#(\d{3,5})\b")
BEAN = re.compile(r"\bqou-[0-9a-z]{4}\b")
BOLD = re.compile(r"\*\*(.+?)\*\*", re.S)
VERB_OPT = re.compile(r"verbatim options?:?\s*\*\"(.+?)\"\*", re.I | re.S)
CHOICE = re.compile(r"(?:card (?:choice|answer|tap)[^*]{0,80}?)\*\"(.+?)\"\*", re.I | re.S)
OVER = re.compile(r"\bover\s+((?:\*?\"[^\"]{1,120}\"\*?(?:,\s*|\s+and\s+|\s+or\s+)?)+)", re.I)
QUOTED = re.compile(r"\"([^\"]{1,120})\"")
QUESTION = re.compile(r"\bon \"([^\"]{8,200}\?)\"|\(question \"([^\"]{8,200}\?)\"")
ITALIC_Q = re.compile(r"\*\"(.+?)\"\*", re.S)


def head_sha() -> str:
    try:
        return subprocess.check_output(["git", "-C", str(ROOT), "rev-parse", "--short=9", "HEAD"], text=True).strip()
    except Exception:
        return "main"


def strip_md(s: str) -> str:
    s = re.sub(r"\*\*|__", "", s)
    s = re.sub(r"(?<!\w)\*(?!\s)(.+?)(?<!\s)\*(?!\w)", r"\1", s)
    s = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", s)
    s = re.sub(r"\s+", " ", s)
    return s.strip()


def first_sentence(s: str, limit: int = 180) -> str:
    m = re.match(r"(.+?[.!?])(\s|$)", s)
    t = m.group(1) if m and len(m.group(1)) >= 25 else s
    if len(t) > limit:
        cut = t[:limit].rsplit(" ", 1)[0]
        t = cut.rstrip(",;:") + "…"
    return t.rstrip(".;:")


def parse_rows():
    lines = LEDGER.read_text().split("\n")
    section = None
    for n, line in enumerate(lines, 1):
        if line.startswith("## "):
            title = line[3:].strip()
            section = next((v for k, v in SECTION_KIND.items() if title.startswith(k)), None)
            continue
        if section and re.match(r"^\| 20\d\d-\d\d-\d\d", line):
            cells = [c.strip() for c in line.strip().strip("|").split("|")]
            date = re.match(r"20\d\d-\d\d-\d\d", cells[0]).group(0)
            if section == "working-instruction":
                text, where = " | ".join(cells[1:]), ""
            else:
                text = " | ".join(cells[1:-1]) if len(cells) > 2 else cells[1]
                where = cells[-1] if len(cells) > 2 else ""
            yield {"line": n, "date": date, "kind": section, "text": text, "where": where}


def fingerprint(row) -> str:
    return hashlib.sha1((row["date"] + "\x00" + row["text"]).encode()).hexdigest()[:16]


def build(row, rid: str, sha: str, prev_rid: str | None, all_rows):
    text = row["text"]
    bold = BOLD.search(text)
    lead = bold.group(1) if bold else re.split(r"\s(?:Owner|Verbatim|Recorded)\b", text, maxsplit=1)[0]
    lead = re.sub(r"^\[Superseded[^\]]*\]\s*", "", strip_md(lead))
    if len(lead) < 40 and not lead.endswith((".", "!", "?")):
        rest = re.split(r"\s(?:Owner|Verbatim|Recorded)\b", strip_md(text), maxsplit=1)[0]
        lead = re.sub(r"^\[Superseded[^\]]*\]\s*", "", rest)
        m = re.match(r"(.+?[.!?])(\s|$)", lead)
        if m:
            lead = m.group(1)
    statement = lead
    title = first_sentence(statement)
    t = strip_md(text)

    # authority and participants
    cmsgs = list(dict.fromkeys(CMSG.findall(text)))
    tapish = re.search(r"\btap(ped|s)?\b|card (choice|answer|tap|approval|pick)|on (the|a|his|this) card|answered (the|a) card|chose .{0,40}card", text, re.I)
    for c in CMSG.findall(row["where"]):
        if c not in cmsgs:
            cmsgs.append(c)
    relayed = re.search(r"relay|via (the )?coordinator|coordinator", text, re.I)
    if tapish and cmsgs:
        authority = "own-tap"
    elif tapish:
        authority = "unrecorded"
    elif re.search(r"verbatim|Owner,|owner directive|\*\"", text, re.I):
        authority = "own-words"
    else:
        authority = "own-words" if row["kind"] != "standing-rule" else "standing-rule"
    if authority == "standing-rule":
        authority = "own-words"  # migrated memory rows are the owner's words recorded later
    participants = [{"id": "github:litlfred", "name": "Carl", "kind": "person", "role": "decider"}]
    if relayed:
        participants.append({"id": "agent:coordinator", "name": "Project coordinator", "kind": "agent", "role": "relayer"})
    participants.append({"id": "agent:ledger-keeper", "name": "Ledger-keeping agent", "kind": "agent", "role": "triager"})

    # options
    options = []
    chosen = VERB_OPT.findall(text) or CHOICE.findall(text)
    for c in chosen[:4]:
        options.append({"label": strip_md(c)[:160], "chosen": True})
    for grp in OVER.findall(text):
        for alt in QUOTED.findall(grp):
            if all(o["label"] != alt for o in options):
                options.append({"label": strip_md(alt)[:160], "chosen": False})
    q = QUESTION.search(text)
    decides = (q.group(1) or q.group(2)) if q else title

    # sources
    sources = [{
        "kind": "ledger-row",
        "ref": f"docs/coordination/owner-rulings.md#L{row['line']}",
        "url": f"{REPO}/blob/{sha}/docs/coordination/owner-rulings.md#L{row['line']}",
    }]
    quotes = [strip_md(x) for x in ITALIC_Q.findall(text)]
    if quotes:
        sources[0]["quote"] = " … ".join(quotes)[:600]
    for c in cmsgs:
        hay = text if c in text else row["where"]
        ctx = hay[max(0, hay.find(c) - 40): hay.find(c)]
        sources.append({"kind": "card" if re.search(r"card", ctx, re.I) else "message", "ref": c})
    effects = []
    for p in dict.fromkeys(PR.findall(text + " " + row["where"])):
        effects.append({"kind": "pull-request", "ref": f"#{p}", "url": f"{REPO}/pull/{p}"})
    for b in dict.fromkeys(BEAN.findall(text + " " + row["where"])):
        effects.append({"kind": "bean", "ref": b})
    if row["where"] and row["where"] not in ("this ledger",):
        effects.append({"kind": "file", "ref": strip_md(row["where"])[:300]})

    topics = [k for k, rx in TOPICS.items() if re.search(rx, t, re.I)]

    rec = {
        "$schema": "decision-record/1.0.0",
        "id": rid,
        "status": "decided",
        "kind": row["kind"],
        "title": title,
        "decides": decides,
        "statement": statement,
        "topics": topics,
        "participants": participants,
        "options": options,
        "authority": authority,
        "sources": sources,
        "effects": effects,
        "decidedAt": row["date"],
        "raisedAt": row["date"],
        "history": [
            {"at": row["date"], "transition": "decide", "by": "github:litlfred", "task": "Process_DecisionLog#Task_Decide"},
            {"at": "2026-12-11", "transition": "backfill", "by": "agent:decision-log-backfill",
             "task": "Process_DecisionLog#Task_Raise", "note": f"from owner-rulings.md line {row['line']}"},
        ],
    }
    if not options:
        rec.pop("options")
    if not effects:
        rec.pop("effects")
    return rec


SUPERSEDED = re.compile(r"\[Superseded([^\]]*)\]|Superseded (?:the same day )?by", re.I)


def _is_backfilled(path: Path) -> bool:
    """True when a record file was written from a ledger row (this script)."""
    try:
        rec = json.loads(path.read_text())
    except Exception:  # noqa: BLE001
        return False
    return any(src.get("kind") == "ledger-row" for src in rec.get("sources", []))


def main() -> int:
    sha = head_sha()
    rows = list(parse_rows())
    idmap = json.loads(MAP.read_text()) if MAP.exists() else {}
    used = set(idmap.values())
    # Other tools (change-set and named-choice importers, hand-written
    # records) also take DR numbers, so a new ledger row must take a number
    # no record file holds, not merely one the map has not handed out.
    on_disk = {p.stem for p in OUT.glob("DR-*.json")}
    nxt = max([int(v[3:]) for v in used | on_disk], default=0) + 1
    # `--start N`: never hand out a number below N. Open PRs can hold DR
    # numbers main does not show yet; pass one above the highest of them.
    if "--start" in sys.argv:
        nxt = max(nxt, int(sys.argv[sys.argv.index("--start") + 1]))
    for row in sorted(rows, key=lambda r: (r["date"], r["line"])):
        fp = fingerprint(row)
        if fp in idmap and idmap[fp] in on_disk and not _is_backfilled(OUT / f"{idmap[fp]}.json"):
            del idmap[fp]  # the number was taken by another tool's record; re-assign
        if fp not in idmap:
            idmap[fp] = f"DR-{nxt:04d}"
            nxt += 1
        row["id"] = idmap[fp]
    by_line = {r["line"]: r for r in rows}
    OUT.mkdir(parents=True, exist_ok=True)
    recs = {}
    first_by_statement = {}
    for row in sorted(rows, key=lambda r: r["id"]):
        rec = build(row, row["id"], sha, None, rows)
        path = OUT / f"{row['id']}.json"
        if path.exists():
            old = json.loads(path.read_text())
            if any(h.get("transition") == "clean" for h in old.get("history", [])):
                for k in ("title", "statement", "decides", "topics"):
                    if k in old:
                        rec[k] = old[k]
                rec["history"] = old["history"]
        key = re.sub(r"\W+", "", rec["statement"].lower())[:200]
        if key in first_by_statement:
            rec["status"] = "duplicate"
            rec["duplicateOf"] = first_by_statement[key]
        else:
            first_by_statement[key] = rec["id"]
        recs[row["line"]] = rec

    # supersession: "[Superseded … by the row above]" / "by the <date> "<phrase>" row"
    lines_sorted = sorted(by_line)
    for ln, row in by_line.items():
        m = SUPERSEDED.search(row["text"])
        if not m:
            continue
        rec = recs[ln]
        if rec["status"] == "duplicate":
            continue
        succ = None
        tail = row["text"][m.start(): m.start() + 200]
        if re.search(r"row above", tail):
            i = lines_sorted.index(ln)
            succ = recs[lines_sorted[i - 1]] if i else None
        else:
            dm = re.search(r"(20\d\d-\d\d-\d\d)\s+\"([^\"]+)\"", tail)
            if dm:
                for l2, r2 in by_line.items():
                    if r2["date"] == dm.group(1) and dm.group(2).lower() in r2["text"].lower() and l2 != ln:
                        succ = recs[l2]
                        break
        if succ and succ["id"] != rec["id"]:
            rec["status"] = "superseded"
            rec["supersededBy"] = succ["id"]
            succ.setdefault("supersedes", [])
            if rec["id"] not in succ["supersedes"]:
                succ["supersedes"].append(rec["id"])
        else:
            rec["history"].append({"at": "2026-12-11", "transition": "backfill", "by": "agent:decision-log-backfill",
                                   "note": "ledger marks this superseded; successor not resolved automatically"})
    for rec in recs.values():
        path = OUT / f"{rec['id']}.json"
        if path.exists():
            # A record already written can since have been enriched by hand or
            # by another tool (milestone, options, issue and PR links, effects,
            # supersession). Keep it, and refresh only what follows the ledger
            # row as the ledger grows: its line reference and commit link.
            old = json.loads(path.read_text())
            new_src = next(s for s in rec["sources"] if s.get("kind") == "ledger-row")
            for src in old.get("sources", []):
                if src.get("kind") == "ledger-row":
                    src["ref"], src["url"] = new_src["ref"], new_src["url"]
            if "targetLabel" in old:
                old["targetLabel"] = new_src["ref"]
            for h in old.get("history", []):
                if h.get("transition") == "backfill" and str(h.get("note", "")).startswith("from owner-rulings.md line"):
                    h["note"] = f"from owner-rulings.md line {new_src['ref'].rsplit('#L', 1)[1]}"
            rec = old
        path.write_text(json.dumps(rec, indent=2, ensure_ascii=False) + "\n")
    MAP.write_text(json.dumps(dict(sorted(idmap.items(), key=lambda kv: kv[1])), indent=1) + "\n")
    print(f"{len(recs)} records from {LEDGER.relative_to(ROOT)} at {sha}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
