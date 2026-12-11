from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import mpmath as mp, random, json
set_compute_dps()
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
q=Q_MP
f=lambda w:((q**w+q**-w)/2)/q**w
H=[mp.mpf(i)/2 for i in range(1,8,2)]
c={}
for j in H:
  wu,wd=2*j+mp.mpf(3)/2,-(2*j+mp.mpf(1)/2)
  for a in range(4):
    for b in range(4):
      if a or b: c[('ab',str(j),a,b)]=f(wu)**a*f(wd)**b
  du,dd=(2*j+1)*(2*j+2),2*j*(2*j+1)
  c[('dimavg',str(j))]=(du*f(wu)+dd*f(wd))/(du+dd)
T={'Q_beta':mp.mpf('0.824947'),'np2':mp.mpf(2),'half':mp.mpf('0.5')}
hit={n:[(k,mp.nstr(v,6)) for k,v in c.items() if abs(v/t-1)<mp.mpf('0.01')] for n,t in T.items()}
random.seed(2); lo,hi=mp.log(mp.mpf('0.4')),mp.log(mp.mpf('2.5'))
dec=[mp.exp(lo+(hi-lo)*mp.mpf(random.random())) for _ in range(400)]
null=sum(any(abs(v/t-1)<mp.mpf('0.01') for v in c.values()) for t in dec)/mp.mpf(400)
print('candidates',len(c),'null',mp.nstr(null,4))
for n,h in hit.items(): print(n,len(h),h[:6])
print('dimavg',{str(j):mp.nstr(c[('dimavg',str(j))],6) for j in H})
_awj('dirac_result.json', {'null':mp.nstr(null,4),'hits':{n:len(h) for n,h in hit.items()}})
