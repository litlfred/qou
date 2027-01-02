import os as _os_rr  # repo-relative paths, not one machine's checkout (qou-pa02)
_REPO = _os_rr.path.abspath(_os_rr.path.join(_os_rr.path.dirname(_os_rr.path.abspath(__file__)), *['..'] * 3))
import sys, json
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, _os_rr.path.join(_REPO, "tools/qou-substrate/python"))
from qou_substrate.precision import set_compute_dps; set_compute_dps()
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (qou-rlqb)
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)
q0 = q_at(); t = mp.cbrt(q0); bottle = mp.mpf("878.4")
qn = lambda k, b: (b**k - b**-k)/(b - 1/b)
def gA(arm, b): 
    r = qn(3, b)/qn(2, b)**2
    return (mp.mpf(5)/3*r) if arm == "5/3" else ((3 - 4/qn(3, b))*r)
def V2(b): h = b - 1/b; return qn(2, b)**2/(qn(2, b)**2 + 4*h**2)
tau0 = {"5/3": mp.mpf("895.33"), "sharedG": mp.mpf("878.58")}
def tau(arm, b): return tau0[arm]*V2(q0)*(1+3*gA(arm, q0)**2)/(V2(b)*(1+3*gA(arm, b)**2))
out = {}
for arm in tau0:
    for name, b in (("q0", q0), ("t", t), ("t^2", t**2)):
        v = tau(arm, b); out[f"{arm}_b={name}"] = {"tau_s": mp.nstr(v,7), "rel_vs_bottle": mp.nstr((v-bottle)/bottle,4), "passes": bool(abs(v-bottle) <= bottle/100)}
    e = mp.mpf("1e-6")
    out[f"A1_dlntau_dlnb_{arm}"] = mp.nstr((mp.log(tau(arm, q0*(1+e))) - mp.log(tau(arm, q0*(1-e))))/(mp.log(1+e)-mp.log(1-e)), 6)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({"scriptFile": Path(__file__).name, **out}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
with (_HERE / "taun_arms.witness.json").open("w", encoding="utf-8") as _wf:
    json.dump(_payload, _wf, indent=1, default=_mpf_strict_json_default)
