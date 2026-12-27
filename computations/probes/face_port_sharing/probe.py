"""Face port sharing probe (bean qou-6ldx). Preregistered in PREREGISTRATION.md.

Do production's faces fit in a nucleon's six ports? R2 (shared ports): a face is
carried when its three edges are occupied, and each nucleon occupies at most three
bonds. The carried faces are the triangles of a subgraph of maximum degree three.
In such a graph every triangle lies in a vertex-disjoint K4, diamond (K4 minus an
edge) or lone triangle, so T_max is an exact packing over those pieces with values
4, 2 and 1. Integers throughout; the face mass is an exact sum of cube roots (sympy),
compared with T_max exactly and printed to 15 digits.
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
import sympy as sp  # noqa: E402

from binding_block_multiplicative import (  # noqa: E402
    _FCC_NN, _FCC_PORTS, _build_fcc_radial,
)

NUCLEI = [("2H", 1, 1), ("4He", 2, 2), ("8Be", 4, 4), ("12C", 6, 6),
          ("16O", 8, 8), ("20Ne", 10, 10), ("40Ca", 20, 20)]


def cluster(A: int):
    pts = _build_fcc_radial(max(64, A))[:A]
    idx = {p: i for i, p in enumerate(pts)}
    nb = [set() for _ in range(A)]
    for i, p in enumerate(pts):
        for v in _FCC_NN:
            r = (p[0] + v[0], p[1] + v[1], p[2] + v[2])
            if r in idx:
                nb[i].add(idx[r])
    return pts, nb


def parity_is_p(pts, Z):
    """Production's N = Z placement: protons on even-z sites first."""
    A = len(pts)
    even = [i for i, p in enumerate(pts) if p[2] % 2 == 0]
    odd = [i for i, p in enumerate(pts) if p[2] % 2 == 1]
    pi = even[:Z]
    pi += odd[: Z - len(pi)]
    is_p = [False] * A
    for i in pi:
        is_p[i] = True
    return is_p


def triangles(nb):
    A = len(nb)
    return [(u, v, w) for u in range(A) for v in nb[u] if v > u
            for w in nb[u] & nb[v] if w > v]


def pieces(nb):
    """All K4s, diamonds and triangles, as (vertex frozenset, value)."""
    tris = triangles(nb)
    out = {}
    for t in tris:
        out[frozenset(t)] = max(out.get(frozenset(t), 0), 1)
    for t1, t2 in itertools.combinations(tris, 2):
        s = frozenset(t1) | frozenset(t2)
        if len(s) == 4:
            a, b, c, d = sorted(s)
            full = all(y in nb[x] for x, y in itertools.combinations(s, 2))
            out[s] = max(out.get(s, 0), 4 if full else 2)
    return list(out.items())


def t_max(nb):
    A = len(nb)
    ps = pieces(nb)
    by_min = [[] for _ in range(A)]
    for s, val in ps:
        by_min[min(s)].append((s, val))
    best = [0]

    def dfs(i, used, cur):
        while i < A and i in used:
            i += 1
        # each remaining vertex contributes at most 1 (K4 rate)
        if cur + (A - i - sum(1 for u in used if u >= i)) <= best[0]:
            return
        if i >= A:
            best[0] = max(best[0], cur)
            return
        for s, val in sorted(by_min[i], key=lambda x: -x[1]):
            if not (s & used):
                dfs(i + 1, used | s, cur + val)
        dfs(i + 1, used, cur)

    dfs(0, frozenset(), 0)
    return best[0]


def face_mass(nb, tris, is_p):
    eff = [max(_FCC_PORTS, len(n)) for n in nb]
    tot = sp.Integer(0)
    mix = sp.Integer(0)
    for u, v, w in tris:
        c = 3 * sp.Integer(eff[u] * eff[v] * eff[w]) ** sp.Rational(-1, 3)
        tot += c
        if (is_p[u] + is_p[v] + is_p[w]) in (1, 2):
            mix += c
    return tot, mix


def main():
    rows = []
    for name, Z, N in NUCLEI:
        A = Z + N
        pts, nb = cluster(A)
        is_p = parity_is_p(pts, Z)
        tris = triangles(nb)
        n_mix = sum(1 for t in tris if sum(is_p[x] for x in t) in (1, 2))
        tot, mix = face_mass(nb, tris, is_p)
        tm = t_max(nb)
        r1 = sum(1 for t in tris if all(len(nb[x]) < 3 for x in t))
        rows.append({
            "nucleus": name, "A": A, "triangles": len(tris), "mixed": n_mix,
            "face_mass_all": str(sp.N(tot, 15)), "face_mass_mixed": str(sp.N(mix, 15)),
            "face_mass_exceeds_T_max": bool(sp.simplify(tot - tm) > 0),
            "T_max_R2": tm, "R1_faces": r1,
            "ratio_all_over_Tmax": str(sp.N(tot / tm, 6)) if tm else None,
        })
        print(rows[-1], flush=True)
    out = Path(__file__).with_name("results.json")
    out.write_text(json.dumps(rows, indent=1) + "\n")


if __name__ == "__main__":
    main()
