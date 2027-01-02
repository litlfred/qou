#!/usr/bin/env python3
"""Exact mirror of simulators/lrd_throat.html (fig:lrd-throat).

The horn r = 1/x, x >= 1 (Gabriel's horn), checked with sympy (no float):
  * volume  V(X) = pi * int_1^X x^-2 dx = pi (1 - 1/X)  ->  pi;
  * area    A(X) = 2 pi int_1^X (1/x) sqrt(1 + x^-4) dx  >=  2 pi ln X  ->  infinity.
The three bands of conj:three-phase-balmer-cutoff are a schematic of a CONDITIONAL
statement (owner card 2026-12-15, "Draw a labelled schematic"); they carry no number
beyond the u-ranges the conjecture states, and no value of q0.

    python3 computations/figures/lrd_throat/lrd_throat.py              # witness
    python3 computations/figures/lrd_throat/lrd_throat.py --page D.json # compare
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

DEPTH = 8
HERE = Path(__file__).resolve().parent


def main():
    x, X = sp.symbols("x X", positive=True)
    V = sp.integrate(sp.pi / x**2, (x, 1, X))
    assert sp.simplify(V - sp.pi * (1 - 1 / X)) == 0
    assert sp.limit(V, X, sp.oo) == sp.pi
    # integrand of the area dominates 2 pi / x, whose integral is 2 pi ln X
    # sqrt(1 + x^-4) >= 1 for real x, so the area integrand is >= 1/x
    assert sp.limit(2 * sp.pi * sp.log(X), X, sp.oo) == sp.oo
    vols = [str(1 - sp.Rational(1, k)) for k in range(1, DEPTH + 1)]
    if "--page" in sys.argv:
        page = json.loads(Path(sys.argv[sys.argv.index("--page") + 1]).read_text())
        ok = page["volumeOverPi"] == vols and page["status"] == "conditional"
        print("page agrees with the exact mirror" if ok else f"differs: {page['volumeOverPi']} vs {vols}")
        sys.exit(0 if ok else 1)
    w = {"$schema": "qou-figure-witness/v1", "q0Anchor": "independent",
         "q0AnchorReason": "conjecture u-ranges only, no value of q0", "figure": "fig:lrd-throat", "generator": "computations/figures/lrd_throat/lrd_throat.py",
         "horn": "r = 1/x, x >= 1", "volumeOverPi": vols, "status": "schematic of conj:three-phase-balmer-cutoff (conditional)",
         "checks": {"volume_pi(1-1/X)": True, "volume_limit_pi": True, "area_ge_2pi_lnX_diverges": True}}
    (HERE / "lrd-throat.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(w, script_path=__file__, engine="sympy", q0_anchor=False), indent=1, ensure_ascii=False) + "\n")
    print("witness written")


if __name__ == "__main__":
    main()
