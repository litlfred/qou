"""Exact checks for 2027-01-02-nine-from-generations-and-charge-types.md. Letters: r of W with Q = -1/r, two of V with Q = 1, 0."""
from fractions import Fraction as F
from itertools import combinations, product
import sympy as sp
q = sp.symbols('q')
def br(n, p=q): return sum(p**(n-1-2*i) for i in range(n))
def states(r):
    c = [F(-1, r)]*r+[F(1), F(0)]
    for k in range(0, r+3, 2):
        for t in combinations(range(r+2), k): yield sum(c[i] for i in t)
for r in (2, 3, 4, 5, 7):
    sizes = {abs(x) for x in states(r)}; assert sizes == {F(i, r) for i in range(r+1)}
    s = sum(x*x for x in states(r)); assert s == F(2**r*(r+1), 2*r), (r, s)   # half of 2^(r+2)/4 * (1/r + 1)
print('sizes of charge: 0, 1/r, ..., 1; sum of Q^2 over the even half = 2^(r-1)(r+1)/r, for r = 2, 3, 4, 5, 7')
# Each particle once (left and right together): half of that, times N. When is it r N - 1?
hits = [(r, N) for r in range(2, 60) for N in range(1, 200) if F(N*2**(r-2)*(r+1), r) == r*N-1]
print('N 2^(r-2)(r+1)/r = r N - 1 for (r, N) in', hits)
for r, N in product(range(1, 6), repeat=2): assert sp.expand(br(r*N)-br(r)*br(N, q**r)) == 0
print('[rN] = [r][N]_(q^r): r, N <= 5')
# Step of the lepton ladder: the full twist on V x V, ratio of its two values, whatever the scale.
step = sp.simplify(q**2/q**-2); print('full twist on two strands, ratio of the two values:', step, '; needed for the string: q^(2r)')
# r^2: character of W x W* against [r^2]
for r in range(2, 7):
    assert sp.expand(br(r)**2-sum(br(2*i+1) for i in range(r))) == 0 and sp.expand(br(r)**2-br(r*r)) != 0
print('[r]^2 = [1]+[3]+...+[2r-1], never [r^2], r = 2..6')
# q-Casimir on spin l: F E + [m][m+1] with F E = [l-m][l+m+1] on the weight m
def nb(n): return (q**n-q**-n)/(q-1/q)
for l in range(1, 11):
    for m in range(-l, l+1): assert sp.simplify(nb(l-m)*nb(l+m+1)+nb(m)*nb(m+1)-nb(l)*nb(l+1)) == 0
print('q-Casimir on spin l is [l][l+1], l <= 10')
# First harmonic of each one-dimensional character of a mirror group of the sphere (Molien series, harmonic part).
t = sp.symbols('t')
import itertools
def perm_group():
    for p in itertools.permutations(range(3)):
        for s in itertools.product((1, -1), repeat=3): yield sp.Matrix(3, 3, lambda i, j: s[i] if p[i] == j else 0)
def first(G, chi):
    f = sum(sp.Rational(chi(g))/(sp.eye(3)-t*g).det() for g in G)/len(G)
    h = sp.series(sp.cancel(sp.together(f*(1-t**2))), t, 0, 16).removeO()
    return next(d for d in range(1, 16) if h.coeff(t, d) != 0)
Oh = list(perm_group()); sg = lambda g: sp.prod([x for x in g if x != 0])
Td = [g for g in Oh if sg(g) == 1]; det = lambda g: g.det()
mir = lambda G: sum(1 for g in G if g.det() == -1 and g*g == sp.eye(3) and g.trace() == 1)
print('tetrahedron: order', len(Td), 'mirrors', mir(Td), '; first invariant', first(Td, lambda g: 1), ', first alternating', first(Td, det))
print('with its mirror image: order', len(Oh), 'mirrors', mir(Oh), '; first degree for the characters 1, sign, det*sign, det:',
      first(Oh, lambda g: 1), first(Oh, sg), first(Oh, lambda g: det(g)*sg(g)), first(Oh, det))
c, s3 = sp.Rational(-1, 2), sp.sqrt(3)/2
rot = sp.Matrix([[c, -s3, 0], [s3, c, 0], [0, 0, 1]]); D3h = [rot**i*a*b for i in range(3) for a in (sp.eye(3), sp.diag(1, -1, 1)) for b in (sp.eye(3), sp.diag(1, 1, -1))]
D3h = [sp.simplify(g) for g in D3h]
print('two tetrahedra on a common face: order', len(D3h), 'mirrors', mir(D3h), '; first alternating', first(D3h, det))
# Full twist on V x V, trivial determinant: values q and q^-3 up to order; k-th powers are never 1 at generic q
print('full twist, third power:', [sp.simplify(x**3) for x in (q, q**-3)])
w = {}
for a, b in product((2, 0, -2), repeat=2): w[a+b] = w.get(a+b, 0)+1
print('[3][3]: weights with multiplicities', w, '; [3]_q [3]_(q^3):', sorted(a+3*b for a, b in product((2, 0, -2), repeat=2)))
