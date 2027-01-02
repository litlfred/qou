#!/usr/bin/env python3
"""Normalised formation probability of 210,212,214Po in the equal-level limit (bean qou-o6v0).

Rule and predictions: PREREGISTRATION-polonium.md (committed first). Exact arithmetic. The needed S
are typed in from the 2026-12-23 note and enter the comparison only.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _HERE):
    sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from alpha_formation_budget_probe import brackets, dex, levels, singlet  # noqa: E402
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402

# Needed S with a flat interior and the nuclear Q (docs/audits/2026-12-23-alpha-barrier-radius.md).
NEEDED = {"210Po": sp.Rational("0.0091"), "212Po": sp.Rational("0.118"), "214Po": sp.Rational("0.172")}


def spread_share(shell: int) -> tuple[sp.Expr, int]:
    b, lv = brackets(shell), levels(shell, True)
    cap = sum(2 * j + 1 for _, j in lv)
    amp = sum(sp.sqrt((2 * j + 1) / cap * singlet(l, j) * b[l]) for l, j in lv)
    return amp**2 / sum(b.values()), int(cap / 2)


def main() -> int:
    d5, omega5 = spread_share(5)
    d6, omega6 = spread_share(6)

    def share(np_: int, nn: int) -> sp.Rational:
        return sp.Rational(np_ + nn + 1, (np_ + 1) * (nn + 1))

    # two protons in shell 5 carry 10 quanta, two neutrons in shell 6 carry 12
    s = {"210Po": share(10, 10) * d5 * d5, "212Po": share(10, 12) * d5 * d6,
         "214Po": share(10, 12) * d5 * d6 * sp.Rational(2 * (omega6 - 1), omega6)}
    rows = {k: {"S": str(sp.N(v, 12)), "needed": str(NEEDED[k]), "dex": str(sp.N(dex(v / NEEDED[k]), 6))}
            for k, v in s.items()}
    checks = {"D1_212_and_214_within_0.5_dex": all(abs(dex(s[k] / NEEDED[k])) < sp.Rational(1, 2)
                                                 for k in ("212Po", "214Po")),
              "D2_210_too_large_by_0.5_dex": dex(s["210Po"] / NEEDED["210Po"]) > sp.Rational(1, 2)}
    out = {"id": "alpha-formation-polonium-equal-level", "bean": "qou-o6v0",
           "prereg": "PREREGISTRATION-polonium.md", "pair_places": {"shell5": omega5, "shell6": omega6},
           "share": {"10+10": str(share(10, 10)), "10+12": str(share(10, 12))}, "rows": rows,
           "checks": {k: bool(v) for k, v in checks.items()}}
    (_HERE / "polonium-equal-level.witness.json").write_text(
        json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="sympy", q0_anchor="proton"), indent=1) + "\n", encoding="utf-8")
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
