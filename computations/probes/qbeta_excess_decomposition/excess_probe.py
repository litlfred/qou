"""Decompose the per-state Q_beta base by E0 form. See PREREGISTRATION.md."""
from qou_substrate.witness import _mpf_strict_json_default
import json, pathlib, sys
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
R = pathlib.Path(__file__).resolve().parents[3]
for p in ("computations", "computations/qbeta", "computations/substrate", "tools/qou-substrate/python"):
    sys.path.insert(0, str(R / p))
from mpmath import mp, mpf
set_compute_dps(60)
import master_atlas_jacobian_80dps as M
import qbeta_e0 as E
import qou_substrate.constants as C
q = mpf(C.Q_50_DIGIT_STR); me = mpf(C.M_E_MEV_STR)
QCOD = mpf("0.7823336")  # comparison only
q2 = q**2
poly = q**12-3*q**10+3*q**8-5*q**6+3*q**4-3*q2+1
eps = abs((q2-1)*poly/(q**4*(q2+1)**3)); per = (q2+1)**3/(3*q**3)
forms = {"order_zero": E.order_zero(q=q, m_e=me), "tower_summed": E.tower_summed(q=q, m_e=me),
         "class_unit": E.class_unit(q=q, m_e=me), "canonical": E.canonical(q=q, m_e=me)}
canon = forms["canonical"]
base = M._qbeta_base_mev_at(me, q)
Freq = QCOD/base
out = {"q0": mp.nstr(q, 20), "per_state": mp.nstr(per, 15), "eps_flavour": mp.nstr(eps, 15),
       "base_mev": mp.nstr(base, 15), "F_required": mp.nstr(Freq, 12), "forms": {}}
for k, v in forms.items():
    b = per*eps*v
    out["forms"][k] = {"E0_mev": mp.nstr(v, 12), "ratio_to_canonical": mp.nstr(v/canon, 12),
                       "base_mev": mp.nstr(b, 12), "F_required": mp.nstr(QCOD/b, 12),
                       "base_vs_Qcodata_pct": mp.nstr((b/QCOD-1)*100, 6)}
best = min(forms, key=lambda k: forms[k])
bb = per*eps*forms[best]
out["best_E0_form"] = best
out["residual_factor_after_best_E0"] = mp.nstr(QCOD/bb, 12)
out["E0_ratio_needed_alone"] = mp.nstr(Freq, 12)
out["E0_ratio_min_over_canonical"] = mp.nstr(forms[best]/canon, 12)
out["P1_E0_spread_ok"] = bool(forms["order_zero"]/canon > mpf("0.9"))
# P2: an E0 form "reaches" the target iff its own base lands within 1 % of Q_codata (F_required ~ 1).
# (First draft compared F_required values against each other, a wrong metric; disclosed in the audit.)
out["P2_none_within_1pct"] = all(abs(QCOD/(per*eps*v)-1) > mpf("0.01") for v in forms.values())
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
(pathlib.Path(__file__).parent/"excess-decomposition.witness.json").write_text(json.dumps(q0_stamped(out, 'proton'), indent=1, default=_mpf_strict_json_default))
