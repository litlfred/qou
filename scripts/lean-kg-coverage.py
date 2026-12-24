#!/usr/bin/env python3
"""Which Lean library modules have a node in the paper's knowledge graph?

    python3 -I scripts/lean-kg-coverage.py            # summary by topic
    python3 -I scripts/lean-kg-coverage.py --count    # ratchet rows (lint-gates.sh)
    python3 -I scripts/lean-kg-coverage.py --write    # rewrite the ledger
    python3 -I scripts/lean-kg-coverage.py --check    # exit 1 if the ledger is stale
    python3 -I scripts/lean-kg-coverage.py --topic QOU.Nuclear   # list one topic's gaps
    python3 -I scripts/lean-kg-coverage.py --json    # print the ledger, write nothing

Owner, 2026-11-28: the Lean is not only built out but put into the paper
under the knowledge-graph conventions, with a QA record for the existing
Lean to be checked against and backfilled.

A content block is a KG node. A Lean library module is IN the paper when
some block's `lean.ref` names the module or a declaration it declares,
or an `alias` whose target it declares
(`lean.ref` is the edge; the block's `defines[]` carries the terms). A
module that only a content-block sibling `.lean` implements is in the paper
by construction and is not counted here.

Library `.lean` files have no `<block>.qa.json` sidecar, so their record is
one committed ledger, `docs/audits/lean-kg-coverage.json`
(`lean-kg-coverage/v1`), keyed by module. Each entry carries the module's
file, its declaration count, the blocks that cover it and a `status`:

  covered      a block's lean.ref names the module or one of its declarations
  needs-block  no block does; the backfill queue
  empty        the file declares nothing (an aggregator or a stub)

An agent may set `disposition` on a needs-block entry to `internal` (a
helper module whose declarations are used only by other Lean, with a
`reason`), and `--write` keeps it. Only an agent sets it; the script never
does. `--count` reports needs-block modules that have no disposition.

Block lean.refs that name nothing in the sources are the other half of the
check; scripts/gen-volume-indices.ts --unresolved-count counts them (lint
row `lean-refs`).

Module and declaration names come from scripts/lean-decl-modules.py, a
lexical parse: a declaration it cannot see is absent, so `covered` is exact
for what it sees and `needs-block` can overstate by a module whose only
named declaration the parse missed.
"""
from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEDGER = ROOT / "docs" / "audits" / "lean-kg-coverage.json"
PACKAGES = {
    "quantum-observable-universe": "qou",
    "unital-groebner-bases": "ugb",
    "leitner2005-formal-groups": "leitner2005",
}
LEAN_REF = re.compile(r'lean:\s*\{[^}]*?ref:\s*"([^"]+)"', re.S)
LABEL = re.compile(r'\blabel:\s*"([^"]+)"')


def topic(mod: str) -> str:
    parts = mod.split(".")
    return ".".join(parts[:2]) if parts[0] == "QOU" and len(parts) > 2 else parts[0]


def main() -> int:
    args = sys.argv[1:]
    run = subprocess.run([sys.executable, "-I", str(ROOT / "scripts" / "lean-decl-modules.py")],
                         cwd=ROOT, capture_output=True, text=True)
    if run.returncode:
        sys.stderr.write(run.stderr)
        return 2
    src = json.loads(run.stdout)
    listing = subprocess.run([sys.executable, "scripts/gen-lean-blocks-shadow.py", "--list"],
                             cwd=ROOT, capture_output=True, text=True).stdout
    block_mods = {r.split("\t")[1] for r in listing.splitlines() if r.count("\t") == 2}

    files = subprocess.run(["git", "ls-files", "-z", "*.lean"], cwd=ROOT,
                           capture_output=True, text=True).stdout.split("\0")
    mod_file: dict[str, str] = {}
    for f in files:
        for paper in PACKAGES:
            base = f"folio/{paper}/lean/"
            if f.startswith(base) and "/.lake/" not in f and "blocks-shadow/" not in f:
                mod_file[f[len(base):-len(".lean")].replace("/", ".")] = f

    decls_of: dict[str, int] = Counter(src["decls"].values())
    # Triage signals: how many library modules import this one, and how many
    # theorem/lemma declarations it states (a helper is imported and states few).
    IMPORT = re.compile(r"^import\s+(.+)$", re.M)
    THM = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable)\s+)*(?:theorem|lemma)\s", re.M)
    imported_by: Counter = Counter()
    theorems: dict[str, int] = {}
    for mod, f in mod_file.items():
        text = (ROOT / f).read_text(encoding="utf-8", errors="replace")
        for line in IMPORT.findall(text):
            for dep in line.split():
                if dep in mod_file and dep != mod:
                    imported_by[dep] += 1
        theorems[mod] = len(THM.findall(text))
    covering: dict[str, set[str]] = defaultdict(set)
    for ts in (ROOT / "folio").glob("*/*/*.ts"):
        text = ts.read_text(encoding="utf-8", errors="replace")
        for m in LEAN_REF.finditer(text):
            name = m.group(1).split(":", 1)[-1]
            mod = name if name in mod_file else src["decls"].get(name)
            # A ref to an `alias` covers the alias's module and the module
            # that states the result (Thesis/Items.lean aliases the general
            # Leitner2005 files under the thesis numbering).
            seen = set()
            target = src.get("aliases", {}).get(name)
            while target and target not in seen:
                seen.add(target)
                if tmod := src["decls"].get(target):
                    lab = LABEL.search(text)
                    covering[tmod].add(lab.group(1) if lab else ts.stem)
                target = src.get("aliases", {}).get(target)
            if mod:
                lab = LABEL.search(text)
                covering[mod].add(lab.group(1) if lab else ts.stem)

    old = json.loads(LEDGER.read_text()) if LEDGER.exists() else {"entries": {}}
    entries = {}
    for mod, f in sorted(mod_file.items()):
        if mod in block_mods or mod.startswith("scratch_lean"):
            continue
        n = decls_of.get(mod, 0)
        status = "covered" if covering.get(mod) else ("empty" if n == 0 else "needs-block")
        e = {
            "file": f,
            "topic": topic(mod),
            "decls": n,
            "theorems": theorems.get(mod, 0),
            "imported_by": imported_by.get(mod, 0),
            "status": status,
            "blocks": sorted(covering.get(mod, ())),
            "file_sha": hashlib.sha256((ROOT / f).read_bytes()).hexdigest()[:12],
        }
        prev = old["entries"].get(mod, {})
        if status == "needs-block" and prev.get("disposition"):
            e["disposition"] = prev["disposition"]
            e["reason"] = prev.get("reason", "")
        entries[mod] = e
    ledger = {"$schema": "lean-kg-coverage/v1",
              "_comment": "Generated by scripts/lean-kg-coverage.py --write. Edit only `disposition` and `reason` on needs-block entries.",
              "entries": entries}
    rows = ",\n".join(f"  {json.dumps(m)}: {json.dumps(e, ensure_ascii=False, sort_keys=True)}" for m, e in entries.items())
    body = ("{\n" + f'"$schema": {json.dumps(ledger["$schema"])},\n"_comment": {json.dumps(ledger["_comment"])},\n'
            + '"entries": {\n' + rows + "\n}\n}\n")

    open_ = [m for m, e in entries.items() if e["status"] == "needs-block" and not e.get("disposition")]
    if "--count" in args:
        print(f"lean-kg:needs-block\t{len(open_)}")
        print(f"lean-kg:covered\t{sum(e['status'] == 'covered' for e in entries.values())}")
        return 0
    if "--json" in args:
        sys.stdout.write(body)
        return 0
    if "--write" in args:
        LEDGER.write_text(body)
    if "--check" in args:
        cur = LEDGER.read_text() if LEDGER.exists() else ""
        if cur != body:
            print("lean-kg-coverage: docs/audits/lean-kg-coverage.json is stale; run --write")
            return 1
    if "--topic" in args:
        t = args[args.index("--topic") + 1]
        for m in open_:
            if entries[m]["topic"] == t:
                e = entries[m]
                print(f"{m}\t{e['decls']} decls\t{e['theorems']} thms\timported by {e['imported_by']}\t{e['file']}")
        return 0
    by = defaultdict(Counter)
    for e in entries.values():
        by[e["topic"]][e.get("disposition") or e["status"]] += 1
    print(f"{'topic':28} {'covered':>8} {'needs-block':>12} {'internal':>9} {'empty':>6}")
    for t in sorted(by, key=lambda t: -by[t]["needs-block"]):
        c = by[t]
        print(f"{t:28} {c['covered']:8} {c['needs-block']:12} {c['internal']:9} {c['empty']:6}")
    print(f"{len(entries)} library modules; {len(open_)} need a block")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
