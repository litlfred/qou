"""W with Frobenius-pairing weights (issue 13793). Prereg: docs/audits/diatomic/2026-12-13-frobenius-weights-w-preregistration.md."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736"); z = q**3/(q**2+1)
a = (z+1/q)/(q+1/q); b = (q-z)/(q+1/q)
Wd = lambda k: a*q**k + b*(-1/q)**k
Ns = {k: -k*(Wd(k+1)-Wd(k))/Wd(k) for k in range(1, 41)}
Wc = lambda x: a*q**x + b*mp.cos(mp.pi*x)*q**(-x)
Nc = lambda x: -x*mp.diff(Wc, x)/Wc(x)
grid = [mp.mpf(i)/20 for i in range(1, 800)]
cm = max(((x, Nc(x)) for x in grid), key=lambda t: t[1])
posk = [k for k, v in Ns.items() if v > 0]
P1 = abs(b/a-0.328) < 0.005 and a > 0 and b > 0
P2 = all(k % 2 == 0 for k in posk) and max(Ns.values()) < 1
P3 = cm[1] < 1
out = dict(y2=a, y11=b, ratio=b/a, N_discrete=Ns, positive_k=posk, max_discrete=max(Ns.values()), cont_max_x=cm[0], cont_max=cm[1], P1=P1, P2=P2, P3=P3)
json.dump(out, open("docs/audits/diatomic/2026-12-13-frobenius-w-output.json", "w"), indent=1, default=lambda v: mp.nstr(v, 10))
print(mp.nstr(a, 6), mp.nstr(b, 6), mp.nstr(b/a, 5), posk, mp.nstr(max(Ns.values()), 5), mp.nstr(cm[0], 4), mp.nstr(cm[1], 5), P1, P2, P3)
