#!/usr/bin/env python3
"""Degree-one row of the length spectral sequence of H_n(q) at special q (roots of unity), n = 4, 5.

Companion of gb_spectral_sequence_degree_one_row_probe.py (bean qou-533j). Prime P = 1000081
(P = 1 mod 120, so -1, -2, -3 and 5 are squares and every test point below exists in F_P).
Test points, h = q - 1/q:  [2]_q = 0 (h^2 = -4), [3]_q = 0 (h^2 = -3), [4]_q = 0 (h^2 = -2),
[5]_q = 0 (h^4 + 5h^2 + 5 = 0), q a primitive 12th root of unity (h^2 = -1), q = +-1 (h = 0).
Prints, per weight of E_1^{*,1}, the last page r_max (capped) to which the classes survive.

Observed (2026-12-05): the class carrying the last generic differential (n = 4: weight -4, d_6;
n = 5: weight -8, d_10) survives past the cap exactly at [k]_q = 0 with 2 <= k <= n, i.e. where
H_n(q) is not semisimple, and dies by its generic differential at the semisimple test points
other than q = +-1. At q = +-1 the pages differ (n = 5: that class dies by d_4). For n = 3 the same
statement is the Lean theorem w0Class_not_survivesTo_E5 (obstruction 2[2]_q^2[3]_q).
Run: python3 -u <this> n cap   (n = 5, cap = 12: ~12 min)
"""
import sys
from pathlib import Path
from sympy.ntheory import sqrt_mod
sys.path.insert(0, str(Path(__file__).parent))
import gb_spectral_sequence_degree_one_row_probe as rowprobe

P = 1_000_081


def points():
    pts = {}
    for name, c in (("[2]=0", -4), ("[3]=0", -3), ("[4]=0", -2), ("q^12=1 primitive", -1)):
        pts[name] = sqrt_mod(c % P, P, all_roots=True)[0]
    for s in sqrt_mod(5, P, all_roots=True):
        x = (-5 + s) * pow(2, P - 2, P) % P
        r = sqrt_mod(x, P, all_roots=True)
        if r:
            pts["[5]=0"] = r[0]
            break
    pts["q=+-1"] = 0
    return pts


if __name__ == "__main__":
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 4
    cap = int(sys.argv[2]) if len(sys.argv) > 2 else 10
    for name, hv in points().items():
        res = rowprobe.run(n, hval=hv, prime=P, rmax=cap)
        last = {p: max([r for r, s in cl["survives_to"].items() if s > 0], default=0)
                for p, cl in res["classes"].items()}
        print(name, "last page survived (cap", cap, "):", last, flush=True)
