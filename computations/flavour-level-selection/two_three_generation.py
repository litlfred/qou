# Verify (2,3)-generation of Blichfeldt's primitive groups and element orders.
from itertools import permutations, product
def mul(p,q): return tuple(p[i] for i in q)  # (p*q)(i)=p(q(i))
def order(p):
    e=tuple(range(len(p))); k=1; r=p
    while r!=e: r=mul(r,p); k+=1
    return k
def closure(gens):
    e=tuple(range(len(gens[0]))); S={e}; fr=[e]
    while fr:
        nf=[]
        for a in fr:
            for g in gens:
                b=mul(a,g)
                if b not in S: S.add(b); nf.append(b)
        fr=nf
    return S
def sign(p):
    s=1; seen=set()
    for i in range(len(p)):
        if i in seen: continue
        j=i; L=0
        while j not in seen: seen.add(j); j=p[j]; L+=1
        s*= (-1)**(L-1)
    return s
def report(name,G):
    G=list(G); n=len(G)
    ords=sorted({order(g) for g in G})
    inv=[g for g in G if order(g)==2]; thr=[g for g in G if order(g)==3]
    gen=None
    for x in inv:
        for y in thr:
            if len(closure([x,y]))==n: gen=(x,y); break
        if gen: break
    N=order(mul(gen[0],gen[1])) if gen else None
    # all N realised
    Ns=set()
    if gen:
        for x in inv:
            for y in thr:
                if len(closure([x,y]))==n: Ns.add(order(mul(x,y)))
    print(f"{name}: |G|={n} element orders={ords} (2,3)-generated={gen is not None} orders of xy={sorted(Ns)}")
A5=[p for p in permutations(range(5)) if sign(p)==1]
A6=[p for p in permutations(range(6)) if sign(p)==1]
report("A5",A5); report("A6",A6)
# PSL(2,7) on P^1(F_7): points 0..6, inf=7
def mob(a,b,c,d):
    def f(z):
        if z==7: return 7 if c==0 else (a*pow(c,-1,7))%7
        den=(c*z+d)%7
        if den==0: return 7
        return ((a*z+b)*pow(den,-1,7))%7
    return tuple(f(z) for z in range(8))
P=closure([mob(1,1,0,1),mob(0,6,1,0)])
report("PSL(2,7)",P)
# affine groups 3^2:H on F_3^2 (9 points), H in SL(2,3)
pts=[(i,j) for i in range(3) for j in range(3)]
idx={p:k for k,p in enumerate(pts)}
def aff(M,t):
    return tuple(idx[((M[0][0]*x+M[0][1]*y+t[0])%3,(M[1][0]*x+M[1][1]*y+t[1])%3)] for (x,y) in pts)
I=((1,0),(0,1))
def H(gens): return closure([aff(M,(0,0)) for M in gens]+[aff(I,(1,0)),aff(I,(0,1))])
SL23=[((1,1),(0,1)),((1,0),(1,1))]
Q8=[((0,1),(2,0)),((1,1),(1,2))]
Z4=[((0,1),(2,0))]
report("Hessian 216 = 3^2:SL(2,3)",H(SL23)); report("Hessian 72 = 3^2:Q8",H(Q8)); report("Hessian 36 = 3^2:4",H(Z4))
