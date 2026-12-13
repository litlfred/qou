"""Continuation of the signed Gibbs weight (issue 13793). Prereg: docs/audits/diatomic/2026-12-13-w-continuation-preregistration.md."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
def W(x, b): return q**x + b*mp.cos(mp.pi*x)*q**(-x)
def N(x, b): return -x*mp.diff(lambda t: W(t, b), x)/W(x, b)
xs = [mp.mpf(i)/20 for i in range(1, 400)]
vals = [(x, N(x, -1)) for x in xs if abs(W(x, -1)) > mp.mpf(10)**-8]
pos = [(x, v) for x, v in vals if v > 0]
xm, vm = max(pos, key=lambda t: t[1])
xm = mp.findroot(lambda t: mp.diff(lambda s: N(s, -1), t), xm); vm = N(xm, -1)
# connected interval around 5
interval = [x for x, v in vals if v > 0 and abs(x-5) <= 3]
roots = []
if vm > 2:
    for lo, hi in ((1, xm), (xm, 9)):
        try: roots.append(mp.findroot(lambda t: N(t, -1)-2, (lo, hi), solver='anderson'))
        except Exception as e: roots.append(None)
def peak(b):
    xm_ = mp.findroot(lambda t: mp.diff(lambda s: N(s, b), t), xm); return N(xm_, b)
bstar = mp.findroot(lambda b: peak(b)-2, -1)
ev = {int(k): N(mp.mpf(k), -1) for k in range(2, 15, 2)}
P1 = 1.9 < vm < 2.3 and 4 < xm < 6
P2 = (vm > 2) and all(roots) and abs(roots[1]/roots[0]-2) < 0.4
P3 = abs(abs(bstar)-1) < 0.1
P4 = all(v < 0 for v in ev.values())
pos_int = [(float(x), float(v)) for x, v in pos if 3 <= x <= 8]
out = dict(peak_x=xm, peak_N=vm, roots=roots, bstar=bstar, even_N=ev, P1=P1, P2=P2, P3=P3, P4=P4)
json.dump(out, open("docs/audits/diatomic/2026-12-13-w-continuation-output.json", "w"), indent=1, default=lambda v: mp.nstr(v, 10))
print({k: (mp.nstr(v, 6) if not isinstance(v, (dict, list, bool)) else v) for k, v in out.items()})
print("pos interval around 5:", min(x for x, v in pos if abs(x-5) < 3), max(x for x, v in pos if abs(x-5) < 3))
