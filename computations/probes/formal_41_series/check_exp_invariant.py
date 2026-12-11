"""Exact check of the inductive exponential bound (Gevrey-1 proof, revised §2).

Mirrors the Lean definitions of FigureEightFormalSaddleSeries over Q(√3) with exact
Fractions: p_m (pTerm), e_n = (1/n) Σ m p_m e_{n−m} (expCoeffs), Z_k, D_k.

Checks, for n ≤ NMAX:
  (I)  e_{n,d} = 0 unless d ≤ 3n and d ≡ n (mod 2);
  (II) ν(e_{n,d}) · h(d) ≤ C^n · h(n), h(x) = ⌊x/2⌋!, C = 52;
  (III) |D_k| ≤ 3 · k! · 2704^k, and D_1..D_6 against the Lean kernel values.
Also prints max ν(e_{n,d}) h(d)/(h(n) C^n) to show the slack.
"""
import sys
from fractions import Fraction as Fr
from math import factorial

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 24
C = 52


class Q3:
    __slots__ = ("a", "b")
    def __init__(s, a=0, b=0): s.a, s.b = Fr(a), Fr(b)
    def __add__(s, o): return Q3(s.a + o.a, s.b + o.b)
    def __neg__(s): return Q3(-s.a, -s.b)
    def __sub__(s, o): return s + (-o)
    def __mul__(s, o):
        if not isinstance(o, Q3): return Q3(s.a * o, s.b * o)
        return Q3(s.a * o.a + 3 * s.b * o.b, s.a * o.b + s.b * o.a)
    __rmul__ = __mul__
    def inv(s):
        n = s.a * s.a - 3 * s.b * s.b
        return Q3(s.a / n, -s.b / n)


def nu(x): return abs(x.a) + 2 * abs(x.b)
Z0, ONE, R3 = Q3(), Q3(1), Q3(0, 1)
at = lambda l, i: l[i] if 0 <= i < len(l) else Z0


def smul_series(n, f, g):
    return [sum((at(f, i) * at(g, k - i) for i in range(k + 1)), Z0) for k in range(n)]


def sinv(n, f):
    g = [f[0].inv()]
    for k in range(1, n):
        g.append(-(g[0] * sum((at(f, i + 1) * at(g, k - 1 - i) for i in range(k)), Z0)))
    return g[:n]


def tan(n):
    T = []
    for k in range(n):
        if k == 0: T.append(Z0); continue
        sq = smul_series(k, T, T)
        T.append((ONE if k == 1 else Z0) + at(sq, k - 1) * Fr(1, k) if False else
                 Fr(1, k) * ((ONE if k == 1 else Z0) + at(sq, k - 1)))
    return T


def g_coeffs(n):
    T = tan(n)
    num = [-2 * ((R3 if i == 0 else Z0) + T[i]) for i in range(n)]
    den = [(ONE if i == 0 else Z0) - R3 * T[i] for i in range(n)]
    Gp = smul_series(n, num, sinv(n, den))
    return [Z0 if j == 0 else Fr(1, j) * Gp[j - 1] for j in range(n)]


def todd(n):
    c = [Q3(Fr(1, factorial(i + 1))) for i in range(n)]
    return sinv(n, c)


def deriv(f, s):
    for _ in range(s):
        f = [(i + 1) * f[i + 1] for i in range(len(f) - 1)]
    return f


K = (NMAX + 1) // 2 + 1
G = g_coeffs(2 * K + 4)
B = todd(2 * K + 2)


def p_term(m):
    p = {}
    p[m + 2] = Fr(1, m + 2) * at(G, m + 1)
    p[m] = p.get(m, Z0) + Fr(1, 2) * at(G, m)
    r = 1
    while 4 * r <= m + 2 and r <= K:
        j = m + 2 - 4 * r
        p[j] = p.get(j, Z0) + at(B, 2 * r) * at(deriv(G, 2 * r - 1), j)
        r += 1
    return p


P = {m: p_term(m) for m in range(1, NMAX + 1)}
E = [{0: ONE}]
for n in range(1, NMAX + 1):
    e = {}
    for m in range(1, n + 1):
        for j, pj in P[m].items():
            for d, ed in E[n - m].items():
                e[j + d] = e.get(j + d, Z0) + Fr(m, n) * (pj * ed)
    E.append(e)

h = lambda x: factorial(x // 2)
ok, worst = True, Fr(0)
for n, e in enumerate(E):
    for d, v in e.items():
        if nu(v) == 0: continue
        if d > 3 * n or (d - n) % 2: ok = False; print("support fails", n, d)
        ratio = nu(v) * h(d) / (h(n) * C ** n)
        worst = max(worst, ratio)
        if ratio > 1: ok = False; print("invariant fails", n, d, float(ratio))


def gauss(d):
    if d % 2: return Z0
    x = Q3(Fr(factorial(d), 2 ** (d // 2) * factorial(d // 2)))
    for _ in range(d // 2): x = x * Q3(0, 2).inv()
    return x


LEAN = {1: Fr(11, 72), 2: Fr(697, 10368), 3: Fr(724351, 11197440),
        4: Fr(278392949, 3224862720), 5: Fr(244284791741, 1625330810880),
        6: Fr(1140363907117019, 3510714551500800)}
for k in range(1, NMAX // 2 + 1):
    Zk = sum((v * gauss(d) for d, v in E[2 * k].items()), Z0)
    Dk = Zk
    for _ in range(k): Dk = Dk * Q3(0, Fr(1, 2))
    if k in LEAN and (Dk.a != LEAN[k] or Dk.b != 0): ok = False; print("D mismatch", k)
    if nu(Dk) > 3 * factorial(k) * 2704 ** k: ok = False; print("D bound fails", k)
    print(f"k={k:2d}  D_k={float(Dk.a):.6e}  nu(D_k)/(3 k! 2704^k)={float(nu(Dk) / (3 * factorial(k) * 2704 ** k)):.3e}")
print(f"max nu(e_nd) h(d)/(h(n) C^n) over n<={NMAX}: {float(worst):.3e}")
print("support, invariant (C=52), D_k bound, Lean D_1..D_6 agree:", ok)
