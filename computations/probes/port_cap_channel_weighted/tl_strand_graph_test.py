#!/usr/bin/env python3
"""Addendum B: strand-tree vs strand-cycle bonds on three nucleons (exact, Z[q, q^-1])."""
from __future__ import annotations

import json
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # noqa: E402  (mpf JSON encoder ratchet)
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import tl_star_saturation_probe as P  # noqa: E402

CASES = {
    "T_tree": [(0, 3), (4, 6), (1, 7)],
    "T_cycle": [(0, 3), (3, 6), (0, 6)],
    "T_repeat": [(0, 3), (0, 3)],
}


def main():
    n = 9
    lnd = mp.log(P.Q0 + 1 / P.Q0)
    out = {}
    for name, bonds in CASES.items():
        for sign, arm in ((1, "positive_band"), (-1, "negative_band")):
            x = {P.identity(n): P.ONE}
            for c, t in bonds:
                x = P.emul(n, x, P.band(n, c, t, sign))
            tn = P.trace_num(n, x)
            # exact test: is tn == d^(n - r) for some integer r?
            r_exact = [r for r in range(0, len(bonds) + 1) if tn == P.ppow(P.DLOOP, n - r)]
            L = -mp.log(P.peval(tn, P.Q0) / P.peval(P.DLOOP, P.Q0) ** n)
            print(f"{name} {arm}: L/ln d = {mp.nstr(L / lnd, 20)}  exact tr = d^-r for r in {r_exact}")
            out[f"{name}_{arm}"] = {"bonds": bonds, "L_over_lnd": mp.nstr(L / lnd, 30),
                                    "exact_r": r_exact,
                                    "trace_numerator_laurent": {str(e): c for e, c in sorted(tn.items())}}
    from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
    out.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
                 "q0AnchorReason": "evaluates at the saturation probe's Q0 (proton pin)"})
    (HERE / "tl-strand-graph.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
