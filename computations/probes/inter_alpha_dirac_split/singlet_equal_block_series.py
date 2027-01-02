"""Singlet (j=0) equal-block junction J0(m,m)/b for m=1..6 from committed transfer-engine M values. Exact reading, no AME.
Cross-check: transfer M(2)=singlet M0(2), M(4)=M0(4) (singlet_M0_values_2_4_6.json) to 15 digits."""
import json, os, mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj  # noqa: E402,F401
from qou_substrate.witness import _mpf_strict_json_default as _j, q0_stamped
set_compute_dps(40)
Q = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "quartet_junction_weight")
T = {int(k): mp.mpf(v) for k, v in json.load(open(f"{Q}/transfer_M_values_1_2_3_4_5_6_7_8_9_10_11_12_dps85.json")).items()}
S = {int(k): mp.mpf(v) for k, v in json.load(open(f"{Q}/singlet_M0_values_2_4_6.json")).items()}
b = mp.mpf(json.load(open(f"{Q}/junction-singlet.witness.json"))["result"]["b_pair_scale"])
assert all(abs(T[m] - S[m]) < mp.mpf(10)**-15 for m in S)
res = {f"J0({m},{m})/b": mp.nstr((2*T[m]-T[2*m])/b, 10) for m in range(1, 7)}
print(json.dumps(res, indent=1, default=_mpfj))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(dict(probe="inter_alpha_dirac_split/singlet_equal_block_series", result=res), "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
_awj(os.path.join(os.path.dirname(os.path.abspath(__file__)), "singlet-equal-block-series.witness.json"), _payload, indent=1, default=_j)
