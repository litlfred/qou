#!/usr/bin/env python3
"""Validate every decisions/records/DR-*.json against decision-record/1.0.0
and write decisions/index.json, the one array the viewer reads
(decisions/index.html).

Contract: cat-harness schemas/skills/decision-log/decision-record.schema.json,
mirrored at schemas/decision-log/decision-record.schema.json (refreshed from a
mounted cat-harness when one is found). Also checks what the schema cannot:
supersedes/supersededBy are mutual, duplicateOf and supersededBy resolve, and
every authority other than `unrecorded` has an anchor source.

--check: validate only; exit 1 on any problem.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

import jsonschema

ROOT = Path(__file__).resolve().parents[2]
RECORDS = ROOT / "decisions/records"
INDEX = ROOT / "decisions/index.json"
SCHEMA = ROOT / "schemas/decision-log/decision-record.schema.json"
MOUNTED = [ROOT / "cat-harness/schemas/skills/decision-log/decision-record.schema.json",
           ROOT.parent / "cat-harness/schemas/skills/decision-log/decision-record.schema.json"]
ANCHORS = {"card", "message", "decision", "ledger-row", "pull-request", "issue", "commit"}


ROLE_MAP = {"raiser": "feedback-provider", "triager": "review-coordinator", "recommender": "reviewer",
            "decider": "adjudicator", "objector": "reviewer", "relayer": "session-coordinator",
            "enactor": "authoring-agent", "reviewer": "qc-reviewer"}


def as_todo(r: dict) -> dict:
    """Fill the todo/1.0.0 fields from the record, so the platform's todos viewer reads it."""
    r["summary"] = r["title"]
    r["createdAt"] = r.get("raisedAt") or r.get("decidedAt") or "2026-12-11"
    r.setdefault("priority", "high" if r["kind"] in ("ruling", "named-choice") else "medium")
    human = any(p["kind"] == "person" and p["role"] in ("raiser", "decider") for p in r["participants"])
    r["origin"] = "human" if human else "agent"
    tgt = next((x["ref"] for x in r["sources"] if x["kind"] in ("file", "pull-request", "ledger-row")), None)
    if tgt:
        r["targetLabel"] = tgt
    r["tags"] = {
        "roles": sorted({ROLE_MAP[p["role"]] for p in r["participants"]}),
        "processes": ["Process_DecisionLog"],
        "tasks": [],
        "identities": [{"provider": p["id"].split(":", 1)[0], "id": p["id"].split(":", 1)[1],
                        **({"displayName": p["name"]} if p.get("name") else {})} for p in r["participants"]],
        "references": [],
        "artefacts": [{"kind": "pull-request", "id": x["ref"].lstrip("#"), "provider": "github",
                       "repo": "litlfred/qou"} for x in r.get("effects", []) + r["sources"]
                      if x["kind"] == "pull-request" and x["ref"].startswith("#")]
                     + ([{"kind": "bean", "id": r["workItem"]}] if r.get("workItem") else []),
    }
    return r


def main(argv: list[str]) -> int:
    check_only = "--check" in argv
    schema_path = next((p for p in MOUNTED if p.exists()), SCHEMA)
    schema = json.loads(schema_path.read_text())
    validator = jsonschema.Draft7Validator(schema)
    recs = {}
    problems = []
    for f in sorted(RECORDS.glob("DR-*.json")):
        r = json.loads(f.read_text())
        if not check_only:
            before = json.dumps(r, sort_keys=True)
            as_todo(r)
            if json.dumps(r, sort_keys=True) != before:
                f.write_text(json.dumps(r, indent=2, ensure_ascii=False) + "\n")
        if f.stem != r.get("id"):
            problems.append(f"{f.name}: id {r.get('id')} does not match file name")
        for e in validator.iter_errors(r):
            problems.append(f"{f.name}: {'/'.join(map(str, e.path))}: {e.message[:200]}")
        recs[r["id"]] = r
    for rid, r in recs.items():
        for k in ("supersededBy", "duplicateOf"):
            if k in r and r[k] not in recs:
                problems.append(f"{rid}: {k} {r[k]} does not exist")
        if "supersededBy" in r and rid not in recs.get(r["supersededBy"], {}).get("supersedes", []):
            problems.append(f"{rid}: supersededBy {r['supersededBy']} which does not list it in supersedes")
        for s in r.get("supersedes", []):
            if recs.get(s, {}).get("supersededBy") != rid:
                problems.append(f"{rid}: supersedes {s} which does not name it as supersededBy")
        if r.get("authority", "unrecorded") != "unrecorded" and not any(x["kind"] in ANCHORS for x in r["sources"]):
            problems.append(f"{rid}: authority {r['authority']} with no anchor source")
    for p in problems:
        print(p)
    print(f"{len(recs)} records, {len(problems)} problems (schema {schema_path.relative_to(ROOT) if schema_path.is_relative_to(ROOT) else schema_path})")
    if problems:
        return 1
    if not check_only:
        INDEX.write_text("[\n" + ",\n".join(json.dumps(recs[k], ensure_ascii=False, separators=(",", ":")) for k in sorted(recs)) + "\n]\n")
        print(f"wrote {INDEX.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
