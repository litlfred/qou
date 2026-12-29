import os as _os_rr  # repo-relative paths, not one machine's checkout (qou-pa02)
_REPO = _os_rr.path.abspath(_os_rr.path.join(_os_rr.path.dirname(_os_rr.path.abspath(__file__)), *['..'] * 3))
import sys
sys.path.insert(0, _os_rr.path.join(_REPO, "tools/qou-substrate/python"))
from qou_substrate.precision import set_compute_dps; set_compute_dps()
import json, os, mpmath as mp
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at(mp.mp.dps)
y11 = q**2/(q**2+1)**2; y2 = 1-y11
e = mp.mpf("2.953"); AME_d = mp.mpf("2.2246")  # ruled bond e (PR 13741)
rel = lambda x: abs(x-AME_d)/AME_d
T1 = e*y11; T2 = e*y2
# count test: 27 symmetric share vs y2 (from PR 13730): 1.05 %
count_rel_y2 = mp.mpf("0.0105"); count_rel_y11 = abs(mp.mpf("0.7606")-y11)/y11
res = {
 "y11": mp.nstr(y11,10), "y2": mp.nstr(y2,10),
 "T1_isospin_deuteron_rel": mp.nstr(rel(T1),6),
 "T2_spin_deuteron_rel": mp.nstr(rel(T2),6),
 "count_like_pair_vs_y2_rel": mp.nstr(count_rel_y2,4),
 "count_like_pair_vs_y11_rel": mp.nstr(count_rel_y11,4),
 "isospin_passes_both": bool(rel(T1)<0.01 and count_rel_y2<0.02),
 "spin_passes_both": bool(rel(T2)<0.01 and count_rel_y11<0.02),
}
res["T3_exactly_one"] = res["isospin_passes_both"] != res["spin_passes_both"]
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
json.dump(q0_stamped(res, "proton"), open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "doublet.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
