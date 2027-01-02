#!/usr/bin/env python3
"""P2 of PREREGISTRATION.md: photon-number ladder toy over Q (exact, sympy).

Blocks n = 0, 1, 2 of sizes 2, 4, 4. H0 block diagonal, V couples n to n +- 1 only.
Compressed resolvent P (z - H0 - tV)^-1 P expanded in t to order 6: odd coefficients must
vanish, and the t^2 coefficient must equal G0 V01 G1 V10 G0 (G_n = (z - H0_n)^-1).
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json
import random
from pathlib import Path

import sympy as sp

random.seed(20261214)
rq = lambda: sp.Rational(random.randint(-9, 9), random.randint(1, 5))
sizes = [2, 4, 4]
off = [0, 2, 6]
N = sum(sizes)
H0 = sp.zeros(N); V = sp.zeros(N)
for n, s in enumerate(sizes):
    B = sp.Matrix(s, s, lambda i, j: rq()); B = (B + B.T) / 2
    H0[off[n]:off[n]+s, off[n]:off[n]+s] = B
for n in range(2):
    C = sp.Matrix(sizes[n], sizes[n+1], lambda i, j: rq())
    V[off[n]:off[n]+sizes[n], off[n+1]:off[n+1]+sizes[n+1]] = C
    V[off[n+1]:off[n+1]+sizes[n+1], off[n]:off[n]+sizes[n]] = C.T
z = sp.Rational(37, 3)
t = sp.symbols('t')
G0full = (z * sp.eye(N) - H0).inv()
# Neumann series: (z - H0 - tV)^-1 = sum_k t^k G0 (V G0)^k
coef = []
M = G0full
for k in range(7):
    coef.append(M[0:2, 0:2])
    M = G0full * V * M
odd_zero = all(coef[k] == sp.zeros(2) for k in (1, 3, 5))
G = lambda n: (z * sp.eye(sizes[n]) - H0[off[n]:off[n]+sizes[n], off[n]:off[n]+sizes[n]]).inv()
V01 = V[0:2, 2:6]
t2_ok = sp.simplify(coef[2] - G(0) * V01 * G(1) * V01.T * G(0)) == sp.zeros(2)
out = {"preregistration": "computations/probes/lamb_two_vertex/PREREGISTRATION.md",
       "odd_coefficients_zero_t1_t3_t5": odd_zero, "t2_equals_G0_V_G1_V_G0": t2_ok,
       "t4_nonzero": coef[4] != sp.zeros(2)}
print(json.dumps(out, indent=1))
out.update({"q0Anchor": "independent", "q0AnchorReason": "exact sympy toy resolvent over Q; no q0"})
(Path(__file__).with_name("two-vertex-toy.witness.json")).write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor=False), indent=1) + "\n")
