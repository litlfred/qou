#!/usr/bin/env python3
"""Edge-energy unit k_N under one log-energy unit (preregistered, PREREGISTRATION.md, qou-frso).

S1: undeformed oscillator + exact orbit-spin Dirac edge (Reading R-D, xi-abs, word sigma^2), in hbar*omega.
S2: u_q(3) oscillator at q0 (Raychev exact form) + the same edge, in hbar*omega.
Symbolic effective mu of S2 to O(tau^2). Exact q-forms in mpmath, symbolic in sympy. Nothing wired.
"""
from __future__ import annotations

from pathlib import Path
import sys

import sympy as sp
from mpmath import mp
from qou_substrate.precision import set_compute_dps  # noqa: E402

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "spin_orbit_from_twist"))
import spin_orbit_from_twist_probe as T  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(40)
Q0, TAU, K = T.Q0, T.TAU, 2


def edge(l, jj, q=Q0):
    """-ln d_j, d_j = (q^-1 + (1 - q^-1) Theta) q^(k l.s), Theta = ln(q) j(j+1) (xi-abs)."""
    ls = (jj * (jj + 1) - l * (l + 1) - mp.mpf(3) / 4) / 2
    theta = mp.log(q) * jj * (jj + 1)
    return -mp.log((1 / q + (1 - 1 / q) * theta) * q ** (K * ls))


def levels(qosc, Nmax=12):
    q = Q0
    pref = q * (q - 1 / q) / T.qn(2, q)
    out = []
    for n in range(Nmax + 1):
        vib = T.qn(n, q) * q ** (n + 1) if qosc else mp.mpf(n)
        for l in range(n % 2, n + 1, 2):
            rot = -pref * T.qn(l, q) * T.qn(l + 1, q) if qosc else mp.mpf(0)
            for jj, d in T.channels(l):
                out.append((vib + rot + edge(l, jj) + mp.mpf(3) / 2, d))
    out.sort(key=lambda t: t[0])
    return out


def mu_symbolic():
    t, l = sp.symbols("tau l", positive=True)
    q = sp.exp(t)

    def qn(x):
        return (q ** x - q ** (-x)) / (q - 1 / q)

    def E(js):
        j = l + sp.Rational(js, 2)
        ls = (j * (j + 1) - l * (l + 1) - sp.Rational(3, 4)) / 2
        d = (1 / q + (1 - 1 / q) * t * j * (j + 1)) * q ** (K * ls)
        rot = -q * (q - 1 / q) / qn(2) * qn(l) * qn(l + 1)
        return sp.expand(sp.series(-sp.log(d) + rot, t, 0, 3).removeO())

    Ep, Em = E(1), E(-1)
    C = sp.simplify((Ep - Em) / ((l / 2) - (-(l + 1) / 2)))
    a = sp.expand(Ep - C * l / 2)
    D = sp.simplify(sp.Poly(a, l).coeff_monomial(l ** 2))
    lin = sp.simplify(sp.Poly(a, l).coeff_monomial(l))
    mu = sp.series(D / (C / 2), t, 0, 2).removeO()
    return dict(C=str(C), D=str(D), D_equals_l_coef=bool(sp.simplify(lin - D) == 0),
                mu_series=str(sp.simplify(mu)), mu_at_tau0=str(sp.limit(D / (C / 2), t, 0)),
                mu_at_q0=mp.mpf(str(sp.N((D / (C / 2)).subs(t, sp.log(sp.Float(str(Q0), 40))), 30))))


def main():
    s1, s2 = T.gap_score(levels(False)), T.gap_score(levels(True))
    mho = T.gap_score(T.levels_MHO())
    sym = mu_symbolic()
    out = dict(S1_undeformed_osc_plus_edge=s1, S2_q_osc_plus_edge=s2, MHO_comparison=mho,
               S2_symbolic=sym, k_N_uniform_leading=TAU * (1 + TAU))
    for k, v in out.items():
        print(k, v)
    preds = {"P-U1": s1["hits"] <= 4,
             "P-U2": sym["mu_at_tau0"] == "1" and s2["hits"] <= 5}
    print("predictions", preds)
    w = WitnessBuilder("edge-energy-unit", engine="mpmath")
    w.set_description("qou-frso: orbit-spin Dirac edge (R-D, xi-abs, sigma^2) with one log-energy unit "
                      "hbar*omega, on the undeformed and the u_q(3) oscillator; gap test; nothing wired.")
    for k, v in out.items():
        w.add_data(k, {kk: (mp.nstr(vv, 15) if isinstance(vv, mp.mpf) else vv) for kk, vv in v.items()}
                   if isinstance(v, dict) else mp.nstr(v, 15))
    for k, v in preds.items():
        w.add_assertion(f"prediction_{k}", 1 if v else 0, 1, tolerance=0, source="PREREGISTRATION.md")
    w.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})


if __name__ == "__main__":
    main()
