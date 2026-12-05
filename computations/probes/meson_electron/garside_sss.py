"""Garside normal form and super summit set (Elrifai-Morton 1994) for small B_n.

Braid words: lists of (i, e), generator sigma_i (0-based) with sign e = +-1.
Normal form: (p, [A1..Ar]) meaning Delta^p A1...Ar, A_j permutation braids (tuples),
left-weighted. SSS by cycling/decycling to minimal canonical length, then closure under
conjugation by all n! simple elements (EM connectivity theorem; Franco-Gonzalez-Meneses 2003).
Exact combinatorics only; a Burau self-check at an exact rational t.
"""
from fractions import Fraction
from itertools import permutations


def comp(a, b):            # (a.b)(x) = a(b(x)); letter order: word s_i1 s_i2 -> comp(s_i1, s_i2)
    return tuple(a[b[x]] for x in range(len(a)))


def inv(a):
    r = [0] * len(a)
    for i, ai in enumerate(a):
        r[ai] = i
    return tuple(r)


def s(i, n):
    p = list(range(n)); p[i], p[i + 1] = p[i + 1], p[i]; return tuple(p)


def w0(n): return tuple(range(n - 1, -1, -1))
def ident(n): return tuple(range(n))
def tau(a): n = len(a); return comp(comp(w0(n), a), w0(n))
def taup(a, p): return tau(a) if p % 2 else a
def F(a): return {i for i in range(len(a) - 1) if a[i] > a[i + 1]}          # right descents
def S(a): return F(inv(a))                                                     # left descents


def normalize(p, L, n):
    L = list(L); changed = True
    while changed:
        changed = False
        for j in range(len(L) - 1):
            a, b = L[j], L[j + 1]
            while True:
                bad = S(b) - F(a)
                if not bad: break
                i = min(bad); a = comp(a, s(i, n)); b = comp(s(i, n), b); changed = True
            L[j], L[j + 1] = a, b
    D, e = w0(n), ident(n)
    while L and L[0] == D: p += 1; L.pop(0)
    while L and L[-1] == e: L.pop()
    return p, L


def times_letter(x, i, e, n):
    p, L = x
    if e > 0: return normalize(p, L + [s(i, n)], n)
    return normalize(p - 1, [tau(A) for A in L] + [comp(w0(n), s(i, n))], n)


def from_word(w, n):
    x = (0, [])
    for i, e in w: x = times_letter(x, i, e, n)
    return x


def conj_simple(x, a, n):        # a^-1 x a
    p, L = x
    return normalize(p - 1, [taup(comp(w0(n), inv(a)), p)] + L + [a], n)


def cycling(x, n):
    p, L = x
    return conj_simple(x, taup(L[0], p), n) if L else x


def decycling(x, n):
    p, L = x
    return normalize(p, [taup(L[-1], p)] + L[:-1], n) if L else x


def key(x): return (x[0], tuple(x[1]))


def to_sss(x, n, rounds=60):
    for f, better in ((cycling, lambda y, x: y[0] > x[0]), (decycling, lambda y, x: len(y[1]) + y[0] < len(x[1]) + x[0])):
        improved = True
        while improved:
            improved = False; y = x
            for _ in range(rounds):
                y = f(y, n)
                if better(y, x): x = y; improved = True; break
    return x


def sss(x, n):
    x = to_sss(x, n); inf, sup = x[0], x[0] + len(x[1])
    simples = [tuple(p) for p in permutations(range(n))]
    seen = {key(x): x}; todo = [x]
    while todo:
        y = todo.pop()
        for a in simples:
            z = conj_simple(y, a, n)
            if z[0] == inf and z[0] + len(z[1]) == sup and key(z) not in seen:
                seen[key(z)] = z; todo.append(z)
    return list(seen.values())


def reduced_word(a):             # positive word for a permutation braid
    a = list(a); w = []
    while True:
        d = [i for i in range(len(a) - 1) if a[i] > a[i + 1]]
        if not d: break
        i = d[0]; a[i], a[i + 1] = a[i + 1], a[i]; w.append((i, 1))
    return list(reversed(w))


def to_word(x, n):
    p, L = x
    D = reduced_word(w0(n))
    Dp = D * p if p >= 0 else [(i, -1) for i, _ in reversed(D)] * (-p)
    return Dp + [l for A in L for l in reduced_word(A)]


def burau(w, n, t=Fraction(3, 7)):
    import itertools
    M = [[Fraction(int(i == j)) for j in range(n)] for i in range(n)]
    for i, e in w:
        B = [[Fraction(int(r == c)) for c in range(n)] for r in range(n)]
        if e > 0: B[i][i], B[i][i + 1], B[i + 1][i], B[i + 1][i + 1] = 1 - t, t, Fraction(1), Fraction(0)
        else: B[i][i], B[i][i + 1], B[i + 1][i], B[i + 1][i + 1] = Fraction(0), Fraction(1), 1 / t, 1 - 1 / t
        M = [[sum(M[r][k] * B[k][c] for k in range(n)) for c in range(n)] for r in range(n)]
    return M


if __name__ == "__main__":
    G = [(0, 1), (1, -1)] * 3
    bondG = G + [(1, 1), (2, -1)] * 3
    for nm, w, n in (("G", G, 3), ("bond.G", bondG, 4)):
        x = from_word(w, n)
        assert burau(to_word(x, n), n) == burau(w, n)
        S_ = sss(x, n)
        for y in S_: assert burau(to_word(y, n), n) == burau(burau_dummy := to_word(y, n), n)
        print(nm, "NF", x[0], len(x[1]), " SSS: inf", S_[0][0], "len", len(S_[0][1]), "size", len(S_))


def to_word_short(x, n):
    """Shorter word for the same braid: Delta^-k A1..Ak = prod_j (Delta^-1 tau^(k-j)(A_j))."""
    p, L = x
    if p >= 0 or not L: return to_word(x, n)
    k = min(-p, len(L)); out = []
    D = reduced_word(w0(n)); Dinv = [(i, -1) for i, _ in reversed(D)]
    out += Dinv * (-p - k)
    # Delta^-(rest) Delta^-k A1..Ak ... ; Delta^-1 B = (inv(B) w0 as simple)^-1
    for j in range(k):
        B = taup(L[j], k - 1 - j)
        C = comp(inv(B), w0(n))
        out += [(i, -1) for i, _ in reversed(reduced_word(C))]
    return out + [l for A in L[k:] for l in reduced_word(A)]
