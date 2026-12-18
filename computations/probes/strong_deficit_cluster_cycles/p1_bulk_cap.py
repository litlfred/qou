#!/usr/bin/env python3
"""How much binding per nucleon can port rule P1 give, with route-averaged cells?

Under P1 every nucleon has at most 3 bonds, so a nucleon lies in at most C(3,2) = 3 triangles and
the bond graph has t <= A triangles, with equality only for disjoint K4 components (alpha clusters).
On route-averaged cells the binding is additive over clusters to the size measured here: a bond
reads 1, a triangle about +0.64, and longer cycles about 0 (checked on the prism, 2 triangles + 3
squares, and on the truncated tetrahedron, 4 triangles + 4 hexagons, both computed exactly below).
So the most a P1 nucleus can bind, on this reading, is its best partition into disjoint K4 clusters
(a cubic graph with fewer triangles reads less). This script computes that best partition for
N = Z and heavier nuclei, using the exact K4 values of route_average_coefficients.out.json.

Scope (a). The route average is a Reading (route_average.py). The partition maximum lets the
nucleons cluster as pppp + nnnn when that reads more, which is generous. AME (total binding,
Coulomb not subtracted) is comparison only. mpmath, no float64.
"""
from __future__ import annotations

import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import os
import sys
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), os.path.join(HERE.parents[2], "tools", "qou-substrate", "python")]
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(60)
import route_average as R  # noqa: E402

UNIT = mp.mpf("2.9532388")  # E0 ln[2]_q in MeV
AME = {"12C": (6, 6, "92.162"), "16O": (8, 8, "127.619"), "40Ca": (20, 20, "342.052"),
       "56Fe": (26, 30, "492.254"), "120Sn": (50, 70, "1020.546"), "208Pb": (82, 126, "1636.430")}
TT = [(0, 1), (1, 2), (0, 2), (3, 4), (4, 5), (3, 5), (6, 7), (7, 8), (6, 8), (9, 10), (10, 11), (9, 11),
      (0, 3), (1, 6), (2, 9), (4, 7), (5, 10), (8, 11)]


def additivity_check():
    out = {}
    cells = {ch: R.cell_avg(ch, "positive") for ch in "pn"}
    r = R.trace(TT, "1" * 12, {}) / R.trace(TT, "1" * 12, {}, bonded=False)
    out["truncated tetrahedron bare L"] = mp.nstr(-mp.log(r) / R.LN2, 15)
    for o in ("pnpnpnpnpnpn", "ppnnppnnppnn", "pnnppnnppnnp"):
        r = R.trace(TT, o, cells) / R.trace(TT, o, cells, bonded=False)
        out[f"truncated tetrahedron {o} positive L"] = mp.nstr(-mp.log(r) / R.LN2, 12)
    for k, v in out.items():
        print(k, v, flush=True)
    return out


def best_partition(L4, Z, N):
    comps = list(L4)

    @lru_cache(None)
    def f(z, n, c):
        if c == 0:
            return mp.mpf(0) if z == 0 and n == 0 else None
        best = None
        for cp in comps:
            pz = cp.count("p")
            if pz <= z and 4 - pz <= n:
                r = f(z - pz, n - 4 + pz, c - 1)
                if r is not None and (best is None or r + L4[cp] > best):
                    best = r + L4[cp]
        return best

    return f(Z, N, (Z + N) // 4)


def main():
    res = {"additivity": additivity_check(), "cap": {}}
    summ = json.loads((HERE / "route_average_coefficients.out.json").read_text())["summary"]
    for arm in ("positive uniform", "negative uniform"):
        L4 = {k: 6 + mp.mpf(v) for k, v in summ[arm]["L4_minus_6"].items()}
        for nm, (Z, N, b) in AME.items():
            L = best_partition(L4, Z, N)
            B, Bame = L * UNIT, mp.mpf(b)
            row = {"L_bonds": mp.nstr(L, 10), "B_over_A_MeV": mp.nstr(B / (Z + N), 5),
                   "AME_B_over_A_MeV": mp.nstr(Bame / (Z + N), 5), "gap_pct": mp.nstr(100 * (B / Bame - 1), 4)}
            res["cap"][f"{arm} {nm}"] = row
            print(arm, nm, row, flush=True)
    (HERE / "p1_bulk_cap.out.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
