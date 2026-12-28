"""Where production's extra faces come from (bean qou-6ldx). Preregistered in
PREREGISTRATION.md.

LP*(b): maximise sum_f y_f s.t. y_f <= x_e for each bond e of face f, sum_{e at v} x_e <= b,
0 <= x, y <= 1.  LP_mean: budget 3 and y_f <= (x_a + x_b + x_c)/3.  Both solved exactly over Q
by exact_lp.bounded_lp_min (certificate checked in Q), restricted to orbit-constant x, y under
the cluster's point group (an optimum averaged over the group stays optimal).
Usage: probe.py NUCLEUS MODE   with MODE = b=<p/q> or mean.  Results merge into results.json.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve()
sys.path.insert(0, str(HERE.parents[1] / "fractional_face_optimum"))
sys.path.insert(0, str(HERE.parents[1] / "face_port_sharing"))
sys.path.insert(0, str(HERE.parents[2]))
import sympy as sp  # noqa: E402

from probe import NUCLEI, cluster, triangles  # noqa: E402  (face_port_sharing)
from binding_block_multiplicative import _FCC_PORTS  # noqa: E402
from exact_lp import bounded_lp_min  # noqa: E402

import importlib.util  # noqa: E402
_spec = importlib.util.spec_from_file_location(
    "ffo", HERE.parents[1] / "fractional_face_optimum" / "probe.py")
_ffo = importlib.util.module_from_spec(_spec)
sys.argv, _argv = sys.argv[:1], sys.argv
_spec.loader.exec_module(_ffo)
sys.argv = _argv
symmetries = _ffo.symmetries


def solve(pts, nb, tris, budget, mean):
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
    fo, _ = orbits([tuple(sorted(t)) for t in tris],
                   lambda g, t: tuple(sorted(g[x] for x in t)))
    vo, _ = orbits(list(range(A)), lambda g, v: g[v])
    nE, nF = len(eo), len(fo)
    d = nE + nF
    c = [Fraction(0)] * nE + [Fraction(-len(fo[k])) for k in range(nF)]
    A_ub, b_ub = [], []
    for k in range(nF):
        u, v, w = fo[k][0]
        three = [eid[(u, v)], eid[(u, w)], eid[(v, w)]]
        if mean:
            row = [Fraction(0)] * d
            row[nE + k] = Fraction(3)
            for e in three:
                row[e] -= 1
            A_ub.append(row)
            b_ub.append(Fraction(0))
        else:
            for e in set(three):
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
        b_ub.append(budget)
    r = bounded_lp_min(c, A_ub, b_ub, lo=[Fraction(0)] * d, hi=[Fraction(1)] * d)
    return r, len(G)


def main():
    name, mode = sys.argv[1], sys.argv[2]
    mean = mode == "mean"
    budget = Fraction(3) if mean else Fraction(mode.split("=")[1])
    Z, N = next((z, n) for nm, z, n in NUCLEI if nm == name)
    A = Z + N
    pts, nb = cluster(A)
    tris = triangles(nb)
    eff = [max(_FCC_PORTS, len(n)) for n in nb]
    P = sum((3 * sp.Integer(eff[u] * eff[v] * eff[w]) ** sp.Rational(-1, 3)
             for u, v, w in tris), sp.Integer(0))
    t0 = time.time()
    r, g = solve(pts, nb, tris, budget, mean)
    lp = -r["primal_obj"]
    row = {"nucleus": name, "mode": mode, "budget": str(budget),
           "LP": str(lp), "LP_dec": str(sp.N(sp.Rational(lp.numerator, lp.denominator), 12)),
           "P_dec": str(sp.N(P, 12)),
           "LP_ge_P": bool(sp.Rational(lp.numerator, lp.denominator) >= P),
           "certified": r["certified"], "duality_gap": str(r["duality_gap"]),
           "symmetry_group_order": g, "seconds": round(time.time() - t0, 1)}
    print(json.dumps(row), flush=True)
    out = HERE.with_name("results.json")
    rows = json.loads(out.read_text()) if out.exists() else []
    rows = [x for x in rows if (x["nucleus"], x["mode"]) != (name, mode)] + [row]
    out.write_text(json.dumps(rows, indent=1) + "\n")


if __name__ == "__main__":
    main()
