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
# 7. squared charges over all subsets and over the even ones; instance V + W*
def subsets_sum(c, even=None):
    tot = 0
    for k in range(len(c) + 1):
        if even is not None and (k % 2 == 0) != even: continue
        for S in itertools.combinations(range(len(c)), k):
            tot += sum(c[i] for i in S) ** 2
    return tot
cs = [sp.Rational(1), 0, sp.Rational(-1, 3), sp.Rational(-1, 3), sp.Rational(-1, 3)]
N = len(cs); Q2 = sum(x**2 for x in cs); S1 = sum(cs)
check('V+W*: total 0, squares 4/3', S1 == 0 and Q2 == sp.Rational(4, 3))
check('all subsets: 2^(N-2)(sum c^2 + (sum c)^2) = 32/3', subsets_sum(cs) == 2**(N-2)*(Q2 + S1**2) == sp.Rational(32, 3))
check('even subsets: half, 16/3', subsets_sum(cs, even=True) == sp.Rational(16, 3))
import random
random.seed(1)
for trial in range(5):
    c = [random.randint(-4, 4) for _ in range(random.randint(3, 6))]
    check(f'random {c}: 8 sum_even = 2^N (...)', 8*subsets_sum(c, True) == 2**len(c)*(sum(x*x for x in c) + sum(c)**2))

# 8. time on bound strands, d = 2, e = 3
s_, q_ = sp.symbols('s q', positive=True)
def tau(a, b, d=2, e=3):
    return (s_*q_**e)**a * (s_*q_**d)**b * (s_/q_)**(a*(a-1) + b*(b-1)) * s_**(2*a*b)
exps = []
for a, b in [(0, 0), (2, 0), (1, 1), (3, 1), (0, 2), (2, 2)]:
    v = sp.simplify((tau(a, b)**5).subs(s_, q_**sp.Rational(-1, 5)))
    exps.append(sp.degree(sp.expand(v), q_) if v != 1 else 0)
check('T^5 on the six multiplets: q^0, q^16, q^21, q^9, q^6, q^14', exps == [0, 16, 21, 9, 6, 14])
check('single strands: T_V^5 = q^9, T_W^5 = q^14',
      sp.simplify(((s_*q_**2)**5).subs(s_, q_**sp.Rational(-1, 5))) == q_**9 and sp.simplify(((s_*q_**3)**5).subs(s_, q_**sp.Rational(-1, 5))) == q_**14)

# (c) a pair beside an edge: exact sum and its second-order term
a_, n_, Q_, w_ = sp.symbols('a n Q w', positive=True)
Z = sp.exp(-a_*n_**2) * (1 + w_*(sp.exp(2*a_*Q_*n_) + sp.exp(-2*a_*Q_*n_)))
cost = sp.series(-sp.log(Z), n_, 0, 3).removeO()
a_eff = sp.simplify(cost.coeff(n_, 2))
check('second order: a_eff = a - 4 a^2 Q^2 w/(1+2w)', sp.simplify(a_eff - (a_ - 4*a_**2*Q_**2*w_/(1 + 2*w_))) == 0)
check('so 1/a_eff = 1/a + 4Q^2 w/(1+2w) to first order in a', sp.simplify(sp.series(1/a_eff, a_, 0, 1).removeO() - (1/a_ + 4*Q_**2*w_/(1 + 2*w_))) == 0)
print(f'{sum(ok)}/{len(ok)} PASS')
