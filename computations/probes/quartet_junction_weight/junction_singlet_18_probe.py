"""18-strand singlet junction ratios J0(2,2)/b and J0(2,4)/b from the recorded chain M0 values.

Producer for junction-singlet-18.witness.json (which had none). Inputs are the two committed
witness-side files written by the singlet engine and the 12-strand singlet probe:
singlet_M0_values_2_4_6.json (M0 of the 2-, 4- and 6-nucleon chains) and
junction-singlet.witness.json (the pair scale b). Exact reading, mpf arithmetic, no AME value.
"""
import json
import os

import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import q0_stamped

HERE = os.path.dirname(os.path.abspath(__file__))
set_compute_dps(40)

M0 = {k: mp.mpf(v) for k, v in json.load(open(os.path.join(HERE, "singlet_M0_values_2_4_6.json"))).items()}
b = mp.mpf(json.load(open(os.path.join(HERE, "junction-singlet.witness.json")))["result"]["b_pair_scale"])
J22 = 2 * M0["2"] - M0["4"]
J24 = M0["2"] + M0["4"] - M0["6"]
res = {
    "J0_22_over_b": mp.nstr(J22 / b, 12),
    "J0_24_over_b": mp.nstr(J24 / b, 12),
    "J0_24_over_J0_22": mp.nstr(J24 / J22, 12),
    "M0": {k: mp.nstr(v, 20) for k, v in M0.items()},
}
print(json.dumps(res, indent=1, default=_mpf_json_default))
out = {"probe": "quartet_junction_weight/singlet_18", "prereg": "PREREGISTRATION-singlet.md @37ac723f3", "result": res}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
with open(os.path.join(HERE, "junction-singlet-18.witness.json"), "w") as fh:
    json.dump(_payload, fh, indent=1, default=_mpf_json_default)
