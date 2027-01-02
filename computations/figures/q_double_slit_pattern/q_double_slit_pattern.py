#!/usr/bin/env python3
"""Exact mirror of simulators/q_double_slit_pattern.html (fig:q-double-slit-pattern).

rem:double-slit-massive-pattern with the spin-core terms set to zero
(Delta phi_xi = beta_xi = 0; they are not determined in the corpus):
    I_q(x) = cos^2(pi x / q) * sinc^2(pi x / (q r)),   x = d sin(theta)/lambda,  r = d/a.
Checked symbolically with sympy (no float):
  * I_q(x) = I_1(x / q): the pattern is the classical one stretched by q;
  * the cos^2 factor peaks (value 1) exactly at x = m q, the fringe centres;
  * the envelope vanishes at x = +-q r, so the order m = r (r an integer) is missing;
  * I_q(m q) = sinc^2(pi m / r), the same exact value for every q.

    python3 computations/figures/q_double_slit_pattern/q_double_slit_pattern.py              # witness
    python3 computations/figures/q_double_slit_pattern/q_double_slit_pattern.py --page D.json # compare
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

QS = [sp.Integer(1), sp.Rational(6, 5), sp.Rational(3, 2)]
RATIO = sp.Integer(3)
XMAX = sp.Integer(5)
HERE = Path(__file__).resolve().parent
x, q, r = sp.symbols("x q r", positive=True)


def I(xx, qq, rr):
    return sp.cos(sp.pi * xx / qq) ** 2 * (sp.sin(sp.pi * xx / (qq * rr)) / (sp.pi * xx / (qq * rr))) ** 2


def identities():
    assert sp.simplify(I(x, q, r) - I(x / q, 1, r)) == 0
    m = sp.symbols("m", integer=True)
    assert sp.simplify(sp.cos(sp.pi * m * q / q) ** 2 - 1) == 0
    assert sp.sin(sp.pi * (q * r) / (q * r)) == 0
    return True


def panel(qq):
    fr = [{"m": m, "x": str(m * qq)} for m in range(-12, 13) if abs(m * qq) <= XMAX]
    z = qq * RATIO
    missing = [f["m"] for f in fr if f["m"] != 0 and sp.Rational(f["x"]) / z in (1, -1)]
    heights = {f["m"]: str(sp.nsimplify(sp.limit(I(x, qq, RATIO), x, sp.Rational(f["x"])))) for f in fr if abs(f["m"]) <= 4}
    return {"q": str(qq), "fringeCentres": fr, "envelopeZeros": [str(-z), str(z)], "spacing": str(qq),
            "missingOrders": missing, "exactHeightsAtCentres": heights}


def main():
    assert identities()
    panels = [panel(qq) for qq in QS]
    h0 = panels[0]["exactHeightsAtCentres"]
    assert all(p["exactHeightsAtCentres"][k] == h0[k] for p in panels for k in p["exactHeightsAtCentres"]), "I_q(mq) must not depend on q"
    if "--page" in sys.argv:
        page = json.loads(Path(sys.argv[sys.argv.index("--page") + 1]).read_text())
        bad = 0
        for mine, theirs in zip(panels, page["panels"]):
            for k in ("q", "fringeCentres", "envelopeZeros", "spacing", "missingOrders"):
                if mine[k] != theirs[k]:
                    print(f"q={mine['q']}: {k}: {mine[k]} vs {theirs[k]}"); bad += 1
        print("page agrees with the exact mirror" if not bad else f"{bad} differences")
        sys.exit(1 if bad else 0)
    witness = {"$schema": "qou-figure-witness/v1", "q0Anchor": "independent",
         "q0AnchorReason": "illustrative q values only; q0 is not read", "figure": "fig:q-double-slit-pattern",
               "generator": "computations/figures/q_double_slit_pattern/q_double_slit_pattern.py",
               "model": "rem:double-slit-massive-pattern with Delta phi_xi = beta_xi = 0",
               "illustrative": "q = 1, 6/5, 3/2 and d/a = 3 are illustrative; no measured value enters",
               "checks": {"stretch_identity_I_q(x)=I_1(x/q)": True, "heights_at_centres_independent_of_q": True},
               "ratio": str(RATIO), "panels": panels}
    (HERE / "q-double-slit-pattern.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(witness, script_path=__file__, engine="sympy", q0_anchor=False), indent=1, ensure_ascii=False) + "\n")
    print("witness written; identities verified; heights", h0)


if __name__ == "__main__":
    main()
