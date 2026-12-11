#!/usr/bin/env python3
"""Check the closed form behind Lean NeutronCellHandedness against the production cell. Scope (a).

Q/m_e = P(q)(q^4+1)/(3 q^7 (2q-1)) = S(q)/(1+hbar_q), S bar-invariant. Exact sympy plus the
production value at the proton pin (mpmath, set_compute_dps). No measured value is used except m_e as
the unit already inside the production cell.
"""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in ("computations", "computations/qbeta", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import mpmath as mp
import sympy as sp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
import derived_masses as dm
import qou_substrate.constants as C

q = sp.symbols("q", positive=True)
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
eps = (q**2 - 1) * P / (q**4 * (q**2 + 1)**3)
cell = (q + 1/q)**3 / 3 * eps * (q**2 / (2*q - 1)) * (q**4 + 1) / (q**2 * (q**2 - 1))
closed = P * (q**4 + 1) / (3 * q**7 * (2*q - 1))
S = (P / q**6) * (q**2 + q**-2) / 3
hb = 1 - 1/q
bar = lambda e: sp.simplify(e.subs(q, 1/q))
out = {"cell_eq_closed": sp.simplify(cell - closed) == 0,
       "closed_eq_S_over_1_plus_hbar": sp.simplify(closed - S / (1 + hb)) == 0,
       "S_bar_invariant": sp.simplify(bar(S) - S) == 0,
       "handed_piece_bar_image": str(sp.simplify(bar(1 / (1 + hb)))),
       "unit_split_1_over_f": str(sp.simplify((q**4 + 1) / (q**2 * (q**2 - 1)) * q * (q - 1/q) / (q**2 + q**-2)))}
q0 = dm._q_0(); me = mp.mpf(C.M_E_MEV_STR)
prod = dm.q_beta_scored_mev(q0, me) / me
val = sp.lambdify(q, closed, "mpmath")(q0)
out["production_vs_closed_rel"] = mp.nstr(abs(val) / prod - 1, 5)  # production uses abs(eps); eps < 0 on (1, 23/20]
out["handed_piece_at_q0"] = mp.nstr(1 / (2 - 1 / q0), 12)
(HERE / "check_out.json").write_text(json.dumps(out, indent=1, default=str))
print(json.dumps(out, indent=1, default=str))
