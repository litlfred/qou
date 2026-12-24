#!/usr/bin/env python3
"""Pass 11 (preregistered): antineutrino framing size and sign from the corpus words. F_req comparison only."""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent; ROOT = HERE.parents[2]
for p in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
writhe = lambda word: sum(1 if g > 0 else -1 for g in word)
nu, nubar = [1], [-1]                       # ChiralFermionBraidWords: nu_e = sigma_1, nu-bar_e = sigma_1^-1
w_nubar, w_nu = writhe(nubar), writhe(nu)
q = sp.symbols("q", positive=True); a = q**-2
readings = {"direct a^w(nubar)": a**w_nubar, "carried_away a^-w(nubar)": a**(-w_nubar), "empty_word w=0": sp.Integer(1)}
from qou_substrate.constants import q_at
from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN
q0 = q_at(); t = (q0 + 1 / q0) / 2
W = json.load(open(ROOT / "computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
Q0 = mp.mpf(W["Q_beta_MeV"]); me = +_CODATA_M_E
Fr = (mp.mpf(str(MN)) - mp.mpf(str(MP)) - me) / Q0
ev = lambda e: mp.mpf(str(sp.N(e.subs(q, sp.Float(str(q0), 60)), 50)))
H2 = {k: mp.nstr(100 * (ev(v) * t**3 / Fr - 1), 6) for k, v in readings.items()}
betaplus = a**(-w_nu)
H3 = {"betaplus_factor": str(betaplus), "is_bar_image": sp.simplify(readings["carried_away a^-w(nubar)"].subs(q, 1 / q) - betaplus) == 0}
res = {"H1": {"w_nu": w_nu, "w_nubar": w_nubar, "size_G1": abs(w_nubar), "size_G2": 0},
       "H2_residual_pct": H2, "H3": H3}
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
