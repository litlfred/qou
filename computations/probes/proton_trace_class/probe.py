#!/usr/bin/env python3
"""Proton trace-class probe (preregistered in PREREGISTRATION.md, 2026-12-26). Exact rational arithmetic.

Run from the repo root: python3 computations/probes/proton_trace_class/probe.py
"""
import json
from decimal import Decimal, localcontext
from fractions import Fraction as Fr
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
WIT = ROOT / "computations/standard_model/topdown-symbolic-proton-mass-ratio.witness.json"
data = json.loads(WIT.read_text())["data"]
anchors = data["independent_q0_anchors_85dps"]
target = Fr(data["comparison_boundary_experimental"]["m_p_over_m_e_codata2022"]["value"])
q = Fr(anchors["q_alpha_formC_pin_85dps"])
v = Fr(anchors["vol_4_1_85dps"])

p, h, hbar = 1 / q, q - 1 / q, 1 - 1 / q


def qn(n):
    return sum(q ** (n - 1 - 2 * k) for k in range(n))


# 2x2 matrices on the block (2,1)
def mul(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)] for i in range(2)]


def inv(a):
    d = a[0][0] * a[1][1] - a[0][1] * a[1][0]
    return [[a[1][1] / d, -a[0][1] / d], [-a[1][0] / d, a[0][0] / d]]


def tr(a):
    return a[0][0] + a[1][1]


S1 = [[q, Fr(1)], [Fr(0), -p]]
S2 = [[-p, Fr(0)], [Fr(1), q]]
assert mul(mul(S1, S2), S1) == mul(mul(S2, S1), S2)
V = mul(S1, inv(S2))
V3 = mul(V, mul(V, V))
assert tr(V3) == 2 - h**4 * qn(3)

# Schur elements in the order (3), (2,1), (1^3)
f3 = qn(3) * qn(2)
schur = (q**3 * f3, qn(3), f3 / q**3)
s = schur[2]
assert 1 / schur[0] + 2 / schur[1] + 1 / schur[2] == 1  # tau_can(1) = 1

# States: weight of each block character, normalised so that a + 2 c + b = 1
d10, d8 = qn(5) * qn(4) / qn(2), qn(2) * qn(4)
assert d10 + 2 * d8 + 1 == qn(3) ** 3
states = {
    "tr_2": (qn(4) / qn(2) ** 3, 1 / qn(2) ** 2, Fr(0)),
    "tr_3": (d10 / qn(3) ** 3, d8 / qn(3) ** 3, 1 / qn(3) ** 3),
    "can": tuple(1 / x for x in schur),
    "reg": (Fr(1, 6), Fr(2, 6), Fr(1, 6)),
    "cl_2": (Fr(4, 8), Fr(2, 8), Fr(0)),
    "cl_3": (Fr(10, 27), Fr(8, 27), Fr(1, 27)),
}
for name, (a, c, b) in states.items():
    assert a + 2 * c + b == 1 and min(a, b, c) >= 0, name


def fmt(x, n):
    with localcontext() as ctx:
        ctx.prec = 40
        return f"{Decimal(x.numerator) / Decimal(x.denominator):.{n}f}"


def row(name, ratio):
    miss = (ratio / target - 1) * 10**6
    print(f"{name:14s} {fmt(ratio, 6):>14s} {fmt(miss, 2):>14s} {'PASS' if abs(miss) <= 1 else 'fail'}")


print(f"{'candidate':14s} {'m_p/m_e':>14s} {'miss (ppm)':>14s}")
pole = 2 * v / hbar**2
for name, (a, c, b) in states.items():
    row(name + "/outside", pole * s * (a + c * tr(V3) + b))
for name, (a, c, b) in states.items():
    row(name + "/inside", pole * (a * schur[0] + c * schur[1] * tr(V3) + b * schur[2]))
for name, M in (("res_V3", V3), ("res_V", V)):
    R = inv([[1 - p * M[0][0], -p * M[0][1]], [-p * M[1][0], 1 - p * M[1][1]]])
    a, c, b = states["tr_2"]
    row(name, 2 * v * s * ((a + b) / hbar**2 + c * tr(mul(R, R))))

# How much of the constant can a change of state absorb (handle outside)?
low = 1 - h**4 * qn(3) / 2
a, c, b = states["tr_2"]
prod = a + b + c * tr(V3)
print("\nmost that any state can lower the production bulk term, in units of m_e:",
      fmt(pole * s * (prod - low), 4), "(needed: 12)")
