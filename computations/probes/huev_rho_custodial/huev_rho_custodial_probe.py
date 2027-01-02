#!/usr/bin/env python3
"""huev_rho_custodial probe (bean qou-huev). Exact sympy arithmetic only.

See PREREGISTRATION.md in this directory for the expected outputs (E1..E6),
committed before the first run.
"""
import json
import sys
from pathlib import Path

import sympy as sp
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (q0-anchor refill ratchet)

g, gp, v, h, W1, W2, W3, B, Z, A, vT = sp.symbols("g gp v h W1 W2 W3 B Z A vT")


def qmul(a, b):
    a0, a1, a2, a3 = a
    b0, b1, b2, b3 = b
    return (
        a0 * b0 - a1 * b1 - a2 * b2 - a3 * b3,
        a0 * b1 + a1 * b0 + a2 * b3 - a3 * b2,
        a0 * b2 - a1 * b3 + a2 * b0 + a3 * b1,
        a0 * b3 + a1 * b2 - a2 * b1 + a3 * b0,
    )


def qsub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def nsq(a):
    return sp.expand(sum(x**2 for x in a))


L = (0, g * W1, g * W2, g * W3)
r = (0, 0, 0, gp * B)
phi = v + h
Phi0 = (phi, 0, 0, 0)
D = qsub(qmul(L, Phi0), qmul(Phi0, r))
Q = g**2 * W1**2 + g**2 * W2**2 + (g * W3 - gp * B) ** 2
out = {}
out["E1"] = sp.expand(nsq(D) - phi**2 * Q) == 0

N = g**2 + gp**2
rot = {W3: g * Z + gp * A, B: -gp * Z + g * A}
out["E2_neutral_letter"] = sp.expand((g * W3 - gp * B).subs(rot, simultaneous=True) - N * Z) == 0
out["E2_kinetic"] = sp.expand((W3**2 + B**2).subs(rot, simultaneous=True) - N * (Z**2 + A**2)) == 0
K = sp.Poly(sp.expand(nsq(D).subs(rot, simultaneous=True)), h, W1, W2, Z, A)
out["E2_photon_free"] = all(mon[4] == 0 for mon in K.monoms())
coef = lambda hk, field: sp.factor(K.coeff_monomial(
    {"W1": h**hk * W1**2, "Z": h**hk * Z**2}[field]))
E3 = {
    "mW2": coef(0, "W1"), "HWW": coef(1, "W1"), "HHWW": coef(2, "W1"),
    "mZ2": coef(0, "Z"), "HZZ": coef(1, "Z"), "HHZZ": coef(2, "Z"),
}
exp3 = {"mW2": v**2 * g**2, "HWW": 2 * v * g**2, "HHWW": g**2,
        "mZ2": v**2 * N**2, "HZZ": 2 * v * N**2, "HHZZ": N**2}
out["E3"] = all(sp.expand(E3[k] - exp3[k]) == 0 for k in exp3)
out["E3_values"] = {k: str(E3[k]) for k in E3}
out["E4"] = sp.expand(E3["mW2"] * N * N - E3["mZ2"] * g**2) == 0

Delta = (0, 0, 0, vT)
DT = qsub(qmul(L, Delta), qmul(Delta, L))
tot = sp.Poly(sp.expand((nsq(D) + nsq(DT)).subs(rot, simultaneous=True)).subs(h, 0), W1, W2, Z, A)
mW2T = tot.coeff_monomial(W1**2)
mZ2T = tot.coeff_monomial(Z**2)
out["E5_residual"] = str(sp.factor(sp.expand(mW2T * N * N - mZ2T * g**2)))
out["E5"] = sp.expand(mW2T * N * N - mZ2T * g**2 - 4 * g**2 * vT**2 * N**2) == 0

pell = [(n, m) for n in range(1, 401) for m in range(0, 401)
        if (n - m - 1) % 2 == 0 and n * n - 1 == 3 * m * m]
out["E6_list"] = pell
out["E6"] = pell == [(2, 1), (7, 4), (26, 15), (97, 56), (362, 209)]
out["E6_triplets_fail"] = all(n * n - 1 != 3 * m * m for (n, m) in [(3, 0), (3, 2)])

print(json.dumps(out, indent=1, default=str))
out = q0_stamped(out, "independent", "symbolic sympy identities in a formal q; reads no numerical q0")
from qou_substrate.witness import WitnessBuilder as _WB
_WB.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor="independent")
Path(__file__).with_name("huev_rho_custodial.witness.json").write_text(
    json.dumps(out, indent=1, default=str) + "\n")
sys.exit(0)
