"""Evaluation of the rule of 2027-01-02-a-coupling-induced-by-matter.md. Sums with error below 1e-20 (tail bounded by a geometric series)."""
import sys
from mpmath import mp, mpf, pi, nstr
mp.dps = 30
def qi(q, n): return (q**n-q**-n)/(q-1/q)
def s(q, step=1):
    """sum of n/[n]^2 with q^step for q"""
    q = q**step; t, n = mpf(0), 1
    while True:
        a = n/qi(q, n)**2; t += a
        if n > 5 and a/(1-q**-2)**2 < mpf(10)**-22: return t
        n += 1
g, half = 3, mpf(16)/3/2
C = 2/(3*pi)*half*g
q0 = mpf(sys.argv[1]) if len(sys.argv) > 1 else mpf('1.1099785828')
print('q                     s(q)          I(q)')
for q in (mpf('1.001'), mpf('1.01'), q0, mpf('1.5'), mpf(2), mpf(5)): print(nstr(q, 11).ljust(20), nstr(s(q), 10).ljust(14), nstr(C*s(q), 10))
print('T2: s falls with q and tends to 1; q[a][b] rises with q:')
qs = [mpf(1)+mpf(k)/50 for k in range(1, 100)]
assert all(s(a) > s(b) for a, b in zip(qs, qs[1:])) and abs(s(mpf(1000))-1) < 1e-5
for a in range(1, 13):
    for b in range(a, 13): assert all(x*qi(x, a)*qi(x, b) < y*qi(y, a)*qi(y, b) for x, y in zip(qs, qs[1:]))
print('   checked on 99 values of q, a and b up to 12')
print('T3, at the same q:')
print('   C4, step of the Laplacian itself:', nstr(C*s(q0, mpf(1)/2), 8))
print('   C6, clock weight q^(2k) on the generations: times', nstr((1+q0**2+q0**4)/3, 8), '->', nstr(C*s(q0)*(1+q0**2+q0**4)/3, 8))
print('   C8, without dividing by Z(1): times', nstr(1/(q0-1/q0)**2, 8), '->', nstr(C*s(q0)/(q0-1/q0)**2, 8))
