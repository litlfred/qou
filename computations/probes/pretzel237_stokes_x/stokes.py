"""stokes.py v r tau_deg ray1_deg ray2_deg K : S = s_{ray2} s_{ray1}^+ at tau = r^2 e^{i tau_deg}"""
import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)

import sys, pickle, time
sys.path.insert(0, HERE)
import mpmath as mp
from borel import borel_pade_ray
import os; mp.mp.dps = int(os.environ.get("DPS", "50"))
vs, r, td, r1, r2, K = sys.argv[1], mp.mpf(sys.argv[2]), mp.mpf(sys.argv[3]), mp.mpf(sys.argv[4]), mp.mpf(sys.argv[5]), int(sys.argv[6])
v = mp.mpf(vs)
tau = r**2*mp.exp(1j*mp.radians(td)); b = mp.sqrt(tau)
if mp.re(b) < 0: b = -b
hbar = 2j*mp.pi*tau
KS = list(range(-3, 4))
ser = {k: pickle.load(open(f'{OUT}/ser_v{vs}_K{K}_k{k}.pkl', 'rb')) for k in KS}
ys = [s['y'] for s in ser[0]]
order = sorted(range(6), key=lambda i: (round(float(mp.re(ys[i])), 6), float(mp.im(ys[i]))))
sums = {}
for ray in (r1, r2):
    th = mp.radians(ray) + mp.pi/2
    for k in KS:
        for j, i in enumerate(order):
            s = ser[k][i]
            pref = mp.sqrt(1j)*mp.exp(s['V0']/hbar + s['T1'])/mp.sqrt(-2*s['V2'])
            bp = borel_pade_ray(s['a'], hbar, th); bp2 = borel_pade_ray(s['a'][:-6], hbar, th)
            sums[(float(ray), j, k)] = (pref*bp, abs(bp/bp2-1))
xt = mp.exp(2*v/tau); qt = mp.exp(-2j*mp.pi/tau)
print('tau', mp.nstr(tau, 5), 'xt', mp.nstr(xt, 8), 'Xt', mp.nstr(mp.sqrt(xt), 8), '|qt|', mp.nstr(abs(qt), 3))
for ray in (r1, r2):
    print('ray', ray, 'stab', [[mp.nstr(sums[(float(ray), j, k)][1], 1) for k in KS] for j in range(6)])
A1 = mp.matrix([[sums[(float(r1), j, k)][0] for k in KS] for j in range(6)])
A2 = mp.matrix([[sums[(float(r2), j, k)][0] for k in KS] for j in range(6)])
# S A1 = A2 (least squares over k columns): S = A2 A1^H (A1 A1^H)^-1
D1 = [1/max(abs(A1[j, c]) for c in range(len(KS))) for j in range(6)]
D2 = [1/max(abs(A2[j, c]) for c in range(len(KS))) for j in range(6)]
T1 = mp.matrix([[D1[j]*A1[j, c] for c in range(len(KS))] for j in range(6)])
T2 = mp.matrix([[D2[j]*A2[j, c] for c in range(len(KS))] for j in range(6)])
T = T2*T1.H*(T1*T1.H)**-1
S = mp.matrix([[T[i, j]*D1[j]/D2[i] for j in range(6)] for i in range(6)])
res = mp.mnorm(S*A1-A2, 1)/mp.mnorm(A2, 1)
print('saddles', [mp.nstr(ys[i], 5) for i in order], 'fit res', mp.nstr(res, 3))
for j in range(6): print('  ', [mp.nstr(S[j, l], 6) for l in range(6)])
pickle.dump({'S': [[S[j, l] for l in range(6)] for j in range(6)], 'xt': xt, 'qt': qt, 'tau': tau, 'sums': sums}, open(f'{OUT}/st_{vs}_K{K}_r{sys.argv[2]}_{sys.argv[3]}_{sys.argv[4]}_{sys.argv[5]}.pkl', 'wb'))
