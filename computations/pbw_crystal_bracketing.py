#!/usr/bin/env python3
# polynomial_q_not_applicable: pure integer combinatorics on Lusztig data; no q enters.
"""
PBW crystal B(∞) on Kostant partitions: Salisbury–Schultze–Tingley
bracketing rule versus Lusztig's piecewise-linear transition maps.

Two independent ways of computing the Kashiwara operator f_i on
i-Lusztig data c ∈ Z_{≥0}^N (N = |Φ⁺|) for a reduced word i of w₀:

  (R) reference — Lusztig / Berenstein–Zelevinsky.  Move i by braid
      moves to a word i' whose first letter is i, transport c with the
      rank-2 transition maps (SST Lemma 2.16 for A₂, Lemma 2.17 for B₂),
      add 1 to the first coordinate (SST Prop. 2.14(i)), transport back.
      These transition maps are the q = 0 shadow of the PBW change of
      basis (Saito 1994, SST Thm 2.12; Kuniba–Okado–Yamada γ = Φ at q = 0).

  (B) bracketing — SST Theorem 4.5 for simply braided words, written in
      the closed forms of SST §5.1 (type A_n, word iA) and §5.3
      (type B_n, word iBC).  One pass over a string of brackets; no
      braid moves at run time.

Validation in __main__ (all exact integers, no floats):

  1. (B) = (R) for every f_i on every Lusztig datum up to a weight box,
     in types A₂, A₃ and B₂, B₃.
  2. The transition maps are consistent around every braid-move cycle
     of the reduced-word graph (two braid paths between the same words
     give the same map), and each rank-2 map is a bijection per weight.
  3. Independent identification with B(∞): for dominant λ the set
     {b : ε*_i(b) ≤ ⟨α_i^∨, λ⟩ ∀i} has dim V(λ) elements (Weyl
     dimension formula) with the right weight multiplicities
     (Kashiwara's B(λ) ⊂ B(∞) ⊗ T_λ embedding).  For A₂ the weight
     multiplicities are cross-checked against the SSYT crystal in
     computations/crystal_basis.py.
  4. Kashiwara–Saito star conditions (SST Prop. 2.2 (i)–(vi)).

References (qou library / uploads):
  - Salisbury, Schultze, Tingley, "Combinatorial descriptions of the
    crystal structure on certain PBW bases", arXiv:1606.01978 (SST).
  - Y. Saito, "PBW basis of quantized universal enveloping algebras",
    Publ. RIMS 30 (1994) — SST Thm 2.12.
  - Y. Saito, "Quantized coordinate rings, PBW-type bases and q-boson
    algebras", arXiv:1411.7824 — uniform proof of KOY's γ = Φ.

@module computations/pbw_crystal_bracketing
"""
from __future__ import annotations

from collections import deque
from functools import lru_cache
from itertools import product
from typing import Iterable, Sequence

# ─────────────────────────────────────────────────────────────────────
# Root data (Bourbaki numbering, 1-indexed letters, 0-indexed arrays)
# cartan[i][j] = <α_i^∨, α_j>
# ─────────────────────────────────────────────────────────────────────


def cartan(cartan_type: str, n: int) -> tuple[tuple[int, ...], ...]:
    A = [[0] * n for _ in range(n)]
    for i in range(n):
        A[i][i] = 2
        if i + 1 < n:
            A[i][i + 1] = A[i + 1][i] = -1
    if cartan_type == "A":
        pass
    elif cartan_type == "B":          # α_n short: <α_n^∨, α_{n-1}> = -2
        if n >= 2:
            A[n - 1][n - 2] = -2
    elif cartan_type == "C":          # α_n long:  <α_{n-1}^∨, α_n> = -2
        if n >= 2:
            A[n - 2][n - 1] = -2
    else:
        raise ValueError(cartan_type)
    return tuple(tuple(r) for r in A)


def root_lengths(cartan_type: str, n: int) -> tuple[int, ...]:
    """(α_i|α_i) normalised so that the short roots have length 1 (B), long 2."""
    if cartan_type == "A":
        return (2,) * n
    if cartan_type == "B":
        return (2,) * (n - 1) + (1,)
    if cartan_type == "C":
        return (1,) * (n - 1) + (2,)
    raise ValueError(cartan_type)


class RootSystem:
    def __init__(self, cartan_type: str, n: int):
        self.type, self.n = cartan_type, n
        self.A = cartan(cartan_type, n)
        self.len2 = root_lengths(cartan_type, n)
        self.simple = tuple(tuple(int(i == j) for j in range(n)) for i in range(n))

    def pair(self, i: int, v: Sequence[int]) -> int:
        """<α_i^∨, v> for v in simple-root coordinates (i 0-indexed)."""
        return sum(self.A[i][j] * v[j] for j in range(self.n))

    def reflect(self, i: int, v: Sequence[int]) -> tuple[int, ...]:
        p = self.pair(i, v)
        return tuple(v[j] - (p if j == i else 0) for j in range(self.n))

    def form(self, u: Sequence[int], v: Sequence[int]) -> int:
        """W-invariant form, (α_i|α_j) = (len2_i/2)·a_ij, times 2 to stay integral."""
        return sum(u[i] * v[j] * self.len2[i] * self.A[i][j]
                   for i in range(self.n) for j in range(self.n))

    def m(self, i: int, j: int) -> int:
        """Order of s_i s_j."""
        return {0: 2, 1: 3, 2: 4, 3: 6}[self.A[i][j] * self.A[j][i]]

    def roots_of_word(self, word: Sequence[int]) -> tuple[tuple[int, ...], ...]:
        """β_k = s_{i1} ⋯ s_{i_{k-1}} α_{ik} (letters 1-indexed)."""
        out = []
        for k, ik in enumerate(word):
            v = self.simple[ik - 1]
            for il in reversed(word[:k]):
                v = self.reflect(il - 1, v)
            out.append(v)
        return tuple(out)

    def is_reduced_long_word(self, word: Sequence[int]) -> bool:
        rs = self.roots_of_word(word)
        return all(min(r) >= 0 for r in rs) and len(set(rs)) == len(rs)


# Simply braided words of SST §5
def word_iA(n: int) -> tuple[int, ...]:
    """w₀ = (s1 s2 ⋯ sn)(s1 ⋯ s_{n-1}) ⋯ (s1 s2) s1."""
    return tuple(j for top in range(n, 0, -1) for j in range(1, top + 1))


def word_iBC(n: int) -> tuple[int, ...]:
    """w₀ = (s1 ⋯ s_{n-1} s_n s_{n-1} ⋯ s1)(s2 ⋯ s_n ⋯ s2) ⋯ (s_{n-1} s_n s_{n-1}) s_n."""
    out: list[int] = []
    for i in range(1, n + 1):
        out += list(range(i, n + 1)) + list(range(n - 1, i - 1, -1))
    return tuple(out)


# ─────────────────────────────────────────────────────────────────────
# (R) Lusztig / Berenstein–Zelevinsky transition maps
# ─────────────────────────────────────────────────────────────────────


def move_A2(a: int, b: int, c: int) -> tuple[int, int, int]:
    """SST Lemma 2.16(ii) in positional form; an involution.

    Word (i,j,i) with roots (α, α+α', α') and data (a,b,c) goes to word
    (j,i,j) with roots (α', α+α', α) and data (b+c-m, m, a+b-m),
    m = min(a, c)."""
    m = min(a, c)
    return (b + c - m, m, a + b - m)


def move_B2_long_first(c1: int, c12: int, c122: int, c2: int) -> tuple[int, int, int, int]:
    """SST Lemma 2.17 (Berenstein–Zelevinsky Thm 3.1).

    Input: data on the word whose roots are (α1, α1+α2, α1+2α2, α2), α1
    long.  Output: data on the other word, positional order
    (α2, α1+2α2, α1+α2, α1)."""
    p1 = min(c1 + c12, c1 + c2, c122 + c2)
    p2 = min(2 * c1 + c12, 2 * c1 + c2, 2 * c122 + c2)
    n1 = c1 + c12 + c122 - p1
    n12 = 2 * p1 - p2
    n122 = p2 - p1
    n2 = c12 + 2 * c122 + c2 - p2
    return (n2, n122, n12, n1)


@lru_cache(maxsize=None)
def _B2_inverse_table(x: int, y: int) -> dict:
    """Inverse of move_B2_long_first on the weight-(x α1 + y α2) slice."""
    inv: dict = {}
    for c1 in range(x + 1):
        for c12 in range(x - c1 + 1):
            c122 = x - c1 - c12
            c2 = y - c12 - 2 * c122
            if c2 < 0:
                continue
            img = move_B2_long_first(c1, c12, c122, c2)
            assert img not in inv, "B2 transition map not injective on a weight slice"
            inv[img] = (c1, c12, c122, c2)
    return inv


def move_B2_short_first(d2: int, d122: int, d12: int, d1: int) -> tuple[int, int, int, int]:
    """Inverse of move_B2_long_first (positional in and out)."""
    x = d1 + d12 + d122
    y = d12 + 2 * d122 + d2
    return _B2_inverse_table(x, y)[(d2, d122, d12, d1)]


class PBWCrystal:
    """B(∞) on i-Lusztig data, reference implementation (R)."""

    def __init__(self, rs: RootSystem, word: Sequence[int]):
        assert rs.is_reduced_long_word(word), word
        self.rs, self.word = rs, tuple(word)
        self.roots = rs.roots_of_word(word)
        self.N = len(word)
        self.root_index = {r: k for k, r in enumerate(self.roots)}
        self._paths: dict[tuple[int, str], list] = {}

    # ---- braid-move geometry -------------------------------------------------
    def braid_neighbours(self, w: tuple[int, ...]):
        """Yield (position, length, new_word)."""
        rs = self.rs
        for k in range(len(w) - 1):
            i, j = w[k], w[k + 1]
            if i == j:
                continue
            m = rs.m(i - 1, j - 1)
            seg = w[k:k + m]
            if len(seg) < m:
                continue
            if all(seg[t] == (i if t % 2 == 0 else j) for t in range(m)):
                new = tuple((j if t % 2 == 0 else i) for t in range(m))
                yield k, m, w[:k] + new + w[k + m:]

    def apply_move(self, w: tuple[int, ...], data: tuple[int, ...], k: int, m: int):
        """Transport Lusztig data across the braid move at position k of word w."""
        d = list(data)
        if m == 2:
            d[k], d[k + 1] = d[k + 1], d[k]
        elif m == 3:
            d[k:k + 3] = move_A2(*d[k:k + 3])
        elif m == 4:
            roots = self.rs.roots_of_word(w)[k:k + 4]
            long_first = self.rs.form(roots[0], roots[0]) > self.rs.form(roots[3], roots[3])
            d[k:k + 4] = (move_B2_long_first if long_first else move_B2_short_first)(*d[k:k + 4])
        else:
            raise NotImplementedError("G2 braid moves")
        return tuple(d)

    def path_to(self, i: int, where: str):
        """Shortest braid path from self.word to a word starting ('first') or
        ending ('last') with letter i.  Returns [(word_before, k, m), ...]."""
        key = (i, where)
        if key in self._paths:
            return self._paths[key]
        start = self.word
        # β_N = -w0 α_{i_N}: the word must END in the letter i* = -w0(i)
        istar = (self.rs.n + 1 - i) if self.rs.type == "A" else i
        goal = (lambda w: w[0] == i) if where == "first" else (lambda w: w[-1] == istar)
        prev = {start: None}
        dq = deque([start])
        end = None
        while dq:
            w = dq.popleft()
            if goal(w):
                end = w
                break
            for k, m, nw in self.braid_neighbours(w):
                if nw not in prev:
                    prev[nw] = (w, k, m)
                    dq.append(nw)
        assert end is not None
        path = []
        w = end
        while prev[w] is not None:
            pw, k, m = prev[w]
            path.append((pw, k, m))
            w = pw
        path.reverse()
        self._paths[key] = path
        return path

    def transport(self, data, path):
        for w, k, m in path:
            data = self.apply_move(w, data, k, m)
        return data

    def transport_back(self, data, path):
        for w, k, m in reversed(path):
            # the move from w' back to w is the same braid relation read the other way
            nw = None
            for kk, mm, cand in self.braid_neighbours(w):
                if kk == k and mm == m:
                    nw = cand
                    break
            assert nw is not None
            data = self.apply_move(nw, data, k, m)
        return data

    # ---- crystal operators ----------------------------------------------------
    def f(self, i: int, c: tuple[int, ...]) -> tuple[int, ...]:
        path = self.path_to(i, "first")
        d = list(self.transport(c, path))
        d[0] += 1
        return self.transport_back(tuple(d), path)

    def e(self, i: int, c: tuple[int, ...]):
        path = self.path_to(i, "first")
        d = list(self.transport(c, path))
        if d[0] == 0:
            return None
        d[0] -= 1
        return self.transport_back(tuple(d), path)

    def eps(self, i: int, c) -> int:
        return self.transport(c, self.path_to(i, "first"))[0]

    def fstar(self, i: int, c):
        path = self.path_to(i, "last")
        d = list(self.transport(c, path))
        d[-1] += 1
        return self.transport_back(tuple(d), path)

    def estar(self, i: int, c):
        path = self.path_to(i, "last")
        d = list(self.transport(c, path))
        if d[-1] == 0:
            return None
        d[-1] -= 1
        return self.transport_back(tuple(d), path)

    def eps_star(self, i: int, c) -> int:
        return self.transport(c, self.path_to(i, "last"))[-1]

    def wt(self, c) -> tuple[int, ...]:
        """-wt(b) in simple-root coordinates (a nonnegative vector)."""
        n = self.rs.n
        return tuple(sum(c[k] * self.roots[k][j] for k in range(self.N)) for j in range(n))

    def phi(self, i: int, c) -> int:
        return self.eps(i, c) - self.rs.pair(i - 1, self.wt(c))  # φ = ε + <h_i, wt>, wt = -wt(c)

    # ---- enumeration ------------------------------------------------------------
    def data_of_weight(self, beta: Sequence[int]) -> list[tuple[int, ...]]:
        """All Kostant partitions of beta (as i-Lusztig data)."""
        roots = self.roots
        out: list[tuple[int, ...]] = []

        def rec(k, rem, acc):
            if k == self.N:
                if all(x == 0 for x in rem):
                    out.append(tuple(acc))
                return
            r = roots[k]
            cmax = min((rem[j] // r[j]) for j in range(len(r)) if r[j] > 0)
            for c in range(cmax + 1):
                rec(k + 1, tuple(rem[j] - c * r[j] for j in range(len(r))), acc + [c])

        rec(0, tuple(beta), [])
        return out

    def data_in_box(self, box: Sequence[int]) -> Iterable[tuple[int, ...]]:
        for beta in product(*(range(b + 1) for b in box)):
            yield from self.data_of_weight(beta)


# ─────────────────────────────────────────────────────────────────────
# (B) SST bracketing rule, closed forms of §5.1 and §5.3
# ─────────────────────────────────────────────────────────────────────


def _first_uncanceled_open(groups):
    """groups: list of (sign, count, tag); sign '(' or ')'.  Cancel '()'
    pairs (an '(' with a later ')') and return the tag of the leftmost
    uncanceled '(' or None."""
    # Scan right-to-left: a ')' waits for an '(' to its left.
    pending_close = 0
    leftmost_tag = None
    for sign, cnt, tag in reversed(groups):
        if cnt == 0:
            continue
        if sign == ")":
            pending_close += cnt
        else:
            used = min(cnt, pending_close)
            pending_close -= used
            if cnt - used > 0:
                leftmost_tag = tag    # keep overwriting: we want the leftmost
    return leftmost_tag


class BracketingA:
    """SST §5.1: type A_n, word iA, roots α_{a,b} = α_a + ⋯ + α_b."""

    def __init__(self, n: int):
        self.n = n
        self.rs = RootSystem("A", n)
        self.word = word_iA(n)
        roots = self.rs.roots_of_word(self.word)
        self.idx = {}
        for k, r in enumerate(roots):
            a = r.index(1) + 1
            b = n - list(reversed(r)).index(1)
            self.idx[(a, b)] = k

    def f(self, i: int, c: tuple[int, ...]) -> tuple[int, ...]:
        I = self.idx
        groups = []
        for k in range(1, i):
            groups.append((")", c[I[(k, i)]], None))
            groups.append(("(", c[I[(k, i - 1)]], k))
        groups.append((")", c[I[(i, i)]], None))
        k = _first_uncanceled_open(groups)
        d = list(c)
        if k is None:
            d[I[(i, i)]] += 1
        else:                       # SST Lemma 4.19 on {α_{k,i-1}, α_{k,i}, α_i}
            d[I[(k, i - 1)]] -= 1
            d[I[(k, i)]] += 1
        return tuple(d)


class BracketingB:
    """SST §5.3: type B_n (α_n short), word iBC.

    β_{a,b} = α_a + ⋯ + α_b (1 ≤ a ≤ b ≤ n);
    γ_{a,b} = α_a + ⋯ + α_{b-1} + 2(α_b + ⋯ + α_n) (1 ≤ a < b ≤ n).
    We also write γ_{a,n+1} := β_{a,n}."""

    def __init__(self, n: int):
        self.n = n
        self.rs = RootSystem("B", n)
        self.word = word_iBC(n)
        roots = self.rs.roots_of_word(self.word)
        self.idx = {}
        for k, r in enumerate(roots):
            self.idx[self._name(r)] = k

    def _name(self, r):
        n = self.n
        a = next(j for j in range(n) if r[j]) + 1
        if 2 in r:
            b = r.index(2) + 1
            return ("g", a, b)
        b = max(j for j in range(n) if r[j]) + 1
        return ("b", a, b)

    def _g(self, a, b):
        return ("b", a, self.n) if b == self.n + 1 else ("g", a, b)

    def f(self, i: int, c: tuple[int, ...]) -> tuple[int, ...]:
        n, I = self.n, self.idx
        d = list(c)
        groups = []
        if i < n:
            for k in range(1, i):
                groups.append((")", c[I[("b", k, i)]], None))
                groups.append(("(", c[I[("b", k, i - 1)]], ("b", k)))
                groups.append((")", c[I[("g", k, i)]], None))
                groups.append(("(", c[I[self._g(k, i + 1)]], ("g", k)))
            groups.append((")", c[I[("b", i, i)]], None))
            tag = _first_uncanceled_open(groups)
            if tag is None:
                d[I[("b", i, i)]] += 1
            elif tag[0] == "b":      # A₂ subsystem {β_{k,i-1}, β_{k,i}, α_i}
                k = tag[1]
                d[I[("b", k, i - 1)]] -= 1
                d[I[("b", k, i)]] += 1
            else:                    # A₂ subsystem {γ_{k,i+1}, γ_{k,i}, α_i}
                k = tag[1]
                d[I[self._g(k, i + 1)]] -= 1
                d[I[("g", k, i)]] += 1
            return tuple(d)
        # i = n: B₂ subsystems {β_{k,n-1} (long), β_{k,n}, γ_{k,n}, α_n}, SST Lemma 4.20
        for k in range(1, n):
            groups.append((")", c[I[("b", k, n)]], None))
            groups.append(("(", 2 * c[I[("b", k, n - 1)]], ("L", k)))
            groups.append((")", 2 * c[I[("g", k, n)]], None))
            groups.append(("(", c[I[("b", k, n)]], ("M", k)))
        groups.append((")", c[I[("b", n, n)]], None))
        tag = _first_uncanceled_open(groups)
        if tag is None:
            d[I[("b", n, n)]] += 1
        elif tag[0] == "L":
            k = tag[1]
            d[I[("b", k, n - 1)]] -= 1
            d[I[("b", k, n)]] += 1
        else:
            k = tag[1]
            d[I[("b", k, n)]] -= 1
            d[I[("g", k, n)]] += 1
        return tuple(d)


# ─────────────────────────────────────────────────────────────────────
# Validation
# ─────────────────────────────────────────────────────────────────────


def weyl_dimension(rs: RootSystem, lam: Sequence[int]) -> int:
    """dim V(λ) = Π_{β>0} (λ+ρ, β^∨)/(ρ, β^∨), λ in fundamental-weight coords."""
    from fractions import Fraction
    # positive roots from the longest word
    w0 = {"A": word_iA, "B": word_iBC, "C": word_iBC}[rs.type](rs.n)
    pos = rs.roots_of_word(w0)
    num = Fraction(1)
    for beta in pos:
        # (μ, β^∨) = Σ_j μ_j (ω_j, β^∨) with β^∨ = Σ_i β_i (len2_i/len2_β) α_i^∨
        lb = rs.form(beta, beta)
        coeffs = [Fraction(beta[i] * rs.len2[i] * 2, lb) for i in range(rs.n)]
        top = sum(coeffs[i] * (lam[i] + 1) for i in range(rs.n))
        bot = sum(coeffs[i] for i in range(rs.n))
        num *= top / bot
    assert num.denominator == 1
    return int(num)


def check_bracketing(cr: PBWCrystal, br, box) -> int:
    n_checked = 0
    for c in cr.data_in_box(box):
        for i in range(1, cr.rs.n + 1):
            fb = br.f(i, c)
            fr = cr.f(i, c)
            assert fb == fr, (i, c, fb, fr)
            n_checked += 1
    return n_checked


def check_cycle_consistency(cr: PBWCrystal, box, max_words: int = 64) -> int:
    """Every braid path between two reduced words gives the same map."""
    rs = cr.rs
    # BFS over the reduced-word graph, recording a canonical path
    start = cr.word
    paths = {start: []}
    dq = deque([start])
    while dq and len(paths) < max_words:
        w = dq.popleft()
        for k, m, nw in cr.braid_neighbours(w):
            if nw not in paths:
                paths[nw] = paths[w] + [(w, k, m)]
                dq.append(nw)
    samples = list(cr.data_in_box(box))
    n = 0
    for w, p in paths.items():
        for k, m, nw in cr.braid_neighbours(w):
            if nw not in paths:
                continue
            for c in samples:
                via_edge = cr.apply_move(w, cr.transport(c, p), k, m)
                direct = cr.transport(c, paths[nw])
                assert via_edge == direct, (w, nw, c)
                n += 1
    return n


def check_star_conditions(cr: PBWCrystal, box) -> int:
    """SST Prop. 2.2 (Kashiwara–Saito): characterises B(∞)."""
    rs = cr.rs
    n = 0
    for b in cr.data_in_box(box):
        wtb = cr.wt(b)
        for i in range(1, rs.n + 1):
            for j in range(1, rs.n + 1):
                if i != j:
                    assert cr.fstar(i, cr.f(j, b)) == cr.f(j, cr.fstar(i, b))
            s = cr.eps(i, b) + cr.eps_star(i, b) - rs.pair(i - 1, wtb)
            assert s >= 0
            if s == 0:
                assert cr.f(i, b) == cr.fstar(i, b)
            if s >= 1:
                assert cr.eps_star(i, cr.f(i, b)) == cr.eps_star(i, b)
                assert cr.eps(i, cr.fstar(i, b)) == cr.eps(i, b)
            if s >= 2:
                assert cr.f(i, cr.fstar(i, b)) == cr.fstar(i, cr.f(i, b))
            n += 1
    return n


def highest_weight_crystal_from_infinity(cr: PBWCrystal, lam: Sequence[int]) -> dict:
    """B(λ) ≅ {b ∈ B(∞) : ε*_i(b) ≤ λ_i}; returns weight multiplicities
    keyed by -wt(b) (simple-root coordinates)."""
    rs = cr.rs
    # B(λ) has depth at most λ - w0 λ; enumerate by BFS with f_i from the top
    top = tuple([0] * cr.N)
    seen = {top}
    dq = deque([top])
    while dq:
        b = dq.popleft()
        for i in range(1, rs.n + 1):
            fb = cr.f(i, b)
            if fb in seen:
                continue
            if all(cr.eps_star(j, fb) <= lam[j - 1] for j in range(1, rs.n + 1)):
                seen.add(fb)
                dq.append(fb)
    mult: dict = {}
    for b in seen:
        w = cr.wt(b)
        mult[w] = mult.get(w, 0) + 1
    return mult


def _timing(cr: PBWCrystal, br, box) -> dict:
    import time
    data = list(cr.data_in_box(box))
    ops = [(i, c) for c in data for i in range(1, cr.rs.n + 1)]
    t0 = time.perf_counter_ns()
    for i, c in ops:
        br.f(i, c)
    t1 = time.perf_counter_ns()
    for i, c in ops:
        cr.f(i, c)
    t2 = time.perf_counter_ns()
    # integer nanoseconds; speedup as an integer ratio ×10 (wall clock, indicative only)
    return {"n_ops": len(ops), "bracketing_ns": t1 - t0, "reference_ns": t2 - t1,
            "speedup_x10": (10 * (t2 - t1)) // max(t1 - t0, 1)}


def run_all(verbose: bool = True) -> dict:
    report: dict = {}

    def log(*a):
        if verbose:
            print(*a)

    cases = [("A", 2, (8, 8)), ("A", 3, (4, 5, 4)), ("A", 4, (2, 3, 3, 2)),
             ("B", 2, (8, 12)), ("B", 3, (3, 5, 6)), ("B", 4, (1, 2, 3, 4))]
    for t, n, box in cases:
        rs = RootSystem(t, n)
        br = BracketingA(n) if t == "A" else BracketingB(n)
        cr = PBWCrystal(rs, br.word)
        key = f"{t}{n}"
        r = {"word": list(br.word), "box": list(box)}
        r["bracketing_equals_reference"] = check_bracketing(cr, br, box)
        small = tuple(min(b, 2) for b in box)
        r["cycle_consistency_checks"] = check_cycle_consistency(cr, small)
        r["star_condition_checks"] = check_star_conditions(cr, small)
        dims = {}
        for lam in product(range(3), repeat=n):
            if sum(lam) == 0 or sum(lam) > 3:
                continue
            mult = highest_weight_crystal_from_infinity(cr, lam)
            got = sum(mult.values())
            want = weyl_dimension(rs, lam)
            assert got == want, (key, lam, got, want)
            dims[str(lam)] = got
        r["weyl_dimension_matches"] = dims
        r["timing"] = _timing(cr, br, box)
        report[key] = r
        log(f"{key}: word={br.word}  bracketing=reference on "
            f"{r['bracketing_equals_reference']} (i,c) pairs; "
            f"cycles {r['cycle_consistency_checks']}; star {r['star_condition_checks']}; "
            f"B(λ) sizes {dims}; speedup ×{r['timing']['speedup_x10'] // 10}")

    # A₂ weight multiplicities against the repo's SSYT crystal
    try:
        import crystal_basis as cb  # type: ignore
        rs = RootSystem("A", 2)
        cr = PBWCrystal(rs, word_iA(2))
        agree = {}
        for lam in [(1, 0), (0, 1), (1, 1), (2, 0), (2, 1), (3, 0), (2, 2)]:
            shape = tuple(x for x in (lam[0] + lam[1], lam[1]) if x > 0)
            mult_pbw = highest_weight_crystal_from_infinity(cr, lam)
            # SSYT weight (x1,x2,x3) ↦ depth below the top in simple-root coords
            mult_ssyt: dict = {}
            crystal = cb.crystal_B(shape, 3)
            for T in crystal:
                content = [0, 0, 0]
                for row in T.rows:
                    for x in row:
                        content[x - 1] += 1
                lam1 = lam[0] + lam[1]
                # λ - wt = d1 α1 + d2 α2 with d1 = λ_1 - x1, d2 = λ_1 + λ_2 - x1 - x2
                d1 = lam1 - content[0]
                d2 = lam1 + lam[1] - content[0] - content[1]
                mult_ssyt[(d1, d2)] = mult_ssyt.get((d1, d2), 0) + 1
            assert mult_pbw == mult_ssyt, (lam, mult_pbw, mult_ssyt)
            agree[str(lam)] = sum(mult_pbw.values())
        report["A2_vs_crystal_basis_SSYT"] = agree
        log(f"A2 PBW B(λ) weight multiplicities = SSYT crystal_basis.py for {agree}")
    except ImportError as exc:  # pragma: no cover
        report["A2_vs_crystal_basis_SSYT"] = f"skipped: {exc}"
    return report


if __name__ == "__main__":
    import json
    import sys
    from pathlib import Path
    sys.setrecursionlimit(10000)
    rep = run_all()
    if "--witness" in sys.argv:
        for r in rep.values():
            if isinstance(r, dict):
                r.pop("timing", None)      # wall clock is not part of the witness
        out = Path(__file__).resolve().parent / "pbw-crystal-bracketing.witness.json"
        out.write_text(json.dumps({
            "module": "computations/pbw_crystal_bracketing.py",
            "claim_nodes": ["arxiv-1606.01978v2#theorem:4.5", "arxiv-1606.01978v2#lemma:2.16",
                            "arxiv-1606.01978v2#lemma:2.17", "arxiv-1606.01978v2#lemma:4.19",
                            "arxiv-1606.01978v2#lemma:4.20"],
            "arithmetic": "exact integers",
            "q0Anchor": "independent",
            "q0AnchorReason": "integer combinatorics on Lusztig data of B(inf); no q enters",
            "results": rep}, indent=1, ensure_ascii=False) + "\n")
        print("wrote", out)
