"""Exact probe: Ocneanu-trace factor of a tree bond vs a cycle-closing bond.
See PREREGISTRATION.md. Symbolic q, z over Q; no floats."""
from itertools import permutations
import sympy as sp

q, z = sp.symbols('q z')
h = q - 1/q

def s(i, n):  # simple transposition s_i (1-based), as tuple
    p = list(range(n)); p[i-1], p[i] = p[i], p[i-1]; return tuple(p)

def mul(a, b):  # (a*b)(k) = a(b(k))
    return tuple(a[b[k]] for k in range(len(a)))

def length(w):
    return sum(1 for i in range(len(w)) for j in range(i+1, len(w)) if w[i] > w[j])

def ident(n): return tuple(range(n))

class H:
    def __init__(self, n, d=None): self.n, self.d = n, dict(d or {})
    @staticmethod
    def one(n): return H(n, {ident(n): sp.Integer(1)})
    def __add__(self, o):
        d = dict(self.d)
        for k, v in o.d.items(): d[k] = d.get(k, 0) + v
        return H(self.n, d)
    def scale(self, c): return H(self.n, {k: c*v for k, v in self.d.items()})
    def __sub__(self, o): return self + o.scale(-1)
    def times_g(self, i):  # right multiply by g_i
        si = s(i, self.n); out = {}
        for w, c in self.d.items():
            ws = mul(w, si)
            if length(ws) > length(w):
                out[ws] = out.get(ws, 0) + c
            else:
                out[w] = out.get(w, 0) + h*c
                out[ws] = out.get(ws, 0) + c
        return H(self.n, out)
    def __mul__(self, o):
        res = H(self.n)
        for w, c in o.d.items():
            part = self
            for i in reduced_word(w): part = part.times_g(i)
            res = res + part.scale(c)
        return res
    def simp(self): return H(self.n, {k: sp.simplify(v) for k, v in self.d.items() if sp.simplify(v) != 0})

def reduced_word(w):  # list of i with w = s_{i1} ... s_{ik}
    w = list(w); word = []
    # bubble sort from the right: find descent
    while True:
        for i in range(len(w)-1):
            if w[i] > w[i+1]:
                w[i], w[i+1] = w[i+1], w[i]; word.append(i+1); break
        else: break
    return list(reversed(word))

def T(w):
    n = len(w); e = H.one(n)
    for i in reduced_word(w): e = e.times_g(i)
    return e

def g(i, n): return H.one(n).times_g(i)
def ginv(i, n): return g(i, n) - H.one(n).scale(h)

def embed(e, n):
    return H(n, {tuple(list(w) + list(range(len(w), n))): c for w, c in e.d.items()})

_cache = {}
def trT(w):
    n = len(w)
    if n == 1: return sp.Integer(1)
    if w[n-1] == n-1: return trT(w[:n-1])
    if w in _cache: return _cache[w]
    for k in range(n-1, 0, -1):  # d = s_{n-1} s_{n-2} ... s_k
        d = ident(n)
        for i in range(n-1, k-1, -1): d = mul(d, s(i, n))
        dinv = tuple(sorted(range(n), key=lambda t: d[t]))
        u = mul(w, dinv)
        if u[n-1] == n-1 and length(u) + (n-k) == length(w):
            rest = T(u[:n-1])
            for i in range(n-2, k-1, -1): rest = rest.times_g(i)
            val = z*tr(rest); _cache[w] = val; return val
    raise RuntimeError(w)

def tr(e): return sp.expand(sum(c*trT(w) for w, c in e.d.items()))

def ratio_minus(x, L, f):
    num, den = tr(x*L), tr(x)
    return sp.simplify(num - f*den)

# H1
fails = 0; checked = 0
for xw in permutations(range(3)):
    for vw in permutations(range(3)):
        x = embed(T(xw), 4); v = embed(T(vw), 4)
        # v^{-1}: inverse of T_v = product of g^{-1} in reversed word
        vinv = H.one(4)
        for i in reversed(reduced_word(vw)): vinv = vinv * ginv(i, 4)
        for letter, f in ((g(3, 4), z), (ginv(3, 4), z - h)):
            checked += 1
            if ratio_minus(x, vinv*letter*v, f) != 0: fails += 1
print(f"H1: {checked} (x, v, sign) cases, {fails} fail")
for j in (1, 2, 3):
    c = H.one(4); cinv = H.one(4)
    for i in range(3, j, -1): c = c*g(i, 4)
    for i in range(j+1, 4): cinv = cinv*ginv(i, 4)
    L = c*g(j, 4)*cinv
    bad = [xw for xw in permutations(range(3)) if ratio_minus(embed(T(xw), 4), L, z) != 0]
    print(f"H1 L_{j}: attach fresh strand 4 to strand {j}: failures {len(bad)} of 6")

# H2
zO = q**3/(q**2+1)
x = g(1, 3)*g(2, 3)
for name, C in (("g1", g(1, 3)), ("g2", g(2, 3)),
                ("g1^-1 g2 g1", ginv(1, 3)*g(2, 3)*g(1, 3)),
                ("g2 g1 g2^-1", g(2, 3)*g(1, 3)*ginv(2, 3))):
    r = sp.factor(sp.simplify(tr(x*C)/tr(x)))
    d = sp.factor(sp.simplify(r - z))
    dO = sp.factor(sp.simplify(d.subs(z, zO)))
    print(f"H2 path g1g2 + {name}: ratio = {r};  ratio - z = {d};  at z=q^3/(q^2+1): {dO}")
xx = g(1, 2)
r = sp.simplify(tr(xx*g(1, 2))/tr(xx))
print("H2 double bond g1*g1: ratio =", sp.factor(r), "; ratio - z =", sp.factor(sp.simplify(r - z)))
