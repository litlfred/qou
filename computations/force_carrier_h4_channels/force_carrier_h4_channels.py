"""Exact seminormal characters of the torus-knot carriers T(2,9) = s1^9 and T(3,5) = (s1 s2)^5
on every irreducible H_4(q) block, generic q, balanced normalisation s^2 = (q - 1/q) s + 1.
Checks the quadratic and braid relations on every block, then prints chi_lambda, alone and
with the molecular braid s1 s2 s3 appended. Exact sympy over Q(q); no floats.
Record for rem:force-carrier-channels-generic-q (issue #14952)."""
import sympy as sp, itertools
q=sp.symbols('q')
h=q-1/q
def qint(d): return (q**d-q**-d)/(q-1/q)
def partitions(n,maxp=None):
    if maxp is None: maxp=n
    if n==0: yield (); return
    for k in range(min(n,maxp),0,-1):
        for r in partitions(n-k,k): yield (k,)+r
def syt(lam):
    n=sum(lam); res=[]
    def rec(T,filled,k):
        if k>n: res.append(dict(T)); return
        for r in range(len(lam)):
            c=filled[r]
            if c<lam[r] and (r==0 or filled[r-1]>c):
                T[k]=(r,c); filled[r]+=1; rec(T,filled,k+1); filled[r]-=1; del T[k]
    rec({}, [0]*len(lam),1); return res
def rep(lam):
    Ts=syt(lam); idx={tuple(sorted(T.items())):j for j,T in enumerate(Ts)}; N=len(Ts); n=sum(lam)
    gens=[]
    for i in range(1,n):
        M=sp.zeros(N)
        for j,T in enumerate(Ts):
            (r1,c1),(r2,c2)=T[i],T[i+1]
            if r1==r2: M[j,j]=q
            elif c1==c2: M[j,j]=-1/q
            else:
                d=(c2-r2)-(c1-r1)  # content difference
                a=q**d/qint(d)
                M[j,j]=a
                T2=dict(T); T2[i],T2[i+1]=T[i+1],T[i]
                k=idx[tuple(sorted(T2.items()))]
                # off-diagonal: choose u=1 for pair with d>0, v=1+a*a' otherwise
                if d>0: M[k,j]=1
                else: M[k,j]=sp.simplify(1+a*(q**(-d)/qint(-d)))
        gens.append(M)
    return gens
def check(lam):
    g=rep(lam)
    for i,M in enumerate(g):
        assert sp.simplify(M*M-h*M-sp.eye(M.shape[0]))==sp.zeros(M.shape[0])
    for i in range(len(g)-1):
        assert sp.simplify(g[i]*g[i+1]*g[i]-g[i+1]*g[i]*g[i+1])==sp.zeros(g[0].shape[0])
    return g
n=4
reps={lam:check(lam) for lam in partitions(n)}
for (p,qq) in [(2,9),(3,5)]:
    print("T(%d,%d) on n=%d"%(p,qq,n))
    for lam,g in reps.items():
        B=sp.eye(g[0].shape[0])
        for _ in range(qq):
            for i in range(p-1): B=B*g[i]
        chi=sp.factor(sp.simplify(B.trace()))
        num,den=sp.fraction(sp.together(chi))
        print("  ",lam,"chi =",sp.expand(chi) if len(str(chi))<120 else chi)
print("--- with molecular braid s1 s2 s3 appended")
for (p,qq) in [(2,9),(3,5)]:
    print("T(%d,%d)*s1s2s3"%(p,qq))
    for lam,g in reps.items():
        B=sp.eye(g[0].shape[0])
        for _ in range(qq):
            for i in range(p-1): B=B*g[i]
        B=B*g[0]*g[1]*g[2]
        print("  ",lam, sp.expand(sp.simplify(B.trace())))
