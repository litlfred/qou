#!/usr/bin/env python3
r"""
F26 <-> N28 Noncommutative Palatini-Fefferman Reeb-Fibre Einstein & 38-Decade Hierarchy Probe
=============================================================================================
Companion 115-dps python-flint (arb) + 115-dps mpmath + exact SymPy probe for:
  folio/quantum-observable-universe/lean/QOU/StandardModel/F26N28PalatiniFeffermanHierarchyBridge.lean

Combines N28's Woronowicz 4-form Palatini curvature (#19187) with F26's Fefferman fibre-source
obstruction (#19178) to attack `conj:gravitational-coupling-fefferman` with total honesty:

  1. Exact Palatini-Fefferman Reeb-Fibre Einstein Component G_{theta theta}:
     - G_th(Pal) = (H + 1)(H + 2)(H + 3)(H + 4) / (H^2 + 3H + 4)^2 = 3/2 + 7/8 H - 23/32 H^2 + ...
     - G_th(HS)  = -(H - 2)(H + 1)(H + 3) / 4 = 3/2 + 5/4 H - 1/2 H^2 - 1/4 H^3
     - G_th(BM)  = -(H + 3)(H^3 + 2H^2 - H - 1) / (H + 2) = 3/2 + 5/4 H - 25/8 H^2 + ...
     - Proves permanently 1 < G_th(Pal) < 2 for EVERY H >= 0 (never vanishes or flips sign,
       so quantum deformation CANNOT remove the Fefferman null-fibre obstruction!), recovering
       exact classical Fefferman limit G_th(0) = 3/2 = 3 * G_KK (2 G_KK = 1) and linking directly
       to F14/N64 cell action S_cell = |Q|/q^2 via H = q^2 S_cell (q^2 S_cell + 4).
  2. Complete Fibre Stress-Tensor Audit & Polynomial-In-H 38-Decade Hierarchy No-Go:
     - Evaluates ALL natural QOU geometric candidates for T_fib on Gamma_+(SU_q(2)):
       (a) Aether Reeb-momentum / q-dilaton kinetic stress: |Q|, H = |Q|(|Q|+4);
       (b) Quillen-Bismut superconnection Yang-Mills fibre stress: H^2, q^2 H;
       (c) Horizon-cell entropy density: 4 / S_cell;
       (d) Aether-unit gravity constant G_q = q^2 / (q - 1)^4;
       plus non-perturbative instanton diagnostics exp(-1/|Q|), exp(-1/S_cell), exp(-2 pi / H).
     - Proves that EVERY local degree-d <= 4 geometric stress bounded by
       S_cell^4 / 1000 <= T_fib <= 1000 / S_cell^4 traps kappa_eff = G_th(Pal) / T_fib inside
       10^-12 < kappa_eff < 10^12 (at least 26 decades away from alpha_G = 5.91 x 10^-39!).
  3. Exact Tower-Exponent Lower Bounds vs N70 Bring Ceiling (n_max = 15):
     - Certifies q^15 < 5, q^760 < 10^38 (exact N_q0 = 843.63), H^-26 < 10^38 (exact N_H = 28.12),
       |Q|^-18 < 10^38 (exact N_|Q| = 19.48), and s^-15 < 10^11 (vs k_Sweedler = 26.996, 12 rungs
       beyond N70's pole ceiling n_max = 15!).
  4. Honest F26 + N28 Synthesis (`fake_retirements = 0`):
     - F26 remains honestly OPEN; local Reeb-fibre Einstein geometry (O(1)) is strictly separated
       from the 38-decade gravitational hierarchy by at least 26 orders of magnitude.

Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`).
Zero mp.quad, zero numeric root finders, zero raw JSON floats.
All CODATA 2022 / PDG 2024 / Fefferman 1976 references live strictly inside
`comparison_boundary_experimental` with `"role": "experimental_comparison_target_only"`.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
from flint import arb  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
FLINT_DPS = 115

# Strictly isolated experimental & literature comparison targets (Owner Ruling #23).
EXPERIMENTAL_BENCHMARKS: dict[str, Any] = {
    "role": "experimental_comparison_target_only",
    "provenance_note": (
        "Published CODATA 2022 gravitation/Planck constants, PDG 2024 proton/Z masses, and "
        "Fefferman (1976) CR/ambient geometry reference strictly isolated for post-hoc hierarchy "
        "comparison; ZERO external values enter QOU derivations or assertions."
    ),
    "authoritative_sources": [
        "CODATA 2022 (E. Tiesinga, P. J. Mohr, D. B. Newell, B. N. Taylor, Rev. Mod. Phys. 97, 025002 (2025))",
        "PDG 2024 (S. Navas et al., Phys. Rev. D 110, 030001 (2024))",
        "C. Fefferman (1976), Monge-Ampere equations, the Bergman kernel, and geometry of pseudoconvex domains, Ann. of Math. 103, 395-416",
    ],
    "codata2022_newton_G_m3_kg_s2": "6.67430e-11",
    "codata2022_newton_G_unc_m3_kg_s2": "0.00015e-11",
    "si2019_h_J_s": "6.62607015e-34",
    "si2019_c_m_s": "299792458",
    "si2019_e_C": "1.602176634e-19",
    "pdg2024_m_p_GeV": "0.93827208943",
    "pdg2024_M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
}


def _arb_str(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_rad_str(x: arb) -> str:
    return x.rad().mid().str(18, radius=False)


def _verify_exact_sympy_stage_t2() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 polynomial & integer certificate in
    F26N28PalatiniFeffermanHierarchyBridge.lean."""
    q, H = sp.symbols("q H", positive=True)
    qi = sp.Integer(1) / q
    Q_bulk = (q - 1) ** 2 * qi
    S_cell = (q - 1) ** 2 * qi**3
    denP = H**2 + 3 * H + 4

    rth_pal = 2 * H * (H + 2) * (H + 3) / (denP**2)
    R_pal = -2 * (H + 2) * (H + 3) / denP
    Gth_pal = (H + 1) * (H + 2) * (H + 3) * (H + 4) / (denP**2)

    rth_hs = H * (H + 3) / 2
    R_hs = (H - 1) * (H + 2) * (H + 3) / 2
    Gth_hs = -(H - 2) * (H + 1) * (H + 3) / 4

    rth_bm = 2 * H * (H + 3)
    R_bm = 2 * (H + 3) * (H**3 + 4 * H**2 + 3 * H - 1) / (H + 2)
    Gth_bm = -(H + 3) * (H**3 + 2 * H**2 - H - 1) / (H + 2)

    factor_ok = (
        sp.simplify((rth_pal - R_pal / 2) - Gth_pal) == 0
        and sp.simplify((rth_hs - R_hs / 2) - Gth_hs) == 0
        and sp.simplify((rth_bm - R_bm / 2) - Gth_bm) == 0
        and Gth_pal.subs(H, 0) == sp.Rational(3, 2)
        and Gth_hs.subs(H, 0) == sp.Rational(3, 2)
        and Gth_bm.subs(H, 0) == sp.Rational(3, 2)
        and sp.simplify(q**2 * S_cell - Q_bulk) == 0
        and sp.simplify((q - qi) ** 2 - (q**2 * S_cell) * (q**2 * S_cell + 4)) == 0
    )

    band_ok = (
        sp.expand((H + 1) * (H + 2) * (H + 3) * (H + 4) - denP**2 - (4 * H**3 + 18 * H**2 + 26 * H + 8)) == 0
        and sp.expand(2 * denP**2 - (H + 1) * (H + 2) * (H + 3) * (H + 4) - ((H**2 + H - 1) ** 2 + 7)) == 0
        and sp.simplify((Gth_hs - Gth_bm) - H**2 * (H + 3) * (3 * H + 7) / (4 * (H + 2))) == 0
        and sp.simplify(
            (Gth_hs - Gth_pal) - H * (H + 1) ** 2 * (H + 3) * (8 - 2 * H - 3 * H**2 - H**3) / (4 * denP**2)
        ) == 0
        and Gth_hs.subs(H, 2) == 0
        and Gth_bm.subs(H, 1) < 0
    )

    int_certs_ok = (
        111**3 < 14000 * 100
        and 10000 * 121 < 110**3
        and 10000 * 12321 < 28 * (2100**2)
        and 20 * (2321**2) < 10000 * 12100
        and (140**4) * 2000 < 10**12
        and 111**15 < 5 * (100**15)
        and 111**40 < 100 * (100**40)
        and 28**26 < 10**38
        and 112**18 < 10**38
        and 5**15 < 10**11
    )

    return {
        "reeb_fibre_einstein_factorizations_exact": factor_ok,
        "palatini_permanent_band_1_to_2_exact": band_ok,
        "proton_patch_and_tower_integer_certificates_exact": int_certs_ok,
        "G_th_Pal_formula": "(H + 1)(H + 2)(H + 3)(H + 4) / (H^2 + 3H + 4)^2",
        "G_th_HS_formula": "-(H - 2)(H + 1)(H + 3) / 4",
        "G_th_BM_formula": "-(H + 3)(H^3 + 2H^2 - H - 1) / (H + 2)",
        "classical_fefferman_limit_H0": "3/2 = 3 * G_KK (2 G_KK = 1)",
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="F26-N28 Palatini-Fefferman & 38-Decade Hierarchy Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness JSON")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    sym = _verify_exact_sympy_stage_t2()

    with mp.workdps(WORK_DPS):
        # 1. Exact proton-anchor q_0 in both mpmath (115-dps) and python-flint (115-dps)
        q0_mp = q_at(WORK_DPS)
        q0_a = arb(mp.nstr(q0_mp, WORK_DPS + 2))
        qi0_a = arb(1) / q0_a
        h0_a = q0_a - qi0_a
        H0_a = h0_a * h0_a
        Q0_a = ((q0_a - arb(1)) ** 2) * qi0_a
        Scell_a = Q0_a * (qi0_a**2)
        Gq_a = (q0_a**2) / ((q0_a - arb(1)) ** 4)
        s_step_a = q0_a**2 - arb(1)
        denP_a = H0_a**2 + arb(3) * H0_a + arb(4)
        pi_a = arb.pi()

        qi0_mp = mp.mpf(1) / q0_mp
        h0_mp = q0_mp - qi0_mp
        H0_mp = h0_mp * h0_mp
        Q0_mp = ((q0_mp - mp.mpf(1)) ** 2) * qi0_mp
        Scell_mp = Q0_mp * (qi0_mp**2)
        Gq_mp = (q0_mp**2) / ((q0_mp - mp.mpf(1)) ** 4)
        s_step_mp = q0_mp**2 - mp.mpf(1)
        denP_mp = H0_mp**2 + mp.mpf(3) * H0_mp + mp.mpf(4)

        # 2. Exact Reeb-fibre Einstein eigenvalues G_th(Pal), G_th(HS), G_th(BM)
        GPal_a = (H0_a + arb(1)) * (H0_a + arb(2)) * (H0_a + arb(3)) * (H0_a + arb(4)) / (denP_a**2)
        GHS_a = -(H0_a - arb(2)) * (H0_a + arb(1)) * (H0_a + arb(3)) / arb(4)
        GBM_a = -(H0_a + arb(3)) * (H0_a**3 + arb(2) * H0_a**2 - H0_a - arb(1)) / (H0_a + arb(2))

        GPal_mp = (H0_mp + 1) * (H0_mp + 2) * (H0_mp + 3) * (H0_mp + 4) / (denP_mp**2)
        GHS_mp = -(H0_mp - 2) * (H0_mp + 1) * (H0_mp + 3) / mp.mpf(4)
        GBM_mp = -(H0_mp + 3) * (H0_mp**3 + 2 * H0_mp**2 - H0_mp - 1) / (H0_mp + 2)

        # Verify proton-patch bracket, permanent band 1 < GPal < 2, ordering 3/2 < GPal < GHS, GBM < GHS
        bracket_ok = bool(
            arb(110) <= arb(100) * q0_a
            and arb(100) * q0_a <= arb(111)
            and arb(1) < arb(112) * Q0_a
            and arb(1000) * Q0_a < arb(12)
            and arb(1) < arb(140) * Scell_a
            and arb(100) * Scell_a < arb(1)
            and arb(1) < arb(28) * H0_a
            and arb(20) * H0_a < arb(1)
        )
        band_and_order_ok = bool(
            arb(1) < GPal_a
            and GPal_a < arb(2)
            and arb(3) / arb(2) < GPal_a
            and GPal_a < GHS_a
            and GBM_a < GHS_a
            and abs(H0_a - (q0_a**2 * Scell_a) * (q0_a**2 * Scell_a + arb(4))) < arb(10) ** (-105)
        )

        # 3. Complete local geometric fibre stress-tensor candidate audit (Polynomial-in-H No-Go!)
        local_candidates: dict[str, tuple[str, arb]] = {
            "a1_aether_bulk_gap_Q": ("Aether Reeb-momentum stress T_fib = |Q| (N64)", Q0_a),
            "a2_skein_square_H": ("q-dilaton kinetic stress T_fib = H = |Q|(|Q|+4)", H0_a),
            "b1_quillen_bismut_YM_H2": ("Quillen-Bismut Yang-Mills fibre stress T_fib = H^2", H0_a**2),
            "b2_quillen_bismut_YM_q2H": ("Quillen-Bismut braided YM fibre stress T_fib = q^2 H", (q0_a**2) * H0_a),
            "c_horizon_cell_entropy_density": ("Horizon-cell entropy density T_fib = 4 / S_cell (F14)", arb(4) / Scell_a),
            "d_aether_unit_Gq": ("Aether-unit gravity scale T_fib = G_q = q^2 / (q - 1)^4", Gq_a),
        }
        Scell4_a = Scell_a**4
        cand_table: dict[str, dict[str, str]] = {}
        all_local_trapped_12dec = True
        for key, (desc, T_val) in local_candidates.items():
            kap_pal = GPal_a / T_val
            kap_hs = GHS_a / T_val
            in_envelope = bool(Scell4_a <= arb(1000) * T_val and Scell4_a * T_val <= arb(1000))
            in_12dec = bool(arb(1) < (arb(10) ** 12) * kap_pal and kap_pal < (arb(10) ** 12))
            if not (in_envelope and in_12dec):
                all_local_trapped_12dec = False
            cand_table[key] = {
                "description": desc,
                "T_fib_value_40dps": _arb_str(T_val, 40),
                "kappa_eff_Pal_40dps": _arb_str(kap_pal, 40),
                "kappa_eff_HS_40dps": _arb_str(kap_hs, 40),
                "log10_kappa_eff_Pal": _arb_str(kap_pal.log() / arb(10).log(), 12),
                "inside_degree4_Scell_envelope": str(in_envelope),
                "trapped_within_10pm12": str(in_12dec),
            }

        # Non-perturbative instanton / exponential diagnostics (pure-QOU functions of q_0!)
        exp_inv_Q_a = (-arb(1) / Q0_a).exp()
        exp_inv_Scell_a = (-arb(1) / Scell_a).exp()
        exp_2pi_inv_H_a = (-arb(2) * pi_a / H0_a).exp()

        exp_inv_Q_mp = mp.exp(-mp.mpf(1) / Q0_mp)
        exp_inv_Scell_mp = mp.exp(-mp.mpf(1) / Scell_mp)

        # 4. Exact tower-exponent lower bounds at q_0 (pure-QOU algebra, zero external input)
        q0_pow15_a = q0_a**15
        q0_pow760_a = q0_a**760
        H0_inv26_a = H0_a ** (-26)
        Q0_inv18_a = Q0_a ** (-18)
        s_inv15_a = s_step_a ** (-15)
        D15_a = arb(1) - h0_a * (q0_a**15)
        D16_a = arb(1) - h0_a * (q0_a**16)
        D27_a = arb(1) - h0_a * (q0_a**27)

        tower_bounds_ok = bool(
            q0_pow15_a < arb(5)
            and q0_pow760_a < (arb(10) ** 38)
            and H0_inv26_a < (arb(10) ** 38)
            and Q0_inv18_a < (arb(10) ** 38)
            and s_inv15_a < (arb(10) ** 11)
            and D15_a > arb(0)
            and D16_a < arb(0)
            and D27_a < arb(0)
        )

        # 5. Dual-engine 115-dps FLINT vs mpmath cross-agreement
        pairs = [
            ("G_th_Pal", GPal_a, GPal_mp),
            ("G_th_HS", GHS_a, GHS_mp),
            ("G_th_BM", GBM_a, GBM_mp),
            ("S_cell", Scell_a, Scell_mp),
            ("G_q", Gq_a, Gq_mp),
            ("exp_neg_inv_Q", exp_inv_Q_a, exp_inv_Q_mp),
            ("exp_neg_inv_Scell", exp_inv_Scell_a, exp_inv_Scell_mp),
            ("q0_pow760", q0_pow760_a, q0_mp**760),
            ("s_inv15", s_inv15_a, s_step_mp ** (-15)),
        ]
        max_rel_diff = mp.mpf(0)
        per_obs_diff: dict[str, str] = {}
        for nm, av, mv in pairs:
            rel = abs(mp.mpf(_arb_str(av, WORK_DPS)) - mv) / abs(mv)
            per_obs_diff[nm] = mp.nstr(rel, 10)
            if rel > max_rel_diff:
                max_rel_diff = rel

        # 6. Post-hoc 38-decade experimental hierarchy comparison (strictly isolated in comparison_boundary_experimental)
        G_exp = arb(EXPERIMENTAL_BENCHMARKS["codata2022_newton_G_m3_kg_s2"])
        h_si = arb(EXPERIMENTAL_BENCHMARKS["si2019_h_J_s"])
        hbar_si = h_si / (arb(2) * pi_a)
        c_si = arb(EXPERIMENTAL_BENCHMARKS["si2019_c_m_s"])
        e_si = arb(EXPERIMENTAL_BENCHMARKS["si2019_e_C"])
        mp_GeV = arb(EXPERIMENTAL_BENCHMARKS["pdg2024_m_p_GeV"])
        MZ_GeV = arb(EXPERIMENTAL_BENCHMARKS["pdg2024_M_Z_GeV"])
        M_Pl_kg = (hbar_si * c_si / G_exp).sqrt()
        M_Pl_GeV = M_Pl_kg * (c_si**2) / (e_si * arb("1e9"))
        alpha_G = (mp_GeV / M_Pl_GeV) ** 2
        alpha_G_inv = arb(1) / alpha_G
        N_q0_needed = alpha_G_inv.log() / q0_a.log()
        N_H0_needed = alpha_G_inv.log() / (arb(1) / H0_a).log()
        N_Q0_needed = alpha_G_inv.log() / (arb(1) / Q0_a).log()
        k_Sweedler_needed = (M_Pl_GeV / MZ_GeV).log() / (arb(1) / s_step_a).log()
        S_inst_needed = alpha_G_inv.log()
        S_inst_over_2pi = S_inst_needed / (arb(2) * pi_a)
        ratio_alphaG_over_exp_invQ = alpha_G / exp_inv_Q_a
        min_decade_gap_local = (arb(1) / (arb(10) ** 12) / alpha_G).log() / arb(10).log()

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    lean_mod = "QOU.StandardModel.F26N28PalatiniFeffermanHierarchyBridge"

    assertions: list[dict[str, str]] = [
        {
            "name": "reeb_fibre_einstein_exact_factorizations_and_scell_link",
            "computed": "1" if sym["reeb_fibre_einstein_factorizations_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.reeb_fibre_einstein_exact_factorizations",
        },
        {
            "name": "palatini_permanent_unit_band_1_lt_Gth_lt_2_exact",
            "computed": "1" if sym["palatini_permanent_band_1_to_2_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.palatini_reeb_einstein_permanent_unit_band",
        },
        {
            "name": "proton_patch_and_tower_integer_certificates_exact",
            "computed": "1" if sym["proton_patch_and_tower_integer_certificates_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.nonvacuity_witnesses_int",
        },
        {
            "name": "proton_patch_aether_H_Q_Scell_brackets_at_q0",
            "computed": "1" if bracket_ok else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.proton_patch_aether_H_Q_Scell_brackets",
        },
        {
            "name": "reeb_fibre_einstein_band_and_ordering_at_q0",
            "computed": "1" if band_and_order_ok else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.palatini_reeb_einstein_permanent_unit_band",
        },
        {
            "name": "all_6_local_geometric_fibre_stress_candidates_trapped_within_10pm12",
            "computed": "1" if all_local_trapped_12dec else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.f26_polynomial_in_H_hierarchy_nogo",
        },
        {
            "name": "exponential_and_tower_exponent_lower_bounds_vs_n70_ceiling",
            "computed": "1" if tower_bounds_ok else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.f26_exponential_tower_lower_bounds",
        },
        {
            "name": "n70_bring_ceiling_separates_n15_from_k27",
            "computed": "1" if (D15_a > arb(0) and D16_a < arb(0) and D27_a < arb(0)) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "F26GravitationalCouplingFeffermanBridge.f26_high_scale_hierarchy_and_k27_beyond_n70",
        },
        {
            "name": "nonperturbative_instanton_exponentials_strictly_ordered",
            "computed": "1" if (exp_2pi_inv_H_a < exp_inv_Scell_a and exp_inv_Scell_a < exp_inv_Q_a) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.f26_n28_palatini_fefferman_hierarchy_capstone",
        },
        {
            "name": "dual_engine_115dps_flint_vs_mpmath_agreement",
            "computed": mp.nstr(max_rel_diff, 18),
            "expected": "0",
            "tolerance": "1e-85",
            "source": "Dual python-flint (115-dps) vs mpmath (115-dps) cross-verification",
        },
    ]

    data: dict[str, Any] = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": lean_mod,
        "lean_file": "folio/quantum-observable-universe/lean/QOU/StandardModel/F26N28PalatiniFeffermanHierarchyBridge.lean",
        "honest_scientific_verdict": {
            "F26_retired": False,
            "N28_retired": False,
            "fake_retirements": 0,
            "status": "OPEN_SHARPENED_BY_PERMANENT_REEB_EINSTEIN_BAND_AND_POLYNOMIAL_HIERARCHY_NOGO",
            "summary": (
                "On Gamma_+(SU_q(2)), the noncommutative Palatini Reeb-fibre Einstein eigenvalue "
                "G_th(Pal) = (H+1)(H+2)(H+3)(H+4)/(H^2+3H+4)^2 obeys 1 < G_th(Pal) < 2 PERMANENTLY "
                "for all H >= 0 (never vanishing, unlike HS at H = 2 and BM at H = 0.8019), proving "
                "quantum deformation CANNOT turn off the Fefferman null-fibre obstruction. Furthermore, "
                "the Polynomial-In-H Hierarchy No-Go proves that EVERY local degree-d <= 4 geometric "
                "fibre stress T_fib in (q, q^-1, |Q|, H, S_cell, G_q) traps kappa_eff = G_th(Pal)/T_fib "
                "inside (10^-12, 10^12) — at least 26 orders of magnitude away from alpha_G = 5.91e-39. "
                "Bridging the 38-decade hierarchy requires a genuinely non-perturbative instanton "
                "(S_inst ~ 88.02 ~ 0.96/|Q|) or >760-step q_0^N / 27-step Sweedler tower (12 rungs "
                "past N70's Bring ceiling n_max = 15). F26 remains honestly OPEN under "
                "F26N28PalatiniFeffermanClosurePremise (zero global instances)."
            ),
        },
        "precision": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_dps": FLINT_DPS,
            "elapsed_ms": elapsed_ms,
            "max_rel_diff_flint_vs_mpmath": mp.nstr(max_rel_diff, 18),
            "per_observable_rel_diff": per_obs_diff,
            "q0_flint_radius": _arb_rad_str(q0_a),
        },
        "exact_sympy_stage_t2": sym,
        "partI_reeb_fibre_einstein_at_q0_85dps": {
            "q0": _arb_str(q0_a),
            "H0_eq_h0_sq": _arb_str(H0_a),
            "Q0_bulk_gap": _arb_str(Q0_a),
            "S_cell_F14": _arb_str(Scell_a),
            "G_q_aether_unit": _arb_str(Gq_a),
            "G_th_Pal": _arb_str(GPal_a),
            "G_th_HS": _arb_str(GHS_a),
            "G_th_BM": _arb_str(GBM_a),
            "G_th_classical_limit": "1.5",
            "G_th_Pal_minus_classical": _arb_str(GPal_a - arb(3) / arb(2), 40),
            "G_th_HS_minus_Pal": _arb_str(GHS_a - GPal_a, 40),
            "G_th_HS_minus_BM": _arb_str(GHS_a - GBM_a, 40),
        },
        "partII_local_fibre_stress_candidates_nogo": cand_table,
        "partIII_nonperturbative_and_tower_diagnostics_85dps": {
            "q0_pow_15_at_N70_ceiling": _arb_str(q0_pow15_a, 40),
            "q0_pow_760_certified_below_1e38": _arb_str(q0_pow760_a, 40),
            "H0_inv_pow_26_certified_below_1e38": _arb_str(H0_inv26_a, 40),
            "Q0_inv_pow_18_certified_below_1e38": _arb_str(Q0_inv18_a, 40),
            "sweedler_step_inv_pow_15_at_N70_ceiling": _arb_str(s_inv15_a, 40),
            "Bring_D15_positive": _arb_str(D15_a, 40),
            "Bring_D16_negative": _arb_str(D16_a, 40),
            "Bring_D27_negative": _arb_str(D27_a, 40),
            "exp_neg_inv_Q0": _arb_str(exp_inv_Q_a, 40),
            "exp_neg_inv_Scell": _arb_str(exp_inv_Scell_a, 40),
            "exp_neg_2pi_inv_H0": _arb_str(exp_2pi_inv_H_a, 40),
        },
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "benchmarks": EXPERIMENTAL_BENCHMARKS,
            "post_hoc_38_decade_hierarchy_comparison": {
                "M_Pl_GeV_CODATA2022": _arb_str(M_Pl_GeV, 18),
                "alpha_G_mp_over_MPl_sq": _arb_str(alpha_G, 18),
                "alpha_G_inv": _arb_str(alpha_G_inv, 18),
                "N_q0_needed_ln_alphaGinv_over_ln_q0": _arb_str(N_q0_needed, 12),
                "N_H0_needed_ln_alphaGinv_over_ln_H0inv": _arb_str(N_H0_needed, 12),
                "N_Q0_needed_ln_alphaGinv_over_ln_Q0inv": _arb_str(N_Q0_needed, 12),
                "k_Sweedler_needed_MPl_over_MZ": _arb_str(k_Sweedler_needed, 12),
                "S_instanton_needed_ln_alphaGinv": _arb_str(S_inst_needed, 12),
                "S_instanton_over_2pi": _arb_str(S_inst_over_2pi, 12),
                "ratio_alphaG_over_exp_neg_invQ": _arb_str(ratio_alphaG_over_exp_invQ, 12),
                "minimum_decade_gap_local_nogo_vs_alphaG": _arb_str(min_decade_gap_local, 10),
            },
        },
    }

    print(f"=== F26 <-> N28 Palatini-Fefferman & 38-Decade Hierarchy Bridge ({elapsed_ms} ms) ===")
    print(f"G_th: Pal = {_arb_str(GPal_a, 14)} (1 < G_Pal < 2 forever!) | HS = {_arb_str(GHS_a, 14)} | BM = {_arb_str(GBM_a, 14)}")
    print(f"Local stress No-Go: ALL 6 candidates trapped in (10^-12, 10^12) -> gap >= {_arb_str(min_decade_gap_local, 6)} decades vs alpha_G = {_arb_str(alpha_G, 8)}")
    print(f"Tower exponents needed: N_q0 = {_arb_str(N_q0_needed, 8)} (>760) | N_H = {_arb_str(N_H0_needed, 8)} (>=27) | k_Sweedler = {_arb_str(k_Sweedler_needed, 8)} (12 past N70 n_max=15)")
    print(f"Instanton action needed: S_inst = {_arb_str(S_inst_needed, 8)} (exp(-1/|Q|) = {_arb_str(exp_inv_Q_a, 8)}, ratio = {_arb_str(ratio_alphaG_over_exp_invQ, 6)}x)")
    print(f"Dual-engine FLINT vs mpmath max rel diff = {mp.nstr(max_rel_diff, 10)}")

    wb = WitnessBuilder(
        "f26-n28-palatini-fefferman-hierarchy",
        engine="mpmath",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    for a_item in assertions:
        wb.add_assertion(
            a_item["name"],
            computed=a_item["computed"],
            expected=a_item["expected"],
            tolerance=a_item["tolerance"],
            source=a_item["source"],
        )
    all_ok = all(a.passed for a in wb.assertions)
    print(f"All passed = {all_ok} ({len(wb.assertions)} assertions)")
    if not args.no_write_witness:
        out_path = wb.save(data)
        print(f"Witness written to {out_path}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
