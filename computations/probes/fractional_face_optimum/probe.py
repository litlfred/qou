"""Exact fractional face optimum (bean qou-6ldx). Preregistered in PREREGISTRATION.md.

maximise sum_f y_f  s.t.  y_f <= x_e (e a bond of face f),  sum_{e at v} x_e <= 3,
0 <= x, y <= 1, on production's cluster. Solved exactly over Q by
exact_lp.bounded_lp_min (two-phase Bland simplex, certificate checked in Q).
P (production's face mass) is an exact sum of cube roots, compared exactly (sympy).
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve()
sys.path.insert(0, str(HERE.parents[1] / "face_port_sharing"))
sys.path.insert(0, str(HERE.parents[2]))
import sympy as sp  # noqa: E402

from probe import NUCLEI, cluster, triangles  # noqa: E402
from binding_block_multiplicative import _FCC_PORTS  # noqa: E402
from exact_lp import bounded_lp_min  # noqa: E402

ONLY = set(sys.argv[1:])
# P (production face mass) is the exact sum of cube roots of PR 20703.


def lp_star(nb, tris):
    A = len(nb)
    edges = sorted({(min(u, v), max(u, v)) for u in range(A) for v in nb[u]})
    ei = {e: i for i, e in enumerate(edges)}
    nE, nF = len(edges), len(tris)
    d = nE + nF
    c = [Fraction(0)] * nE + [Fraction(-1)] * nF  # minimise -sum y
    A_ub, b_ub = [], []
    for f, t in enumerate(tris):
        u, v, w = sorted(t)
        for e in ((u, v), (u, w), (v, w)):
            row = [Fraction(0)] * d
            row[nE + f] = Fraction(1)
            row[ei[e]] = Fraction(-1)
            A_ub.append(row)
            b_ub.append(Fraction(0))
    for x in range(A):
        row = [Fraction(0)] * d
        for y in nb[x]:
            row[ei[(min(x, y), max(x, y))]] = Fraction(1)
        A_ub.append(row)
        b_ub.append(Fraction(3))
    r = bounded_lp_min(c, A_ub, b_ub, lo=[Fraction(0)] * d, hi=[Fraction(1)] * d)
    x = r["x_star"][:nE]
    spent = [sum((x[ei[(min(v, y), max(v, y))]] for y in nb[v]), Fraction(0)) for v in range(A)]
    return r, edges, x, spent


def symmetries(pts):
    """Point-group maps of the cluster onto itself (signed coordinate permutations about
    the centroid, exact rationals), as permutations of the site indices."""
    from itertools import permutations, product
    A = len(pts)
    c = [Fraction(sum(p[k] for p in pts), A) for k in range(3)]
    rel = [tuple(Fraction(p[k]) - c[k] for k in range(3)) for p in pts]
    idx = {r: i for i, r in enumerate(rel)}
    out = []
    for perm in permutations(range(3)):
        for sg in product((1, -1), repeat=3):
            img = []
            for r in rel:
                q = tuple(sg[k] * r[perm[k]] for k in range(3))
                if q not in idx:
                    break
                img.append(idx[q])
            else:
                out.append(img)
    return out


def lp_star_symmetric(pts, nb, tris):
    """Same optimum as lp_star: averaging an optimum over the symmetry group gives a
    symmetric optimum, so it suffices to solve over orbit-constant x and y."""
    A = len(nb)
    G = symmetries(pts)
    edges = sorted({(min(u, v), max(u, v)) for u in range(A) for v in nb[u]})
    def orbits(items, act):
        orb, seen = {}, {}
        for it in items:
            if it in seen:
                continue
            k = len(orb)
            orb[k] = []
            for g in G:
                im = act(g, it)
                if im not in seen:
                    seen[im] = k
                    orb[k].append(im)
        return orb, seen
    eo, eid = orbits(edges, lambda g, e: tuple(sorted((g[e[0]], g[e[1]]))))
    fo, fid = orbits([tuple(sorted(t)) for t in tris], lambda g, t: tuple(sorted(g[x] for x in t)))
    vo, _ = orbits(list(range(A)), lambda g, v: g[v])
    nE, nF = len(eo), len(fo)
    d = nE + nF
    c = [Fraction(0)] * nE + [Fraction(-len(fo[k])) for k in range(nF)]
    A_ub, b_ub = [], []
    for k in range(nF):
        u, v, w = fo[k][0]
        for e in {eid[(u, v)], eid[(u, w)], eid[(v, w)]}:
            row = [Fraction(0)] * d
            row[nE + k] = Fraction(1)
            row[e] = Fraction(-1)
            A_ub.append(row)
            b_ub.append(Fraction(0))
    for k in vo:
        v = vo[k][0]
        row = [Fraction(0)] * d
        for y in nb[v]:
            row[eid[(min(v, y), max(v, y))]] += 1
        A_ub.append(row)
        b_ub.append(Fraction(3))
    r = bounded_lp_min(c, A_ub, b_ub, lo=[Fraction(0)] * d, hi=[Fraction(1)] * d)
    X = r["x_star"][:nE]
    x = [X[eid[e]] for e in edges]
    ei = {e: i for i, e in enumerate(edges)}
    spent = [sum((x[ei[(min(v, y), max(v, y))]] for y in nb[v]), Fraction(0)) for v in range(A)]
    return r, edges, x, spent, len(G), nE, nF


def main():
    rows = []
    prev = HERE.with_name("results.json")
    if ONLY and prev.exists():
        rows = [r for r in json.loads(prev.read_text()) if r["nucleus"] not in ONLY]
    for name, Z, N in NUCLEI:
        if ONLY and name not in ONLY:
            continue
        A = Z + N
        _pts, nb = cluster(A)
        tris = triangles(nb)
        eff = [max(_FCC_PORTS, len(n)) for n in nb]
        share = [Fraction(3, e) for e in eff]
        m_min = sum((min(share[x] for x in t) for t in tris), Fraction(0))
        U = Fraction(sum(sum(sorted((len(nb[v] & nb[w]) for w in nb[v]), reverse=True)[:3])
                         for v in range(A)), 6)
        P = sum((3 * sp.Integer(eff[u] * eff[v] * eff[w]) ** sp.Rational(-1, 3)
                 for u, v, w in tris), sp.Integer(0))
        t0 = time.time()
        if tris:
            r, edges, x, spent, gsize, nEo, nFo = lp_star_symmetric(_pts, nb, tris)
            if A <= 12:  # cross-check against the unreduced programme
                r_full = lp_star(nb, tris)[0]
                assert r_full["primal_obj"] == r["primal_obj"] and r_full["certified"]
            lp = -r["primal_obj"]
            cert = r["certified"]
            gap = r["duality_gap"]
            full = sum(1 for v in range(A) if len(nb[v]) >= 3 and spent[v] == 3)
            deg3 = sum(1 for v in range(A) if len(nb[v]) >= 3)
            xvals = sorted({str(v) for v in x})
        else:
            lp, cert, gap, full, deg3, xvals = Fraction(0), True, Fraction(0), 0, 0, []
        LPs = sp.Rational(lp.numerator, lp.denominator)
        row = {
            "nucleus": name, "A": A, "faces": len(tris),
            "LP_star": str(lp), "LP_star_dec": str(sp.N(LPs, 12)),
            "P_dec": str(sp.N(P, 12)),
            "M_min": str(m_min), "U": str(U),
            "certified": cert, "duality_gap": str(gap),
            "nucleons_budget_spent": f"{full}/{deg3}",
            "bond_values_at_optimum": xvals,
            "E1_LP_ge_P": bool(LPs >= P),
            "E2_LP_lt_U": lp < U,
            "E3_LP_gt_Mmin": lp > m_min,
            "symmetry_group_order": gsize if tris else 1,
            "orbits_edges_faces": [nEo, nFo] if tris else [0, 0],
            "seconds": round(time.time() - t0, 1),
        }
        rows.append(row)
        print(json.dumps(row), flush=True)
        HERE.with_name("results.json").write_text(json.dumps(rows, indent=1) + "\n")


if __name__ == "__main__":
    main()
