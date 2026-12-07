"""Probe 6 (PREREGISTRATION_AVG.md): averages of the q-dimension over 8x8 outputs. Exact arithmetic on stored values."""
import json, os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'tools', 'qou-substrate', 'python'))
from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps
set_compute_dps()
d = json.load(open('rep.witness.json'))['q']
v = {k: mpf(str(x)) for k, x in d.items()}
def avg(outs, w=None):
    w = w or [v[o] for o in outs]
    return sum(wi * v[o] for wi, o in zip(w, outs)) / sum(w)
A1 = avg(['1', '8', '27'])
A2 = avg(['1', '8', '8', '10', '10bar', '27'])
A3 = avg(['1', '8', '27'], [mpf(1), mpf(8), mpf(27)])
lo, hi = mpf('28.5'), mpf('31.0')
res = {n: {'value': mp.nstr(x, 12), 'in_window': bool(lo <= x <= hi)} for n, x in (('A1', A1), ('A2', A2), ('A3', A3))}
res['window'] = [28.5, 31.0]
json.dump(res, open('avg.witness.json', 'w'), indent=1)
print(res)
