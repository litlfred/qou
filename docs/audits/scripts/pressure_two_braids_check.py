"""Exact checks for docs/audits/2027-01-02-pressure-with-two-braids.md (sympy, no floats)."""
import sympy as sp

q, lam, C, c = sp.symbols('q lambda C c', nonzero=True)
t = 1/q
h = q - t
def P(u):
    return sp.simplify(u + 1/u - 2)

ok = []
def check(name, expr):
    v = sp.simplify(expr) == 0
    ok.append(v); print(('PASS' if v else 'FAIL'), name)

# 1. one crossing and a full turn, on the two eigenspaces (q, -1/q)
check('P(1)=0', P(sp.Integer(1)))
check('P(sigma sigma^-1) = P(1) = 0', P(q*t))
check('one crossing, symmetric: q P(q) = (q-1)^2', q*P(q) - (q-1)**2)
check('one crossing, antisymmetric: q P(-1/q) = -(q+1)^2', q*P(-t) + (q+1)**2)
check('full turn, symmetric: P(q^2) = h^2', P(q**2) - h**2)
check('full turn, antisymmetric: P(q^-2) = h^2', P(t**2) - h**2)

# 2. a unit u (two charges meeting): P(u) = P(1/u), (u - 1/u)^2 = P(P+4)
u = sp.symbols('u', nonzero=True)
check('P(u) = P(1/u)', P(u) - P(1/u))
check('(u - 1/u)^2 = P(u)(P(u)+4)', (u - 1/u)**2 - P(u)*(P(u) + 4))

# 3. forced shunt: line with its dual, chain over Z, amplitude lam^n
n = sp.symbols('n', integer=True)
a = lambda k: lam**k
dX = lam + 1/lam
check('fusion rule on the Z-chain', a(n-1) + a(n+1) - dX*a(n))
m2 = dX - 2
check('forced shunt of L+L* is P(lambda)', m2 - P(lam))
check('... and 0 at lambda = 1', m2.subs(lam, 1))
# V and W of sl2 (from aether-shunt-forced (f)): [2]-2 and [3]-3
check('V: [2]-2 = (q-1)^2/q', (q + t - 2) - (q-1)**2/q)
check('W: [3]-3 = h^2', (q**2 + 1 + t**2 - 3) - h**2)

# 4. responses to a unit charge at vertex 0
def Lop(g, k, m2):
    return 2*g(k) - g(k-1) - g(k+1) + m2*g(k)
# (i) line, no shunt: f(k) = C - |k|, L f = 2 delta_0
f = lambda k: C - sp.Abs(k)
check('no shunt, at 0: L f = 2', Lop(f, 0, 0) - 2)
for k in [1, 2, 5, -1, -3]:
    check(f'no shunt, at {k}: L f = 0', Lop(f, k, 0))
# grounded at +-(N+1): C = N+1, response 2 g(0) = N+1
# dipole +1 at 0, -1 at m: 2E = f(0)+f(0) - 2 f(m) = 2|m|, independent of C
mm = sp.symbols('m', integer=True)
check('dipole energy 2E = 2|m|', (f(0) + f(0) - 2*(C - sp.Abs(mm))) - 2*sp.Abs(mm))
# (ii) chain over Z with shunt P(lam): g(k) = c lam^-|k|, response c (lam - 1/lam) = 1
g = lambda k: c*lam**(-sp.Abs(k))
check('with shunt P(lam), at 0: (L+m2) g = c (lam - 1/lam)', Lop(g, 0, P(lam)) - c*(lam - 1/lam))
for k in [1, 3, -2]:
    check(f'with shunt P(lam), at {k}: 0', Lop(g, k, P(lam)))
# (iii) half-line (aether-shunt-forced (d)) for comparison: response c (q-1) = 1
gh = lambda k: c*t**k
check('half-line, at 0 (degree 1): c(q-1)', (gh(0) - gh(1) + (q + t - 2)*gh(0)) - c*(q - 1))

# (iv) chain really grounded at distance M on both sides: pair energy |m| - m^2/(2M)
def Gd(x, y, M):
    a, b = min(x, y), max(x, y); return sp.Rational((a + M)*(M - b), 2*M)
for M in [4, 10, 50]:
    check(f'grounded M={M}: L G = delta', sum(abs(2*Gd(x,0,M) - Gd(x-1,0,M) - Gd(x+1,0,M) - (1 if x == 0 else 0)) for x in range(-M+1, M)))
    for m in [1, 3]:
        E = Gd(0,0,M) + Gd(m,m,M) - 2*Gd(0,m,M)
        check(f'grounded M={M}, m={m}: pair energy |m| - m^2/(2M)', E - (m - sp.Rational(m*m, 2*M)))
print(f'{sum(ok)}/{len(ok)} PASS')
