#!/usr/bin/env python3
"""lean-mathlib-qa-audit: could this Lean proof use Mathlib, or should it go to Mathlib?

Owner, 2026-12-28: *"is there QA checks for 'can this proof use mathlib core/contrib results
or contribute to them'? should be on each lean block"*; card answer: *"Both: qou now,
platform later"*.

Two questions are asked of every Lean theorem, in the library tree and in every content-block
sibling `.lean`:

  reuse       Does Mathlib (core, or a community library this repo depends on) already state
              this result, or a general result that proves it in a few lines? `yes` means the
              theorem should cite or call that declaration instead of re-proving it.
  contribute  Is this general mathematics that belongs upstream: a `mathlib4` core PR (Tier A,
              `MathlibExt` with a `TODO upstream: Mathlib.<Module>` tag) or one of the Tier-B
              Lean Reservoir libraries (skills/local/lean-mathlibext-curator.md)?

Only a reader can answer these. This script does not answer them. It ranks the theorems worth
reading (`--queue`), stores an agent's verdict with its evidence (`--record`), and says which
verdicts are out of date (`--check`). The procedure is skills/local/lean-mathlib-qa-audit.md.

A signal is a reason to read, never a verdict:

  reuse signals (need a Mathlib source tree; without one they are UNKNOWN, never absent)
    mathlib-fqn     the theorem's name, or a namespaced tail of it (`QOU.Foo.List.sum_perm` ->
                    `List.sum_perm`), is the name of a Mathlib theorem
    mathlib-name    its last component is the name of a Mathlib theorem (a weak hint: Mathlib
                    names describe statements, so a shared name often means a shared statement)
  contribute signals
    pure-unplaced   the file imports no QOU or project-library module and uses no QOU model
                    vocabulary (substrate_q, MeV, Proton, Context, ...), yet sits outside the
                    Tier-A / Tier-B trees, so nothing says where it goes upstream
    untagged-tierA  the file is in a MathlibExt tree and carries no `TODO upstream:` tag

    python3 scripts/lean-mathlib-qa-audit.py --queue 20 [--under QOU/Nuclear] [--json PATH]
    python3 scripts/lean-mathlib-qa-audit.py --changed [--base REF]   # theorems this branch touches
    python3 scripts/lean-mathlib-qa-audit.py --census                 # signal counts, whole tree
    python3 scripts/lean-mathlib-qa-audit.py --record verdicts.json
    python3 scripts/lean-mathlib-qa-audit.py --check                  # exit 1 only on a bad ledger
    python3 scripts/lean-mathlib-qa-audit.py --fetch-mathlib          # shallow-fetch the pinned rev
    python3 scripts/lean-mathlib-qa-audit.py --witness docs/audits/lean-mathlib-qa.witness.json
                                    # per-block witness for the platform checkers
    python3 scripts/lean-mathlib-qa-audit.py --selftest

Mathlib source is looked up in --mathlib DIR, then the two `.lake/packages/mathlib` trees, then
the --fetch-mathlib cache. Its revision is the one `lake-manifest.json` pins.

Verdicts live in docs/audits/lean-mathlib-qa/, one file per Lean file, so that two agents who
audit different files never conflict.
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import importlib.util
import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FOLIO = ROOT / "folio"
LEAN = FOLIO / "quantum-observable-universe/lean"
LEDGER = ROOT / "docs/audits/lean-mathlib-qa"
SCHEMA = "lean-mathlib-qa-audit/v1"
AXES = ("reuse", "contribute")
RESULTS = ("no", "yes", "done", "unsure")
TARGETS = ("mathlib4", "MathlibExt", "reservoir")
TIER_A = ("MathlibExt/", "QOU/MathlibExt/", "QOU/Transcendental/MathlibExt/", "QCalculus/MathlibExt/")
TIER_B = ("HeckeTemperleyLieb/", "TwistedFrobeniusHopf/", "ToricConicOpt/", "CompactQuantumMetrics/",
          "QCalculus/", "BraidKnotOctonion/")
# Imports that keep a file "pure": the upstream libraries this repo depends on.
PURE_IMPORT = re.compile(r"^(Mathlib|Batteries|Aesop|Qq|ProofWidgets|Plausible|ImportGraph|LeanSearchClient)\b")
CACHE = Path(os.environ.get("XDG_CACHE_HOME", Path.home() / ".cache")) / "qou-mathlib-src"
WEIGHT = {"mathlib-fqn": 6, "mathlib-name": 3, "pure-unplaced": 3, "untagged-tierA": 2}
# Prefixes a QOU name carries that Mathlib's would not.
DROP = re.compile(r"^(?:QOU|MathlibExt|HeckeTemperleyLieb|TwistedFrobeniusHopf|ToricConicOpt|"
                  r"CompactQuantumMetrics|QCalculus|BraidKnotOctonion|UGB|Leitner2005|FothLeitner2003)\.")
NS = re.compile(r"^\s*(namespace|end|section)\b[ \t]*([^\s]*)", re.M)
IMPORT = re.compile(r"^\s*import\s+([^\s]+)", re.M)
# QOU model vocabulary (lean-mathlibext-curator.md §2 step 1, BP006): a file that uses it is a QOU
# chapter module whatever it imports, so it is not an upstream candidate as it stands.
MODEL = re.compile(r"substrate_q|\bq0\b|\bq₀|CODATA|\bMeV\b|Proton|Neutron|Quark|Hadron|Nucle|Lepton|Muon|"
                   r"Electron|Photon|Gluon|Neutrino|Higgs|Yukawa|Weinberg|Kaon|Pion|QuantumObservableUniverse|"
                   r"BraneTower|Aether|Context\b|Brane|Substrate|Observable", re.I)


def load(name: str):
    spec = importlib.util.spec_from_file_location(name.replace("-", "_"), ROOT / "scripts" / f"{name}.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


PB = load("proof-pullback-audit")          # theorem parser, digest: one parser for both audits
PER = PB.PER


# ── Lean files and theorems ─────────────────────────────────────────────────────────────────

def lean_files() -> list[Path]:
    """Every library module and every content-block sibling `.lean`, outside `.lake`."""
    return sorted(p for p in FOLIO.rglob("*.lean") if ".lake" not in p.parts)


def lib_rel(rel: str) -> str:
    """Path inside the QOU Lake root, or '' for a file outside it."""
    pre = LEAN.relative_to(ROOT).as_posix() + "/"
    return rel[len(pre):] if rel.startswith(pre) else ""


def namespaces(code: str) -> list[tuple[int, str]]:
    """(offset, current namespace) after each namespace/section/end line of stripped code."""
    stack, out = [], [(0, "")]
    for m in NS.finditer(code):
        kind, name = m.group(1), m.group(2)
        if kind in ("namespace", "section"):
            stack.append((kind, name))
        elif stack:
            stack.pop()
        out.append((m.end(), ".".join(n for k, n in stack if k == "namespace" and n)))
    return out


def scan_file(path: Path) -> dict:
    raw = path.read_text(encoding="utf-8", errors="replace")
    code = PER.strip_comments(raw)
    ns = namespaces(code)
    offsets = [0] + [i + 1 for i, c in enumerate(code) if c == "\n"]
    ths = []
    for t in PB.theorems(raw):
        off = offsets[t["line"] - 1] if t["line"] - 1 < len(offsets) else 0
        cur = ""
        for o, n in ns:
            if o > off:
                break
            cur = n
        fqn = t["name"] if t["name"].startswith("_root_.") else (f"{cur}.{t['name']}" if cur else t["name"])
        ths.append({**t, "fqn": fqn.removeprefix("_root_."), "sorry": bool(re.search(r"\bsorry\b", t["proof"]))})
    imports = IMPORT.findall(code)
    return dict(theorems=ths, imports=imports, tagged="TODO upstream" in raw,
                pure=bool(imports) and all(PURE_IMPORT.match(i) for i in imports)
                and not MODEL.search(code + path.name))


def scan(paths: list[Path]) -> dict[str, dict]:
    return {p.relative_to(ROOT).as_posix(): scan_file(p) for p in paths}


# ── Mathlib name index ──────────────────────────────────────────────────────────────────────

def pinned_rev() -> str:
    man = json.loads((ROOT / "lake-manifest.json").read_text(encoding="utf-8"))
    return next(p["rev"] for p in man["packages"] if p["name"] == "mathlib")


def mathlib_dir(explicit: str | None) -> Path | None:
    cands = [Path(explicit)] if explicit else []
    cands += [ROOT / ".lake/packages/mathlib", LEAN / ".lake/packages/mathlib", CACHE / pinned_rev()]
    return next((c for c in cands if (c / "Mathlib").is_dir()), None)


def fetch_mathlib() -> int:
    rev, dest = pinned_rev(), CACHE / pinned_rev()
    if (dest / "Mathlib").is_dir():
        print(f"already fetched: {dest}")
        return 0
    dest.mkdir(parents=True, exist_ok=True)
    for cmd in (["git", "init", "-q"], ["git", "remote", "add", "origin", "https://github.com/leanprover-community/mathlib4"],
                ["git", "fetch", "-q", "--depth", "1", "origin", rev], ["git", "checkout", "-q", "FETCH_HEAD"]):
        subprocess.run(cmd, cwd=dest, check=True)
    print(f"fetched mathlib {rev[:12]} into {dest}")
    return 0


def mathlib_index(root: Path) -> tuple[set[str], dict[str, list[str]]]:
    """Fully qualified theorem/lemma names of Mathlib, and last component -> FQNs."""
    fqns, by_last = set(), collections.defaultdict(list)
    decl = re.compile(r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|nonrec)\s+)*(theorem|lemma)\s+([^\s:({\[]+)", re.M)
    for p in (root / "Mathlib").rglob("*.lean"):
        code = PER.strip_comments(p.read_text(encoding="utf-8", errors="replace"))
        ns = namespaces(code)
        j, cur = 0, ""
        for m in decl.finditer(code):
            while j < len(ns) and ns[j][0] <= m.start():
                cur = ns[j][1]
                j += 1
            name = m.group(2)
            if "private" in m.group(0).split(m.group(1))[0]:
                continue
            fqn = name.removeprefix("_root_.") if name.startswith("_root_.") else (f"{cur}.{name}" if cur else name)
            fqns.add(fqn)
            by_last[fqn.rsplit(".", 1)[-1]].append(fqn)
    return fqns, by_last


def strip_ours(fqn: str) -> str:
    while DROP.match(fqn):
        fqn = DROP.sub("", fqn, count=1)
    return fqn


def informative(last: str) -> bool:
    """A name worth matching: Mathlib-style, with at least three parts (`sum_perm_eq`)."""
    return last.count("_") >= 2 and len(last) >= 10


# ── signals ─────────────────────────────────────────────────────────────────────────────────

def signals(files: dict[str, dict], wanted: set[str], index) -> list[dict]:
    rows = []
    for f in sorted(wanted & set(files)):
        info, lr = files[f], lib_rel(f)
        tier_a = any(lr.startswith(t) or f"/{t}" in f"/{lr}" for t in TIER_A) if lr else False
        tier_b = any(lr.startswith(t) for t in TIER_B) if lr else False
        for t in info["theorems"]:
            sig, hits = [], []
            if index is not None:
                fqns, by_last = index
                mine = strip_ours(t["fqn"])
                parts = mine.split(".")
                # any trailing part with a namespace (List.sum_perm), or the bare name if informative
                tails = [".".join(parts[i:]) for i in range(len(parts)) if len(parts) - i >= 2]
                tails += [parts[-1]] if informative(parts[-1]) else []
                same = [x for x in tails if x in fqns]
                if same:
                    sig.append("mathlib-fqn")
                    hits = same[:1]
                else:
                    last = mine.rsplit(".", 1)[-1]
                    if informative(last) and by_last.get(last):
                        sig.append("mathlib-name")
                        hits = sorted(by_last[last])[:5]
            if not t["sorry"]:
                if info["pure"] and not tier_a and not tier_b:
                    sig.append("pure-unplaced")
                if tier_a and not info["tagged"]:
                    sig.append("untagged-tierA")
            if sig:
                rows.append(dict(file=f, theorem=t["name"], fqn=t["fqn"], line=t["line"], hash=t["hash"],
                                 signals=sig, mathlib=hits, proof_lines=t["proof_lines"],
                                 score=sum(WEIGHT[s] for s in sig)))
    return sorted(rows, key=lambda r: (-r["score"], -r["proof_lines"], r["file"], r["line"]))


# ── ledger ──────────────────────────────────────────────────────────────────────────────────

def ledger_path(rel: str) -> Path:
    return LEDGER / (rel.removeprefix("folio/")[:-len(".lean")].replace("/", ".") + ".json")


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
            bad.append(f"{ax}.evidence must say what was searched or read")
        if a["result"] in ("yes", "done") and not a.get("route"):
            bad.append(f"{ax}.route must name the Mathlib declaration ({'reuse' if ax == 'reuse' else 'upstream module or library'})")
        if "checked" in a and a["checked"] not in ("lean", "read"):
            bad.append(f"{ax}.checked must be 'lean' or 'read'")
        if ax == "reuse" and a["result"] in ("yes", "done") and "checked" not in a:
            bad.append("reuse.checked must be 'lean' (compiled) or 'read' (not compiled)")
        if ax == "contribute" and a["result"] in ("yes", "done") and a.get("to") not in TARGETS:
            bad.append("contribute.to must be one of " + ", ".join(TARGETS))
    return bad


def record(path: str) -> int:
    items = json.loads(Path(path).read_text(encoding="utf-8"))
    files = {v.get("file") for v in items if v.get("file")}
    missing = sorted(f for f in files if not (ROOT / f).is_file())
    if missing:
        print("no such Lean file: " + ", ".join(missing), file=sys.stderr)
        return 1
    current = scan([ROOT / f for f in files])
    books, errors = read_ledger(), []
    for v in items:
        where = f"{v.get('file')}::{v.get('theorem')}"
        bad = problems(v)
        hit = [t for t in current.get(v.get("file"), {}).get("theorems", []) if t["name"] == v.get("theorem")]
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
    current = scan([ROOT / f for f in books if (ROOT / f).is_file()])
    fresh, gone = {}, []
    for f, b in books.items():
        now = {t["name"]: t["hash"] for t in current.get(f, {}).get("theorems", [])}
        for name, v in b["verdicts"].items():
            if name not in now:
                gone.append(f"{f}::{name}")
            fresh[(f, name)] = now.get(name) == v["hash"]
    return fresh, gone


SHIM = re.compile(r"^import\s+(MathlibContrib\.\S+)\s*$", re.M)


def shim_target(rel: str) -> str:
    """The MathlibContrib module an import shim re-exports, or '' if the file is not a shim.

    Epic qou-tcvs moved ~2,000 modules into litlfred/mathlib4's MathlibContrib package and left
    each old path as a one-import shim, so a verdict there now describes code in the fork.
    """
    path = ROOT / rel
    if not path.is_file():
        return ""
    raw = path.read_text(encoding="utf-8", errors="replace")
    m = SHIM.findall(raw)
    return m[0] if len(m) == 1 and "(import shim)" in raw and not PB.theorems(raw) else ""


def check() -> int:
    books = read_ledger()
    bad = [f"{f}::{n}: {p}" for f, b in books.items() for n, v in b["verdicts"].items()
           for p in problems({"file": f, "theorem": n, **v})]
    fresh, gone = freshness(books)
    moved = {f: shim_target(f) for f in books}
    gone = [g for g in gone if not moved[g.split("::")[0]]]
    count, open_items = collections.Counter(), []
    for f, b in books.items():
        for n, v in b["verdicts"].items():
            if moved[f]:
                count["moved"] += 1
                continue
            if not fresh[(f, n)]:
                count["stale"] += 1
                continue
            for ax in AXES:
                r = v[ax]["result"] if isinstance(v.get(ax), dict) else "bad"
                count[f"{ax} {r}"] += 1
                if r == "yes":
                    open_items.append(f"OPEN {ax:10} {f}::{n}  {v[ax].get('route', '')}  {v.get('followup', 'no follow-up yet')}")
    print("\n".join([f"BAD  {b}" for b in bad] + [f"GONE {g}" for g in sorted(gone)]
                    + [f"MOVED {f} -> {t} (litlfred/mathlib4; re-audit there)" for f, t in sorted(moved.items()) if t]
                    + sorted(open_items)))
    print(f"lean-mathlib-qa-audit: {sum(len(b['verdicts']) for b in books.values())} theorems audited; "
          f"{len(open_items)} open proposals; "
          + (", ".join(f"{k} {n}" for k, n in sorted(count.items())) or "none") + f"; {len(bad)} malformed")
    return 1 if bad else 0


# ── queue / census ──────────────────────────────────────────────────────────────────────────

def changed_files(base: str) -> set[str]:
    mb = subprocess.run(["git", "merge-base", base, "HEAD"], cwd=ROOT, capture_output=True, text=True, check=True)
    out = subprocess.run(["git", "diff", "--name-only", "--diff-filter=d", mb.stdout.strip(), "--", "folio"],
                         cwd=ROOT, capture_output=True, text=True, check=True)
    return {ln for ln in out.stdout.splitlines() if ln.endswith(".lean") and "/.lake/" not in ln}


def build(args):
    paths = lean_files()
    rel = {p.relative_to(ROOT).as_posix() for p in paths}
    if args.changed:
        wanted = changed_files(args.base) & rel
    else:
        wanted = {f for f in rel if lib_rel(f).startswith(args.under) or f.startswith(args.under)} if args.under else rel
    md = mathlib_dir(args.mathlib)
    index = mathlib_index(md) if md else None
    if index is None:
        print("reuse signals UNKNOWN: no Mathlib source (run --fetch-mathlib or pass --mathlib DIR)", file=sys.stderr)
    files = scan([ROOT / f for f in wanted])
    return files, wanted, index


def queue(args) -> int:
    files, wanted, index = build(args)
    fresh, _ = freshness(read_ledger())
    rows = [r for r in signals(files, wanted, index) if not fresh.get((r["file"], r["theorem"]))]
    top = rows if args.changed else rows[:args.queue]
    for r in top:
        print(f"{r['score']:3}  {r['file']}:{r['line']}  {r['fqn']}  [{', '.join(r['signals'])}]  "
              f"{r['proof_lines']} lines" + (f"  mathlib: {r['mathlib'][0]}" if r["mathlib"] else ""))
    print(f"{len(rows)} theorems to audit in {len({r['file'] for r in rows})} files; showing {len(top)}")
    if args.json:
        Path(args.json).write_text(json.dumps(top, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    return 0


def census(args) -> int:
    files, wanted, index = build(args)
    rows = signals(files, wanted, index)
    n_th = sum(len(files[f]["theorems"]) for f in files)
    by_sig = collections.Counter(s for r in rows for s in r["signals"])
    blocks = sum(1 for f in files if not lib_rel(f))
    out = dict(files=len(files), content_block_files=blocks, theorems=n_th, flagged=len(rows),
               reuse_index="present" if index else "UNKNOWN", signals=dict(sorted(by_sig.items())),
               mathlib_rev=pinned_rev())
    print(json.dumps(out, indent=2))
    if args.json:
        Path(args.json).write_text(json.dumps(dict(summary=out, rows=rows), indent=1, ensure_ascii=False) + "\n",
                                   encoding="utf-8")
    return 0


WITNESS_SCHEMA = "lean-mathlib-qa-witness/v1"
REUSE_SIGNALS = ("mathlib-fqn", "mathlib-name")


def witness(args) -> int:
    """Per content-block `.lean` sibling: the signalled theorems and their current verdicts.

    Read by the platform checkers `lean-mathlib-reuse` and `lean-mathlib-contribute`
    (folio-assistant-sci `pipeline/qa-checkers-mathlib.ts`), keyed by the `.lean` path and
    its sha256 prefix, so a block edited after this run reads as stale, never as a pass.
    """
    files, wanted, index = build(args)
    books = read_ledger()
    fresh, _ = freshness(books)
    flagged = collections.defaultdict(dict)
    for r in signals(files, wanted, index):
        flagged[r["file"]][r["theorem"]] = r
    out = {}
    for f in sorted(x for x in wanted if not lib_rel(x)):
        rows = []
        for t in files[f]["theorems"]:
            r, v = flagged[f].get(t["name"]), books.get(f, {}).get("verdicts", {}).get(t["name"])
            v = v if v and fresh.get((f, t["name"])) else None
            if not r and not v:
                continue
            rows.append(dict(theorem=t["name"], line=t["line"], signals=r["signals"] if r else [],
                             mathlib=r["mathlib"] if r else [],
                             **{ax: ({"result": v[ax]["result"], "route": v[ax].get("route", "")}
                                     if v else None) for ax in AXES}))
        out[f] = {"lean_sha": hashlib.sha256((ROOT / f).read_bytes()).hexdigest()[:12], "theorems": rows}
    doc = {"$schema": WITNESS_SCHEMA, "generated_at": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
           "mathlib_rev": pinned_rev(), "reuse_index": "present" if index else "unknown", "files": out}
    Path(args.witness).write_text(json.dumps(doc, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"wrote {args.witness}: {len(out)} content-block .lean files, "
          f"{sum(len(x['theorems']) for x in out.values())} theorems with a signal or verdict")
    return 0


def selftest() -> int:
    src = ("import Mathlib.Algebra.Group.Basic\nnamespace QOU.Foo\nnamespace List\n"
           "theorem sum_perm_eq_sum (a : Nat) : a = a := by\n  rfl\nend List\nend QOU.Foo\n")
    tmp = ROOT / "scripts" / ".lean-mathlib-qa-selftest.lean"
    tmp.write_text(src, encoding="utf-8")
    try:
        info = scan_file(tmp)
    finally:
        tmp.unlink()
    t = info["theorems"][0]
    assert t["fqn"] == "QOU.Foo.List.sum_perm_eq_sum", t["fqn"]
    assert strip_ours("QOU.List.foo") == "List.foo"
    assert info["pure"] and not info["tagged"]
    index = ({"List.sum_perm_eq_sum"}, {"sum_perm_eq_sum": ["List.sum_perm_eq_sum"]})
    rel = "folio/x/Foo.lean"
    rows = signals({rel: info}, {rel}, index)
    assert rows and "pure-unplaced" in rows[0]["signals"], rows
    assert "mathlib-fqn" in rows[0]["signals"] and rows[0]["mathlib"] == ["List.sum_perm_eq_sum"], rows
    ok = dict(file="F.lean", theorem="t", reviewer="agent", reviewed_at="2026-12-28",
              reuse=dict(result="yes", route="List.sum_perm_eq_sum", evidence="x" * 30, checked="read"),
              contribute=dict(result="yes", to="mathlib4", route="Mathlib.Algebra.BigOperators", evidence="y" * 30))
    assert problems(ok) == [], problems(ok)
    for ax, key in (("reuse", "route"), ("reuse", "checked"), ("contribute", "to"), ("contribute", "evidence")):
        v = json.loads(json.dumps(ok))
        del v[ax][key]
        assert problems(v), f"accepted a verdict without {ax}.{key}"
    print("lean-mathlib-qa-audit: selftest ok")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    mode = ap.add_mutually_exclusive_group(required=True)
    mode.add_argument("--queue", type=int, metavar="N")
    mode.add_argument("--changed", action="store_true")
    mode.add_argument("--census", action="store_true")
    mode.add_argument("--record", metavar="JSON")
    mode.add_argument("--check", action="store_true")
    mode.add_argument("--fetch-mathlib", action="store_true")
    mode.add_argument("--witness", metavar="PATH", help="write the per-block witness the platform checkers read")
    mode.add_argument("--selftest", action="store_true")
    ap.add_argument("--under", default="", help="only files whose path (library-relative or repo-relative) starts with this")
    ap.add_argument("--base", default="origin/main")
    ap.add_argument("--mathlib", metavar="DIR", help="a Mathlib source checkout (default: .lake or the fetch cache)")
    ap.add_argument("--json", metavar="PATH")
    args = ap.parse_args()
    if args.selftest:
        return selftest()
    if args.fetch_mathlib:
        return fetch_mathlib()
    if args.record:
        return record(args.record)
    if args.check:
        return check()
    if args.census:
        return census(args)
    if args.witness:
        return witness(args)
    return queue(args)


if __name__ == "__main__":
    sys.exit(main())
