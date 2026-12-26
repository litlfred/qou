#!/usr/bin/env python3
"""The categorical Dirac operator on each edge word, and each braid relation (bean qou-frso).

Preregistered in PREREGISTRATION-dirac.md (same directory) before the first run.

Reading R-D: D = q^-1 rho(w) + (1 - q^-1) Theta rho(w), Theta = log ribbon twist (central).
B1 braid + far commutation, B2 Hecke quadratic, B3 group inverse -- exact (sympy) on seminormal
blocks of H3, H4. A1 nucleon-strand edge words. A2 orbit-spin edge sigma^k: C, D, mu.
A3 scale-free gap test at the derived mu. Nothing wired. mpmath / sympy only.
"""
from __future__ import annotations

import itertools
import sys
from pathlib import Path

import sympy as sp
from mpmath import mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import spin_orbit_from_twist_probe as P  # noqa: E402  (levels_MHO, gap_score, Q0)

from qou_substrate.witness import WitnessBuilder  # noqa: E402

q = sp.symbols("q", positive=True)
h = q - 1 / q


def qint(a):
    return (q ** a - q ** (-a)) / (q - 1 / q)


# ------------------------------------------------------------------ seminormal (Hoefsmit) reps
def std_tableaux(shape):
    n = sum(shape)
    cells = [(r, c) for r, L in enumerate(shape) for c in range(L)]
    out = []
    for perm in itertools.permutations(range(1, n + 1)):
        T = dict(zip(cells, perm))
        if all(T[(r, c)] < T[(r, c + 1)] for (r, c) in cells if (r, c + 1) in T) and \
           all(T[(r, c)] < T[(r + 1, c)] for (r, c) in cells if (r + 1, c) in T):
            out.append({v: k for k, v in T.items()})  # entry -> cell
    return out


def sigma_matrix(shape, i):
    """Seminormal sigma_i (eigenvalues q, -1/q), symmetric off-diagonal."""
    tabs = std_tableaux(shape)
    key = [tuple(sorted(t.items())) for t in tabs]
    d = len(tabs)
    M = sp.zeros(d, d)
    for a, t in enumerate(tabs):
        (r1, c1), (r2, c2) = t[i], t[i + 1]
        ax = (c2 - r2) - (c1 - r1)  # content(i+1) - content(i)
        if r1 == r2:
            M[a, a] = q
            continue
        if c1 == c2:
            M[a, a] = -1 / q
            continue
        M[a, a] = q ** ax / qint(ax)
        s = dict(t)
        s[i], s[i + 1] = t[i + 1], t[i]
        b = key.index(tuple(sorted(s.items())))
        M[a, b] = sp.sqrt(qint(ax - 1) * qint(ax + 1) / qint(ax) ** 2)  # symmetric: |.| of 1/[ax]
    return M


def content_sum(shape):
    return sum(c - r for r, L in enumerate(shape) for c in range(L))


def is_zero(M, qvals=(sp.Rational(11, 10), sp.Rational(7, 5))):
    return all(sp.simplify(M.subs(q, v)) == sp.zeros(*M.shape) for v in qvals)


def braid_checks():
    tau = sp.log(q)
    out = {}
    for n, shapes in ((3, [(3,), (2, 1), (1, 1, 1)]), (4, [(4,), (3, 1), (2, 2), (2, 1, 1), (1, 1, 1, 1)])):
        for sh in shapes:
            S = [sigma_matrix(sh, i) for i in range(1, n)]
            I = sp.eye(S[0].shape[0])
            Theta = 2 * tau * content_sum(sh)  # xi-rel on block
            c = 1 / q + (1 - 1 / q) * Theta
            Dl = [c * s for s in S]
            Dinv = [c * s.inv() for s in S]
            row = dict(dim=S[0].shape[0], Theta_over_tau=2 * content_sum(sh),
                       c_at_q0=mp.nstr(mp.mpf(sp.N(c.subs(q, sp.Rational(str(mp.nstr(P.Q0, 30)))), 30)), 15))
            row["rho_hecke"] = all(is_zero(s * s - h * s - I) for s in S)
            row["rho_braid"] = all(is_zero(S[i] * S[i + 1] * S[i] - S[i + 1] * S[i] * S[i + 1]) for i in range(n - 2))
            row["D_braid"] = all(is_zero(Dl[i] * Dl[i + 1] * Dl[i] - Dl[i + 1] * Dl[i] * Dl[i + 1]) for i in range(n - 2))
            if n == 4:
                row["D_far_commute"] = is_zero(Dl[0] * Dl[2] - Dl[2] * Dl[0])
            row["D_hecke"] = all(is_zero(d * d - h * d - I) for d in Dl)
            row["D_inverse"] = all(is_zero(Dl[i] * Dinv[i] - I) for i in range(n - 1))
            out[f"H{n}{sh}"] = row
    return out


# ------------------------------------------------------------------ A1 nucleon-strand words (H3 blocks)
def edge_words_H3():
    tau = sp.log(q)
    words = {"s1": [1], "s1^-1": [-1], "s1^2": [1, 1], "s1^3": [1, 1, 1],
             "photon_core s1 s2^-1": [1, -2], "V^3=(s1 s2^-1)^3": [1, -2] * 3}
    q0 = sp.Rational(str(mp.nstr(P.Q0, 30)))
    out = {}
    for sh in [(3,), (2, 1), (1, 1, 1)]:
        S = {1: sigma_matrix(sh, 1), 2: sigma_matrix(sh, 2)}
        Theta = 2 * tau * content_sum(sh)
        c = 1 / q + (1 - 1 / q) * Theta
        for name, w in words.items():
            M = sp.eye(S[1].shape[0])
            for g in w:
                M = M * (S[abs(g)] if g > 0 else S[abs(g)].inv())
            Dw = (c ** len(w)) * M  # letterwise Dirac
            tr = sp.N(sp.simplify(Dw.trace()).subs(q, q0), 20)
            out[f"{sh} {name}"] = mp.nstr(mp.mpf(str(tr)), 12)
    return out


# ------------------------------------------------------------------ A2 orbit-spin edge
def orbit_spin():
    t, l, k = sp.symbols("tau l k", positive=True)
    Q = sp.exp(t)
    res = {}
    for name in ("xi_abs", "xi_rel"):
        rows = {}
        for jsign in (+1, -1):
            j = l + sp.Rational(jsign, 2)
            ls = (j * (j + 1) - l * (l + 1) - sp.Rational(3, 4)) / 2
            Theta = t * j * (j + 1) if name == "xi_abs" else 2 * t * ls
            d = (1 / Q + (1 - 1 / Q) * Theta) * Q ** (k * ls)
            E = sp.expand(sp.series(-sp.log(d), t, 0, 3).removeO())
            rows[jsign] = sp.simplify(E)
        # fit E = a + C*ls at fixed l from the two channels; D = coefficient of l(l+1) in a
        Cs, a = sp.symbols("C a")
        ls_p, ls_m = l / 2, -(l + 1) / 2
        sol = sp.solve([a + Cs * ls_p - rows[1], a + Cs * ls_m - rows[-1]], [Cs, a], dict=True)[0]
        Cexpr = sp.simplify(sol[Cs])
        aexpr = sp.expand(sol[a])
        Dexpr = sp.simplify(sp.Poly(aexpr, l).coeff_monomial(l ** 2))
        lin = sp.simplify(sp.Poly(aexpr, l).coeff_monomial(l))
        assert sp.simplify(lin - Dexpr) == 0, "a is not of the form const + D l(l+1)"
        res[name] = dict(E_jplus=str(rows[1]), E_jminus=str(rows[-1]), C=str(Cexpr), D=str(Dexpr),
                         C_expr=Cexpr, D_expr=Dexpr)
    return res, t, k


def main():
    with mp.workdps(max(40, mp.dps)):
        return _run_main()


def _run_main():
    out = {"q0": P.Q0, "tau": P.TAU}
    out["B"] = braid_checks()
    b1 = all(r["D_braid"] and r.get("D_far_commute", True) for r in out["B"].values())
    b2_fail = not all(r["D_hecke"] for r in out["B"].values())
    b3_fail = not all(r["D_inverse"] for r in out["B"].values())
    out["A1_H3_block_traces_at_q0"] = edge_words_H3()
    a2, t, k = orbit_spin()
    mus = {}
    for name, r in a2.items():
        for kk in (2, 4):
            C = r["C_expr"].subs(k, kk)
            D = r["D_expr"].subs(k, kk)
            mu = sp.simplify(D / (C / 2)) if C != 0 else None
            mus[f"{name},k={kk}"] = dict(C=str(sp.series(C, t, 0, 3).removeO()), D=str(sp.series(D, t, 0, 3).removeO()),
                                        mu=str(mu), mu_at_q0=mp.nstr(mp.mpf(str(sp.N(mu.subs(t, sp.log(sp.Rational(str(mp.nstr(P.Q0, 30))))), 25))), 10) if mu is not None else None)
        r.pop("C_expr")
        r.pop("D_expr")
    out["A2"] = a2
    out["A2_mu"] = mus
    # A3 gap scan at fixed mu
    a3 = {}
    for label in ("xi_abs,k=2", "xi_rel,k=2"):
        mu = mp.mpf(mus[label]["mu_at_q0"])
        ok = []
        best = (0, None)
        for i in range(5, 201):
            kn = mp.mpf(i) / 1000
            g = P.gap_score(P.levels_MHO(kn, kn * mu))
            if g["hits"] > best[0]:
                best = (g["hits"], (kn, g["closures"]))
            if g["hits"] >= 6 and g["false_pos"] <= 1:
                ok.append(kn)
        a3[label] = dict(mu=mu, n_ok=len(ok), lo=ok[0] if ok else None, hi=ok[-1] if ok else None,
                         width_frac=mp.mpf(len(ok)) / 196, best_hits=best[0], best_at=best[1])
    out["A3"] = a3
    out["predictions"] = dict(B1_holds=b1, B2_fails=b2_fail, B3_fails=b3_fail,
                              A2_rel_mu_zero=(mus["xi_rel,k=2"]["mu"] in ("0", "None")),
                              A3_mu0_never_6=a3["xi_rel,k=2"]["n_ok"] == 0)
    return out


def _fmt(o):
    if isinstance(o, dict):
        return {str(k): _fmt(v) for k, v in o.items()}
    if isinstance(o, (list, tuple)):
        return [_fmt(v) for v in o]
    if isinstance(o, mp.mpf):
        return mp.nstr(o, 12)
    return o


if __name__ == "__main__":
    o = _fmt(main())
    for kk, v in o.items():
        print(kk, v)
    w = WitnessBuilder("dirac-edge-words", engine="sympy+mpmath")
    w.set_description("Categorical Dirac operator on each edge word and each braid relation "
                      "(Reading R-D: Reeb part = log ribbon twist). Preregistered; nothing wired; bean qou-frso.")
    w.add_parameter("q0", mp.nstr(P.Q0, 20))
    for kk, v in o.items():
        w.add_data(kk, v)
    for kk, v in o["predictions"].items():
        w.add_assertion(f"prediction_{kk}", 1 if v else 0, 1, tolerance=0, source="PREREGISTRATION-dirac.md")
    w.save()
