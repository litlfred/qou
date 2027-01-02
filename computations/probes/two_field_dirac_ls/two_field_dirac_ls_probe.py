from qou_substrate.witness import _mpf_strict_json_default
import sys, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from pathlib import Path
H = Path(__file__).resolve().parent
[sys.path.insert(0, str(p)) for p in (H.parents[1], H.parents[1] / "substrate", H.parents[2] / "tools" / "qou-substrate" / "python")]
import mpmath as mp
from q_parameter import Q_MP as q
set_compute_dps(50)
prem = (q - 1) / 2
out = {}
for name, k in (("K1", q**-2 * (q - 1)), ("K2", q - 1)):
    out[name] = {"kappa": mp.nstr(k, 20), "in_window_0.05_0.08": bool(mp.mpf("0.05") <= k <= mp.mpf("0.08")),
                 "factor_to_premise": mp.nstr(k / prem, 10), "equals_premise": bool(abs(k - prem) < mp.mpf(10) ** -20)}
out["premise"] = mp.nstr(prem, 20)
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
print(json.dumps(out, indent=1, default=_mpf_strict_json_default)); (H / "two-field-dirac-ls.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_strict_json_default))
