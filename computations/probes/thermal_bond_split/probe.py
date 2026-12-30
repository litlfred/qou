"""Temperature-weighted bond placements (bean qou-6ldx). Preregistered in PREREGISTRATION.md.

Exact placement polynomial P(x) = sum over placements with at most three bonds per
nucleon of x^(bonds), and per-bond P_e(x). Occupation P_e(x)/P(x) as a Fraction.
Integers and Fractions only.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve()
sys.path.insert(0, str(HERE.parents[1] / "face_port_sharing"))
from probe import cluster  # noqa: E402

NUCLEI = [("8Be", 8), ("12C", 12), ("16O", 16)]
B = 3
XS = [Fraction(1), Fraction(2), Fraction(4), Fraction(16), Fraction(256)]


def padd(a, b):
    n = max(len(a), len(b))
    return tuple((a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n))


def placement_poly(A, nb, forced=None):
    edges = sorted({(min(u, v), max(u, v)) for u in range(A) for v in nb[u]},
                   key=lambda e: (e[1], e[0]))
    last = {}
    for i, (u, v) in enumerate(edges):
        for x in (u, v):
            last[x] = i
    finishing = {}
    for x, i in last.items():
        finishing.setdefault(i, []).append(x)

    @lru_cache(maxsize=None)
    def go(i, caps):
        if i == len(edges):
            return (1,)
        cd = dict(caps)
        u, v = edges[i]
        for x in (u, v):
            cd.setdefault(x, B)
        total = ()
        options = (False, True)
        if forced is not None and edges[i] == forced:
            options = (True,)
        for take in options:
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
                sub = (0,) + sub
            total = padd(total, sub)
        return total

    out = go(0, ())
    go.cache_clear()
    return out, edges


def ev(p, x):
    return sum(c * x ** k for k, c in enumerate(p))


def main():
    rows = []
    for name, A in NUCLEI:
        _pts, nb = cluster(A)
        deg = [len(n) for n in nb]
        P, edges = placement_poly(A, nb)
        Pe = {e: placement_poly(A, nb, forced=e)[0] for e in edges}
        # x -> infinity: leading coefficients (3-factors)
        top = len(P) - 1
        lim = {e: Fraction(Pe[e][top] if len(Pe[e]) > top else 0, P[top]) for e in edges}
        row = {"nucleus": name, "A": A, "edges": len(edges), "max_bonds": top,
               "placements_at_x1": sum(P), "by_x": {}}
        for label, occ in [(str(x), {e: Fraction(ev(Pe[e], x), ev(P, x)) for e in edges})
                           for x in XS] + [("inf", lim)]:
            spread = Fraction(0)
            worst = None
            for v in range(A):
                fs = [occ[(min(v, y), max(v, y))] for y in nb[v]]
                s = max(fs) - min(fs)
                if s > spread:
                    spread, worst = s, v
            pairs = {}
            for (u, w), f in occ.items():
                pairs.setdefault(f"{min(deg[u], deg[w])}-{max(deg[u], deg[w])}", []).append(f)
            means = {k: str(sum(v) / len(v)) for k, v in sorted(pairs.items())}
            row["by_x"][label] = {
                "max_spread": str(spread), "max_spread_float_display": f"{float(spread):.4f}",
                "worst_nucleon": worst, "worst_degree": deg[worst] if worst is not None else None,
                "mean_occupation_by_degree_pair": means,
                "mean_occupation_display": {k: f"{float(Fraction(m)):.4f}" for k, m in means.items()},
            }
        rows.append(row)
        print(name, {k: (v["max_spread_float_display"], v["mean_occupation_display"])
                     for k, v in row["by_x"].items()}, flush=True)
        HERE.with_name("results.json").write_text(json.dumps(rows, indent=1) + "\n")


if __name__ == "__main__":
    main()
