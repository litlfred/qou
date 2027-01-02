#!/usr/bin/env python3
"""Kratzer / scale-balance bond-curve check, bean qou-zf3c.

Preregistration: computations/benchmarks/PREREGISTRATION_kratzer_zf3c.md (committed first).
Prediction (derived, exact rational): omega_e x_e / B_e = 3 for every diatomic; alpha_e > 0.
Targets: NIST Chemistry WebBook, SRD 69, diatomic constants (Huber & Herzberg 1979 compilation),
ground states, cm^-1. Comparison only; never used in any proof. Exact rational arithmetic.
"""
import json
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

import sympy as sp

# --- derivation: Dunham coefficients of E(s) = K/s^2 - kappa/s about its minimum ---
x, K, kap = sp.symbols("x K kappa", positive=True)
s0 = 2 * K / kap
D = kap**2 / (4 * K)
E = sp.simplify((K / (s0 * (1 + x)) ** 2 - kap / (s0 * (1 + x)) + D) / D)
ser = sp.series(E, x, 0, 6).removeO()
c = [sp.nsimplify(sp.simplify(ser.coeff(x, k))) for k in range(6)]
a0 = c[2]
a1 = sp.Rational(c[3], a0)
a2 = sp.Rational(c[4], a0)
assert (a0, a1, a2) == (1, -2, 3), (a0, a1, a2)
# Dunham: Y20 = (3 B/2)(a2 - 5 a1^2 / 4); omega_e x_e = -Y20
pred = -F(3, 2) * (F(int(a2)) - F(5, 4) * F(int(a1)) ** 2)
assert pred == 3
# Y11 = (6 B^2/omega)(1 + a1) => alpha_e = -Y11 has sign of -(1+a1)
alpha_sign = -(1 + int(a1))
assert alpha_sign > 0

# --- targets (NIST WebBook SRD 69 / Huber-Herzberg), cm^-1: (omega_e x_e, B_e, alpha_e) ---
T = {
    "H2": ("121.336", "60.8530", "3.0622"),
    "HF": ("89.88", "20.9557", "0.798"),
    "HCl": ("52.8186", "10.593416", "0.307181"),
    "OH": ("84.8813", "18.9108", "0.7242"),
    "CO": ("13.28831", "1.93128087", "0.01750441"),
    "NO": ("14.100", "1.72016", "0.0182"),
    "N2": ("14.324", "1.998241", "0.017318"),
    "O2": ("11.981", "1.4376766", "0.01593"),
    "F2": ("11.236", "0.89019", "0.013847"),
    "Cl2": ("2.675", "0.24399", "0.00149"),
}
def _dec(q: F, digits: int = 30) -> str:
    """An exact rational as a decimal string truncated toward zero after `digits`
    fractional digits, by integer long division (no float64, no rounding mode)."""
    sign = "-" if q < 0 else ""
    n, d = abs(q.numerator), q.denominator
    whole, rem = divmod(n, d)
    frac = (rem * 10 ** digits) // d
    return f"{sign}{whole}.{frac:0{digits}d}"


rows = []
for m, (wx, b, al) in T.items():
    r = F(wx) / F(b)
    dev = r / pred - 1
    rows.append({"molecule": m, "ratio_obs": str(r), "ratio_obs_decimal": _dec(r),
                 "ratio_pred": 3, "rel_dev": str(dev), "rel_dev_decimal": _dec(dev),
                 "alpha_e_positive": F(al) > 0})
devs = sorted(abs(F(T[m][0]) / F(T[m][1]) / pred - 1) for m in T)
n = len(devs)
median = (devs[n // 2 - 1] + devs[n // 2]) / 2
o1 = median <= F(1, 2)
o2 = all(r["alpha_e_positive"] for r in rows)
from decimal import Decimal as _Dec
def _df(x):
    return _Dec(x.numerator) / _Dec(x.denominator)
for r in rows:
    print(f"{r['molecule']:4s} obs {_df(F(r['ratio_obs'])):7.3f}  pred 3  dev {_df(F(r['rel_dev'])):+.3f}  alpha_e>0 {r['alpha_e_positive']}")
print(f"median |ratio/3-1| = {_df(median):.4f}  O1 {'PASS' if o1 else 'FAIL'}  O2 {'PASS' if o2 else 'FAIL'}")
out = {"bean": "qou-zf3c", "route": "Kratzer from prop:rydberg-scale-balance",
       "dunham": {"a1": -2, "a2": 3}, "prediction": "omega_e x_e / B_e = 3",
       "source": "NIST Chemistry WebBook SRD 69 (Huber & Herzberg 1979)",
       "rows": rows, "median_abs_dev": str(median), "median_abs_dev_decimal": _dec(median), "O1_pass": o1, "O2_pass": o2}
Path(__file__).with_name("kratzer-zf3c.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "independent",
    reason="reads no value of q0: exact Kratzer rational/algebraic anharmonicity ratios against NIST constants"), script_path=__file__, engine="sympy", q0_anchor=False), indent=2) + "\n")
