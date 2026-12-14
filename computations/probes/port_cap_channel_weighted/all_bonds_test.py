"""Addendum D: every available bond in the deuteron (exact TL expansion). Preregistered in PREREGISTRATION.md."""
from __future__ import annotations

import json
from pathlib import Path

import mpmath as mp

import tl_star_saturation_probe as P

HERE = Path(__file__).resolve().parent
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()


def word_trace(n, bonds, sign):
    x = {P.identity(n): P.ONE}
    for c, t in bonds:
        x = P.emul(n, x, P.band(n, c, t, sign))
    return P.trace_num(n, x)


def main():
    n = 6
    bonds = sorted((a, b) for a in range(3) for b in range(3, 6))
    q0 = mp.mpf("1.1099785827513808")  # proton pin, display only
    d = q0 + 1 / q0
    out = {"case": "deuteron all 9 bonds", "bonds": bonds, "r": 5, "c": 4}
    for sign in (1, -1):
        T = word_trace(n, bonds, sign)
        val = P.peval(T, q0) / d ** n
        L = -mp.log(mp.mpc(val))
        key = "positive" if sign > 0 else "negative"
        out[key] = {"T": {str(k): v for k, v in sorted(T.items())}, "L_over_lnd": mp.nstr(L / mp.log(d), 20)}
        print(key, sorted(T.items()), mp.nstr(L / mp.log(d), 12))
    (HERE / "all-bonds-deuteron.witness.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
