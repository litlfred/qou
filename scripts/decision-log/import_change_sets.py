#!/usr/bin/env python3
"""Import qou pull requests into the decision log as change-set records.

A change-set is an open decision until it is adjudicated (cat-harness skill
decision-log, "A change-set is an open decision", after the SMART-RA
changeset/1.0.0 lifecycle): draft PR = raised, ready for review =
recommended, merged = enacted, closed unmerged = withdrawn.

Default: every OPEN PR, plus every PR already in the log (to move it on when it
merges or closes). Ids are pinned in decisions/backfill-map.json under
"pr:<number>". Needs `gh` (REST only).
"""
from __future__ import annotations

import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "decisions/records"
MAP = ROOT / "decisions/backfill-map.json"
REPO = "litlfred/qou"
DR = re.compile(r"\bDR-\d{4,}\b")


def gh(path: str):
    return json.loads(subprocess.check_output(["gh", "api", path], text=True))


def open_prs():
    out, page = [], 1
    while True:
        batch = gh(f"repos/{REPO}/pulls?state=open&per_page=100&page={page}")
        out += batch
        if len(batch) < 100:
            return out
        page += 1


def status_of(pr) -> str:
    if pr.get("merged_at"):
        return "enacted"
    if pr["state"] == "closed":
        return "withdrawn"
    return "raised" if pr.get("draft") else "recommended"


def person(login: str) -> dict:
    bot = login.endswith("[bot]") or login.lower() in {"claude", "copilot"}
    return {"id": f"github:{login}", "name": login, "kind": "agent" if bot else "person"}


def record(pr, rid: str, old: dict | None) -> dict:
    st = status_of(pr)
    body = pr.get("body") or ""
    by_agent = "claude.com/claude-code" in body or "Generated with" in body
    author = person(pr["user"]["login"])
    if by_agent:
        author = {"id": "agent:claude-code", "name": f"Claude Code (for {pr['user']['login']})", "kind": "agent"}
    parts = [dict(author, role="raiser")]
    for rv in pr.get("requested_reviewers") or []:
        parts.append(dict(person(rv["login"]), role="recommender"))
    if pr.get("merged_by"):
        parts.append(dict(person(pr["merged_by"]["login"]), role="decider"))
    title = re.sub(r"\s+", " ", pr["title"]).strip()[:200]
    rec = {
        "$schema": "decision-record/1.0.0",
        "id": rid,
        "status": st,
        "kind": "change-set",
        "title": title,
        "decides": f"Should PR #{pr['number']} land: {title}?",
        "topics": ["pull-requests"],
        "participants": parts,
        "sources": [{"kind": "pull-request", "ref": f"#{pr['number']}", "url": pr["html_url"]}],
        "raisedAt": pr["created_at"],
        "history": [{"at": pr["created_at"], "transition": "raise", "by": author["id"],
                     "task": "Process_DecisionLog#Task_Raise", "note": "draft PR" if pr.get("draft") else "PR opened"}],
    }
    cites = sorted(set(DR.findall(body)))
    if cites:
        rec["sources"] += [{"kind": "decision", "ref": c, "what": "the PR enacts it"} for c in cites]
    if st in ("enacted", "withdrawn"):
        at = pr.get("merged_at") or pr.get("closed_at")
        rec["decidedAt"] = at
        rec["statement"] = (f"Merged: {title}." if st == "enacted" else f"Closed without merging: {title}.")
        rec["authority"] = "own-words" if st == "enacted" else "unrecorded"
        rec["history"].append({"at": at, "transition": "enact" if st == "enacted" else "withdraw",
                               "by": f"github:{(pr.get('merged_by') or {}).get('login', 'unknown')}"})
    if old:
        for k in ("title", "statement", "decides", "topics", "context", "options", "debate"):
            if any(h.get("transition") == "clean" for h in old.get("history", [])) and k in old:
                rec[k] = old[k]
        seen = {(h["transition"], h["at"]) for h in rec["history"]}
        rec["history"] = old["history"] + [h for h in rec["history"] if (h["transition"], h["at"]) not in
                                           {(x["transition"], x["at"]) for x in old["history"]}]
    if rec["status"] == "enacted":
        rec["effects"] = [{"kind": "pull-request", "ref": f"#{pr['number']}", "url": pr["html_url"], "what": "merged"}]
    return rec


def main() -> int:
    idmap = json.loads(MAP.read_text()) if MAP.exists() else {}
    nxt = max(int(v[3:]) for v in idmap.values()) + 1
    known = {int(k[3:]) for k in idmap if k.startswith("pr:")}
    prs = {p["number"]: p for p in open_prs()}
    for n in known - set(prs):
        prs[n] = gh(f"repos/{REPO}/pulls/{n}")
    for n in sorted(prs):
        key = f"pr:{n}"
        if key not in idmap:
            idmap[key] = f"DR-{nxt:04d}"
            nxt += 1
        path = OUT / f"{idmap[key]}.json"
        old = json.loads(path.read_text()) if path.exists() else None
        path.write_text(json.dumps(record(prs[n], idmap[key], old), indent=2, ensure_ascii=False) + "\n")
    MAP.write_text(json.dumps(idmap, indent=1) + "\n")
    print(f"{len(prs)} change-set records")
    return 0


if __name__ == "__main__":
    sys.exit(main())
