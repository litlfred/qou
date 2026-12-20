#!/usr/bin/env python3
"""H2+ alpha^2 (Breit-Pauli) correction to the 1s sigma_g curve and the rovibrational levels.

Preregistration (committed first): docs/audits/diatomic/2026-12-15-h2plus-relativistic-preregistration.md
Issue 14736. Exploratory (mpmath; quadrature of a log-singular 1D integral; DVR as before).

  E_rel(R) = alpha^2 [ -<p^4>/8 + (pi/2)(<delta(r1)> + <delta(r2)>) ],  <p^4> = 4 <(E_el - V)^2>.
psi = sum c_ij xi^i eta^(2j) e^{-a xi} is the Rayleigh-Ritz state of the earlier steps.
<V> and the norm are exact polynomial-exponential moments. <V^2> carries 1/(xi^2 - eta^2), which is
integrated over eta in closed form (a log), leaving one 1D integral with an integrable log singularity.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction as F
from multiprocessing import Pool
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
from certified_ritz import matrices, xi_moment, eta_moment  # noqa: E402
import h2plus_adiabatic_probe as AD  # noqa: E402
import h2plus_adiabatic_levels as AL  # noqa: E402
import h2plus_nonadiabatic_probe as NA  # noqa: E402
import h2plus_bo_probe as BO  # noqa: E402

I_, J_ = 9, 4
CACHE = HERE / "h2plus-relativistic-nodes.json"
ALPHA = mp.mpf(BO.INP["alpha_codata_2022"]["value"])


def q(x):
    return mp.mpf(x.numerator) / x.denominator


def rel_values(R):
    """Return E_el, <V>, <V^2>, total nuclear density, E_rel/alpha^2 at R (all in E_h, a0)."""
    mp.mp.dps = 40
    R = F(R)
    a = AD.exponent(R)
    H, S = matrices(R, a, I_, J_)
    E, c, idx, _ = NA._ritz(R, a, H, S)
    Rm, am = q(R), q(a)
    psi = NA.psi_poly(c, idx)
    P2 = NA.pmul(psi, psi)                                   # psi^2 / e^{-2 a xi}
    mom = NA.Mom(a)
    vol = 2 * mp.pi * Rm ** 3 / 8                            # dV = vol (xi^2-eta^2) dxi deta dphi/(2pi)
    norm = vol * mom.ii(NA.pmul(P2, NA.W_))                  # all integrals carry the common e^{-2a}
    V1 = -2 * mp.pi * Rm ** 2 / 2 * mom.ii(NA.pmul(P2, {(1, 0): 1})) / norm
    # <V^2>: V^2 dV = 2 pi (R^3/8) 16 xi^2 / (R^2 (xi^2 - eta^2)) dxi deta
    by_k = {}
    for (p, r), cc in P2.items():
        by_k.setdefault(r // 2, {})[p] = by_k.get(r // 2, {}).get(p, 0) + cc

    def G(k, x):                                             # int_{-1}^{1} eta^{2k} / (x^2 - eta^2) d eta
        L = mp.log((x + 1) / (x - 1)) / x
        return x ** (2 * k) * L - sum(x ** (2 * (k - 1 - m)) * mp.mpf(2) / (2 * m + 1) for m in range(k))

    def integrand(x):
        if x == 1:
            return mp.mpf(0) if False else mp.inf
        s = sum(sum(cc * x ** p for p, cc in polys.items()) * G(k, x) for k, polys in by_k.items())
        return x ** 2 * mp.exp(-2 * am * (x - 1)) * s

    span = 30 / am
    I2 = mp.quad(integrand, [1, 1 + mp.mpf(1) / 100, 1 + mp.mpf(1) / 10, 2, 1 + span / 3, 1 + span, mp.inf])
    V2 = 2 * mp.pi * Rm * 2 * I2 / norm                      # 2 pi (R^3/8)(16/R^2) = 4 pi R
    psi_nuc = sum(c[n] for n in range(len(idx)))             # psi(xi=1, eta=+-1) / e^{-a}
    rho = psi_nuc ** 2 / norm                                # e^{-2a} cancels with the moments' convention
    p4 = 4 * (E ** 2 - 2 * E * V1 + V2)
    erel = -p4 / 8 + mp.pi / 2 * 2 * rho
    return {"R": f"{R.numerator}/{R.denominator}", "E_el": mp.nstr(E, 18), "V": mp.nstr(V1, 18),
            "V2": mp.nstr(V2, 18), "rho_nuc_each": mp.nstr(rho, 18), "Erel_over_alpha2": mp.nstr(erel, 18)}


def table(workers):
    have = json.loads(CACHE.read_text()) if CACHE.exists() else {}
    todo = [R for R in AL.nodes() if f"{R.numerator}/{R.denominator}" not in have]
    if todo:
        with Pool(workers) as pool:
            for r in pool.imap_unordered(rel_values, todo):
                have[r["R"]] = r
                CACHE.write_text(json.dumps(have, indent=1) + "\n")
    return have


def main(workers=3):
    t0 = time.time()
    if "--check" in sys.argv:
        for R in (F(2), F(10), F(1)):
            print(rel_values(R))
        return
    rel = table(workers)
    mp.mp.dps = 30
    erel = AL.interpolator(sorted((q(F(k)), mp.mpf(v["Erel_over_alpha2"]) * ALPHA ** 2) for k, v in rel.items()))
    na = NA.table(workers)
    rows = sorted((q(F(k)), mp.mpf(v["W_par"]), mp.mpf(v["W_perp_over_R2"])) for k, v in na.items())
    wpar = AL.interpolator([(x, y) for x, y, _ in rows])
    wperp = AL.interpolator([(x, z) for x, _, z in rows])
    ead = AL.interpolator(AL.ead_table(workers))
    h = mp.mpf("0.04")
    lv, grid = NA.levels_with_vectors(lambda g: [u + ead(R) for u, R in zip(BO.curve(g), g)],
                                      mp.mpf("0.7"), mp.mpf("6.5"), h, (0, 1, 2), 3)
    n, mu = len(grid), BO.MU
    er = [erel(R) for R in grid]

    def na_shift(N, vec):
        d = [sum(((-1) ** (i - j) / ((i - j) * h)) * vec[j] for j in range(n) if j != i) for i in range(n)]
        return sum(-wpar(grid[i]) / mu ** 2 * d[i] ** 2 - wperp(grid[i]) / mu ** 2 * N * (N + 1) / grid[i] ** 2 * vec[i] ** 2
                   for i in range(n))

    def rel_shift(vec):
        return sum(er[i] * vec[i] ** 2 for i in range(n))

    E0 = {(N, v): lv[N][v][0] + na_shift(N, lv[N][v][1]) for N in lv for v in range(len(lv[N]))}
    dR = {(N, v): rel_shift(lv[N][v][1]) for N in lv for v in range(len(lv[N]))}
    CM = BO.CM
    lim0 = mp.mpf(-1) / 2 + 1 / (4 * mu)
    limR = lim0 - ALPHA ** 2 / 8

    def obs(E, lim):
        return {"D0": (lim - E[(0, 0)]) * CM, "dG12": (E[(0, 1)] - E[(0, 0)]) * CM,
                "G2mG0": (E[(0, 2)] - E[(0, 0)]) * CM, "N1": (E[(1, 0)] - E[(0, 0)]) * CM,
                "N2": (E[(2, 0)] - E[(0, 0)]) * CM}
    before = obs(E0, lim0)
    after = obs({k: E0[k] + dR[k] for k in E0}, limR)
    meas = mp.mpf(BO.INP.get("measured_fundamental_cm", {}).get("value", "2191.126614")) \
        if isinstance(BO.INP.get("measured_fundamental_cm"), dict) else mp.mpf("2191.126614")
    r10 = rel_values(F(10))
    mp.mp.dps = 30
    e10 = mp.mpf(r10["Erel_over_alpha2"])
    R1ok = all(erel(q(F(k))) < 0 for k in rel if F(1) <= F(k) <= F(5))
    shift_dG = after["dG12"] - before["dG12"]
    checks = [("R0_Erel10_within_5pct_of_minus_alpha2_over_8", abs(e10 * 8 + 1) < mp.mpf("0.05")),
              ("R1_Erel_negative_on_1_5", R1ok),
              ("R2_rel_shift_dG_below_0.1", abs(shift_dG) < mp.mpf("0.1")),
              ("R3_dG_vs_measured_below_0.02", abs(after["dG12"] - meas) < mp.mpf("0.02"))]
    s = lambda x, d=12: mp.nstr(x, d)
    out = {"computation": "h2plus-relativistic", "issue": 14736,
           "alpha": "CODATA 2022 7.2973525643e-3 (measured input, labelled)",
           "at_2": rel.get("2/1") or rel_values(F(2)), "at_10": r10,
           "before_rel_cm": {k: s(v) for k, v in before.items()},
           "after_rel_cm": {k: s(v) for k, v in after.items()},
           "rel_shift_cm": {k: s(after[k] - before[k], 6) for k in after},
           "dG_measured_cm": "2191.126614(17)", "dG_residual_vs_measured_cm": s(after["dG12"] - meas, 5),
           "neglected": "QED (alpha^3), relativistic recoil (alpha^2 m_e/M), second-order nonadiabatic potential",
           "assertions": [{"name": a, "passed": bool(ok)} for a, ok in checks],
           "durationMs": int(1000 * (time.time() - t0))}
    out["allPassed"] = all(x["passed"] for x in out["assertions"])
    (HERE / "h2plus-relativistic.witness.json").write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
