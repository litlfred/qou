#!/usr/bin/env python3
"""Exact mirror of simulators/affine_causal_cone.html (fig:affine-causal-cone).

def:information-speed-of-light: c_q = q^{-1} / hbar_q with hbar_q = 1 - q^{-1}.
Checked with sympy (no float): c_q = 1/(q - 1) as rational functions of q; at each
illustrative q the fibres reached after t ticks are |x| <= c_q t, so their number is
2 floor(c_q t) + 1 (capped by the drawn lattice |x| <= 8).

    python3 computations/figures/affine_causal_cone/affine_causal_cone.py              # witness
    python3 computations/figures/affine_causal_cone/affine_causal_cone.py --page D.json # compare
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

QS = [sp.Rational(3, 2), sp.Integer(2), sp.Integer(3)]
XR, T = 8, 6
HERE = Path(__file__).resolve().parent


def main():
    q = sp.symbols("q", positive=True)
    assert sp.simplify((1 / q) / (1 - 1 / q) - 1 / (q - 1)) == 0
    panels = []
    for qq in QS:
        hb, qi = 1 - 1 / qq, 1 / qq
        c = qi / hb
        assert c == 1 / (qq - 1)
        reach = [min(2 * sp.floor(c * t) + 1, 2 * XR + 1) for t in range(T + 1)]
        panels.append({"q": str(qq), "hbar": str(hb), "coupling": str(qi), "c": str(c), "reachedPerTick": [int(r) for r in reach]})
    if "--page" in sys.argv:
        page = json.loads(Path(sys.argv[sys.argv.index("--page") + 1]).read_text())
        bad = sum(1 for a, b in zip(panels, page["panels"]) if a != b)
        print("page agrees with the exact mirror" if not bad else f"{bad} panels differ")
        sys.exit(1 if bad else 0)
    w = {"$schema": "qou-figure-witness/v1", "q0Anchor": "independent",
         "q0AnchorReason": "illustrative q = 3/2, 2, 3 only; q0 is not read", "figure": "fig:affine-causal-cone",
         "generator": "computations/figures/affine_causal_cone/affine_causal_cone.py",
         "illustrative": "q = 3/2, 2, 3 are illustrative; q0 is not used", "panels": panels}
    (HERE / "affine-causal-cone.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(w, script_path=__file__, engine="sympy", q0_anchor=False), indent=1, ensure_ascii=False) + "\n")
    print("witness written; c_q = 1/(q - 1) verified")


if __name__ == "__main__":
    main()
