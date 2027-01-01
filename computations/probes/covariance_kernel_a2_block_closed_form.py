"""Closed form of a 3-block of S_n of any weight w (bean qou-ogrk). Needs sympy.

A 3-core is fixed by its runner tops X1 < X2 = X1 + x < X3 = X2 + y (abacus with 3
runners), x = y (mod 3), 3 not dividing x. The members of its weight-w block are the
3-multipartitions (p, q, r) of w: on each runner the i-th bead from the top moves down
by the i-th part. Telescoping f = n! Delta(beta) / prod beta_i! over the runners gives
f up to a block constant as a rational function of x, y (block(w)[1]), and the content
sums up to a block constant (block(w)[2]). The derivation is written for x = y = 1
(mod 3); weight2_probe and the checks in covariance_kernel_a2_weight3_probe.py compare
against exact data in both residue classes.
"""
import sympy as sp, itertools, sys
x,y,V=sp.symbols('x y V')
def partitions(n,m=None):
    if m is None: m=n
    if n==0: yield (); return
    for k in range(min(n,m),0,-1):
        for p in partitions(n-k,k): yield (k,)+p
def multiparts(w):
    for a in range(w+1):
        for b in range(w-a+1):
            c=w-a-b
            for p in partitions(a):
                for q in partitions(b):
                    for r in partitions(c): yield (p,q,r)
def tops(c):
    # residue class (1,1): X1=3c, X2=X1+x, X3=X2+y ; x,y ≡1 mod 3 symbolic
    X1=sp.Integer(3*c); return [X1, X1+x, X1+x+y]
def nb(T,r,c):
    # bead counts: runner residues 0,1,2 ; T_r = res + 3(m-1)
    return (T[r]-r)/3+1
def member(mp,c,w):
    T=tops(c); moves=[(r,i,k) for r in range(3) for i,k in enumerate(mp[r])]
    N=sum(nb(T,r,c) for r in range(3))
    R=sp.Integer(1); mv=[(T[r]-3*d, T[r]-3*d+3*k, r, d, k) for (r,d,k) in moves]
    for (fr,to,r,d,k) in mv:
        for q in range(3):
            full=sp.Integer(1)
            for j in range(k): full*=(V+nb(T,q,c)+j)/(V+j)
            for (rr,dd,kk) in moves:
                if rr==q: full/=(V+k+dd)/(V+dd)
            R*=sp.cancel(full).subs(V,(fr-T[q])/3)
        R/=sp.prod([fr+j for j in range(1,3*k+1)])
    for p1,p2 in itertools.combinations(mv,2): R*=(p1[1]-p2[1])/(p1[0]-p2[0])
    Dl=sp.expand(sum(sum((T[r]-3*d+j-N)**2 for j in range(1,3*k+1)) for (r,d,k) in moves))
    return sp.factor(sp.cancel(R)), Dl
def block(w):
    c=w  # enough beads on every runner
    out=[member(mp,c,w) for mp in multiparts(w)]
    D0=out[0][1]
    return list(multiparts(w)), [o[0] for o in out], [sp.expand(o[1]-D0) for o in out]
if __name__=='__main__':
    w=int(sys.argv[1])
    mps,R,D=block(w)
    for mp,r,d in zip(mps,R,D): print(mp, r, sp.factor(d))
