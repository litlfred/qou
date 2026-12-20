#!/usr/bin/env python3
"""H2+ nonadiabatic correction as R-dependent vibrational and rotational masses (second order).

Preregistration (committed first): docs/audits/diatomic/2026-12-15-h2plus-nonadiabatic-preregistration.md
Issue 14736. Exploratory (mpmath linear algebra on exact rational matrices; DVR as before).

  1/(2 mu_par(R)) = 1/(2mu) - W_par/mu^2,   W_par = <d_R psi | (H - E)'^-1 | d_R psi>   (Sigma_g)
  1/(2 mu_perp(R)) = 1/(2mu) - W_perp/(mu^2 R^2), W_perp = <L_x psi | (H - E)^-1 | L_x psi>  (Pi_g)
All matrix elements and right-hand sides are polynomial-exponential integrals (exact rationals up to the
common factor pi e^{-2a}, which cancels); only the eigenvector psi and the solves are numerical.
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
import h2plus_bo_probe as BO  # noqa: E402

I_, J_ = 9, 4          # Sigma_g basis for psi and the vibrational response
IP, JP = 9, 4          # Pi_g basis: eta^(2j+1), j <= JP
DELTA = F(1, 10 ** 4)
CACHE = HERE / "h2plus-nonadiabatic-nodes.json"


def q(x):
    return mp.mpf(x.numerator) / x.denominator


class Mom:
    def __init__(self, a):
        self.a, self.X = a, {}

    def x(self, m):
        if m not in self.X:
            self.X[m] = xi_moment(m, self.a)
        return self.X[m]

    def ii(self, P):
        """int int of sum_{(p,r)} coef xi^p eta^r e^{-2a xi}, divided by e^{-2a}."""
        return sum(c * self.x(p) * eta_moment(r) for (p, r), c in P.items() if c)


def padd(*Ps):
    out = {}
    for P in Ps:
        for k, v in P.items():
            out[k] = out.get(k, 0) + v
    return out


def pmul(P, Q):
    out = {}
    for (a, b), c in P.items():
        for (d, e), g in Q.items():
            out[(a + d, b + e)] = out.get((a + d, b + e), 0) + c * g
    return out


def sc(P, s):
    return {k: v * s for k, v in P.items()}


W_ = {(2, 0): 1, (0, 2): -1}           # xi^2 - eta^2
S2 = {(2, 0): 1, (0, 0): -1, (2, 2): -1, (0, 2): 1}   # (xi^2-1)(1-eta^2)


def dxi(P, a):
    """xi-derivative of e^{-a xi} P, divided by e^{-a xi}."""
    out = {}
    for (p, r), c in P.items():
        if p:
            out[(p - 1, r)] = out.get((p - 1, r), 0) + c * p
        out[(p, r)] = out.get((p, r), 0) - a * c
    return out


def deta(P):
    return {(p, r - 1): c * r for (p, r), c in P.items() if r}


def sigma_state(R, a):
    H, S = matrices(R, a, I_, J_)
    E, c, idx, _ = AD.ritz_state.__wrapped__(R, a) if hasattr(AD.ritz_state, "__wrapped__") else _ritz(R, a, H, S)
    return H, S, E, c


def _ritz(R, a, H, S):
    Hm, Sm = AD.to_mp(H), AD.to_mp(S)
    L = mp.cholesky(Sm)
    Li = mp.inverse(L)
    A = Li * Hm * Li.T
    E, Q = mp.eigsy((A + A.T) / 2)
    k = min(range(len(E)), key=lambda i: E[i])
    c = Li.T * Q[:, k]                       # c^T S c = 1 (primed normalisation)
    idx = [(i, j) for i in range(I_ + 1) for j in range(J_ + 1)]
    if sum(c[n] * mp.mpf(1.5) ** i for n, (i, j) in enumerate(idx)) < 0:
        c = -c
    return E[k], c, idx, None


def psi_poly(c, idx):
    return {(i, 2 * j): c[n] for n, (i, j) in enumerate(idx)}


def W_values(R):
    R = F(R)
    a = AD.exponent(R)
    mom = Mom(a)
    Rm = q(R)
    am = q(a)
    H, S = matrices(R, a, I_, J_)
    E, c, idx, _ = _ritz(R, a, H, S)
    _, cp, _, _ = _ritz(R + DELTA, a, *matrices(R + DELTA, a, I_, J_))
    _, cm, _, _ = _ritz(R - DELTA, a, *matrices(R - DELTA, a, I_, J_))
    dc = (cp - cm) / (2 * q(DELTA))
    psi = psi_poly(c, idx)
    px, pe = dxi(psi, am), deta(psi)
    basis = [{(i, 2 * j): 1} for (i, j) in idx]
    # --- Sigma_g vibrational response: b_k = <phi_k | d_R psi> (primed: true / (pi e^{-2a} kappa))
    Sm = AD.to_mp(S)
    t1 = Sm * dc
    chain = padd(sc(pmul({(3, 0): 1, (1, 0): -1}, px), -1 / Rm), sc(pmul({(0, 1): 1, (0, 3): -1}, pe), -1 / Rm))
    b = mp.matrix(len(idx), 1)
    for k, fk in enumerate(basis):
        b[k] = t1[k] + Rm ** 3 / 4 * mom.ii(pmul(fk, chain))
    A = AD.to_mp(H) - E * Sm
    Sc = Sm * c
    A = A + 10 * (Sc * Sc.T)                   # remove the null direction psi (b is orthogonal to it)
    b = b - Sc * (c.T * b)[0]
    W_par = (b.T * mp.lu_solve(A, b))[0]
    # --- Pi_g rotational response
    pidx = [(i, 2 * j + 1) for i in range(IP + 1) for j in range(JP + 1)]
    n = len(pidx)
    HP = mp.matrix(n, n)
    SP = mp.matrix(n, n)
    bP = mp.matrix(n, 1)
    rhs = padd(pmul({(0, 1): 1}, px), pmul({(1, 0): -1}, pe))      # eta psi_xi - xi psi_eta
    for k, (i, j) in enumerate(pidx):
        fk = {(i, j): 1}
        fkx, fke = dxi(fk, am), deta(fk)
        bP[k] = -Rm ** 3 / 8 * mom.ii(pmul(pmul(S2, fk), rhs))
        for l, (i2, j2) in enumerate(pidx):
            if l < k:
                continue
            fl = {(i2, j2): 1}
            flx, fle = dxi(fl, am), deta(fl)
            Ax = padd(pmul(pmul({(2, 0): 1, (0, 0): -1}, S2), pmul(fkx, flx)),
                      pmul(pmul({(1, 0): 1}, S2), padd(pmul(fk, flx), pmul(fl, fkx))),
                      pmul({(2, 0): 1, (2, 2): -1}, pmul(fk, fl)))
            Ae = padd(pmul(pmul({(0, 0): 1, (0, 2): -1}, S2), pmul(fke, fle)),
                      sc(pmul(pmul({(0, 1): 1}, S2), padd(pmul(fk, fle), pmul(fl, fke))), -1),
                      pmul({(2, 2): 1, (0, 2): -1}, pmul(fk, fl)))
            T = Rm / 4 * mom.ii(padd(Ax, Ae, pmul(W_, pmul(fk, fl))))
            V = -Rm ** 2 / 2 * mom.ii(pmul({(1, 0): 1}, pmul(S2, pmul(fk, fl))))
            Sv = Rm ** 3 / 8 * mom.ii(pmul(W_, pmul(S2, pmul(fk, fl))))
            HP[k, l] = HP[l, k] = T + V
            SP[k, l] = SP[l, k] = Sv
    W_perp = (bP.T * mp.lu_solve(HP - E * SP, bP))[0]
    return {"R": f"{R.numerator}/{R.denominator}", "E_el": mp.nstr(E, 16),
            "W_par": mp.nstr(W_par, 16), "W_perp_over_R2": mp.nstr(W_perp / Rm ** 2, 16)}


def table(workers):
    have = json.loads(CACHE.read_text()) if CACHE.exists() else {}
    todo = [R for R in AL.nodes() if f"{R.numerator}/{R.denominator}" not in have]
    if todo:
        with Pool(workers) as pool:
            for r in pool.imap_unordered(W_values, todo):
                have[r["R"]] = r
                CACHE.write_text(json.dumps(have, indent=1) + "\n")
    return have


def levels_with_vectors(pot, R0, R1, h, Ns, k):
    n = int(mp.nint((R1 - R0) / h)) + 1
    grid = [R0 + i * h for i in range(n)]
    V = pot(grid)
    res = {}
    for N in Ns:
        Hm = mp.matrix(n, n)
        pref = 1 / (2 * BO.MU * h ** 2)
        for i in range(n):
            for j in range(n):
                Hm[i, j] = (pref * mp.pi ** 2 / 3 + V[i] + N * (N + 1) / (2 * BO.MU * grid[i] ** 2)) if i == j \
                    else pref * 2 * (-1) ** (i - j) / mp.mpf(i - j) ** 2
        E, Q = mp.eigsy(Hm)
        order = sorted(range(n), key=lambda i: E[i])[:k]
        res[N] = [(E[i], [Q[r, i] for r in range(n)]) for i in order]
    return res, grid


def main(workers=2):
    t0 = time.time()
    mp.mp.dps = 30
    if "--check" in sys.argv:
        print(W_values(F(10)), W_values(F(2)))
        return
    tab = table(workers)
    rows = sorted((q(F(k)), mp.mpf(v["W_par"]), mp.mpf(v["W_perp_over_R2"])) for k, v in tab.items())
    wpar = AL.interpolator([(x, y) for x, y, _ in rows])
    wperp = AL.interpolator([(x, z) for x, _, z in rows])
    ead = AL.interpolator(AL.ead_table(workers))
    lv, grid = levels_with_vectors(lambda g: [u + ead(R) for u, R in zip(BO.curve(g), g)],
                                   mp.mpf("0.7"), mp.mpf("6.5"), mp.mpf("0.04"), (0, 1, 2), 3)
    h = mp.mpf("0.04")
    n = len(grid)
    mu = BO.MU

    def shift(N, vec):
        d = [sum(((-1) ** (i - j) / ((i - j) * h)) * vec[j] for j in range(n) if j != i) for i in range(n)]
        vib = sum(-wpar(grid[i]) / mu ** 2 * d[i] ** 2 for i in range(n))
        rot = sum(-wperp(grid[i]) / mu ** 2 * N * (N + 1) / grid[i] ** 2 * vec[i] ** 2 for i in range(n))
        return vib + rot

    E = {(N, v): lv[N][v][0] + shift(N, lv[N][v][1]) for N in lv for v in range(len(lv[N]))}
    CM = BO.CM
    lim = mp.mpf(-1) / 2 + 1 / (4 * mu)
    pred = {"D0": (lim - E[(0, 0)]) * CM, "dG12": (E[(0, 1)] - E[(0, 0)]) * CM,
            "G2mG0": (E[(0, 2)] - E[(0, 0)]) * CM, "N1": (E[(1, 0)] - E[(0, 0)]) * CM,
            "N2": (E[(2, 0)] - E[(0, 0)]) * CM}
    T = {k: mp.mpf(v) for k, v in BO.INP["targets_cm"].items() if k.startswith("D")}
    tgt = {"D0": T["D0_v0N0"], "dG12": T["D0_v0N0"] - T["D_v1N0"], "G2mG0": T["D0_v0N0"] - T["D_v2N0"],
           "N1": T["D0_v0N0"] - T["D_v0N1"], "N2": T["D0_v0N0"] - T["D_v0N2"]}
    res = {k: pred[k] - tgt[k] for k in pred}
    w10 = W_values(F(10))
    checks = [("NA0_W_at_10_within_5pct_of_1_8",
               abs(mp.mpf(w10["W_par"]) * 8 - 1) < mp.mpf("0.05") and abs(mp.mpf(w10["W_perp_over_R2"]) * 8 - 1) < mp.mpf("0.05")),
              ("NA1_dG_residual_below_0.02", abs(res["dG12"]) < mp.mpf("0.02")),
              ("NA2_N1_residual_below_0.0006", abs(res["N1"]) < mp.mpf("0.0006")),
              ("NA3_D0_residual_below_0.05", abs(res["D0"]) < mp.mpf("0.05")),
              ("NA4_G2_residual_below_0.04", abs(res["G2mG0"]) < mp.mpf("0.04"))]
    s = lambda x, d=12: mp.nstr(x, d)
    out = {"computation": "h2plus-nonadiabatic", "issue": 14736, "W_at_10": w10,
           "W_at_2": tab.get("2/1") or W_values(F(2)),
           "pred_cm": {k: s(v) for k, v in pred.items()}, "target_cm": {k: s(v) for k, v in tgt.items()},
           "residual_cm": {k: s(v, 5) for k, v in res.items()},
           "relative_error": {k: s(res[k] / tgt[k], 4) for k in res},
           "neglected": "second-order nonadiabatic potential term (Pachucki-Komasa delta E_na)",
           "assertions": [{"name": a, "passed": bool(ok)} for a, ok in checks],
           "durationMs": int(1000 * (time.time() - t0))}
    out["allPassed"] = all(x["passed"] for x in out["assertions"])
    (HERE / "h2plus-nonadiabatic.witness.json").write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
