#!/usr/bin/env python3
"""Exact mirror of simulators/bring_branch_point.html (fig:bring-tessellation-at-branch-point).

Owner card 2026-12-15, "Compute a true branch point". Bring's surface
S: x0+..+x4 = 0, sum x^2 = 0, sum x^3 = 0 in P^4, projected by z = x0/x1 (degree 6).
Checked here with sympy (no float):
  1. The fibre over z is the set of orderings of the roots of the colour cubic
     X^3 - e1 X^2 + e2 X - e3 in (x2, x3, x4); its discriminant is
     Delta(z) = -(16z^6 + 24z^5 + 35z^4 + 50z^3 + 35z^2 + 24z + 16),
     squarefree of degree 6 with nonzero leading coefficient: six branch values, none at z = oo.
  2. Riemann-Hurwitz: 2g - 2 = 6 = 6(-2) + R gives R = 18 = 6 branch values x 3 simple
     ramification points (over z_c two roots collide, the 6 orderings become 3 points).
  3. The ramification points over z_c with x2 = x3 are the fixed points of the transposition
     (2 3): the resultant in x2 of the conditions x2 = x3 is 72 * (the same sextic), and over each
     root the common solution x2 is unique, so (2 3) fixes exactly 6 points.
  4. On the regular map {5,4} (24 pentagons, 60 edges, 30 vertices, rotation group S5 of order
     120; cited, kattan2024, weber2005) a point with nontrivial stabiliser is a face centre (C5),
     a vertex (C4, whose involution is a double transposition) or an edge midpoint (C2). A
     transposition is not the square of a 4-cycle, so its 6 fixed points are edge midpoints;
     10 transpositions x 6 = 60 = every edge midpoint once. So p is an edge midpoint.
  5. The (2,4,5) characteristic triangle with its right angle at p: cosh^2(pV) = (3 + sqrt5)/4,
     cosh^2(pF) = (5 + sqrt5)/5, cosh(FV) = cot(pi/5) (hyperbolic right-triangle trigonometry).

    python3 computations/figures/bring_branch_point/bring_branch_point.py              # witness
    python3 computations/figures/bring_branch_point/bring_branch_point.py --page D.json # compare
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json
import sys
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
z, x2, X = sp.symbols("z x2 X")
SEXTIC = [16, 24, 35, 50, 35, 24, 16]  # z^6 .. z^0


def compute():
    # 1. colour cubic over z (chart x1 = 1, x0 = z): power sums of (x2, x3, x4)
    s1, s2, s3 = -(1 + z), -(1 + z**2), -(1 + z**3)
    e1 = s1
    e2 = sp.expand((s1**2 - s2) / 2)
    e3 = sp.expand((s1**3 - 3 * s1 * s2 + 2 * s3) / 6)
    delta = sp.Poly(sp.discriminant(X**3 - e1 * X**2 + e2 * X - e3, X), z)
    sextic = sp.Poly(sum(c * z ** (6 - i) for i, c in enumerate(SEXTIC)), z)
    assert delta == -sextic, delta
    assert sp.discriminant(sextic, z) != 0          # squarefree: six distinct branch values
    assert sextic.LC() != 0                          # no branch value at z = oo
    # 2. Riemann-Hurwitz
    g, deg = 4, 6
    R = (2 * g - 2) - deg * (-2)
    assert R == 18 == 6 * 3
    # 3. fixed points of (2 3): x3 = x2, x4 = -(z + 1 + 2 x2)
    x4 = -(z + 1 + 2 * x2)
    p2 = sp.Poly(sp.expand(z**2 + 1 + 2 * x2**2 + x4**2), x2)
    p3 = sp.Poly(sp.expand(z**3 + 1 + 2 * x2**3 + x4**3), x2)
    res = sp.factor(sp.resultant(p2.as_expr(), p3.as_expr(), x2))
    assert sp.expand(res - 72 * sextic.as_expr()) == 0, res
    # unique common x2 over each root: the degree-1 subresultant's leading coefficient is a unit mod the sextic
    sub = sp.subresultants(p2.as_expr(), p3.as_expr(), x2)
    lin = [s for s in sub if sp.degree(s, x2) == 1][0]
    lc = sp.Poly(lin, x2).LC()
    assert sp.gcd(sp.Poly(lc, z), sextic).degree() == 0
    fixed_23 = 6
    # 4. counting on {5,4}
    order, F, E, V = 120, 24, 60, 30
    assert (F, E, V) == (order // 5, order // 2, order // 4) and V - E + F == 2 - 2 * g
    assert 10 * fixed_23 == E                         # transpositions x fixed points = edges
    assert 15 * 2 == V                                # double transpositions fix the 30 vertices
    # 5. characteristic triangle (angles pi/2 at p, pi/4 at V, pi/5 at F)
    cpv2 = sp.nsimplify(sp.cos(sp.pi / 5) ** 2 / sp.sin(sp.pi / 4) ** 2)
    cpf2 = sp.nsimplify(sp.cos(sp.pi / 4) ** 2 / sp.sin(sp.pi / 5) ** 2)
    assert sp.simplify(cpv2 - (3 + sp.sqrt(5)) / 4) == 0
    assert sp.simplify(cpf2 - (5 + sp.sqrt(5)) / 5) == 0
    # cosh(FV) = cot(pi/5) cot(pi/4), and cosh FV = cosh pV cosh pF (Pythagoras)
    assert sp.simplify((cpv2 * cpf2) - sp.cot(sp.pi / 5) ** 2) == 0
    return {
        "sextic": [str(c) for c in SEXTIC],
        "deltaIsMinusSextic": True,
        "ramificationTotal": R, "branchValues": 6, "pointsPerBranchValue": 3,
        "fixedPointsOfTransposition": fixed_23,
        "map": {"faces": F, "edges": E, "vertices": V, "genus": g},
        "cosh2_pV": ["3/4", "1/4"],   # a + b sqrt5
        "cosh2_pF": ["1", "1/5"],
        "cot2_pi5": [str(sp.nsimplify(sp.expand(sp.cot(sp.pi / 5) ** 2)))],
    }


def main():
    mine = compute()
    if "--page" in sys.argv:
        page = json.loads(Path(sys.argv[sys.argv.index("--page") + 1]).read_text())
        bad = 0
        for k in ("sextic", "ramificationTotal", "branchValues", "pointsPerBranchValue",
                  "fixedPointsOfTransposition", "map", "cosh2_pV", "cosh2_pF"):
            if mine[k] != page.get(k):
                print(f"{k}: {mine[k]} vs {page.get(k)}"); bad += 1
        print("page agrees with the exact mirror" if not bad else f"{bad} differences")
        sys.exit(1 if bad else 0)
    witness = {"$schema": "qou-figure-witness/v1", "q0Anchor": "independent",
         "q0AnchorReason": "exact algebraic identities with no q; q0 is not read", "figure": "fig:bring-tessellation-at-branch-point",
               "generator": "computations/figures/bring_branch_point/bring_branch_point.py",
               "construction": "p = a ramification point of z = x0/x1 on Bring's surface (x2 = x3), an edge midpoint of {5,4}",
               "illustrative": "no parameter; which of the six fixed points of (2 3) is drawn is a choice of edge",
               **mine}
    (HERE / "bring-branch-point.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(witness, script_path=__file__, engine="sympy", q0_anchor=False), indent=1, ensure_ascii=False) + "\n")
    print("witness written; exact identities verified")


if __name__ == "__main__":
    main()
