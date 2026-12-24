import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parent))
import _path_bridge as _bridge  # noqa: F401
from mpmath import mp, mpf
from _precision import set_compute_dps
set_compute_dps(max(50, mp.dps))
from q_parameter import Q_50_DIGIT_STR, Q_MP
# Was a bare float64 literal 1.109978033355325x — a value that is NEITHER pin,
# 495 ppb from proton and 506 ppb from muon, i.e. ~44x the ~11.5 ppb mu-p
# substrate tension. It was also float64 in a computations/ script, which
# AGENTS.md forbids outright. Both are fixed by reading the declared pin.

q0 = Q_MP
h = q0 - 1/q0
dim_q = q0 + 1/q0
hbar_q = (q0 - 1)/q0
print(f"q0: {q0}, h: {h}, dim_q: {dim_q}, hbar_q: {hbar_q}")

# L_pred for H2O (loaded live from hbond-categorical-action.witness.json)
import json as _json
_hb_w = _json.loads((_Path(__file__).resolve().parent / "hbond-categorical-action.witness.json").read_text(encoding="utf-8"))
L_pred = float(_hb_w["data"]["H2O_L_pred_kJmol"])  # kJ/mol
print(f"L_pred: {L_pred} kJ/mol")

# Try to find 369 K
T_boil_1 = L_pred * 1000 / (dim_q * _NI.R_GAS_J_PER_MOL_K_5DP)
print(f"L_pred * 1000 / (dim_q * R) = {T_boil_1} K")

T_boil_2 = L_pred / hbar_q
print(f"L_pred / hbar_q = {T_boil_2}")

T_boil_3 = (L_pred * 1000 / _NI.R_GAS_J_PER_MOL_K_5DP) / (dim_q / hbar_q)
print(f"(L_pred * 1000 / R) / (dim_q / hbar_q) = {T_boil_3} K")

# Let's brute force the factor connecting L_pred to 369
factor = (L_pred * 1000) / 369
print(f"Required Delta S_vap for 369 K: {factor} J/(mol K)")

print(f"Is it R * dim_q / hbar_q? {_NI.R_GAS_J_PER_MOL_K_5DP * dim_q / hbar_q}")
