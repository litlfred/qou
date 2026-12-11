#!/usr/bin/env python3
# polynomial_q_not_applicable: pure lattice combinatorics (no q).
"""FCC cluster shapes up to the point group O_h and translation.

FCC sites are integer points with even coordinate sum; nearest neighbours are at squared
distance 2. Shapes of labelled clusters also carry the proton/neutron labels.
"""
from __future__ import annotations

from itertools import permutations, product

NN2 = 2


def d2(a, b) -> int:
    return sum((x - y) ** 2 for x, y in zip(a, b))


def adj(a, b) -> bool:
    return d2(a, b) == NN2


OH = [(p, s) for p in permutations(range(3)) for s in product((1, -1), repeat=3)]


def _apply(g, pt):
    p, s = g
    return tuple(s[i] * pt[p[i]] for i in range(3))


def canonical(cluster, labels=None):
    """Canonical form of a (optionally labelled) cluster: minimum over O_h and anchors."""
    pts = list(cluster)
    best = None
    for g in OH:
        img = [_apply(g, x) for x in pts]
        for anchor in img:
            sh = tuple(sorted(
                (tuple(c - a for c, a in zip(y, anchor)),
                 (labels[x] if labels is not None else 0))
                for x, y in zip(pts, img)))
            if best is None or sh < best:
                best = sh
    return best


def is_clique(cluster) -> bool:
    pts = list(cluster)
    return all(adj(a, b) for i, a in enumerate(pts) for b in pts[i + 1:])


def lattice_animals(max_size: int):
    """Connected FCC animals up to O_h + translation: {size: [canonical shapes]}."""
    nbrs = [v for v in product((-1, 0, 1), repeat=3) if sum(x * x for x in v) == 2]
    out = {1: [canonical([(0, 0, 0)])]}
    level = {out[1][0]}
    for n in range(2, max_size + 1):
        nxt = set()
        for shape in level:
            pts = [p for p, _l in shape]
            ps = set(pts)
            for p in pts:
                for v in nbrs:
                    q = tuple(a + b for a, b in zip(p, v))
                    if q not in ps:
                        nxt.add(canonical(pts + [q]))
        out[n] = sorted(nxt)
        level = nxt
    return out
