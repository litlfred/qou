"""Part 2: handedness of the mass unit. Preregistration: PREREGISTRATION-unit-handedness.md (commit 95c3538d9).
CODATA m_n - m_p is a comparison target only."""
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
eps_ps = (q - 1 / q) * t / 3  # per-state R2 functional, m_n - m_p > 0
a, h = q**-2, q - 1 / q
units = {
    "U0_E0_order_zero": 1 / (q * (q - 1)),
    "U1_Lambda_f": (q**4 + 1) / (q**2 * (q**2 - 1)),
    "U2_rep_independent": 1 / (a * h),
    "U3_rewrite_class_mass": 1 / ((q + 1 / q) * a * h),
}
tower = q**2 / (2 * q - 1)
q0 = dm._q_0()
me = dm.M_E_MEV
TARGET = mp.mpf("1.29333205")


def handedness(expr):
    """k with expr*q^-k bar-invariant or bar-anti-invariant, else None."""
    for k in range(-8, 9):
        g = sp.simplify(expr * q**-k)
        gb = sp.simplify(g.subs(q, 1 / q))
        if sp.simplify(g - gb) == 0 or sp.simplify(g + gb) == 0:
            return k
    return None


out = {}
for name, u in units.items():
    cell = sp.simplify(eps_ps * u)
    row = {"cell": str(sp.factor(cell)), "k": handedness(cell),
           "classical": str(sp.limit(cell, q, 1))}
    for tw, fac in (("no_tower", 1), ("tower", tower)):
        v = me * sp.lambdify(q, cell * fac, "mpmath")(q0)
        row[tw + "_MeV"] = mp.nstr(v, 10)
        row[tw + "_rel"] = mp.nstr(v / TARGET - 1, 5)
    out[name] = row
    print(name, row)
(HERE / "unit_handedness.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
