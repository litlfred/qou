#!/usr/bin/env python3
"""km42: do the brane-tower terms T2/T3 still diverge under -Li_2^q?

Measure only (owner card 2026-12-31, "A Measure only"). Nothing is wired; the
gate "do not wire the Phi_q T2/T3 into the solver" (bean `adhb`) stays.
Preregistration: docs/audits/2026-12-31-km42-t2t3-li2q-convergence.md §1,
committed before this file was run.

Definitions (knot-mass-formula-unified.md:9-11 after PR #21133):

    T2 = sum_i K(|V_i|),   T3 = z^2 sum_{i<j} K(|V_i V_j|),   z = q^3/(q^2+1)

with the kernel K either the old Phi_q(x) = prod_{k>=1} (1 - q^-k x)^-1 or the
current -Li_2^q(-x), Li_2^q(x) = sum_{n>=1} x^n / (n [n]_q), [n]_q symmetric.
-Li_2^q(-x) is evaluated by the proved log-product identity
(prop:symmetric-dilogarithm-log-product):

    -Li_2^q(-x) = (q - q^-1) sum_{m>=0} log(1 + x q^{-1-2m}),

real and finite for every x > 0, and cross-checked against the series where
x < q. T1 = |tr_M(W)| from the interleaved-block factorisation. Hecke units;
no MeV (no canonical E_0 for this tower).

Exact / mpmath only, 80 dps, no float anywhere.
"""
from __future__ import annotations

import os

# mass_at_3A_proper reads this at import time: build seminormal data at mpf.
os.environ.setdefault("QOU_H3A_MPF", "1")

import sys as _sys  # noqa: E402
from itertools import combinations  # noqa: E402
from pathlib import Path as _Path  # noqa: E402

_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps, fmt  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

DPS = 80
set_compute_dps(DPS)

from q_parameter import Q_MP  # noqa: E402

Q = mp.mpf(Q_MP)
QI = 1 / Q
H = Q - QI
Z_D = Q ** 3 / (Q ** 2 + 1)
TINY = mp.mpf(10) ** (-(mp.mp.dps + 5))

NUCLEI = [("p", 1, 0), ("n", 0, 1), ("2H", 1, 1), ("3H", 1, 2),
          ("3He", 2, 1), ("4He", 2, 2)]


# ── kernels ──────────────────────────────────────────────────────────────

def phi_q(x, max_terms=None):
    """Phi_q(x) = prod_{k>=1} (1 - q^-k x)^-1; optional truncation at max_terms."""
    prod = mp.mpf(1)
    qk = QI
    k = 0
    while True:
        k += 1
        term = qk * x
        fac = 1 - term
        if abs(fac) < TINY:
            return mp.inf
        prod /= fac
        if max_terms is not None and k >= max_terms:
            return prod
        if max_terms is None and abs(term) < TINY:
            return prod
        qk *= QI


def neg_li2q_neg(x, max_terms=None):
    """-Li_2^q(-x) = h * sum_{m>=0} log(1 + x q^{-1-2m}), x >= 0."""
    s = mp.mpf(0)
    qp = QI
    step = QI * QI
    m = 0
    while True:
        t = qp * x
        s += mp.log1p(t)
        m += 1
        if max_terms is not None and m >= max_terms:
            return H * s
        if max_terms is None and t < TINY:
            return H * s
        qp *= step


def qint(n):
    return (Q ** n - QI ** n) / H


def li2q_series_partial(arg, N):
    """Partial sum sum_{n<=N} arg^n / (n [n]_q) of the defining series."""
    s = mp.mpf(0)
    p = mp.mpf(1)
    for n in range(1, N + 1):
        p *= arg
        s += p / (n * qint(n))
    return s


def li2q_plus(x):
    """Li_2^q(+x) as compute_t2_t3_from_vols evaluates it: pole at x = q."""
    if x >= Q:
        return mp.inf
    return _li2q_plus_product(x)


def _li2q_plus_product(x):
    # Li_2^q(x) = -h sum_m log(1 - x q^{-1-2m}), valid for 0 <= x < q.
    s = mp.mpf(0)
    qp = QI
    step = QI * QI
    while True:
        t = qp * x
        s += mp.log1p(-t)
        if t < TINY:
            return -H * s
        qp *= step


# ── volume sources (existing producers, read-only) ───────────────────────

def volumes(source, Z, N):
    try:
        return _volumes(source, Z, N)
    finally:
        mp.mp.dps = DPS  # callees call set_compute_dps(), which resets to 70


def _volumes(source, Z, N):
    from mass_at_3A_proper import per_generator_V_hat_3A
    if source == "V_G":
        v = per_generator_V_hat_3A(Z, N, q=Q_MP, mode="per_generator_grouped")
        return [abs(mp.mpf(e["full"] if isinstance(e, dict) else e)) for e in v]
    if source == "V_I":
        v = per_generator_V_hat_3A(Z, N, q=Q_MP, mode="interleaved_blocks")
        return [abs(mp.mpf(e["full"])) for e in v]
    if source == "V_P":
        from terms_2_3_atom_per_gen_mpfr_50dps import atom_per_generator_volumes_mpfr
        v = atom_per_generator_volumes_mpfr(Z, N, include_inter=(Z + N > 1),
                                            pin="experimental")
        return [abs(mp.mpf(e["full"])) for e in v]
    raise ValueError(source)


def t1(Z, N):
    from mass_at_3A_proper import interleaved_block_V_hat_3A
    d = interleaved_block_V_hat_3A(Z, N, q=Q_MP, include_inter=(Z + N > 1))
    mp.mp.dps = DPS
    return abs(mp.mpf(d["total_trace"]))


def tower(xs, K):
    t2 = sum((K(x) for x in xs), mp.mpf(0))
    t3 = Z_D ** 2 * sum((K(a * b) for a, b in combinations(xs, 2)), mp.mpf(0))
    return t2, t3


KERNELS = {"Phi_q": phi_q, "negLi2q_neg": neg_li2q_neg, "Li2q_plus": li2q_plus}
SOURCES = ["V_G", "V_I", "V_P"]


def finite(v):
    return v not in (mp.inf, -mp.inf) and not mp.isnan(v)


def main():
    print(f"q0 = {mp.nstr(Q, 20)}  z_D = {mp.nstr(Z_D, 20)}  dps = {mp.mp.dps}",
          flush=True)

    # Cross-checks of the two kernel implementations.
    from mass_endomorphism import Phi_q_mp
    from _li_2_q_util import li_2_q
    checks = []
    for xs in ("0.3", "0.7933", "0.99", "1.05"):
        x = mp.mpf(xs)
        series = -li2q_series_partial(-x, 4000)
        prodv = neg_li2q_neg(x)
        util = -li_2_q(-x, Q, QI)
        checks.append({"x": xs, "series_minus_product": fmt(series - prodv),
                       "util_minus_product": fmt(util - prodv)})
    for xs in ("0.5", "0.99", "1.2824"):
        x = mp.mpf(xs)
        with mp.workdps(mp.mp.dps):
            ref = Phi_q_mp(x, max_k=20000)
        checks.append({"x": xs, "PhiQ_ref_minus_own": fmt(ref - phi_q(x))
                       if finite(ref) else "inf"})
    print("kernel cross-checks:", checks, flush=True)

    # Lipschitz constant of -Li2q(-x) at x = 0 (should be exactly 1).
    lip0 = H * QI / (1 - QI * QI)

    rows = {}
    for src in SOURCES:
        rows[src] = {}
        for lab, Z, N in NUCLEI:
            xs = volumes(src, Z, N)
            T1 = t1(Z, N)
            r = {"Z": Z, "N": N, "n_slots": len(xs),
                 "abs_V": [fmt(x) for x in xs],
                 "max_abs_V": fmt(max(xs)), "n_slots_ge_q0": sum(1 for x in xs if x >= Q),
                 "max_pair_arg": fmt(max((a * b for a, b in combinations(xs, 2)),
                                         default=mp.mpf(0))),
                 "T1": fmt(T1)}
            for kn, K in KERNELS.items():
                t2, t3 = tower(xs, K)
                ok = finite(t2) and finite(t3)
                r[kn] = {"T2": fmt(t2) if ok else str(t2), "T3": fmt(t3) if ok else str(t3),
                         "R_over_T1": fmt((abs(t2) + abs(t3)) / T1) if ok else "inf"}
                r[kn]["_mp"] = (t2, t3)
            r["_xs"] = xs
            r["_T1"] = T1
            rows[src][lab] = r
            print(f"[{src}] {lab:>3}: T1={mp.nstr(T1, 12)}  "
                  f"Phi: T2={mp.nstr(r['Phi_q']['_mp'][0], 8)} T3={mp.nstr(r['Phi_q']['_mp'][1], 8)}  "
                  f"-Li2q: T2={mp.nstr(r['negLi2q_neg']['_mp'][0], 12)} "
                  f"T3={mp.nstr(r['negLi2q_neg']['_mp'][1], 12)}", flush=True)

    # C2 mirror amplification (3He vs 3H, slots aligned by index).
    mirror = {}
    for src in SOURCES:
        a = rows[src]["3H"]
        b = rows[src]["3He"]
        xa, xb = a["_xs"], b["_xs"]
        assert len(xa) == len(xb)
        dx = sum((abs(u - v) for u, v in zip(xa, xb)), mp.mpf(0))
        pa = [u * w for u, w in combinations(xa, 2)]
        pb = [u * w for u, w in combinations(xb, 2)]
        dpair = sum((abs(u - v) for u, v in zip(pa, pb)), mp.mpf(0))
        mirror[src] = {"sum_abs_dV": fmt(dx), "z2_sum_abs_dpair": fmt(Z_D ** 2 * dpair),
                       "dT1_He3_minus_H3": fmt(b["_T1"] - a["_T1"])}
        for kn in KERNELS:
            t2a, t3a = a[kn]["_mp"]
            t2b, t3b = b[kn]["_mp"]
            if not all(finite(v) for v in (t2a, t3a, t2b, t3b)):
                mirror[src][kn] = "non-finite"
                continue
            d2 = t2b - t2a
            d23 = (t2b + t3b) - (t2a + t3a)
            mirror[src][kn] = {
                "dT2_He3_minus_H3": fmt(d2),
                "dT23_He3_minus_H3": fmt(d23),
                "amp2": fmt(abs(d2) / dx) if dx else "0/0",
                "amp23": fmt(abs(d23) / (dx + Z_D ** 2 * dpair)) if dx else "0/0",
            }
        print(f"[{src}] mirror: {mirror[src]}", flush=True)

    # C3 truncation order, on every distinct argument the T2/T3 sums use.
    Ns = [10, 20, 40, 80, 160, 320]
    Ms = [5, 10, 20, 40, 80, 160]
    args = {}
    for src in SOURCES:
        for lab, *_ in NUCLEI:
            xs = rows[src][lab]["_xs"]
            for x in xs:
                args[mp.nstr(x, 12)] = x
        # largest pair argument per source
        allp = [u * w for lab, *_ in NUCLEI
                for u, w in combinations(rows[src][lab]["_xs"], 2)]
        if allp:
            m = max(allp)
            args[mp.nstr(m, 12)] = m
    args_ge_q = {}
    for src in SOURCES:
        sl = set(); pr = set()
        for lab, *_ in NUCLEI:
            xs = rows[src][lab]["_xs"]
            sl |= {mp.nstr(x, 12) for x in xs if x >= Q}
            pr |= {mp.nstr(u * w, 12) for u, w in combinations(xs, 2) if u * w >= Q}
        args_ge_q[src] = {"T2_slot_args_ge_q0": sorted(sl), "T3_pair_args_ge_q0": sorted(pr)}
    print("args >= q0:", args_ge_q, flush=True)
    trunc = []
    any_series_divergent = False
    for key in sorted(args, key=lambda k: args[k]):
        x = args[key]
        exact = neg_li2q_neg(x)
        ser = [-li2q_series_partial(-x, N) for N in Ns]
        ser_err = [abs(s - exact) for s in ser]
        # Converged = error at the arithmetic floor, or still strictly falling.
        # (A strict-decrease test alone misreads an error already at the floor
        # as non-convergence; fixed after the first run, see the audit doc.)
        floor = mp.mpf(10) ** (-(mp.mp.dps - 10))
        converges = bool(ser_err[-1] < floor or (ser_err[-1] < ser_err[-2] < ser_err[-3]))
        if not converges:
            any_series_divergent = True
        lprod = [abs(neg_li2q_neg(x, M) - exact) for M in Ms]
        pexact = phi_q(x)
        pprod = ([abs(phi_q(x, M) / pexact - 1) for M in Ms]
                 if finite(pexact) else ["pole"] * len(Ms))
        trunc.append({
            "x": fmt(x), "x_over_q0": fmt(x / Q),
            "negLi2q_neg": fmt(exact), "Phi_q": fmt(pexact) if finite(pexact) else "inf",
            "series_abs_err_at_N": {str(N): fmt(e) for N, e in zip(Ns, ser_err)},
            "series_converges": bool(converges),
            "logproduct_abs_err_at_M": {str(M): fmt(e) for M, e in zip(Ms, lprod)},
            "phi_product_rel_err_at_M": {str(M): (fmt(e) if not isinstance(e, str) else e)
                                         for M, e in zip(Ms, pprod)},
        })
        print(f"  x={mp.nstr(x, 10)} x/q={mp.nstr(x / Q, 6)} series_conv={converges} "
              f"series_err(N=320)={mp.nstr(ser_err[-1], 4)} "
              f"logprod_err(M=160)={mp.nstr(lprod[-1], 4)}", flush=True)

    # Verdict per the preregistered criteria.
    def max_R(kn):
        vals = []
        for src in SOURCES:
            for lab, *_ in NUCLEI:
                t2, t3 = rows[src][lab][kn]["_mp"]
                if not (finite(t2) and finite(t3)):
                    return mp.inf
                vals.append((abs(t2) + abs(t3)) / rows[src][lab]["_T1"])
        return max(vals)

    def max_amp(kn):
        vals = []
        for src in SOURCES:
            m = mirror[src][kn]
            if m == "non-finite":
                return mp.inf
            vals += [mp.mpf(m["amp2"]), mp.mpf(m["amp23"])]
        return max(vals)

    summary = {}
    for kn in KERNELS:
        R = max_R(kn)
        A = max_amp(kn)
        summary[kn] = {"max_R_over_T1": fmt(R) if finite(R) else "inf",
                       "max_mirror_amp": fmt(A) if finite(A) else "inf",
                       "C1_pass": bool(finite(R) and R <= 1000),
                       "C2_pass": bool(finite(A) and A <= 10)}
    L = summary["negLi2q_neg"]
    if L["C1_pass"] and L["C2_pass"]:
        verdict = ("bounded only via continuation" if any_series_divergent
                   else "bounded")
    else:
        verdict = "still divergent"
    P = summary["Phi_q"]
    print("summary:", summary, flush=True)
    print("verdict (-Li2q):", verdict, flush=True)

    # Strip helper keys and write the witness.
    for src in SOURCES:
        for lab in rows[src]:
            r = rows[src][lab]
            r.pop("_xs"), r.pop("_T1")
            for kn in KERNELS:
                r[kn].pop("_mp")

    witness = {
        "computation": "km42-t2t3-li2q-convergence",
        "description": ("Measure-only probe (owner card 2026-12-31): brane-tower "
                        "T2/T3 with the old Phi_q kernel and the current "
                        "-Li_2^q(-x) kernel, side by side, on three per-generator "
                        "volume sources at the proton q0. Nothing wired; gate "
                        "`adhb` stays."),
        "preregistration": "docs/audits/2026-12-31-km42-t2t3-li2q-convergence.md §1",
        "parameters": {"q0": fmt(Q), "z_D": fmt(Z_D), "h": fmt(H), "dps": mp.mp.dps,
                       "units": "Hecke units; no MeV (no canonical E0 for this tower)",
                       "lipschitz_negLi2q_at_0": fmt(lip0)},
        "kernel_cross_checks": checks,
        "rows": rows,
        "mirror_He3_minus_H3": mirror,
        "truncation": trunc,
        "args_ge_q0_by_source": args_ge_q,
        "summary": summary,
        "verdict_negLi2q": verdict,
        "verdict_Phi_q": ("still divergent"
                          if not (P["C1_pass"] and P["C2_pass"]) else "bounded"),
        "assertions": [
            {"name": "phi_q_reproduces_divergence", "computed": not P["C1_pass"],
             "expected": True, "passed": not P["C1_pass"],
             "source": "C1 fails for Phi_q on at least one source (control)"},
            {"name": "negLi2q_C1", "computed": L["C1_pass"], "expected": True,
             "passed": L["C1_pass"], "source": "max (|T2|+|T3|)/T1 <= 1e3"},
            {"name": "negLi2q_C2", "computed": L["C2_pass"], "expected": True,
             "passed": L["C2_pass"], "source": "max mirror amplification <= 10"},
        ],
    }
    witness["allPassed"] = all(a["passed"] for a in witness["assertions"])
    out = _Path(__file__).resolve().parent / "km42-t2t3-li2q-convergence.witness.json"
    from witness_base import WitnessBuilder  # noqa: E402
    WitnessBuilder.stamp_staleness_metadata(witness, script_path=__file__, engine="mpmath")
    witness["scriptFile"] = _Path(__file__).name
    atomic_write_json(out, witness, indent=2)
    print(f"wrote {out}")


if __name__ == "__main__":
    main()
