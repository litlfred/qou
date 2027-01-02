"""Evaluation of the rule of 2027-01-02-a-coupling-induced-by-matter.md.
q is a fraction; every sum is enclosed between two fractions less than 1e-20 apart. Only the printed digits are rounded."""
import sys
from fractions import Fraction as F
from math import pi
E = 10**30
def s(r, step=2):
    """enclosure of the sum of n/[n]^2 for q = r^2 (step 2) or q = r (step 1)"""
    q = r**step; lo, n, a, b, x, y = 0, 0, F(0), F(1), q, 1/q   # a = [n], b = [n+1]
    while True:
        n += 1; a, b = b, (q+1/q)*b-a
        t = F(n)/a**2; lo += t.numerator*E//t.denominator
        # [n+k] >= q^k [n] and n+k <= n (k+1), so the tail is at most t (1/(1-q^-2)^2 - 1)
        if t*(1/(1-q**-2)**2) < F(1, 10**21): return F(lo, E), F(lo+n, E)+t/(1-q**-2)**2
def mid(r, step=1):
    lo, hi = s(r, step); assert hi-lo < F(1, 10**20); return lo
C = 2/(3*pi)*float(F(16, 3)/2*3)
q0 = F(sys.argv[1]) if len(sys.argv) > 1 else F('1.1099785828')
print('q                 s(q)          I(q)')
for q in (F(101, 100), q0, F(3, 2), F(2), F(5)):
    v = mid(q); print(f'{float(q):<16.11g}  {float(v):<12.9g}  {C*float(v):.9g}')
def qi(q, n):
    a, b = F(0), F(1)
    for _ in range(n): a, b = b, (q+1/q)*b-a
    return a
qs = [F(11, 10)+F(k, 10) for k in range(0, 20)]; v = [s(q, 1) for q in qs]
assert all(y[1] < x[0] for x, y in zip(v, v[1:]))
for a in range(1, 13):
    for b in range(a, 13):
        w = [q*qi(q, a)*qi(q, b) for q in qs]; assert all(x < y for x, y in zip(w, w[1:]))
print('T2: s falls and q[a][b] rises, checked on 20 values of q, a and b up to 12')
print('T3, at the same q:')
# half the step: q^(1/2) lies between r and r + 1e-15; s falls with q, so the two values enclose the answer
r = F(int((q0*10**30).__floor__()**0.5), 10**15)
while r*r > q0: r -= F(1, 10**15)
while (r+F(1, 10**15))**2 <= q0: r += F(1, 10**15)
lo, hi = mid(r+F(1, 10**15)), mid(r); assert hi-lo < F(1, 10**11)
print(f'   C4, step of the Laplacian itself: {C*float(lo):.8g}')
g = (1+q0**2+q0**4)/3; z = 1/(q0-1/q0)**2; b0 = mid(q0)
print(f'   C6, clock weight q^(2k) on the generations: times {float(g):.8g} -> {C*float(g*b0):.8g}')
print(f'   C8, without dividing by Z(1): times {float(z):.8g} -> {C*float(z*b0):.8g}')
