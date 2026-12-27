"""kappa_1 unit coincidence probe (prereg docs/audits/diatomic/2026-12-19-kappa1-unit-preregistration.md)."""
import itertools, random
from mpmath import mp, mpf, sqrt, log, exp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)
q = q_at(mp.dps); hq = (q-1)/q; P = q+1/q-2; r2 = q+1+1/q
base = {"P":P,"q":q,"hq":hq,"[2]":q+1/q,"[3]":q*q+1+1/q/q,"r2":r2,"1/2":mpf(1)/2,"1/4":mpf(1)/4,"1/3":mpf(1)/3,"2/3":mpf(2)/3}
names = list(base)
vals = {}
for k in names:
    vals[k] = base[k]; vals[k+"^-1"] = 1/base[k]
keys = list(vals)
cands = [(k,vals[k]) for k in keys]
for a,b in itertools.combinations(keys,2):
    cands.append((a+"*"+b, vals[a]*vals[b]))
def hits(t): return [n for n,v in cands if abs(v/t-1) < mpf("0.01")]
# H2: k=575.1 N/m, a0=5.29177e-11 m, E_h=4.359744e-18 J
t = mpf("575.1")*mpf("5.29177210903e-11")**2/mpf("4.3597447222071e-18")
h = hits(t); print("t=",mp.nstr(t,6),"hits",len(h),h)
random.seed(1); N=2000; tot=[]
for _ in range(N):
    u = mpf(random.random())
    tt = exp(log(mpf("0.1"))+u*log(10))
    tot.append(len(hits(tt)))
m = sum(tot)/N; s = (sum((x-m)**2 for x in tot)/N)**0.5
print("candidates",len(cands),"null mean",round(m,2),"sd",round(s,2))
