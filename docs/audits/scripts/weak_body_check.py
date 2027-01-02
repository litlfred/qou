"""Exact checks for 2027-01-02-nine-as-a-body-of-weak-strands.md."""
import sympy as sp
from math import comb
from collections import Counter
q, z = sp.symbols('q z')
nb = lambda n, p=q: sum(p**(n-1-2*i) for i in range(n))
for n in range(1, 14):
    assert sp.expand(nb(n)**2-nb(n-1)*nb(n+1)) == 1       # so [n]/[n+1] - [n-1]/[n] = 1/([n][n+1])
    assert sp.expand(nb(n+1)-q*nb(n)-q**-n) == 0
print('[n]/[n+1] - [n-1]/[n] = 1/([n][n+1]), n <= 13')
# sum of chi(n) T^n over one period, chi(n) = z^n with z^3 = 1, z != 1: [3] does not divide it
s = sp.expand(1+z*q**2+z**2*q**4); r = sp.rem(sp.resultant(s, z**2+z+1, z), sp.expand(q**2*nb(3)), q)
print('character of order 3: norm of the sum', sp.factor(sp.resultant(s, z**2+z+1, z)), '; [3] up to a power of q is', sp.factor(q**2*nb(3)))
w = Counter(a+b for a in (2, 0, -2) for b in (4, 0, -4)); print('[3][3]_(q^2): weights', sorted(w.items()), 'so not [9]')
assert sp.expand(nb(2)*nb(3, q**2)-nb(6)) == 0; print('[2][3]_(q^2) = [6]')
# n fermions with n inner states, each a doublet: number of states with k up; highest weak spin n/2 occurs once
for n in (2, 3, 6, 9, 12):
    d = {k: comb(n, k)*comb(n, n-k) for k in range(n+1)}   # ways to choose inner states for up and for down
    assert d[n] == 1 and sum(d.values()) == comb(2*n, n)
print('n doublet fermions in n inner states: weak spin n/2 occurs exactly once, n = 2, 3, 6, 9, 12')
