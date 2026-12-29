#!/usr/bin/env python3
"""Electron mass origin probe (preregistered in
docs/audits/2026-12-04-electron-mass-origin-preregistration.md, commit 19d47147e).

m_e is CAL-1, so only dimensionless ratios containing m_e can be model output.
P1: y_e^QOU = sqrt2/((m_p/m_e) N_v) on the conditional Bring-Schwinger v (a Reading).
P2: corpus electron weights over the algebraic Planck mass vs m_e/M_Pl (diagnostic).
P3: required q0-exponent and e-folds for the hierarchy (report only, no search).
P4: tau_e(q0) sanity.
P5: reverse calibration m_e = 2 R_inf h c / alpha_QOU^2 (addendum).
P6: localisation coefficient required of the electron, report only (addendum).
Comparison data (CODATA 2022) enter no formal statement. mpmath, 60 dps, no float.
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import json
import pathlib
import sys

import mpmath as mp
from qou_substrate.witness import atomic_write_json

ROOT = pathlib.Path(__file__).resolve().parents[2]
for _p in (ROOT / "computations" / "substrate", ROOT / "computations"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))
from _precision import set_compute_dps  # noqa: E402

set_compute_dps(max(60, mp.mp.dps))
W = json.loads((ROOT / "computations/probes/electroweak-bring-schwinger-bridge.witness.json").read_text())
q = mp.mpf(W["q0Value"])
fp = W["data"]["electroweak_vev_fixed_point"]
Nv_pred = mp.mpf(fp["N_v_fixed_point_pred"])
Nv_exp = mp.mpf(fp["N_v_exp_v_over_mp"])

# CODATA 2022 comparison values
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)
MP_ME = mp.mpf(_codata_value("proton-electron mass ratio"))
import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
_cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
ME_MEV = +_CODATA_M_E
MPL_GEV = mp.mpf("1.220890e19")  # Planck mass energy, CODATA 2022

out = {}
ok = True

# P1
ye_qou = mp.sqrt(2) / (MP_ME * Nv_pred)
ye_sm = mp.sqrt(2) / (MP_ME * Nv_exp)
rel_ppb = (ye_qou / ye_sm - 1) * mp.mpf(10) ** 9
nv_ppb = (Nv_pred / Nv_exp - 1) * mp.mpf(10) ** 9
# The y_e gap is RECORDED, not asserted (owner card 2026-12-22, "Record, don't assert"),
# as the vev bridge records N_v since the sigma = +1 ruling (2026-12-19). Only the exact
# identity rel = -nv * N_exp/N_pred is asserted.
p1 = abs(rel_ppb + nv_ppb * Nv_exp / Nv_pred) < mp.mpf("0.01")
out["P1"] = {"y_e_QOU": mp.nstr(ye_qou, 15), "y_e_SM_tree": mp.nstr(ye_sm, 15),
             "rel_ppb": mp.nstr(rel_ppb, 8), "N_v_rel_ppb": mp.nstr(nv_ppb, 8), "held": bool(p1)}
ok &= p1

# P2
hb = 1 - 1 / q
mPalg = (q - 1) ** 2 / q ** mp.mpf("1.5")
weights = {
    "tau_e": q ** 3 * (q ** 4 + 1) / (q ** 2 + 1) ** 2,
    "q(q-1)": q * (q - 1),
    "1/(q(q-1))": 1 / (q * (q - 1)),
    "Li2(q^-2)/hbar^2": mp.polylog(2, q ** -2) / hb ** 2,
}
target = ME_MEV * mp.mpf(10) ** -3 / MPL_GEV
p2 = True
rat = {}
for k, w in weights.items():
    r = w / mPalg
    rat[k] = mp.nstr(r, 8)
    p2 &= mp.mpf(10) ** -6 <= r <= mp.mpf(10) ** 6
min_gap = min(abs(mp.log10(mp.mpf(v) / target)) for v in rat.values())
out["P2"] = {"m_P_alg": mp.nstr(mPalg, 10), "W_over_mP": rat, "m_e_over_M_Pl_measured": mp.nstr(target, 8),
             "min_orders_of_magnitude_gap": mp.nstr(min_gap, 6), "held": bool(p2 and min_gap > 16)}
ok &= p2 and min_gap > 16

# P3
efolds = mp.log(1 / target)
out["P3"] = {"e_folds": mp.nstr(efolds, 10), "N_star_q0_exponent": mp.nstr(efolds / mp.log(q), 10)}

# P4
p4 = abs(weights["tau_e"] - mp.mpf("0.6912")) < mp.mpf("0.00005")
out["P4"] = {"tau_e": mp.nstr(weights["tau_e"], 15), "held": bool(p4)}
ok &= p4

# P5 reverse calibration (alpha^-1 values from ACCURACY.md section 3.3, CODATA 2022)
AINV_MEAS = mp.mpf("137.035999177")
# reference-literal-intentional: FormB / FormC are the model's own alpha^-1 predictions quoted from
# ACCURACY.md section 3.3 (the subject of this reverse calibration), not CODATA reference values.
AINV = {"FormB": mp.mpf("137.035999127"), "FormC": mp.mpf("137.035999174")}
expect = {"FormB": mp.mpf("-0.730"), "FormC": mp.mpf("-0.044")}
p5 = True
p5o = {}
for k, a in AINV.items():
    d = ((a / AINV_MEAS) ** 2 - 1) * mp.mpf(10) ** 9
    p5o[k + "_me_rev_rel_ppb"] = mp.nstr(d, 8)
    p5 &= abs(d - expect[k]) < mp.mpf("0.005")
p5o["held"] = bool(p5)
out["P5"] = p5o
ok &= p5

# P6 requirement: tau_e = 1/(2 q^2 W_e) in units with hbar_q c_q = 1/q
cq = 1 / (q - 1)
assert abs(hb * cq - 1 / q) < mp.mpf(10) ** -50
We = q * (q - 1)
out["P6"] = {"hbar_q_c_q": mp.nstr(hb * cq, 15), "W_e_U1": mp.nstr(We, 15),
             "tau_e_required": mp.nstr(1 / (2 * q ** 2 * We), 15)}

out["q0"] = mp.nstr(q, 20)
out["allHeld"] = bool(ok)
for key, val in out.items():
    print(key, val)
atomic_write_json(ROOT / "computations/probes/electron-mass-origin-probe.witness.json",
                  {"description": "electron mass origin probe; see docs/audits/2026-12-04-electron-mass-origin.md",
                   "q0Anchor": "proton", "q0Value": W["q0Value"], "dps": 60, "data": out})
sys.exit(0 if ok else 1)
