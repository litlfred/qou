#!/usr/bin/env python3
"""audit-event.py: the ledger of auditable KG events.

Owner, 2026-12-03 (relayed with the owner's words): "deletion is an auditable
event. need that as a formal reusable process in the KG for lots of things."
Process: processes/content/auditable-event.bpmn. Skill:
skills/local/fsh-guts-recycle-bin.md section "Auditable events".

An auditable event is a change that removes, replaces or re-grades KG content:
a delete, a retirement, a supersession, a rename, a merge ruling, or a
Conditional -> Derived promotion. Each one is one JSON line in
docs/coordination/audit-events.jsonl and moves through

    requested -> preserved -> confirmed -> executed      (or -> declined)

Which steps a kind needs is in KINDS below; `check` enforces it. Nothing here
deletes or moves anything: the script records what the process did.

  new      --kind K --subject S [--subject S...] --reason R [--ref REF]
  preserve --id ID --commit SHA [--dest DIR]          (bin copy made)
  confirm  --id ID --owner-words "verbatim" [--date D] [--ref REF] [--no-bin-copy]
  decline  --id ID --owner-words "verbatim" [--ref REF]
  execute  --id ID --commit SHA                       (the change landed)
  check    [--verify-bin]                             exit 1 on a violation
  prov                                                PROV-O JSON-LD on stdout
  --selftest

Exit: 0 ok, 1 violations, 2 could not run.
"""
from __future__ import annotations

import argparse
import datetime as dt
import json
import os
import subprocess
import sys
import tempfile

LEDGER = "docs/coordination/audit-events.jsonl"
BIN = "cat/cat-harness/fsh-guts"
# preserve: a bin copy must exist before execution. confirm: the owner's dated
# words must exist before execution. Retiring needs no confirmation because
# moving to the bin is the default way to get rid of content (owner, 2026-12-03);
# deleting needs both, and nothing removes content from the bin itself.
KINDS = {
    "delete": {"preserve": True, "confirm": True},
    "retire": {"preserve": True, "confirm": False},
    "supersede": {"preserve": True, "confirm": True},
    "rename": {"preserve": False, "confirm": True},
    "merge-ruling": {"preserve": False, "confirm": True},
    "promote": {"preserve": False, "confirm": True},
}
ORDER = ["requested", "preserved", "confirmed", "executed"]


def today() -> str:
    return dt.datetime.now(dt.timezone.utc).strftime("%Y-%m-%d")


def root() -> str:
    r = subprocess.run(["git", "rev-parse", "--show-toplevel"], capture_output=True, text=True)
    return r.stdout.strip() or "."


def load(path: str) -> list[dict]:
    if not os.path.exists(path):
        return []
    with open(path, encoding="utf-8") as fh:
        return [json.loads(line) for line in fh if line.strip()]


def save(path: str, events: list[dict]) -> None:
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as fh:
        for e in events:
            fh.write(json.dumps(e, ensure_ascii=False, sort_keys=True) + "\n")


def find(events: list[dict], eid: str) -> dict:
    for e in events:
        if e["id"] == eid:
            return e
    raise SystemExit(f"audit-event: no event {eid}")


def new_id(events: list[dict]) -> str:
    stem = f"ae-{today()}-"
    n = sum(1 for e in events if e["id"].startswith(stem)) + 1
    return f"{stem}{n:03d}"


def violations(events: list[dict], bin_commits: set[str] | None = None) -> list[str]:
    out, seen = [], set()
    for e in events:
        eid = e.get("id", "?")
        if eid in seen:
            out.append(f"{eid}: duplicate id")
        seen.add(eid)
        kind = KINDS.get(e.get("kind"))
        if not kind:
            out.append(f"{eid}: unknown kind {e.get('kind')!r} (one of {', '.join(KINDS)})")
            continue
        if not e.get("subjects"):
            out.append(f"{eid}: no subjects")
        if not (e.get("requested") or {}).get("reason"):
            out.append(f"{eid}: request has no reason")
        st = e.get("status")
        if st not in ORDER + ["declined"]:
            out.append(f"{eid}: bad status {st!r}")
            continue
        conf, pres, ex = e.get("confirmation"), e.get("preserved"), e.get("executed")
        if conf and not (conf.get("date") and conf.get("owner_words")):
            out.append(f"{eid}: confirmation without a date and the owner's words")
        if st == "executed":
            waived = bool(conf and conf.get("bin_copy_waived") and conf.get("owner_words"))
            if kind["preserve"] and not (pres and pres.get("commit")) and not waived:
                out.append(f"{eid}: {e['kind']} executed with no bin copy recorded (only the owner's words can waive it)")
            if kind["confirm"] and not (conf and conf.get("date") and conf.get("owner_words")):
                out.append(f"{eid}: {e['kind']} executed without the owner's dated words")
            if not (ex and ex.get("commit")):
                out.append(f"{eid}: executed with no commit")
            if conf and ex and conf.get("date", "") > ex.get("date", "9999"):
                out.append(f"{eid}: executed before it was confirmed")
        if bin_commits is not None and pres and pres.get("commit"):
            if not any(c.startswith(pres["commit"]) for c in bin_commits):
                out.append(f"{eid}: bin commit {pres['commit']} is not on {BIN}")
    return out


def bin_history(r: str) -> set[str]:
    subprocess.run(["git", "fetch", "-q", "origin", BIN], cwd=r, capture_output=True)
    p = subprocess.run(["git", "rev-list", "FETCH_HEAD"], cwd=r, capture_output=True, text=True)
    if p.returncode:
        raise RuntimeError(p.stderr.strip() or "cannot read the Recycle Bin branch")
    return set(p.stdout.split())


def prov(events: list[dict]) -> dict:
    graph = []
    for e in events:
        act = {"@id": f"audit-event/{e['id']}", "@type": "prov:Activity",
               "cat-harness:eventKind": e["kind"], "cat-harness:status": e["status"],
               "prov:used": [{"@id": s} for s in e["subjects"]],
               "dcterms:description": e["requested"]["reason"]}
        if e.get("executed"):
            act["prov:endedAtTime"] = e["executed"]["date"]
            act["prov:generated"] = {"@id": f"commit/{e['executed']['commit']}"}
        if e.get("preserved"):
            act["cat-harness:recycleBinCopy"] = {"@id": f"commit/{e['preserved']['commit']}"}
        if e.get("confirmation"):
            c = e["confirmation"]
            act["prov:qualifiedAssociation"] = {"@type": "prov:Association", "prov:agent": {"@id": "agent/owner"},
                                               "prov:hadRole": "approver", "prov:atTime": c["date"],
                                               "prov:value": c["owner_words"]}
        graph.append(act)
    return {"@context": {"prov": "http://www.w3.org/ns/prov#", "dcterms": "http://purl.org/dc/terms/",
                         "cat-harness": "https://litlfred.github.io/cat-harness/v0/ns/"},
            "dcterms:description": f"Generated from {LEDGER} by scripts/audit-event.py prov.", "@graph": graph}


def selftest() -> int:
    ev = {"id": "ae-x", "kind": "delete", "subjects": ["a.md"], "status": "executed",
          "requested": {"date": "2026-12-03", "reason": "junk"},
          "executed": {"date": "2026-12-03", "commit": "abc"}}
    got = violations([ev])
    ok = any("no bin copy" in v for v in got) and any("owner's dated words" in v for v in got)
    ev["preserved"] = {"commit": "def"}
    ev["confirmation"] = {"date": "2026-12-03", "owner_words": "delete it"}
    ok &= violations([ev]) == []
    ok &= any("not on" in v for v in violations([ev], {"zzz"}))
    ok &= violations([ev], {"def0123"}) == []
    outright = dict(ev, id="ae-w", preserved=None,
                    confirmation={"date": "2026-12-03", "owner_words": "delete outright", "bin_copy_waived": True})
    ok &= violations([outright]) == []
    retire = dict(ev, id="ae-y", kind="retire", confirmation=None)
    ok &= violations([retire]) == []
    ok &= any("unknown kind" in v for v in violations([dict(ev, id="ae-z", kind="nuke")])
              )
    with tempfile.TemporaryDirectory() as t:
        p = os.path.join(t, "l.jsonl")
        save(p, [ev, retire])
        ok &= [e["id"] for e in load(p)] == ["ae-x", "ae-y"]
    ok &= len(prov([ev])["@graph"]) == 1
    print("SELFTEST PASS" if ok else "SELFTEST FAIL")
    return 0 if ok else 1


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("cmd", nargs="?", choices=["new", "preserve", "confirm", "decline", "execute", "check", "prov"])
    ap.add_argument("--kind", choices=sorted(KINDS))
    ap.add_argument("--subject", action="append", default=[])
    ap.add_argument("--reason")
    ap.add_argument("--ref")
    ap.add_argument("--id")
    ap.add_argument("--commit")
    ap.add_argument("--dest")
    ap.add_argument("--owner-words")
    ap.add_argument("--date")
    ap.add_argument("--by", default="agent")
    ap.add_argument("--no-bin-copy", action="store_true",
                    help="confirm: the owner said delete outright, so no Recycle Bin copy is kept")
    ap.add_argument("--verify-bin", action="store_true")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    if not a.cmd:
        ap.error("a command is required")
    path = os.path.join(root(), LEDGER)
    events = load(path)
    if a.cmd == "check":
        try:
            bins = bin_history(root()) if a.verify_bin else None
        except Exception as err:  # noqa: BLE001
            print(f"audit-event: could not run: {err}", file=sys.stderr)
            return 2
        bad = violations(events, bins)
        for v in bad:
            print(v)
        print(f"audit-event: {len(events)} event(s), {len(bad)} violation(s)")
        return 1 if bad else 0
    if a.cmd == "prov":
        json.dump(prov(events), sys.stdout, indent=2, ensure_ascii=False)
        print()
        return 0
    if a.cmd == "new":
        if not (a.kind and a.subject and a.reason):
            ap.error("new needs --kind, --subject and --reason")
        e = {"id": new_id(events), "kind": a.kind, "subjects": a.subject, "status": "requested",
             "requested": {"date": a.date or today(), "by": a.by, "reason": a.reason, "ref": a.ref}}
        events.append(e)
    else:
        if not a.id:
            ap.error(f"{a.cmd} needs --id")
        e = find(events, a.id)
        if a.cmd in ("preserve", "execute") and not a.commit:
            ap.error(f"{a.cmd} needs --commit")
        if a.cmd == "preserve":
            e["preserved"] = {"branch": BIN, "commit": a.commit, "dest": a.dest, "date": a.date or today()}
            e["status"] = "preserved"
        elif a.cmd in ("confirm", "decline"):
            if not a.owner_words:
                ap.error("the owner's words are required, verbatim")
            e["confirmation"] = {"date": a.date or today(), "owner_words": a.owner_words, "ref": a.ref,
                                 "decision": "confirmed" if a.cmd == "confirm" else "declined"}
            if a.no_bin_copy and a.cmd == "confirm":
                e["confirmation"]["bin_copy_waived"] = True
            e["status"] = "confirmed" if a.cmd == "confirm" else "declined"
        elif a.cmd == "execute":
            e["executed"] = {"date": a.date or today(), "commit": a.commit}
            e["status"] = "executed"
            bad = violations([e])
            if bad:
                print("\n".join(bad), file=sys.stderr)
                print("audit-event: refused; the event is not ready to execute", file=sys.stderr)
                return 1
    save(path, events)
    print(e["id"], e["status"])
    return 0


if __name__ == "__main__":
    sys.exit(main())
