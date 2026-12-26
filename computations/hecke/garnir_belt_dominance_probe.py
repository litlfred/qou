#!/usr/bin/env python3
"""Mathas Lemma 3.12, combinatorial half: is the Garnir tableau the unique dominance
minimum among row-standard refillings of its belt?

Exact integer arithmetic only: tableaux are tuples of tuples of ints.  No float.

## What is checked

For every partition lam |- n (n <= N_MAX), every Garnir node (i, j) with (i+1, j) in lam
(0-indexed rows and columns), let the BELT be the cells (i, c) with c >= j together with
(i+1, c) with c <= j, and let t^lam be the row-superstandard tableau (labels 0..n-1 row by
row).  The Young subgroup S_nu of Mathas' Garnir composition nu permutes the labels within
each of: every row other than i, i+1; the head of row i (columns < j); the belt; the tail of
row i+1 (columns > j).  So {t^lam d : d in S_nu} is the set of tableaux carrying t^lam's
labels region by region, and its ROW-STANDARD members are determined by which j+1 belt
labels go to row i+1.

Mathas' proof asserts

    { t^lam d : d in S_nu, t^lam d row standard } = {g} u { t row standard : t |> g }

with g the Garnir tableau (smallest j+1 belt labels in row i+1).  This probe checks, for
every such refilling t:  t == g  or  (t dominates g and t != g),  and that g is among them.
Dominance of tableaux: s >= t iff for every k, the row-count vector of labels <= k in s
dominates the one in t (partial sums over rows).

Run:  python3 computations/hecke/garnir_belt_dominance_probe.py
Exit status 0 iff every case passes.
"""
from itertools import combinations
import sys

N_MAX = 7


def partitions(n, maxpart=None):
    if maxpart is None:
        maxpart = n
    if n == 0:
        yield ()
        return
    for p in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - p, p):
            yield (p,) + rest


def row_superstandard(lam):
    rows, k = [], 0
    for r in lam:
        rows.append(tuple(range(k, k + r)))
        k += r
    return tuple(rows)


def dominates(s, t, n):
    """s >= t in tableau dominance."""
    for k in range(n):
        cs = [sum(1 for x in row if x <= k) for row in s]
        ct = [sum(1 for x in row if x <= k) for row in t]
        ps = pt = 0
        for a, b in zip(cs, ct):
            ps += a
            pt += b
            if ps < pt:
                return False
    return True


def belt_refillings(lam, i, j):
    tl = row_superstandard(lam)
    belt = sorted(tl[i][j:] + tl[i + 1][: j + 1])
    out = []
    for low in combinations(belt, j + 1):
        high = [x for x in belt if x not in low]
        rows = [list(r) for r in tl]
        rows[i] = list(tl[i][:j]) + sorted(high)
        rows[i + 1] = sorted(low) + list(tl[i + 1][j + 1:])
        t = tuple(tuple(r) for r in rows)
        if all(r[a] < r[a + 1] for r in t for a in range(len(r) - 1)):
            out.append(t)
    g_rows = [list(r) for r in tl]
    g_rows[i] = list(tl[i][:j]) + belt[j + 1:]
    g_rows[i + 1] = belt[: j + 1] + list(tl[i + 1][j + 1:])
    g = tuple(tuple(r) for r in g_rows)
    return g, out


def main():
    cases = fails = 0
    for n in range(2, N_MAX + 1):
        nn = cn = 0
        for lam in partitions(n):
            for i in range(len(lam) - 1):
                for j in range(lam[i + 1]):
                    g, ts = belt_refillings(lam, i, j)
                    cases += 1
                    cn += 1
                    ok = g in ts and all(
                        t == g or (dominates(t, g, n) and t != g) for t in ts)
                    if not ok:
                        fails += 1
                        nn += 1
                        print(f"FAIL lam={lam} node=({i},{j})")
        print(f"n={n}: {cn - nn}/{cn} Garnir nodes pass")
    print(f"TOTAL {cases - fails}/{cases}")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
