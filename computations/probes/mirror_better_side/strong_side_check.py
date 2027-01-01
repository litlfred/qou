"""Is the min(Z,N) side always the better-bound of the two sides of the fixed placement?
Structural check, no measured binding energy used. float64 diagnostic (ties at 1e-9 relative)."""
import sys,json,itertools
sys.path[:0]=[*[str(__import__('pathlib').Path(__file__).resolve().parents[3]/p) for p in ('','computations','tools/qou-substrate/python','computations/substrate')]]
import numpy as np, mpmath as mp
import tetrahedral_3d_simplicial_binding as T
from _precision import set_compute_dps  # noqa: E402
set_compute_dps(50)
q=mp.mpf('1.1099785827513808075916690956107688798744991218735787')
qn=lambda n:(q**n-q**-n)/(q-1/q)
rho=float(mp.sqrt(qn(2)*qn(3)/qn(4))); eta=float(qn(2)**2/(qn(3)**2*qn(4)))
inv=T.compute_k2_slot1_invariants(q,work_dps=60)
wl=float(inv['w_like_over_pn'])
bp=float(mp.mpf('0.51099895')*((1+q)/(1-1/q)**3)*inv['b1_k2_markov'])
print('b_pair',bp,'w_like',wl,'rho',rho,'eta',eta)
Amax=int(sys.argv[1])
pts=T.build_fcc_shell_ordering(Amax)
P=np.array(pts[:Amax]); D=((P[:,None]-P[None])**2).sum(-1)==2
def strong(A):
    adj=D[:A,:A]; deg=adj.sum(1); cap=np.minimum(1,3/np.maximum(1,deg))
    nb=[set(np.nonzero(adj[i])[0]) for i in range(A)]
    E=[(i,j) for i in range(A) for j in sorted(nb[i]) if j>i]
    F=[(i,j,k) for i,j in E for k in sorted(nb[i]&nb[j]) if k>j]
    K=[(i,j,k,m) for i,j,k in F for m in sorted(nb[i]&nb[j]&nb[k]) if m>k]
    pp=[i for i,(x,y,z) in enumerate(pts[:A]) if (x%2,y%2,z%2) in((0,0,0),(1,1,0))]; s=set(pp)
    order=pp+[i for i in range(A) if i not in s]
    M=np.zeros((A+1,A),int)
    for z in range(1,A+1): M[z]=M[z-1]; M[z,order[z-1]]=1
    e=np.array(E).reshape(-1,2); un=(M[:,e[:,0]]!=M[:,e[:,1]])
    ce=np.sqrt(cap[e[:,0]]*cap[e[:,1]])
    w=np.where(un,1,wl); Ec=bp*(w*ce).sum(1); Eu=bp*.5*w.sum(1)
    cells=0
    if F:
        f=np.array(F); c=np.cbrt(cap[f].prod(1)); cells=cells+bp*rho*(np.isin(M[:,f].sum(2),(1,2))*c).sum(1)
    if K:
        t=np.array(K); c=cap[t].prod(1)**.25; bal=M[:,t].sum(2)==2
        cells=cells+bp*rho**2*(bal*c).sum(1)
        by={}
        for n,tt in enumerate(K):
            for ed in itertools.combinations(tt,2): by.setdefault(ed,[]).append(n)
        h=[(a,b,u,v) for (u,v),l in by.items() for a,b in itertools.combinations(l,2)]
        if h:
            h=np.array(h); ch=np.sqrt(cap[h[:,2]]*cap[h[:,3]])
            cells=cells+bp*rho**2*eta*((bal[:,h[:,0]]&bal[:,h[:,1]])*ch).sum(1)
    return Ec+cells,Eu+cells
out={'capped':[],'contact':[]}; n=0
for A in range(2,Amax+1):
    for nm,S in zip(out,strong(A)):
        for z in range(0,A//2+1):
            d=S[z]-S[A-z]
            if nm=='capped': n+=1
            if d< -1e-9*max(1,abs(S[z])): out[nm].append((z,A-z,round(float(d),4)))
print('pairs tested',n)
for k,v in out.items():
    print(k,'pairs where the other side binds more:',len(v),'worst',sorted(v,key=lambda x:x[2])[:6],'first',v[:12])
    near=[x for x in v if 2*x[0]>=.6*(x[0]+x[1])]
    print('   of these with Z/A>=0.3:',len(near),near[:5])
json.dump(out,open('/tmp/sides.json','w'))
