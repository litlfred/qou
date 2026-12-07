"""Exact probe: 4 eigenlines of sigma1,sigma2 in the 2-dim block of H_3(q) vs the
6 antipodal vertex axes of the icosahedron (A5). Scope (a), exact sympy, no floats."""
import sympy as sp
from itertools import combinations
q = sp.symbols('q', positive=True)
x = q + 1/q                      # [2]_q
c2 = 1/x**2                      # cos^2 of the angle between the two sigma+ lines (braid relation)
m2 = sp.simplify((1-c2)/c2)      # tan^2 = [2]^2-1
print("tan^2 phi = [2]^2-1 =", sp.simplify(m2 - (q**2+1+q**-2)) == 0, "== [3]_q")
# braid relation check with explicit basis: v=(c,s), c^2=1/x^2
c = 1/x; s = sp.sqrt(1-c**2)
P1 = sp.Matrix([[1,0],[0,0]]); v = sp.Matrix([c,s]); P2 = v*v.T
S = lambda P: q*P - (1/q)*(sp.eye(2)-P)
s1, s2 = S(P1), S(P2)
br = (s1*s2*s1 - s2*s1*s2).applyfunc(lambda e: sp.simplify(e.subs(q, sp.Rational(11,10))))
hk = (s1*s1 - (q-1/q)*s1 - sp.eye(2)).applyfunc(sp.simplify)
print("braid relation residual at q=11/10 (exact):", br.applyfunc(lambda e: sp.nsimplify(sp.simplify(e))) )
print("Hecke relation sigma1^2=(q-1/q)sigma1+1:", hk == sp.zeros(2))
# cross-ratio of (0, inf; m, -1/m) = -m^2 = -[3]
print("cross-ratio of the four sigma-eigenlines = -[3]_q = -(q^2+1+q^-2)")
# icosahedron axes
phi = (1+sp.sqrt(5))/2
V = []
for a in (1,-1):
    for b in (1,-1):
        V += [(0,a,b*phi),(a,b*phi,0),(b*phi,0,a)]
# icosahedron axes
phi = (1+sp.sqrt(5))/2
V = []
for a in (1,-1):
    for b in (1,-1):
        V += [(0,a,b*phi),(a,b*phi,0),(b*phi,0,a)]
axes = []
for p_ in V:
    if not any(tuple(-t for t in p_)==a for a in axes): axes.append(p_)
assert len(axes)==6
# Every pair of antipodal pairs on the sphere has cross-ratio -tan^2(theta/2), theta the angle
# between the axes (Moebius invariance: rotate axis 1 to (0,inf)). So only the axis angles matter.
n2 = 1+phi**2
cosv=set()
for i,j in combinations(range(6),2):
    d = sum(a*b for a,b in zip(axes[i],axes[j]))
    cosv.add(sp.radsimp(sp.simplify(d/n2)))
print("exact cos(theta) between the 15 axis pairs:", cosv)
vals=set()
for cth in cosv:
    vals.add(sp.simplify(sp.radsimp(-(1-cth)/(1+cth))))
print("distinct cross-ratios -tan^2(theta/2):", vals)
for t in sorted(vals, key=str):
    X2 = sp.simplify(1 - t)
    print(" cross-ratio",t," => [2]^2 =",sp.radsimp(X2), " numeric", sp.N(X2,15), "[3]=",sp.N(-t,15))
# one-sided factors: o = tanh ln q
o = (q**2-1)/(q**2+1)
print("(1+o)/(1-o) = q^2:", sp.simplify((1+o)/(1-o)-q**2)==0)
print("(1+o)^-2 = norm^-1 * q^-2:", sp.simplify((1+o)**-2 - q**-2/(1-o**2))==0)
print("(1-o)^-2 = norm^-1 * q^+2:", sp.simplify((1-o)**-2 - q**2/(1-o**2))==0)
print("bar q->1/q sends o->-o:", sp.simplify(o.subs(q,1/q)+o)==0)
