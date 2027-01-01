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


def all_words(n):
    import itertools
    return itertools.product(LET, repeat=n)


def lean_counters(w):
    """Mirror of `counters` in QOU/BraidsAndKnots/HeckeSecondOrderThreeStrands.lean."""
    pos = [0, 1, 2]
    a = b = c = m = 0
    for x in w:
        i = abs(x) - 1
        e = 1 if x > 0 else -1
        left, right = pos[i], pos[i + 1]
        ou = (left, right) if e == 1 else (right, left)
        inv = lambda u, v: 1 if pos.index(v) < pos.index(u) else 0
        dm = 0
        if ou == (2, 1):
            dm = e * (a - inv(0, 1))
        elif ou == (2, 0):
            dm = e * c
        elif ou == (1, 0):
            dm = e * (b - inv(0, 2))
        m += dm
        if ou == (0, 1):
            a += e
        elif ou == (0, 2):
            b += e
        elif ou == (1, 2):
            c += e
        pos[i], pos[i + 1] = right, left
    return a, b, c, m


def d5_d6(max_len=6):
    """D5: per arrangement, each coefficient of F2 is a quadratic in (o01, o02, o12, m).
    D6: the Lean counters are those quantities."""
    H3 = Hecke(3)
    rows = {}
    d6 = True
    pure_lk = True
    n = 0
    for L in range(max_len + 1):
        for w in all_words(L):
            n += 1
            seq, pos = crossings(w)
            o = Counter()
            lk = Counter()
            for cr in seq:
                o[(cr[0], cr[1])] += cr[2]
                lk[cr[3]] += cr[2]
            m = gauss_triple(seq)
            st = (o[(0, 1)], o[(0, 2)], o[(1, 2)], m)
            if lean_counters(w) != st:
                d6 = False
            if pos == (0, 1, 2) and (2 * st[0], 2 * st[1], 2 * st[2]) != (lk[(0, 1)], lk[(0, 2)], lk[(1, 2)]):
                pure_lk = False
            x = H3.ev(w)
            s2 = {g: cf.get(2, 0) for g, cf in x.items() if cf.get(2, 0)}
            a, b, c, _ = st
            rows.setdefault(pos, []).append(([1, a, b, c, a * a, b * b, c * c, a * b, a * c, b * c, m], s2))
    names = ["1", "a", "b", "c", "aa", "bb", "cc", "ab", "ac", "bc", "m"]
    table = {}
    ok = True
    for pos, rs in sorted(rows.items()):
        M = sp.Matrix([r[0] for r in rs])
        for g in sorted({g for r in rs for g in r[1]}):
            f = fit([2 * r[1].get(g, 0) for r in rs], [r[0] for r in rs], names)
            if f is None:
                ok = False
            table[f"arr={pos} g={g}"] = f
    return {"words": n, "D5_quadratic_fit_per_arrangement": ok, "D5_table_of_2F2": table,
            "D6_lean_counters_match": d6, "D6_pure_counters_are_linking_numbers": pure_lk}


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
    R["D5_D6_all_words_length_le_6"] = d5_d6()
    assert R["D5_D6_all_words_length_le_6"]["D5_quadratic_fit_per_arrangement"]
    assert R["D5_D6_all_words_length_le_6"]["D6_lean_counters_match"]
    assert R["D5_D6_all_words_length_le_6"]["D6_pure_counters_are_linking_numbers"]
    out = Path(__file__).with_name("filtration-story-degree2.result.json")
    out.write_text(json.dumps(R, indent=1, sort_keys=True) + "\n")
    print(json.dumps(R, indent=1, sort_keys=True))


if __name__ == "__main__":
    main()
