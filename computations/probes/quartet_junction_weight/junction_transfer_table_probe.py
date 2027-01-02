"""Lowest-spin junction table J(a,b)/b_pair for a+b <= 12 (up to 36 strands) from transfer_engine.py (exact transfer-matrix sums).
Cross-check: M(1..7) agree with the column-wise engine's values (lowspin_M_values_*) to 20 digits.
J(4,4) (24 strands) was seen before it could be preregistered (M(8) was printed first); it is an unregistered observation.
Exact reading, no AME value."""
from qou_substrate.precision import set_compute_dps  # noqa: E402
import json, os, glob
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default as _j
from qou_substrate.witness import q0_stamped
HERE = os.path.dirname(os.path.abspath(__file__)); set_compute_dps(40)
T = {int(k): mp.mpf(v) for k, v in json.load(open(os.path.join(HERE, "transfer_M_values_1_2_3_4_5_6_7_8_9_10_11_12_dps85.json"))).items()}
C = {}
for f in glob.glob(os.path.join(HERE, "lowspin_M_values_*_dps85.json")):
    C.update({int(k): mp.mpf(v) for k, v in json.load(open(f)).items()})
maxdiff = max(abs(T[m] - C[m]) for m in C)
assert maxdiff < mp.mpf(10) ** -20, maxdiff
b = mp.mpf(json.load(open(os.path.join(HERE, "junction-singlet.witness.json")))["result"]["b_pair_scale"])
tab = {f"{a},{c}": mp.nstr((T[a] + T[c] - T[a + c]) / b, 10) for a in range(1, 7) for c in range(a, 13 - a) if a + c <= 12}
res = {"J_over_b": tab, "max_abs_diff_vs_column_engine_M1_to_M7": mp.nstr(maxdiff, 5)}
print(json.dumps(res, indent=1, default=_j))
out = {"probe": "quartet_junction_weight/transfer_table", "result": res}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
json.dump(_payload, open(os.path.join(HERE, "junction-transfer-table.witness.json"), "w"), indent=1, default=_j)
