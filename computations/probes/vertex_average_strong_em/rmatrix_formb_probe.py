from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import mpmath as mp, random, json
set_compute_dps()
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
q=Q_MP
n=lambda k:(q**k-q**-k)/(q-1/q)
two,three=n(2),n(3)
w1,w0=three/two**2,1/two**2
sig_mean=w1*q+w0*(-1/q)
base={'gibbs_mean':sig_mean,'mean_over_sym':sig_mean/((q-1/q)/2),'mean_over_q':sig_mean/q,
 'inv_mean_over_q':1/(sig_mean*q),'ratio_ch':w1*q/(w0/q),'spin1_over_sym':q/((q+1/q)/2),'spin0_over_sym':(1/q)/((q+1/q)/2)}
c={}
for nme,v in base.items():
  for k in (1,2,3,-1,-2,-3):
    if v>0: c[(nme,k)]=v**k
    elif k%2==0: c[(nme,k)]=abs(v)**k
T={'Q_beta':mp.mpf('0.824947'),'np2':mp.mpf(2),'half':mp.mpf('0.5')}
hit={n_:[(k,mp.nstr(v,6)) for k,v in c.items() if abs(v/t-1)<mp.mpf('0.01')] for n_,t in T.items()}
random.seed(3); lo,hi=mp.log(mp.mpf('0.4')),mp.log(mp.mpf('2.5'))
dec=[mp.exp(lo+(hi-lo)*mp.mpf(random.random())) for _ in range(400)]
null=sum(any(abs(v/t-1)<mp.mpf('0.01') for v in c.values()) for t in dec)/mp.mpf(400)
print('B1 candidates',len(c),'null',mp.nstr(null,4),'gibbs mean sigma',mp.nstr(sig_mean,10))
for n_,h in hit.items(): print(n_,h)
p=q/two
tree=q*n(9)*n(10)
print('B2 tree=p+*[2][9][10]:',abs(tree-p*two*n(9)*n(10))<mp.mpf(10)**-50,' avg tree = 1/2*[2][9][10]:',abs(((q+1/q)/2)*n(9)*n(10)-two*n(9)*n(10)/2)<mp.mpf(10)**-50)
print('tr_q(K)=[2]:',abs(q+1/q-two)<mp.mpf(10)**-50)
_awj('rmatrix_result.json', {'null':mp.nstr(null,4),'hits':{n_:len(h) for n_,h in hit.items()}})
