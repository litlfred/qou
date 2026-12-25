#!/usr/bin/env python3
"""Addendum A (PREREGISTRATION.md): chirality-sandwich charged words, P8-P10. Exact, Q(q)."""
import json
import sympy as sp
from gauge_self_coupling_probe import burau, tl, br, trace, simp, ord_q1, q, h

s0, s1 = burau(3)
I2 = sp.eye(2)
PiL = lambda s: (s + I2 / q).applyfunc(simp)
PiR = lambda s: (q * I2 - s).applyfunc(simp)
X = (s1 ** 4).applyfunc(simp)
E = (PiL(s0) * X * PiR(s0)).applyfunc(simp)
F = (PiR(s0) * X * PiL(s0)).applyfunc(simp)
V = (s0 * (s1 - h * I2)).applyfunc(simp)
Z01 = (s0 ** 6).applyfunc(simp)
res = {}
res["P8_E_nilpotent"] = (E * E).applyfunc(simp) == sp.zeros(2)
res["P8_F_nilpotent"] = (F * F).applyfunc(simp) == sp.zeros(2)
res["P8_E_traceless"] = trace(E) == 0
res["P8_adS0_E"] = (br(s0, E) - (q + 1 / q) * E).applyfunc(simp) == sp.zeros(2)
res["P8_adS0_F"] = (br(s0, F) + (q + 1 / q) * F).applyfunc(simp) == sp.zeros(2)
# generic X: symbolic 2x2
a, b, c, d = sp.symbols("a b c d")
Xg = sp.Matrix([[a, b], [c, d]])
Eg = (PiL(s0) * Xg * PiR(s0)).applyfunc(simp)
res["P8_generic_X_nilpotent"] = (Eg * Eg).applyfunc(simp) == sp.zeros(2)
res["P8_generic_X_adS0_eigen"] = (br(s0, Eg) - (q + 1 / q) * Eg).applyfunc(simp) == sp.zeros(2)
T = lambda A, B, C: trace(tl(A) * br(tl(B), tl(C)))
tZ = T(Z01, E, F)
tV = T(V, E, F)
res["P9_T(Z01,E,F)"] = str(tZ)
res["P9_order_q1"] = ord_q1(tZ)
res["P10_T(V,E,F)"] = str(tV)
res["P10_order_q1"] = ord_q1(tV)
# is traceless V proportional to traceless s0?
PV, P0 = tl(V), tl(s0)
res["P10_V_parallel_s0"] = (PV[0, 1] * P0[1, 0] - PV[1, 0] * P0[0, 1]).equals(0) and simp(PV[0, 0] * P0[0, 1] - PV[0, 1] * P0[0, 0]) == 0
res["E"] = str(E)
res["F"] = str(F)
print(json.dumps(res, indent=1))
json.dump(res, open("sandwich_results.json", "w"), indent=1)
