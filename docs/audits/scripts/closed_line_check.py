"""Checks for 2027-01-02-the-closed-charged-line.md."""
import sympy as sp
from mpmath import mp, mpf, exp, log, nstr, sqrt, pi
# the Dirac clock generator on the label a
for a in range(0, 6):
    N = a+1; h = sp.diag(*[a-2*i for i in range(N)]); e = sp.zeros(N); f = sp.zeros(N)
    for i in range(a): e[i, i+1] = a-i; f[i+1, i] = i+1
    assert e*f-f*e == h and 2*e*f+2*f*e+h*h == a*(a+2)*sp.eye(N)
    D = sp.Matrix(sp.BlockMatrix([[h+sp.eye(N), 2*f], [2*e, sp.eye(N)-h]]))
    assert D*D == N**2*sp.eye(2*N) or D*D-N**2*sp.eye(2*N) == sp.zeros(2*N)
    print('label', a, ': K =', a*(a+2), ', D^2 =', N**2, ', trace of D =', D.trace())
# one finite state with twist t: second derivative of -log(1 - x^Q/t)
x, Q, t = sp.symbols('x Q t', positive=True); d = lambda g: x*sp.diff(g, x)
assert sp.simplify(d(d(-sp.log(1-x**Q/t))).subs(x, 1)-Q**2/(sp.sqrt(t)-1/sp.sqrt(t))**2) == 0
print('one state of twist t and charge Q gives Q^2/(t^(1/2) - t^(-1/2))^2')
# the book's clock on the quantum plane, multiplicity m = a+1
mp.dps = 20
def Z(l, n, p=1): return sum(mpf(m)**p*exp(-n*l*(m*m-1)/2) for m in range(1, int(12/sqrt(l))+5))
for l in (mpf('1e-2'), mpf('1e-3'), mpf('1e-4')): print('ln q =', nstr(l, 3), ' ln q * Z(1) =', nstr(l*Z(l, 1), 8), ' (ln q)^(3/2) Z on the group / sqrt(pi/2) =', nstr(l**mpf('1.5')*Z(l, 1, 2)/sqrt(pi/2), 8))
