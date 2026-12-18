"""Part 4 (V1–V2): braided charge-vertex terms of PR #13044 at q0, against the n–p remainder.
Preregistration: PREREGISTRATION-vertex-associator.md (f8a176043). sympy exact; set_compute_dps()."""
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
c = (q - 1)**3 * (q + 1)**3 / (q**2 + 1)**3
forms = {"1+": 2 * c / (3 * q**2), "1-": -2 * q**2 * c / 3, "2+": 2 * c / 3, "2-": -2 * q**4 * c / 3,
         "average": -(q - 1)**4 * (q + 1)**4 / (6 * q**2 * (q**2 + 1))}
q0 = dm._q_0()
me = dm.M_E_MEV
P = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
cell = (q + 1 / q) * q**2 * (-P / q**6 / 3) * q**2 / (2 * q - 1)
need = mp.mpf("1.29333205") / me - sp.lambdify(q, cell, "mpmath")(q0)
out = {"need_in_m_e": mp.nstr(need, 8), "forms": {}}
for k, e in forms.items():
    v = sp.lambdify(q, e, "mpmath")(q0)
    order = next(n for n in range(1, 8) if sp.limit(e / (q - 1)**n, q, 1) != 0)
    out["forms"][k] = {"value_m_e": mp.nstr(v, 6), "short_by": mp.nstr(need / abs(v), 4), "order_in_q-1": order}
out["remainder_order_in_q-1"] = 2
for k, v in out.items():
    print(k, v)
(HERE / "result_vertex.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
