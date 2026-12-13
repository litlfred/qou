#!/usr/bin/env python3
"""Can the electroweak mass map 2P_m supply the W/Z contact range? (bean qou-7kxf)

Exact sympy check of the Laurent identity, then 60-dps mpmath at the proton-pinned q0.
Measured values (PDG 2024 m_W, m_pi+-) enter ONLY the comparison column.
Preregistration: PREREGISTRATION.md.
"""
import json
import os

import mpmath as mp
import sympy as sp
from qou_substrate.constants import Q_50_DIGIT_STR

mp.mp.dps = 60
HERE = os.path.dirname(os.path.abspath(__file__))


def twoP_sym(m, h):
    return sum(sp.binomial(m + j, 2 * j) * h ** (2 * j) for j in range(m + 1))


def twoP(m, h):
    return mp.fsum(mp.binomial(m + j, 2 * j) * h ** (2 * j) for j in range(m + 1))


def main():
    q = sp.symbols("q", positive=True)
    ident_ok = all(
        sp.expand((q + 1 / q) * twoP_sym(m, q - 1 / q) - (q ** (2 * m + 1) + q ** (-(2 * m + 1)))) == 0
        for m in range(41))

    q0 = mp.mpf(Q_50_DIGIT_STR)
    h0 = q0 - 1 / q0
    vals = {m: twoP(m, h0) for m in range(0, 80)}
    span = vals[4] / vals[0]
    zw = vals[3] / vals[2]

    # comparison only (PDG 2024): m_W = 80.3692 GeV, m_pi+- = 139.57039 MeV
    R = mp.mpf("80369.2") / mp.mpf("139.57039")
    dm = next(s for s in range(1, 80) if vals[s] / vals[0] >= R)
    approx = mp.log(R) / (2 * mp.log(q0))

    res = {
        "bean": "qou-7kxf",
        "q0_proton_pin": Q_50_DIGIT_STR,
        "claim1_laurent_identity_m0_to_40": ident_ok,
        "twoP_m_at_q0": {m: mp.nstr(vals[m], 20) for m in range(0, 6)},
        "claim2_span_2P4_over_2P0": mp.nstr(span, 20),
        "ratio_2P3_over_2P2": mp.nstr(zw, 20),
        "comparison_only": {
            "R_mW_over_mpi_PDG2024": mp.nstr(R, 12),
            "linear_strand_law_k": mp.nstr(R, 6),
            "exponential_slot_law_min_gap_from_m0": dm,
            "ln_R_over_2ln_q0": mp.nstr(approx, 12),
            "electroweak_W_slot": 2,
        },
    }
    with open(os.path.join(HERE, "wz_contact_range_results.json"), "w") as fh:
        json.dump(res, fh, indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
