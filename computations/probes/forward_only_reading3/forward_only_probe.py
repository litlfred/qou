from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped
import sys, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
H = Path(__file__).resolve().parent
[sys.path.insert(0, str(p)) for p in (H.parents[1], H.parents[1] / "substrate", H.parents[2] / "tools" / "qou-substrate" / "python")]
import mpmath as mp
from q_parameter import Q_MP as q
set_compute_dps(50)
s1 = mp.matrix([[q, 0], [0, -1/q]])
s2 = mp.matrix([[-1/(q*(q**2+1)), 1], [(q**2-q+1)*(q**2+q+1)/(q**2+1)**2, q**3/(q**2+1)]])
V = s1 * s2**-1
R = s1**-1 * s2
def tr(M): return M[0,0] + M[1,1]
out = []
for m in range(1, 7):
    f, r = tr(V**m), tr(R**m)
    out.append({"m": m, "forward": mp.nstr(f, 12), "reversed": mp.nstr(r, 12), "fwd_ok": bool(f >= 0), "rev_ok": bool(r >= 0)})
pat_diff = any(o["fwd_ok"] != o["rev_ok"] for o in out)
res = {"rows": out, "pattern_differs": pat_diff, "supports_forward_forced": any(o["fwd_ok"] and not o["rev_ok"] for o in out)}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(res, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); (H / "forward-only-reading3.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_strict_json_default))
