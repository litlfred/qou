import io,contextlib,os,sys,itertools
import numpy as np
from math import gcd
here=os.path.dirname(os.path.abspath(__file__));g={}
with contextlib.redirect_stdout(io.StringIO()): exec(compile(open(here+'/fcc_cover_of_bring.py').read(),'c','exec'),g)
G,V,ori,Eidx,mul,t,ne=[g[k] for k in('G','V','ori','Eidx','mul','t','ne')]
# edge weight in the lattice: a cocycle phi: C1->Z^3 with phi = M on cycles. Tree gauge.
Pm=np.array(g['P'].tolist(),dtype=float); sols=g['sols']
C=np.array([[2,-1,0],[-1,2,-1],[0,-1,2]],float); chol=np.linalg.cholesky(C)
eds=[(V[x],V[mul(x,t)],Eidx[x]) for x in G if ori[x]==1]
par={0:None};fr=[0]
while fr:
    u=fr.pop(0)
    for a,b,e in eds:
        for x,y,s in((a,b,1),(b,a,-1)):
            if x==u and y not in par: par[y]=(x,e,s);fr.append(y)
def path(v):
    c=np.zeros(ne)
    while par[v]: x,e,s=par[v];c[e]+=s;v=x
    return c
for ab in((1,0),(0,1),(1,1),(1,-1)):
    v=[ab[0]*x+ab[1]*y for x,y in zip(*sols)]; M=np.array([v[8*i:8*i+8] for i in range(3)],float)
    W={}
    for a,b,e in eds:
        c=path(a)-path(b);c[e]+=1; W[e]=np.rint(M@(Pm@c)).astype(int)
    vec=np.array(list(W.values()))
    H=g['fmpz_mat'](vec.tolist()).hnf(); B=np.array([[int(H[i,j]) for j in range(3)] for i in range(3)],float)
    coef={e:np.rint(np.linalg.solve(B.T,w)).astype(int) for e,w in W.items()}
    n=16;ks=np.arange(n)/n
    for q in(1.1,2.5):
        m2=q+1/q-2;acc={}
        Gk=np.zeros((n,n,n),complex)
        K=np.array(list(itertools.product(ks,repeat=3)))
        L=np.zeros((len(K),30,30),complex); L[:,range(30),range(30)]=4+m2
        for a,b,e in eds:
            ph=np.exp(2j*np.pi*(K@coef[e])); L[:,a,b]-=ph; L[:,b,a]-=ph.conj()
        g0=np.linalg.inv(L)[:,0,0].reshape(n,n,n); R=np.fft.fftn(g0).real/n**3
        sh={}
        for z in itertools.product(range(-4,5),repeat=3):
            w=np.array(z)@B; r2=w@C@w; sh.setdefault(round(r2,6),[]).append(R[z])
        ks_=sorted(sh)[:7]; u=ks_[1]
        print("map",ab,"q",q,"| shells r^2/min, count, mean pull/own site, spread:"," ; ".join(f"{k/u:.2f} {len(sh[k])} {np.mean(sh[k])/R[0,0,0]:.4f} ({np.ptp(sh[k])/max(1e-30,np.mean(sh[k])):.2f})" for k in ks_))
