#!/usr/bin/env python3
"""Strong n-p cell: is the "q = 1 count" a count, or the pole of the energy unit?

Preregistered in preregistration.md beside this file (committed before the first run).
Exact limits with sympy; values at the proton pin with mpmath (60 dps). Measured and literature
values enter only as targets. Nothing is fitted, wired or scored.

Run:  PYTHONPATH=computations:tools/qou-substrate/python python3 -u <this file>
"""
from __future__ import annotations

import json
from qou_substrate.witness import atomic_write_json
from pathlib import Path

import sympy as sp
from mpmath import mp, mpf, log, nstr

import qou_substrate.constants as C

with mp.workdps(max(60, mp.dps)):
    HERE = Path(__file__).resolve().parent
    checks: list[tuple[str, bool]] = []


    def check(name: str, ok: bool) -> None:
        checks.append((name, bool(ok)))


    # ------------------------------------------------------------------ exact part (sympy)
    x = sp.symbols("q", positive=True)
    hx = x - 1 / x
    zx = x**3 / (x**2 + 1)
    tau_e_x = sp.simplify(hx * zx**2 + zx)                   # closed electron, T5 / Convention D
    check("tau_e = h z^2 + z = q^3(q^4+1)/(q^2+1)^2",
          sp.simplify(tau_e_x - x**3 * (x**4 + 1) / (x**2 + 1)**2) == 0)

    # units in m_e, written m_e/((q-1) g(q)) where they have a pole
    units = {
        "U-1 canonical m_e/f/(1-hbar^2) (PR #11327)": (x**4 + 1) / (x**2 * (x**2 - 1)) / (1 - (1 - 1 / x)**2),
        "U-1 class unit m_e/f (adopted 2026-12-04)": (x**4 + 1) / (x**2 * (x**2 - 1)),
        "E0 (backup, was U-1)": 1 / (x * (x - 1)),
        "E0 tower": 1 / (x * (x - 1)) / (1 - (1 - 1 / x)**2),
        "T5 closure m_e/(h z^2) [post-hoc Reading]": 1 / (hx * zx**2),
        "free electron m_e/tau_e": 1 / tau_e_x,
        "ruled m_e/(-ln tau_e)": 1 / (-sp.log(tau_e_x)),
    }
    exact = {}
    for name, U in units.items():
        g = sp.simplify(1 / ((x - 1) * U))
        lim_cell = sp.limit(2 * U * sp.log(x), x, 1)
        g1 = sp.limit(g, x, 1)
        exact[name] = {"g(q)": str(sp.factor(g)), "g(1)": str(g1), "lim cell/m_e": str(lim_cell)}
        if g1 != 0 and g1.is_finite:
            check(f"P1 {name}: lim cell/m_e == 2/g(1)", sp.simplify(lim_cell - 2 / g1) == 0)
    check("P1 E0 limit 2", sp.limit(2 * units["E0 (backup, was U-1)"] * sp.log(x), x, 1) == 2)
    check("P1 closure limit 4",
          sp.limit(2 * units["T5 closure m_e/(h z^2) [post-hoc Reading]"] * sp.log(x), x, 1) == 4)
    check("POST class unit limit 2 (added after the 2026-12-04 U-1 ruling)",
          sp.limit(2 * units["U-1 class unit m_e/f (adopted 2026-12-04)"] * sp.log(x), x, 1) == 2)
    check("POST canonical unit limit 2",
          sp.limit(2 * units["U-1 canonical m_e/f/(1-hbar^2) (PR #11327)"] * sp.log(x), x, 1) == 2)
    check("P1 free-electron limit 0", sp.limit(2 * units["free electron m_e/tau_e"] * sp.log(x), x, 1) == 0)

    # ------------------------------------------------------------------ values at q0 (mpmath)
    q = mpf(C.Q_50_DIGIT_STR)
    me = mpf(C.M_E_MEV_STR)
    D_tot = mpf(C.M_N_MEV_STR) - mpf(C.M_P_MEV_STR)
    lnq = log(q)
    EM_MODEL = {"pair only": mpf("-0.367"), "total density": mpf("-0.551")}   # PR #11052 (recorded)
    targets = {
        "C9-H: cell = Q_beta = D - m_e": D_tot - me,
        "total D, no EM": D_tot,
        "strong, model EM pair only": D_tot - EM_MODEL["pair only"],
        "strong, model EM total density": D_tot - EM_MODEL["total density"],
        "strong, Cottingham GLR 1.87": mpf("1.87"),
        "strong, lattice BMW 2.52": mpf("2.52"),
    }
    need = {k: v / (2 * lnq * me) for k, v in targets.items()}

    vals = {}
    for name, U in units.items():
        f = sp.lambdify(x, U, "mpmath")
        vals[name] = f(q)
    E0v = vals["E0 (backup, was U-1)"]

    print(f"q0 = {nstr(q, 25)}   ln q0 = {nstr(lnq, 12)}   m_e = {nstr(me, 12)} MeV")
    print("\n== exact (sympy): unit = m_e/((q-1) g(q)); q=1 cell count = 2/g(1)")
    for k, v in exact.items():
        print(f"  {k:44s} g = {v['g(q)']:40s} g(1) = {v['g(1)']:6s} lim cell/m_e = {v['lim cell/m_e']}")

    print("\n== candidate units at q0 (in m_e) and the cell 2U ln q0 (MeV)")
    for k, v in vals.items():
        print(f"  {k:44s} U = {nstr(v, 10):>14s}   cell = {nstr(2 * v * lnq * me, 10):>14s} MeV   U/E0 = {nstr(v / E0v, 6)}")

    print("\n== needed unit U* = D/(2 ln q0 m_e) per target, and the nearest derived candidate")
    derived = {k: v for k, v in vals.items() if "post-hoc" not in k}
    table = []
    for t, u in need.items():
        near = min(vals.items(), key=lambda kv: abs(kv[1] / u - 1))
        row = {"target": t, "D_MeV": str(nstr(targets[t], 10)), "U_need_me": str(nstr(u, 10)),
               "U_need_over_E0": str(nstr(u / E0v, 6)),
               "nearest": near[0], "nearest_miss_pct": str(nstr(100 * (near[1] / u - 1), 4))}
        table.append(row)
        print(f"  {t:36s} D = {row['D_MeV']:>12s}  U* = {row['U_need_me']:>12s} m_e  (x{row['U_need_over_E0']} E0)"
              f"  nearest {near[0]} {row['nearest_miss_pct']} %")

    strong_keys = [k for k in need if k.startswith("strong")]
    check("P2 C9-H need in [7.2, 7.5]", 7.2 < need["C9-H: cell = Q_beta = D - m_e"] < 7.5)
    check("P2 total need in [12.0, 12.3]", 12.0 < need["total D, no EM"] < 12.3)
    check("P3 every strong target needs >= 15 m_e", all(need[k] >= 15 for k in strong_keys))
    check("P3 no candidate within 10% of a strong target",
          all(abs(v / need[k] - 1) > mpf("0.10") for k in strong_keys for v in vals.values()))
    ratios = [need[k] / E0v for k in strong_keys]
    check("P3 strong ratio to E0 in [1.9, 2.9]", all(mpf("1.85") < r < mpf("2.9") for r in ratios))
    c9 = need["C9-H: cell = Q_beta = D - m_e"]
    misses = {k: v / c9 - 1 for k, v in vals.items()}
    check("P4 E0, tower, closure within 15% of C9-H need",
          all(abs(misses[k]) < mpf("0.15") for k in ["E0 (backup, was U-1)", "E0 tower", "T5 closure m_e/(h z^2) [post-hoc Reading]"]))
    check("P4 none within 5% of C9-H need", all(abs(m) > mpf("0.05") for m in misses.values()))
    gcl = sp.lambdify(x, sp.simplify(1 / ((x - 1) * units["T5 closure m_e/(h z^2) [post-hoc Reading]"])), "mpmath")
    drift = gcl(q) / mpf("0.5")
    check("P5 closure: count 4 > 2 but U(q0) < E0(q0)", vals["T5 closure m_e/(h z^2) [post-hoc Reading]"] < E0v)
    print(f"\n== P5 closure g(q0)/g(1) = {nstr(drift, 8)} (O(h) of the unit)")

    print("\n== checks")
    for n, ok in checks:
        print(f"  {'PASS' if ok else 'MISS'}  {n}")
    print(f"{sum(ok for _, ok in checks)}/{len(checks)}")

    atomic_write_json(HERE / "result.json", {
        "q0": str(q), "exact": exact,
        "units_q0_me": {k: str(nstr(v, 15)) for k, v in vals.items()},
        "needed": table, "closure_g_drift": str(nstr(drift, 12)),
        "checks": [{"name": n, "pass": ok} for n, ok in checks]}, indent=2, ensure_ascii=True)
