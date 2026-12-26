"""Amendment 1: closing-bond defect on cycles of length k = 3, 4, 5. Exact, see
PREREGISTRATION.md. Coefficients are polynomials in h = q - 1/q and z; h is substituted
only at the end."""
import sympy as sp

q, z, hs = sp.symbols('q z h')

def s(i, n):
    p = list(range(n)); p[i-1], p[i] = p[i], p[i-1]; return tuple(p)
def mul(a, b): return tuple(a[b[k]] for k in range(len(a)))
def length(w): return sum(1 for i in range(len(w)) for j in range(i+1, len(w)) if w[i] > w[j])
def ident(n): return tuple(range(n))

def times_g(d, i, n):
    si = s(i, n); out = {}
    for w, c in d.items():
        ws = mul(w, si)
        if length(ws) > length(w):
            out[ws] = out.get(ws, 0) + c
        else:
            out[w] = out.get(w, 0) + hs*c
            out[ws] = out.get(ws, 0) + c
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}

def times_ginv(d, i, n):  # g^{-1} = g - h
    a = times_g(d, i, n); out = dict(a)
    for w, c in d.items(): out[w] = out.get(w, 0) - hs*c
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}

def word(letters, n):  # letters: list of (i, +1/-1)
    d = {ident(n): sp.Integer(1)}
    for i, e in letters: d = times_g(d, i, n) if e > 0 else times_ginv(d, i, n)
    return d

def reduced_word(w):
    w = list(w); wd = []
    while True:
        for i in range(len(w)-1):
            if w[i] > w[i+1]:
                w[i], w[i+1] = w[i+1], w[i]; wd.append(i+1); break
        else: break
    return list(reversed(wd))

_c = {}
def trT(w):
    n = len(w)
    if n == 1: return sp.Integer(1)
    if w[n-1] == n-1: return trT(w[:n-1])
    if w in _c: return _c[w]
    for k in range(n-1, 0, -1):
        d = ident(n)
        for i in range(n-1, k-1, -1): d = mul(d, s(i, n))
        dinv = tuple(sorted(range(n), key=lambda t: d[t]))
        u = mul(w, dinv)
        if u[n-1] == n-1 and length(u) + (n-k) == length(w):
            m = n-1
            rest = word([(i, 1) for i in reduced_word(u[:m])] + [(i, 1) for i in range(m-1, k-1, -1)], m)
            v = sp.expand(z*tr(rest)); _c[w] = v; return v
    raise RuntimeError(w)
def tr(d): return sp.expand(sum(c*trT(w) for w, c in d.items()))

H = q - 1/q
zO = q**3/(q**2+1)
for k in (3, 4, 5):
    n = k
    path = [(i, 1) for i in range(1, k)]
    c = [(i, 1) for i in range(k-1, 1, -1)]
    cinv = [(i, -1) for i in range(2, k)]
    trx = tr(word(path, n)).subs(hs, H)
    for name, letters in (("D_k", [(1, 1)]), ("C_k", c + [(1, 1)] + cinv)):
        trxc = tr(word(path + letters, n)).subs(hs, H)
        d = sp.factor(sp.simplify(trxc/trx - z))
        num = sp.numer(sp.together(d))
        divisible = sp.rem(sp.Poly(sp.expand(num), z), sp.Poly(sp.expand((z - q)*(q*z + 1)), z)).is_zero
        dO = sp.factor(sp.simplify(d.subs(z, zO)))
        rel = sp.nsimplify(sp.simplify((d/z).subs(z, zO).subs(q, 2)))
        print(f"k={k} {name}: ratio - z = {d}")
        print(f"   divisible by (z-q)(qz+1): {divisible};  at corpus z: {dO};  (ratio-z)/z at q=2: {rel} = {float(rel):.6g}")
