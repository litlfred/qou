"""Probe P-C (preregistered in docs/audits/2026-12-14-particle-labels-confinement.md section 6,
commit 3e62642236a, before its first run): the "order in q" of a braid word, the lowest power of
h = q - 1/q in w - T_{pi(w)}, computed exactly in the Hecke algebra H_n with T_i^2 = h T_i + 1 and
T_i^{-1} = T_i - h, on the T_x basis (x in S_n). Integer polynomials in h; no floating point.

Also computed on every cyclic rotation of each word (conjugates in B_n), to test whether the order
depends on the representative (2026-12-13 ruling: a physical quantity must not).
"""
import json, sys
import sympy as sp

h = sp.symbols('h')

def length(p):
    return sum(1 for i in range(len(p)) for j in range(i + 1, len(p)) if p[i] > p[j])

def times_s(p, i):  # x s_i: swap positions i, i+1
    p = list(p); p[i], p[i + 1] = p[i + 1], p[i]; return tuple(p)

def mul_T(elt, i, inverse):
    out = {}
    def add(k, v):
        out[k] = sp.expand(out.get(k, 0) + v)
    for x, c in elt.items():
        y = times_s(x, i)
        if length(y) > length(x):
            add(y, c)
        else:
            add(x, h * c); add(y, c)
        if inverse:
            add(x, -h * c)
    return {k: v for k, v in out.items() if v != 0}

def evaluate(n, letters):  # letters 1-based signed: +1 = sigma_0
    e = {tuple(range(n)): sp.Integer(1)}
    perm = tuple(range(n))
    for a in letters:
        i = abs(a) - 1
        e = mul_T(e, i, a < 0)
        perm = times_s(perm, i)
    return e, perm

def q_order(n, letters):
    e, perm = evaluate(n, letters)
    e = dict(e); e[perm] = sp.expand(e.get(perm, 0) - 1)
    e = {k: v for k, v in e.items() if v != 0}
    if not e:
        return None  # w = T_pi(w): no h at all
    return min(min(sp.Poly(v, h).monoms())[0] for v in e.values())

WORDS = {
    'electron sigma0 sigma1 sigma0 in B3 (catalogue)': (3, [1, 2, 1]),
    'electron sigma0^2 sigma1 in B3 (conjugate)': (3, [1, 1, 2]),
    'electron sigma0^2 in B2 (N26 ruling)': (2, [1, 1]),
    'pion / kaon sigma0^2 in B2': (2, [1, 1]),
    'sigma0^2 sigma1^-1 in B3 (negative stabilisation)': (3, [1, 1, -2]),
}
res = {}
for name, (n, w) in WORDS.items():
    rots = [w[k:] + w[:k] for k in range(len(w))]
    res[name] = {'n': n, 'letters': w, 'order': q_order(n, w),
                 'orders_over_rotations': {str(r): q_order(n, r) for r in rots}}
json.dump(res, sys.stdout, indent=1)
print()
