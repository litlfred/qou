"""Exact check of q-6j symbols with one edge V (spin 1/2), by the Racah sum with q-integers (Kirillov-Reshetikhin form).

Claim 1: {a b c; 1/2 c-1/2 b+1/2}^2 = [a+c-b][a+b-c+1] / ([2b+1][2b+2][2c][2c+1]).
Claim 2: for a = 2b, c = b it is 1/([n][n+1]) with n = 2b+1. Spins are passed doubled."""
import sympy as sp
q = sp.symbols('q')
def br(n): return sum(q**(n-1-2*i) for i in range(n))
def fac(n):
    assert n >= 0; r = sp.Integer(1)
    for i in range(2, n+1): r *= br(i)
    return r
def tri(a, b, c): return (a+b+c) % 2 == 0 and a <= b+c and b <= a+c and c <= a+b
def D2(a, b, c): return fac((a+b-c)//2)*fac((a-b+c)//2)*fac((b+c-a)//2)/fac((a+b+c)//2+1)
def sixj_sq(a, b, c, d, e, f):
    T = [(a, b, c), (a, e, f), (d, b, f), (d, e, c)]
    assert all(tri(*t) for t in T)
    lo = max(sum(t)//2 for t in T); Q = [(a+b+d+e)//2, (b+c+e+f)//2, (a+c+d+f)//2]
    s = sum((-1)**z*fac(z+1)/sp.prod([fac(z-sum(t)//2) for t in T]+[fac(u-z) for u in Q]) for z in range(lo, min(Q)+1))
    return sp.cancel(sp.prod([D2(*t) for t in T])*sp.cancel(s)**2)
n = 0
for b in range(0, 5):
    for c in range(1, 5):
        for a in range(abs(b-c), b+c+1, 2):
            if not tri(a, c-1, b+1): continue
            l = sixj_sq(a, b, c, 1, c-1, b+1)
            r = br((a+c-b)//2)*br((a+b-c)//2+1)/(br(b+1)*br(b+2)*br(c)*br(c+1))
            assert sp.cancel(l-r) == 0, (a, b, c); n += 1
print('claim 1:', n, 'cases')
for b in range(1, 5): assert sp.cancel(sixj_sq(2*b, b, b, 1, b-1, b+1)*br(b+1)*br(b+2)) == 1
print('claim 2: 2b = 1..4, as rational functions of q')
for q in (sp.Rational(2), sp.Rational(3), sp.Rational(5, 3)):
    for b in range(1, 11): assert sixj_sq(2*b, b, b, 1, b-1, b+1)*br(b+1)*br(b+2) == 1
print('claim 2: 2b = 1..10 at q = 2, 3, 5/3; 2b = 8 is 1/([9][10])')
