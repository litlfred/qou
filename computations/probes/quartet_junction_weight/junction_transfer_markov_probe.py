"""Unprojected (all-sector Markov weight) junction series J(a,b)/b_pair from transfer_engine.py, a+b <= 12.
Cross-check against the committed dense-engine values (junction-block-size*.witness.json) to 12 digits."""
from qou_substrate.precision import set_compute_dps  # noqa: E402
import json, os
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default as _j
from qou_substrate.witness import q0_stamped
HERE = os.path.dirname(os.path.abspath(__file__)); set_compute_dps(40)
M = {int(k): mp.mpf(v) for k, v in json.load(open(os.path.join(HERE, "transfer_M1markov_1_2_3_4_5_6_7_8_9_10_11_12_dps85.json"))).items()}
J = lambda a, c: M[a] + M[c] - M[a + c]
ref = json.load(open(os.path.join(HERE, "junction-block-size-m5.witness.json")))["result"]
J11 = J(1, 1)
for key, (a, c) in {"J12_over_J11": (1, 2), "J22_over_J11": (2, 2), "J13_over_J11": (1, 3), "J14_over_J11": (1, 4), "J23_over_J11": (2, 3)}.items():
    assert abs(J(a, c) / J11 - mp.mpf(ref[key])) < mp.mpf(10) ** -11, key
tab = {f"{a},{c}": mp.nstr(J(a, c) / J11, 10) for a in range(1, 7) for c in range(a, 13 - a) if a + c <= 12}
res = {"J_over_J11_equals_over_b_pair": tab, "checked_against_dense_engine": "J12,J22,J13,J14,J23 over J11 to 11 digits"}
print(json.dumps(res, indent=1, default=_j))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({"probe": "quartet_junction_weight/transfer_markov", "result": res}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
json.dump(_payload, open(os.path.join(HERE, "junction-transfer-markov.witness.json"), "w"), indent=1, default=_j)
