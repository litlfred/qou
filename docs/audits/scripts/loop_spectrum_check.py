"""Exact checks for 2027-01-02-the-loop-as-spectral-operator.md. E and F act on the sphere algebra K[z] through the table
E b = a, E d = g, F a = b, F g = d; here only the levels are tested, with [n]_x = 1 + x + ... + x^(n-1)."""
from fractions import Fraction as Fr
def nb(n, q): return sum(q**(n-1-2*i) for i in range(n))
def up(n, x): return sum(x**i for i in range(n))
for q in (Fr(2), Fr(3, 2), Fr(1, 2)):
    for n in range(0, 13):
        assert up(n, q**-2)*up(n+1, q**2) == q*nb(n, q)*nb(n+1, q)
        assert q**(2*n+1)+q**-(2*n+1)-q-1/q == (q-1/q)**2*nb(n, q)*nb(n+1, q)
    s = Fr(0)
    for n in range(1, 60): s += 1/(nb(n, q)*nb(n+1, q))
    lim = min(q, 1/q); assert abs(s-lim) < Fr(1, 2**100) if q != Fr(3, 2) else abs(s-lim) < Fr(1, 10**15)
    print(f'q={q}: whole sum of 1/([n][n+1]) -> {lim}; share of one level = 1/([n][n+1]) times {1/lim}; sum times level = times {lim}')
