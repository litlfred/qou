"""The three calibration lengths: classify the CAL-2 length candidates (scope a).

Preregistration: docs/audits/length-dimensional/2026-12-14-cal-lengths-preregistration.md
(committed e36e031ce before this script first ran).

Exact in Q(q) with sympy where the corpus gives a closed form; numbers with mpmath at the precision module's dps
only at the comparison boundary. Measured values appear only in COMPARE and never feed a
q-function.
"""
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys

import mpmath as mp
import sympy as sp

from qou_substrate.precision import set_compute_dps

set_compute_dps()
q = sp.symbols("q", positive=True)
h = q - 1 / q
hbar_q = 1 - 1 / q
zD = q**3 / (q**2 + 1)

# Corpus closed forms (functions of q alone; m_e = 1 units).
net_S = h**2 / 2 - h                                       # epsNPq, Delta_S counit
QA = (q**2 - 2 * q - 1) * (q + 1) / (2 * q**3)              # Form A Q_beta / m_e (sign dropped by abs)
E0 = sp.simplify(sp.Abs(QA) / sp.Abs(net_S))               # order-zero E0 / m_e, so that Q_A = |net| E0
trD = h**2 / 2 - h * zD                                    # tr_M^z(Delta_S) at z_D (affine in z)
Qbeta_zD = sp.Abs(trD) * E0                                # ruled 2026-09-08 cell, Q_beta / m_e
VOL41 = 2 * sp.Symbol("Cl2_pi_3")                          # Vol(4_1) = 2 Cl_2(pi/3), kept symbolic

f = {
    "L-beta": 1 / Qbeta_zD,
    "L-mu": hbar_q**2 / VOL41,
    "L-eps": q * (q - 1),
}

from qou_substrate.constants import Q_MP as Q0  # noqa: E402  (proton pin, full precision; reference-literal ratchet)
CL2 = mp.clsin(2, mp.pi / 3)

def at_q0(expr):
    e = expr.subs(sp.Symbol("Cl2_pi_3"), sp.Float(str(CL2), mp.mp.dps))
    return mp.mpf(str(sp.N(e.subs(q, sp.Float(str(Q0), mp.mp.dps)), mp.mp.dps)))

# The Form C prediction is read from the witness that reports it, not typed (reference-literal ratchet).
_W100 = json.loads((__import__("pathlib").Path(__file__).resolve().parents[2] / "per-observable-100x-status.witness.json").read_text())
ALPHA_INV_FORMC = mp.mpf(str(next(r["arms"]["additive_C_bloch_b3"]["pred_MeV"]
                                  for r in _W100["data"]["rows"] if "additive_C_bloch_b3" in r.get("arms", {}))))

# COMPARISON BOUNDARY: measured values (CODATA 2022, AME 2020, PDG) only below this line.
COMPARE = {
    "lambda_C_fm": mp.mpf("386.15926744"),
    "m_e_MeV": mp.mpf("0.51099895069"),
    "m_mu_over_m_e": mp.mpf("206.7682827"),
    "alpha_inv_codata": mp.mpf("137.035999177"),
    "alpha_inv_formC": ALPHA_INV_FORMC,           # ACCURACY.md Form C prediction (Conditional), read from its witness
    "Qbeta_n_MeV": mp.mpf("0.78233"),
    "Qbeta9_MeV": mp.mpf("0.28869"),               # ruling 2026-12-03, nine-strand, corpus value
    "m_pi_MeV": mp.mpf("139.57039"),
}

lamC = COMPARE["lambda_C_fm"]
rows = {}
for k, expr in f.items():
    val = at_q0(expr)
    rows[k] = {"f_symbolic": str(sp.simplify(expr)), "f_at_q0": mp.nstr(val, 15), "length_fm": mp.nstr(val * lamC, 12)}
rows["L-beta9"] = {"f_symbolic": "corpus value only", "f_at_q0": mp.nstr(COMPARE["m_e_MeV"] / COMPARE["Qbeta9_MeV"], 15),
                   "length_fm": mp.nstr(lamC * COMPARE["m_e_MeV"] / COMPARE["Qbeta9_MeV"], 12)}
rows["L-a0"] = {"f_symbolic": "1/alpha(q) (Form C, Conditional)", "f_at_q0": mp.nstr(COMPARE["alpha_inv_formC"], 15),
                "length_fm": mp.nstr(lamC * COMPARE["alpha_inv_formC"], 12)}

targets = {
    "L-beta": lamC * COMPARE["m_e_MeV"] / COMPARE["Qbeta_n_MeV"],
    "L-beta9": lamC * COMPARE["m_e_MeV"] / COMPARE["Qbeta_n_MeV"],
    "L-mu": lamC / COMPARE["m_mu_over_m_e"],
    "L-a0": lamC * COMPARE["alpha_inv_codata"],
    "L-eps": None,
}
for k, t in targets.items():
    rows[k]["comparison_target_fm"] = None if t is None else mp.nstr(t, 12)
    if t is not None:
        rows[k]["rel_error"] = mp.nstr(mp.mpf(rows[k]["length_fm"]) / t - 1, 6)

checks = {
    "E0_closed_form": str(E0),
    "Qbeta_zD_MeV": mp.nstr(at_q0(Qbeta_zD) * COMPARE["m_e_MeV"], 12),   # expect 0.4447004085
    "Qbeta_A_MeV": mp.nstr(at_q0(sp.Abs(QA)) * COMPARE["m_e_MeV"], 12),  # expect 0.7836458274
    "CAL1_lambda_C_fm": mp.nstr(lamC, 12),
    "CAL3_lambdabar_pi_fm": mp.nstr(lamC * COMPARE["m_e_MeV"] / COMPARE["m_pi_MeV"], 12),
    "CAL3_over_CAL1": mp.nstr(COMPARE["m_e_MeV"] / COMPARE["m_pi_MeV"], 12),
}
out = {"rows": rows, "checks": checks}
json.dump(out, sys.stdout, indent=1, default=_mpf_strict_json_default)
print()
