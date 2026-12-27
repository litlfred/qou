"""Prereg 19: unit eps trials. AME-derived window only as comparison."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import q0_stamped
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as TB
from q_parameter import q_at
from codata_constants import M_E_MEV
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
summ = json.load(open(os.path.join(COMPD, "mass-table-comprehensive.witness.json")))["data"]["summary"]
q = q_at(85)
ev = TB.TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=60)
n = lambda k: (q**k-q**-k)/(q-1/q)
d27 = n(3)**2*n(6)/n(2); y11 = q**2/(q**2+1)**2
bp, wl = ev.b_pair_mev, ev.w_like_ratio
E = {"E1": bp*wl/4, "E2": bp*wl*y11, "E3": bp*y11}
lo, hi = mp.mpf("12.80"), mp.mpf("13.92")
r = {"dimq27": mp.nstr(d27,10), "b_pair": mp.nstr(bp,10), "w_like": mp.nstr(wl,10)}
for k, e in E.items():
    L = d27*e
    r[k] = {"eps": mp.nstr(e,8), "level_MeV": mp.nstr(L,8), "in_window": bool(lo <= L <= hi)}
print(json.dumps(r, indent=1, default=_mpf_strict_json_default)); json.dump(q0_stamped(r, "proton"), open(os.path.join(HERE, "eps.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
