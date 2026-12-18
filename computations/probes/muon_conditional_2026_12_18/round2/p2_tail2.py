"""Round 2, P2 (version 2): tail G_n from SnapPy complex-length spectrum (multiplicities) with spin signs
read from the exact lift-+ traces in Z[omega] (traces.py). Term: log|1 - lambda^{-(2m+1)}|, lambda = eps*e^{L/2};
each unoriented geodesic counted twice (gamma, gamma^-1), as preregistered."""
import json, os, sys, pickle
import mpmath as mp
mp.mp.dps = 50
L = float(sys.argv[1]); tracefile = sys.argv[2]; specfile = sys.argv[3]
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'attackA')
w = mp.exp(2j*mp.pi/3)
tr = {}
for k, v in json.load(open(tracefile)).items():
    a, b = map(int, k.split(',')); tr[(a, b)] = (a + b*w, v)
spec = json.load(open(specfile))   # list of [re, im, mult]
geo = []; unmatched = []; ambiguous = []
for re_, im_, mult in spec:
    if re_ > L: continue
    Lc = mp.mpc(re_, im_); T = 2*mp.cosh(Lc/2)
    hits = []
    for key, (t, pars) in tr.items():
        for s in (1, -1):
            if abs(t - s*T) < 1e-6: hits.append((s, tuple(sorted(pars.keys())), key))
    if not hits: unmatched.append((re_, im_)); continue
    signs = {(h[0], p) for h in hits for p in h[1]}
    if len(signs) != 1: ambiguous.append((re_, im_, mult, signs))
    s, par = sorted(signs)[0]
    chi = -1 if par == '1' else 1
    lam_p = s*mp.exp(Lc/2)          # lift + (exact-trace convention: |lambda|>1)
    lam_m = chi*lam_p               # lift - multiplies by chi
    for _ in range(mult): geo.append((lam_p, lam_m, re_, im_, chi, s))
print("geodesics used:", len(geo), " unmatched lengths:", unmatched[:8], len(unmatched))
print("ambiguous sign/parity:", ambiguous[:10], len(ambiguous))
print("shortest few (len, eps_+, chi):", [(round(g[2],5), round(g[3],5), g[5], g[4]) for g in geo[:8]])
print("odd-chi geodesics length<4:", sorted({(round(g[2],4), round(g[3],4)) for g in geo if g[4]==-1 and g[2]<4}))
def logG(n, i):
    tot = mp.mpf(0)
    for g in geo:
        lam = g[i]
        for m in range(n, n+500):
            term = lam**(-(2*m+1))
            if abs(term) < mp.mpf(10)**-45: break
            tot += 2*mp.log(abs(1-term))
    return tot
Vol = 2*mp.clsin(2, mp.pi/3); tau = 2*mp.sqrt(3)*1j; qn = mp.exp(mp.pi*1j*tau)
eta = mp.exp(2j*mp.pi*tau/24)*mp.qp(mp.exp(2j*mp.pi*tau))
cpred = {'tp': Vol/(6*mp.pi) + mp.log(abs(mp.jtheta(2,0,qn)/eta)), 'tm': Vol/(6*mp.pi) + mp.log(abs(mp.jtheta(3,0,qn)/eta))}
for i, lift in ((0,'tp'), (1,'tm')):
    d = json.load(open(os.path.join(D, lift+'.json')))['data']
    A = {int(k): -mp.mpf(v['L']) for k, v in d.items()}
    print(f"== lift {lift}:  N  eps_data  eps_pred  reldiff  trunc_scale")
    worst = 0
    for N in sorted(A):
        ed = A[N] - Vol*(N*N-1)/(4*mp.pi) - cpred[lift]; ep = logG(N//2, i)
        rd = abs(ed-ep)/abs(ed)
        if N >= 10: worst = max(worst, rd)
        print(f"  {N:3d} {mp.nstr(ed,12):>20s} {mp.nstr(ep,12):>20s} {mp.nstr(rd,3):>10s}")
    print("  worst rel diff N>=10:", mp.nstr(worst,3))
