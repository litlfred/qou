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
q0 = q_at(); t = mp.cbrt(q0)
ga_ref = mp.mpf("1.2630"); vud_ref = mp.mpf("0.97373")
def qn(k, b): return (b**k - b**-k)/(b - 1/b)
out = {}
for name, b in (("W1_b=q0", q0), ("W2_b=t", t), ("W3_b=t^2", t**2)):
    ga = mp.mpf(5)/3*qn(3, b)/qn(2, b)**2
    h = b - 1/b; vud = mp.sqrt(qn(2, b)**2/(qn(2, b)**2 + 4*h**2))
    ge, ve = (ga-ga_ref)/ga_ref, (vud-vud_ref)/vud_ref
    out[name] = {"b": mp.nstr(b,10), "g_A": mp.nstr(ga,8), "g_A_rel": mp.nstr(ge,4), "V_ud": mp.nstr(vud,8), "V_ud_rel": mp.nstr(ve,4),
                 "passes": bool(abs(ge) < 0.02 and abs(ve) < 0.01)}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({"scriptFile": Path(__file__).name, **out}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
with (_HERE / "weak_parameter.witness.json").open("w", encoding="utf-8") as _wf:
    json.dump(_payload, _wf, indent=1, default=_mpf_strict_json_default)
