"""Checks for 2027-01-02-the-closed-charged-line.md."""
import sympy as sp
from fractions import Fraction as F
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
# the book's clock on the quantum plane: multiplicity m = a+1, q = u^2, one turn gives u^(-(m^2-1)); one gear would give 1/ln q
def encl(u):
    """enclosure of (q - 1) Z(1) up to the terms after m = M, whose sum is below the last bound"""
    M, E, lo, hi = 1, 10**20, 0, 0
    while True:
        t = F(M)/u**(M*M-1); k = t.numerator*E//t.denominator; lo += k; hi += k+1
        if M > 3 and t < F(1, 10**9): break   # later terms fall faster than a geometric series of ratio 1/2 or are bounded below
        M += 1
    tail = t/(1-F(M+1, M)/u**(2*M+1)); q = u*u
    return (q-1)*F(lo, E), (q-1)*(F(hi, E)+tail)
for k in (20, 100, 400):
    lo, hi = encl(1+F(1, k)); assert hi-lo < F(1, 10**6)
    print('q = (1 + 1/%d)^2:' % k, '(q - 1) Z(1) = %.6f' % float(lo))
