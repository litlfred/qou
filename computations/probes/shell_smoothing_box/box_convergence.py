import sys,json,numpy as np
import sensitivity
from multiprocessing import Pool
R=json.load(open('table.json'))
class T(sensitivity.S):
    def _levels(s,A,d,k=1): return super()._levels(A,0.0 if d is None else d,k)
def f(x):
    z,n=x[:2]; b=sensitivity.bpre(z,n); a=sensitivity.S(); lv=a._levels(z+n,a.e_fermi+b/(z+n)); c=np.cumsum(lv[1])
    ef=max(lv[0][np.searchsorted(c,m)] for m in (z,n))
    return [z,n,float(ef)]+[sensitivity.S(box=q).db(z,n,b) for q in (8.,10.,12.)]+[T(box=q).db(z,n,b) for q in (8.,10.,12.)]
if __name__=='__main__':
    with Pool(4) as p: O=p.map(f,R[::4],chunksize=1)
    json.dump(O,open('bound.json','w')); M=np.array(O); print(len(M),'unbound last level:',(M[:,2]>=0).sum())
    for nm,m in (('bound',M[:,2]<0),('unbound',M[:,2]>=0)):
        m=M[m]; q=lambda v:'median %.3f max %.3f'%(np.median(abs(v)),abs(v).max())
        print(nm,len(m),'| production box 8->10',q(m[:,4]-m[:,3]),'8->12',q(m[:,5]-m[:,3]),'| matched 8->10',q(m[:,7]-m[:,6]),'8->12',q(m[:,8]-m[:,6]),'| matched-production at 8',q(m[:,6]-m[:,3]),'signed median %.2f'%np.median(m[:,6]-m[:,3]))
    for r in O:
        if r[2]<0 and abs(r[8]-r[6])>.3: print([round(v,2) for v in r])
