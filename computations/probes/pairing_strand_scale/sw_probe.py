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
q=q_at(); n=lambda k:(q**k-q**-k)/(q-1/q)
y11=q**2/(q**2+1)**2;y2=1-y11
d27=mpf(str(json.loads((_HERE / 'rep.witness.json').read_text(encoding='utf-8'))['q']['27']))
rel=lambda a,b:abs(a-b)/b
S1=n(3)*n(4)/n(2)/n(3)**2; S2=n(3)/n(3)**2; S3=n(3)/n(2)**2
out={'y11':mp.nstr(y11,12),'y2':mp.nstr(y2,12),
 'S1':{'v':mp.nstr(S1,10),'rel_vs_y2':mp.nstr(rel(S1,y2),4)},
 'S2':{'v':mp.nstr(S2,10),'rel_vs_y11':mp.nstr(rel(S2,y11),4)},
 'S3':{'v':mp.nstr(S3,12),'rel_vs_y2':mp.nstr(rel(S3,y2),4)},
 'identity_N2':'[3]/[2]^2 = 1 - q^2/(q^2+1)^2 exactly (since [2]^2 = [3]+1)',
 'dimq27_over_dimq_S2_isospin':mp.nstr(d27/n(3),8)}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({'scriptFile': Path(__file__).name, **out}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
with (_HERE / 'sw.witness.json').open('w', encoding='utf-8') as _wf:
    json.dump(_payload, _wf, indent=1, default=_mpf_strict_json_default)
print(out)
