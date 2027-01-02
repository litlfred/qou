"""Exact checks for docs/audits/2027-01-02-dual-networks-lean.md (integers and sympy only)."""
import itertools, sympy as sp

ok = []
def check(name, cond):
    ok.append(bool(cond)); print(('PASS' if cond else 'FAIL'), name)

# 1. balanced time on a line: t(n) = g^n u^(n^2) with u^2 = lam, g u = t(1)
g, u = sp.symbols('g u', nonzero=True)
t = lambda n: g**n * u**(n*n)
check('t(a+b) = t(a) t(b) (u^2)^(ab) for a,b in -4..4',
      all(sp.simplify(t(a+b) - t(a)*t(b)*(u**2)**(a*b)) == 0 for a in range(-4, 5) for b in range(-4, 5)))
check('t(-1) = t(1) forces g^2 = 1', sp.solve(sp.Eq(t(-1), t(1)), g) in ([-1, 1], [1, -1]))

# 2. one loop
r1, r2, n, m = sp.symbols('r1 r2 n m')
check('completion of the square', sp.expand((r1+r2)*(r1*(n-m)**2 + r2*m**2) - (((r1+r2)*m - r1*n)**2 + r1*r2*n**2)) == 0)
ms = sp.solve(sp.diff(r1*(n-m)**2 + r2*m**2, m), m)[0]
check('minimum at m = r1 n/(r1+r2), value r1 r2 n^2/(r1+r2)',
      sp.simplify((r1*(n-ms)**2 + r2*ms**2) - r1*r2*n**2/(r1+r2)) == 0)

# 4. resistances: exact potentials, spanning trees, deletion-contraction
def lap(nv, E):
    L = sp.zeros(nv)
    for a, b in E:
        L[a, a] += 1; L[b, b] += 1; L[a, b] -= 1; L[b, a] -= 1
    return L
def ntrees(nv, E):
    c = 0
    for sub in itertools.combinations(E, nv - 1):
        p = list(range(nv))
        def f(x):
            while p[x] != x: x = p[x]
            return x
        good = True
        for a, b in sub:
            ra, rb = f(a), f(b)
            if ra == rb: good = False; break
            p[ra] = rb
        c += good
    return c
def resistance(nv, E, a, b):
    L = lap(nv, E); idx = [v for v in range(nv) if v != b]
    x = L.extract(idx, idx).LUsolve(sp.Matrix([1 if v == a else 0 for v in idx]))
    return x[idx.index(a)]
K4 = list(itertools.combinations(range(4), 2))
BP = [e for e in itertools.combinations(range(5), 2) if e != (3, 4)]
PR = [(0, 1), (1, 2), (0, 2), (3, 4), (4, 5), (3, 5), (0, 3), (1, 4), (2, 5)]
cases = [('tetrahedron', 4, K4, (0, 1), sp.Rational(1, 2)),
         ('bipyramid rim', 5, BP, (0, 1), sp.Rational(2, 5)),
         ('bipyramid spoke', 5, BP, (0, 3), sp.Rational(7, 15)),
         ('prism triangle edge', 6, PR, (0, 1), sp.Rational(8, 15)),
         ('prism rung', 6, PR, (0, 3), sp.Rational(3, 5))]
for name, nv, E, e, R in cases:
    T = ntrees(nv, E); Tm = ntrees(nv, [x for x in E if x != e])
    check(f'{name}: R = {R}', resistance(nv, E, *e) == R)
    check(f'{name}: R = 1 - T(G-e)/T(G) = {T - Tm}/{T}', R == 1 - sp.Rational(Tm, T))
check('T = 16, 75, 75 (tetrahedron, bipyramid, prism)', (ntrees(4, K4), ntrees(5, BP), ntrees(6, PR)) == (16, 75, 75))
check('dual pairs sum to 1: rim + rung, spoke + triangle edge, tetrahedron',
      (sp.Rational(2, 5) + sp.Rational(3, 5), sp.Rational(7, 15) + sp.Rational(8, 15), sp.Rational(1, 2) * 2) == (1, 1, 1))

# 5. shift of charges
uu, nn = sp.symbols('u n')
S = range(-5, 6)
for N in [-2, 0, 3]:
    lhs = sum(uu**(-mm**2 + 2*mm*N) for mm in [k + N for k in S])
    rhs = uu**(N**2) * sum(uu**(-k**2) for k in S)
    check(f'shift by n={N}', sp.simplify(lhs - rhs) == 0)
print(f'{sum(ok)}/{len(ok)} PASS')
