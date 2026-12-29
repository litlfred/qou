"""N7: sign of the determinant on the cylinder of N2, and the sampled Z against the exact one."""
import numpy as np, sys, os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from negative_mass_response import ops,combine,response
rng=np.random.default_rng(5); L,N=5,24; g0,g1=np.diag([1.,-1]),np.array([[0,1.],[1,0]]); I=np.eye(2)
for m,t in ((-.7,.1),(-.7,1.),(-.5,1.),(-.3,1.)):
    Z=response(combine(ops(L,m,t),t,1),N,L)[3]; d=[]
    for _ in range(10):
        n=200; th=np.concatenate([np.zeros((n,N,1)),np.cumsum(rng.normal(0,t**.5,(n,N,L-1)),2)],2); phi=np.exp(1j*rng.uniform(0,2*np.pi,(n,1,1))); M=np.zeros((n,2*N*L,2*N*L),complex); r=range(2*N*L); M[:,r,r]=m+2
        for s in range(N):
            for y in range(L):
                i,j=2*(s*L+y),2*(((s+1)%N)*L+y); u=np.exp(1j*th[:,s,y])[:,None,None]*(-phi if s==N-1 else 1)
                M[:,i:i+2,j:j+2]-=u*(I-g0)/2; M[:,j:j+2,i:i+2]-=u.conj()*(I+g0)/2
                if y+1<L: M[:,i:i+2,i+2:i+4]-=(I-g1)/2; M[:,i+2:i+4,i:i+2]-=(I+g1)/2
        d.append(np.linalg.det(M).real/Z)
    d=np.concatenate(d); print(f"m {m} t {t}: det<0 {(d<0).mean():.3f}, sampled Z / exact Z {d.mean():.3f} +- {d.std()/len(d)**.5:.3f}",flush=True)
