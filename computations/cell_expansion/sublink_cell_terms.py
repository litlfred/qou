#!/usr/bin/env python3
# polynomial_q_not_applicable: exact Laurent polynomials in the Kauffman variable A (sympy); no numerics.
"""Cell factors of a link observable over the lattice of sublinks.

The observable is the writhe-normalised Kauffman bracket f(L) = (-A^3)^(-w) <L>, with
<unknot> = d = -A^2 - A^-2 and f(empty) = 1. It is multiplicative under split union, so
its cell factors psi(S) = prod_{T ⊆ S} f(L_T)^{(-1)^{|S \\ T|}} (the multiplicative form
of `QOU/Core/CellExpansion.lean`, read in the unit group of Q(A)) are 1 on every
sublink that splits into two unlinked parts, and

    f(L) = prod over non-split sublinks S of psi(S).

So the cell factors of a word list exactly which groups of components interact, and how
much: one factor per knot, one per linked pair, one per irreducibly linked triple
(Borromean), and nothing else. Exact in Q(A); no logarithm is taken.

Words (ruled, see MEMORY / owner rulings): e = Hopf, mu = T(2,4), tau = s1^6 s2^-1,
proton = Borromean (s1 s2^-1)^3.
"""
from __future__ import annotations

import json
import sys
from itertools import product
from pathlib import Path

import sympy as sp

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
from mobius_cells import CellExpansion, subsets  # noqa: E402

A = sp.symbols("A")
D = -A**2 - A**-2

WORDS = {
    "electron (Hopf)": (2, [(1, 1), (1, 1)]),
    "muon T(2,4)": (2, [(1, 1)] * 4),
    "tau s1^6 s2^-1": (3, [(1, 1)] * 6 + [(2, -1)]),
    "proton (Borromean)": (3, [(1, 1), (2, -1)] * 3),
}


def components(n, word):
    perm = list(range(n))  # position -> strand
    for i, _s in word:
        perm[i - 1], perm[i] = perm[i], perm[i - 1]
    # closure: strand at final position p continues as strand starting at p
    nxt = {perm[p]: p for p in range(n)}
    seen, comps = set(), []
    for s in range(n):
        if s in seen:
            continue
        c, x = [], s
        while x not in seen:
            seen.add(x)
            c.append(x)
            x = nxt[x]
        comps.append(frozenset(c))
    return comps


def restrict(n, word, keep_strands):
    """Braid word on the kept strands only (crossings with a removed strand vanish)."""
    pos = list(range(n))  # position -> strand
    out = []
    for i, s in word:
        a, b = pos[i - 1], pos[i]
        if a in keep_strands and b in keep_strands:
            k = sum(1 for p in range(i - 1) if pos[p] in keep_strands)
            out.append((k + 1, s))
        pos[i - 1], pos[i] = b, a
    return len(keep_strands), out


def bracket(n, word):
    """Kauffman bracket of the braid closure, <O> = d, by the state sum."""
    if n == 0:
        return sp.Integer(1)
    m = len(word)
    seg = lambda p, t: p * (m + 1) + t  # noqa: E731
    total = sp.Integer(0)
    for choice in product((0, 1), repeat=m):
        parent = list(range(n * (m + 1)))

        def find(x):
            while parent[x] != x:
                parent[x] = parent[parent[x]]
                x = parent[x]
            return x

        def union(x, y):
            parent[find(x)] = find(y)

        w = sp.Integer(1)
        for t, ((i, s), c) in enumerate(zip(word, choice)):
            for p in range(n):
                if p not in (i - 1, i):
                    union(seg(p, t), seg(p, t + 1))
            a, b, cc, dd = seg(i - 1, t), seg(i, t), seg(i - 1, t + 1), seg(i, t + 1)
            if c == 0:   # identity smoothing: weight A for s=+1, A^-1 for s=-1
                union(a, cc); union(b, dd)
                w *= A if s > 0 else A**-1
            else:        # cup-cap smoothing: weight A^-1 for s=+1, A for s=-1
                union(a, b); union(cc, dd)
                w *= A**-1 if s > 0 else A
        for p in range(n):
            union(seg(p, m), seg(p, 0))
        loops = len({find(x) for x in range(n * (m + 1))})
        total += w * D**loops
    return sp.expand(total)


def f_link(n, word):
    wr = sum(s for _i, s in word)
    return sp.simplify(sp.expand((-A**3) ** (-wr) * bracket(n, word)))


def main() -> int:
    lines, out = [], {}
    for name, (n, word) in WORDS.items():
        comps = components(n, word)
        idx = list(range(len(comps)))

        def O(S, n=n, word=word, comps=comps):
            keep = frozenset().union(*[comps[i] for i in S]) if S else frozenset()
            if not keep:
                return sp.Integer(1)
            kn, kw = restrict(n, word, keep)
            return f_link(kn, kw)

        ce = CellExpansion(O, zero=sp.Integer(0))
        lines.append(f"### {name}: {len(comps)} component(s), f = {sp.factor(ce.O(frozenset(idx)))}")
        rec = {}
        prod_all = sp.Integer(1)
        for S in subsets(idx):
            if not S:
                continue
            psi = sp.factor(sp.simplify(ce.psi(S)))
            prod_all *= psi
            label = "{" + ",".join(str(i) for i in sorted(S)) + "}"
            rec[label] = str(psi)
            lines.append(f"- cell {label}: psi = {psi}")
        ok = sp.simplify(prod_all - ce.O(frozenset(idx))) == 0
        lines.append(f"- product of all cell factors equals f(L): {ok}")
        out[name] = {"components": [sorted(c) for c in comps], "cells": rec, "exhaustive": ok}
    (_HERE / "sublink_cell_terms.out.md").write_text("\n".join(lines) + "\n")
    (_HERE / "sublink_cell_terms.out.json").write_text(json.dumps(out, indent=1))
    print("\n".join(lines))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
