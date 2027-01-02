"""Exact check: which irreps of 8x8 contain the like-nucleon pair (Y=2, I=1)? Octet normalisation Y(nucleon)=1.
Highest weight of irrep (p,q): Y = (p+2q)/3, I = p/2 (Dynkin labels). Group theory only, no data."""
import json, sys
from fractions import Fraction as F
from pathlib import Path
_HERE = Path(__file__).resolve().parent
if str(_HERE.parents[2] / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_HERE.parents[2] / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)
irreps = {'1': (0, 0), '8a': (1, 1), '8s': (1, 1), '10': (3, 0), '10bar': (0, 3), '27': (2, 2)}
dim = lambda p, q: (p+1)*(q+1)*(p+q+2)//2
assert sum(dim(*v) for v in irreps.values()) == 64
# weight multiplicity of 8x8 at Y=2: nucleon doublets (Y=1, I3=+-1/2) -> I3 = 1,0,0,-1 => I=1 (3 states) + I=0 (1 state)
ymax = {k: F(p+2*q, 3) for k, (p, q) in irreps.items()}
cands = {k: ymax[k] == 2 for k in irreps}
res = {'Ymax': {k: str(v) for k, v in ymax.items()}, 'contains_Y2': cands,
       'Y2_total_states': 4, 'I1_states_Y2': 3, 'I0_states_Y2': 1,
       'I_of_highest_weight': {k: str(F(p, 2)) for k, (p, q) in irreps.items()}}
# irreps reaching Y=2: 27 (hw I=1) and 10bar (hw I=0); the 27 holds the 3 I=1 states, 10bar the I=0 state
assert [k for k, v in cands.items() if v] == ['10bar', '27']
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({'scriptFile': Path(__file__).name, **res}, "independent", 'exact Fraction group-theory count; reads no q0')
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python", q0_anchor="independent")
with (_HERE / 'like_pair_channel.witness.json').open('w', encoding='utf-8') as _wf:
    json.dump(_payload, _wf, indent=1)
print(res)
