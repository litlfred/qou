"""E3: are three chiral Z/2 choices one torsor?  (issue #14203)

Preregistered in docs/audits/2026-12-13-one-bit-torsors-e3.md section 0, before
this file was run.  Exact arithmetic only (sympy rationals, F_2 bitmasks); no
floats and no measured value of q.

T1  Kummer classes over k = Q(d), d transcendental:
      (a) chiral root   t^2 + d t + 1   disc d^2 - 4
      (b) colour        x^2 + 1          disc -4  ~ -1
      (c2) rulings of the quadric I+J on sum x = 0   disc = det = 5
    Same torsor  <=>  same class in k*/k*^2.  We test all 7 non-empty products.
T2  Mirror (c -> c^{-1}) and duality (W -> W*) on the U_q(sl_3) fundamental
    R-matrix: which of (a), (b) each moves.
T3  Orbits of Bring's extended symmetry group on H_1(X; F_2) \\ {0}.
"""
import itertools
from sympy import (symbols, factor_list, Rational, sqrt, simplify, eye, zeros,
                   Matrix, kronecker_product, expand, Poly, S)

d, q = symbols('d q')
out = {}

# ---------------------------------------------------------------- T1
def is_square_in_Qd(expr):
    """A nonzero rational function of d is a square in Q(d) iff its constant
    factor is a rational square and every irreducible factor has even
    multiplicity."""
    c, facs = factor_list(expand(expr), d)
    c = Rational(c)
    if c < 0:
        return False
    if sqrt(c).is_rational is not True:
        return False
    return all(m % 2 == 0 for _, m in facs)

classes = {'a': d**2 - 4, 'b': S(-1), 'c2': S(5)}
t1 = {}
for r in range(1, 4):
    for combo in itertools.combinations(classes, r):
        prod = S(1)
        for k in combo:
            prod *= classes[k]
        t1['*'.join(combo)] = is_square_in_Qd(prod)
out['T1_square'] = t1
assert not any(t1.values()), t1  # all 7 products non-square: independent
print('T1 generic d: no product of the three classes is a square ->',
      'independent, Galois group (Z/2)^3')

# special values of d where two classes merge (reported, not used in any proof)
merges = []
for dv in range(-6, 7):
    D = dv**2 - 4
    if D == 0:
        continue
    for name, c in (('a~b', -1), ('a~c2', 5), ('a~b*c2', -5)):
        x = Rational(D * c)
        if x > 0 and sqrt(x).is_rational:
            merges.append((dv, name))
out['T1_integer_merges'] = merges
print('T1 integer d with a merge:', merges)

# ruling discriminant: Gram I+J on {sum x = 0} in the basis e_i - e_5
G = Matrix(4, 4, lambda i, j: 2 if i == j else 1)
assert G.det() == 5
print('T1 Gram det (rank 4, disc = det) =', G.det())

# ---------------------------------------------------------------- T2
N = 3
def E(i, j):
    m = zeros(N, N); m[i, j] = 1; return m
R = zeros(N * N, N * N)
for i in range(N):
    R += q * kronecker_product(E(i, i), E(i, i))
for i in range(N):
    for j in range(N):
        if i != j:
            R += kronecker_product(E(i, i), E(j, j))
for i in range(N):
    for j in range(N):
        if i < j:
            R += (q - 1 / q) * kronecker_product(E(i, j), E(j, i))
P = zeros(N * N, N * N)
for i in range(N):
    for j in range(N):
        P += kronecker_product(E(i, j), E(j, i))
Rc = P * R                      # braiding on W (x) W
Id = eye(N * N)
hecke = (Rc - q * Id) * (Rc + Id / q)
assert simplify(hecke) == zeros(N * N, N * N)

def transpose_both(M):
    """(t (x) t) on End(W (x) W): matrix entry ((i,j),(k,l)) -> ((k,l)... per factor."""
    T = zeros(N * N, N * N)
    for i, j, k, l in itertools.product(range(N), repeat=4):
        T[k * N + l, i * N + j] = M[i * N + j, k * N + l]
    return T
# R_{W*,W*} = (t (x) t)(R) for the standard R; braiding P R^{t(x)t}
Rd = P * (R.T)   # (t (x) t) of a tensor-product matrix is its full transpose
heckeD = (Rd - q * Id) * (Rd + Id / q)
assert simplify(heckeD) == zeros(N * N, N * N)
# YBE for the dual braiding (sanity: it is a braiding)
I3 = eye(N)
B1 = kronecker_product(Rd, I3); B2 = kronecker_product(I3, Rd)
assert simplify(B1 * B2 * B1 - B2 * B1 * B2) == zeros(27, 27)
Rm = simplify(Rc.inv())         # mirror braiding on W (x) W
heckeM = (Rm - Id / q) * (Rm + q * Id)
assert simplify(heckeM) == zeros(N * N, N * N)
# weights: W has weights e_i, W* has -e_i (Cartan K_i acts diagonally); the
# mirror does not change the object W, only the braiding.
out['T2'] = {
    'W': 'Hecke roots {q, -1/q}',
    'dual W*': 'Hecke roots {q, -1/q}  (duality fixes bit a)',
    'mirror W': 'Hecke roots {1/q, -q}  (mirror moves bit a)',
    'W vs W*': 'weights e_i vs -e_i, inequivalent at generic q (duality moves bit b); mirror keeps W',
}
print('T2: duality keeps the Hecke quadratic; mirror inverts it.')

# ---------------------------------------------------------------- T3
def mul(g, h): return tuple(g[h[i]] for i in range(5))
def inv(g):
    r = [0] * 5
    for i, x in enumerate(g): r[x] = i
    return tuple(r)
I5 = tuple(range(5))
def sw(a, b):
    p = list(I5); p[a], p[b] = b, a; return tuple(p)
rotS = mul(mul(sw(1, 2), sw(2, 3)), sw(3, 4)); flipA = sw(0, 1)
faceL = mul(flipA, rotS)
Dts = list(itertools.permutations(range(5)))
def coset(x, gen, n):
    s = [x]; y = x
    for _ in range(n - 1): y = mul(y, gen); s.append(y)
    return frozenset(s)
V, Ed, Fc = {}, {}, {}
for x in Dts:
    V.setdefault(coset(x, rotS, 4), len(V)); Ed.setdefault(coset(x, flipA, 2), len(Ed))
    Fc.setdefault(coset(x, faceL, 5), len(Fc))
assert (len(V), len(Ed), len(Fc)) == (30, 60, 24)
ve = lambda x: V[coset(x, rotS, 4)]; ee = lambda x: Ed[coset(x, flipA, 2)]
d1 = [0] * 60
for x in Dts: d1[ee(x)] = (1 << ve(x)) ^ (1 << ve(mul(x, flipA)))
d2 = []
for f, _ in sorted(Fc.items(), key=lambda t: t[1]):
    x = next(iter(f)); m = 0; y = x
    for _ in range(5): m ^= 1 << ee(y); y = mul(y, faceL)
    d2.append(m)
def echelon(vs):
    basis = {}
    for v in vs:
        for h in sorted(basis, reverse=True):
            if v >> h & 1: v ^= basis[h]
        if v:
            h = v.bit_length() - 1
            for k in list(basis):
                if basis[k] >> h & 1: basis[k] ^= v
            basis[h] = v
    return basis
def red(v, basis):
    for h in sorted(basis, reverse=True):
        if v >> h & 1: v ^= basis[h]
    return v
def boundary(m):
    b = 0
    for e in range(60):
        if m >> e & 1: b ^= d1[e]
    return b
B2 = echelon(d2)
# cycles: kernel of d1, by brute linear algebra on 60 bits
# build kernel basis via Gaussian elimination on the transpose
rows = []  # (d1-image, edge-combination)
ker = []
piv = {}
for e in range(60):
    img, comb = d1[e], 1 << e
    for h in sorted(piv, reverse=True):
        if img >> h & 1:
            img ^= piv[h][0]; comb ^= piv[h][1]
    if img:
        piv[img.bit_length() - 1] = (img, comb)
    else:
        ker.append(comb)
assert all(boundary(c) == 0 for c in ker)
H1 = echelon([red(c, B2) for c in ker])
H1 = {h: v for h, v in H1.items() if v}
reps = list(H1.values())
assert len(reps) == 8, len(reps)
full = dict(B2)
def cls(c):
    """coordinates of a cycle's class in the basis reps (bitmask of length 8)."""
    v = red(c, B2); coord = 0
    keys = sorted(H1, reverse=True)
    for idx, h in enumerate(keys):
        if v >> h & 1:
            v ^= H1[h]; coord |= 1 << idx
    v = red(v, B2)
    assert v == 0
    return coord
repsK = [H1[h] for h in sorted(H1, reverse=True)]
def chain_of(coord):
    c = 0
    for i in range(8):
        if coord >> i & 1: c ^= repsK[i]
    return c
def edge_map(f):
    """an automorphism given on darts -> permutation of edges."""
    pm = [None] * 60
    for x in Dts: pm[ee(x)] = ee(f(x))
    return pm
def push(c, pm):
    o = 0
    for e in range(60):
        if c >> e & 1: o ^= 1 << pm[e]
    return o
gens = {}
gens['left(01)'] = edge_map(lambda x: mul(sw(0, 1), x))
gens['left(01234)'] = edge_map(lambda x: mul((1, 2, 3, 4, 0), x))
# anticonformal reflection: right multiplication by c^{-1} with
# c rotS c^{-1} = rotS^{-1}, c flipA c^{-1} = flipA
refl = [c for c in Dts if mul(mul(c, rotS), inv(c)) == inv(rotS)
        and mul(mul(c, flipA), inv(c)) == flipA]
assert refl, 'no reflection'
c0 = refl[0]
gens['reflection'] = edge_map(lambda x: mul(x, inv(c0)))
for name, pm in gens.items():   # each maps cycles to cycles and faces to boundaries
    for m in d2:
        assert red(push(m, pm), B2) == 0, name
    for c in repsK:
        assert boundary(push(c, pm)) == 0, name
act = {name: [cls(push(chain_of(1 << i), pm)) for i in range(8)] for name, pm in gens.items()}
def apply(name, coord):
    o = 0
    for i in range(8):
        if coord >> i & 1: o ^= act[name][i]
    return o
def orbits(names):
    seen, res = set(), []
    for v in range(1, 256):
        if v in seen: continue
        orb = {v}; frontier = [v]
        while frontier:
            x = frontier.pop()
            for n in names:
                y = apply(n, x)
                if y not in orb: orb.add(y); frontier.append(y)
        seen |= orb; res.append(len(orb))
    return sorted(res)
oS5 = orbits(['left(01)', 'left(01234)'])
oA5gen = None
# A5 generated by (012) and (01234)
gens_A5 = {'left(012)': edge_map(lambda x: mul((1, 2, 0, 3, 4), x))}
act['left(012)'] = [cls(push(chain_of(1 << i), gens_A5['left(012)'])) for i in range(8)]
oA5 = orbits(['left(012)', 'left(01234)'])
oExt = orbits(['left(01)', 'left(01234)', 'reflection'])
out['T3'] = {'S5_orbits': oS5, 'A5_orbits': oA5, 'S5xrefl_orbits': oExt}
print('T3 nonzero-class orbit sizes, S5   :', oS5)
print('T3 nonzero-class orbit sizes, A5   :', oA5)
print('T3 nonzero-class orbit sizes, S5+r :', oExt)
assert min(oA5) > 1 and min(oS5) > 2 and min(oExt) > 2
print('T3: no orbit of size <= 2; H1^{A5} = 0 confirmed by computation.')

import json, os
with open(os.path.join(os.path.dirname(__file__), 'one_bit_torsors_probe.out.json'), 'w') as f:
    json.dump(out, f, indent=1, default=str)
