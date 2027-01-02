"""Exact worked example for the central leftover. Fractions only; no floats."""
from fractions import Fraction as F
import sympy as sp

def mul(a, b): return (a[0]+b[0], a[1]+b[1], a[2]+b[2]+a[0]*b[1])
def inv(a): return (-a[0], -a[1], a[0]*a[1]-a[2])
def prod(xs):
    r = (F(0), F(0), F(0))
    for x in xs: r = mul(r, x)
    return r
def piece(a, l):
    """exp(l (X + m Y)), m the midpoint of [a, a+l]"""
    m = a + l/2
    return (l, l*m, l*l*m/2)
def resolved(N, a, l):
    if N == 0: return piece(a, l)
    return mul(resolved(N-1, a, l/2), resolved(N-1, a+l/2, l/2))
def leftover(a, l):
    return mul(resolved(1, a, l), inv(piece(a, l)))
def U(N, a, l):
    """recursive uncertainty: leftover here + uncertainty of the pieces"""
    if N == 0: return F(0)
    return abs(leftover(a, l)[2]) + U(N-1, a, l/2) + U(N-1, a+l/2, l/2)

ok = True
def check(name, c):
    global ok; ok &= bool(c); print("PASS" if c else "FAIL", name)

one = F(1); zero = F(0)
print("depth  x  y    w          still missing (1/3 - w)   recursive U_N")
prev = None
for N in range(9):
    r = resolved(N, zero, one); u = U(N, zero, one)
    print(N, r[0], r[1], r[2], F(1,3)-r[2], u)
    check(f"depth {N}: observable exact", r[:2] == (F(1), F(1,2)))
    check(f"depth {N}: missing = 1/(12*4^N)", F(1,3)-r[2] == F(1, 12*4**N))
    check(f"depth {N}: U_N accounts for the whole move from depth 0", r[2]-F(1,4) == u)
for a in (F(0), F(1,3), F(5,7)):
    for l in (F(1), F(1,2), F(3,5)):
        check(f"leftover({a},{l}) central = l^3/16", leftover(a, l) == (0, 0, l**3/16))
q, N = sp.symbols('q N', positive=True)
h = 1 - 1/q
check("q = 1 + h q", sp.simplify(1 + h*q - q) == 0)
for n in range(7):
    check(f"sum_(k<{n}) h^k = q(1-h^{n})", sp.simplify(sum(h**k for k in range(n)) - q*(1-h**n)) == 0)
# all moves stay inside later brackets for q=11/10, D=1
qq = F(11,10); hh = 1-1/qq
W = [qq*hh**n for n in range(8)]
check("widths satisfy W_n = h^n + W_(n+1)", all(W[n] == hh**n + W[n+1] for n in range(7)))
print("W at q=11/10:", [str(w) for w in W[:4]])
print("ALL PASS" if ok else "SOME FAILED")
