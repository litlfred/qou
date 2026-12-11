"""Algebraic blueprint of the all-k 4₁ saddle series (exact; no π, no floats).

Construction (see README.md): with v = π(x − 5/6) and λ = N/π,
  G(v) = 2 log(2 cos(v + π/3)),  G'(v) = −2 (√3 + T)/(1 − √3 T),  T = tan v,
  exponent = λ P(v) + ½ G(v) + Σ_r B_{2r}/(2r)! λ^{1−2r} G^{(2r−1)}(v),
  P(v) = Σ_{j≥3} G_{j−1} v^j / j  (G_n = Taylor coefficients of G),
Gaussian weight e^{−√3 λ v²}:  ⟨v^{2m}⟩ / ⟨1⟩ = (2m−1)!! / (2√3 λ)^m.
Z(λ) = ⟨e^{exponent − quadratic}⟩/⟨1⟩ = Σ_k Z_k λ^{−k};  D_k = Z_k (√3/2)^k  (x = (2/√3)/λ).
All coefficients live in ℚ(√3) = {a + b√3}.
"""
from fractions import Fraction as Fr
from math import comb, factorial

class Q3:
    __slots__ = ("a", "b")
    def __init__(s, a=0, b=0): s.a, s.b = Fr(a), Fr(b)
    def __add__(s, o): o = o if isinstance(o, Q3) else Q3(o); return Q3(s.a + o.a, s.b + o.b)
    __radd__ = __add__
    def __neg__(s): return Q3(-s.a, -s.b)
    def __sub__(s, o): return s + (-(o if isinstance(o, Q3) else Q3(o)))
    def __mul__(s, o):
        o = o if isinstance(o, Q3) else Q3(o)
        return Q3(s.a * o.a + 3 * s.b * o.b, s.a * o.b + s.b * o.a)
    __rmul__ = __mul__
    def inv(s):
        d = s.a * s.a - 3 * s.b * s.b
        return Q3(s.a / d, -s.b / d)
    def iszero(s): return s.a == 0 and s.b == 0
    def __repr__(s): return f"({s.a} + {s.b}√3)"

S3 = Q3(0, 1)
import sys
K = int(sys.argv[1]) if len(sys.argv) > 1 else 9
M = 6 * K + 4  # v-degree needed at order K

def smul(f, g):
    return [sum((f[i] * g[n - i] for i in range(n + 1)), Q3()) for n in range(M)]

def sinv(f):  # f[0] invertible
    g = [Q3()] * M
    g[0] = f[0].inv()
    for n in range(1, M):
        g[n] = -(g[0] * sum((f[i] * g[n - i] for i in range(1, n + 1)), Q3()))
    return g

# tan v: T' = 1 + T², T(0) = 0  (rational coefficients)
T = [Q3()] * M
for n in range(M - 1):
    T2 = smul(T, T)
    T[n + 1] = Q3((1 if n == 0 else 0)) * Fr(1, n + 1) + T2[n] * Fr(1, n + 1)
# G'(v) = −2(√3 + T)/(1 − √3 T)
num = [(-2) * (S3 + T[0])] + [(-2) * T[n] for n in range(1, M)]
den = [Q3(1) - S3 * T[0]] + [-(S3 * T[n]) for n in range(1, M)]
Gp = smul(num, sinv(den))
G = [Q3()] + [Gp[n - 1] * Fr(1, n) for n in range(1, M)]   # G(0) = 2 log 1 = 0
assert (G[1] - Q3(0, -2)).iszero(), G[1]   # G_1 = −2√3, so P = −√3 v² + …

def deriv(f, r):  # r-th derivative coefficients
    out = f
    for _ in range(r):
        out = [out[n + 1] * (n + 1) for n in range(len(out) - 1)] + [Q3()]
    return out

def bernoulli(n):
    B = [Fr(0)] * (n + 1); B[0] = Fr(1)
    for m in range(1, n + 1):
        B[m] = -sum(comb(m + 1, j) * B[j] for j in range(m)) / (m + 1)
    return B
BN = bernoulli(2 * M)


# Bivariate series in (v, μ) with μ = 1/λ: term λ^e v^j. Track as dict {(j, e): Q3}, e ∈ ℤ.
expo = {}
def add(d, key, val):
    if val.iszero(): return
    d[key] = d.get(key, Q3()) + val
    if d[key].iszero(): del d[key]
for j in range(3, M):                          # λ P(v)
    add(expo, (j, 1), G[j - 1] * Fr(1, j))
for j in range(1, M):                          # ½ G(v)
    add(expo, (j, 0), G[j] * Fr(1, 2))
for r in range(1, K + 1):                      # Bernoulli terms
    Dr = deriv(G, 2 * r - 1)
    c = BN[2 * r] / factorial(2 * r)
    for j in range(0, M - 2 * r):
        add(expo, (j, 1 - 2 * r), Dr[j] * c)

# weight of a monomial λ^e v^j after Gaussian averaging: λ^{e − j/2}; keep total order ≤ K in 1/λ
def order(key): j, e = key; return Fr(j, 2) - e   # power of 1/λ
expo = {k: v for k, v in expo.items() if order(k) <= K}

def mul(a, b):
    out = {}
    for (j1, e1), x in a.items():
        for (j2, e2), y in b.items():
            key = (j1 + j2, e1 + e2)
            if order(key) <= K and j1 + j2 < M:
                add(out, key, x * y)
    return out

expd = {(0, 0): Q3(1)}
term = {(0, 0): Q3(1)}
for n in range(1, 2 * K + 1):
    term = mul(term, expo)
    term = {k: v * Fr(1, n) for k, v in term.items()}
    if not term: break
    for k, v in term.items(): add(expd, k, v)

def dfact(m):  # (2m−1)!!
    p = 1
    for i in range(1, 2 * m, 2): p *= i
    return p
Z = [Q3() for _ in range(K + 1)]
inv2s3 = (Q3(0, 2)).inv()   # 1/(2√3)
for (j, e), c in expd.items():
    if j % 2: continue
    m = j // 2
    k = m - e
    if 0 <= k <= K:
        f = Q3(dfact(m))
        for _ in range(m): f = f * inv2s3
        Z[k] = Z[k] + c * f
# normalise by Z_0 (constant from Bernoulli j=0 terms is O(1/λ), Z_0 should be 1)
assert (Z[0] - Q3(1)).iszero(), Z[0]
D = []
half_s3 = Q3(0, Fr(1, 2))
for k in range(1, K + 1):
    d = Z[k]
    for _ in range(k): d = d * half_s3
    D.append(d)
    print(k, d)
