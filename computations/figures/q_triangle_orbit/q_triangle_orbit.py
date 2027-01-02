#!/usr/bin/env python3
"""Exact mirror of simulators/q_triangle_orbit.html (fig:q-triangle-orbit).

Recomputes, with sympy Rationals only, every algebraic value the page draws:
the relation V^3 = 1 + h^2 V - h^2 V^2 for V = T_1 T_2^{-1} in the Hecke algebra
H_3(q) (checked in the 6-dimensional regular representation, symbolic in q),
the orbit V^k = A_k + B_k V + C_k V^2, the fixed point and cos(theta).
theta = arccos(cos theta) is kept symbolic and evaluated (sympy evalf) only for the display string.

    python3 computations/figures/q_triangle_orbit/q_triangle_orbit.py            # write the witness
    python3 computations/figures/q_triangle_orbit/q_triangle_orbit.py --page D.json  # compare with the page's getData

The q values are illustrative rationals in 1/phi < q < phi; q0 is never used.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import itertools
import json
import sys
from pathlib import Path

import sympy as sp

QS = [sp.Integer(1), sp.Rational(6, 5), sp.Rational(4, 3), sp.Rational(3, 2)]
STEPS = 6
HERE = Path(__file__).resolve().parent


def hecke_relation_holds():
    """V^3 - h^2 V^2 + h^2 V - 1 = 0 for V = T_1 T_2^{-1} in H_3(q), q symbolic.

    Basis T_w, w in S_3; left multiplication by T_s: T_s T_w = T_{sw} if l(sw) > l(w),
    else (q - q^{-1}) T_w + T_{sw}  (quadratic relation T_s^2 = (q - q^{-1}) T_s + 1).
    """
    q = sp.symbols("q", positive=True)
    W = list(itertools.permutations(range(3)))
    idx = {w: i for i, w in enumerate(W)}

    def length(w):
        return sum(1 for i in range(3) for j in range(i + 1, 3) if w[i] > w[j])

    def left(s):  # s = 0 or 1, the transposition (s, s+1) acting on positions of values
        M = sp.zeros(6, 6)
        for w in W:
            sw = tuple((s + 1 if x == s else s if x == s + 1 else x) for x in w)
            if length(sw) > length(w):
                M[idx[sw], idx[w]] += 1
            else:
                M[idx[w], idx[w]] += q - 1 / q
                M[idx[sw], idx[w]] += 1
        return M

    T1, T2 = left(0), left(1)
    T2inv = T2 - (q - 1 / q) * sp.eye(6)  # from T^2 = hT + 1: T^{-1} = T - h
    assert sp.simplify(T2 * T2inv - sp.eye(6)) == sp.zeros(6, 6)
    V = T1 * T2inv
    h2 = (q - 1 / q) ** 2
    R = V**3 - (sp.eye(6) + h2 * V - h2 * V**2)
    return sp.simplify(R) == sp.zeros(6, 6)


def h2(q):
    return (q - 1 / q) ** 2


def orbit(H, K):
    v = (sp.Integer(1), sp.Integer(0), sp.Integer(0))
    out = [v]
    for _ in range(K):
        A, B, C = v
        v = (C, A + H * C, B - H * C)
        out.append(v)
    return out


def panel(q, K=STEPS):
    H = h2(q)
    assert H < 1, f"q = {q} outside 1/phi < q < phi"
    pts = orbit(H, K)
    assert all(sum(p) == 1 for p in pts)
    a = 1 / (H + 3)
    F = (a, a * (H + 1), a)
    assert (F[2], F[0] + H * F[2], F[1] - H * F[2]) == F  # fixed point of the step
    c = -(1 + H) / 2
    th = sp.acos(c)
    return {
        "q": str(q), "h2": str(H), "cosTheta": str(c), "fixedPoint": [str(x) for x in F],
        "orbit": [[str(x) for x in p] for p in pts],
        "thetaDeg": str((th * 180 / sp.pi).evalf(30)), "closesAt3": pts[3] == pts[0],
    }


def main():
    assert hecke_relation_holds(), "V^3 = 1 + h^2 V - h^2 V^2 fails in H_3(q)"
    panels = [panel(q) for q in QS]
    assert panels[0]["closesAt3"] and not any(p["closesAt3"] for p in panels[1:])
    if "--page" in sys.argv:
        page = json.loads(Path(sys.argv[sys.argv.index("--page") + 1]).read_text())
        bad = 0
        for mine, theirs in zip(panels, page["panels"]):
            for k in ("q", "h2", "cosTheta", "fixedPoint", "orbit", "closesAt3"):
                if mine[k] != theirs[k]:
                    print(f"q={mine['q']}: {k} differs: {mine[k]} vs {theirs[k]}"); bad += 1
            if abs(sp.Float(mine["thetaDeg"], 30) - sp.Float(repr(theirs["thetaDeg"]), 30)) > sp.Rational(1, 10**9):
                print(f"q={mine['q']}: theta differs"); bad += 1
        print("page agrees with the exact mirror" if not bad else f"{bad} differences")
        sys.exit(1 if bad else 0)
    witness = {
        "$schema": "qou-figure-witness/v1", "q0Anchor": "independent",
         "q0AnchorReason": "illustrative rational q in 1/phi < q < phi; q0 is not read", "figure": "fig:q-triangle-orbit",
        "generator": "computations/figures/q_triangle_orbit/q_triangle_orbit.py",
        "checks": {"V3_relation_in_H3_regular_rep": True, "A+B+C=1": True, "closes_at_3_only_at_q=1": True},
        "illustrative": "every q is an illustrative rational in 1/phi < q < phi; q0 is not used",
        "panels": panels,
    }
    (HERE / "q-triangle-orbit.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(witness, script_path=__file__, engine="sympy", q0_anchor=False), indent=1, ensure_ascii=False) + "\n")
    print("witness written; V^3 relation verified symbolically")


if __name__ == "__main__":
    main()
