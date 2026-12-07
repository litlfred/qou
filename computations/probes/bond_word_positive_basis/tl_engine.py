"""tl_engine.py — exact Temperley–Lieb diagram algebra over Z[q, q^-1] (bean qou-brng, positive-basis probe).

Diagrams on N strands are perfect matchings of 2N points (top 0..N-1, bottom N..2N-1), stored as a tuple
`m` with m[p] = partner. Coefficients are Laurent polynomials in q with integer coefficients, stored as
dicts {exponent: int}. Loop value d = [2] = q + q^-1; braid letters sigma = q - e, sigma^-1 = q^-1 - e
(convention D: sigma - sigma^-1 = h = q - q^-1, eigenvalues q and -q^-1; e = q - sigma). The Markov trace
of a diagram is tr(D) = [2]^(loops(closure) - N). Exact integers throughout; nothing fitted, AME not read.
"""
from __future__ import annotations

from fractions import Fraction


# ---------------------------------------------------------------- Laurent polynomials
def padd(a, b, s=1):
    out = dict(a)
    for k, v in b.items():
        out[k] = out.get(k, 0) + s * v
        if out[k] == 0:
            del out[k]
    return out


def pmul(a, b):
    out = {}
    for i, x in a.items():
        for j, y in b.items():
            out[i + j] = out.get(i + j, 0) + x * y
    return {k: v for k, v in out.items() if v}


D2 = {1: 1, -1: 1}  # [2]


def ppow(a, n):
    out = {0: 1}
    for _ in range(n):
        out = pmul(out, a)
    return out


def peval(a, q):
    return sum(v * q ** k for k, v in a.items())


# ---------------------------------------------------------------- diagrams
def identity(N):
    return tuple(list(range(N, 2 * N)) + list(range(N)))


def compose(D, E, N):
    """D * E: D on top of E (bottom of D glued to top of E). Returns (matching, closed loops)."""
    # points: D top 0..N-1 -> ('D', p); middle = D bottom = E top; E bottom.
    def nxt(side, p):
        # side 'D' or 'E'; p a point of that diagram; returns partner endpoint in global terms
        return (side, (D if side == 'D' else E)[p])

    res = [None] * (2 * N)
    used_mid = [False] * N

    def walk(side, p):
        # start at an outer point, follow until reaching another outer point
        while True:
            side, p = nxt(side, p)
            if side == 'D':
                if p < N:
                    return p  # top of D = outer top
                k = p - N
                used_mid[k] = True
                side, p = 'E', k
            else:
                if p >= N:
                    return p  # bottom of E = outer bottom
                k = p
                used_mid[k] = True
                side, p = 'D', k + N

    for t in range(N):
        if res[t] is None:
            o = walk('D', t)
            res[t], res[o] = o, t
    for b in range(N, 2 * N):
        if res[b] is None:
            o = walk('E', b)
            res[b], res[o] = o, b
    loops = 0
    for k in range(N):
        if not used_mid[k]:
            loops += 1
            side, p = 'D', k + N
            start = k
            while True:
                used_mid[p - N if side == 'D' else p] = True
                side, p = nxt(side, p)
                if side == 'D':
                    k2 = p - N
                    side, p = 'E', k2
                else:
                    k2 = p
                    side, p = 'D', k2 + N
                if k2 == start:
                    break
    return tuple(res), loops


def e_diag(i, N):
    m = list(identity(N))
    m[i], m[i + 1] = i + 1, i
    m[N + i], m[N + i + 1] = N + i + 1, N + i
    return tuple(m)


def closure_loops(D, N):
    seen, loops = set(), 0
    for s in range(2 * N):
        if s in seen:
            continue
        loops += 1
        p = s
        while p not in seen:
            seen.add(p)
            o = D[p]
            seen.add(o)
            p = o - N if o >= N else o + N  # closure arc
    return loops


def trace_exponent(D, N):
    return closure_loops(D, N) - N  # tr(D) = [2]^this


# ---------------------------------------------------------------- algebra elements: {diagram: poly}
def elt_mul_e(X, i, N):
    E = e_diag(i, N)
    out = {}
    for D, c in X.items():
        R, lp = compose(D, E, N)
        cc = pmul(c, ppow(D2, lp)) if lp else c
        out[R] = padd(out.get(R, {}), cc)
        if not out[R]:
            del out[R]
    return out


def elt_mul_letter(X, s, inv, N):
    """X * sigma_s^{+-1} = q^{+-1} X - X e_s."""
    a = {(-1 if inv else 1): 1}
    Xe = elt_mul_e(X, s, N)
    out = {D: pmul(c, a) for D, c in X.items()}
    for D, c in Xe.items():
        out[D] = padd(out.get(D, {}), c, -1)
        if not out[D]:
            del out[D]
    return out


def word_element(word, N):
    X = {identity(N): {0: 1}}
    for (s, inv) in word:
        X = elt_mul_letter(X, s, inv, N)
    return X


def V(s):
    return [(s, False), (s + 1, True)]
