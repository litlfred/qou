"""Exact checks for 2027-01-02-two-gears-and-the-trilogarithm.md. y stands for q^(-n), so |y| < 1 for q > 1."""
import sympy as sp
y, t = sp.symbols('y t'); K = 24
def ser(f, v=y): return sp.series(sp.together(f), v, 0, K).removeO()
# trace of the clock q^(-2(k+1)) on the degree-k parts of functions on r coordinates, k+1 -> k + r/2 half shift
for r in range(1, 6):
    lhs = sum(sp.binomial(k+r-1, r-1)*t**k for k in range(K))
    assert sp.expand(lhs - sp.series(1/(1-t)**r, t, 0, K).removeO()) == 0
print('r coordinates: sum of binomial(k+r-1, r-1) t^k = 1/(1-t)^r, r gears; r = 1 to 5')
Z = sum((k+1)*y**(2*(k+1)) for k in range(K))
assert sp.expand(ser(Z)-ser(1/(1/y-y)**2)) == 0
# without the half shift each long turn counts 1, so the sum of n Z(n) at x = 1 diverges
assert sp.limit(1/(1-y**2)**2, y, 0) == 1 and sp.limit(1/(1/y-y)**2, y, 0) == 0
print('one quantum plane, clock q^(-2(k+1)) with k+1 states: exactly 1/(q^n - q^-n)^2')
q, k = sp.symbols('q k', positive=True)
lap = q**(k+1)+q**-(k+1)
assert sp.simplify(sp.expand(lap**2) - (q**2*q**(2*k)+q**-2*q**(-2*k)+2)) == 0
print('square of the Laplacian = q^2 L + q^-2 L^-1 + 2; its decaying half is that clock')
# a determinant of a power
l = sp.symbols('l1:5', positive=True)
assert sp.simplify(sp.expand_log(sp.log(sp.prod([x**4 for x in l])), force=True)-4*sp.expand_log(sp.log(sp.prod(l)), force=True)) == 0
print('log det D^4 = 4 log det D: a factor, no gear')
# second derivative
x, Q1, n, Zn = sp.symbols('x Q n Z', positive=True)
w = x**(Q1*n)*Zn/n; d = lambda f: x*sp.diff(f, x)
assert sp.simplify(d(d(w)).subs(x, 1)-Q1**2*n*Zn) == 0
print('second derivative at x = 1: Q^2 n Z(n)')
# limits
h = sp.symbols('h', positive=True)
assert sp.limit((2*h)**2/(sp.exp(n*h)-sp.exp(-n*h))**2, h, 0) == 1/n**2
print('(2 ln q)^2/(q^n - q^-n)^2 -> 1/n^2: sum x^n/n^3 = Li_3')
# the free term
c = sp.symbols('c'); assert sp.simplify(d(d(c*sp.log(x)**2/2))) == c
print('a term c (ln x)^2/2 adds the constant c to the second derivative')
