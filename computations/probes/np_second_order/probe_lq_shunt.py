"""Part 2: L_q readings A1–A7, shunts S1–S3. Preregistration: PREREGISTRATION-lq-shunt.md (commit 680ccdb1d).
sympy exact (A4 carries π and is evaluated, not simplified); set_compute_dps(). CODATA: comparison only."""
import json
import pathlib
import sys

import mpmath as mp
import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent
COMP = next(p for p in HERE.parents if p.name == "computations")
sys.path.insert(0, str(COMP))
import derived_masses as dm  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps()
q = sp.symbols("q", positive=True)
P = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
t = -P / q**6
two = q + 1 / q
hb = 1 - 1 / q
h = q - 1 / q
base = two**2 * (t / 3) * q**2 / two


def qint(n):
    return sum(q**(n - 1 - 2 * i) for i in range(n))


def tower(x):
    return 1 / (1 - x)


def tower_L2(L2):          # x = ħ³ / L_q²
    return tower(hb**3 / L2)


m = {k: qint(k + 1) - (k + 1) for k in (1, 2, 3)}
assert sp.simplify(m[1] - (q - 1)**2 / q) == 0
cands = {
    "A1_fibre_wired": base * tower(hb**2),
    "A2_Lq=1": base * tower_L2(sp.Integer(1)),
    "A3_Lq=1/hb": base * tower_L2(1 / hb**2),
    "A4_Lq=1/(2pi hb)": base * tower_L2(1 / (2 * sp.pi * hb)**2),
    "A5_Lq=h": base * tower_L2(h**2),
    "A6_Lq=q-1": base * tower_L2((q - 1)**2),
    "A7_Lq^2=m1^2": base * tower_L2(m[1]),
    "S1_massive_tower": base * tower(hb**2 * (1 + m[1])),
    "S2_k1": base * tower(hb**2) * (1 + m[1]),
    "S2_k2": base * tower(hb**2) * (1 + m[2]),
    "S2_k3": base * tower(hb**2) * (1 + m[3]),
    "S3_Lq^2=sl3_shunt": base * tower_L2((q - 1 / q)**2),
}
q0 = dm._q_0()
me = dm.M_E_MEV
TARGET = mp.mpf("1.29333205")
rows = {}
for k, e in cands.items():
    v = me * sp.lambdify(q, e, "mpmath")(q0)
    rows[k] = {"at_q1": str(sp.limit(e, q, 1)), "MeV": mp.nstr(v, 10), "rel": mp.nstr(v / TARGET - 1, 6),
               "lead_0.1pct": bool(abs(v / TARGET - 1) < mp.mpf("1e-3")),
               "pass_sigma/100": bool(abs(v / TARGET - 1) < mp.mpf("4e-7"))}
    print(f"{k:20s} {rows[k]['MeV']:>13s} {rows[k]['rel']:>12s} q=1:{rows[k]['at_q1']} lead={rows[k]['lead_0.1pct']}")
# the A5 tower step in closed form
x5 = sp.factor(sp.simplify(hb**3 / h**2))
print("A5 step x =", x5)
out = {"q0": str(q0), "A5_step": str(x5), "cells": rows}
(HERE / "result_lq_shunt.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
