"""region.py v r theta_deg K tag : Borel sums of the stored series at b = r e^{i theta/2}... (tau = b^2 = r^2 e^{i theta})"""
import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)

import sys, pickle, time
sys.path.insert(0, HERE)
import mpmath as mp
from borel import borel_pade
from res import Pretzel, components
import os; mp.mp.dps = int(os.environ.get("DPS", "50"))
vs, r, thdeg, K, tag = sys.argv[1], mp.mpf(sys.argv[2]), mp.mpf(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
v = mp.mpf(vs)
tau = r**2*mp.exp(1j*mp.radians(thdeg)); b = mp.sqrt(tau)
if mp.re(b) < 0: b = -b
hbar = 2j*mp.pi*tau
u = v/(mp.pi*b)
P = Pretzel(b, u)
import os as _o; KMAX=int(_o.environ.get("KMAX","3")); KS = list(range(-KMAX, KMAX+1))
ser = {k: pickle.load(open(f'{OUT}/ser_v{vs}_K{K}_k{k}.pkl', 'rb')) for k in KS}
ys = [s['y'] for s in ser[0]]
order = sorted(range(6), key=lambda i: (round(float(mp.re(ys[i])), 6), float(mp.im(ys[i]))))
out = {"b": b, "u": u, "tau": tau, "v": v, "y": [ys[i] for i in order], "phi": {}, "stab": {}}
t0 = time.time()
for k in KS:
    for j, i in enumerate(order):
        s = ser[k][i]
        assert abs(s['y'] - ys[i]) < 1e-20
        pref = mp.sqrt(1j)*mp.exp(s['V0']/hbar + s['T1'])/mp.sqrt(-2*s['V2'])
        bp = borel_pade(s['a'], hbar); bp2 = borel_pade(s['a'][:-6], hbar)
        out["phi"][(j, k)] = pref*bp; out["stab"][(j, k)] = abs(bp/bp2-1)
print('borel', time.time()-t0, flush=True)
g, A, B = components(P, range(-KMAX-1, KMAX+2), range(-4, 5))
out.update(g=g, A=A, B=B)
print('comp', time.time()-t0, flush=True)
pickle.dump(out, open(f'{OUT}/reg_{tag}.pkl', 'wb'))
