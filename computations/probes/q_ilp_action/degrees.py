"""q-degree of the trace of a braid word over colour (rank 3), isospin and spin (rank 2).

Crossing on letters a, b of a rank-N strand (Hecke form, eigenvalues q and -1/q):
  aa -> q aa;  a<b: ab -> ba;  ba -> ab + (q - 1/q) ba.
Characters of blocks come from traces on weight spaces by the Jacobi-Trudi rule.
Exact: Laurent polynomials in q with integer coefficients.
"""
from itertools import permutations
from collections import defaultdict
from functools import lru_cache

def act(vec, i, sign):
    out = defaultdict(lambda: defaultdict(int))
    for w, p in vec.items():
        a, b = w[i], w[i + 1]
        if a == b:
            for e, c in p.items(): out[w][e + sign] += c
            continue
        s = w[:i] + (b, a) + w[i + 2:]
        for e, c in p.items(): out[s][e] += c
        # sigma has h on ba (a > b); sigma^-1 = sigma - h has -h on ab
        if (a > b) == (sign > 0):
            for e, c in p.items():
                out[w][e + 1] += sign * c
                out[w][e - 1] -= sign * c
    return {w: {e: c for e, c in p.items() if c} for w, p in out.items() if any(p.values())}

def weight_trace(word, mu):
    letters = tuple(a for a, m in enumerate(mu) for _ in range(m))
    tot = defaultdict(int)
    for b in set(permutations(letters)):
        v = {b: {0: 1}}
        for i, s in word: v = act(v, i, s)
        for e, c in v.get(b, {}).items(): tot[e] += c
    return {e: c for e, c in tot.items() if c}

@lru_cache(None)
def chi(word, lam):
    """Character of the block lam (at most 3 rows)."""
    N = len(lam); tot = defaultdict(int)
    for w in permutations(range(N)):
        mu = tuple(lam[i] - i + w[i] for i in range(N))
        if min(mu) < 0: continue
        sg = (-1) ** sum(w[i] > w[j] for i in range(N) for j in range(i + 1, N))
        for e, c in weight_trace(word, mu).items(): tot[e] += sg * c
    return {e: c for e, c in tot.items() if c}

def mirror(w): return tuple((i, -s) for i, s in w)
def mul(p, r):
    o = defaultdict(int)
    for e, c in p.items():
        for f, d in r.items(): o[e + f] += c * d
    return {e: c for e, c in o.items() if c}
def add(p, r):
    o = defaultdict(int, p)
    for e, c in r.items(): o[e] += c
    return {e: c for e, c in o.items() if c}
def qint(n): return {n - 1 - 2 * k: 1 for k in range(n)}
def top(p): return (max(p), p[max(p)]) if p else None
def value(p, q): return sum(c * q ** e for e, c in p.items())

def full2(w, n):  # quantum trace on all states of n rank-two strands
    t = {}
    for k in range(n // 2 + 1): t = add(t, mul(qint(n - 2 * k + 1), chi(w, (n - k, k))))
    return t

core = lambda i: ((i, 1), (i + 1, -1)) * 3
apart = core(0) + core(3)
words = {
    "apart": apart,
    "(s2 s3^-1)^3": apart + ((2, 1), (3, -1)) * 3,
    "s2 s3^-1 s1 s2^-1": apart + ((2, 1), (3, -1), (1, 1), (2, -1)),
    "the same twice": apart + ((2, 1), (3, -1), (1, 1), (2, -1)) * 2,
    "clasp s2^-2": apart + ((2, -1),) * 2,
    "clasp s2^2": apart + ((2, 1),) * 2,
}
if __name__ == "__main__":
    print("check, one core: isospin", full2(core(0), 3))
    print("word | crossings | colour singlet | isospin | spin | sum of degrees | isospin 0 spin 1 | isospin 1 spin 0")
    for name, w in words.items():
        c = chi(w, (2, 2, 2)); f = full2(w, 6); s = full2(mirror(w), 6)
        k = lambda T, S: top(mul(c, mul(chi(w, (3 + T, 3 - T)), chi(mirror(w), (3 + S, 3 - S)))))
        print(name, len(w), top(c), top(f), top(s), top(mul(c, mul(f, s))), k(0, 1), k(1, 0), sep=" | ")
