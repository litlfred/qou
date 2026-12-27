"""Unequal pp, nn and pn bond strengths (bean qou-6ldx). Preregistered in PREREGISTRATION.md.

A ground state is a set of bonds, at most three per nucleon, of largest total weight.
An exact edge-ordered dynamic programme over production's FCC cluster reports the
maximum weight, and among maximum-weight sets the fewest and most bonds and the
fewest and most pn bonds. Weights are scaled to integers; no floats anywhere.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from functools import lru_cache
from math import lcm
from pathlib import Path

HERE = Path(__file__).resolve()
sys.path.insert(0, str(HERE.parents[1] / "face_port_sharing"))
from probe import cluster, parity_is_p  # noqa: E402

NUCLEI = [("4He", 4), ("8Be", 8), ("12C", 12), ("16O", 16)]
B = 3
R_GRID = [Fraction(1, 4), Fraction(1, 3), Fraction(1, 2), Fraction(2, 3), Fraction(3, 4),
          Fraction(1), Fraction(4, 3), Fraction(3, 2), Fraction(2), Fraction(3), Fraction(4)]
# POST HOC (added after the preregistered run): production's own per-bond energy ratio
# d_pn/d_pp = 3.3139472878 (binding_block_multiplicative, canonical_sign=True, proton q0),
# bracketed by two rationals so the probe stays integer-only.
POSTHOC = [Fraction(331, 100), Fraction(332, 100)]
COULOMB = [(Fraction(9, 10), Fraction(1), r) for r in (Fraction(1), Fraction(3, 2), Fraction(2))]


def edge_order(A, nb):
    edges = sorted({(min(u, v), max(u, v)) for u in range(A) for v in nb[u]},
                   key=lambda e: (e[1], e[0]))
    last = {}
    for i, (u, v) in enumerate(edges):
        for x in (u, v):
            last[x] = i
    finishing = {}
    for x, i in last.items():
        finishing.setdefault(i, []).append(x)
    return edges, finishing


def better(a, b):
    """Combine summaries (weight, minE, maxE, minPn, maxPn); keep max weight, merge ties."""
    if a is None:
        return b
    if b is None or a[0] > b[0]:
        return a
    if b[0] > a[0]:
        return b
    return (a[0], min(a[1], b[1]), max(a[2], b[2]), min(a[3], b[3]), max(a[4], b[4]))


def ground_states(A, nb, w_edge, is_pn):
    edges, finishing = edge_order(A, nb)
    W = [w_edge[e] for e in edges]
    PN = [int(is_pn[e]) for e in edges]

    @lru_cache(maxsize=None)
    def go(i, caps):
        if i == len(edges):
            return (0, 0, 0, 0, 0)
        cd = dict(caps)
        u, v = edges[i]
        for x in (u, v):
            cd.setdefault(x, B)
        best = None
        for take in (False, True):
            c2 = dict(cd)
            if take:
                if c2[u] == 0 or c2[v] == 0:
                    continue
                c2[u] -= 1
                c2[v] -= 1
            for x in finishing.get(i, []):
                c2.pop(x)
            sub = go(i + 1, tuple(sorted(c2.items())))
            if take:
                sub = (sub[0] + W[i], sub[1] + 1, sub[2] + 1, sub[3] + PN[i], sub[4] + PN[i])
            best = better(best, sub)
        return best

    out = go(0, ())
    go.cache_clear()
    return out, len(edges)


def factor_pn_mean(A, nb, is_pn):
    """Mean pn count over all 3-factors (the uniform r = 1 ground-state mixture)."""
    edges, finishing = edge_order(A, nb)
    PN = [int(is_pn[e]) for e in edges]

    @lru_cache(maxsize=None)
    def go(i, caps):
        if i == len(edges):
            return (1, 0)
        cd = dict(caps)
        u, v = edges[i]
        for x in (u, v):
            cd.setdefault(x, B)
        n = s = 0
        for take in (False, True):
            c2 = dict(cd)
            if take:
                if c2[u] == 0 or c2[v] == 0:
                    continue
                c2[u] -= 1
                c2[v] -= 1
            if all(c2.pop(x) == 0 for x in finishing.get(i, [])):
                cn, cs = go(i + 1, tuple(sorted(c2.items())))
                n += cn
                s += cs + (PN[i] * cn if take else 0)
        return n, s

    n, s = go(0, ())
    go.cache_clear()
    return Fraction(s, n), n


def main():
    rows = []
    for name, A in NUCLEI:
        pts, nb = cluster(A)
        is_p = parity_is_p(pts, A // 2)
        edges, _ = edge_order(A, nb)
        kind = {e: ("pn" if is_p[e[0]] != is_p[e[1]] else ("pp" if is_p[e[0]] else "nn"))
                for e in edges}
        is_pn = {e: kind[e] == "pn" for e in edges}
        mean_pn, nfac = factor_pn_mean(A, nb, is_pn)
        settings = ([(Fraction(1), Fraction(1), r) for r in R_GRID] + COULOMB
                    + [(Fraction(1), Fraction(1), r) for r in POSTHOC])
        for wpp, wnn, wpn in settings:
            den = lcm(wpp.denominator, wnn.denominator, wpn.denominator)
            iw = {"pp": int(wpp * den), "nn": int(wnn * den), "pn": int(wpn * den)}
            w_edge = {e: iw[kind[e]] for e in edges}
            (wt, mine, maxe, minpn, maxpn), ne = ground_states(A, nb, w_edge, is_pn)
            row = {"nucleus": name, "A": A, "w_pp": str(wpp), "w_nn": str(wnn),
                   "w_pn": str(wpn), "max_weight": str(Fraction(wt, den)),
                   "full_bonds": 3 * A // 2, "ground_min_bonds": mine,
                   "ground_max_bonds": maxe, "all_ground_saturate": mine == 3 * A // 2,
                   "ground_pn_min": minpn, "ground_pn_max": maxpn,
                   "pn_bonds_in_cluster": sum(is_pn.values()),
                   "three_factors": nfac, "uniform_r1_mean_pn": str(mean_pn)}
            rows.append(row)
            print(row, flush=True)
            HERE.with_name("results.json").write_text(json.dumps(rows, indent=1) + "\n")


if __name__ == "__main__":
    main()
