import os as _os_rr  # repo-relative paths, not one machine's checkout (qou-pa02)
_REPO = _os_rr.path.abspath(_os_rr.path.join(_os_rr.path.dirname(_os_rr.path.abspath(__file__)), *['..'] * 3))
import sys, json
sys.path.insert(0, _os_rr.path.join(_REPO, "tools/qou-substrate/python"))
from qou_substrate.precision import set_compute_dps; set_compute_dps()
import os, mpmath as mp
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at(mp.mp.dps)
n = lambda k: (q**k - q**-k)/(q - q**-1)
y11 = q**2/(q**2+1)**2; y2 = 1-y11
sym = n(5)/(n(2)*n(4)); anti = n(3)/(n(2)*n(4))
rel = lambda a, b: abs(a-b)/b
d6 = n(4)*n(3)/n(2)
r = {"sym_share": mp.nstr(sym,10), "anti_share": mp.nstr(anti,10),
 "U1_sym_vs_y2_rel": mp.nstr(rel(sym,y2),5), "U1_anti_vs_y11_rel": mp.nstr(rel(anti,y11),5),
 "dimq6": mp.nstr(d6,10), "two_n3": mp.nstr(2*n(3),10), "U2_rel": mp.nstr(rel(d6,2*n(3)),5)}
r["U1_pass"] = bool(rel(sym,y2)<0.02 and rel(anti,y11)<0.02); r["U2_pass"] = bool(rel(d6,2*n(3))<0.01)
r["U3_pass"] = False if not r["U1_pass"] else None
print(json.dumps(r, indent=1, default=_mpf_strict_json_default)); json.dump(q0_stamped(r, "proton"), open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "su4.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
