#!/usr/bin/env python3
"""Exact mirror of simulators/q_parallel_transport.html (fig:q-parallel-transport).

Construction (owner card 2026-12-15, "Hyperbolic triangle of V orbit"): the turning angle
theta(q) of V = s0 s1^-1 in H_3(q), cos theta = -(1 + h^2)/2, h^2 = (q - 1/q)^2, is read
as the exterior angle of a regular geodesic triangle in the hyperbolic plane (K = -1).
Checked here with sympy Rationals (no float):
  cos alpha = (1 + h^2)/2 for the interior angle alpha = pi - theta;
  cosh(edge) = cos alpha / (1 - cos alpha) = (1 + h^2)/(1 - h^2)  (law of cosines for angles);
  tanh^2(circumradius) = 4h^2/(3 + h^2), the Klein radius of the vertices, from
  sinh(edge/2) = sinh(R) sin(pi/3)  (right triangle: centre, vertex, edge midpoint).
sympy (symbolic arccos, evalf only for display) gives the area 3 theta - 2 pi (Gauss-Bonnet: the holonomy of the
Levi-Civita connection round the loop), which the page also measures by transporting a
frame numerically.

    python3 computations/figures/q_parallel_transport/q_parallel_transport.py              # witness
    python3 computations/figures/q_parallel_transport/q_parallel_transport.py --page D.json # compare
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

QS = [sp.Integer(1), sp.Rational(6, 5), sp.Rational(4, 3), sp.Rational(3, 2)]
HERE = Path(__file__).resolve().parent


def panel(q):
    H = (q - 1 / q) ** 2
    assert H < 1
    cos_theta = -(1 + H) / 2
    cos_alpha = (1 + H) / 2
    assert cos_alpha == -cos_theta
    cosh_edge = None if H == 0 else cos_alpha / (1 - cos_alpha)
    if cosh_edge is not None:
        assert cosh_edge == (1 + H) / (1 - H)
        # sinh^2(a/2) = (cosh a - 1)/2 ; sinh^2 R = sinh^2(a/2) / sin^2(pi/3) = sinh^2(a/2) * 4/3
        sinh2_R = (cosh_edge - 1) / 2 * sp.Rational(4, 3)
        tanh2_R = sinh2_R / (1 + sinh2_R)
    else:
        tanh2_R = sp.Integer(0)
    klein = 4 * H / (3 + H)
    assert sp.simplify(tanh2_R - klein) == 0, (q, tanh2_R, klein)
    th = sp.acos(cos_theta)
    area = 3 * th - 2 * sp.pi
    return {"q": str(q), "h2": str(H), "cosTheta": str(cos_theta), "cosAlpha": str(cos_alpha),
            "coshEdge": None if cosh_edge is None else str(cosh_edge), "kleinRadius2": str(klein),
            "areaDeg": str((area * 180 / sp.pi).evalf(30))}


def main():
    panels = [panel(q) for q in QS]
    if "--page" in sys.argv:
        page = json.loads(Path(sys.argv[sys.argv.index("--page") + 1]).read_text())
        bad = 0
        for mine, theirs in zip(panels, page["panels"]):
            for k in ("q", "h2", "cosTheta", "cosAlpha", "coshEdge", "kleinRadius2"):
                if mine[k] != theirs[k]:
                    print(f"q={mine['q']}: {k}: {mine[k]} vs {theirs[k]}"); bad += 1
            a = sp.Float(mine["areaDeg"], 30)
            if abs(a - sp.Float(repr(theirs["areaDeg"]), 30)) > sp.Rational(1, 10**9) or abs(a - sp.Float(repr(theirs["transportedTurnDeg"]), 30)) > sp.Rational(1, 10**5):
                print(f"q={mine['q']}: area/turn differ: {a} {theirs['areaDeg']} {theirs['transportedTurnDeg']}"); bad += 1
        print("page agrees with the exact mirror" if not bad else f"{bad} differences")
        sys.exit(1 if bad else 0)
    witness = {"$schema": "qou-figure-witness/v1", "q0Anchor": "independent",
         "q0AnchorReason": "illustrative rational q in 1/phi < q < phi; q0 is not read", "figure": "fig:q-parallel-transport",
               "generator": "computations/figures/q_parallel_transport/q_parallel_transport.py",
               "construction": "regular geodesic triangle in H^2 with interior angle pi - theta(q); holonomy = area (Gauss-Bonnet, cited)",
               "illustrative": "every q is an illustrative rational in 1/phi < q < phi; q0 is not used",
               "panels": panels}
    (HERE / "q-parallel-transport.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(witness, script_path=__file__, engine="sympy", q0_anchor=False), indent=1, ensure_ascii=False) + "\n")
    print("witness written; exact identities verified")


if __name__ == "__main__":
    main()
