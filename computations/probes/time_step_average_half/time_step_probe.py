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
Dp, Dm, h = q - 1, 1 - 1 / q, q - 1 / q
prem = Dp / 2
c = {"F1_h/2": h / 2, "F2_signed_mean": (Dp - Dm) / 2, "F3_harmonic": Dp * Dm / h, "F4_geometric": mp.sqrt(Dp * Dm),
     "F5_arith_mean": (Dp + Dm) / 2, "F6_forward_with_zero_backward": Dp / 2,
     "F7_weighted": (Dp * Dp / h + Dm * Dm / h)}
out = {"premise": mp.nstr(prem, 20)}
for k, v in c.items():
    out[k] = {"value": mp.nstr(v, 20), "ratio_to_premise": mp.nstr(v / prem, 10), "hit": bool(abs(v - prem) < mp.mpf(10) ** -20)}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
print(json.dumps(out, indent=1, default=_mpf_strict_json_default)); (H / "time-step-average.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_strict_json_default))
