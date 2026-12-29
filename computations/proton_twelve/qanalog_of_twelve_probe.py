"""Preregistered probe (qanalog-of-twelve.prereg.md): is the 12 in the proton identity a q-analogue?

Solve the lepton relation m_mu/m_e = Vol(4_1)/hbar_q^2 (hbar_q = 1 - 1/q) for q_mu at the
CODATA 2022 ratio, form c* = 2 Vol F_Bor(q_mu)/hbar^2 - m_p/m_e, propagate the CODATA
uncertainties, and compare the five candidates fixed in the prereg. Comparison only:
c* never enters a proof, and nothing is fitted.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent)]
import _path_bridge  # noqa: F401,E402
from qou_substrate._witness_io import _mpf_strict_json_default  # noqa: E402
from mpmath import mp, mpf  # noqa: E402
from _precision import set_compute_dps  # noqa: E402

set_compute_dps(60)
from q_parameter import vol_4_1_at  # noqa: E402
from qou_substrate._constants_f64 import (  # noqa: E402
    MASS_RATIO_P_E_STR, MASS_RATIO_MU_E_STR, _P_E, _MU_E)

VOL = vol_4_1_at(mp.dps)
RP, RMU = mpf(MASS_RATIO_P_E_STR), mpf(MASS_RATIO_MU_E_STR)
SP, SMU = mpf(str(_P_E.uncertainty_str if hasattr(_P_E, "uncertainty_str") else _P_E.uncertainty)), \
    mpf(str(_MU_E.uncertainty_str if hasattr(_MU_E, "uncertainty_str") else _MU_E.uncertainty))


def qint(q, n):
    return (q**n - q**(-n)) / (q - 1 / q)


def qfact3(q):
    return qint(q, 1) * qint(q, 2) * qint(q, 3)


def f_bor(q):
    h = q - 1 / q
    trm = abs((4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4))
    return trm * qfact3(q) / q**3


def hbar2(q):
    return (1 - 1 / q) ** 2


def q_mu(rmu):
    # q = 1/(1 - sqrt(Vol/rmu)) solves Vol/hbar^2 = rmu exactly (hbar > 0, q > 1).
    return 1 / (1 - mp.sqrt(VOL / rmu))


def cstar(rp, rmu):
    q = q_mu(rmu)
    return 2 * VOL * f_bor(q) / hbar2(q) - rp


q = q_mu(RMU)
c0 = cstar(RP, RMU)
eps = mpf(10) ** -20
dc_drp = mpf(-1)
dc_drmu = (cstar(RP, RMU + eps) - cstar(RP, RMU - eps)) / (2 * eps)
sig = mp.sqrt((dc_drp * SP) ** 2 + (dc_drmu * SMU) ** 2)

cands = {
    "A: 12": mpf(12),
    "B: 2[3]_q!": 2 * qfact3(q),
    "C: 2[3]_q!/q^3": 2 * qfact3(q) / q**3,
    "D: 2 F_Bor(q)": 2 * f_bor(q),
    "E: 4[3]_q": 4 * qint(q, 3),
}
print(f"q_mu = {mp.nstr(q, 25)}   hbar^2 = {mp.nstr(hbar2(q), 15)}")
print(f"c*   = {mp.nstr(c0, 15)}  sigma = {mp.nstr(sig, 4)}  (dc/d(mu/e) = {mp.nstr(dc_drmu, 6)})")
rows = {}
for k, v in cands.items():
    pull = (v - c0) / sig
    rows[k] = {"c_at_q_mu": mp.nstr(v, 15), "pull_sigma": mp.nstr(pull, 6), "pass": bool(abs(pull) <= 3)}
    print(f"  {k:16s} c = {mp.nstr(v, 15):>20s}   pull = {mp.nstr(pull, 6):>12s} sigma   {'PASS' if abs(pull) <= 3 else 'fail'}")
# q0 stamp: this probe solves q itself from the CODATA 2022 m_mu/m_e, which is
# the canonical muon pin (ideal CAL-2 layer); check that, then stamp it.
from qou_substrate._witness_q0 import _q0_value_for_anchor  # noqa: E402
Q_MUON_PIN = _q0_value_for_anchor("muon")
assert abs(mpf(Q_MUON_PIN) - q) < mpf(10) ** -45, "q_mu is not the canonical muon pin"
(HERE / "qanalog-of-twelve.witness.json").write_text(json.dumps({
    "q0Anchor": "muon", "q0Value": Q_MUON_PIN,
    "q0AnchorReason": ("ideal CAL-2 layer: q is solved from the CODATA 2022 m_mu/m_e, "
                       "the canonical muon pin; the subject is the proton identity at that pin"),
    "prereg": "computations/proton_twelve/qanalog-of-twelve.prereg.md",
    "inputs": {"m_p_over_m_e": MASS_RATIO_P_E_STR, "m_mu_over_m_e": MASS_RATIO_MU_E_STR,
               "source": "CODATA 2022 via qou_substrate", "dps": mp.dps},
    "q_mu": mp.nstr(q, 30), "c_star": mp.nstr(c0, 20), "sigma_c_star": mp.nstr(sig, 6),
    "candidates": rows}, indent=1, ensure_ascii=False, default=_mpf_strict_json_default) + "\n", encoding="utf-8")
