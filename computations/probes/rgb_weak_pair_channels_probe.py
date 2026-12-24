"""Preregistered (thread, 2026-12-06): combined (colour weight, T3) grading and the mixed pair channels.
Quark strand = C^3 (colour, U_t(sl3)) x C^2 (weak, U_s(sl2)); two-strand braid generator on the combined
36-dim space = R_colour (x) R_weak (Jimbo, same form as rgb_colour_rmatrix_s3_probe).
Predictions: P1 the combined generator conserves (colour weight, T3) exactly.  P2 eigenvalues are products
{ts, -t/s, -s/t, 1/(ts)} with multiplicities 18, 6, 9, 3 (colour sym 6/anti 3 times weak sym 3/anti 1).
P3 the two MIXED channels (colour sym x weak anti: -t/s ; colour anti x weak sym: -s/t) have equal eigenvalue
iff s = t (the N30 coincidence), but their multiplicities are 6 and 9, so they are never exchanged by a
symmetry.  Exact Fractions, scope (a); the corpus 'pair channel' definition is not used, only this construction."""
from fractions import Fraction as F
from itertools import product
def jimbo(n,t):
    ti=1/t; idx=list(product(range(n),repeat=2)); pos={s:i for i,s in enumerate(idx)}
    M=[[F(0)]*(n*n) for _ in range(n*n)]
    for s in idx:
        a,b=s
        outs=[((a,a),t)] if a==b else ([((b,a),F(1))] if a<b else [((b,a),F(1)),((a,b),t-ti)])
        for o,c in outs: M[pos[o]][pos[s]]+=c
    return idx,M
def kron_pair(t,s):
    ic,Mc=jimbo(3,t); iw,Mw=jimbo(2,s)
    # states: (c1,w1,c2,w2); generator = R_c on (c1,c2) x R_w on (w1,w2)
    idx=list(product(range(3),range(2),range(3),range(2))); pos={x:i for i,x in enumerate(idx)}
    pc={x:i for i,x in enumerate(ic)}; pw={x:i for i,x in enumerate(iw)}
    N=len(idx); M=[[F(0)]*N for _ in range(N)]
    for x in idx:
        c1,w1,c2,w2=x
        for (a,b) in ic:
            cc=Mc[pc[(a,b)]][pc[(c1,c2)]]
            if cc==0: continue
            for (u,v) in iw:
                ww=Mw[pw[(u,v)]][pw[(w1,w2)]]
                if ww==0: continue
                M[pos[(a,u,b,v)]][pos[x]]+=cc*ww
    return idx,M
def nullity(M,lam):
    n=len(M); m=[[M[i][j]-(lam if i==j else 0) for j in range(n)] for i in range(n)]; r=0
    for c in range(n):
        p=next((i for i in range(r,n) if m[i][c]!=0),None)
        if p is None: continue
        m[r],m[p]=m[p],m[r]; inv=1/m[r][c]; m[r]=[x*inv for x in m[r]]
        for i in range(n):
            if i!=r and m[i][c]!=0: f=m[i][c]; m[i]=[x-f*y for x,y in zip(m[i],m[r])]
        r+=1
    return n-r
for t,s in ((F(3,2),F(3,2)),(F(3,2),F(2))):
    idx,M=kron_pair(t,s)
    inv=lambda x:(x[0:1],x[1:2])
    def grade(x): c1,w1,c2,w2=x; return (tuple(sum(1 for y in (c1,c2) if y==k) for k in range(3)), (w1==0)+(w2==0))
    cons=all(grade(idx[i])==grade(idx[j]) for i in range(len(idx)) for j in range(len(idx)) if M[i][j]!=0)
    lam={"ts":t*s,"-t/s":-t/s,"-s/t":-s/t,"1/(ts)":1/(t*s)}
    mult={k:nullity(M,v) for k,v in lam.items()}
    print("t",t,"s",s,"grading conserved",cons,"eigen mult",mult,"sum",sum(mult.values()),
          "mixed eigenvalues equal:",lam["-t/s"]==lam["-s/t"])
