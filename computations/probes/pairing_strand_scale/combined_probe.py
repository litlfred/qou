"""Probe 7 (PREREGISTRATION_COMBINED.md). Exact arithmetic from stored witnesses and the corpus P formula."""
import json, os, sys
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'tools', 'qou-substrate', 'python'))
from mpmath import mp, mpf, log
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (qou-rlqb)
from qou_substrate._constants_masses import M_E_MEV_STR
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)
set_compute_dps()
q = q_at(); z = q**3/(q**2+1)
mu = (z+1/q)/(q+1/q); f = q**2*(q**2-1)/(q**4+1)
P = -(mpf(M_E_MEV_STR)/f)*log(mu)
ps = json.loads((_HERE / 'pairing-scale.witness.json').read_text(encoding='utf-8'))
tgt = {k: mpf(v) for k, v in ps['target_Delta3_median'].items()}
t1r = {k: mpf(v) for k, v in ps['trials']['T1']['ratio_to_AME_Delta3'].items()}
T1 = {k: t1r[k]*tgt[k] for k in tgt}
d27 = mpf(json.loads((_HERE / 'rep.witness.json').read_text(encoding='utf-8'))['q']['27'])
A = {'(17, 56)': 38, '(57, 150)': 107, '(151, 400)': 191}
models = {'C1': lambda k: P/2 + d27*T1[k], 'C2': lambda k: P + d27*T1[k], 'C3': lambda k: P/2}
out = {'P_MeV': mp.nstr(P, 15), 'dimq27': mp.nstr(d27, 10)}
ks = list(tgt)
for n, m in models.items():
    r = {k: m(k)/tgt[k] for k in ks}
    sl = log(m(ks[2])/m(ks[0]))/log(mpf(A[ks[2]])/A[ks[0]])
    ok = all(mpf('0.8') <= x <= mpf('1.25') for x in r.values()) and mpf('-0.40') <= sl <= mpf('-0.15')
    out[n] = {'ratio': {k: mp.nstr(v, 5) for k, v in r.items()}, 'slope': mp.nstr(sl, 4), 'passes': bool(ok)}
out['target_slope'] = mp.nstr(log(tgt[ks[2]]/tgt[ks[0]])/log(mpf(191)/38), 4)
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({'scriptFile': Path(__file__).name, **out}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
with (_HERE / 'combined.witness.json').open('w', encoding='utf-8') as _wf:
    json.dump(_payload, _wf, indent=1, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
