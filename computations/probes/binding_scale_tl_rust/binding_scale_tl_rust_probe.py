#!/usr/bin/env python3
"""γγ binding with the Rust TL sweep engine (bean qou-sv7h, issue #10968).

The sweep programs are built by `light_nuclei_a2_a3/hecke_tl.atom_program`, unchanged, and
evaluated by `hecke_engine::tl_sweep_mpfr` (CLI `tl-sweep-mpfr`, MPFR scalars, dense Catalan
basis, rayon). Pre-registration: PREREGISTRATION.md in this directory (R1–R4, new rows).

Gates, all before any new number:
  R1  at q = 3/2, 1024 bits, the Rust value equals the exact fmpq value of the Python engine
      on every C1 cell of binding_scale_tl_probe.py to ≥ 250 significant digits;
  R2  at the proton pin, 256 bits, the Rust ratio tr_atom/tr_free equals
      ratio_atom_over_free of binding-scale-tl.witness.json on all its rows to 1e-39;
  R3  256-bit and 512-bit values agree to ≥ 60 significant digits on every row.

New rows (only after R1–R3): 13C, 14C (and 14N with --with-14n), "gg chain" and "sequential
capture" over/under, same rulings and log law as binding_scale_tl_probe.py. Probe, adopts
nothing; AME is a comparison field only.

Arithmetic: MPFR in Rust; mpmath at 100 dps for ratios and logs here. No float anywhere.
Build: CARGO_TARGET_DIR=/tmp/qou-shared-cargo-target cargo build --release -p hecke-engine
--bin tl-sweep-mpfr (or set TL_SWEEP_BIN). Long-compute discipline: run with
`python3 -u binding_scale_tl_rust_probe.py 2>&1 | tee /tmp/binding_scale_tl_rust.log`.
Usage: binding_scale_tl_rust_probe.py [--gates-only] [--rows-only] [--new A1,A2,...] [--with-14n] [--lazy-c]
"""
from __future__ import annotations

import json
import os
import resource
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "..", "..", "..")
TL_DIR = os.path.join(HERE, "..", "light_nuclei_a2_a3")
sys.path.insert(0, TL_DIR)
sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
sys.path.insert(0, os.path.join(ROOT, "computations", "substrate"))

import mpmath as mp  # noqa: E402

import hecke_flint as F  # noqa: E402
import hecke_tl as T  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402

from qou_substrate.precision import set_compute_dps
set_compute_dps(100)
# --lazy-c: open each c strand at its block (hecke_tl.atom_program lazy_c; same word, exact
# equality checked in light_nuclei_a2_a3/test_lazy_c.py). Recorded per row as "sweep".
LAZY_C = "--lazy-c" in sys.argv
T0 = time.time()
BIN = os.environ.get("TL_SWEEP_BIN", "/tmp/qou-shared-cargo-target/release/tl-sweep-mpfr")
E0_STR = "4.227483355629030550268056026587211153615"  # binding-scale-tl.witness.json (scale only)
WITNESS_TL = os.path.join(TL_DIR, "binding-scale-tl.witness.json")
OUT = os.path.join(HERE, "binding-scale-tl-rust.witness.json")
NUCLEI = {"2H": (1, 1), "3H": (1, 2), "3He": (2, 1), "4He": (2, 2), "5He": (2, 3), "6Li": (3, 3),
          "7Li": (3, 4), "8Be": (4, 4), "9Be": (4, 5), "10B": (5, 5), "11B": (5, 6), "12C": (6, 6),
          "13C": (6, 7), "14C": (6, 8), "14N": (7, 7)}



def _refuse(o):
    """json default=: every number is written as a decimal string first; anything else is a bug."""
    raise TypeError(f"not JSON-serialisable without a decimal string: {type(o).__name__}")

def log(m):
    print(f"[{time.time() - T0:8.1f}s] {m}", flush=True)


def chain(A):
    return [(j - 1, j) for j in range(1, A)]


def sequential(A):
    return [(i, j) for j in range(1, A) for i in range(j - 1, -1, -1)]


def encode(program):
    out = []
    for it in program:
        if it[0] == "open":
            out.append(["o"])
        elif it[0] == "close":
            out.append(["c"])
        elif it[0] == "lclose":
            out.append(["l"])
        else:
            out.append([it[0], it[1]])
    return out


def run(jobs, prec, q, digits=None, log_every=0):
    """One subprocess per batch. Returns {name: result dict}, and the child's peak RSS in GB."""
    digits = digits or max(60, (prec * 30103) // 100000 - 5)
    payload = json.dumps(default=_refuse, obj={"prec": prec, "q": q, "digits": digits, "log_every": log_every,
                          "jobs": [{"name": n, "program": encode(p)} for n, p in jobs]})
    before = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss
    res = subprocess.run([BIN], input=payload, stdout=subprocess.PIPE, text=True,
                         stderr=None if log_every else subprocess.PIPE)
    if res.returncode != 0:
        raise RuntimeError(f"tl-sweep-mpfr exit {res.returncode}: {(res.stderr or '')[-2000:]}")
    after = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss
    rss_gb = max(before, after) / 1024 / 1024
    return {r["name"]: r for r in json.loads(res.stdout)["results"]}, rss_gb


def free_jobs():
    return [(f"free {k}", T.word_program(3, F.atom_word(k, [], "over"))) for k in "pn"]


def cell_program(name, route, variant):
    Z, N = NUCLEI[name]
    A = Z + N
    order = "p" * Z + "n" * N
    bonds = chain(A) if route == "gg chain" else sequential(A)
    return order, T.atom_program(order, bonds, "over" if variant == "-" else variant, lazy_c=LAZY_C)


def rel_digits(a, b):
    a, b = mp.mpf(a), mp.mpf(b)
    if a == b:
        return mp.inf
    return -mp.log10(abs(a - b) / abs(b))


def ratio_of(res, order):
    free = mp.mpf(1)
    for k in order:
        free *= mp.mpf(res[f"free {k}"]["value"])
    return mp.mpf(res["atom"]["value"]) / free


def gate_r1():
    import flint
    q = flint.fmpq(3, 2)
    Rq = T.Ring(q, flint.fmpq)
    cells = [("pn", [(0, 1)])]
    for order in ("pnn", "npn", "nnp", "ppn", "pnp", "npp"):
        cells += [(order, [(0, 1), (1, 2), (0, 2)]), (order, [(0, 2), (0, 1), (1, 2)]),
                  (order, [(1, 2), (0, 1), (0, 2)]), (order, [(0, 1), (1, 2)])]
    jobs, exact = [], {}
    for order, b in cells:
        for v in ("over", "under"):
            name = f"{order} {b} {v}"
            prog = T.atom_program(order, b, v)
            val, _ = T.sweep_trace(prog, Rq)
            exact[name] = (int(val.p), int(val.q))
            jobs.append((name, prog))
    with mp.workdps(320):
        exact = {k: mp.mpf(a) / mp.mpf(b) for k, (a, b) in exact.items()}
        res, _ = run(jobs, 1024, "1.5", digits=300)
        worst = min(rel_digits(res[n]["value"], exact[n]) for n in exact)
    return {"cells": len(jobs), "min_agreeing_digits": mp.nstr(worst, 6), "pass": bool(worst >= 250)}


def witness_rows():
    return json.load(open(WITNESS_TL))["rows"]


def rows_for(names, precs=(256, 512), cells=None):
    """Every route/variant of the named nuclei at each precision. Returns {(name, route, v): {prec: (ratio, res)}}."""
    out = {}
    for name in names:
        for route, v in cells or [("gg chain", "-"), ("sequential capture", "over"), ("sequential capture", "under")]:
            order, prog = cell_program(name, route, v)
            per = {}
            for prec in precs:
                log(f"{name} {route} {v}: {prec} bits, {len(prog)} letters")
                big = sum(NUCLEI[name]) >= 12
                res, rss = run(free_jobs() + [("atom", prog)], prec, Q_50_DIGIT_STR, log_every=200 if big else 0)
                per[prec] = (ratio_of(res, order), res["atom"], rss)
                log(f"  ratio {mp.nstr(per[prec][0], 30)}  {res['atom']['secs']:.1f}s  peak RSS {rss:.2f} GB")
            out[(name, route, v)] = per
    return out


def witness_radius(r):
    """Ball radius of the witness ratio, from its ratio_radius string '[mid +/- err]'."""
    rr = r.get("ratio_radius", "[0 +/- 0]").strip("[]").split("+/-")
    return abs(mp.mpf(rr[0])) + abs(mp.mpf(rr[1]))


def python_mpfr_ratio(name, route, v, prec=256):
    """Independent recomputation with the Python engine at gmpy2 MPFR `prec` bits (amendment A1)."""
    import gmpy2
    gmpy2.get_context().precision = prec
    R = T.Ring(gmpy2.mpfr(Q_50_DIGIT_STR), gmpy2.mpfr)
    free = {}
    for nm, prog in free_jobs():
        val, _ = T.sweep_trace(prog, R)
        free[nm[-1]] = mp.mpf(str(val))
    order, prog = cell_program(name, route, v)
    val, _ = T.sweep_trace(prog, R)
    den = mp.mpf(1)
    for k in order:
        den *= free[k]
    return mp.mpf(str(val)) / den


def main():
    if not os.path.exists(BIN):
        sys.exit(f"build the engine first: {BIN} not found")
    if "--rows-only" in sys.argv:
        # Gates already passed and are recorded in OUT; reuse them, add new rows only.
        with open(OUT) as fh:
            prior = json.load(fh)
        assert all(c.get("pass") for c in prior["checks"].values()), prior["checks"]
        return new_rows(prior["checks"], prior["witness_reproduction"], prior.get("rows", []))
    checks = {}
    r1 = gate_r1()
    checks["R1_exact_q3/2_1024bits"] = r1
    log(f"R1 {r1}")
    assert r1["pass"], r1

    wrows = witness_rows()
    names = []
    for r in wrows:
        if r["nucleus"] not in names:
            names.append(r["nucleus"])
    if "--quick" in sys.argv:
        names = [n for n in names if sum(NUCLEI[n]) <= 10]
    got = rows_for(names)
    worst_r2, worst_r3, r2_rows = mp.inf, mp.inf, []
    for r in wrows:
        if r["nucleus"] not in names:
            continue
        key = (r["nucleus"], r["route"], r["variant"])
        per = got[key]
        d2 = abs(per[256][0] - mp.mpf(r["ratio_atom_over_free"]))
        d3 = rel_digits(per[256][0], per[512][0])
        worst_r3 = min(worst_r3, d3)
        extra = {}
        rad = witness_radius(r)
        if rad > mp.mpf("1e-39"):
            # Amendment A1: the witness row itself carries fewer than 39 digits.
            s_ = r["ratio_atom_over_free"]
            tol = rad + mp.mpf(10) ** (-(len(s_.split(".")[1]))) / 2
            py = python_mpfr_ratio(r["nucleus"], r["route"], r["variant"])
            dpy = abs(per[256][0] - py)
            ok = d2 <= tol and dpy <= mp.mpf("1e-39")
            extra = {"witness_limited": True, "witness_radius": mp.nstr(rad, 3), "tolerance": mp.nstr(tol, 3),
                     "abs_diff_vs_python_mpfr256": mp.nstr(dpy, 3), "pass": ok}
            worst_r2 = min(worst_r2, mp.inf if ok else mp.mpf(0))
        else:
            worst_r2 = min(worst_r2, -mp.log10(d2) if d2 else mp.inf)
        r2_rows.append({**extra, "nucleus": r["nucleus"], "route": r["route"], "variant": r["variant"],
                        "witness_seconds": r["seconds"], "witness_prec_bits": r.get("prec_bits", 768),
                        "rust_seconds_256": f'{per[256][1]["secs"]:.2f}',
                        "rust_seconds_512": f'{per[512][1]["secs"]:.2f}',
                        "abs_diff_vs_witness": mp.nstr(d2, 3),
                        "digits_256_vs_512": mp.nstr(d3, 4)})
    checks["R2_witness_rows_1e-39"] = {"rows": len(r2_rows), "min_digits": mp.nstr(worst_r2, 4),
                                       "pass": bool(worst_r2 >= 39)}
    checks["R3_256_vs_512_60digits"] = {"min_digits": mp.nstr(worst_r3, 4), "pass": bool(worst_r3 >= 60)}
    log(f"R2 {checks['R2_witness_rows_1e-39']}")
    log(f"R3 {checks['R3_256_vs_512_60digits']}")
    write(checks, r2_rows, [])
    assert checks["R2_witness_rows_1e-39"]["pass"] and checks["R3_256_vs_512_60digits"]["pass"], checks
    if "--gates-only" in sys.argv or "--quick" in sys.argv:
        return
    new_rows(checks, r2_rows, [])


def new_rows(checks, r2_rows, rows):
    new = sys.argv[sys.argv.index("--new") + 1].split(",") if "--new" in sys.argv else ["13C", "14C"]
    if "--with-14n" in sys.argv and "14N" not in new:
        new.append("14N")
    from codata_constants import _ame_binding_mev  # comparison only
    E0 = mp.mpf(E0_STR)
    done = {(r["nucleus"], r["route"], r["variant"]) for r in rows}
    for name in new:
        Z, N = NUCLEI[name]
        for route, v in (("gg chain", "-"), ("sequential capture", "over"), ("sequential capture", "under")):
            if (name, route, v) in done:
                log(f"{name} {route} {v}: already in the witness, skipped (resume)")
                continue
            per = rows_for([name], cells=[(route, v)])[(name, route, v)]
            ratio = per[512][0]
            rows.append({"nucleus": name, "Z": Z, "N": N, "order": "p" * Z + "n" * N, "route": route,
                         "variant": v, "sweep": "lazy_c" if LAZY_C else "all c open at start",
                         "ratio_atom_over_free": mp.nstr(ratio, 60),
                         "digits_256_vs_512": mp.nstr(rel_digits(per[256][0], ratio), 4),
                         "B_log_keV": mp.nstr(E0 * 1000 * (-mp.log(ratio)), 30),
                         "B_diff_over_trfree_keV": mp.nstr(E0 * 1000 * (1 - ratio), 30),
                         "peak_width": per[512][1]["peak_width"], "peak_dim": per[512][1]["peak_dim"],
                         "letters": per[512][1]["steps"],
                         "seconds_256": f'{per[256][1]["secs"]:.1f}',
                         "seconds_512": f'{per[512][1]["secs"]:.1f}',
                         "peak_rss_gb": round(max(per[256][2], per[512][2]), 2),
                         "AME_keV_comparison_only": mp.nstr(_ame_binding_mev(Z, Z + N) * 1000, 12)})
            log(f"{name} {route} {v}: B_log {rows[-1]['B_log_keV'][:14]} keV")
            write(checks, r2_rows, rows)     # after every cell, so an interrupted run resumes here
    log("done")


def write(checks, r2_rows, rows):
    out = {"q0Anchor": "proton",
           "q0AnchorReason": "MPFR at 256 and 512 bits around the 50-digit proton pin; the two must agree to 60 digits (R3)",
           "bean": "qou-sv7h", "issue": 10968,
           "engine": "hecke_engine::tl_sweep_mpfr (CLI tl-sweep-mpfr), programs from hecke_tl.atom_program",
           "rulings": ["γγ bond: photon vertex σ_iσ_{i+1}⁻¹, right-hand closure (owner-rulings 2026-11-22)",
                       "convention D: z = q³/(q²+1)",
                       "log law B = E₀·ln(tr_free/tr_atom) (owner-rulings 2026-11-25)"],
           "notChosen": ["nucleon order Z p then N n is the production order, not derived (owner-rulings 2026-11-21)",
                         "routes and variants are all reported; none is selected"],
           "E0_MeV": E0_STR, "checks": checks, "witness_reproduction": r2_rows, "rows": rows,
           "note": "PROBE, adopts nothing. AME values are comparison fields only. Values are MPFR, "
                   "not certified balls; accuracy is the 256-vs-512-bit agreement plus the R1/R2 gates."}
    with open(OUT, "w") as fh:
        json.dump(out, fh, indent=1, ensure_ascii=False, default=_refuse)


if __name__ == "__main__":
    main()
