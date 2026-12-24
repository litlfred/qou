#!/usr/bin/env python3
# polynomial_q_not_applicable: exact integer arithmetic in the Hecke algebra over Z[h]
# (h = q - q^-1) and combinatorics of braid words; T6 is an exact rational bracket.
"""EXPLORATORY probe for the filtration story (owner, 2026-12-17). Preregistered in
PREREGISTRATION.md (same directory). Exact: Python integers and Fractions only. No float64,
no multiprecision context.

Companion Lean: QOU/BraidsAndKnots/HeckeAugmentationFiltrationBorromean.lean,
QOU/BraidsAndKnots/HeckeWordTransferAllLengths.lean.
"""
from __future__ import annotations

import itertools
import json
from collections import Counter
from pathlib import Path

from fractions import Fraction
from math import isqrt
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)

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


# Ocneanu trace on H_3 as polynomial in (h, z): dict (eh, ez) -> int
def trace3(x):
    H = Hecke(3)
    out = Counter()
    for w, c in x.items():
        ell = H.length(w)
        for e, v in c.items():
            if ell == 0:
                out[(e, 0)] += v
            elif ell == 1:
                out[(e, 1)] += v
            elif ell == 2:
                out[(e, 2)] += v
            else:  # tr(T0 T1 T0) = z + h z^2
                out[(e, 1)] += v
                out[(e + 1, 2)] += v
    return {k: v for k, v in out.items() if v}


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


def main():
    R = {}
    H3 = Hecke(3)
    A, B, AB, BA = (1, 0, 2), (0, 2, 1), (1, 2, 0), (2, 0, 1)

    # ---- T1, T2
    bor = (1, -2) * 3
    x = H3.ev(bor)
    R["T1_beta_coefficients"] = {str(k): v for k, v in x.items()}
    d = H3.sub1(x)
    R["T1_valuation"] = val(d)
    R["T1_symbol_deg2"] = {str(k): v for k, v in symbol(d, 2).items()}
    assert val(d) == 2 and symbol(d, 2) == {AB: 1, BA: -1}
    t = trace3(x)
    R["T2_trace"] = {str(k): v for k, v in t.items()}
    assert t == {(0, 0): 1, (4, 2): 1, (5, 1): -1, (4, 0): -1}  # 1 + h^4 (z^2 - h z - 1)

    # ---- T3, T4, T7 census
    census = {}
    t7_ok = True
    genus_first = {}
    for L in range(0, 9):
        cnt = Counter()
        for w in words(L):
            seq, pos = crossings(w)
            pure = pos == (0, 1, 2)
            if L <= 6:
                comp, k = {}, 0
                for i in range(3):
                    j = i
                    if i in comp:
                        continue
                    while j not in comp:
                        comp[j] = k
                        j = pos[j]
                    k += 1
                mu = k
                cedges = {(comp[c[3][0]], comp[c[3][1]]) for c in seq
                          if comp[c[3][0]] != comp[c[3][1]]}
                b0x = b0(mu, cedges)
                b0s = 3 - len({abs(a) for a in w})
                twog = 2 * b0s + L - 3 - mu
                cnt[f"all mu={mu} b0cross={b0x} 2g={twog}"] += 1
                if twog >= 2:
                    key = "pure-connected" if (pure and b0x == 1) else ("pure" if pure else "all")
                    for kk in {key, "all"} | ({"pure"} if pure else set()):
                        genus_first.setdefault(kk, L)
            if pure:
                lk = Counter()
                for c in seq:
                    lk[c[3]] += c[2]
                assert all(v % 2 == 0 for v in lk.values())
                if L <= 6:
                    b0l = b0(3, [p for p, v in lk.items() if v])
                    cnt[f"pure b0cross={b0x} b0link={b0l} 2g={twog}"] += 1
                d = H3.sub1(H3.ev(w))
                s1 = symbol(d, 1)
                expect = {}
                for (u, v), c in lk.items():
                    if c:
                        tr = {(0, 1): A, (1, 2): B, (0, 2): (2, 1, 0)}[(u, v)]
                        expect[tr] = c // 2
                if s1 != expect:
                    t7_ok = False
        if L <= 6:
            census[L] = dict(sorted(cnt.items()))
    R["T3_T4_census"] = census
    R["T4_first_length_with_canonical_genus_ge_1"] = genus_first
    R["T7_degree1_symbol_is_linking_numbers_L_le_8"] = t7_ok
    assert t7_ok

    # ---- T8 zero-linking pure words up to L = 10
    t8 = Counter()
    for L in (6, 8, 10):
        for w in words(L):
            seq, pos = crossings(w)
            if pos != (0, 1, 2):
                continue
            lk = Counter()
            for c in seq:
                lk[c[3]] += c[2]
            if any(lk.values()):
                continue
            x = H3.ev(w)
            d = H3.sub1(x)
            m = gauss_triple(seq)
            if not d:
                assert m == 0
                t8[f"L={L} trivial"] += 1
                continue
            s2 = symbol(d, 2)
            assert val(d) == 2 and s2 == {AB: m, BA: -m}, (w, s2, m)
            t = trace3(x)
            t.pop((0, 0))
            assert min(e for e, _ in t) == 4
            lead = {k: v for k, v in t.items() if k[0] == 4}
            assert lead == {(4, 2): m * m, (4, 0): -m * m}, (w, lead)
            t8[f"L={L} m={m}"] += 1
    R["T8_zero_linking_pure_words"] = dict(sorted(t8.items()))

    # ---- T5 four-strand Brunnian braid [[s1^2, s2^2], s3^2]
    H4 = Hecke(4)
    inv = lambda w: tuple(-a for a in reversed(w))
    comm = lambda u, v: u + v + inv(u) + inv(v)
    b4 = comm(comm((1, 1), (2, 2)), (3, 3))
    d4 = H4.sub1(H4.ev(b4))
    R["T5_four_strand_brunnian_length"] = len(b4)
    R["T5_valuation"] = val(d4)
    R["T5_symbol_deg3_support_size"] = len(symbol(d4, 3))
    R["T5_symbol_deg3"] = {str(k): v for k, v in symbol(d4, 3).items()}
    # strand deletions are trivial (Brunnian check in H_3 via faithful Hecke rep of B_3)
    def delete(word, k, n=4):
        pos = list(range(n)); out = []
        for a in word:
            i = abs(a) - 1
            u, v = pos[i], pos[i + 1]
            if k not in (u, v):
                rest = [p for p in pos if p != k]
                out.append((rest.index(u) + 1) * (1 if a > 0 else -1))
            pos[i], pos[i + 1] = v, u
        return tuple(out)
    R["T5_all_strand_deletions_trivial"] = all(not H3.sub1(H3.ev(delete(b4, k))) for k in range(4))
    assert R["T5_all_strand_deletions_trivial"]

    # ---- T6 q-dependent backgrounds (50 digits)
    # Exact rational bracket (no floating point, no multiprecision context). q is pinned by the
    # MUON (CODATA 2022 m_mu/m_e), independently of the proton, so the comparison is not
    # circular. Vol(4_1) = 2.02988321281930725... enters through a rational bracket of width
    # 1e-13; the square root is bracketed with integer square roots at 40 digits.
    ratio = Fraction(_codata_value("proton-electron mass ratio"))
    mu_exp = Fraction("206.7682827")
    S = 10 ** 40

    def t6(vol, up):
        x = vol / mu_exp
        r = isqrt(x.numerator * S * S // x.denominator) + (1 if up else 0)
        hb = Fraction(r, S)
        qm = 1 / (1 - hb)
        hh = qm - 1 / qm
        mu_ = vol / hb ** 2
        csign = (qm + 1 / qm) * (qm ** 2 + 1 + qm ** -2) / qm ** 3
        fbor = (1 - hh ** 4 * (3 + hh ** 2) / (4 + hh ** 2)) * csign
        return qm, mu_, csign, fbor

    def ppm(v):
        x = (v - ratio) / ratio * 10 ** 6
        n = x.numerator * 10 ** 4 // x.denominator  # floor to 4 decimals
        return f"{'-' if n < 0 else ''}{abs(n) // 10 ** 4}.{abs(n) % 10 ** 4:04d}"

    t6_out = {}
    for name, vol, up in (("lower", Fraction("2.0298832128193"), False),
                          ("upper", Fraction("2.0298832128194"), True)):
        qm, mu_, csign, fbor = t6(vol, up)
        t6_out[name] = {
            "constant -12 (= -2 F_Bor(1))": ppm(2 * mu_ * fbor - 12),
            "-2 c_sign(q)": ppm(2 * mu_ * fbor - 2 * csign),
            "-2 F_Bor(q)": ppm(2 * mu_ * fbor - 2 * fbor),
            "Moebius cumulant coefficient -2*1": ppm(2 * mu_ * fbor - 2),
            "-2*5 (unsigned Moebius weights 3+2)": ppm(2 * mu_ * fbor - 10),
            "-2*14 (proper sublinks at four components, for scale)": ppm(2 * mu_ * fbor - 28),
        }
    R["T6_ppm_vs_CODATA2022_mp_over_me_at_Vol_bracket_ends"] = t6_out
    for k in t6_out["lower"]:
        lo, hi = Fraction(t6_out["lower"][k]), Fraction(t6_out["upper"][k])
        assert abs(lo - hi) < Fraction(1, 100)
        assert (abs(lo) < 1) == k.startswith("constant")
        assert k.startswith("constant") or abs(lo) > 100

    # ---- T9 TL_5 wall-crossing filtration
    def matchings(pts):
        if not pts:
            yield ()
            return
        a = pts[0]
        for k in range(1, len(pts), 2):
            b = pts[k]
            for m1 in matchings(pts[1:k]):
                for m2 in matchings(pts[k + 1:]):
                    yield ((a, b),) + m1 + m2
    n = 5
    # boundary points clockwise: top 0..4 (left to right), bottom 4..0 -> ('t',i), ('b',i)
    pts = [("t", i) for i in range(n)] + [("b", i) for i in reversed(range(n))]
    diagrams = [frozenset(frozenset(p) for p in m) for m in matchings(pts)]
    side = lambda p: 0 if p[1] < 2 else 1

    def wall(dg):
        return sum(1 for arc in dg if len({side(p) for p in arc}) == 2)

    def compose(d1, d2):
        """d1 on top of d2; returns (diagram, loops)."""
        adj = {}
        for arc in d1:
            a, b = tuple(arc)
            adj.setdefault(("1",) + a, []).append(("1",) + b)
            adj.setdefault(("1",) + b, []).append(("1",) + a)
        for arc in d2:
            a, b = tuple(arc)
            adj.setdefault(("2",) + a, []).append(("2",) + b)
            adj.setdefault(("2",) + b, []).append(("2",) + a)
        for i in range(n):
            adj[("1", "b", i)].append(("2", "t", i))
            adj[("2", "t", i)].append(("1", "b", i))
        ends = [("1", "t", i) for i in range(n)] + [("2", "b", i) for i in range(n)]
        seen, arcs = set(), []
        for s in ends:
            if s in seen:
                continue
            prev, cur = None, s
            seen.add(s)
            while True:
                nxt = [x for x in adj[cur] if x != prev]
                if cur != s and cur in ends:
                    break
                prev, cur = cur, nxt[0]
                seen.add(cur)
            arcs.append(frozenset({(s[1], s[2]), (cur[1], cur[2])}))
        return frozenset(arcs)
    levels = Counter(wall(dg) for dg in diagrams)
    sub = all(wall(compose(a, b)) <= wall(a) + wall(b) for a in diagrams for b in diagrams)
    R["T9_TL5_diagrams"] = len(diagrams)
    R["T9_wall_crossing_level_counts"] = dict(sorted(levels.items()))
    R["T9_subadditive_under_product"] = sub
    lvl0 = [dg for dg in diagrams if wall(dg) == 0]
    R["T9_level0_closed_under_product"] = all(wall(compose(a, b)) == 0 for a in lvl0 for b in lvl0)
    thr = lambda dg: sum(1 for arc in dg if len({p[0] for p in arc}) == 2)
    R["T9_joint_counts_(wall,through)"] = {str(k): v for k, v in sorted(Counter((wall(dg), thr(dg)) for dg in diagrams).items())}
    assert len(diagrams) == 42 and levels[0] == 10 and sub and all(k % 2 == 0 for k in levels)

    out = Path(__file__).with_name("filtration-story.result.json")
    out.write_text(json.dumps(R, indent=1, sort_keys=True) + "\n")
    print(json.dumps(R, indent=1, sort_keys=True))


if __name__ == "__main__":
    main()
