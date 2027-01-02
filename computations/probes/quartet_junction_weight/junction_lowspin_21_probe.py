"""Lowest-spin junction table J(a,b)/b_pair, a+b <= 7 (up to 21 strands), from M(1..7) of sparse_lowspin_engine.py.
Preregistered in PREREGISTRATION-21.md (@99bdabd69) before any odd-strand value. Exact reading, mpf, no AME value."""
from qou_substrate.precision import set_compute_dps  # noqa: E402
import json, os, glob
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default as _j
from qou_substrate.witness import q0_stamped
HERE = os.path.dirname(os.path.abspath(__file__)); set_compute_dps(40)
M = {}
for f in sorted(glob.glob(os.path.join(HERE, "lowspin_M_values_*_dps85.json"))):
    M.update({int(k): mp.mpf(v) for k, v in json.load(open(f)).items()})
b = mp.mpf(json.load(open(os.path.join(HERE, "junction-singlet.witness.json")))["result"]["b_pair_scale"])
J = lambda a, c: (M[a] + M[c] - M[a + c]) / b
tab = {f"{a},{c}": mp.nstr(J(a, c), 12) for a in range(1, 7) for c in range(a, 8 - a) if a + c <= 7}
lo = lambda x: x
x1 = J(3, 4) / J(2, 4); x2 = J(2, 4) / J(2, 2)
upper = J(3, 4); lower = J(3, 4) * min(x1, x2)
res = {"J_over_b": tab, "J34_over_J24": mp.nstr(x1, 12), "J24_over_J22": mp.nstr(x2, 12),
       "bracket_J44_over_b": [mp.nstr(lower, 8), mp.nstr(upper, 8)],
       "Q1_J34_lt_J24": bool(J(3, 4) < J(2, 4)), "Q2_J34_in_0.10_0.25": bool(mp.mpf("0.10") <= J(3, 4) <= mp.mpf("0.25")),
       "Q3_J33_ge_J34": bool(J(3, 3) >= J(3, 4)), "Q3_J23_ge_J24": bool(J(2, 3) >= J(2, 4)),
       "bracket_meets_0.25_0.45": bool(not (upper < mp.mpf("0.25") or lower > mp.mpf("0.45")))}
print(json.dumps(res, indent=1, default=_j))
out = {"probe": "quartet_junction_weight/lowspin_21", "prereg": "PREREGISTRATION-21.md @99bdabd69", "result": res}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
json.dump(_payload, open(os.path.join(HERE, "junction-lowspin-21.witness.json"), "w"), indent=1, default=_j)
