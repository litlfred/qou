import json, os, sys
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'tools', 'qou-substrate', 'python'))
from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (qou-rlqb)
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)
set_compute_dps()
q = q_at(); y11 = q**2/(q**2+1)**2; y2 = 1-y11
f = lambda x: mp.nstr(x, 12)
e = mpf('2.953'); ame = mpf('2.2246')   # PR 13741: ruled bond e, E0 tower; AME deuteron binding
rel = lambda b: abs(b-ame)/ame
L2 = {'L2a_spin': e*y2, 'L2b_isospin': e*y11}
out = {'y2': f(y2), 'y11': f(y11), 'e_MeV': f(e)}
for k, b in L2.items():
    out[k] = {'B_MeV': f(b), 'rel_err': f(rel(b)), 'passes': bool(rel(b) <= mpf('0.02'))}
F = {'F1': 1+y11**2, 'F2': 1/(1-y11**2), 'F3': 2/(1+y2)}
for k, v in F.items():
    out[k] = {'value': f(v), 'inside_1.026_1.093': bool(mpf('1.026') <= v <= mpf('1.093'))}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({'scriptFile': Path(__file__).name, **out}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
with (_HERE / 'map.witness.json').open('w', encoding='utf-8') as _wf:
    json.dump(_payload, _wf, indent=1, default=_mpf_strict_json_default)
print(out)
