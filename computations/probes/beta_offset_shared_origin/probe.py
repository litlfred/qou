import json, random
from mpmath import mp, mpf, log
from qou_substrate.constants import q_at
mp.dps=50
q=q_at(); hb=1-1/q; t2=q+1/q
g=mpf('1.29333')-mpf('1.276089436'); c=mpf('13.79')-mpf('7.73')
r=c/g; rlo=mpf('5.5')/g; rhi=mpf('9.7')/g
C={}
for k in range(1,5): C[f'hb^-{k}']=hb**-k
for m in range(-6,13): C[f'[2]^{m}']=t2**m
for m in range(-40,41): C[f'q^{m}']=q**m
for k in range(1,4):
  for m in range(-3,4): C[f'hb^-{k}[2]^{m}']=hb**-k*t2**m
def hits(t): return [n for n,v in C.items() if abs(v/t-1)<mpf('0.05')]
h=hits(r)
random.seed(1); dec=sum(1 for _ in range(200) if hits(mpf(10)**(2+random.random())))/200
out=dict(r=str(mp.nstr(r,6)),range=[str(mp.nstr(rlo,5)),str(mp.nstr(rhi,5))],ncand=len(C),hits=h,decoy_rate=dec)
json.dump(out,open('result.json','w'),indent=1); print(out)
