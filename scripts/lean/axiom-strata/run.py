#!/usr/bin/env python3
"""Constructive-strata census of qou's Lean library, and its ratchet.

Bean qou-a4r0 (milestone qou-ifwe). Every declaration of the built library gets
a stratum from its transitive axioms, as `#print axioms` reports them:

    S0  no axioms
    S1  propext and/or Quot.sound only
    S2  Classical.choice, but no declaration of Mathlib.Order.Zorn
    S3  reaches Mathlib.Order.Zorn
    X   reaches sorryAx or an axiom declared in the library

Usage (LEAN_PATH set: `source scripts/lean-direct-env.sh` after
`scripts/lean-cache-restore.sh`):

    scripts/lean/axiom-strata/run.py scan --out DIR [--jobs 3]
    scripts/lean/axiom-strata/run.py summarize DIR [--write census.json]
    scripts/lean/axiom-strata/run.py check DIR [--baseline baseline.json]

`scan` takes about 15 minutes with three jobs (4-5 GB of memory each). It reads
the oleans as they are, so a stale olean is scanned as built: restore or rebuild
first. Some library modules declare the same name and cannot be imported into
one environment, so each job imports modules in batches and moves a module that
collides into a later batch.

`check` exits 1 when a RATCHETED count is above the baseline, and prints a loud
notice when one fell (update the baseline in the same PR as the improvement).
"""
from __future__ import annotations

import argparse
import collections
import concurrent.futures
import glob
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
LEAN_ROOT = os.path.join(REPO, "folio", "quantum-observable-universe", "lean")
OLEANS = os.path.join(LEAN_ROOT, ".lake", "build", "lib", "lean")
SCANNER = os.path.join(HERE, "AxiomStrata.lean")
PREFIXES = ["QOU", "MathlibExt", "BraidKnotOctonion", "HeckeTemperleyLieb", "QCalculus",
            "TwistedFrobeniusHopf", "ToricConicOpt", "CompactQuantumMetrics"]
BASELINE = os.path.join(HERE, "baseline.json")

# Counts that may not grow. The ℝ/ℂ side of S3 is not ratcheted here: it moves
# with milestone qou-dk7p, not with this one.
RATCHET = ["zorn_without_real", "local_classical", "project_axiom_dependents", "sorry_dependents"]

# Auto-generated equation, injectivity and recursor lemmas, which only repeat
# the stratum of the declaration they come from.
AUTO = re.compile(
    r"(\.eq_\d+|\.eq_def|\.sizeOf_spec|\.injEq|\.inj|\.noConfusion\w*|\._sunfold|\._unary|"
    r"\.match_\d+|\.proof_\d+|\._simp_\d+|\.ext_iff|\.recOn|\.casesOn|\.brecOn|\.binductionOn|"
    r"\.below|\.ibelow|\._cstage\w*|\._closed\w*|\.mk\.\w+|\.ctorIdx|\.ofNat_toCtorIdx|"
    r"\._private\w*|\.induct|\.mutual_induct|\.fun_cases|\._f)$")
COLLIDE = re.compile(r"import (\S+) failed, environment already contains '[^']*' from (\S+)")


def library_modules() -> list[str]:
    mods = []
    for p in glob.glob(os.path.join(OLEANS, "**", "*.olean"), recursive=True):
        m = os.path.relpath(p, OLEANS)[: -len(".olean")].replace(os.sep, ".")
        if m.split(".")[0] in PREFIXES:
            mods.append(m)
    return sorted(mods)


def scan_part(mods: list[str], out: str, tag: str) -> list[str]:
    """Scan `mods` in batches that import cleanly; return the modules that never did."""
    pending, failed, rnd = [mods], [], 0
    defers: collections.Counter = collections.Counter()  # a module that keeps colliding is a failure
    while pending:
        batch, deferred = pending.pop(0), []
        while batch:
            lst = os.path.join(out, f"batch-{tag}.txt")
            with open(lst, "w") as f:
                f.write("\n".join(batch) + "\n")
            csv = os.path.join(out, f"r{tag}_{rnd}.csv")
            p = subprocess.run(["nice", "-n", "15", "lean", "--run", SCANNER, lst, csv, *PREFIXES],
                               capture_output=True, text=True, cwd=LEAN_ROOT)
            if p.returncode == 0:
                rnd += 1
                break
            m = COLLIDE.search(p.stderr + p.stdout)
            for g in (m.group(1), m.group(2)) if m else ():
                if g in batch:
                    batch.remove(g)
                    defers[g] += 1
                    # Without this cap, modules that clash with each other (the
                    # QOU.Transcendental.*Real family, 2026-12-05) are deferred
                    # forever and the scan never ends.
                    (failed if defers[g] > 4 else deferred).append(g)
                    break
            else:
                g = None
            if g:
                continue
            if len(batch) == 1:
                failed.append(batch[0]); break
            half = len(batch) // 2
            pending.append(batch[half:]); batch = batch[:half]
        if deferred:
            pending.append(deferred)
    return failed


def cmd_scan(a) -> int:
    os.makedirs(a.out, exist_ok=True)
    mods = library_modules()
    if not mods:
        print(f"axiom-strata: no oleans under {OLEANS}; restore the cache first", file=sys.stderr)
        return 2
    parts = [mods[i :: a.jobs] for i in range(a.jobs)]
    with concurrent.futures.ThreadPoolExecutor(a.jobs) as ex:
        failed = sum(ex.map(lambda ip: scan_part(ip[1], a.out, str(ip[0])), enumerate(parts)), [])
    with open(os.path.join(a.out, "modules.txt"), "w") as f:
        f.write("\n".join(mods) + "\n")
    with open(os.path.join(a.out, "failed.txt"), "w") as f:
        f.write("\n".join(failed) + ("\n" if failed else ""))
    print(f"axiom-strata: scanned {len(mods)} module(s); {len(failed)} could not be imported")
    return 0


def stratum(b: int) -> str:
    if b & 8: return "X-sorry"
    if b & 16: return "X-axiom"
    if b & 32: return "S3-zorn"
    if b & 2: return "S2-choice"
    if b & 5: return "S1-propext-quot"
    return "S0-none"


def read_rows(d: str) -> dict[str, dict]:
    rows: dict[str, dict] = {}
    for f in sorted(glob.glob(os.path.join(d, "r*.csv"))):
        with open(f) as fh:
            next(fh, None)
            for line in fh:
                line = line.rstrip("\n")
                if not line:
                    continue
                mod, rest = line.split(",", 1)
                # 4 columns (older scans), 7 (restbits, ncinherited, typenc)
                # 8 (databits, bean qou-b18u) or 9 (bycontra).
                n_commas = rest.count(",")
                extra = 5 if n_commas >= 8 else 4 if n_commas >= 7 else 3 if n_commas >= 6 else 0
                parts = rest.rsplit(",", 3 + extra)
                name, kind, bits, nc = parts[:4]
                if name in rows or name.startswith("_private") or AUTO.search(name):
                    continue
                r = {"module": mod, "kind": kind, "b": int(bits), "nc": nc == "1"}
                if extra:
                    r.update(rb=int(parts[4]), inh=parts[5] == "1", tnc=parts[6] == "1")
                if extra >= 4:
                    r["db"] = int(parts[7])
                if extra == 5:
                    r["byc"] = parts[8] == "1"
                rows[name] = r
    return rows


def summarize(d: str) -> dict:
    rows = read_rows(d)
    mods = open(os.path.join(d, "modules.txt")).read().split() if os.path.exists(os.path.join(d, "modules.txt")) else []
    st = collections.Counter(stratum(r["b"]) for r in rows.values())
    nc = [r for r in rows.values() if r["nc"] and r["kind"] != "thm"]
    zf: collections.Counter = collections.Counter()
    for f in glob.glob(os.path.join(d, "r*.csv.frontier")):
        for line in open(f):
            line = line.strip()
            if line.startswith("Z,"):
                n, v = line[2:].rsplit(",", 1); zf[n] += int(v)
    return {
        "_note": "Census from `run.py summarize`. BASELINE: re-measure before quoting.",
        "declarations": len(rows),
        "modules_built": len(mods),
        "strata": dict(sorted(st.items())),
        "zorn_without_real": sum(1 for r in rows.values() if r["b"] & 32 and not r["b"] & 64 and not r["b"] & 24),
        "zorn_with_real": sum(1 for r in rows.values() if r["b"] & 32 and r["b"] & 64 and not r["b"] & 24),
        "choice_without_real": sum(1 for r in rows.values() if r["b"] & 2 and not r["b"] & 64),
        "local_classical": sum(1 for r in rows.values() if r["b"] & 128),
        "noncomputable": len(nc),
        "noncomputable_without_real": sum(1 for r in nc if not r["b"] & 64),
        "project_axioms": sorted(n for n, r in rows.items() if r["kind"] == "axiom"),
        "project_axiom_dependents": sum(1 for r in rows.values() if r["b"] & 16),
        "sorry_dependents": sum(1 for r in rows.values() if r["b"] & 8),
        "zorn_entry_points": zf.most_common(15),
        **extended(rows),
    }


def extended(rows: dict[str, dict]) -> dict:
    """Counts that need the extra scanner columns (beans qou-4ljd, qou-8h7w, qou-b18u).

    * local_classical_droppable: the declaration names a classical constant itself,
      and nothing else it uses reaches choice, Zorn, sorry or a project axiom. These
      are the only ones whose stratum falls when the local classical use goes.
    * noncomputable_without_real_local: no constant in the value is noncomputable,
      so the `noncomputable` marker is the only reason (often redundant).
    * s2_*: S2 declarations that touch neither R nor C, split by whether the choice
      is confined to proofs. A def counts when it is computable and its type names no
      noncomputable or classical constant; a theorem when its statement does not.
      This is a proxy for bean qou-b18u's S2p stratum, certified by the compiler for
      defs; for theorems it checks the statement's constants one level deep only.
    """
    if not rows or "rb" not in next(iter(rows.values())):
        return {}
    R = rows.values()
    s2 = [r for r in R if r["b"] & 2 and not r["b"] & (8 | 16 | 32 | 64)]
    ncr = [r for r in R if r["nc"] and r["kind"] != "thm" and not r["b"] & 64]
    return {
        "local_classical_droppable": sum(1 for r in R if r["b"] & 128 and r["b"] & 2
                                         and not r["rb"] & (2 | 8 | 16 | 32)),
        "noncomputable_without_real_inherited": sum(1 for r in ncr if r["inh"]),
        "noncomputable_without_real_local": sum(1 for r in ncr if not r["inh"]),
        "s2_without_real": len(s2),
        "s2_choice_in_proofs_defs": sum(1 for r in s2 if r["kind"] in ("def", "opaque")
                                        and not r["nc"] and not r["tnc"]),
        "s2_choice_in_proofs_thms": sum(1 for r in s2 if r["kind"] == "thm" and not r["tnc"]),
        **data_walk(rows),
    }


def data_walk(rows: dict[str, dict]) -> dict:
    """S2p from the scanner's sound data walk (bean qou-b18u, `databits` column).

    `databits` repeats the transitive walk over data positions only: a theorem
    contributes its statement, and theorem constants (proofs) are never entered.
    The walk over-reports choice in data (an inline proof, or a def whose type is
    a Prop, is walked as data), never under-reports it, so a declaration counted
    here as choice-free in data is choice-free in data.

    * s2p_*: S2 declarations without R or C whose choice is confined to proofs.
    * s2_choice_in_data_without_real: the rest of that S2 population; this is what
      qou could still make constructive, as opposed to Mathlib's proof-level floor.
    * s3_zorn_only_in_proofs_without_real: S3 declarations without R or C where
      Zorn sits only inside proofs (bean qou-wb99 reads this).
    """
    if not rows or "db" not in next(iter(rows.values())):
        return {}
    R = rows.values()
    s2 = [r for r in R if r["b"] & 2 and not r["b"] & (8 | 16 | 32 | 64)]
    s3 = [r for r in R if r["b"] & 32 and not r["b"] & (8 | 16 | 64)]
    p = [r for r in s2 if not r["db"] & 2]
    return {
        "s2p_defs": sum(1 for r in p if r["kind"] in ("def", "opaque")),
        "s2p_thms": sum(1 for r in p if r["kind"] == "thm"),
        "s2p_other": sum(1 for r in p if r["kind"] not in ("def", "opaque", "thm")),
        "s2_choice_in_data_without_real": len(s2) - len(p),
        "s3_zorn_only_in_proofs_without_real": sum(1 for r in s3 if not r["db"] & 32),
        "s3_zorn_only_in_proofs_choice_free_data_without_real":
            sum(1 for r in s3 if not r["db"] & (2 | 32)),
        # Droppable local classical use whose own term names Classical.byContradiction.
        # `omega` on a goal it cannot decide emits exactly this; `by_contra` and
        # `push_neg` can too, so this is an upper bound on the omega cases.
        "local_classical_droppable_bycontradiction": sum(
            1 for r in R if r.get("byc") and r["b"] & 128 and r["b"] & 2
            and not r["rb"] & (2 | 8 | 16 | 32)),
    }


def cmd_summarize(a) -> int:
    s = summarize(a.dir)
    text = json.dumps(s, indent=1, ensure_ascii=False) + "\n"
    if a.write:
        open(a.write, "w").write(text)
    else:
        sys.stdout.write(text)
    return 0


def cmd_check(a) -> int:
    cur = summarize(a.dir) if os.path.isdir(a.dir) else json.load(open(a.dir))
    base = json.load(open(a.baseline))
    bad = 0
    for k in RATCHET:
        c, b = cur[k], base[k]
        if c > b:
            print(f"axiom-strata: REGRESSION {k}: {b} -> {c}"); bad = 1
        elif c < b:
            print(f"axiom-strata: *** PROMOTION {k}: {b} -> {c} — lower the baseline in this PR ***")
        else:
            print(f"axiom-strata: {k} = {c} (baseline)")
    return bad


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("scan"); p.add_argument("--out", required=True); p.add_argument("--jobs", type=int, default=3)
    p = sub.add_parser("summarize"); p.add_argument("dir"); p.add_argument("--write")
    p = sub.add_parser("check"); p.add_argument("dir"); p.add_argument("--baseline", default=BASELINE)
    a = ap.parse_args()
    return {"scan": cmd_scan, "summarize": cmd_summarize, "check": cmd_check}[a.cmd](a)


if __name__ == "__main__":
    sys.exit(main())
