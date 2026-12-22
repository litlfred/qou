"""Second-order n–p remainder: candidates L1–L3, D1–D2, H0, N3.
Preregistration: PREREGISTRATION.md (commit 4723abf27). sympy exact cells; numbers at the proton pin with
set_compute_dps(). CODATA m_n − m_p is a comparison target only."""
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
three = q**2 + 1 + q**-2
hb = 1 - 1 / q                     # ħ_q
h = q - 1 / q
x = hb**2
T = 1 / (1 - x)                    # wired tower, = q²/(2q − 1)
base = two**2 * (t / 3) * q**2 / two  # K2 cell without tower

def tower_L(L):                    # 1/(1 − ħ² λ₁), λ₁ = ħ/L²  (qou-y3bm)
    return 1 / (1 - x * hb / L**2)

cands = {
    "K2_wired": base * T,
    "L1_Lq=1": base * tower_L(sp.Integer(1)),
    "L2_Lq=h": base * tower_L(h),
    "L3_Lq=hbar": base * tower_L(hb),
    "D1_(1+2x)/(1+x)": base * (1 + 2 * x) / (1 + x),
    "D2_1/(1+x)": base / (1 + x),
    "H0_no_tower": base,
    "N3_[3]": base * T * 3 / three,
}
assert sp.simplify(T - q**2 / (2 * q - 1)) == 0
assert sp.simplify(tower_L(sp.sqrt(hb)) - T) == 0   # L_q = √ħ_q is the wired tower
q0 = dm._q_0()
me = dm.M_E_MEV
TARGET = mp.mpf("1.29333205")
out = {"q0": str(q0), "F_need": mp.nstr(TARGET / (me * sp.lambdify(q, base * T, "mpmath")(q0)), 12)}
rows = {}
for k, e in cands.items():
    v = me * sp.lambdify(q, e, "mpmath")(q0)
    rows[k] = {"at_q1": str(sp.limit(e, q, 1)), "MeV": mp.nstr(v, 10), "rel": mp.nstr(v / TARGET - 1, 6),
               "lead_0.1pct": bool(abs(v / TARGET - 1) < mp.mpf("1e-3")),
               "pass_sigma/100": bool(abs(v / TARGET - 1) < mp.mpf("4e-7"))}
out["cells"] = rows
for k, v in rows.items():
    print(f"{k:18s} {v['MeV']:>14s} {v['rel']:>12s} q=1:{v['at_q1']} lead={v['lead_0.1pct']}")
print("F_need", out["F_need"])
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
