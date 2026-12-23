#!/usr/bin/env python3
"""proof-pullback-audit: can this proof be pulled back, or made simpler?

Owner, 2026-12-23: "Set up qa agentic audit for proofs if they could be pulled back or simpler".

Two questions are asked of every Lean theorem:

  pullback  Does the result hold at an earlier stage than the one it is proved at? The
            stages are T0 (braid words) .. T4 (matrices, a field) of
            `pre-transcription-audit.py`, then T5 (`QOU/Transcendental/`). A theorem is
            pulled back when it is proved at the earlier stage and the later statement
            becomes its image.
  simpler   Is there a shorter proof: a general result already in the library or Mathlib,
            one lemma in place of several copies, or an unused hypothesis?

Only a reader can answer these. This script does not answer them. It ranks the proofs
worth reading (`--queue`), stores an agent's verdict with its evidence (`--record`), and
says which verdicts are out of date (`--check`). The agent's procedure is
skills/local/proof-pullback-audit.md.

A signal below is a reason to read a proof, never a verdict:

  algebraic-in-T5    neither statement nor proof uses analysis, yet it sits in Transcendental
  analytic-proof     the statement is algebraic but the proof uses analysis; `conv` when the
                     analysis is only signs, roots or exp/log identities (likely avoidable)
  matrix, field      a theorem outside Transcendental whose text needs coordinates (T4) or
                     a basis-free module (T3)
  repeated           the same statement is proved in another file
  long               the proof has at least LONG lines

    python3 scripts/proof-pullback-audit.py --queue 20 [--under QOU/Nuclear] [--json PATH]
    python3 scripts/proof-pullback-audit.py --changed [--base REF]   # proofs this branch touches
    python3 scripts/proof-pullback-audit.py --record verdicts.json
    python3 scripts/proof-pullback-audit.py --check                  # exit 1 only on a bad ledger
    python3 scripts/proof-pullback-audit.py --selftest

Verdicts live in docs/audits/proof-pullback/, one file per Lean file, so that two agents
who audit different files never conflict.
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import importlib.util
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio/quantum-observable-universe/lean"
LEDGER = ROOT / "docs/audits/proof-pullback"
SCHEMA = "proof-pullback-audit/v1"
TRANS = "QOU/Transcendental/"
LONG = 60
AXES = ("pullback", "simpler")
RESULTS = ("no", "yes", "done", "unsure")
STAGES = ("T0", "T1", "T2", "T3", "T4", "T5")
WEIGHT = {"algebraic-in-T5": 5, "analytic-proof conv": 5, "repeated": 4, "analytic-proof": 2,
          "matrix": 2, "field": 1, "long": 1}


def load(name: str):
    spec = importlib.util.spec_from_file_location(name.replace("-", "_"), ROOT / "scripts" / f"{name}.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


PRE, PER = load("pre-transcription-audit"), load("transcendental-per-theorem-audit")
FIELD = re.compile(r"\bField\b|\bDivisionRing\b|\bfield_simp\b|[ℝℂℚ]")


def digest(text: str) -> str:
    return hashlib.sha256(" ".join(text.split()).encode()).hexdigest()[:12]


def theorems(raw: str) -> list[dict]:
    """Every theorem and lemma of a Lean source: name, line, statement, proof, digest."""
    code = PER.strip_comments(raw)
    starts = list(PER.DECL.finditer(code))
    stops = [m.start() for m in PER.STOP.finditer(code)]
    out = []
    for i, m in enumerate(starts):
        if m.group(1) not in ("theorem", "lemma"):
            continue
        s = m.start()
        end = starts[i + 1].start() if i + 1 < len(starts) else len(code)
        end = min([end] + [t for t in stops if s < t < end])
        body = code[s:end]
        stmt, proof = PER.split_statement(body)
        out.append(dict(name=m.group(2), line=code.count("\n", 0, s) + 1, statement=stmt, proof=proof,
                        proof_lines=sum(1 for ln in proof.split("\n") if ln.strip()), hash=digest(body)))
    return out


def scan(paths: list[Path]) -> dict[str, list[dict]]:
    return {p.relative_to(LEAN).as_posix(): theorems(p.read_text(encoding="utf-8", errors="replace"))
            for p in paths}


def lean_files() -> list[Path]:
    return sorted(p for p in LEAN.rglob("*.lean") if ".lake" not in p.parts)


def statement_key(t: dict) -> str:
    return " ".join(t["statement"].split(t["name"], 1)[-1].split())


def signals(files: dict[str, list[dict]], wanted: set[str]) -> list[dict]:
    copies = collections.defaultdict(set)
    for f, ts in files.items():
        for t in ts:
            if len(statement_key(t)) > 45:
                copies[statement_key(t)].add(f"{f}::{t['name']}")
    rows = []
    for f in sorted(wanted & set(files)):
        sides, conv = {}, set()
        if f.startswith(TRANS):
            mod = PER.scan_module(LEAN / f)
            sides = {(d["name"], d["line"]): d["side"] for d in mod["decls"]}
            conv = {(r["name"], r["line"]) for r in PER.triage({f: mod}) if r["kind"] == "convenience"}
        for t in files[f]:
            key, sig = (t["name"], t["line"]), []
            side = sides.get(key)
            if side == "algebraic":
                sig.append("algebraic-in-T5")
            elif side == "analytic-proof":
                sig.append("analytic-proof conv" if key in conv else "analytic-proof")
            text = t["statement"] + t["proof"]
            if not f.startswith(TRANS):
                if PRE.RX_T4.search(text) and not FIELD.search(t["statement"]):
                    sig.append("matrix")
                elif FIELD.search(text):
                    sig.append("field")
            others = sorted(copies.get(statement_key(t), set()) - {f"{f}::{t['name']}"})
            others = [o for o in others if not o.startswith(f + "::")]
            if others:
                sig.append("repeated")
            if t["proof_lines"] >= LONG:
                sig.append("long")
            if sig:
                rows.append(dict(file=f, theorem=t["name"], line=t["line"], hash=t["hash"], signals=sig,
                                 copies=others[:5], proof_lines=t["proof_lines"],
                                 score=sum(WEIGHT[s] for s in sig)))
    return sorted(rows, key=lambda r: (-r["score"], -r["proof_lines"], r["file"], r["line"]))


def ledger_path(rel: str) -> Path:
    return LEDGER / (rel[:-len(".lean")].replace("/", ".") + ".json")


def read_ledger() -> dict[str, dict]:
    out = {}
    for p in sorted(LEDGER.glob("*.json")):
        d = json.loads(p.read_text(encoding="utf-8"))
        out[d["file"]] = d
    return out


def problems(v: dict) -> list[str]:
    """What is wrong with one verdict. A verdict must show its evidence."""
    bad = [f"missing {k}" for k in ("file", "theorem", "reviewer", "reviewed_at") if not v.get(k)]
    for ax in AXES:
        a = v.get(ax)
        if not isinstance(a, dict) or a.get("result") not in RESULTS:
            bad.append(f"{ax}.result must be one of {', '.join(RESULTS)}")
            continue
        if len(a.get("evidence", "")) < 30:
            bad.append(f"{ax}.evidence must say what was read")
        if a["result"] in ("yes", "done") and not a.get("route"):
            bad.append(f"{ax}.route must name the result or argument to use")
        if a["result"] in ("yes", "done") and "checked" not in a:
            bad.append(f"{ax}.checked must be 'lean' (compiled) or 'read' (not compiled)")
        if "checked" in a and a["checked"] not in ("lean", "read"):
            bad.append(f"{ax}.checked must be 'lean' or 'read'")
        if ax == "pullback" and a["result"] in ("yes", "done") and a.get("to") not in STAGES:
            bad.append("pullback.to must be one of " + ", ".join(STAGES))
    return bad


def record(path: str) -> int:
    items = json.loads(Path(path).read_text(encoding="utf-8"))
    files = {v.get("file") for v in items if v.get("file")}
    missing = sorted(f for f in files if not (LEAN / f).is_file())
    if missing:
        print("no such Lean file: " + ", ".join(missing), file=sys.stderr)
        return 1
    current = scan([LEAN / f for f in files])
    books, errors = read_ledger(), []
    for v in items:
        where = f"{v.get('file')}::{v.get('theorem')}"
        bad = problems(v)
        hit = [t for t in current.get(v.get("file"), []) if t["name"] == v.get("theorem")]
        if len(hit) != 1:
            bad.append(f"{len(hit)} theorems have this name in the file")
        if bad:
            errors += [f"{where}: {b}" for b in bad]
            continue
        book = books.setdefault(v["file"], {"$schema": SCHEMA, "file": v["file"], "verdicts": {}})
        entry = {k: x for k, x in v.items() if k not in ("file", "theorem")}
        book["verdicts"][v["theorem"]] = {"hash": hit[0]["hash"], **entry}
    if errors:
        print("\n".join(errors) + "\nnothing recorded", file=sys.stderr)
        return 1
    LEDGER.mkdir(parents=True, exist_ok=True)
    for f in files:
        books[f]["verdicts"] = dict(sorted(books[f]["verdicts"].items()))
        ledger_path(f).write_text(json.dumps(books[f], indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"recorded {len(items)} verdict(s) in {len(files)} file(s)")
    return 0


def freshness(books: dict[str, dict]) -> tuple[dict[tuple[str, str], bool], list[str]]:
    """Which verdicts still judge the current text of their theorem."""
    current = scan([LEAN / f for f in books if (LEAN / f).is_file()])
    fresh, gone = {}, []
    for f, b in books.items():
        now = {t["name"]: t["hash"] for t in current.get(f, [])}
        for name, v in b["verdicts"].items():
            if name not in now:
                gone.append(f"{f}::{name}")
            fresh[(f, name)] = now.get(name) == v["hash"]
    return fresh, gone


def check() -> int:
    books = read_ledger()
    bad = [f"{f}::{n}: {p}" for f, b in books.items() for n, v in b["verdicts"].items()
           for p in problems({"file": f, "theorem": n, **v})]
    fresh, gone = freshness(books)
    count = collections.Counter()
    open_items = []
    for f, b in books.items():
        for n, v in b["verdicts"].items():
            if not fresh[(f, n)]:
                count["stale"] += 1
                continue
            for ax in AXES:
                r = v[ax]["result"] if isinstance(v.get(ax), dict) else "bad"
                count[f"{ax} {r}"] += 1
                if r == "yes":
                    open_items.append(f"OPEN {ax:8} {f}::{n}  {v.get('followup', 'no follow-up yet')}")
    print("\n".join([f"BAD  {b}" for b in bad] + [f"GONE {g}" for g in sorted(gone)] + sorted(open_items)))
    print(f"proof-pullback-audit: {sum(len(b['verdicts']) for b in books.values())} proofs audited; {len(open_items)} open proposals; "
          + (", ".join(f"{k} {n}" for k, n in sorted(count.items())) or "none") + f"; {len(bad)} malformed")
    return 1 if bad else 0


def changed_files(base: str) -> set[str]:
    mb = subprocess.run(["git", "merge-base", base, "HEAD"], cwd=ROOT, capture_output=True, text=True, check=True)
    out = subprocess.run(["git", "diff", "--name-only", "--diff-filter=d", mb.stdout.strip(), "--",
                          str(LEAN.relative_to(ROOT))], cwd=ROOT, capture_output=True, text=True, check=True)
    pre = LEAN.relative_to(ROOT).as_posix() + "/"
    return {ln[len(pre):] for ln in out.stdout.splitlines() if ln.endswith(".lean")}


def queue(args) -> int:
    paths = lean_files()
    rel = {p.relative_to(LEAN).as_posix() for p in paths}
    wanted = changed_files(args.base) & rel if args.changed else {f for f in rel if f.startswith(args.under)}
    fresh, _ = freshness(read_ledger())
    rows = [r for r in signals(scan(paths), wanted) if not fresh.get((r["file"], r["theorem"]))]
    top = rows if args.changed else rows[:args.queue]
    for r in top:
        print(f"{r['score']:3}  {r['file']}:{r['line']}  {r['theorem']}  [{', '.join(r['signals'])}]  "
              f"{r['proof_lines']} lines" + (f"  also {r['copies'][0]}" if r["copies"] else ""))
    print(f"{len(rows)} proofs to audit in {len({r['file'] for r in rows})} files; showing {len(top)}")
    if args.json:
        Path(args.json).write_text(json.dumps(top, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    return 0


def selftest() -> int:
    src = "namespace A\n/-- theorem no -/\ntheorem foo (a : R) : a = a := by\n  rfl\n\nlemma bar : 1 = 1 := rfl\nend A\n"
    ts = theorems(src)
    assert [t["name"] for t in ts] == ["foo", "bar"], ts
    assert ts[0]["line"] == 3 and ts[0]["proof_lines"] == 2, ts[0]
    assert digest("a  b\n c") == digest("a b c") != digest("a b d")
    assert ts[0]["hash"] == theorems(src.replace("  rfl", "  rfl -- note"))[0]["hash"], "a comment is not a change"
    ok = dict(file="F.lean", theorem="t", reviewer="agent", reviewed_at="2026-12-23",
              pullback=dict(result="yes", to="T2", route="Core.foo", evidence="x" * 30, checked="read"),
              simpler=dict(result="no", evidence="y" * 30))
    assert problems(ok) == [], problems(ok)
    for ax, key in (("pullback", "to"), ("pullback", "route"), ("pullback", "checked"), ("simpler", "evidence")):
        v = json.loads(json.dumps(ok))
        del v[ax][key]
        assert problems(v), f"accepted a verdict without {ax}.{key}"
    print("proof-pullback-audit: selftest ok")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    mode = ap.add_mutually_exclusive_group(required=True)
    mode.add_argument("--queue", type=int, metavar="N")
    mode.add_argument("--changed", action="store_true")
    mode.add_argument("--record", metavar="JSON")
    mode.add_argument("--check", action="store_true")
    mode.add_argument("--selftest", action="store_true")
    ap.add_argument("--under", default="", help="only files whose path starts with this")
    ap.add_argument("--base", default="origin/main")
    ap.add_argument("--json", metavar="PATH")
    args = ap.parse_args()
    if args.selftest:
        return selftest()
    if args.record:
        return record(args.record)
    if args.check:
        return check()
    return queue(args)


if __name__ == "__main__":
    sys.exit(main())
