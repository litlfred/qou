"""Tait-edge weight derivation probe (Option 2). Exact Laurent polynomials in A (dict exp->int).
Claim T1: Kauffman bracket of the closed braid = unit monomial * Potts Z(G; Q=d^2, v_e=d*A^{2 s_e}) / d^{|V|+1},
d=-A^2-A^-2, G the signed Tait graph from TaitGraphTower.taitEdges. Weight is DERIVED from
the Kauffman crossing split (A and A^-1 smoothings), not chosen.
Claim T2: at the Goeritz specialisation the tree sum with weights s_e gives det 5 / 16.
Independent oracle: bracket by Temperley-Lieb state sum on the braid word."""
from itertools import product, combinations
def padd(a,b):
    r=dict(a)
    for k,v in b.items():
        r[k]=r.get(k,0)+v
        if r[k]==0: del r[k]
    return r
def pmul(a,b):
    r={}
    for k,v in a.items():
        for l,w in b.items(): r[k+l]=r.get(k+l,0)+v*w
    return {k:v for k,v in r.items() if v}
def ppow(a,n):
    r={0:1}
    for _ in range(n): r=pmul(r,a)
    return r
d={2:-1,-2:-1}
# ---- Tait graph (mirrors TaitGraphTower.lean)
def slot(l): return l[0]+1
def cnt(w,j,t): return sum(1 for l in w[:t] if slot(l)==j)
def tot(w,j): return cnt(w,j,len(w))
def region(w,j,t): return (j, 0 if tot(w,j)==0 else cnt(w,j,t)%tot(w,j))
def edge(w,t,l):
    if slot(l)%2==1: return (region(w,slot(l),t),region(w,slot(l),t+1),l[1])
    return (region(w,slot(l)-1,t),region(w,slot(l)+1,t),-l[1])
def tait(w): return [edge(w,t,l) for t,l in enumerate(w)]
def comps(vs,E):
    p={v:v for v in vs}
    def f(x):
        while p[x]!=x: p[x]=p[p[x]]; x=p[x]
        return x
    for u,v in E: p[f(u)]=f(v)
    return len({f(v) for v in vs})
def potts(E,sg=1):
    vs=sorted({x for e in E for x in e[:2]})
    Z={}
    for m in product([0,1],repeat=len(E)):
        S=[e for e,b in zip(E,m) if b]
        k=comps(vs,[(e[0],e[1]) for e in S])
        t={0:1}
        for e in S: t=pmul(t,pmul(d,{2*sg*e[2]:1}))
        Z=padd(Z,pmul(ppow(d,2*k),t))   # Q^k with Q=d^2
    return Z
# ---- oracle: bracket of closed 3-braid via TL state sum, loops counted by closure
def bracket_braid(w,n=3):
    tot_={}
    for m in product([0,1],repeat=len(w)):
        # smoothing: identity strand-pairing (0) or cup-cap (1), A-weight by sign
        pair={}  # union-find over (level,strand) points
        par={}
        def f(x):
            par.setdefault(x,x)
            while par[x]!=x: par[x]=par[par[x]]; x=par[x]
            return x
        def u(a,b): par[f(a)]=f(b)
        wt={0:1}
        for t,(i,e) in enumerate(w):
            # A-smoothing of sigma_i^e : identity if e=+1 else cupcap
            A_is_id = (e==1)
            ident = (m[t]==0)==A_is_id
            wt=pmul(wt,{1 if (m[t]==0) else -1:1})
            for s in range(n):
                if s in (i,i+1): continue
                u((t,s),(t+1,s))
            if ident: u((t,i),(t+1,i)); u((t,i+1),(t+1,i+1))
            else: u((t,i),(t,i+1)); u((t+1,i),(t+1,i+1))
        for s in range(n): u((0,s),(len(w),s))
        pts={f((t,s)) for t in range(len(w)+1) for s in range(n)}
        loops=len(pts)
        tot_=padd(tot_,pmul(wt,ppow(d,loops-1)))
    return tot_
def unit_equiv(P,Qp):
    if not P or not Qp: return P==Qp
    for sgn in (1,-1):
        k=min(P)-min(Qp)
        if all(P.get(x+k,0)==sgn*Qp.get(x,0) for x in Qp) and len(P)==len(Qp): return True
    return False
def tree_det(E):
    import fractions
    vs=sorted({x for e in E for x in e[:2]}); n=len(vs); idx={v:i for i,v in enumerate(vs)}
    L=[[fractions.Fraction(0)]*n for _ in range(n)]
    for a,b,s in E:
        i,j=idx[a],idx[b]
        L[i][i]+=s;L[j][j]+=s;L[i][j]-=s;L[j][i]-=s
    M=[r[1:] for r in L[1:]]; m=n-1; det=fractions.Fraction(1)
    for c in range(m):
        p=next((r for r in range(c,m) if M[r][c]!=0),None)
        if p is None: return 0
        if p!=c: M[c],M[p]=M[p],M[c]; det=-det
        det*=M[c][c]
        for r in range(c+1,m):
            f=M[r][c]/M[c][c]
            for k in range(c,m): M[r][k]-=f*M[c][k]
    return abs(det)
for name,w,dt in [("fig8",[(0,1),(1,-1),(0,1),(1,-1)],5),("Borromean",[(0,1),(1,-1)]*3,16)]:
    E=tait(w); V=len({x for e in E for x in e[:2]}); B=bracket_braid(w); Zs={sg:potts(E,sg) for sg in (1,-1)}
    print(name,"edges",E)
    print(" T1 Potts(v=d*A^{2s}) ~ bracket up to unit monomial, sign +/-:",[unit_equiv(Zs[g],pmul(B,ppow(d,V+1))) for g in (1,-1)])
    print(" T2 |Goeritz det| =",tree_det(E),"expected",dt)
    import cmath
    Ap=cmath.exp(1j*cmath.pi/4)
    print(" T3 |bracket at A=e^{i pi/4} (q=A^2=i, d=0)| =",round(abs(sum(c*Ap**k for k,c in B.items())),9),"; edge weight v_e/d=q^s=i*s there")
