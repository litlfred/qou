#!/usr/bin/env python3
"""T5 of PREREGISTRATION.md (structural, no AME): on the production FCC clusters, count edges whose
end caps c = min(1, 3/deg) differ, and compare the three edge rules' edge sums exactly
(geometric mean sqrt(c_u c_v), Frechet upper bound min(c_u, c_v), independent ends c_u c_v).
Edge sums only (faces, tetrahedra, hinges untouched); no binding is evaluated or scored."""
from __future__ import annotations
import sys
from fractions import Fraction
from pathlib import Path
import mpmath as mp

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402

mp.mp.dps = 40


def main() -> None:
    pts = build_fcc_shell_ordering(240)
    print("A  edges  unequal  frac_unequal  sum_geomean  sum_min  sum_product  max_vertex_budget_geomean")
    ok = True
    for a in (4, 8, 12, 13, 16, 40, 100, 208, 238):
        p = pts[:a]
        edges = [(i, j) for i in range(a) for j in range(i + 1, a)
                 if sum((p[i][k] - p[j][k]) ** 2 for k in range(3)) == 2]
        deg = [0] * a
        for i, j in edges:
            deg[i] += 1
            deg[j] += 1
        cap = [min(Fraction(1), Fraction(3, max(1, d))) for d in deg]
        uneq = sum(1 for i, j in edges if cap[i] != cap[j])
        g = mp.fsum(mp.sqrt(mp.mpf(cap[i] * cap[j])) for i, j in edges)
        mn = sum((min(cap[i], cap[j]) for i, j in edges), Fraction(0))
        pr = sum((cap[i] * cap[j] for i, j in edges), Fraction(0))
        vb = [mp.mpf(0)] * a
        for i, j in edges:
            w = mp.sqrt(mp.mpf(cap[i] * cap[j]))
            vb[i] += w
            vb[j] += w
        frac = Fraction(uneq, len(edges)) if edges else Fraction(0)
        print(f"{a:<3} {len(edges):<6} {uneq:<8} {float(frac):<13.4f} {mp.nstr(g, 10):<12} "
              f"{float(mn):<8.4f} {float(pr):<12.4f} {mp.nstr(max(vb), 6)}")
        if a >= 13 and uneq == 0:
            ok = False
    print("T5 prediction (unequal fraction > 0 for every A >= 13):", "HOLDS" if ok else "FAILS")


if __name__ == "__main__":
    main()
