"""Addendum D: every available bond in the deuteron (exact TL expansion). Preregistered in PREREGISTRATION.md."""
from __future__ import annotations

import json
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # noqa: E402  (mpf JSON encoder ratchet)
from pathlib import Path

import mpmath as mp

import tl_star_saturation_probe as P

HERE = Path(__file__).resolve().parent
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import Q_MP  # noqa: E402
set_compute_dps()


def word_trace(n, bonds, sign):
    x = {P.identity(n): P.ONE}
    for c, t in bonds:
        x = P.emul(n, x, P.band(n, c, t, sign))
    return P.trace_num(n, x)


def main():
    n = 6
    bonds = sorted((a, b) for a in range(3) for b in range(3, 6))
    q0 = Q_MP  # proton pin, display only (full precision; reference-literal ratchet)
    d = q0 + 1 / q0
    out = {"case": "deuteron all 9 bonds", "bonds": bonds, "r": 5, "c": 4}
    for sign in (1, -1):
        T = word_trace(n, bonds, sign)
        val = P.peval(T, q0) / d ** n
        L = -mp.log(mp.mpc(val))
        key = "positive" if sign > 0 else "negative"
        out[key] = {"T": {str(k): v for k, v in sorted(T.items())}, "L_over_lnd": mp.nstr(L / mp.log(d), 20)}
        print(key, sorted(T.items()), mp.nstr(L / mp.log(d), 12))
    from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
    out.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
                 "q0AnchorReason": "reads Q_MP (proton pin) for display"})
    (HERE / "all-bonds-deuteron.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
