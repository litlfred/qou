"""Probe 12 (PREREGISTRATION_COUNT.md): normalised channel shares of 8x8 vs the H_2 Markov weights. Exact arithmetic on stored q-dimensions."""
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
q = q_at()
y11 = q**2/(q**2+1)**2; y2 = 1-y11
d = {k: mpf(str(v)) for k, v in json.loads((_HERE / 'rep.witness.json').read_text(encoding='utf-8'))['q'].items()}
M1 = d['27']/d['8']**2; M2 = d['27']/(d['1']+d['8']+d['27']); M3 = 1-M2
rel = lambda a, b: abs(a-b)/b
f = lambda x: mp.nstr(x, 12)
res = {'y11': f(y11), 'y2': f(y2),
       'M1': {'v': f(M1), 'vs_y2': f(rel(M1, y2)), 'vs_y11': f(rel(M1, y11))},
       'M2': {'v': f(M2), 'vs_y2': f(rel(M2, y2))},
       'M3': {'v': f(M3), 'vs_y11': f(rel(M3, y11))}}
res['match_le_2pct'] = {'M1': bool(min(rel(M1, y2), rel(M1, y11)) <= mpf('0.02')), 'M2': bool(rel(M2, y2) <= mpf('0.02')),
                        'M3': bool(rel(M3, y11) <= mpf('0.02'))}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({'scriptFile': Path(__file__).name, **res}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
with (_HERE / 'count.witness.json').open('w', encoding='utf-8') as _wf:
    json.dump(_payload, _wf, indent=1, default=_mpf_strict_json_default)
print(res)
