"""S5 stabiliser action on the zero mode of each odd spin structure of Bring's curve.
Exact (sympy, integer F2 arithmetic). See PREREGISTRATION.md. No measured input."""
import itertools, sympy as sp

# 1. Theta model (corpus prop:bring-theta-characteristic-orbits): stabiliser of each odd orbit.
def c5(e):
    u, v = e
    return (((u[0]+u[1]+u[2]+u[3]) % 2, u[0], u[1], u[2]),
            (v[3], (v[0]+v[3]) % 2, (v[1]+v[3]) % 2, (v[2]+v[3]) % 2))
def tr(e):
    u, v = e
    return ((u[1], u[0], u[2], u[3]), (v[1], v[0], v[2], v[3]))
H = [(u, v) for u in itertools.product((0, 1), repeat=4) for v in itertools.product((0, 1), repeat=4)]
idx = {e: i for i, e in enumerate(H)}
gens = [tuple(idx[f(e)] for e in H) for f in (c5, tr)]
ID = tuple(range(256)); G = {ID}; fr = [ID]
while fr:
    nw = []
    for g in fr:
        for s in gens:
            h = tuple(s[g[i]] for i in range(256))
            if h not in G: G.add(h); nw.append(h)
    fr = nw
assert len(G) == 120
odd = [i for i, e in enumerate(H) if sum(a*b for a, b in zip(*e)) % 2 == 1]
def order(g):
    k, h = 1, g
    while h != ID: h = tuple(g[h[j]] for j in range(256)); k += 1
    return k
fixcount = lambda g: sum(1 for j in odd if g[j] == j)
# conjugacy class of an involution by fixed-odd count: transpositions vs double transpositions
inv = [g for g in G if order(g) == 2]
classes = {}
for g in inv: classes.setdefault(fixcount(g), []).append(g)
print("involution classes (fixed odd thetas: class size):", {k: len(v) for k, v in classes.items()})
assert {len(v) for v in classes.values()} == {10, 15}
transp_fix = [k for k, v in classes.items() if len(v) == 10][0]
seen = set(); orbits = []
for i in odd:
    if i in seen: continue
    orb = {g[i] for g in G}; seen |= orb
    stab = [g for g in G if g[i] == i]
    invs = [g for g in stab if order(g) == 2]
    orbits.append((len(orb), len(stab), all(fixcount(g) == transp_fix for g in invs)))
print("odd orbits (size, |stab|, every stabiliser involution is a transposition):", orbits)
assert sorted(o[0] for o in orbits) == [20, 20, 20, 60] and all(o[2] for o in orbits)

# 2. The 20-orbits exactly: planes fixed by S3 on {1,2,3} are x4 + t x5 = 0. On such a plane the
# intersection points are (x1,x2,x3,x4,x5) with x1..x3 the roots of a cubic; tritangent iff the cubic
# has a repeated root (then S3 permutes 3 points transitively, each of multiplicity 2).
t, y, s = sp.symbols('t y s')
x4, x5 = -t, 1
e1 = -(x4+x5); p2 = -(x4**2+x5**2); p3 = -(x4**3+x5**3)
e2 = (e1**2-p2)/2; e3 = (p3-e1*p2+e2*e1)/3
cub = y**3 - e1*y**2 + e2*y - e3
f = sp.expand(-sp.discriminant(cub, y))
assert f == 16*t**6-24*t**5+35*t**4-50*t**3+35*t**2-24*t+16
# no triple root at a root of f: e1^2 - 3 e2 and f coprime
assert sp.gcd(sp.Poly(sp.numer(sp.together(e1**2-3*e2)), t), sp.Poly(f, t)).degree() == 0
assert f.subs(t, 1) != 0 and f.subs(t, -1) != 0   # so (45) moves each plane: stabiliser exactly S3
c = sp.Poly(16*s**3-24*s**2-13*s-2, s)            # s = t + 1/t; t <-> 1/t is the swap (45)
assert sp.expand(f - t**3*c.as_expr().subs(s, t+1/t)) == 0
print("s-cubic irreducible:", c.is_irreducible, " disc:", sp.discriminant(c),
      " real roots:", sum(1 for r in c.real_roots()))

# 3. Charge. H0(K) = (linear forms) (x) sign (Poincare residue of the S5-invariant complete
# intersection). If g.l = lambda(g) l then g acts on omega_l by chi = sign*lambda, and on the zero
# mode of theta = O(D) by psi with psi^2 = chi^-1.
# 20-orbits: l = x4 + t x5 is S3{1,2,3}-invariant: lambda = 1, chi = sign.
# 60-orbit: stabiliser <(12)>; its sign eigenline is x1 = x2 alone, which is not tritangent (below),
# so the plane lies in the trivial eigenspace: lambda = 1, chi((12)) = -1.
X = sp.symbols('x1:6')
# x1 = x2 plane: points have x1 = x2 = a; tritangency would need the 6 points to pair up.
a, b = sp.symbols('a b')
sub = {X[0]: a, X[1]: a}
# remaining x3,x4,x5 with x3+x4+x5 = -2a, sum squares = -2a^2, sum cubes = -2a^3: roots of a cubic in z
E1 = -2*a; P2 = -2*a**2; P3 = -2*a**3
E2 = (E1**2-P2)/2; E3 = (P3-E1*P2+E2*E1)/3
# points: a=1 chart; 6 points = orderings of the 3 roots; paired iff repeated root
z = sp.symbols('z')
disc_x1x2 = sp.discriminant(z**3 - E1*z**2 + E2*z - E3, z).subs(a, 1)
print("x1 = x2 plane: cubic discriminant", disc_x1x2, "(nonzero: 6 distinct points, not tritangent)")
assert disc_x1x2 != 0
print("chi on stabiliser: transposition -> -1, 3-cycle -> +1, in all four odd orbits")
