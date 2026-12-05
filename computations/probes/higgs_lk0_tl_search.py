#!/usr/bin/env python3
"""Higgs candidate search via the Temperley-Lieb (Kauffman bracket) state model (S4, 2026-12-04;
gap map 7e). Exact integer Laurent polynomials in A, no floats.

Enumerates reduced N-strand braid words of length <= MAXLEN that use every generator, whose closure
has two components and linking number 0, up to cyclic rotation. Prints each new Jones class (in A),
whether it is symmetric under A <-> 1/A (necessary for amphichirality), and whether it is divisible
by d = -A^2 - A^-2 (every split link's bracket is; a non-divisible class is certainly non-split).

Usage: python3 -I computations/probes/higgs_lk0_tl_search.py N MAXLEN
"""
import itertools
import sys
from functools import lru_cache

N = int(sys.argv[1])
MAXL = int(sys.argv[2])


# Laurent polynomials: dict exponent -> int
def padd(p, q, c=1):
    r = dict(p)
    for e, v in q.items():
        r[e] = r.get(e, 0) + c * v
        if r[e] == 0:
            del r[e]
    return r


def pmul(p, q):
    r = {}
    for e1, v1 in p.items():
        for e2, v2 in q.items():
            r[e1 + e2] = r.get(e1 + e2, 0) + v1 * v2
    return {e: v for e, v in r.items() if v}


def pshift(p, k):
    return {e + k: v for e, v in p.items()}


D = {2: -1, -2: -1}


def dpow(n):
    r = {0: 1}
    for _ in range(n):
        r = pmul(r, D)
    return r


# TL diagram: tuple match[0..2N-1]; points 0..N-1 bottom, N..2N-1 top.
IDENT = tuple([N + i for i in range(N)] + list(range(N)))


def compose(x, y):
    """x below y (x applied first). Returns (diagram, closed loops)."""
    # points: x bottom 0..N-1 ('xb'), middle (x top == y bottom), y top.
    def nxt(side, k):
        # follow within diagram, return (side, k) at the other end
        if side == 'x':
            return 'x', x[k]
        return 'y', y[k]
    res = [None] * (2 * N)
    loops = 0
    used_mid = set()
    ends = [('x', i) for i in range(N)] + [('y', N + i) for i in range(N)]

    def walk(side, k):
        while True:
            side, k = nxt(side, k)
            if side == 'x' and k >= N:  # reached middle from x top
                m = k - N
                used_mid.add(m)
                side, k = 'y', m
                continue
            if side == 'y' and k < N:  # reached middle from y bottom
                m = k
                used_mid.add(m)
                side, k = 'x', N + m
                continue
            return side, k

    for side, k in ends:
        idx = k if side == 'x' else k
        if res[idx] is not None:
            continue
        s2, k2 = walk(side, k)
        j = k2
        res[idx] = j
        res[j] = idx
    for m in range(N):
        if m in used_mid:
            continue
        # closed loop through middle point m
        side, k = 'y', m
        while True:
            used_mid.add(k if side == 'y' else k - N)
            side, k = nxt(side, k)
            if side == 'x':
                mm = k - N
                if mm in used_mid and mm == m:
                    break
                used_mid.add(mm)
                side, k = 'y', mm
                if mm == m:
                    break
            else:
                mm = k
                if mm == m:
                    break
                used_mid.add(mm)
                side, k = 'x', N + mm
        loops += 1
    return tuple(res), loops


def e_gen(i):
    m = list(IDENT)
    m[i], m[i + 1] = i + 1, i
    m[N + i], m[N + i + 1] = N + i + 1, N + i
    return tuple(m)


E = [e_gen(i) for i in range(N - 1)]


@lru_cache(maxsize=None)
def comp_cached(x, y):
    return compose(x, y)


def mult_gen(vec, i, s):
    # sigma_i^s = A^s * 1 + A^-s * e_i
    out = {}
    for dgm, p in vec.items():
        out[dgm] = padd(out.get(dgm, {}), pshift(p, s))
        d2, loops = comp_cached(dgm, E[i])
        out[d2] = padd(out.get(d2, {}), pmul(pshift(p, -s), dpow(loops)))
    return {k: v for k, v in out.items() if v}


def close_loops(dgm):
    # closure: connect top N+i to bottom i; count loops
    seen = set()
    loops = 0
    for s in range(2 * N):
        if s in seen:
            continue
        loops += 1
        k = s
        while k not in seen:
            seen.add(k)
            j = dgm[k]
            seen.add(j)
            k = j - N if j >= N else j + N
    return loops


def bracket(w):
    vec = {IDENT: {0: 1}}
    for i, s in w:
        vec = mult_gen(vec, i, s)
    tot = {}
    for dgm, p in vec.items():
        tot = padd(tot, pmul(p, dpow(close_loops(dgm) - 1)))
    return tot


def comps_lk(w):
    pos = list(range(N))
    cr = []
    for i, s in w:
        a, b = pos[i], pos[i + 1]
        cr.append((a, b, s))
        pos[i], pos[i + 1] = b, a
    perm = {i: pos.index(i) for i in range(N)}
    lab, k = {}, 0
    for s in range(N):
        if s in lab:
            continue
        x = s
        while x not in lab:
            lab[x] = k
            x = perm[x]
        k += 1
    t = sum(s for a, b, s in cr if lab[a] != lab[b])
    return k, t


def divisible_by_d(p):
    # divide by -(A^2 + A^-2): synthetic division on exponents step 4
    p = dict(p)
    while p:
        top = max(p)
        c = p[top]
        # subtract c * A^(top-2) * (A^2 + A^-2) * (-1)*(-1)
        q = {top: c, top - 4: c}
        p = padd(p, q, -1)
        if p and max(p) >= top:
            return False
        if p and min(p) < top - 4 and not p:
            return False
    return True


def divisible(p):
    p = dict(p)
    lo = min(p)
    while p:
        top = max(p)
        if top - 4 < lo:
            return False
        c = p[top]
        p = padd(p, {top: c, top - 4: c}, -1)
    return True


def fmt(p):
    return " ".join(f"{v:+d}A^{e}" for e, v in sorted(p.items(), reverse=True))


letters = [(i, s) for i in range(N - 1) for s in (1, -1)]


def words(L):
    def rec(pre):
        if len(pre) == L:
            yield tuple(pre)
            return
        for g in letters:
            if pre and pre[-1][0] == g[0] and pre[-1][1] == -g[1]:
                continue
            pre.append(g)
            yield from rec(pre)
            pre.pop()
    yield from rec([])


seen = set()
for L in range(N - 1, MAXL + 1):
    for w in words(L):
        if w[0][0] == w[-1][0] and w[0][1] == -w[-1][1]:
            continue
        if w[0] != min(w):
            continue
        if len({i for i, _ in w}) != N - 1:
            continue
        if w != min(w[k:] + w[:k] for k in range(L)):
            continue
        c, lk2 = comps_lk(w)
        if c != 2 or lk2 != 0:
            continue
        wr = sum(s for _, s in w)
        J = pmul(bracket(w), {-3 * wr: (-1) ** (wr % 2)})
        key = tuple(sorted(J.items()))
        if key in seen:
            continue
        seen.add(key)
        sym = J == {-e: v for e, v in J.items()}
        print(L, w, fmt(J), "SYMMETRIC" if sym else "chiral",
              "d|V" if divisible(J) else "NONSPLIT", flush=True)
print("done")
