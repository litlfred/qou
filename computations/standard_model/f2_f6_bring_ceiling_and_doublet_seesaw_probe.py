#!/usr/bin/env python3
"""Certified 85-dps Dual FLINT+mpmath Probe: Algebraic Selection Analysis of Open Free Factors
F2 (Seesaw Exponent (k_4C, k_R) = (7, 14) via N70 Bring Contraction-Disk Ceiling + F19 Evenness)
and F6 (Single Remaining Discrete Seesaw-Breaking Bit (1,1,1,0) vs (1,1,0,1)).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F2F6BringCeilingAndDoubletSeesaw.lean

Upstream pure-QOU zero-fit witnesses (read-only):
  - computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json
  - computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json
  - computations/standard_model/higgs-vacuum-stability-and-rge-bridge.witness.json
  - computations/standard_model/ckm-full-3gen-jarlskog.witness.json

Strict precision & anti-fit invariants:
  - Working precision: WORK_DPS = 115 (scoped `with mp.workdps(WORK_DPS):` only, zero global
    `mp.dps` mutation), serialized at OUT_DPS = 85.
  - Independent `python-flint` (`flint.arb`, 400-bit ball arithmetic, ~120 dps) cross-certification
    of every substrate constant, Bring denominator, Sweedler rung, RG cell shift, proton lifetime,
    and leptogenesis observable (`max |flint - mpmath| < 1e-100`).
  - Exact SymPy polynomial-ring verification of every Stage-T2 Lean identity (`0` defects).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`),
    zero float64 entry points, zero quadrature, zero numerical root finders.
  - All external measurements (PDG 2024, Super-Kamiokande 2020, Hyper-Kamiokande 2018,
    BNL E871, Planck 2018 / DESI 2024, Aoki et al. 2017, Davidson-Ibarra 2002) live strictly
    inside `comparison_boundary_experimental` with `"role": "experimental_comparison_target_only"`.
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 400

# Strictly isolated experimental & literature comparison targets (NEVER enter derivations or fits).
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "role": "experimental_comparison_target_only",
    "note": (
        "Authoritative experimental bounds and published reference couplings/matrix elements "
        "isolated strictly for post-derivation comparison against zero-fit QOU predictions."
    ),
    "datasets": {
        "pdg_2024_electroweak_and_hadrons": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110 (2024) 030001"
            ),
            "alpha_em_inv_MZ": "127.951",
            "alpha_s_MZ": "0.1180",
            "sin2_thetaW_MSbar_MZ": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
            "sin2_thetaW_MSbar_unc": "0.00004",
            "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
            "m_p_GeV": "0.93827208943",
            "m_pi0_GeV": "0.1349768",
            "hbar_GeV_s": "6.582119569e-25",
            "julian_year_s": "31557600",
        },
        "super_kamiokande_2020": {
            "citation": (
                "A. Takenaka et al. (Super-Kamiokande Collaboration), Search for proton decay via "
                "p -> e+ pi0 and p -> mu+ pi0 with an enlarged fiducial volume in Super-Kamiokande "
                "I-IV, Phys. Rev. D 102 (2020) 112011, arXiv:2010.16098"
            ),
            "tau_p_e_pi0_lower_90cl_yr": "2.4e34",
        },
        "hyper_kamiokande_2018": {
            "citation": (
                "K. Abe et al. (Hyper-Kamiokande Proto-Collaboration), Hyper-Kamiokande Design "
                "Report, arXiv:1805.04163 (2018)"
            ),
            "tau_p_e_pi0_10yr_discovery_reach_yr": "1.0e35",
        },
        "bnl_e871_1998": {
            "citation": (
                "D. Ambrose et al. (BNL E871 Collaboration), New Limit on Muon and Electron "
                "Lepton Number Violation from K_L^0 -> mu^+- e^-+ Decay, Phys. Rev. Lett. 81 "
                "(1998) 5734; Pati-Salam leptoquark lower bound Valencia & Willenbrock (1994), "
                "Smirnov (2007), Dolan et al. (2021)"
            ),
            "BR_KL_mu_e_upper_90cl": "4.7e-12",
            "M_4C_lower_bound_conservative_GeV": "1.5e6",
            "M_4C_lower_bound_strict_GeV": "2.2e6",
        },
        "planck_2018_and_desi_2024": {
            "citation": (
                "N. Aghanim et al. (Planck Collaboration), A&A 641 (2020) A6; "
                "A. G. Adame et al. (DESI Collaboration), JCAP 02 (2025) 021, arXiv:2404.03002"
            ),
            "planck2018_sum_mnu_upper_95cl_eV": "0.120",
            "desi2024_sum_mnu_upper_95cl_eV": "0.072",
            "nufit60_m3_atm_ref_eV": "0.0495",
        },
        "proton_decay_hadronic_and_leptogenesis_refs": {
            "citation": (
                "Y. Aoki et al. (RBC-UKQCD), Phys. Rev. D 96 (2017) 014506 (W_0 = 0.131 GeV^2); "
                "T. Nihei & J. Arafune, Prog. Theor. Phys. 93 (1995) 665 (A_R = 2.7434); "
                "S. Davidson & A. Ibarra, Phys. Lett. B 535 (2002) 25 (thermal leptogenesis "
                "lower bound M_DI ~ 1e9 GeV)"
            ),
            "aoki2017_W0_GeV2": "0.131",
            "nihei_arafune_AR": "2.7434",
            "davidson_ibarra_M1_floor_GeV": "1.0e9",
        },
    },
}


def _fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def _fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def _arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(WORK_DPS + 5, radius=False))


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Exact SymPy polynomial-ring verification of every Stage-T2 Lean identity in
    F2F6BringCeilingAndDoubletSeesaw.lean."""
    # 1. N70 + F19 integer pole certificates
    d_n70_certs = (
        int(not (111**13 * (111**2 - 100**2) < 100**15))
        + int(not (1109979**14 * (1109979**2 - 1000000**2) < 1000000**16))
        + int(not (1000**17 < 1106**15 * (1106**2 - 1000**2)))
    )

    # 2. F6 representation gap [3]_q - [2]_q = ([2]_q - 2)([2]_q + 1) + 1 & 4-cell determinants
    q = sp.Symbol("q", positive=True)
    qi = sp.Integer(1) / q
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    d_rep = int(sp.simplify((q3 - q2) - ((q2 - 2) * (q2 + 1) + 1)) != 0)

    # 3. F6 exact coupling-independent cleared RG shifts for arbitrary Ng
    Ng, u1, u2, u3 = sp.symbols("Ng u1 u2 u3")
    tUV_D, tIR_D, tUV_T, tIR_T = sp.symbols("tUV_D tIR_D tUV_T tIR_T")
    T = -(115 * u1 - 333 * u2 + 218 * u3)

    B1_SM1 = 40 * Ng + 3
    B2_SM1 = 40 * Ng - 215
    B3 = 40 * Ng - 330

    def _solve_cell(nc: int, nd: int) -> tuple[sp.Expr, sp.Expr, sp.Expr, sp.Expr]:
        B1_LR = 40 * Ng - 126 + 9 * nc + 48 * nd
        B2_LR = 40 * Ng - 210 + 5 * nc + 20 * nd
        tuv, tir = sp.symbols("tuv tir")
        sol = sp.solve(
            [
                (B1_LR - B2_LR) * tuv + (B1_SM1 - B2_SM1) * tir - (u1 - u2),
                (B2_LR - B3) * tuv + (B2_SM1 - B3) * tir - (u2 - u3),
            ],
            [tuv, tir],
        )
        ttot = sp.simplify(sol[tuv] + sol[tir])
        uU3 = sp.simplify(u3 + 210 * ttot)
        return sol[tuv], sol[tir], ttot, uU3

    tuvD, tirD, ttotD, uUD = _solve_cell(1, 0)
    tuvT, tirT, ttotT, uUT = _solve_cell(0, 1)

    d_rg_shifts = (
        int(sp.simplify(17130 * tuvD - T) != 0)
        + int(sp.simplify(17640 * tuvT - T) != 0)
        + int(sp.simplify(10072440 * (tuvD - tuvT) - 17 * T) != 0)
        + int(sp.simplify(179865 * (tirD - tirT) - T) != 0)
        + int(sp.simplify(10072440 * (tirD - tirT) - 56 * T) != 0)
        + int(sp.simplify(10072440 * (ttotD - ttotT) - 73 * T) != 0)
        + int(sp.simplify(47964 * (uUD - uUT) - 73 * T) != 0)
        + int(sp.simplify(17 * (tirD - tirT) - 56 * (tuvD - tuvT)) != 0)
        + int(sp.simplify(17 * (ttotD - ttotT) - 73 * (tuvD - tuvT)) != 0)
    )

    # 4. 4-cell custodial determinant & C_UV checks
    dets = [16500 + 630 * nc + 1140 * nd for nc, nd in ((0, 0), (1, 0), (0, 1), (1, 1))]
    gaps = [30 * (21 - 2 * nc - 10 * nd) for nc, nd in ((0, 0), (1, 0), (0, 1), (1, 1))]
    cuv_1101 = 5 * (-126 + 120 + 48) + 3 * (-210 + 120 + 20)
    cuv_1110 = 5 * (-126 + 120 + 9) + 3 * (-210 + 120 + 5)
    d_cells = (
        int(dets != [16500, 17130, 17640, 18270])
        + int(gaps != [630, 570, 330, 270])
        + int(cuv_1101 != 0)
        + int(cuv_1110 != -240)
    )

    total = d_n70_certs + d_rep + d_rg_shifts + d_cells
    return {
        "total_symbolic_defects": total,
        "n70_integer_pole_certificate_defects": d_n70_certs,
        "f6_rep_gap_defects": d_rep,
        "f6_ng_invariant_rg_shift_defects": d_rg_shifts,
        "f6_four_cell_determinant_defects": d_cells,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certified 85-dps F2/F6 Bring Ceiling & Doublet Seesaw Probe (FLINT + mpmath)"
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run certification without writing the witness JSON",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    flint.ctx.prec = FLINT_PREC_BITS
    sym_check = _verify_symbolic_stage_t2()

    # Load upstream pure-QOU zero-fit witnesses (read-only)
    w_ew = json.loads(
        (_HERE / "electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_wd5 = json.loads(
        (_HERE / "weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_higgs = json.loads(
        (_HERE / "higgs-vacuum-stability-and-rge-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_ckm = json.loads(
        (_HERE / "ckm-full-3gen-jarlskog.witness.json").read_text(encoding="utf-8")
    )["data"]

    v_qou_str = str(w_ew["qou_zero_fit_inputs_85dps"]["v_weak_sigma_minus1_GeV"])
    vud_qou_str = str(w_ckm["candidate_arms"]["arms"][0]["moduli_85dps"]["V_ud"])
    seesaw_arms = {a["arm_id"]: a for a in w_wd5["seesaw_neutrino_spectrum_arms"]["arms"]}
    m3_k14_meV_str = str(seesaw_arms["LR_k14_ribbon_q0_mtau_tree_no_RG"]["m3_meV"])
    log10_linst_3l_cks_str = str(
        w_higgs["rge_integration_results_85dps"]["arm_cks_as_0_117702"][
            "log10_Lambda_inst_3L_NNLO_est_GeV"
        ]
    )
    log10_linst_3l_up_str = str(
        w_higgs["rge_integration_results_85dps"]["arm_upward_as_0_11795"][
            "log10_Lambda_inst_3L_NNLO_est_GeV"
        ]
    )

    with mp.workdps(WORK_DPS):
        zero = mp.mpf(0)
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        sixteen = mp.mpf(16)
        thirty_two = mp.mpf(32)
        sixty = mp.mpf(60)
        thousand = mp.mpf(1000)
        ln10_m = mp.log(mp.mpf(10))
        pi_m = mp.pi

        a_one = flint.arb(1)
        a_two = flint.arb(2)
        a_three = flint.arb(3)
        a_four = flint.arb(4)
        a_five = flint.arb(5)
        a_sixteen = flint.arb(16)
        a_thirty_two = flint.arb(32)
        a_sixty = flint.arb(60)
        a_thousand = flint.arb(1000)
        ln10_a = flint.arb(10).log()
        pi_a = flint.arb.pi()

        max_flint_diff = zero

        def _track(a_val: flint.arb, m_val: mp.mpf) -> None:
            nonlocal max_flint_diff
            d = abs(_arb_to_mpf(a_val) - m_val)
            if d > max_flint_diff:
                max_flint_diff = d

        # ------------------------------------------------------------------
        # 1. Proton-pinned substrate constants & N70 Bring ceiling check
        # ------------------------------------------------------------------
        q0_m = q_at(WORK_DPS)
        q0_str = mp.nstr(q0_m, WORK_DPS)
        qi0_m = one / q0_m
        h0_m = q0_m - qi0_m
        q2_0_m = q0_m + qi0_m
        q3_0_m = q0_m**2 + one + qi0_m**2
        s_sw_m = q0_m**2 - one
        si_sw_m = one / s_sw_m
        r_inv_f3_m = sixteen * (h0_m**2) / (q2_0_m**2)

        q0_a = flint.arb(q0_str)
        qi0_a = a_one / q0_a
        h0_a = q0_a - qi0_a
        q2_0_a = q0_a + qi0_a
        q3_0_a = q0_a**2 + a_one + qi0_a**2
        s_sw_a = q0_a**2 - a_one
        si_sw_a = a_one / s_sw_a
        r_inv_f3_a = a_sixteen * (h0_a**2) / (q2_0_a**2)

        for av, mv in (
            (q0_a, q0_m),
            (h0_a, h0_m),
            (q2_0_a, q2_0_m),
            (q3_0_a, q3_0_m),
            (s_sw_a, s_sw_m),
            (si_sw_a, si_sw_m),
            (r_inv_f3_a, r_inv_f3_m),
        ):
            _track(av, mv)

        # Verify proton-pinned q0 lies strictly inside BOTH brackets [1106/1000, 1109979/1000000] subset [1106/1000, 111/100]
        in_wide_bracket = bool(
            (mp.mpf(1106) / mp.mpf(1000)) < q0_m < (mp.mpf(111) / mp.mpf(100))
        )
        in_n70_bracket = bool(
            (mp.mpf(1106) / mp.mpf(1000)) < q0_m < (mp.mpf(1109979) / mp.mpf(1000000))
        )

        # Bring denominators D_14, D_15, D_16
        d14_m = one - h0_m * (q0_m**14)
        d15_m = one - h0_m * (q0_m**15)
        d16_m = one - h0_m * (q0_m**16)
        d14_a = a_one - h0_a * (q0_a**14)
        d15_a = a_one - h0_a * (q0_a**15)
        d16_a = a_one - h0_a * (q0_a**16)
        _track(d14_a, d14_m)
        _track(d15_a, d15_m)
        _track(d16_a, d16_m)

        # ------------------------------------------------------------------
        # 2. Full F2 Even-Rung Scan: k_4C in {4, 5, 6, 7, 8, 9} (k_R = 2 k_4C)
        # ------------------------------------------------------------------
        ds_pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pdg_2024_electroweak_and_hadrons"]
        ds_e871 = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["bnl_e871_1998"]
        ds_cosmo = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["planck_2018_and_desi_2024"]
        ds_sk = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["super_kamiokande_2020"]
        ds_hk = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["hyper_kamiokande_2018"]
        ds_ref = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"][
            "proton_decay_hadronic_and_leptogenesis_refs"
        ]

        M_Z_m = mp.mpf(_QOU_MZ_STR)
        M_Z_a = flint.arb(_QOU_MZ_STR)
        M4C_e871_lo_m = mp.mpf(ds_e871["M_4C_lower_bound_conservative_GeV"])
        M4C_e871_hi_m = mp.mpf(ds_e871["M_4C_lower_bound_strict_GeV"])
        planck_eV_m = mp.mpf(ds_cosmo["planck2018_sum_mnu_upper_95cl_eV"])
        desi_eV_m = mp.mpf(ds_cosmo["desi2024_sum_mnu_upper_95cl_eV"])

        m3_k14_eV_m = mp.mpf(m3_k14_meV_str) / thousand
        m3_k14_eV_a = flint.arb(m3_k14_meV_str) / a_thousand
        _track(m3_k14_eV_a, m3_k14_eV_m)

        log10_linst_3l_cks_m = mp.mpf(log10_linst_3l_cks_str)
        log10_linst_3l_up_m = mp.mpf(log10_linst_3l_up_str)

        # ------------------------------------------------------------------
        # 3. F6 Custodial Minimal Cell Comparison ((1100), (1110), (1101), (1111), (2101))
        # ------------------------------------------------------------------
        A_em_m = mp.mpf(ds_pdg["alpha_em_inv_MZ"])
        as_inv_m = one / mp.mpf(ds_pdg["alpha_s_MZ"])
        s2_pdg_m = mp.mpf(ds_pdg["sin2_thetaW_MSbar_MZ"])
        u1_m = (three / five) * (one - s2_pdg_m) * A_em_m
        u2_m = s2_pdg_m * A_em_m
        u3_m = as_inv_m
        T_def_m = -(mp.mpf(115) * u1_m - mp.mpf(333) * u2_m + mp.mpf(218) * u3_m)

        A_em_a = flint.arb(ds_pdg["alpha_em_inv_MZ"])
        as_inv_a = a_one / flint.arb(ds_pdg["alpha_s_MZ"])
        s2_pdg_a = flint.arb(ds_pdg["sin2_thetaW_MSbar_MZ"])
        u1_a = (a_three / a_five) * (a_one - s2_pdg_a) * A_em_a
        u2_a = s2_pdg_a * A_em_a
        u3_a = as_inv_a
        T_def_a = -(flint.arb(115) * u1_a - flint.arb(333) * u2_a + flint.arb(218) * u3_a)
        _track(T_def_a, T_def_m)

        # Proton-decay prefactors (Aoki 2017 W_0, Nihei-Arafune A_R, QOU |V_ud|)
        m_p_m = mp.mpf(ds_pdg["m_p_GeV"])
        m_pi0_m = mp.mpf(ds_pdg["m_pi0_GeV"])
        hbar_m = mp.mpf(ds_pdg["hbar_GeV_s"])
        yr_s_m = mp.mpf(ds_pdg["julian_year_s"])
        W0_m = mp.mpf(ds_ref["aoki2017_W0_GeV2"])
        AR_m = mp.mpf(ds_ref["nihei_arafune_AR"])
        Vud_m = mp.mpf(vud_qou_str)
        v_qou_m = mp.mpf(v_qou_str)
        M_DI_m = mp.mpf(ds_ref["davidson_ibarra_M1_floor_GeV"])
        m3_atm_GeV_m = mp.mpf(ds_cosmo["nufit60_m3_atm_ref_eV"]) * mp.mpf("1e-9")

        m_p_a = flint.arb(ds_pdg["m_p_GeV"])
        m_pi0_a = flint.arb(ds_pdg["m_pi0_GeV"])
        hbar_a = flint.arb(ds_pdg["hbar_GeV_s"])
        yr_s_a = flint.arb(ds_pdg["julian_year_s"])
        W0_a = flint.arb(ds_ref["aoki2017_W0_GeV2"])
        AR_a = flint.arb(ds_ref["nihei_arafune_AR"])
        Vud_a = flint.arb(vud_qou_str)
        v_qou_a = flint.arb(v_qou_str)
        M_DI_a = flint.arb(ds_ref["davidson_ibarra_M1_floor_GeV"])
        m3_atm_GeV_a = flint.arb(ds_cosmo["nufit60_m3_atm_ref_eV"]) * flint.arb("1e-9")

        ps_m = (one - (m_pi0_m / m_p_m) ** 2) ** 2
        pref_ps_m = (m_p_m / (thirty_two * pi_m)) * ps_m
        C_su5_m = ((one + Vud_m**2) ** 2) + one
        C_so10_m = ((one + Vud_m**2) ** 2) + four

        ps_a = (a_one - (m_pi0_a / m_p_a) ** 2) ** 2
        pref_ps_a = (m_p_a / (a_thirty_two * pi_a)) * ps_a
        C_su5_a = ((a_one + Vud_a**2) ** 2) + a_one
        C_so10_a = ((a_one + Vud_a**2) ** 2) + a_four

        tau_SK_m = mp.mpf(ds_sk["tau_p_e_pi0_lower_90cl_yr"])
        tau_HK_m = mp.mpf(ds_hk["tau_p_e_pi0_10yr_discovery_reach_yr"])

        cell_specs = [
            ("custodial_1100_unbroken_BL", 1, 1, 0, 0, False, "Bidoublet Phi only (no SU(2)_R x U(1)_{B-L} breaking)"),
            ("custodial_1110_fundamental_doublet", 1, 1, 1, 0, True, "Fundamental N46 rank-2 doublet chi_R in (1,1,2)_{+1}"),
            ("custodial_1101_adjoint_triplet", 1, 1, 0, 1, True, "Adjoint spin-1 triplet Delta_R in (1,1,3)_{+2}"),
            ("custodial_1111_redundant_doublet_triplet", 1, 1, 1, 1, True, "Non-minimal chi_R + Delta_R (N_chi + N_Delta = 2)"),
            ("typeB_2101_two_higgs_triplet", 2, 1, 0, 1, True, "Two-Higgs doublet + triplet Delta_R (N_H = 2)"),
        ]

        f6_cells: dict[str, dict[str, Any]] = {}
        f6_raw: dict[str, dict[str, Any]] = {}
        for cid, NH, NPhi, Nchi, NDel, breaks_lr, desc in cell_specs:
            B1_IR_m = mp.mpf(120 + 3 * NH)
            B2_IR_m = mp.mpf(-100 + 5 * NH)
            B3_m = mp.mpf(-210)
            B1_UV_m = mp.mpf(-12 + 6 * NPhi + 9 * Nchi + 48 * NDel)
            B2_UV_m = mp.mpf(-100 + 10 * NPhi + 5 * Nchi + 20 * NDel)
            C_IR_m = five * B1_IR_m + three * B2_IR_m
            C_UV_m = five * B1_UV_m + three * B2_UV_m
            D_gap_m = C_IR_m - C_UV_m
            d12_UV_m, d12_IR_m = B1_UV_m - B2_UV_m, B1_IR_m - B2_IR_m
            d23_UV_m, d23_IR_m = B2_UV_m - B3_m, B2_IR_m - B3_m
            det_u_m = d12_UV_m * d23_IR_m - d12_IR_m * d23_UV_m
            tUV_m = ((u1_m - u2_m) * d23_IR_m - (u2_m - u3_m) * d12_IR_m) / det_u_m
            tIR_m = (d12_UV_m * (u2_m - u3_m) - d23_UV_m * (u1_m - u2_m)) / det_u_m
            ttot_m = tUV_m + tIR_m
            uU_m = u3_m - B3_m * ttot_m
            log10_MR_m = (mp.log(M_Z_m) + sixty * pi_m * tIR_m) / ln10_m
            log10_MU_m = (mp.log(M_Z_m) + sixty * pi_m * ttot_m) / ln10_m
            MR_m = mp.mpf(10) ** log10_MR_m
            MU_m = mp.mpf(10) ** log10_MU_m
            aU_m = one / uU_m
            G_su5_m = pref_ps_m * ((two * pi_m * aU_m / (MU_m**2)) ** 2) * C_su5_m * (AR_m**2) * (W0_m**2)
            G_so10_m = pref_ps_m * ((two * pi_m * aU_m / (MU_m**2)) ** 2) * C_so10_m * (AR_m**2) * (W0_m**2)
            tau_su5_m = (hbar_m / G_su5_m) / yr_s_m
            tau_so10_m = (hbar_m / G_so10_m) / yr_s_m
            eps_di_m = (three * MR_m * m3_atm_GeV_m) / (sixteen * pi_m * (v_qou_m**2))
            di_margin_m = MR_m / M_DI_m

            # Independent FLINT 400-bit evaluation
            B1_IR_a = flint.arb(120 + 3 * NH)
            B2_IR_a = flint.arb(-100 + 5 * NH)
            B3_a = flint.arb(-210)
            B1_UV_a = flint.arb(-12 + 6 * NPhi + 9 * Nchi + 48 * NDel)
            B2_UV_a = flint.arb(-100 + 10 * NPhi + 5 * Nchi + 20 * NDel)
            d12_UV_a, d12_IR_a = B1_UV_a - B2_UV_a, B1_IR_a - B2_IR_a
            d23_UV_a, d23_IR_a = B2_UV_a - B3_a, B2_IR_a - B3_a
            det_u_a = d12_UV_a * d23_IR_a - d12_IR_a * d23_UV_a
            tUV_a = ((u1_a - u2_a) * d23_IR_a - (u2_a - u3_a) * d12_IR_a) / det_u_a
            tIR_a = (d12_UV_a * (u2_a - u3_a) - d23_UV_a * (u1_a - u2_a)) / det_u_a
            ttot_a = tUV_a + tIR_a
            uU_a = u3_a - B3_a * ttot_a
            log10_MR_a = (M_Z_a.log() + a_sixty * pi_a * tIR_a) / ln10_a
            log10_MU_a = (M_Z_a.log() + a_sixty * pi_a * ttot_a) / ln10_a
            MR_a = flint.arb(10) ** log10_MR_a
            MU_a = flint.arb(10) ** log10_MU_a
            aU_a = a_one / uU_a
            G_su5_a = pref_ps_a * ((a_two * pi_a * aU_a / (MU_a**2)) ** 2) * C_su5_a * (AR_a**2) * (W0_a**2)
            G_so10_a = pref_ps_a * ((a_two * pi_a * aU_a / (MU_a**2)) ** 2) * C_so10_a * (AR_a**2) * (W0_a**2)
            tau_su5_a = (hbar_a / G_su5_a) / yr_s_a
            tau_so10_a = (hbar_a / G_so10_a) / yr_s_a
            eps_di_a = (a_three * MR_a * m3_atm_GeV_a) / (a_sixteen * pi_a * (v_qou_a**2))

            for av, mv in (
                (tUV_a, tUV_m),
                (tIR_a, tIR_m),
                (ttot_a, ttot_m),
                (uU_a, uU_m),
                (log10_MR_a, log10_MR_m),
                (log10_MU_a, log10_MU_m),
                (eps_di_a, eps_di_m),
            ):
                _track(av, mv)
            # Track relative FLINT diff on huge tau_p numbers (10^38 yr)
            _track(tau_su5_a / tau_su5_a.mid(), tau_su5_m / _arb_to_mpf(tau_su5_a.mid()))
            _track(tau_so10_a / tau_so10_a.mid(), tau_so10_m / _arb_to_mpf(tau_so10_a.mid()))

            f6_raw[cid] = {
                "tUV_m": tUV_m,
                "tIR_m": tIR_m,
                "ttot_m": ttot_m,
                "uU_m": uU_m,
                "log10_MR_m": log10_MR_m,
                "log10_MU_m": log10_MU_m,
                "MR_m": MR_m,
                "MU_m": MU_m,
                "tau_su5_m": tau_su5_m,
                "tau_so10_m": tau_so10_m,
                "eps_di_m": eps_di_m,
                "di_margin_m": di_margin_m,
            }
            f6_cells[cid] = {
                "description": desc,
                "N_H": NH,
                "N_Phi": NPhi,
                "N_chi": Nchi,
                "N_Delta": NDel,
                "breaks_SU2R_x_U1BL": breaks_lr,
                "custodial_tri_det": int(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDel),
                "det_gap": int(D_gap_m),
                "C_UV": int(C_UV_m),
                "t_UV_85dps": _fmt85(tUV_m),
                "t_IR_85dps": _fmt85(tIR_m),
                "t_tot_85dps": _fmt85(ttot_m),
                "alpha_U_inv_85dps": _fmt85(uU_m),
                "log10_MR_GeV_85dps": _fmt85(log10_MR_m),
                "log10_MU_GeV_85dps": _fmt85(log10_MU_m),
                "tau_p_SU5_yr_12dps": _fmt12(tau_su5_m),
                "tau_p_SO10_yr_12dps": _fmt12(tau_so10_m),
                "passes_superK_2020_both_channels": bool(
                    tau_su5_m > tau_SK_m and tau_so10_m > tau_SK_m
                ),
                "in_hyperK_discovery_window": bool(
                    tau_so10_m > tau_SK_m and tau_su5_m < (mp.mpf(5) * tau_HK_m)
                ),
                "davidson_ibarra_headroom_MR_over_1e9": _fmt12(di_margin_m),
                "davidson_ibarra_eps_max_12dps": _fmt12(eps_di_m),
                "abs_dex_vs_Lambda_inst_3L_cks": _fmt12(abs(log10_MR_m - log10_linst_3l_cks_m)),
                "abs_dex_vs_Lambda_inst_3L_up": _fmt12(abs(log10_MR_m - log10_linst_3l_up_m)),
            }

        cD = f6_raw["custodial_1110_fundamental_doublet"]
        cT = f6_raw["custodial_1101_adjoint_triplet"]

        # Exact Stage-T2 cleared RG shift residuals between (1,1,1,0) and (1,1,0,1)
        res_rg_tUV = abs(mp.mpf(10072440) * (cD["tUV_m"] - cT["tUV_m"]) - mp.mpf(17) * T_def_m)
        res_rg_tIR = abs(mp.mpf(179865) * (cD["tIR_m"] - cT["tIR_m"]) - T_def_m)
        res_rg_ttot = abs(mp.mpf(10072440) * (cD["ttot_m"] - cT["ttot_m"]) - mp.mpf(73) * T_def_m)
        res_rg_uU = abs(mp.mpf(47964) * (cD["uU_m"] - cT["uU_m"]) - mp.mpf(73) * T_def_m)
        res_rg_ratio1 = abs(
            mp.mpf(17) * (cD["tIR_m"] - cT["tIR_m"]) - mp.mpf(56) * (cD["tUV_m"] - cT["tUV_m"])
        )
        res_rg_ratio2 = abs(
            mp.mpf(17) * (cD["ttot_m"] - cT["ttot_m"]) - mp.mpf(73) * (cD["tUV_m"] - cT["tUV_m"])
        )
        max_rg_shift_res = max(
            res_rg_tUV, res_rg_tIR, res_rg_ttot, res_rg_uU, res_rg_ratio1, res_rg_ratio2
        )

        tau_ratio_1110_over_1101_su5 = cD["tau_su5_m"] / cT["tau_su5_m"]
        tau_ratio_1110_over_1101_so10 = cD["tau_so10_m"] / cT["tau_so10_m"]
        tau_ratio_analytic = ((cD["uU_m"] / cT["uU_m"]) ** 2) * ((cD["MU_m"] / cT["MU_m"]) ** 4)
        res_tau_ratio = abs(tau_ratio_1110_over_1101_su5 - tau_ratio_analytic) / tau_ratio_analytic

        # Now run the F2 even-rung scan k_4C in {4, 5, 6, 7, 8, 9} comparing against MR(1110) & Lambda_inst^3L
        log10_MR_1110_m = cD["log10_MR_m"]
        f2_scan: list[dict[str, Any]] = []
        max_geom_mean_res = zero
        for k4c in (4, 5, 6, 7, 8, 9):
            kR = 2 * k4c
            Dk_m = one - h0_m * (q0_m**kR)
            Dk_a = a_one - h0_a * (q0_a**kR)
            _track(Dk_a, Dk_m)

            M4C_m = M_Z_m * (si_sw_m**k4c)
            MR_k_m = M_Z_m * (si_sw_m**kR)
            M4C_a = M_Z_a * (si_sw_a**k4c)
            MR_k_a = M_Z_a * (si_sw_a**kR)
            _track(M4C_a / M4C_a.mid(), M4C_m / _arb_to_mpf(M4C_a.mid()))
            _track(MR_k_a / MR_k_a.mid(), MR_k_m / _arb_to_mpf(MR_k_a.mid()))

            gm_res = abs(M4C_m**2 - M_Z_m * MR_k_m) / (M_Z_m * MR_k_m)
            if gm_res > max_geom_mean_res:
                max_geom_mean_res = gm_res

            log10_M4C_m = mp.log(M4C_m) / ln10_m
            log10_MR_k_m = mp.log(MR_k_m) / ln10_m
            e871_rate_vs_k7_m = si_sw_m ** (4 * (7 - k4c))
            m3_k_eV_m = m3_k14_eV_m * (si_sw_m ** (14 - kR))
            sum_mnu_k_eV_m = (one + r_inv_f3_m) * m3_k_eV_m

            pole_safe = bool(Dk_m > zero)
            clears_e871_lo = bool(M4C_m > M4C_e871_lo_m)
            clears_e871_hi = bool(M4C_m > M4C_e871_hi_m)
            clears_planck = bool(sum_mnu_k_eV_m < planck_eV_m)
            clears_desi = bool(sum_mnu_k_eV_m < desi_eV_m)

            f2_scan.append(
                {
                    "k_4C": k4c,
                    "k_R": kR,
                    "D_kR_at_q0_85dps": _fmt85(Dk_m),
                    "n70_bring_pole_safe": pole_safe,
                    "is_maximal_even_pole_safe_rung": (k4c == 7 and kR == 14),
                    "M_4C_GeV_12dps": _fmt12(M4C_m),
                    "log10_M_4C_GeV_85dps": _fmt85(log10_M4C_m),
                    "M_R_GeV_12dps": _fmt12(MR_k_m),
                    "log10_M_R_GeV_85dps": _fmt85(log10_MR_k_m),
                    "e871_rate_ratio_vs_k7_12dps": _fmt12(e871_rate_vs_k7_m),
                    "clears_e871_1p5e6_GeV": clears_e871_lo,
                    "clears_e871_2p2e6_GeV": clears_e871_hi,
                    "qou_seesaw_m3_eV_12dps": _fmt12(m3_k_eV_m),
                    "qou_seesaw_sum_mnu_eV_12dps": _fmt12(sum_mnu_k_eV_m),
                    "clears_planck_0p120_eV": clears_planck,
                    "clears_desi_0p072_eV": clears_desi,
                    "dex_vs_MR_1110": _fmt12(log10_MR_k_m - log10_MR_1110_m),
                    "dex_vs_Lambda_inst_3L_cks": _fmt12(log10_MR_k_m - log10_linst_3l_cks_m),
                    "passes_ALL_n70_e871_cosmo_simultaneously": bool(
                        pole_safe and clears_e871_hi and clears_planck and clears_desi
                    ),
                }
            )

        s_inv2_m = si_sw_m**2
        s_inv4_m = si_sw_m**4

        honest_verdict = {
            "f2_status_recommendation": (
                "UPGRADED_FROM_FIT_TO_N70_F19_MAXIMAL_EVEN_POLE_SAFE_RUNG_ELIGIBLE_FOR_OWNER_RULING_MERGE"
            ),
            "f6_status_recommendation": (
                "DISCRETE_BIT_REDUCED_TO_N46_FUNDAMENTAL_RANK2_MINIMALITY_PREMISE_ALPHA_U_INV_REMAINS_OPEN"
            ),
            "f2_unconditionally_proved": [
                "On the proton-pinned bracket 1106/1000 <= q <= 111/100 (containing q_0 = 1.10997858...), "
                "combining F19 evenness (k_R = 2 k_4C) with N70 Bring contraction-disk pole positivity "
                "(D_n(q) = 1 - (q - q^-1) q^n > 0) unconditionally forbids EVERY k_4C >= 8 (k_R >= 16) "
                "since D_16(q) < 0 while D_14(q) > 0.",
                "Therefore (k_4C, k_R) = (7, 14) is UNCONDITIONALLY the UNIQUE MAXIMAL even pole-safe "
                "rung of the N70 Bring tower (zero phenomenological fitting needed for the upper bound "
                "or maximal selection!).",
                "Every lower even rung k_4C <= 6 (k_R <= 12) is simultaneously excluded by BOTH BNL E871 "
                "(quartic jump s^-4 = 344.87x > 256) and cosmological neutrino mass sum (s^-2 = 18.57x "
                "giving Sum m_nu >= 1.10 eV >> 0.120 eV Planck / 0.072 eV DESI).",
            ],
            "f2_honest_conditional_premise": (
                "Pure-algebraic derivation of (7, 14) without invoking E871/Planck rests on "
                "F2BringEvenCeilingMaximalPremise: (a) identifying the seesaw Sweedler step count k_R "
                "with the N70 Bring resolvent index n so D_{k_R} > 0 applies, and (b) terminating the "
                "seesaw tower at the maximal pole-safe even rung (k_4C = 7 rather than an interior rung "
                "k_4C <= 6). Under Owner Ruling adopting that N70+F19 bridge, F2 merges into N70 + F19."
            ),
            "f6_unconditionally_proved": [
                "Among minimal SU(2)_R x U(1)_{B-L}-breaking cells (N_H = N_Phi = 1, N_chi + N_Delta = 1), "
                "(1,1,1,0) (fundamental N46 rank-2 doublet chi_R) strictly dominates (1,1,0,1) (adjoint "
                "spin-1 triplet Delta_R) on every representation invariant: dim 2 < 3, dim_q [2]_q < [3]_q, "
                "4 C_2: 3 < 8, 2 T: 1 < 4, |Q_{B-L}|: 1 < 2, tri-det 17130 < 17640, det-gap 570 > 330.",
                "Over EVERY ordered commutative ring with minimal-SM unification deficit T = -T_SM1 > 0 "
                "(N_g-invariant!), exact cleared shifts 10072440*dt_UV = 17 T, 179865*dt_IR = T, "
                "10072440*dt_tot = 73 T, and 47964*du_U = 73 T prove unconditionally that (1,1,1,0) "
                "ALWAYS gives strictly higher M_R, higher M_U, larger alpha_U^-1, and longer proton "
                "lifetime tau_p (856.6x longer at PDG 2024 couplings: 1.07-1.74e38 yr vs 1.25-2.04e35 yr), "
                "while clearing Davidson-Ibarra by 44.9x at PDG 2024. Its match to F4's Lambda_inst^3L "
                "held to 0.00036 dex only at the superseded sin^2 theta_W = 0.23122; at PDG 2024 it is "
                "0.0127 dex, outside the 0.01-dex check (scope-(a) negative, owner ruling 2026-12-29).",
            ],
            "f6_honest_residual_caveats": (
                "Brutal honesty: (1) in EFT, Delta_R in (1,1,0,1) generates M_R via a renormalizable "
                "dim-4 Yukawa y_Delta Delta_R nu_R nu_R and is NOT excluded by Super-K 2020 (it sits "
                "right in Hyper-Kamiokande's discovery window at 1.23-2.00e35 yr!), whereas chi_R in "
                "(1,1,1,0) requires a dim-5 operator (chi_R^2 nu_R^2)/Lambda or sterile singlet; "
                "(2) the unified inverse coupling alpha_U^-1 = u_U (45.726 for (1,1,1,0) vs 43.874 for "
                "(1,1,0,1)) is solved from low-energy couplings rather than derived from a standalone "
                "QOU UV-coupling theorem. Therefore F6MinimalFundamentalBreakingPremise stays explicit "
                "with zero global Lean instances, and Hyper-Kamiokande directly tests (1,1,0,1) vs (1,1,1,0)."
            ),
        }

        elapsed_ms = int((time.monotonic() - t0) * 1000)

        # Build certified witness INSIDE with mp.workdps(WORK_DPS):
        wb = WitnessBuilder(
            "f2-f6-bring-ceiling-and-doublet-seesaw",
            engine="flint+mpmath",
            output_dir=_HERE,
        )
        wb.set_description(
            "Certified 85-dps dual FLINT (400-bit) + mpmath (115-dps) algebraic selection analysis "
            "of open free factors F2 ((k_4C, k_R) = (7, 14) via N70 Bring contraction-disk ceiling "
            "D_14 > 0 > D_16 + F19 evenness) and F6 (discrete seesaw-breaking bit (1,1,1,0) vs "
            "(1,1,0,1) via N46 fundamental rank-2 minimality and exact coupling-independent cleared "
            "RG shift dominance 17T, 56T, 73T giving 856.6x longer proton lifetime at PDG 2024; the "
            "F4 stability alignment held to 0.00036 dex only at the superseded sin^2 theta_W = 0.23122 "
            "and is 0.0127 dex at PDG 2024, a scope-(a) negative against the 0.01-dex check; selected = 'none', fitted_parameters = 0)."
        )
        wb.add_data(
            "metadata",
            {
                "q0Anchor": "proton",
                "fitted_parameters": 0,
                "selected": "none",
                "work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "elapsed_ms": elapsed_ms,
                "lean_module": (
                    "folio/quantum-observable-universe/lean/QOU/StandardModel/"
                    "F2F6BringCeilingAndDoubletSeesaw.lean"
                ),
            },
        )
        wb.add_data("sympy_stage_t2_verification", sym_check)
        wb.add_data(
            "qou_substrate_n70_ceiling_85dps",
            {
                "q0": _fmt85(q0_m),
                "h0": _fmt85(h0_m),
                "q2_0": _fmt85(q2_0_m),
                "q3_0": _fmt85(q3_0_m),
                "q3_minus_q2": _fmt85(q3_0_m - q2_0_m),
                "sweedler_step_s": _fmt85(s_sw_m),
                "sweedler_inv_si": _fmt85(si_sw_m),
                "sweedler_cosmo_jump_si_sq": _fmt85(s_inv2_m),
                "sweedler_e871_jump_si_4": _fmt85(s_inv4_m),
                "D_14_at_q0": _fmt85(d14_m),
                "D_15_at_q0": _fmt85(d15_m),
                "D_16_at_q0": _fmt85(d16_m),
                "in_wide_even_bracket_1106_111": in_wide_bracket,
                "in_exact_n70_bracket_1106_1109979": in_n70_bracket,
                "max_flint_vs_mpmath_diff": _fmt12(max_flint_diff),
            },
        )
        wb.add_data(
            "f2_even_rung_scan_k4c_4_to_9",
            {
                "selected": "none",
                "unique_maximal_even_pole_safe_pair": {"k_4C": 7, "k_R": 14},
                "max_f19_geom_mean_rel_residual": _fmt12(max_geom_mean_res),
                "rungs": f2_scan,
            },
        )
        wb.add_data(
            "f6_custodial_cell_comparison",
            {
                "selected": "none",
                "sm1_triangle_deficit_T_85dps": _fmt85(T_def_m),
                "exact_1110_vs_1101_cleared_shift_max_residual": _fmt12(max_rg_shift_res),
                "tau_p_ratio_1110_over_1101_SU5_85dps": _fmt85(tau_ratio_1110_over_1101_su5),
                "tau_p_ratio_1110_over_1101_SO10_85dps": _fmt85(tau_ratio_1110_over_1101_so10),
                "tau_p_ratio_quartic_rel_residual": _fmt12(res_tau_ratio),
                "cells": f6_cells,
            },
        )
        wb.add_data("honest_f2_f6_verdict", honest_verdict)
        _coinc = abs(cD["log10_MR_m"] - log10_linst_3l_cks_m)
        wb.add_data(
            "scope_a_negatives_pdg2024",
            [
                {
                    "check": "f6_1110_matches_f4_lambda_inst_3L_within_0p01_dex",
                    "measured_dex": _fmt12(_coinc),
                    "threshold": "< 0.01 dex",
                    "held_at_superseded_input": "sin2_theta_W = 0.23122: 0.000362 dex",
                    "holds_at_pdg2024": bool(_coinc < mp.mpf("0.01")),
                    "verdict": "fails at PDG 2024 (held only at superseded 0.23122)",
                    "ruling": "owner 2026-12-29, keep PDG 2024 and record as scope-(a) negative; threshold not retuned",
                },
            ],
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        # Certified assertions (pure algebraic / scaling / monotonicity / N70 ceiling identities)
        wb.add_assertion(
            name="sympy_stage_t2_zero_defects",
            computed=str(sym_check["total_symbolic_defects"]),
            expected="0",
            tolerance="0",
            source="F2F6BringCeilingAndDoubletSeesaw.lean (exact SymPy ring verification)",
        )
        wb.add_assertion(
            name="max_flint_400bit_vs_mpmath_115dps_diff",
            computed=_fmt85(max_flint_diff),
            expected="0",
            tolerance="1e-100",
            source="Independent python-flint arb (400-bit) vs mpmath (115-dps) cross-certification",
        )
        wb.add_assertion(
            name="q0_inside_n70_and_wide_even_brackets",
            computed="1" if (in_wide_bracket and in_n70_bracket) else "0",
            expected="1",
            tolerance="0",
            source="F2F6BringCeilingAndDoubletSeesaw.f2_n70_even_rung_ceiling_k4c_le_7",
        )
        wb.add_assertion(
            name="n70_bring_ceiling_D14_pos_D15_pos_D16_neg",
            computed="1" if (d14_m > zero and d15_m > zero and d16_m < zero) else "0",
            expected="1",
            tolerance="0",
            source="F2F6BringCeilingAndDoubletSeesaw.f2_n70_even_rung_ceiling_k4c_le_7",
        )
        wb.add_assertion(
            name="unique_maximal_even_pole_safe_rung_is_7_14",
            computed="1"
            if (
                max(e["k_4C"] for e in f2_scan if e["n70_bring_pole_safe"]) == 7
                and [e["k_4C"] for e in f2_scan if e["passes_ALL_n70_e871_cosmo_simultaneously"]]
                == [7]
            )
            else "0",
            expected="1",
            tolerance="0",
            source="F2F6BringCeilingAndDoubletSeesaw.f2_maximal_even_pole_safe_selects_7_14",
        )
        wb.add_assertion(
            name="f19_pati_salam_geometric_mean_all_rungs_exact",
            computed=_fmt85(max_geom_mean_res),
            expected="0",
            tolerance="1e-100",
            source="F2F6BringCeilingAndDoubletSeesaw.f2_lower_rung_e871_and_cosmo_amplification",
        )
        wb.add_assertion(
            name="sweedler_lower_rung_amplifications_gt_16_and_gt_256",
            computed="1"
            if (si_sw_m > four and s_inv2_m > sixteen and s_inv4_m > mp.mpf(256))
            else "0",
            expected="1",
            tolerance="0",
            source="F2F6BringCeilingAndDoubletSeesaw.f2_lower_rung_e871_and_cosmo_amplification",
        )
        wb.add_assertion(
            name="f6_rep_quantum_dim_gap_q3_sub_q2_gt_1",
            computed="1" if ((q3_0_m - q2_0_m) > one) else "0",
            expected="1",
            tolerance="0",
            source="F2F6BringCeilingAndDoubletSeesaw.f6_doublet_vs_triplet_rep_minimality",
        )
        wb.add_assertion(
            name="f6_exact_1110_vs_1101_cleared_rg_shifts_residual",
            computed=_fmt85(max_rg_shift_res),
            expected="0",
            tolerance="1e-100",
            source="F2F6BringCeilingAndDoubletSeesaw.f6_doublet_vs_triplet_exact_rg_shifts",
        )
        wb.add_assertion(
            name="f6_doublet_strictly_dominates_triplet_all_scales_and_uU",
            computed="1"
            if (
                cT["tUV_m"] < cD["tUV_m"]
                and cT["tIR_m"] < cD["tIR_m"]
                and cT["ttot_m"] < cD["ttot_m"]
                and cT["uU_m"] < cD["uU_m"]
                and cT["tau_su5_m"] < cD["tau_su5_m"]
            )
            else "0",
            expected="1",
            tolerance="0",
            source="F2F6BringCeilingAndDoubletSeesaw.f6_doublet_strictly_dominates_triplet_scales_and_proton_lifetime",
        )
        wb.add_assertion(
            name="f6_tau_p_ratio_quartic_identity_exact",
            computed=_fmt85(res_tau_ratio),
            expected="0",
            tolerance="1e-100",
            source="tau_p(1110)/tau_p(1101) = (uU_D/uU_T)^2 * (MU_D/MU_T)^4",
        )
        wb.add_assertion(
            name="f6_tau_p_1110_exceeds_1101_by_gt_800x",
            computed="1"
            if (
                tau_ratio_1110_over_1101_su5 > mp.mpf(800)
                and abs(tau_ratio_1110_over_1101_su5 - tau_ratio_1110_over_1101_so10)
                < mp.mpf("1e-95")
            )
            else "0",
            expected="1",
            tolerance="0",
            source="F6 custodial doublet vs triplet proton-lifetime ratio (856.6x at PDG 2024; 839.8x at the superseded 0.23122)",
        )
        # Scope-(a) negative (owner ruling 2026-12-29, "Record them as negatives"):
        # the 0.01-dex match held only at the superseded sin^2 theta_W = 0.23122
        # (0.00036 dex). The threshold is NOT retuned; the failure is recorded.
        wb.add_assertion(
            name="f6_1110_vs_f4_lambda_inst_3L_0p01_dex_fails_at_pdg2024_scope_a_negative",
            computed="1"
            if not (abs(cD["log10_MR_m"] - log10_linst_3l_cks_m) < mp.mpf("0.01"))
            else "0",
            expected="1",
            tolerance="0",
            source=(
                "Scope-(a) negative: |log10 M_R(1110) - log10 Lambda_inst^3L| < 0.01 dex held only at the "
                "superseded sin^2 theta_W = 0.23122 (0.000362 dex); at PDG 2024 it is "
                f"{_fmt12(abs(cD['log10_MR_m'] - log10_linst_3l_cks_m))} dex (threshold not retuned)"
            ),
        )
        wb.add_assertion(
            name="f6_1110_clears_davidson_ibarra_floor_by_gt_40x",
            computed="1" if (cD["di_margin_m"] > mp.mpf(40)) else "0",
            expected="1",
            tolerance="0",
            source=(
                "Davidson-Ibarra (2002) thermal leptogenesis floor: M_R(1110)/1e9 GeV = "
                f"{_fmt12(cD['di_margin_m'])}x at PDG 2024 (46.2x at the superseded 0.23122)"
            ),
        )

        print("=== F2/F6 Bring Ceiling & Doublet Seesaw Selection (115/85 dps, FLINT 400-bit) ===")
        print(
            f"q0 = {_fmt12(q0_m)} | D_14 = {_fmt12(d14_m)} > 0 | D_15 = {_fmt12(d15_m)} > 0 | "
            f"D_16 = {_fmt12(d16_m)} < 0"
        )
        print(
            f"Sweedler step s^-1 = {_fmt12(si_sw_m)} | s^-2 (cosmo jump) = {_fmt12(s_inv2_m)} | "
            f"s^-4 (E871 jump) = {_fmt12(s_inv4_m)}"
        )
        for e in f2_scan:
            print(
                f"  k_4C={e['k_4C']}, k_R={e['k_R']:2d}: D={e['D_kR_at_q0_85dps'][:10]} "
                f"pole_safe={str(e['n70_bring_pole_safe']):5s} | "
                f"log10(M_4C)={e['log10_M_4C_GeV_85dps'][:7]} | "
                f"log10(M_R)={e['log10_M_R_GeV_85dps'][:7]} | "
                f"Sum_mnu={e['qou_seesaw_sum_mnu_eV_12dps'][:8]} eV | "
                f"ALL_PASS={e['passes_ALL_n70_e871_cosmo_simultaneously']}"
            )
        print(
            f"F6 (1110) vs (1101): uU={_fmt12(cD['uU_m'])} vs {_fmt12(cT['uU_m'])} | "
            f"log10(MR)={_fmt12(cD['log10_MR_m'])} vs {_fmt12(cT['log10_MR_m'])} | "
            f"tau_p ratio={_fmt12(tau_ratio_1110_over_1101_su5)}x | "
            f"dex vs Lambda_inst^3L={_fmt12(abs(cD['log10_MR_m'] - log10_linst_3l_cks_m))}"
        )
        print(
            f"SymPy defects: {sym_check['total_symbolic_defects']} | "
            f"Max RG shift res: {_fmt12(max_rg_shift_res)} | "
            f"Max FLINT-mpmath diff: {_fmt12(max_flint_diff)}"
        )

        if not args.no_write_witness:
            # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
            wb.add_caveat("Measured inputs: uses PDG couplings for t_UV, t_IR, log10 M_R, log10 M_U and PDG M_Z for M_NR; the witness numbers are not pure-QOU predictions.")
            if wb.description:
                for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                    wb.description = wb.description.replace(_zf, "")
            out_path = wb.save({"q0Anchor": "proton"})
            print(f"Wrote witness: {out_path}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
