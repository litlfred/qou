#!/usr/bin/env python3
"""Round 3: crossing transfer matrices -> Markov chains by Doob h-transform. Exact sympy.

Preregistration: PREREGISTRATION.md, Round 3. Matrices from mass-theory/transfer-matrix-operator.md.
"""
import json
import os

import sympy as sp

q = sp.Symbol("q", positive=True)
h = q - 1 / q
rhoD = q**2 / (1 + q**2)
checks = []


def report(name, ok, detail=""):
    checks.append({"check": name, "pass": bool(ok), "detail": detail})
    print(("PASS " if ok else "FAIL ") + name + (("  " + detail) if detail else ""))


def T(c, d):
    return sp.Matrix([[c * h + d, c], [c, d]])


Tpp, Tnn, Tmix = T(1, 0), T(1, -h), T(1, -h / 2)
v = sp.Matrix([q, 1])
report("T1a p-p: T v = q v with v = (q,1)", sp.simplify(Tpp * v - q * v) == sp.zeros(2, 1))
D = sp.diag(*v)
P = sp.simplify(D.inv() * Tpp * D / q)
report("T1b Doob transform P = D^-1 T D / q is stochastic (rows sum to 1, entries >= 0 for q>1)",
       all(sp.simplify(sum(P[i, :]) - 1) == 0 for i in range(2)), f"P = {P.tolist()}")
pi = sp.Matrix([[v[0] * v[0], v[1] * v[1]]])  # T symmetric: left vector = right vector
pi = sp.simplify(pi / sum(pi))
report("T1c stationary pi P = pi", sp.simplify(pi * P - pi) == sp.zeros(1, 2), f"pi = {pi.tolist()}")
report("T1d [prediction] pi = (rho_D, 1 - rho_D)", sp.simplify(pi[0] - rhoD) == 0)
report("T2 n-n and mixed: diagonal entry -h, -h/2 < 0 for q > 1 (invariant under diagonal similarity)",
       sp.simplify(Tnn[1, 1] + h) == 0 and sp.simplify(Tmix[1, 1] + h / 2) == 0)
ev = sorted(P.eigenvals().keys(), key=lambda e: sp.N(e.subs(q, 2)))
lam2 = [e for e in ev if sp.simplify(e - 1) != 0][0]
g = sp.factor(sp.simplify(1 - (-lam2)))  # lam2 = -q^-2 < 0, so |lam2| = q^-2
report("T3a second eigenvalue of P is -q^-2", sp.simplify(lam2 + q**-2) == 0, f"lam2 = {lam2}")
rE = sp.factor(sp.simplify(g / (q * (q - 1))))
report("T3 [prereg verdict] gap/(q(q-1)) q-independent (positive iff true)",
       sp.simplify(sp.diff(rE, q)) == 0, f"gap = {g}; ratio = {rE}")
rN = sp.factor(sp.simplify(g / ((q - 1) / (2 * q))))
report("T4 [prereg verdict] gap/nu_q q-independent (positive iff true)",
       sp.simplify(sp.diff(rN, q)) == 0, f"ratio = {rN}")
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)),
                       "transfer_matrix_doob_probe.result.json"), "w") as fh:
    json.dump({"probe": "transfer_matrix_doob_probe", "preregistration": "PREREGISTRATION.md Round 3",
               "P_pp": str(P.tolist()), "pi": str(pi.tolist()), "gap": str(g), "checks": checks}, fh, indent=1)
