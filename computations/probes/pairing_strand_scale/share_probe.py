import json, os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'tools', 'qou-substrate', 'python'))
from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (qou-rlqb)
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)
set_compute_dps()
q = q_at(); y11 = q**2/(q**2+1)**2; y2 = 1-y11
au = mpf('3.41065')/mpf('0.5'); al = mpf('2.68792')/mpf('0.5'); sf = mpf('6.07')
shift = lambda su, sl: au*(su-mpf(1)/2) - al*(sl-mpf(1)/2)
f = lambda x: mp.nstr(x, 12)
c = {'E1': (y2, y2), 'E2': (y2, mpf(1)/2), 'E3': (mpf(1)/2, y2)}
out = {'a_unlike': f(au), 'a_like': f(al), 'y2': f(y2)}
for k, (su, sl) in c.items():
    fr = shift(su, sl)/sf
    out[k] = {'shift_MeV': f(shift(su, sl)), 'fraction': f(fr), 'passes': bool(mpf('0.8') <= fr <= mpf('1.2'))}
json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), open('share.witness.json', 'w'), indent=1, default=_mpf_strict_json_default); print(out)
