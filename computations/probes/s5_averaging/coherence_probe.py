"""Parts B-D of docs/audits/2026-12-05-s5-five-fold-action-braids-suq2.md.
B: Yang-Baxter (hexagon consequence) on the Fibonacci / Yang-Lee fusion space, exact in Q(sqrt5)(zeta).
C: K4/K5 associahedra, dihedral symmetry, and their relation to S4/S5.
D: permutohedron f-vectors (Zamolodchikov tetrahedron polytope).
Exact only (sympy algebraics, integers). No float64.
"""
import itertools, sympy as sp
from math import factorial

s5 = sp.sqrt(5)
phi = (1 + s5) / 2
x, b = sp.symbols('x b')

def yb_cubic(a, b2):
    F = sp.Matrix([[a, b], [b, -a]])
    R = sp.diag(1, x)
    B2 = F * R * F
    M = R * B2 * R - B2 * R * B2
    e = sp.expand(M[0, 0]).subs(b, sp.sqrt(b2)); e = sp.expand(e)
    return sp.Poly(sp.simplify(e), x)

print("PART B: Yang-Baxter B1 B2 B1 = B2 B1 B2, B1=diag(1,x), B2=F B1 F, F^2=1")
for name, a_, b2 in [("Fibonacci", 1 / phi, 1 / phi), ("Yang-Lee (Galois conj)", -phi, -phi)]:
    P = yb_cubic(a_, b2)
    fac = sp.factor_list(P.as_expr(), extension=s5)
    roots = sp.roots(sp.Poly(sp.simplify(P.as_expr()), x), x)
    print(f"  {name}: cubic factors {fac[1]}")
    rs = [sp.nsimplify(sp.simplify(r)) for r in roots]
    print("   roots x = R_tau/R_1:", rs)
    # minimal polynomial over Q of each root and order as root of unity
    for r in rs:
        mp_ = sp.minimal_polynomial(r, x)
        cyc = [n for n in range(1, 41) if sp.simplify(sp.minimal_polynomial(r, x) - sp.cyclotomic_poly(n, x)) == 0]
        print("   min poly", mp_, "cyclotomic index", cyc)

# Galois group Z/4 = (Z/10)^* ; element 3 swaps sqrt5 -> -sqrt5, element -1 = complex conj = mirror
print("\n  (Z/10)^*: ", [(g, pow(g, 2, 10)) for g in (1, 3, 7, 9)], "-> g=3 has order 4, 3^2=9=-1 (mirror, x -> 1/x)")
print("  sqrt5 under zeta->zeta^g (zeta=exp(2 pi i/5)): sign = Legendre(g,5) =",
      {g: pow(g, 2, 5) for g in (1, 2, 3, 4)}, " (g=2,3 swap sqrt5; g=1,4 fix)")

print("\nPART C: associahedra")
def triangulations(poly):
    poly = tuple(poly)
    if len(poly) < 3: return [frozenset()]
    if len(poly) == 3: return [frozenset()]
    out = []
    i, j = poly[0], poly[-1]
    for k in range(1, len(poly) - 1):
        for L in triangulations(poly[:k + 1]):
            for R in triangulations(poly[k:]):
                t = set(L) | set(R)
                if k > 1: t.add((poly[0], poly[k]))
                if k < len(poly) - 2: t.add((poly[k], poly[-1]))
                out.append(frozenset(t))
    return out
def norm(d): return tuple(sorted(d))
def tri_set(n):
    T = triangulations(list(range(n)))
    return sorted({frozenset(norm(d) for d in t) for t in T}, key=lambda t: sorted(t))
for n, name in [(5, "K4 pentagon"), (6, "K5 hexagon")]:
    T = tri_set(n)
    idx = {t: i for i, t in enumerate(T)}
    edges = {(i, j) for i, s in enumerate(T) for j, t in enumerate(T) if i < j and len(s & t) == n - 4}
    # dihedral action on polygon vertices
    auts = set()
    for r in range(n):
        for refl in (1, -1):
            f = lambda v, r=r, refl=refl: (refl * v + r) % n
            perm = tuple(idx[frozenset(norm((f(u), f(v))) for u, v in t)] for t in T)
            auts.add(perm)
    eset = {frozenset(e) for e in edges}
    ok = all(frozenset((p[i], p[j])) in eset for p in auts for i, j in edges)
    print(f"  {name}: {len(T)} vertices, {len(edges)} edges, dihedral D{n} order {2*n} acts faithfully: {len(auts)==2*n}, preserves flip graph: {ok}")
assert len(tri_set(5)) == 5 and len(tri_set(6)) == 14

# D5 inside A5 on the 5 pentagon vertices; order-4 element i->2i maps sides to diagonals
def sgn(p):
    s, seen = 1, set()
    for i in range(len(p)):
        if i in seen: continue
        j, c = i, 0
        while j not in seen: seen.add(j); j = p[j]; c += 1
        s *= (-1) ** (c - 1)
    return s
rot = tuple((v + 1) % 5 for v in range(5)); refl = tuple((-v) % 5 for v in range(5)); mul2 = tuple((2 * v) % 5 for v in range(5))
print("  pentagon rotation sign", sgn(rot), "reflection sign", sgn(refl), "(both even: D5 in A5)")
print("  i->2i sign", sgn(mul2), "(odd, order 4)")
sides = {frozenset((v, (v + 1) % 5)) for v in range(5)}
diags = {frozenset((v, (v + 2) % 5)) for v in range(5)}
img = {frozenset((mul2[u], mul2[v])) for u, v in map(tuple, sides)}
print("  i->2i sends pentagon sides to diagonals:", img == diags, "(pentagon <-> pentagram; diag/side = phi, swapped by sqrt5 -> -sqrt5)")
assert img == diags and sgn(rot) == 1 and sgn(refl) == 1 and sgn(mul2) == -1

# sylvester quotient S4 -> 14 binary trees (K5 vertices)
def bst_shape(seq):
    if not seq: return None
    r = seq[0]
    return (bst_shape([v for v in seq[1:] if v < r]), bst_shape([v for v in seq[1:] if v > r]))
shapes = {bst_shape(list(p)) for p in itertools.permutations(range(4))}
print("  S4 -> binary search tree shapes:", len(shapes), "(= K5 vertices 14)")
assert len(shapes) == 14

print("\nPART D: permutohedron f-vector (faces of dim d = (n-d)! * S(n,n-d) ... via ordered set partitions)")
from sympy.functions.combinatorial.numbers import stirling
for n in (4, 5):
    fv = [factorial(n - d) * stirling(n, n - d) for d in range(n)]
    print(f"  permutohedron S{n} (dim {n-1}) f-vector by face dim 0..{n-1}:", fv,
          " Euler char", sum((-1) ** d * f for d, f in enumerate(fv)))
assert [factorial(4 - d) * stirling(4, 4 - d) for d in range(4)] == [24, 36, 14, 1]
print("\nALL ASSERTIONS PASSED")
