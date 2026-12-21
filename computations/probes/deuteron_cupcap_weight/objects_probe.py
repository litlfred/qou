#!/usr/bin/env python3
"""Objects behind the 0.7533 factor (prereg PREREGISTRATION_objects.md). No fitting.
Exact: every quantity is a sympy expression over Q (decimal inputs as sp.Rational) with the
logarithms kept symbolic; it is evaluated (sp.N, 60 digits) only to print."""
import json
from pathlib import Path
import sympy as sp
from mpmath import mp
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
REPO = Path(__file__).resolve().parents[3]
S = json.loads((REPO / "computations/gg-hadron-datum-table.witness.json").read_text())["data"]["q0_summary"]
R = sp.Rational
log = sp.log
q = R(S["q0"]); me = R("0.51099895069"); AME = R("2.224566229")
E0 = R(S["e0_tower_mev"]); d = q + 1 / q; d3 = q * q + 1 + q ** -2; d4 = q ** 3 + q + 1 / q + q ** -3
y2 = d3 / d ** 2; y11 = 1 / d ** 2; L = log(d); hb = 1 - 1 / q
f = q ** 2 * (q ** 2 - 1) / (q ** 4 + 1)


def nstr(x, k):
    """Print-only cut: evaluate the exact expression to 60 digits, then round to k."""
    return mp.nstr(mp.mpf(str(sp.N(x, 60))), k)


out = {"A": {}, "B": {}, "C": {}}
A = {"A1_y2_ln_d": y2 * L, "A2_-ln_y11": -log(y11), "A3_-y11_ln_y11": -y11 * log(y11),
     "A4_-y2_ln_y11": -y2 * log(y11), "A5_entropy": -(y2 * log(y2) + y11 * log(y11))}
for k, v in A.items():
    B = E0 * v; out["A"][k] = {"B_MeV": nstr(B, 10), "err_pct": nstr((B - AME) / AME * 100, 6)}
Ustar = AME / L
units = {"E0_tower": E0, "E0_order0": R(S["e0_order_zero_mev"]), "m_e/f": me / f, "E+=m_e[3][4]/3": me * d3 * d4 / 3,
         "m_e/(q(q-1))": me / (q * (q - 1)), "m_e/hbar_q^2": me / hb ** 2}
out["B"]["U*_MeV"] = nstr(Ustar, 10)
for k, v in units.items():
    out["B"][k] = {"unit_MeV": nstr(v, 10), "U*/unit": nstr(Ustar / v, 8)}
C = {"1/2": R(1, 2), "z_D": q ** 3 / (q ** 2 + 1), "1/4": R(1, 4), "1/q": 1 / q, "y2": y2}
for k, v in C.items():
    B = v * E0 * L; out["C"][k] = {"share": nstr(v, 10), "B_MeV": nstr(B, 10), "err_pct": nstr((B - AME) / AME * 100, 6)}
Path(__file__).with_suffix(".out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default))
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
