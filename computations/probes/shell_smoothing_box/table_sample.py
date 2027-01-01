import sensitivity,numpy as np,json
from multiprocessing import Pool
class T(sensitivity.S):
    def _levels(s,A,depth,k=1): return super()._levels(A,0.0 if depth is None else depth,k)
byA={}
for (Z,N) in sensitivity.ROW:
    if Z+N>=16: byA.setdefault(Z+N,[]).append((Z,N))
def run(A):
    o=[]; a=sensitivity.S(); t=T()
    alt=[T(order=p,gamma=g) for p,g in ((2,1.0),(2,1.5),(3,1.2),(3,1.5),(4,1.5))]
    pass
    a._free[(A,1)]=a._levels(A,None); t._free[(A,1)]=t._levels(A,None)
    for x in alt: x._free=t._free
    for Z,N in byA[A][::3]:
        b=sensitivity.bpre(Z,N); lv=t._levels(A,t.e_fermi+b/A); 
        r=[a.db(Z,N,b),t.db(Z,N,b)]
        for s in alt:
            s._levels=lambda A_,d,k=1,lv=lv:lv
            r.append(s.db(Z,N,b))
        o.append((Z,N,sensitivity.bsh(Z,N),r))
    return o
if __name__=='__main__':
    with Pool(4) as p: R=sum(p.map(run,sorted(byA)[::12],chunksize=1),[])
    json.dump(R,open('table.json','w'))
    A=np.array([z+n for z,n,_,_ in R]); w=np.array([x[2] for x in R]); M=np.array([x[3] for x in R])
    print(len(R),'my k=1 vs witness max',abs(M[:,0]-w).max())
    d=M[:,1]-M[:,0]; sp=M[:,1:].max(1)-M[:,1:].min(1)
    for lo,hi in ((16,40),(40,80),(80,150),(150,210),(210,400),(16,400)):
        m=(A>=lo)&(A<hi); print(lo,hi,m.sum(),'matched-prod median %.2f min %.2f max %.2f'%(np.median(d[m]),d[m].min(),d[m].max()),'| spread over 6 (order,width) median %.2f max %.2f'%(np.median(sp[m]),sp[m].max()),'| median |dB| %.2f'%np.median(abs(M[m,1])))
