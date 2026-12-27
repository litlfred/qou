"""Port saturation and split probe (bean qou-6ldx). Preregistered in PREREGISTRATION.md.

Equal-energy ground states are the largest bond sets with at most three bonds per
nucleon. On production's FCC cluster this counts 3-factors (every nucleon exactly three
bonds) with an exact edge-ordered dynamic programme, and for each bond the fraction of
3-factors using it. Integers and Fractions only.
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

NUCLEI = [("4He", 4), ("8Be", 8), ("12C", 12), ("16O", 16), ("20Ne", 20), ("40Ca", 40)]
B = 3


def count_factors(A, nb, forced=None):
    """Number of 3-factors; forced = (edge, True/False) fixes one edge."""
    edges = sorted({(min(u, v), max(u, v)) for u in range(A) for v in nb[u]},
                   key=lambda e: (e[1], e[0]))
    first = {}
    last = {}
    for i, (u, v) in enumerate(edges):
        for x in (u, v):
            first.setdefault(x, i)
            last[x] = i
    finishing = {}
    for x, i in last.items():
        finishing.setdefault(i, []).append(x)

    @lru_cache(maxsize=None)
    def go(i, caps):
        # caps: tuple of (vertex, remaining) for active vertices, sorted
        if i == len(edges):
            return 1
        cd = dict(caps)
        u, v = edges[i]
        for x in (u, v):
            if x not in cd:
                cd[x] = B
        total = 0
        options = (False, True)
        if forced and forced[0] == edges[i]:
            options = (forced[1],)
        for take in options:
            c2 = dict(cd)
            if take:
                if c2[u] == 0 or c2[v] == 0:
                    continue
                c2[u] -= 1
                c2[v] -= 1
            ok = True
            for x in finishing.get(i, []):
                if c2.pop(x) != 0:
                    ok = False
                    break
            if ok:
                total += go(i + 1, tuple(sorted(c2.items())))
        return total

    return go(0, ()), edges


def find_factor(A, nb):
    """Exists a 3-factor? Depth-first search with failure memo; returns one or None."""
    edges = sorted({(min(u, v), max(u, v)) for u in range(A) for v in nb[u]},
                   key=lambda e: (e[1], e[0]))
    last = {}
    for i, (u, v) in enumerate(edges):
        for x in (u, v):
            last[x] = i
    finishing = {}
    for x, i in last.items():
        finishing.setdefault(i, []).append(x)
    failed = set()
    chosen = []

    def go(i, caps):
        if i == len(edges):
            return True
        if (i, caps) in failed:
            return False
        cd = dict(caps)
        u, v = edges[i]
        for x in (u, v):
            cd.setdefault(x, B)
        for take in (True, False):
            c2 = dict(cd)
            if take:
                if c2[u] == 0 or c2[v] == 0:
                    continue
                c2[u] -= 1
                c2[v] -= 1
            if all(c2.pop(x) == 0 for x in finishing.get(i, [])):
                if take:
                    chosen.append(edges[i])
                if go(i + 1, tuple(sorted(c2.items()))):
                    return True
                if take:
                    chosen.pop()
        failed.add((i, caps))
        return False

    sys.setrecursionlimit(10000)
    return list(chosen) if go(0, ()) else None


COUNT_UP_TO = 16


def k4_partition(A, nb):
    """A partition of the nucleons into tetrahedra (each a K4, so a 3-factor), or None."""
    by_min = [[] for _ in range(A)]
    for u in range(A):
        for v in nb[u]:
            for w in nb[u] & nb[v]:
                for x in nb[u] & nb[v] & nb[w]:
                    s = tuple(sorted((u, v, w, x)))
                    if s[0] == u and s not in by_min[u]:
                        by_min[u].append(s)
    out = []

    def go(used):
        i = next((k for k in range(A) if k not in used), None)
        if i is None:
            return True
        for s in by_min[i]:
            if not (set(s) & used):
                out.append(s)
                if go(used | set(s)):
                    return True
                out.pop()
        return False

    return [(a, b) for s in out for a, b in
            ((s[0], s[1]), (s[0], s[2]), (s[0], s[3]), (s[1], s[2]), (s[1], s[3]),
             (s[2], s[3]))] if go(set()) else None


def main():
    rows = []
    for name, A in NUCLEI:
        _pts, nb = cluster(A)
        deg = [len(n) for n in nb]
        if A > COUNT_UP_TO:
            f = k4_partition(A, nb)
            if f is None:
                f = find_factor(A, nb)
            if f is not None:
                dd = [0] * A
                for u, v in f:
                    dd[u] += 1
                    dd[v] += 1
                assert all(x == B for x in dd)
            row = {"nucleus": name, "A": A, "has_three_factor": f is not None,
                   "witness": f, "split": "not enumerated (too large)"}
            rows.append(row)
            print({k: v for k, v in row.items() if k != "witness"}, flush=True)
            HERE.with_name("results.json").write_text(json.dumps(rows, indent=1) + "\n")
            continue
        total, edges = count_factors(A, nb)
        row = {"nucleus": name, "A": A, "edges": len(edges), "three_factors": total,
               "has_three_factor": total > 0}
        if total:
            frac = {}
            for e in edges:
                k, _ = count_factors(A, nb, forced=(e, True))
                frac[e] = Fraction(k, total)
            uneven = []
            dev = Fraction(0)
            for x in range(A):
                fs = [frac[(min(x, y), max(x, y))] for y in nb[x]]
                even = Fraction(B, deg[x])
                d = max(abs(f - even) for f in fs)
                dev = max(dev, d)
                if len(set(fs)) > 1:
                    uneven.append(x)
            pairs = {}
            for (u, v), f in frac.items():
                pairs.setdefault(tuple(sorted((deg[u], deg[v]))), []).append(f)
            row["by_degree_pair"] = {
                f"{a}-{b}": {"bonds": len(fs), "mean": str(sum(fs) / len(fs)),
                             "min": str(min(fs)), "max": str(max(fs)),
                             "even_split_ends": [str(Fraction(B, a)), str(Fraction(B, b))]}
                for (a, b), fs in sorted(pairs.items())
            }
            row.update({
                "nucleons_with_unequal_split": len(uneven),
                "max_abs_deviation_from_3_over_d": str(dev),
                "per_nucleon": [
                    {"v": x, "degree": deg[x],
                     "fractions": sorted({str(frac[(min(x, y), max(x, y))]) for y in nb[x]})}
                    for x in range(A)
                ],
            })
        rows.append(row)
        print({k: v for k, v in row.items() if k != "per_nucleon"}, flush=True)
        HERE.with_name("results.json").write_text(json.dumps(rows, indent=1) + "\n")


if __name__ == "__main__":
    main()
