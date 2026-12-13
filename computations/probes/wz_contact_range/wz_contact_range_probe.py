#!/usr/bin/env python3
"""Can the electroweak mass map 2P_m supply the W/Z contact range? (bean qou-7kxf)

Exact throughout: sympy for the symbolic Laurent identity, fractions.Fraction for every value at
the proton-pinned q0 (taken as the exact rational of its published 50-digit string). No floating
point, no precision setting. Measured values (PDG 2024 m_W, m_pi+-) enter ONLY the comparison column.
Preregistration: PREREGISTRATION.md.
"""
import json
import os
from fractions import Fraction
from math import comb

import sympy as sp
from qou_substrate.constants import Q_50_DIGIT_STR

HERE = os.path.dirname(os.path.abspath(__file__))


def twoP_sym(m, h):
    return sum(sp.binomial(m + j, 2 * j) * h ** (2 * j) for j in range(m + 1))


def twoP(m, h):
    return sum(comb(m + j, 2 * j) * h ** (2 * j) for j in range(m + 1))


def dec(x, digits=20):
    """Exact Fraction -> decimal string by integer arithmetic (display only)."""
    sign = "-" if x < 0 else ""
    x = abs(x)
    ip = x.numerator // x.denominator
    frac = (x - ip) * 10 ** digits
    return f"{sign}{ip}.{frac.numerator // frac.denominator:0{digits}d}"


def main():
    q = sp.symbols("q", positive=True)
    ident_ok = all(
        sp.expand((q + 1 / q) * twoP_sym(m, q - 1 / q) - (q ** (2 * m + 1) + q ** (-(2 * m + 1)))) == 0
        for m in range(41))

    q0 = Fraction(Q_50_DIGIT_STR)
    h0 = q0 - 1 / q0
    vals = {m: twoP(m, h0) for m in range(0, 80)}
    laurent_exact_at_q0 = all((q0 + 1 / q0) * vals[m] == q0 ** (2 * m + 1) + q0 ** (-(2 * m + 1))
                              for m in range(0, 80))

    # comparison only (PDG 2024): m_W = 80.3692 GeV, m_pi+- = 139.57039 MeV
    R = Fraction("80369.2") / Fraction("139.57039")
    dm = next(s for s in range(1, 80) if vals[s] / vals[0] >= R)
    # Lean bound slot_ratio_le: ratio over s slots <= 2 q^{2s}; smallest s it allows.
    s_bound = next(s for s in range(1, 80) if 2 * q0 ** (2 * s) >= R)

    res = {
        "bean": "qou-7kxf",
        "q0_proton_pin": Q_50_DIGIT_STR,
        "arithmetic": "exact (sympy symbolic; Fraction at q0)",
        "claim1_laurent_identity_m0_to_40": ident_ok,
        "laurent_identity_exact_at_q0_m0_to_79": laurent_exact_at_q0,
        "twoP_m_at_q0": {m: dec(vals[m]) for m in range(0, 6)},
        "claim2_span_2P4_over_2P0": dec(vals[4] / vals[0]),
        "ratio_2P3_over_2P2": dec(vals[3] / vals[2]),
        "comparison_only": {
            "R_mW_over_mpi_PDG2024": dec(R, 9),
            "linear_strand_law_k": dec(R, 3),
            "exponential_slot_law_min_gap_from_m0": dm,
            "smallest_s_allowed_by_lean_bound_2q^2s_ge_R": s_bound,
            "electroweak_W_slot": 2,
        },
    }
    with open(os.path.join(HERE, "wz_contact_range_results.json"), "w") as fh:
        json.dump(res, fh, indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
