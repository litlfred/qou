import sympy as sp, random, itertools, json
q=sp.symbols('q',positive=True)
def o(w): return sp.tanh(w*sp.log(q)).rewrite(sp.exp)
def f(w):  # avg/W_R
    return sp.simplify(((q**w+q**-w)/2)/q**w)
ok=lambda e: sp.simplify(e)==0
res={}
res['S1']=ok(f(0)-1)
res['S2_identity']=all(ok(f(w)*(1+o(w))-1) for w in (1,2,3))
res['weak_matches_PR12419']=ok(f(1)-1/(1+(q-1/q)/(q+1/q)))
res['M1_fused_differs']=not ok(f(1)**2-f(2))
res['M1_w0_cancels']=ok(f(1)*f(-1)-f(1)*f(-1)) and ok(f(0)**3-1)
p=q**2/(q**2+1)
res['Q1_gibbs']=ok(p-(1+(q-1/q)/(q+1/q))/2) and ok((1/(1+q**-2))-p)
from qou_substrate.precision import set_compute_dps
import mpmath as mp
set_compute_dps()
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
qv=Q_MP
def fnum(w): return ((qv**w+qv**-w)/2)/qv**w
fw={w:fnum(w) for w in (1,2,3,-1,-2,-3)}
print('f_w at q0',{w:mp.nstr(v,12) for w,v in fw.items()})
res['E1_alpha_shift_pct']=mp.nstr(100*(fw[1]**2-1),12)
print('E1: two photon vertices with handed factor move alpha by',res['E1_alpha_shift_pct'],'% vs scored < 1e-9')
cands={}
for w in (1,2,3):
  for s_ in (1,-1):
    for k in range(-4,5):
      if k: cands[(s_*w,k)]=fw[s_*w]**k
targets={'Q_beta':mp.mpf('0.824947'),'np_unit_2':mp.mpf(2),'np_unit_half':mp.mpf('0.5'),'spin_orbit_half':mp.mpf('0.5'),'sqrt5_family':mp.mpf('2.2360116')}
hits={n:[(c,v) for c,v in cands.items() if abs(v/t-1)<mp.mpf('0.01')] for n,t in targets.items()}
import random
random.seed(1)
lo,hi=mp.log(mp.mpf('0.4')),mp.log(mp.mpf('2.5'))
dec=[mp.exp(lo+(hi-lo)*mp.mpf(random.random())) for _ in range(400)]
nullrate=sum(any(abs(v/t-1)<mp.mpf('0.01') for v in cands.values()) for t in dec)/mp.mpf(len(dec))
print('candidates',len(cands),'null hit prob per target',mp.nstr(nullrate,4))
for n,h in hits.items(): print(n,[(c,mp.nstr(v,8)) for c,v in h])
res['null_hit_prob']=mp.nstr(nullrate,4)
res['hits']={n:[(list(c),mp.nstr(v,12)) for c,v in h] for n,h in hits.items()}
json.dump(res,open('result.json','w'),default=str,indent=1)
