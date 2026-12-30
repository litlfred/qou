#!/usr/bin/env python3
# polynomial_q_not_applicable: exact integer arithmetic in the Hecke algebra over Z[h]
# (h = q - q^-1), combinatorics of braid words, exact rational linear algebra (sympy).
"""EXPLORATORY probe: the degree-2 Hecke symbol of every pure three-strand word.
Preregistered in PREREGISTRATION.md (same directory). Exact integers / rationals only.
"""
from __future__ import annotations

import json
from collections import Counter
from pathlib import Path

import sympy as sp

# ---------------------------------------------------------------- polynomials in h (dict exp->int)
def padd(a, b, c=1):
    o = dict(a)
    for e, v in b.items():
        o[e] = o.get(e, 0) + c * v
        if o[e] == 0:
            del o[e]
    return o


def pshift(a, k=1):
    return {e + k: v for e, v in a.items()}


# ---------------------------------------------------------------- Hecke algebra H_n over Z[h]
class Hecke:
    def __init__(self, n):
        self.n = n
        self.e = tuple(range(n))
        self.s = [tuple(i + 1 if j == i else i if j == i + 1 else j for j in range(n))
                  for i in range(n - 1)]

    @staticmethod
    def mul(a, b):
        return tuple(a[b[i]] for i in range(len(a)))

    @staticmethod
    def length(p):
        return sum(1 for i in range(len(p)) for j in range(i + 1, len(p)) if p[i] > p[j])

    def lmul(self, i, x, inverse=False):
        """T_i * x (or T_i^-1 * x = (T_i - h) * x)."""
        out = {}
        for w, c in x.items():
            sw = self.mul(self.s[i], w)
            out[sw] = padd(out.get(sw, {}), c)
            if self.length(sw) < self.length(w):
                out[w] = padd(out.get(w, {}), pshift(c))
            if inverse:
                out[w] = padd(out.get(w, {}), pshift(c), -1)
        return {k: v for k, v in out.items() if v}

    def ev(self, word):
        """word: sequence of nonzero ints, +k = sigma_{k-1}, -k = its inverse; leftmost first."""
        x = {self.e: {0: 1}}
        for a in reversed(word):
            x = self.lmul(abs(a) - 1, x, inverse=a < 0)
        return x

    def sub1(self, x):
        y = dict(x)
        y[self.e] = padd(y.get(self.e, {}), {0: 1}, -1)
        return {k: v for k, v in y.items() if v}


def val(x):
    return min(min(c) for c in x.values()) if x else None


def symbol(x, k):
    return {w: c[k] for w, c in x.items() if c.get(k, 0)}


# ---------------------------------------------------------------- braid words on 3 strands
LET = (1, -1, 2, -2)


def words(n):
    if n == 0:
        yield ()
        return
    for w in words(n - 1):
        for a in LET:
            if w and w[0] == -a:
                continue
            yield (a,) + w


def crossings(w, n=3):
    """List of (over, under, sign, pair) with strands labelled by origin; final arrangement."""
    pos = list(range(n))
    seq = []
    for a in w:
        i = abs(a) - 1
        sg = 1 if a > 0 else -1
        u, v = pos[i], pos[i + 1]
        over, under = (u, v) if sg == 1 else (v, u)
        seq.append((over, under, sg, (min(u, v), max(u, v))))
        pos[i], pos[i + 1] = v, u
    return seq, tuple(pos)


def b0(nv, edges):
    par = list(range(nv))

    def f(x):
        while par[x] != x:
            x = par[x]
        return x
    for u, v in edges:
        par[f(u)] = f(v)
    return len({f(x) for x in range(nv)})


def gauss_triple(seq):
    """Three-term Gauss-diagram count (Polyak type), arrows over -> under."""
    pat = (((1, 0), (2, 1)), ((1, 2), (2, 0)), ((2, 0), (1, 0)))
    tot = 0
    for s in range(len(seq)):
        for t in range(s + 1, len(seq)):
            a, b = seq[s], seq[t]
            if ((a[0], a[1]), (b[0], b[1])) in pat:
                tot += a[2] * b[2]
    return tot



E, C1, C2 = (0, 1, 2), (1, 2, 0), (2, 0, 1)   # 1, T0T1, T1T0
PAIRS = [(0, 1), (0, 2), (1, 2)]
NAMES = ["1", "a", "b", "c", "aa", "bb", "cc", "ab", "ac", "bc", "A01_02", "A01_12", "A02_12", "m"]


def features(lk, A, m):
    a, b, c = lk
    return [1, a, b, c, a * a, b * b, c * c, a * b, a * c, b * c, A[0], A[1], A[2], m]


def fit(target, feats, names):
    M = sp.Matrix(feats)
    b = sp.Matrix(target)
    if M.rank() != M.row_join(b).rank():
        return None
    sol, par = M.gauss_jordan_solve(b)
    sol = sol.subs({p: 0 for p in par})
    return {n: str(v) for n, v in zip(names, sol) if v != 0}


def main(max_len=8):
    H3 = Hecke(3)
    rows = []
    for L in range(0, max_len + 1, 2):
        for w in words(L):
            seq, pos = crossings(w)
            if pos != (0, 1, 2):
                continue
            d = H3.sub1(H3.ev(w))
            s2 = symbol(d, 2) if d else {}
            c = Counter()
            G = Counter()
            for k, x in enumerate(seq):
                c[x[3]] += x[2]
                for y in seq[k + 1:]:
                    G[(x[3], y[3])] += x[2] * y[2]
            lk = [c[p] // 2 for p in PAIRS]
            A = [G[(PAIRS[i], PAIRS[j])] - G[(PAIRS[j], PAIRS[i])] for i, j in ((0, 1), (0, 2), (1, 2))]
            rows.append((w, lk, A, gauss_triple(seq), s2))
    R = {"pure_words": len(rows), "max_length": max_len}
    R["D1_support_in_{1,T0T1,T1T0}"] = all(set(r[4]) <= {E, C1, C2} for r in rows)
    feats = [features(r[1], r[2], r[3]) for r in rows]
    al = [r[4].get(E, 0) for r in rows]
    be = [r[4].get(C1, 0) for r in rows]
    ga = [r[4].get(C2, 0) for r in rows]
    lin = slice(0, 10)
    R["D2_coefficient_of_1_in_linking_numbers"] = fit(al, [f[lin] for f in feats], NAMES[lin])
    R["D3_sum_of_3cycle_coefficients_in_linking_numbers"] = fit(
        [x + y for x, y in zip(be, ga)], [f[lin] for f in feats], NAMES[lin])
    R["D4_difference_in_linking_numbers_only"] = fit(
        [x - y for x, y in zip(be, ga)], [f[lin] for f in feats], NAMES[lin])
    R["D4_difference_with_A_only"] = fit(
        [x - y for x, y in zip(be, ga)], [f[:13] for f in feats], NAMES[:13])
    R["D4_difference_with_m_only"] = fit(
        [x - y for x, y in zip(be, ga)], [f[:10] + f[13:] for f in feats], NAMES[:10] + NAMES[13:])
    R["D4_difference_all_features"] = fit([x - y for x, y in zip(be, ga)], feats, NAMES)
    R["coefficient_of_T0T1"] = fit(be, feats, NAMES)
    R["coefficient_of_T1T0"] = fit(ga, feats, NAMES)
    out = Path(__file__).with_name("filtration-story-degree2.result.json")
    out.write_text(json.dumps(R, indent=1, sort_keys=True) + "\n")
    print(json.dumps(R, indent=1, sort_keys=True))


if __name__ == "__main__":
    main()
