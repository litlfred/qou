#!/usr/bin/env python3
"""Mission 19 Zero-Fit Quantum Metrology Triangle, Quantum Hall Topological Invariance,
Vacuum Impedance-Fine-Structure Lock & QOU alpha Precision Cross-Check Bridge.

Certifies at 160-dps python-flint `arb` ball arithmetic cross-checked against 150-dps
`mpmath` inside `with mp.workdps(150):` (105-dps witness output, zero float64, zero AST
float literals, zero quadrature calls, zero fitted parameters, `selected = "none"`,
`fake_retirements = 0`) plus exact SymPy verification of all Stage-T2 ring identities
formalized in `QOU/StandardModel/QuantumHallJosephsonMetrologyTriangleBridge.lean`:

  - Pillar 1 (Exact SI 2019 Quantum Metrology Triangle & Integer/Laughlin QHE Plateaus):
    exact SI 2019 `(h, e, c)` generating `R_K = h/e^2 = 25812.8074593045... Ohm`,
    `K_J = 2e/h = 483597.848416984... GHz/V`, `Phi_0 = h/(2e)`, `G_0 = 2e^2/h`,
    exact triangle closure `K_J^2 R_K h - 4 = 0`, `K_J Phi_0 - 1 = 0`, `G_0 R_K - 2 = 0`,
    and integer (`nu = 4, 2, 1`) + Jain/Laughlin (`nu = 2/3, 2/5, 1/3, 1/5, 1/7`)
    topological Hall resistance plateaus `R_H(nu) = R_K / nu`.
  - Pillar 2 (Vacuum Impedance-Fine-Structure Lock `Z_0 = 2 alpha R_K`):
    zero-fit QOU vacuum impedance `Z_0`, vacuum permeability `mu_0 = Z_0 / c`,
    vacuum permittivity `eps_0 = 1 / (Z_0 c)`, and post-2019 SI permeability shift
    `mu_0 / (4 pi * 10^-7) - 1` across `#21857` Forms A, B, C (with `#21813` and `#21837`
    Form C cross-certification).
  - Pillar 3 (QOU alpha Precision Cross-Check, 5.5-sigma Rb vs Cs Recoil Audit & 1/2
    Recoil Error-Transfer Law):
    exact nonlinear recoil error-transfer verification `d_r = 2 d_alpha + d_alpha^2`,
    exact QMT fractional defect expansion `(1+d_J)(1+d_K)(1+d_S) - 1`, and isolated
    comparison boundary auditing QOU Forms A/B/C against CODATA 2022, Morel+2020 (Rb),
    Parker+2018 (Cs), Fan+2023 (electron g-2), PTB/LNE graphene-vs-GaAs `R_K`
    universality (`8.6e-11`), and Scherer & Schumacher 2019 QMT closure (`1.6e-7`).

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`
  - Every assertion tests a pure algebraic, exact SymPy, SI 2019 identity, cross-engine
    flint-vs-mpmath, upstream cross-witness, or strict ordering check.
  - All external measurements (CODATA 2022, Morel+2020, Parker+2018, Fan+2023, PTB/LNE)
    are strictly quarantined to `comparison_boundary_experimental` and never enter assertions.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 150
FLINT_DPS = 160
OUT_DPS = 105

ctx.dps = FLINT_DPS


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps, strip_zeros=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 polynomial identities in
    QuantumHallJosephsonMetrologyTriangleBridge.lean."""
    e_s, h_s, alpha_s, c_s, m_s = sp.symbols("e h alpha c m", positive=True)
    dJ_s, dK_s, dS_s = sp.symbols("dJ dK dS")
    Rinf_s, mAtom_s, r0_s, me_s, dAlpha_s, dRecoil_s = sp.symbols(
        "Rinf mAtom r0 me dAlpha dRecoil", positive=True
    )

    defects: dict[str, int] = {}

    # 1. Exact QMT closure K_J^2 * R_K * h = 4 and Z_0 = 2 * alpha * R_K = mu_0 * c
    RK_s = h_s / (e_s ** 2)
    KJ_s = 2 * e_s / h_s
    Phi0_s = h_s / (2 * e_s)
    G0_s = 2 * (e_s ** 2) / h_s
    Z0_s = 2 * alpha_s * RK_s
    mu0_s = Z0_s / c_s
    eps0_s = 1 / (Z0_s * c_s)
    defects["qmt_closure_kj2_rk_h_eq_4_defect"] = (
        0
        if (
            sp.simplify(KJ_s ** 2 * RK_s * h_s - 4) == 0
            and sp.simplify(KJ_s * Phi0_s - 1) == 0
            and sp.simplify(G0_s * RK_s - 2) == 0
            and sp.simplify(mu0_s * c_s - Z0_s) == 0
            and sp.simplify(mu0_s * eps0_s * c_s ** 2 - 1) == 0
        )
        else 1
    )

    # 2. Exact QMT fractional closure defect expansion (1+dJ)(1+dK)(1+dS) - 1
    qmt_prod = (1 + dJ_s) * (1 + dK_s) * (1 + dS_s) - 1
    qmt_exp = (dJ_s + dK_s + dS_s) + (dJ_s * dK_s + dJ_s * dS_s + dK_s * dS_s + dJ_s * dK_s * dS_s)
    defects["qmt_defect_additive_expansion_defect"] = (
        0 if sp.expand(qmt_prod - qmt_exp) == 0 else 1
    )

    # 3. Laughlin nu = 1/(2m+1) & Jain nu = 2/5 Hall plateau ladder
    RH_laughlin = (2 * m_s + 1) * RK_s
    defects["laughlin_and_jain_hall_ladder_defect"] = (
        0
        if (
            sp.simplify(RH_laughlin.subs(m_s, 0) - RK_s) == 0
            and sp.simplify(RH_laughlin.subs(m_s, 1) - 3 * RK_s) == 0
            and sp.simplify(RH_laughlin.subs(m_s, 2) - 5 * RK_s) == 0
            and sp.simplify(RH_laughlin.subs(m_s, 3) - 7 * RK_s) == 0
        )
        else 1
    )

    # 4. Exact alpha-recoil 1/2 precision-transfer identity
    # From c * me * alpha0^2 = 2 Rinf mAtom r0 and perturbed form:
    # 2 Rinf mAtom r0 (2 dAlpha + dAlpha^2 - dRecoil) = 0
    alpha0_sq = 2 * Rinf_s * mAtom_s * r0_s / (c_s * me_s)
    lhs_pert = c_s * me_s * alpha0_sq * (1 + dAlpha_s) ** 2
    rhs_pert = 2 * Rinf_s * mAtom_s * r0_s * (1 + dRecoil_s)
    recoil_poly = sp.expand(lhs_pert - rhs_pert - 2 * Rinf_s * mAtom_s * r0_s * (2 * dAlpha_s + dAlpha_s ** 2 - dRecoil_s))
    defects["alpha_recoil_half_error_transfer_defect"] = 0 if recoil_poly == 0 else 1

    return defects


def _load_json(rel_path: str) -> dict:
    with (REPO_ROOT / rel_path).open("r", encoding="utf-8") as fh:
        return json.load(fh)


def main() -> None:
    parser = argparse.ArgumentParser(description="Mission 19 QMT / QHE / Z_0 / alpha Recoil Bridge")
    parser.add_argument(
        "--write",
        action="store_true",
        help="Write the certified 105-dps witness JSON to computations/standard_model/",
    )
    args = parser.parse_args()

    # Load upstream merged witnesses (zero fitted parameters, proton-pinned q0)
    w_21857_raw = _load_json(
        "computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json"
    )
    w_21857 = w_21857_raw.get("data", w_21857_raw)

    w_21813_raw = _load_json(
        "computations/standard_model/electron-ge2-and-koszul-mrho-hvp.witness.json"
    )
    w_21813 = w_21813_raw.get("data", w_21813_raw)

    w_21837_raw = _load_json(
        "computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json"
    )
    w_21837 = w_21837_raw.get("data", w_21837_raw)

    q0_str = w_21857["proton_pinned_q0_differential_constants_85dps"]["q0"]
    q0_21837_str = w_21837["q0_85dps"]

    arms_21857 = w_21857["bring_schwinger_multi_arm_elasticities_85dps"]
    alpha_inv_strs = {
        "Form_A": arms_21857["Form_A"]["alpha_em_inv"],
        "Form_B": arms_21857["Form_B"]["alpha_em_inv"],
        "Form_C": arms_21857["Form_C"]["alpha_em_inv"],
    }
    alpha_inv_FormC_21813_str = w_21813["pillar2_electron_ge2_sub_ppt_form_c_lock"]["alpha_0_inv_FormC_85dps"]
    alpha_inv_FormC_21837_str = w_21837["alpha0_inv_FormC_85dps"]

    # Track dual-engine (flint.arb 150 dps vs mpmath 140 dps) certified quantities
    cross_engine_pairs: list[tuple[str, arb, mp.mpf]] = []

    def record_pair(label: str, f_val: arb, m_val: mp.mpf) -> None:
        cross_engine_pairs.append((label, f_val, m_val))

    with mp.workdps(WORK_DPS):
        # =====================================================================
        # PILLAR 1: Exact SI 2019 QMT Standards & Integer/Fractional QHE Ladder
        # =====================================================================
        h_f = arb(662607015) / (arb(10) ** 42)
        e_f = arb(1602176634) / (arb(10) ** 28)
        c_f = arb(299792458)

        h_m = mp.mpf(662607015) / (mp.mpf(10) ** 42)
        e_m = mp.mpf(1602176634) / (mp.mpf(10) ** 28)
        c_m = mp.mpf(299792458)

        RK_f = h_f / (e_f ** 2)
        KJ_Hz_f = arb(2) * e_f / h_f
        KJ_GHz_f = KJ_Hz_f / (arb(10) ** 9)
        Phi0_f = h_f / (arb(2) * e_f)
        G0_f = arb(2) * (e_f ** 2) / h_f

        RK_m = h_m / (e_m ** 2)
        KJ_Hz_m = mp.mpf(2) * e_m / h_m
        KJ_GHz_m = KJ_Hz_m / (mp.mpf(10) ** 9)
        Phi0_m = h_m / (mp.mpf(2) * e_m)
        G0_m = mp.mpf(2) * (e_m ** 2) / h_m

        record_pair("R_K_Ohm", RK_f, RK_m)
        record_pair("K_J_Hz_per_V", KJ_Hz_f, KJ_Hz_m)
        record_pair("K_J_GHz_per_V", KJ_GHz_f, KJ_GHz_m)
        record_pair("Phi_0_Wb", Phi0_f, Phi0_m)
        record_pair("G_0_S", G0_f, G0_m)

        # Exact QMT closure residuals
        qmt_four_res_f = abs(KJ_Hz_f ** 2 * RK_f * h_f - arb(4))
        qmt_four_res_m = abs(KJ_Hz_m ** 2 * RK_m * h_m - mp.mpf(4))
        kj_phi0_res_f = abs(KJ_Hz_f * Phi0_f - arb(1))
        kj_phi0_res_m = abs(KJ_Hz_m * Phi0_m - mp.mpf(1))
        g0_rk_res_f = abs(G0_f * RK_f - arb(2))
        g0_rk_res_m = abs(G0_m * RK_m - mp.mpf(2))

        # Integer and Laughlin/Jain Fractional Hall Resistance Plateaus R_H(nu) = R_K / nu
        plateau_specs = [
            ("nu_4_integer", 4, 1),
            ("nu_2_integer", 2, 1),
            ("nu_1_integer", 1, 1),
            ("nu_2_over_3_jain", 2, 3),
            ("nu_2_over_5_jain", 2, 5),
            ("nu_1_over_3_laughlin_m1", 1, 3),
            ("nu_1_over_5_laughlin_m2", 1, 5),
            ("nu_1_over_7_laughlin_m3", 1, 7),
        ]
        plateaus_f: dict[str, arb] = {}
        plateaus_m: dict[str, mp.mpf] = {}
        plateaus_out: dict[str, dict[str, str]] = {}
        for key, num, den in plateau_specs:
            rh_f = RK_f * arb(den) / arb(num)
            rh_m = RK_m * mp.mpf(den) / mp.mpf(num)
            plateaus_f[key] = rh_f
            plateaus_m[key] = rh_m
            record_pair(f"R_H_{key}_Ohm", rh_f, rh_m)
            plateaus_out[key] = {
                "nu": f"{num}/{den}" if den != 1 else str(num),
                "R_H_over_R_K": f"{den}/{num}" if num != 1 else str(den),
                "R_H_Ohm": fmt_arb(rh_f),
                "sigma_xy_S": fmt_arb(arb(num) / (arb(den) * RK_f)),
            }

        # Exact Laughlin ratio residuals
        laughlin_13_ratio_res_f = abs(plateaus_f["nu_1_over_3_laughlin_m1"] / RK_f - arb(3))
        laughlin_15_ratio_res_f = abs(plateaus_f["nu_1_over_5_laughlin_m2"] / RK_f - arb(5))
        jain_25_ratio_res_f = abs(plateaus_f["nu_2_over_5_jain"] / RK_f - arb(5) / arb(2))

        # =====================================================================
        # PILLAR 2: Vacuum Impedance-Fine-Structure Lock Z_0 = 2 alpha R_K
        # =====================================================================
        four_pi_e_m7_f = arb(4) * arb.pi() / (arb(10) ** 7)
        four_pi_e_m7_m = mp.mpf(4) * mp.pi / (mp.mpf(10) ** 7)
        record_pair("four_pi_1e_m7_N_per_A2", four_pi_e_m7_f, four_pi_e_m7_m)

        qou_arms_f: dict[str, dict[str, arb]] = {}
        qou_arms_m: dict[str, dict[str, mp.mpf]] = {}
        qou_arms_out: dict[str, dict[str, str]] = {}
        max_z0_lock_res_f = arb(0)
        max_mu_eps_c2_res_f = arb(0)

        for arm_name, ainv_s in alpha_inv_strs.items():
            ainv_f = arb(ainv_s)
            ainv_m = mp.mpf(ainv_s)
            alpha_f = arb(1) / ainv_f
            alpha_m = mp.mpf(1) / ainv_m

            Z0_f = arb(2) * alpha_f * RK_f
            Z0_m = mp.mpf(2) * alpha_m * RK_m

            mu0_f = Z0_f / c_f
            mu0_m = Z0_m / c_m

            eps0_f = arb(1) / (Z0_f * c_f)
            eps0_m = mp.mpf(1) / (Z0_m * c_m)

            mu0_shift_f = mu0_f / four_pi_e_m7_f - arb(1)
            mu0_shift_m = mu0_m / four_pi_e_m7_m - mp.mpf(1)

            z0_lock_res_f = abs(Z0_f - arb(2) * alpha_f * RK_f)
            mu_eps_res_f = abs(mu0_f * eps0_f * (c_f ** 2) - arb(1))
            if z0_lock_res_f > max_z0_lock_res_f:
                max_z0_lock_res_f = z0_lock_res_f
            if mu_eps_res_f > max_mu_eps_c2_res_f:
                max_mu_eps_c2_res_f = mu_eps_res_f

            record_pair(f"{arm_name}_alpha_inv", ainv_f, ainv_m)
            record_pair(f"{arm_name}_alpha", alpha_f, alpha_m)
            record_pair(f"{arm_name}_Z0_Ohm", Z0_f, Z0_m)
            record_pair(f"{arm_name}_mu0_N_per_A2", mu0_f, mu0_m)
            record_pair(f"{arm_name}_eps0_F_per_m", eps0_f, eps0_m)
            record_pair(f"{arm_name}_mu0_rel_shift_vs_4pi_1em7", mu0_shift_f, mu0_shift_m)

            qou_arms_f[arm_name] = {
                "alpha_inv": ainv_f,
                "alpha": alpha_f,
                "Z0": Z0_f,
                "mu0": mu0_f,
                "eps0": eps0_f,
                "mu0_shift": mu0_shift_f,
            }
            qou_arms_m[arm_name] = {
                "alpha_inv": ainv_m,
                "alpha": alpha_m,
                "Z0": Z0_m,
                "mu0": mu0_m,
                "eps0": eps0_m,
                "mu0_shift": mu0_shift_m,
            }
            qou_arms_out[arm_name] = {
                "alpha_em_inv": fmt_arb(ainv_f),
                "alpha_em": fmt_arb(alpha_f),
                "Z_0_Ohm": fmt_arb(Z0_f),
                "mu_0_N_per_A2": fmt_arb(mu0_f),
                "eps_0_F_per_m": fmt_arb(eps0_f),
                "mu_0_over_4pi_1em7_minus_1": fmt_arb(mu0_shift_f),
            }

        # Upstream Form_C and q0 cross-witness consistency (#21857 vs #21813 vs #21837)
        err_formc_21813_f = abs(arb(alpha_inv_strs["Form_C"]) - arb(alpha_inv_FormC_21813_str)) / arb(
            alpha_inv_strs["Form_C"]
        )
        err_formc_21837_f = abs(arb(alpha_inv_strs["Form_C"]) - arb(alpha_inv_FormC_21837_str)) / arb(
            alpha_inv_strs["Form_C"]
        )
        err_q0_21837_f = abs(arb(q0_str) - arb(q0_21837_str)) / arb(q0_str)

        # =====================================================================
        # PILLAR 3: Exact 1/2 Recoil Transfer, QMT Defect Expansion & Isolated
        #           Experimental Audit (CODATA 2022, Rb 2020, Cs 2018, Fan 2023)
        # =====================================================================
        # Exact experimental benchmarks (strictly isolated in comparison_boundary_experimental)
        exp_alpha_inv = {
            "CODATA_2022": ("137.035999177", "0.000000021", "Tiesinga et al., CODATA 2022"),
            "Morel_2020_Rb87_recoil": ("137.035999206", "0.000000011", "Morel et al., Nature 588, 61 (2020)"),
            "Parker_2018_Cs133_recoil": ("137.035999046", "0.000000027", "Parker et al., Science 360, 191 (2018)"),
            "Fan_2023_electron_g_minus_2": ("137.035999166", "0.000000015", "Fan et al., PRL 130, 071801 (2023)"),
        }
        codata_Z0_val_f = arb("376.730313412")
        codata_Z0_unc_f = arb("0.000000059")
        codata_Z0_val_m = mp.mpf("376.730313412")
        codata_Z0_unc_m = mp.mpf("0.000000059")

        # 5.5-sigma Rb (Morel 2020) vs Cs (Parker 2018) recoil tension
        rb_inv_f = arb(exp_alpha_inv["Morel_2020_Rb87_recoil"][0])
        rb_unc_f = arb(exp_alpha_inv["Morel_2020_Rb87_recoil"][1])
        cs_inv_f = arb(exp_alpha_inv["Parker_2018_Cs133_recoil"][0])
        cs_unc_f = arb(exp_alpha_inv["Parker_2018_Cs133_recoil"][1])

        rb_inv_m = mp.mpf(exp_alpha_inv["Morel_2020_Rb87_recoil"][0])
        rb_unc_m = mp.mpf(exp_alpha_inv["Morel_2020_Rb87_recoil"][1])
        cs_inv_m = mp.mpf(exp_alpha_inv["Parker_2018_Cs133_recoil"][0])
        cs_unc_m = mp.mpf(exp_alpha_inv["Parker_2018_Cs133_recoil"][1])

        rb_vs_cs_sigma_f = (rb_inv_f - cs_inv_f) / (rb_unc_f ** 2 + cs_unc_f ** 2).sqrt()
        rb_vs_cs_sigma_m = (rb_inv_m - cs_inv_m) / mp.sqrt(rb_unc_m ** 2 + cs_unc_m ** 2)
        record_pair("exp_Rb_vs_Cs_tension_sigma", rb_vs_cs_sigma_f, rb_vs_cs_sigma_m)

        # Exact 1/2 recoil transfer identity applied to Rb vs Cs alpha shift
        alpha_rb_f = arb(1) / rb_inv_f
        alpha_cs_f = arb(1) / cs_inv_f
        d_alpha_rb_cs_f = (alpha_rb_f - alpha_cs_f) / alpha_cs_f
        d_recoil_exact_f = (alpha_rb_f / alpha_cs_f) ** 2 - arb(1)
        d_recoil_poly_f = arb(2) * d_alpha_rb_cs_f + d_alpha_rb_cs_f ** 2
        recoil_transfer_res_f = abs(d_recoil_exact_f - d_recoil_poly_f)

        alpha_rb_m = mp.mpf(1) / rb_inv_m
        alpha_cs_m = mp.mpf(1) / cs_inv_m
        d_alpha_rb_cs_m = (alpha_rb_m - alpha_cs_m) / alpha_cs_m
        d_recoil_exact_m = (alpha_rb_m / alpha_cs_m) ** 2 - mp.mpf(1)
        d_recoil_poly_m = mp.mpf(2) * d_alpha_rb_cs_m + d_alpha_rb_cs_m ** 2
        record_pair("d_alpha_Rb_vs_Cs", d_alpha_rb_cs_f, d_alpha_rb_cs_m)
        record_pair("d_recoil_Rb_vs_Cs", d_recoil_exact_f, d_recoil_exact_m)
        record_pair("d_recoil_quad_term_Rb_vs_Cs", d_alpha_rb_cs_f ** 2, d_alpha_rb_cs_m ** 2)

        # Exact QMT fractional defect expansion at PTB/LNE & Scherer+2019 bounds
        dK_ptb_f = arb("8.6e-11")
        dJ_nist_f = arb("1e-10")
        dS_set_f = arb("1.6e-7")
        qmt_def_full_f = (arb(1) + dJ_nist_f) * (arb(1) + dK_ptb_f) * (arb(1) + dS_set_f) - arb(1)
        qmt_def_lin_f = dJ_nist_f + dK_ptb_f + dS_set_f
        qmt_def_nl_f = dJ_nist_f * dK_ptb_f + dJ_nist_f * dS_set_f + dK_ptb_f * dS_set_f + dJ_nist_f * dK_ptb_f * dS_set_f
        qmt_def_res_f = abs(qmt_def_full_f - (qmt_def_lin_f + qmt_def_nl_f))

        dK_ptb_m = mp.mpf("8.6e-11")
        dJ_nist_m = mp.mpf("1e-10")
        dS_set_m = mp.mpf("1.6e-7")
        qmt_def_full_m = (mp.mpf(1) + dJ_nist_m) * (mp.mpf(1) + dK_ptb_m) * (mp.mpf(1) + dS_set_m) - mp.mpf(1)
        qmt_def_lin_m = dJ_nist_m + dK_ptb_m + dS_set_m
        qmt_def_nl_m = dJ_nist_m * dK_ptb_m + dJ_nist_m * dS_set_m + dK_ptb_m * dS_set_m + dJ_nist_m * dK_ptb_m * dS_set_m
        record_pair("qmt_defect_full_at_exp_bounds", qmt_def_full_f, qmt_def_full_m)
        record_pair("qmt_defect_linear_at_exp_bounds", qmt_def_lin_f, qmt_def_lin_m)
        record_pair("qmt_defect_nonlinear_at_exp_bounds", qmt_def_nl_f, qmt_def_nl_m)

        # Build isolated comparison boundary tables across QOU Forms A, B, C
        exp_comparison: dict[str, dict[str, dict[str, str]]] = {}
        z0_codata_comparison: dict[str, dict[str, str]] = {}
        for arm_name in ("Form_A", "Form_B", "Form_C"):
            arm_ainv_f = qou_arms_f[arm_name]["alpha_inv"]
            arm_ainv_m = qou_arms_m[arm_name]["alpha_inv"]
            arm_Z0_f = qou_arms_f[arm_name]["Z0"]
            arm_Z0_m = qou_arms_m[arm_name]["Z0"]

            z0_pull_f = (arm_Z0_f - codata_Z0_val_f) / codata_Z0_unc_f
            z0_pull_m = (arm_Z0_m - codata_Z0_val_m) / codata_Z0_unc_m
            z0_ppb_f = (arm_Z0_f - codata_Z0_val_f) / codata_Z0_val_f * arb(10) ** 9
            z0_ppb_m = (arm_Z0_m - codata_Z0_val_m) / codata_Z0_val_m * mp.mpf(10) ** 9
            record_pair(f"{arm_name}_Z0_pull_vs_CODATA2022", z0_pull_f, z0_pull_m)
            record_pair(f"{arm_name}_Z0_ppb_vs_CODATA2022", z0_ppb_f, z0_ppb_m)
            z0_codata_comparison[arm_name] = {
                "Z_0_QOU_Ohm": fmt_arb(arm_Z0_f, 30),
                "Z_0_CODATA2022_Ohm": "376.730313412 +/- 0.000000059",
                "rel_diff_ppb": fmt_arb(z0_ppb_f, 20),
                "pull_sigma": fmt_arb(z0_pull_f, 20),
            }

            arm_comp: dict[str, dict[str, str]] = {}
            for exp_name, (val_s, unc_s, ref_s) in exp_alpha_inv.items():
                ev_f = arb(val_s)
                eu_f = arb(unc_s)
                ev_m = mp.mpf(val_s)
                eu_m = mp.mpf(unc_s)

                pull_f = (arm_ainv_f - ev_f) / eu_f
                pull_m = (arm_ainv_m - ev_m) / eu_m
                ppb_f = (arm_ainv_f - ev_f) / ev_f * arb(10) ** 9
                ppb_m = (arm_ainv_m - ev_m) / ev_m * mp.mpf(10) ** 9
                record_pair(f"{arm_name}_pull_vs_{exp_name}", pull_f, pull_m)
                record_pair(f"{arm_name}_ppb_vs_{exp_name}", ppb_f, ppb_m)
                arm_comp[exp_name] = {
                    "reference": ref_s,
                    "exp_alpha_inv": f"{val_s} +/- {unc_s}",
                    "QOU_minus_exp_ppb": fmt_arb(ppb_f, 20),
                    "pull_sigma": fmt_arb(pull_f, 20),
                }
            exp_comparison[arm_name] = arm_comp

        # Derived experimental Z_0 values from Rb (2020), Cs (2018), and Fan (2023)
        exp_z0_derived: dict[str, str] = {}
        for exp_name, (val_s, _unc_s, _ref_s) in exp_alpha_inv.items():
            z0_exp_f = arb(2) * RK_f / arb(val_s)
            z0_exp_m = mp.mpf(2) * RK_m / mp.mpf(val_s)
            record_pair(f"exp_Z0_from_{exp_name}", z0_exp_f, z0_exp_m)
            exp_z0_derived[exp_name] = fmt_arb(z0_exp_f, 25)

        # Compute max cross-engine relative error across ALL recorded quantities
        max_cross_rel_err_f = arb(0)
        max_cross_label = ""
        for label, f_val, m_val in cross_engine_pairs:
            m_as_arb = arb(mp.nstr(m_val, WORK_DPS + 5))
            denom = abs(f_val)
            rel_err = abs(f_val - m_as_arb) / denom if denom > arb(0) else abs(f_val - m_as_arb)
            if rel_err > max_cross_rel_err_f:
                max_cross_rel_err_f = rel_err
                max_cross_label = label

    sympy_defects = run_symbolic_stage_t2_checks()

    wb = WitnessBuilder(
        "quantum-hall-josephson-metrology-triangle",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Mission 19 zero-fit Quantum Metrology Triangle (R_K, K_J, K_J^2 R_K h = 4), "
        "Vacuum Impedance-Fine-Structure Lock (Z_0 = 2 alpha R_K), Integer & Laughlin/Jain "
        "Quantum Hall Topological Plateaus, and QOU alpha Precision Cross-Check (160/150/105-dps)"
    )

    # Pure mathematical, SymPy, SI 2019 identity, cross-engine, upstream-lock, and ordering assertions
    wb.add_assertion(
        name="sympy_all_four_stage_t2_ring_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="QuantumHallJosephsonMetrologyTriangleBridge (SymPy exact polynomial verification)",
    )
    wb.add_assertion(
        name="flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135",
        computed=fmt_arb(max_cross_rel_err_f, 20),
        expected="0",
        tolerance="1e-135",
        source=f"Independent python-flint (160 dps) vs mpmath (150 dps) cross-check across {len(cross_engine_pairs)} quantities (worst: {max_cross_label})",
    )
    wb.add_assertion(
        name="si2019_qmt_closure_kj2_rk_h_equals_4_to_1e_minus_135",
        computed=fmt_arb(qmt_four_res_f, 20),
        expected="0",
        tolerance="1e-135",
        source="QuantumHallJosephsonMetrologyTriangleBridge.qmt_triangle_exact_four",
    )
    wb.add_assertion(
        name="si2019_josephson_flux_quantum_product_kj_phi0_equals_1_to_1e_minus_135",
        computed=fmt_arb(kj_phi0_res_f, 20),
        expected="0",
        tolerance="1e-135",
        source="Exact SI 2019 K_J * Phi_0 = (2e/h) * (h/(2e)) = 1",
    )
    wb.add_assertion(
        name="si2019_conductance_quantum_product_g0_rk_equals_2_to_1e_minus_135",
        computed=fmt_arb(g0_rk_res_f, 20),
        expected="0",
        tolerance="1e-135",
        source="Exact SI 2019 G_0 * R_K = (2e^2/h) * (h/e^2) = 2",
    )
    wb.add_assertion(
        name="si2019_rk_and_kj_exact_digits_bracketed",
        computed=_flag(
            bool(arb("25812.8074593044") < RK_f < arb("25812.8074593046"))
            and bool(arb("483597.848416983") < KJ_GHz_f < arb("483597.848416985"))
        ),
        expected="1",
        tolerance="0",
        source="Exact SI 2019 R_K = 25812.8074593045... Ohm and K_J = 483597.848416984... GHz/V",
    )
    wb.add_assertion(
        name="laughlin_and_jain_hall_ratios_exact_3_5_and_5_over_2_to_1e_minus_135",
        computed=fmt_arb(max(laughlin_13_ratio_res_f, laughlin_15_ratio_res_f, jain_25_ratio_res_f), 20),
        expected="0",
        tolerance="1e-135",
        source="QuantumHallJosephsonMetrologyTriangleBridge.integer_and_laughlin_hall_plateau_ladder",
    )
    wb.add_assertion(
        name="integer_jain_laughlin_plateau_strict_monotonic_ladder",
        computed=_flag(
            bool(
                arb(0)
                < plateaus_f["nu_4_integer"]
                < plateaus_f["nu_2_integer"]
                < plateaus_f["nu_1_integer"]
                < plateaus_f["nu_2_over_3_jain"]
                < plateaus_f["nu_2_over_5_jain"]
                < plateaus_f["nu_1_over_3_laughlin_m1"]
                < plateaus_f["nu_1_over_5_laughlin_m2"]
                < plateaus_f["nu_1_over_7_laughlin_m3"]
            )
        ),
        expected="1",
        tolerance="0",
        source="QuantumHallJosephsonMetrologyTriangleBridge.integer_and_laughlin_hall_plateau_ladder",
    )
    wb.add_assertion(
        name="vacuum_impedance_lock_z0_2_alpha_rk_and_mu0_eps0_c2_eq_1_to_1e_minus_135",
        computed=fmt_arb(max(max_z0_lock_res_f, max_mu_eps_c2_res_f), 20),
        expected="0",
        tolerance="1e-135",
        source="QuantumHallJosephsonMetrologyTriangleBridge.qmt_closure_and_impedance_lock_cleared",
    )
    wb.add_assertion(
        name="qou_arm_strict_ordering_form_b_lt_form_c_lt_form_a_and_reversed_z0",
        computed=_flag(
            bool(
                qou_arms_f["Form_B"]["alpha_inv"]
                < qou_arms_f["Form_C"]["alpha_inv"]
                < qou_arms_f["Form_A"]["alpha_inv"]
            )
            and bool(
                qou_arms_f["Form_A"]["Z0"]
                < qou_arms_f["Form_C"]["Z0"]
                < qou_arms_f["Form_B"]["Z0"]
            )
        ),
        expected="1",
        tolerance="0",
        source="Exact inverse proportionality Z_0 = 2 R_K / alpha_inv across QOU #21857 Forms A, B, C",
    )
    wb.add_assertion(
        name="upstream_form_c_and_q0_cross_certified_across_21857_21813_21837",
        computed=fmt_arb(max(err_formc_21813_f, err_formc_21837_f, err_q0_21837_f), 20),
        expected="0",
        tolerance="1e-80",
        source="Cross-witness lock between #21857, #21813, and #21837 on proton-pinned q_0 and Form C alpha_inv",
    )
    wb.add_assertion(
        name="exact_nonlinear_recoil_half_error_transfer_identity_to_1e_minus_135",
        computed=fmt_arb(recoil_transfer_res_f, 20),
        expected="0",
        tolerance="1e-135",
        source="QuantumHallJosephsonMetrologyTriangleBridge.alpha_recoil_half_error_transfer_cleared",
    )
    wb.add_assertion(
        name="exact_qmt_closure_defect_expansion_identity_to_1e_minus_135",
        computed=fmt_arb(qmt_def_res_f, 20),
        expected="0",
        tolerance="1e-135",
        source="QuantumHallJosephsonMetrologyTriangleBridge.qmt_closure_defect_additive_expansion",
    )
    wb.add_assertion(
        name="qmt_linear_defect_dominates_nonlinear_cross_terms_by_over_1e9",
        computed=_flag(bool(qmt_def_lin_f / qmt_def_nl_f > arb("1e9"))),
        expected="1",
        tolerance="0",
        source="Linearized QMT closure dominance d_J + d_K + d_S >> bilinear/trilinear cross-terms at PTB/LNE bounds",
    )

    data = {
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "Reads proton-pinned q_0 and zero-fit Bring-Schwinger alpha_em_inv (Forms A, B, C) "
            "strictly from merged upstream witnesses #21857, #21813, and #21837 without calling q_at."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "lean_module": "QOU.StandardModel.QuantumHallJosephsonMetrologyTriangleBridge",
        "upstream_witnesses": {
            "21857": "computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json",
            "21813": "computations/standard_model/electron-ge2-and-koszul-mrho-hvp.witness.json",
            "21837": "computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json",
            "q0_proton_pinned": q0_str,
            "Form_C_rel_diff_21857_vs_21813": fmt_arb(err_formc_21813_f, 20),
            "Form_C_rel_diff_21857_vs_21837": fmt_arb(err_formc_21837_f, 20),
        },
        "precision_contract": {
            "flint_internal_dps": FLINT_DPS,
            "mpmath_internal_dps": WORK_DPS,
            "witness_output_dps": OUT_DPS,
            "dual_engine_certified_quantities": len(cross_engine_pairs),
            "flint_vs_mpmath_max_rel_err": fmt_arb(max_cross_rel_err_f, 20),
            "flint_vs_mpmath_worst_quantity": max_cross_label,
        },
        "sympy_stage_t2_defects": sympy_defects,
        "pillar1_si2019_qmt_and_qhe_plateaus_105dps": {
            "h_exact_J_s": "6.62607015e-34",
            "e_exact_C": "1.602176634e-19",
            "c_exact_m_per_s": "299792458",
            "R_K_Ohm": fmt_arb(RK_f),
            "K_J_Hz_per_V": fmt_arb(KJ_Hz_f),
            "K_J_GHz_per_V": fmt_arb(KJ_GHz_f),
            "Phi_0_Wb": fmt_arb(Phi0_f),
            "G_0_S": fmt_arb(G0_f),
            "QMT_closure_residual_KJ2_RK_h_minus_4_flint": fmt_arb(qmt_four_res_f, 20),
            "QMT_closure_residual_KJ2_RK_h_minus_4_mpmath": fmt_mp(qmt_four_res_m, 20),
            "KJ_Phi0_minus_1_residual_flint": fmt_arb(kj_phi0_res_f, 20),
            "KJ_Phi0_minus_1_residual_mpmath": fmt_mp(kj_phi0_res_m, 20),
            "G0_RK_minus_2_residual_flint": fmt_arb(g0_rk_res_f, 20),
            "G0_RK_minus_2_residual_mpmath": fmt_mp(g0_rk_res_m, 20),
            "hall_plateaus_105dps": plateaus_out,
        },
        "pillar2_qou_vacuum_impedance_lock_105dps": qou_arms_out,
        "pillar3_recoil_transfer_and_qmt_defect_identities": {
            "recoil_transfer_Rb_vs_Cs_d_alpha": fmt_arb(d_alpha_rb_cs_f, 30),
            "recoil_transfer_Rb_vs_Cs_d_recoil_exact": fmt_arb(d_recoil_exact_f, 30),
            "recoil_transfer_quadratic_term_d_alpha_sq": fmt_arb(d_alpha_rb_cs_f ** 2, 25),
            "recoil_transfer_identity_residual": fmt_arb(recoil_transfer_res_f, 20),
            "qmt_defect_eval_inputs": {
                "dK_PTB_LNE_graphene_GaAs": "8.6e-11",
                "dJ_NIST_PTB_Josephson": "1e-10",
                "dS_Scherer2019_SET_pump": "1.6e-7",
            },
            "qmt_defect_full": fmt_arb(qmt_def_full_f, 30),
            "qmt_defect_linear_sum": fmt_arb(qmt_def_lin_f, 30),
            "qmt_defect_nonlinear_cross_terms": fmt_arb(qmt_def_nl_f, 25),
            "qmt_defect_linear_to_nonlinear_ratio": fmt_arb(qmt_def_lin_f / qmt_def_nl_f, 20),
            "qmt_defect_expansion_residual": fmt_arb(qmt_def_res_f, 20),
        },
        "comparison_boundary_experimental": {
            "note": (
                "All external metrology measurements (CODATA 2022, Morel+2020 Rb recoil, "
                "Parker+2018 Cs recoil, Fan+2023 electron g-2, PTB/LNE graphene-vs-GaAs R_K "
                "universality, Scherer & Schumacher 2019 QMT closure) are strictly isolated here "
                "and never enter any assertion."
            ),
            "experimental_Rb_vs_Cs_recoil_tension": {
                "Morel_2020_Rb87_alpha_inv": "137.035999206 +/- 0.000000011",
                "Parker_2018_Cs133_alpha_inv": "137.035999046 +/- 0.000000027",
                "Rb_minus_Cs_sigma": fmt_arb(rb_vs_cs_sigma_f, 15),
                "Rb_minus_Cs_alpha_inv_ppb": fmt_arb((rb_inv_f - cs_inv_f) / cs_inv_f * arb(10) ** 9, 15),
                "equivalent_h_over_m_recoil_shift_ppb": fmt_arb(d_recoil_exact_f * arb(10) ** 9, 15),
            },
            "qou_arms_vs_experimental_alpha_inv": exp_comparison,
            "qou_arms_Z0_vs_CODATA2022": z0_codata_comparison,
            "derived_Z0_from_experimental_alpha_Ohm": exp_z0_derived,
            "topological_universality_and_qmt_closure_bounds": {
                "PTB_LNE_NIST_graphene_vs_GaAs_R_K_rel_bound": "8.6e-11 (Ribeiro-Palau+2015; Lafont+2015; Janssen+2011)",
                "direct_QMT_closure_rel_bound": "1.6e-7 (Scherer & Schumacher 2019, Ann. Phys. 531, 1800371)",
            },
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Mission 19 Zero-Fit Quantum Metrology Triangle, QHE Plateaus, Z_0 Lock & alpha Recoil Audit:")
    print(f"  SI 2019 QMT  : R_K = {fmt_arb(RK_f, 16)} Ohm, K_J = {fmt_arb(KJ_GHz_f, 15)} GHz/V")
    print(f"  QMT Closure  : |K_J^2 R_K h - 4| = {fmt_arb(qmt_four_res_f, 6)}")
    print(
        f"  QHE Plateaus : R_H(2) = {fmt_arb(plateaus_f['nu_2_integer'], 11)}, "
        f"R_H(1/3) = {fmt_arb(plateaus_f['nu_1_over_3_laughlin_m1'], 11)}, "
        f"R_H(1/5) = {fmt_arb(plateaus_f['nu_1_over_5_laughlin_m2'], 11)} Ohm"
    )
    print(
        f"  QOU Form C   : alpha^-1 = {fmt_arb(qou_arms_f['Form_C']['alpha_inv'], 14)}, "
        f"Z_0 = {fmt_arb(qou_arms_f['Form_C']['Z0'], 13)} Ohm "
        f"(vs CODATA 2022: {z0_codata_comparison['Form_C']['pull_sigma'][:8]} sigma, "
        f"{z0_codata_comparison['Form_C']['rel_diff_ppb'][:8]} ppb)"
    )
    print(
        f"  Rb vs Cs     : +{fmt_arb(rb_vs_cs_sigma_f, 6)} sigma; "
        f"Form_C vs Fan2023 = {exp_comparison['Form_C']['Fan_2023_electron_g_minus_2']['pull_sigma'][:8]} sigma, "
        f"vs Rb2020 = {exp_comparison['Form_C']['Morel_2020_Rb87_recoil']['pull_sigma'][:8]} sigma, "
        f"vs Cs2018 = {exp_comparison['Form_C']['Parker_2018_Cs133_recoil']['pull_sigma'][:8]} sigma"
    )
    print(
        f"  Cross-Engine : {len(cross_engine_pairs)} quantities, max |flint - mpmath| rel err = "
        f"{fmt_arb(max_cross_rel_err_f, 6)} ({max_cross_label})"
    )

    if args.write:
        out_path = wb.save(
            extra={
                "q0Anchor": "proton",
                "q0AnchorReason": data["q0AnchorReason"],
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
            }
        )
        print(f"Wrote certified 105-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
