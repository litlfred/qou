#!/usr/bin/env python3
# polynomial_q_not_applicable: probe; exact Q(q) forms from S1, Arb balls for b1 (production code).
"""S4: the V(2)^3 spin gap in the production bond's own normalisation (preregistration-S4.md).

U = m_e (1+q)/hbar_q^3 is the production pair-weight unit (TetrahedralSimplicialEvaluator).
Delta_w = ln(r0/r1) from the exact S1 forms; F = 5/4 from S2.  Measured values: comparison only.
"""
import json
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT / "computations"), str(ROOT / "tools/qou-substrate/python")]
import _path_bridge  # noqa: E402,F401
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    TetrahedralSimplicialEvaluator, compute_k2_slot1_invariants)
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402

set_compute_dps(50)
q = sp.Symbol("q")
forms = json.loads((HERE / "s1-channel-ratios.result.json").read_text())
r0, r1 = sp.sympify(forms["0"]), sp.sympify(forms["1"])
F = Fraction(5, 4)
from codata_constants import M_E_MEV  # noqa: E402  (production arm_4 uses the same m_e)
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION  # noqa: E402  AME2020 (reference-literal ratchet)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
m_e = mp.mpf(str(M_E_MEV))


def dw(qv):
    qr = sp.Rational(str(qv)) if not isinstance(qv, Fraction) else sp.Rational(qv.numerator, qv.denominator)
    return mp.log(mp.mpf(sp.N(r0.subs(q, qr) / r1.subs(q, qr), 60)))


def unit(qv):
    qv = mp.mpf(qv)
    return m_e * (1 + qv) / (1 - 1 / qv) ** 3


out = {"m_e_MeV": str(m_e)}
# S4a: order of b1
ser = []
for k in (100, 200, 400):
    qv = mp.mpf(1) + mp.mpf(1) / k
    b1 = compute_k2_slot1_invariants(qv, work_dps=50)["b1_k2_markov"]
    ser.append((k, b1 / (qv - 1) ** 4))
out["S4a_b1_over_h4"] = {str(k): mp.nstr(v, 15) for k, v in ser}
d1, d2 = ser[0][1] - ser[1][1], ser[1][1] - ser[2][1]
out["check1_converges"] = bool(abs(d2) < abs(d1) and 1.6 < abs(d1 / d2) < 2.5)

# S4b at q near 1 and at q0
qs = mp.mpf(1) + mp.mpf(1) / 400
lim = 32 * m_e / 9
v = unit(qs) * dw(Fraction(401, 400))
out["check2_Udw_near_1"] = {"value": mp.nstr(v, 12), "target_32me_over_9": mp.nstr(lim, 12),
                            "pass": bool(abs(v / lim - 1) < mp.mpf("0.02"))}
q0 = q_at(50)
q0r = Fraction(str(mp.nstr(q0, 45)))
U0 = unit(q0)
dw0 = dw(q0r)
gap14N = U0 * mp.mpf(F.numerator) / F.denominator * dw0
deut = U0 * mp.mpf("0.0079585")  # S3 table channel weight (impact map), probe input
out["S4b"] = {"q0": mp.nstr(q0, 20), "U_MeV": mp.nstr(U0, 12), "dw_q0": mp.nstr(dw0, 15),
              "gap_14N_MeV": mp.nstr(gap14N, 10), "deuteron_channel_MeV": mp.nstr(deut, 10)}
cmp14, cmpd = mp.mpf("2.313"), AME_B_DEUTERON_MEV_VALIDATION  # comparison only
out["S4b_comparison_only"] = {"14N_ratio_pred_over_meas": mp.nstr(gap14N / cmp14, 6),
                              "deuteron_ratio_pred_over_meas": mp.nstr(deut / cmpd, 6),
                              "within_5x_14N": bool(mp.mpf(1) / 5 < gap14N / cmp14 < 5)}
req14, reqd = cmp14 / (F.numerator * dw0 / F.denominator), cmpd / mp.mpf("0.0079585")
out["S4c"] = {"U_req_14N_MeV": mp.nstr(req14, 8), "U_req_deuteron_MeV": mp.nstr(reqd, 8),
              "ratio": mp.nstr(max(req14, reqd) / min(req14, reqd), 6)}
# check 3
ev = TetrahedralSimplicialEvaluator(q0, m_e, mp.mpf(938), max_a=4)
b1q0 = compute_k2_slot1_invariants(q0, work_dps=50)["b1_k2_markov"]
out["check3_bpair"] = {"probe": mp.nstr(U0 * b1q0, 30), "production": mp.nstr(ev.b_pair_mev, 30),
                       "pass": bool(abs(U0 * b1q0 - ev.b_pair_mev) < mp.mpf(10) ** -30 * ev.b_pair_mev)}
out["production_b_pair_MeV"] = mp.nstr(ev.b_pair_mev, 12)
out["production_w_like_over_pn"] = mp.nstr(ev.w_like_ratio, 12)
(HERE / "s4-production-unit.result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
