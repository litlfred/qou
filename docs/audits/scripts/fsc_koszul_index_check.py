"""Exact checks for the note on [2g+1][2g+2]. Integers only; no measured value, no value of q."""
from collections import Counter
from math import comb
from fractions import Fraction
def mul(a,b):
    c=Counter()
    for i,x in a.items():
        for j,y in b.items(): c[i+j]+=x*y
    return Counter({k:v for k,v in c.items() if v})
def add(*ps):
    c=Counter()
    for p,s in ps:
        for k,v in p.items(): c[k]+=s*v
    return Counter({k:v for k,v in c.items() if v})
def n(m): return Counter({e:1 for e in range(-(m-1),m,2)})
def prod(*ms):
    r=Counter({0:1})
    for m in ms: r=mul(r,n(m))
    return r
def weights(k): return list(range(-(k-1),k,2))
def sym(k,d):   # graded by degree, from the product formula
    t=[Counter({0:1})]+[Counter() for _ in range(d)]
    for w in weights(k):
        for i in range(1,d+1): t[i]=add((t[i],1),(mul(t[i-1],Counter({w:1})),1))
    return t[d]
def ext(k,d):
    t=[Counter({0:1})]+[Counter() for _ in range(d)]
    for w in weights(k):
        for i in range(d,0,-1): t[i]=add((t[i],1),(mul(t[i-1],Counter({w:1})),1))
    return t[d]
# (i)
for g in range(0,9):
    P=prod(2*g+1,2*g+2)
    assert mul(n(2),sym(3,2*g))==P
    N=n(2*g+1); sq=mul(N,N); ad=Counter({2*e:v for e,v in N.items()})
    s2=Counter({e:Fraction(sq[e]+ad[e],2) for e in set(sq)|set(ad)})
    assert mul(n(2),Counter({e:int(v) for e,v in s2.items() if v}))==P
print("(i) [2]dim S^2g W = [2]dim Sym^2(V_{2g+1}) = [2g+1][2g+2], g=0..8")
# Koszul strands exact; every S^n W is the last cycle space
for k in(2,3):
    for d in range(1,13):
        assert not add(*[(mul(sym(k,d-j),ext(k,j)),(-1)**j) for j in range(k+1) if j<=d])
print("Euler characteristic 0 for k=2,3, degree 1..12")
# irreducibles of GL2 x GL3 (up to powers of det) with q-dimension exactly [9][10]
T=mul(n(2),prod(9,10)); q=[];c=[]
for m in range(1,91):
  for a in range(1,181):
    for b in range(a,181):
      if m*a*b*(a+b)==180:
        c.append((m,a,b))
        if mul(n(m),mul(n(a),mul(n(b),n(a+b))))==T: q.append((m,a,b))
print("classical dim 90:",c,"  exact q-dim:",q)
# other products of two cycle spaces (hooks) S^aV-hook x hook W : same list, hooks are irreducible
# (i) versus (ii) in general degrees
sol=[(k,l,g) for g in range(1,40) for k in range(2,40) for l in range(2,40) if k*comb(2*g+l-1,l-1)==(2*g-1+k)*(2*g-1+l)]
assert all(s[:2]==(2,3) for s in sol) and len(sol)==39
print("k*C(2g+k'-1,k'-1)=(2g-1+k)(2g-1+k') only at (2,3), all g<40")
# index of the charge, V charge 3, W charge -2
F=add((n(2),9),(n(3),4)); E=Counter();O=Counter()
for a in range(3):
  for b in range(4):
    t=mul(ext(2,a),ext(3,b)); w=(3*a-2*b)**2
    if (a+b)%2==0:E=add((E,1),(t,w))
    else:O=add((O,1),(t,w))
f=lambda p:dict(sorted(p.items()))
print("index on V+W:",f(F),sum(F.values())); print("even part of ext(V+W):",f(E),sum(E.values())); print("odd:",f(O),sum(O.values()))
P=prod(9,10)
for nm,X in(("V+W",F),("even",E)):
    assert all(X[e]==X[-e] for e in X); print(nm,"top exponent",max(X),"vs",max(P))
qP=Counter({e+1:v for e,v in P.items()}); print("q[9][10] bar invariant:",all(qP[e]==qP[-e] for e in qP))
