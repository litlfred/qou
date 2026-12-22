#!/usr/bin/env python3
"""
symmetry_energy_routes_probe.py -- what the two derivation routes for the nuclear symmetry
energy give, with no fitted constant (owner 2026-12-01, #10765: "need derivation").

Lean first: QOU/Nuclear/SymmetryEnergyShape.lean (complete_graph_sym_coeff,
normalised_ratio_scale_invariant, braid_channel_needed_writhe), with
QOU/Nuclear/IsospinWeightMultiplicity.lean and QOU/Nuclear/IsospinTwistWrithe.lean (#9747).

ROUTE 1 (block multiplicity, qou-o8lo). The weight count C(N,k) of the T_z sector is the
normaliser of the sector state, so it cancels from R^_k = phi(1) phi(W^dag W)/phi(W)^2
(normalised_ratio_scale_invariant). Inside the adopted M(W) it contributes 0 as an additive
term. The only corpus energy map for it is the ASSUMED log law B += alpha ln(count). Its
Gaussian (weight_le) gives alpha * 2 T_z^2/N, N = 3A, i.e. (2 alpha/3) T^2/A. This probe
prints that number, labelled ASSUMED.

ROUTE 2 (non-gamma-gamma words, qou-qve5). The braid-channel coefficient is kappa e/(N(N-1)).
It reaches c/A only if e >= 3c(3A-1)/kappa (braid_channel_needed_writhe). This probe prints
the writhe that would be needed, per nucleon, against the chain bound |e| <= A - 1.

COMPARISON ONLY: the classical Weizsaecker coefficient per T^2, 4 a_sym/A with a_sym ~ 23 MeV
(the lead's ~93/A), is a fitted textbook constant. It is used only to state the ratio and is
never fed back.
"""
from __future__ import annotations

import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
sys.path.insert(0, str(COMP / "substrate"))
sys.path.insert(0, str(COMP))
import _path_bridge  # noqa: F401,E402

from _precision import set_compute_dps  # noqa: E402
from q_parameter import Q_50_DIGIT_STR, q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

set_compute_dps(60)
CLASSICAL_PER_T2_TIMES_A_COMPARISON = mp.mpf(4) * mp.mpf(23)  # 4 a_sym, a_sym ~ 23 MeV: COMPARISON ONLY


def main() -> int:
    q = q_at(60)
    alpha = mp.mpf(M_E_MEV) * 8 * mp.catalan          # ruled log-law unit (#9685)
    kappa = 2 * alpha * mp.log(q)                      # ruled full-twist coefficient (#9706)
    c = CLASSICAL_PER_T2_TIMES_A_COMPARISON

    route1_assumed = 2 * alpha / 3                     # (2 alpha/3) T^2/A, ASSUMED log-law map
    route1_in_M = mp.mpf(0)                            # count cancels in R^ (Lean)
    route2_bound = 2 * kappa / 9                       # |coeff| <= 2 kappa/(9A), any bond signs
    out = {}
    for A in (16, 56, 120, 208):
        e_needed = 3 * c * (3 * A - 1) / kappa
        out[str(A)] = {"writhe_needed": mp.nstr(e_needed, 8),
                       "writhe_needed_per_nucleon": mp.nstr(e_needed / A, 6),
                       "chain_writhe_max": A - 1}
    print(f"alpha = {mp.nstr(alpha, 12)} MeV, kappa = {mp.nstr(kappa, 12)} MeV")
    print(f"ROUTE 1 inside M(W): {route1_in_M} (count cancels in the normalised ratio)")
    print(f"ROUTE 1 ASSUMED log-law map: {mp.nstr(route1_assumed, 8)} T^2/A MeV; "
          f"classical/route1 = {mp.nstr(c / route1_assumed, 6)}")
    print(f"ROUTE 2 braid-channel bound: {mp.nstr(route2_bound, 8)} T^2/A MeV; "
          f"classical/bound = {mp.nstr(c / route2_bound, 6)}")
    for A, v in out.items():
        print(f"  A = {A}: writhe needed {v['writhe_needed']} ({v['writhe_needed_per_nucleon']} per nucleon); "
              f"chain max {v['chain_writhe_max']}")

    wb = WitnessBuilder("symmetry-energy-routes", engine="mpmath")
    wb.set_description("Symmetry-energy derivation routes (block multiplicity; non-gamma-gamma words): "
                       "what each gives per T^2/A, with no fitted constant. Classical value is comparison only.")
    # Homogeneity of R^ = phi(1) phi(W^dag W)/phi(W)^2, evaluated: scaling the normaliser by
    # the sector count C(N,k) rescales phi by 1/C, and ln R^ must not move.
    phi1, phiWW, phiW = mp.mpf(3), mp.mpf(7), mp.mpf(2)
    log_r = mp.log(phi1 * phiWW / phiW ** 2)
    shifts = [abs(mp.log((phi1 / n) * (phiWW / n) / (phiW / n) ** 2) - log_r)
              for n in (mp.binomial(3 * A, 3 * A // 2) for A in (16, 56, 120, 208))]
    wb.add_assertion("route1_count_cancels_in_M", computed=mp.nstr(max(shifts), 20), expected="0",
                     tolerance="1e-50", source="normalised_ratio_scale_invariant (Lean), at sample traces")
    for k, v in {
        "alpha_MeV": mp.nstr(alpha, 20), "kappa_MeV": mp.nstr(kappa, 20),
        "route1_in_M_per_T2_over_A_MeV": "0",
        "route1_assumed_logcount_per_T2_over_A_MeV": mp.nstr(route1_assumed, 20),
        "route1_assumed_status": "ASSUMED energy map B += alpha ln(count); not derived",
        "route2_braid_bound_per_T2_over_A_MeV": mp.nstr(route2_bound, 20),
        "route2_writhe_needed": out,
        "comparison_classical_per_T2_over_A_MeV": mp.nstr(c, 6),
        "comparison_status": "4 a_sym with a_sym ~ 23 MeV (Weizsaecker, fitted): comparison only, never fed back",
        "ratio_classical_over_route1_assumed": mp.nstr(c / route1_assumed, 10),
        "ratio_classical_over_route2_bound": mp.nstr(c / route2_bound, 10),
    }.items():
        wb.add_data(k, v)
    wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})  # q_at() serves the proton pin
    return 0


if __name__ == "__main__":
    sys.exit(main())
