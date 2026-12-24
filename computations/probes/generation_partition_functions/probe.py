#!/usr/bin/env python3
"""Preregistered probe (PREREG.md): one partition function per lepton generation.

Exact sympy throughout; evalf only in the printout. Empirical numbers only in INPUTS.
"""
from __future__ import annotations

import sympy as sp
from sympy.utilities.iterables import partitions

INPUTS = {
    "q0_production": "1.109978582751380",  # constants.q_at, proton pin
    "ratio_tau_mu": "16.8170",  # PDG 2024 m_tau / m_mu
}
# Census volumes (periods, SnapPy b++LR = m004, b++LLLR = m023), not measurements.
VOL = {1: sp.Float("2.029883212819307", 30), 3: sp.Float("2.989120282930", 30)}

q = sp.symbols("q", positive=True)
p = 1 / q
hbar = 1 - p


def qint(n):
    return sum(q ** (n - 1 - 2 * i) for i in range(n))


def qfact(n):
    out = sp.Integer(1)
    for i in range(1, n + 1):
        out *= qint(i)
    return out


def cone_full():
    return 1 / hbar**2


def cone_fundamental(k):
    return cone_full() - 1 / ((1 - p ** (k + 2)) * (1 - p ** (k + 1)))


def hooks(lam):
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    return [lam[i] - j - 1 + conj[j] - i for i in range(len(lam)) for j in range(lam[i])]


def dim_q(lam, n):
    den = sp.Integer(1)
    for hk in hooks(lam):
        den *= qint(hk)
    return sp.cancel(qfact(n) / den)


def Z_level(n, max_rows=None):
    tot = sp.Integer(0)
    for part in partitions(n):
        lam = sorted([k for k, m in part.items() for _ in range(m)], reverse=True)
        if max_rows is not None and len(lam) > max_rows:
            continue
        tot += dim_q(lam, n) ** 2
    return sp.cancel(tot / qfact(n))


def main():
    q0 = sp.Rational(INPUTS["q0_production"])
    meas = sp.Rational(INPUTS["ratio_tau_mu"])
    assert sp.simplify(Z_level(4).subs(q, 1) - 1) == 0  # Plancherel at q = 1
    rules = {
        "A1 full cone (Vol ratio)": VOL[3] / VOL[1] * (cone_full() / cone_full()),
        "A2 fundamental domain": VOL[3] * cone_fundamental(3) / (VOL[1] * cone_fundamental(1)),
        "B state sum, leading (Vol ratio)": VOL[3] / VOL[1],
        "C-all level 2g": Z_level(6) / Z_level(4),
        "C-2row level 2g": Z_level(6, 2) / Z_level(4, 2),
    }
    print(f"measured tau/mu = {sp.N(meas, 6)} (input table)")
    for name, r in rules.items():
        r = sp.sympify(r)
        v0 = sp.N(r.subs(q, q0), 8)
        scan = [sp.N(r.subs(q, sp.Rational(x)), 4) for x in ("101/100", "11/10", "6/5", "3/2", "2")]
        ok = abs(v0 / meas - 1) < sp.Rational(1, 100)
        print(f"{name}: ratio at q0 = {v0}; scan q=1.01,1.1,1.2,1.5,2 -> {scan}; {'PASS' if ok else 'fail'}")


if __name__ == "__main__":
    main()
