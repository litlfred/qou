import numpy as np, itertools, sys
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from continuum_check import F, axes
NN=np.array([p for p in itertools.product((-1,0,1),repeat=3) if sum(x*x for x in p)==2],float)
AL=0.1
import os; KK=int(os.environ.get("KK","4"))
def inside(X,u,al,R):
    r=np.linalg.norm(X,axis=-1); c=np.where(r>0,(X@u)/np.where(r>0,r,1),1.)
    return r < R*(1-al*al/5+al*(3*c*c-1)/2)
def M(R,u,al,K):
    u=np.asarray(u,float);u/=np.linalg.norm(u)
    L=int(R*1.25)+3; g=np.arange(-L,L+1)
    P=np.array(np.meshgrid(g,g,g,indexing='ij')).reshape(3,-1).T
    P=P[P.sum(1)%2==0].astype(float)
    off=(np.arange(K)+.5)*2/K; tot=0
    for o in itertools.product(off,repeat=3):
        X=P+np.array(o); X=X[np.linalg.norm(X,axis=1)<R*1.3]
        X=X[inside(X,u,al,R)]
        for e in NN: tot+=np.count_nonzero(~inside(X+e,u,al,R))
    return tot/K**3
cont={k:None for k in axes}
for k,u in axes.items():
    f0=F(0,u,'leg',1500,3000); cont[k]=(F(AL,u,'leg',1500,3000)+F(-AL,u,'leg',1500,3000)-2*f0)/(AL*AL*f0)
print('continuum kappa at alpha=0.1:',{k:round(v,4) for k,v in cont.items()},flush=True)
for R in [float(x) for x in sys.argv[1:]]:
    row={}
    for k,u in axes.items():
        m0=M(R,u,0,KK); row[k]=(M(R,u,AL,KK)+M(R,u,-AL,KK)-2*m0)/(AL*AL*m0)
    print('R=%g A~%d'%(R,4/3*np.pi*R**3/2),' '.join('%s %.4f (Δ %+.4f)'%(k,row[k],row[k]-cont[k]) for k in row),flush=True)
