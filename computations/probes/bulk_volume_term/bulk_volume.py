#!/usr/bin/env python3
"""Exact bulk volume term of the production simplicial energy, and its surface term (PREREGISTRATION.md).

B(A) at N = Z is a sum over the cells of a ball cut from the face-centred cubic lattice. Every cell is counted
in exact integers, keyed by its cap denominator; only the last sum over keys uses mpmath.
"""
from __future__ import annotations

import itertools
import json
import sys
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(COMP), str(COMP / "nuclear"), str(COMP / "probes")]
import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
from shared_alpha_octupole_and_gm_spin_qbeta_probe import HEAVY_FCC_SHELLS  # noqa: E402
from tetrahedral_3d_simplicial_binding import compute_k2_slot1_invariants  # noqa: E402

DPS = 50
PORTS = 3
NN = [v for v in itertools.product((-1, 0, 1), repeat=3) if sum(map(abs, v)) == 2]
AX = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
add = lambda a, b: (a[0] + b[0], a[1] + b[1], a[2] + b[2])  # noqa: E731
key_r = lambda p: sum((2 * c - 1) ** 2 for c in p)  # noqa: E731


def weights():
    """The production weights, as in lipkin_nogami_shared_core_qbeta_qalpha_probe.py."""
    set_compute_dps(DPS)
    q = q_at(DPS)
    n = lambda k: (q ** k - q ** (-k)) / (q - 1 / q)  # noqa: E731
    slot = compute_k2_slot1_invariants(q, work_dps=DPS)
    set_compute_dps(DPS)
    pair = mp.mpf(str(M_E_MEV)) * (1 + q) / (1 - 1 / q) ** 3 * slot["b1_k2_markov"]
    rho = mp.sqrt(n(2) * n(3) / n(4))
    return {"q": q, "n2": n(2), "pair": pair, "like": pair * slot["w_like_over_pn"], "face": pair * rho,
            "tet": pair * rho ** 2, "hinge": pair * rho ** 2 * n(2) ** 2 / (n(3) ** 2 * n(4)),
            "oct": pair * rho ** 4, "z": q ** 3 / (q ** 2 + 1)}


def cells(pts):
    """Exact counts of every cell of the cluster, keyed by (kind, data that fixes its weight)."""
    s = set(pts)
    nb = {p: [r for v in NN if (r := add(p, v)) in s] for p in pts}
    eff = {p: max(PORTS, len(nb[p])) for p in pts}
    centres = {add(p, a) for p in pts for a in AX}
    octs = {c for c in centres if all(add(c, a) in s for a in AX)}
    cnt = Counter()
    like = lambda *ps: sum(p[2] % 2 == 0 for p in ps)  # noqa: E731  (number of protons)
    for c in octs:
        den = 1
        for a in AX:
            den *= eff[add(c, a)]
        cnt["oct", den] += 1
    for u in pts:
        for v in nb[u]:
            if v <= u:
                continue
            common = [w for w in nb[u] if w in set(nb[v])]
            tets = [(a, b) for a, b in itertools.combinations(common, 2) if b in nb[a]]
            n_oct = sum(c in octs for a in AX if (c := add(u, a)) in {add(v, b) for b in AX})
            edge_like = like(u, v) != 1
            lone = len(nb[u]) <= PORTS and len(nb[v]) <= PORTS
            cnt["edge", edge_like, -1 if lone else len(tets) + n_oct] += 1
            den = eff[u] * eff[v]
            for w in common:
                if w > v:
                    cnt["tri", like(u, v, w) in (1, 2), den * eff[w]] += 1
            for a, b in tets:
                if min(a, b) > v:
                    cnt["tet", like(u, v, a, b) == 2, den * eff[a] * eff[b]] += 1
            for t1, t2 in itertools.combinations(tets, 2):
                k = like(u, v)
                cnt["hinge", like(*t1) == 2 - k and like(*t2) == 2 - k, den] += 1
    return cnt


def energy(cnt, w):
    root = lambda k, den: (mp.mpf(PORTS ** k) / den) ** (mp.mpf(1) / k)  # noqa: E731
    tot = mp.mpf(0)
    for key, m in cnt.items():
        kind = key[0]
        if kind == "edge":
            share = 1 if key[2] < 0 else w["z"] * w["q"] ** (-mp.mpf(key[2]) / 2)
            tot += m * share * (w["like"] if key[1] else w["pair"])
        elif kind == "oct":
            tot += m * w["oct"] * root(6, key[1])
        elif key[1]:
            tot += m * w[{"tri": "face", "tet": "tet", "hinge": "hinge"}[kind]] * root(
                {"tri": 3, "tet": 4, "hinge": 2}[kind], key[2])
    return tot


def shells(r_max):
    box = range(-r_max, r_max + 2)
    out = {}
    for p in itertools.product(box, repeat=3):
        if sum(p) % 2 == 0 and key_r(p) <= (2 * r_max) ** 2:
            out.setdefault(key_r(p), []).append(p)
    return sorted(out.items())


def main(r_max):
    w = weights()
    bulk = (2 * w["like"] + 4 * w["pair"]) / w["n2"] + (
        8 * w["face"] + 2 * w["tet"] + 6 * w["hinge"] + w["oct"]) / 4
    pts, rows = [], []
    for kv, sh in shells(r_max):
        pts += sh
        c = cells(sorted(pts))
        rows.append((kv, len(pts), energy(c, w)))
        assert sum(p[2] % 2 == 0 for p in pts) * 2 == len(pts)
    by_a = {a: b for _, a, b in rows}
    # least squares of the production arm, on its own list
    u = [mp.mpf(a) ** (-mp.mpf(1) / 3) for a in HEAVY_FCC_SHELLS]
    y = [by_a[a] / a for a in HEAVY_FCC_SHELLS]
    n, su, suu = len(u), mp.fsum(u), mp.fsum(t * t for t in u)
    sy, suy = mp.fsum(y), mp.fsum(a * b for a, b in zip(u, y))
    det = n * suu - su * su
    av_fit, as_fit = (suu * sy - su * suy) / det, -(n * suy - su * sy) / det
    # surface term: mean over the radius r = sqrt(kv)/2 of the deficit, against the ideal ball r^3 2 pi / 3
    ideal = lambda r: 2 * mp.pi / 3 * r ** 3  # noqa: E731
    surf = []
    seg = [(mp.sqrt(a[0]) / 2, mp.sqrt(b[0]) / 2, bulk * a[1] - a[2]) for a, b in zip(rows, rows[1:])]
    for lo in range(3, r_max - 2):
        num = den = mp.mpf(0)
        for a, b, d in seg:
            a1, b1 = max(a, lo), min(b, lo + 3)
            if b1 > a1:
                num += d * (b1 - a1)
        den = (2 * mp.pi / 3) ** (mp.mpf(2) / 3) * (mp.mpf(lo + 3) ** 3 - mp.mpf(lo) ** 3) / 3
        surf.append([lo, lo + 3, fmt(num / den)[:14]])
    big = pts
    inner = cells(sorted(big))
    out = {"a_vol_exact": fmt(bulk), "a_vol_least_squares": fmt(av_fit), "a_surf_least_squares": fmt(as_fit),
           "weights": {k: fmt(v) for k, v in w.items()},
           "balls": [[a, fmt(b / a)[:16], fmt((bulk * a - b) / mp.mpf(a) ** (mp.mpf(2) / 3))[:12]] for _, a, b in rows],
           "surface_by_radius_window": surf, "largest_ball_cells": {str(k): v for k, v in sorted(inner.items(), key=lambda t: -t[1])[:9]}}
    (HERE / "bulk_volume.out.json").write_text(json.dumps(out, indent=1, default=str) + "\n")
    print(json.dumps({k: v for k, v in out.items() if k != "balls"}, indent=0, default=str)[:2600]); print(out["balls"][-6:])


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 12)
