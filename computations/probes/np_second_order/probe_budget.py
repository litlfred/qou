"""Part 3: second-order budget of the n–p cell (B1–B3). Preregistration: PREREGISTRATION-budget.md (07cc2926e).
sympy exact; numbers at the proton pin with set_compute_dps(). CODATA: comparison only (B3)."""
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

set_compute_dps()
q, l = sp.symbols("q ell", positive=True)
P = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
t = -P / q**6
h = q - 1 / q
three = q**2 + 1 + q**-2
two = q + 1 / q
T = q**2 / (2 * q - 1)
out = {}
out["B1_t_eq_3_minus_h4_[3]"] = sp.simplify(t - (3 - h**4 * three)) == 0
out["B1_factor"] = str(sp.factor(q**6 * (t - 3)))
pieces = {"[2]/2": two / 2, "q^2": q**2, "t/3": t / 3, "T": T, "cell/2": two * q**2 * (t / 3) * T / 2}
ser = {k: str(sp.expand(sp.series(sp.log(e.subs(q, sp.exp(l))), l, 0, 5).removeO())) for k, e in pieces.items()}
out["B2_series_in_ln_q"] = ser
c2 = sp.series(sp.log(pieces["cell/2"].subs(q, sp.exp(l))), l, 0, 3).removeO().coeff(l, 2)
out["B2_second_order_coeff"] = str(c2)
q0 = dm._q_0()
me = dm.M_E_MEV
TARGET = mp.mpf("1.29333205")
cell = me * sp.lambdify(q, two * q**2 * (t / 3) * T, "mpmath")(q0)
L = mp.log(q0)
dc = mp.log(TARGET / cell) / L**2
out["B3_delta_c_diagnostic"] = mp.nstr(dc, 8)
out["B3_data_c2_diagnostic"] = mp.nstr(dc + mp.mpf(3) / 2, 8)
for k, v in out.items():
    print(k, v)
(HERE / "result_budget.json").write_text(json.dumps(out, indent=1, default=str) + "\n")
