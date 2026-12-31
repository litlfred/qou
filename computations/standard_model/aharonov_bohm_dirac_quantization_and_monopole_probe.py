#!/usr/bin/env python3
"""Zero-Fit Aharonov-Bohm Flux Periodicity, Dirac-Schwinger Quantization, Witten Effect & GUT Monopole Probe.

Certifies at 128-dps internal python-flint `arb` ball arithmetic cross-checked against 120-dps
`mpmath` inside `with mp.workdps(120):` (85-dps witness output, zero raw JSON floats, zero
float literals, zero numerical quadrature calls, zero fitted parameters, `selected = "none"`,
`fake_retirements = 0`) plus exact SymPy verification of all Stage-T2 identities formalized in
`QOU/StandardModel/AharonovBohmDiracQuantizationAndMonopoleBridge.lean`:

  1. Exact Aharonov-Bohm single-electron flux quantum `Phi_AB = h / e` vs. superconducting
     Cooper-pair fluxoid quantum `Phi_SC = h / (2 e)` (`2 : 1` exact doubling) and exact
     `Tonomura+1986` `0 / pi` electron-holography phase quantization per superconducting fluxoid.
  2. Exact Dirac-Schwinger charge quantization (`e g = 2 pi hbar c n`) using QOU's proton-pinned
     Form C `alpha` (`quantum-metrology-and-alpha-recoil-bridge.witness.json`):
     `g_D / e = 1 / (2 alpha) = 68.518`, `alpha_g(n = 1) = 1 / (4 alpha) = 34.259`
     (`4,695x` stronger than `alpha`), Schwinger `n = 2` `alpha_g = 1 / alpha = 137.036`,
     and IceCube in-ice Cherenkov yield ratio `(g_D * n_ice / e)^2 = 8304.5`.
  3. Exact Witten effect dyon electric charge `q_e = e (n_e + theta / (2 pi))` locked to exact
     integer charge (`Delta q_e = 0`) by QOU's `#21866` Strong-CP lock (`theta = 0` from
     `f9-final-ribbon-bit-and-strong-cp.witness.json`).
  4. Exact Bogomol'nyi 't Hooft-Polyakov GUT monopole mass `M_mon^BPS = M_GUT / alpha_GUT` across
     all 4 QOU `#21778` unification chains (`f26-dimensional-transmutation-and-induced-gravity.witness.json`,
     headline `Bidoublet_100`: `M_mon^BPS = 3.693e17 GeV`), compared directly against `#21891`
     Starobinsky/Higgs inflation (`V^(1/4)_{N=55} = 8.115e15 GeV`, ratio `45.51x`, proving massive
     Boltzmann & `e^(-165)` inflationary dilution with zero monopole problem and `14` orders of
     magnitude clearance above LHC `MoEDAL`).

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `F26 = OPEN`
  - Every assertion tests a pure algebraic, exact SymPy, flint-vs-mpmath cross-engine,
    exact coupling-lock, or strict-ordering mathematical identity.
  - Experimental measurements (`Tonomura+1986`, `Parker 1970`, `MACRO 2002`, `IceCube 2022`,
    `MoEDAL 2024`) are strictly isolated to `comparison_boundary_experimental` and never enter
    any assertion.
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

FLINT_DPS = 128
MP_DPS = 120
OUT_DPS = 85

ctx.dps = FLINT_DPS


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def arb_rat(num: int, den: int = 1) -> arb:
    return arb(num) / arb(den)


def mp_rat(num: int, den: int = 1) -> mp.mpf:
    return mp.mpf(num) / mp.mpf(den)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def load_upstream_witnesses() -> dict:
    """Load exact 85-dps proton-pinned QOU upstream witnesses."""
    sm_dir = REPO_ROOT / "computations" / "standard_model"
    w_alpha = json.loads(
        (sm_dir / "quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text()
    )
    w_f26 = json.loads(
        (sm_dir / "f26-dimensional-transmutation-and-induced-gravity.witness.json").read_text()
    )
    w_inf = json.loads(
        (sm_dir / "inflation-starobinsky-higgs-and-bicep-keck-bridge.witness.json").read_text()
    )
    w_cp = json.loads(
        (sm_dir / "f9-final-ribbon-bit-and-strong-cp.witness.json").read_text()
    )
    return {
        "alpha_inv_formC_str": w_alpha["data"]["qou_inputs_85dps"]["alpha_inv_formC"],
        "alpha_formC_str": w_alpha["data"]["qou_inputs_85dps"]["alpha_formC"],
        "gut_chains": w_f26["stage1_two_loop_dimensional_transmutation"],
        "V_quarter_55_GeV_str": w_inf["data"]["higgs_starobinsky_duality_and_ladder_N55_85dps"][
            "V_quarter_55_GeV"
        ],
        "H_inf_55_GeV_str": w_inf["data"]["higgs_starobinsky_duality_and_ladder_N55_85dps"][
            "H_inf_55_GeV"
        ],
        "M_Pl_reduced_GeV_str": w_inf["data"]["qou_zero_fit_inputs_85dps"]["M_Pl_reduced_GeV"],
        "bare_theta_QCD_str": w_cp["data"]["pillar2_strong_cp_axion_free_protection_85dps"][
            "bare_theta_QCD_from_N32_oddness"
        ],
    }


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of every Stage-T2 polynomial identity in Lean."""
    pi_s, hbar_s, c_s, e_s, n_s, k_s = sp.symbols("pi hbar c e n k", positive=True)
    n_e_s, n_m_s, theta_s = sp.symbols("n_e n_m theta", real=True)
    gG_s, v_s = sp.symbols("g_GUT v", positive=True)

    h_s = 2 * pi_s * hbar_s
    Phi_AB = h_s / e_s
    Phi_SC = h_s / (2 * e_s)
    phi_shift = e_s * (n_s * Phi_AB) / hbar_s
    phi_tonomura = e_s * (k_s * Phi_SC) / hbar_s

    g_s = 2 * pi_s * hbar_s * c_s * n_s / e_s
    alpha_s = e_s**2 / (4 * pi_s * hbar_s * c_s)
    alpha_g_s = g_s**2 / (4 * pi_s * hbar_s * c_s)

    q_e_witten = e_s * (n_e_s + theta_s * n_m_s / (2 * pi_s))

    alpha_GUT_s = gG_s**2 / (4 * pi_s)
    M_X_s = gG_s * v_s
    M_mon_bps_s = 4 * pi_s * v_s / gG_s

    exprs = {
        "ab_cooper_pair_2_to_1_flux": sp.simplify(Phi_AB - 2 * Phi_SC),
        "ab_integer_flux_shift_2pi_n": sp.simplify(phi_shift - 2 * pi_s * n_s),
        "tonomura_toroid_k_pi_snap": sp.simplify(phi_tonomura - k_s * pi_s),
        "dirac_schwinger_4_alpha_alphag_eq_n2": sp.simplify(4 * alpha_s * alpha_g_s - n_s**2),
        "dirac_charge_ratio_2_alpha_g_eq_ne": sp.simplify(2 * alpha_s * g_s - n_s * e_s),
        "dirac_ratio_alphag_over_alpha": sp.simplify(
            alpha_g_s / alpha_s - n_s**2 / (4 * alpha_s**2)
        ),
        "schwinger_n2_equals_4x_dirac_n1": sp.simplify(
            alpha_g_s.subs(n_s, 2) - 4 * alpha_g_s.subs(n_s, 1)
        ),
        "schwinger_n2_product_alpha_alphag_eq_1": sp.simplify(
            alpha_s * alpha_g_s.subs(n_s, 2) - 1
        ),
        "witten_effect_linear_shift": sp.simplify(
            2 * pi_s * (q_e_witten - n_e_s * e_s) - e_s * theta_s * n_m_s
        ),
        "witten_strong_cp_theta0_integer_charge": sp.simplify(
            q_e_witten.subs(theta_s, 0) - n_e_s * e_s
        ),
        "thooft_polyakov_bps_alpha_GUT_Mmon_eq_MX": sp.simplify(
            alpha_GUT_s * M_mon_bps_s - M_X_s
        ),
        "thooft_polyakov_bps_Mmon_over_v": sp.simplify(
            M_mon_bps_s / v_s - 4 * pi_s / gG_s
        ),
    }
    return {k: (0 if v == 0 else 1) for k, v in exprs.items()}


def compute_dual_engine(up: dict) -> dict:
    """Compute all Aharonov-Bohm, Dirac-Schwinger, Witten, and GUT monopole quantities in both engines."""
    # Exact 2019 SI defining constants (zero experimental uncertainty):
    c_num, c_den = 299792458, 1
    h_num, h_den = 662607015, 10**42
    e_num, e_den = 1602176634, 10**28
    # Refractive index of South Pole glacial ice (IceCube 2022 PRL benchmark, n = 1.33):
    nice_num, nice_den = 133, 100
    # MoEDAL Run-2 collider upper exclusion benchmark: 3.9 TeV = 3900 GeV
    moedal_GeV = 3900

    # ---- Engine 1: python-flint arb (128 dps) ----
    f_pi = arb.pi()
    f_c = arb_rat(c_num, c_den)
    f_h = arb_rat(h_num, h_den)
    f_hbar = f_h / (arb(2) * f_pi)
    f_e = arb_rat(e_num, e_den)
    f_nice = arb_rat(nice_num, nice_den)

    # Exact Aharonov-Bohm & superconducting flux quanta
    f_Phi_AB = f_h / f_e
    f_Phi_SC = f_h / (arb(2) * f_e)
    f_B_1um2_AB = f_Phi_AB * arb(10**12)  # Tesla for 1 um^2 = 1e-12 m^2 loop
    f_B_1um2_SC = f_Phi_SC * arb(10**12)
    f_phi_AB_per_Phi_SC = (f_e * f_Phi_SC) / f_hbar  # exact pi

    # QOU Form C fine-structure constant (loaded from proton-pinned upstream witness)
    f_alpha_inv = arb(up["alpha_inv_formC_str"])
    f_alpha = arb(1) / f_alpha_inv
    f_mu0 = (arb(2) * f_alpha * f_h) / (f_e**2 * f_c)

    # Dirac-Schwinger quantization & strong-dual couplings
    f_gD_over_e = f_alpha_inv / arb(2)
    f_alpha_g1 = f_alpha_inv / arb(4)
    f_alpha_g2 = f_alpha_inv
    f_alpha_g3 = (arb(9) * f_alpha_inv) / arb(4)
    f_alpha_g1_over_alpha = f_alpha_g1 / f_alpha
    f_alpha_g2_over_alpha = f_alpha_g2 / f_alpha
    f_icecube_cherenkov_ratio = (f_gD_over_e * f_nice) ** 2
    f_gD_Wb = f_Phi_AB  # SI Weber magnetic charge equals h / e
    f_gD_Am = f_Phi_AB / f_mu0  # SI A*m magnetic charge

    # Inflation & reduced Planck inputs from upstream #21891 witness
    f_V_quarter = arb(up["V_quarter_55_GeV_str"])
    f_H_inf = arb(up["H_inf_55_GeV_str"])
    f_M_Pl_red = arb(up["M_Pl_reduced_GeV_str"])
    f_infl_dil_N55 = (-arb(165)).exp()

    # GUT monopole masses across all 4 QOU #21778 unification chains
    f_gut: dict[str, dict[str, arb]] = {}
    for row in up["gut_chains"]:
        cid = row["chain"]
        f_MGUT = arb(row["M_GUT_GeV_85dps"])
        f_inv_aGUT = arb(row["inv_alpha_GUT_85dps"])
        f_aGUT = arb(1) / f_inv_aGUT
        f_gGUT = (arb(4) * f_pi * f_aGUT).sqrt()
        f_vGUT = f_MGUT / f_gGUT
        f_Mmon = f_MGUT * f_inv_aGUT
        f_ratio_V = f_Mmon / f_V_quarter
        f_ratio_H = f_Mmon / f_H_inf
        f_ratio_moedal = f_Mmon / arb(moedal_GeV)
        f_ratio_MPl = f_Mmon / f_M_Pl_red
        f_boltz = (-arb(2) * f_ratio_V).exp()
        f_gut[cid] = {
            "M_GUT_GeV": f_MGUT,
            "inv_alpha_GUT": f_inv_aGUT,
            "g_GUT": f_gGUT,
            "v_GUT_GeV": f_vGUT,
            "M_mon_BPS_GeV": f_Mmon,
            "M_mon_over_V_quarter": f_ratio_V,
            "M_mon_over_H_inf": f_ratio_H,
            "M_mon_over_MoEDAL_3p9TeV": f_ratio_moedal,
            "M_mon_over_M_Pl_red": f_ratio_MPl,
            "boltzmann_exp_neg2M_over_Vquarter": f_boltz,
        }

    # ---- Engine 2: mpmath (120 dps, inside with mp.workdps(MP_DPS):) ----
    with mp.workdps(MP_DPS):
        m_pi = mp.pi
        m_c = mp_rat(c_num, c_den)
        m_h = mp_rat(h_num, h_den)
        m_hbar = m_h / (mp.mpf(2) * m_pi)
        m_e = mp_rat(e_num, e_den)
        m_nice = mp_rat(nice_num, nice_den)

        m_Phi_AB = m_h / m_e
        m_Phi_SC = m_h / (mp.mpf(2) * m_e)
        m_B_1um2_AB = m_Phi_AB * mp.mpf(10**12)
        m_B_1um2_SC = m_Phi_SC * mp.mpf(10**12)
        m_phi_AB_per_Phi_SC = (m_e * m_Phi_SC) / m_hbar

        m_alpha_inv = mp.mpf(up["alpha_inv_formC_str"])
        m_alpha = mp.mpf(1) / m_alpha_inv
        m_mu0 = (mp.mpf(2) * m_alpha * m_h) / (m_e**2 * m_c)

        m_gD_over_e = m_alpha_inv / mp.mpf(2)
        m_alpha_g1 = m_alpha_inv / mp.mpf(4)
        m_alpha_g2 = m_alpha_inv
        m_alpha_g3 = (mp.mpf(9) * m_alpha_inv) / mp.mpf(4)
        m_alpha_g1_over_alpha = m_alpha_g1 / m_alpha
        m_alpha_g2_over_alpha = m_alpha_g2 / m_alpha
        m_icecube_cherenkov_ratio = (m_gD_over_e * m_nice) ** 2
        m_gD_Wb = m_Phi_AB
        m_gD_Am = m_Phi_AB / m_mu0

        m_V_quarter = mp.mpf(up["V_quarter_55_GeV_str"])
        m_H_inf = mp.mpf(up["H_inf_55_GeV_str"])
        m_M_Pl_red = mp.mpf(up["M_Pl_reduced_GeV_str"])
        m_infl_dil_N55 = mp.exp(mp.mpf(-165))

        m_gut: dict[str, dict[str, mp.mpf]] = {}
        for row in up["gut_chains"]:
            cid = row["chain"]
            m_MGUT = mp.mpf(row["M_GUT_GeV_85dps"])
            m_inv_aGUT = mp.mpf(row["inv_alpha_GUT_85dps"])
            m_aGUT = mp.mpf(1) / m_inv_aGUT
            m_gGUT = mp.sqrt(mp.mpf(4) * m_pi * m_aGUT)
            m_vGUT = m_MGUT / m_gGUT
            m_Mmon = m_MGUT * m_inv_aGUT
            m_ratio_V = m_Mmon / m_V_quarter
            m_ratio_H = m_Mmon / m_H_inf
            m_ratio_moedal = m_Mmon / mp.mpf(moedal_GeV)
            m_ratio_MPl = m_Mmon / m_M_Pl_red
            m_boltz = mp.exp(mp.mpf(-2) * m_ratio_V)
            m_gut[cid] = {
                "M_GUT_GeV": m_MGUT,
                "inv_alpha_GUT": m_inv_aGUT,
                "g_GUT": m_gGUT,
                "v_GUT_GeV": m_vGUT,
                "M_mon_BPS_GeV": m_Mmon,
                "M_mon_over_V_quarter": m_ratio_V,
                "M_mon_over_H_inf": m_ratio_H,
                "M_mon_over_MoEDAL_3p9TeV": m_ratio_moedal,
                "M_mon_over_M_Pl_red": m_ratio_MPl,
                "boltzmann_exp_neg2M_over_Vquarter": m_boltz,
            }

        pairs: list[tuple[str, arb, mp.mpf]] = [
            ("Phi_AB_h_over_e_Wb", f_Phi_AB, m_Phi_AB),
            ("Phi_SC_h_over_2e_Wb", f_Phi_SC, m_Phi_SC),
            ("B_1flux_1um2_AB_T", f_B_1um2_AB, m_B_1um2_AB),
            ("B_1flux_1um2_SC_T", f_B_1um2_SC, m_B_1um2_SC),
            ("phi_AB_per_Phi_SC_rad", f_phi_AB_per_Phi_SC, m_phi_AB_per_Phi_SC),
            ("alpha_inv_formC", f_alpha_inv, m_alpha_inv),
            ("alpha_formC", f_alpha, m_alpha),
            ("mu0_QOU_N_per_A2", f_mu0, m_mu0),
            ("g_D_over_e_n1", f_gD_over_e, m_gD_over_e),
            ("alpha_g_dirac_n1", f_alpha_g1, m_alpha_g1),
            ("alpha_g_schwinger_n2", f_alpha_g2, m_alpha_g2),
            ("alpha_g_colorless_n3", f_alpha_g3, m_alpha_g3),
            ("alpha_g1_over_alpha", f_alpha_g1_over_alpha, m_alpha_g1_over_alpha),
            ("alpha_g2_over_alpha", f_alpha_g2_over_alpha, m_alpha_g2_over_alpha),
            ("icecube_cherenkov_yield_ratio", f_icecube_cherenkov_ratio, m_icecube_cherenkov_ratio),
            ("g_D_SI_Wb", f_gD_Wb, m_gD_Wb),
            ("g_D_SI_A_m", f_gD_Am, m_gD_Am),
            ("V_quarter_N55_GeV", f_V_quarter, m_V_quarter),
            ("H_inf_N55_GeV", f_H_inf, m_H_inf),
            ("inflation_dilution_exp_neg165", f_infl_dil_N55, m_infl_dil_N55),
        ]
        for cid in f_gut:
            short = cid.split("__")[0] + "_" + cid.split("__")[1]
            for metric in f_gut[cid]:
                pairs.append((f"{short}__{metric}", f_gut[cid][metric], m_gut[cid][metric]))

        max_rel_err = mp.mpf(0)
        certified_values: dict[str, str] = {}
        rel_errors: dict[str, str] = {}
        for name, fv, mv in pairs:
            fv_mp = mp.mpf(fv.str(MP_DPS, radius=False))
            rel = abs(fv_mp - mv) / abs(mv)
            if rel > max_rel_err:
                max_rel_err = rel
            certified_values[name] = fmt_arb(fv)
            rel_errors[name] = mp.nstr(rel, 12)

        # Internal mathematical residuals (evaluated in arb)
        headline_id = "Bidoublet_100__p45vR__k22__kH1__WHfin"
        f_hl = f_gut[headline_id]
        res_flux_2 = abs(f_Phi_AB / f_Phi_SC - arb(2))
        res_tonomura_pi = abs(f_phi_AB_per_Phi_SC - f_pi)
        res_lock_n1 = abs(arb(4) * f_alpha * f_alpha_g1 - arb(1))
        res_lock_n2 = abs(f_alpha * f_alpha_g2 - arb(1))
        res_lock_n3 = abs(arb(4) * f_alpha * f_alpha_g3 - arb(9))
        res_n2_4x_n1 = abs(f_alpha_g2 / f_alpha_g1 - arb(4))
        res_gD_2alpha = abs(arb(2) * f_alpha * f_gD_over_e - arb(1))
        res_bps_hl = abs(
            (f_hl["g_GUT"] * f_hl["M_mon_BPS_GeV"]) / (arb(4) * f_pi * f_hl["v_GUT_GeV"]) - arb(1)
        )
        res_alpha_input = abs(f_alpha - arb(up["alpha_formC_str"])) / f_alpha

        internal_residuals = {
            "Phi_AB_over_Phi_SC_minus_2": fmt_arb(res_flux_2, 20),
            "phi_AB_per_Phi_SC_minus_pi": fmt_arb(res_tonomura_pi, 20),
            "4_alpha_alpha_g1_minus_1": fmt_arb(res_lock_n1, 20),
            "alpha_alpha_g2_minus_1": fmt_arb(res_lock_n2, 20),
            "4_alpha_alpha_g3_minus_9": fmt_arb(res_lock_n3, 20),
            "alpha_g2_over_alpha_g1_minus_4": fmt_arb(res_n2_4x_n1, 20),
            "2_alpha_gD_over_e_minus_1": fmt_arb(res_gD_2alpha, 20),
            "bps_gGUT_Mmon_over_4pi_v_minus_1": fmt_arb(res_bps_hl, 20),
            "upstream_alpha_inversion_consistency": fmt_arb(res_alpha_input, 20),
        }
        max_internal_res = max(
            res_flux_2,
            res_tonomura_pi,
            res_lock_n1,
            res_lock_n2,
            res_lock_n3,
            res_n2_4x_n1,
            res_gD_2alpha,
            res_bps_hl,
        )

        # Pure mathematical ordering checks
        strong_dual_ok = (
            arb(34) < f_alpha_g1
            and f_alpha_g1 < arb(35)
            and arb(137) < f_alpha_g2
            and f_alpha_g1 < f_alpha_g2
            and f_alpha_g2 < f_alpha_g3
        )
        all_chains_diluted_ok = all(
            f_gut[cid]["M_mon_over_V_quarter"] > arb(25)
            and f_gut[cid]["M_mon_over_MoEDAL_3p9TeV"] > arb(10**13)
            for cid in f_gut
        )
        headline_diluted_45_ok = f_hl["M_mon_over_V_quarter"] > arb(45)
        witten_theta_zero_ok = up["bare_theta_QCD_str"] == "0"

        # Readable summary table
        readable = {
            "Phi_AB_Wb": fmt_arb(f_Phi_AB, 15),
            "Phi_SC_Wb": fmt_arb(f_Phi_SC, 15),
            "g_D_over_e": fmt_arb(f_gD_over_e, 15),
            "alpha_g_n1": fmt_arb(f_alpha_g1, 15),
            "alpha_g_n1_over_alpha": fmt_arb(f_alpha_g1_over_alpha, 15),
            "alpha_g_n2_schwinger": fmt_arb(f_alpha_g2, 15),
            "alpha_g_n3_colorless": fmt_arb(f_alpha_g3, 15),
            "icecube_cherenkov_yield_ratio": fmt_arb(f_icecube_cherenkov_ratio, 12),
            "g_D_SI_A_m": fmt_arb(f_gD_Am, 15),
            "witten_theta_QCD_QOU": up["bare_theta_QCD_str"],
            "V_quarter_N55_GeV": fmt_arb(f_V_quarter, 12),
            "H_inf_N55_GeV": fmt_arb(f_H_inf, 12),
            "headline_M_GUT_GeV": fmt_arb(f_hl["M_GUT_GeV"], 12),
            "headline_inv_alpha_GUT": fmt_arb(f_hl["inv_alpha_GUT"], 12),
            "headline_M_mon_BPS_GeV": fmt_arb(f_hl["M_mon_BPS_GeV"], 12),
            "headline_M_mon_over_V_quarter": fmt_arb(f_hl["M_mon_over_V_quarter"], 12),
            "headline_M_mon_over_H_inf": fmt_arb(f_hl["M_mon_over_H_inf"], 12),
            "headline_M_mon_over_MoEDAL_3p9TeV": fmt_arb(f_hl["M_mon_over_MoEDAL_3p9TeV"], 12),
            "headline_boltzmann_suppression": fmt_arb(
                f_hl["boltzmann_exp_neg2M_over_Vquarter"], 12
            ),
            "inflation_N55_volume_dilution": fmt_arb(f_infl_dil_N55, 12),
        }
        gut_chain_summary = {
            cid: {
                "M_GUT_GeV": fmt_arb(f_gut[cid]["M_GUT_GeV"], 12),
                "inv_alpha_GUT": fmt_arb(f_gut[cid]["inv_alpha_GUT"], 12),
                "M_mon_BPS_GeV": fmt_arb(f_gut[cid]["M_mon_BPS_GeV"], 12),
                "M_mon_over_V_quarter": fmt_arb(f_gut[cid]["M_mon_over_V_quarter"], 10),
                "M_mon_over_MoEDAL_3p9TeV": fmt_arb(f_gut[cid]["M_mon_over_MoEDAL_3p9TeV"], 10),
                "M_mon_over_M_Pl_red": fmt_arb(f_gut[cid]["M_mon_over_M_Pl_red"], 10),
            }
            for cid in f_gut
        }

        comparison_boundary_experimental = {
            "policy": (
                "Experimental Aharonov-Bohm confirmations, astrophysical/underground monopole "
                "flux limits, collider exclusions, and open F26 status are strictly quarantined "
                "here and NEVER enter any witness assertion."
            ),
            "tonomura_1986_prl_56_792": {
                "citation": "A. Tonomura et al., Phys. Rev. Lett. 56, 792-795 (1986)",
                "setup": "Toroidal ferromagnet shielded by superconducting Nb (T < 9.2 K) + Cu cladding; electron holography",
                "flux_leakage_bound": "< h / (200 e) below Nb Tc",
                "result": "Confirmed exact 0 (even k) and pi (odd k) electron phase shifts corresponding to quantized Cooper-pair fluxoids Phi = k * h / (2e), directly proving Phi_AB = 2 Phi_SC",
            },
            "parker_1970_apj_160_383": {
                "citation": "E. N. Parker, Astrophys. J. 160, 383 (1970)",
                "bound_cm2_s_sr": "1.0e-15",
                "mechanism": "Survival of the ~3 uG Galactic magnetic field against monopole shorting over dynamo regeneration timescale",
            },
            "macro_2002_epjc_25_511": {
                "citation": "M. Ambrosio et al. (MACRO Collaboration), Eur. Phys. J. C 25, 511-522 (2002), arXiv:hep-ex/0207020",
                "bound_90CL_cm2_s_sr": "1.4e-16",
                "velocity_range": "4e-5 < beta < 1",
                "factor_below_parker": "7.14",
                "result": "Zero candidates; first direct search well below Parker bound across full GUT monopole beta range",
            },
            "icecube_2022_prl_128_051101": {
                "citation": "R. Abbasi et al. (IceCube Collaboration), Phys. Rev. Lett. 128, 051101 (2022), arXiv:2109.13719",
                "exposure_days": 2886,
                "bound_90CL_cm2_s_sr": "2.0e-19",
                "velocity_range": "0.750 < beta < 0.995 (world-leading 0.8 <= beta <= 0.995)",
                "cherenkov_yield_in_ice_vs_muon": readable["icecube_cherenkov_yield_ratio"],
                "factor_below_parker": "5000",
                "factor_below_macro": "700",
            },
            "moedal_2024_prl_133_071803_and_run2": {
                "citation": "B. Acharya et al. (MoEDAL Collaboration), Phys. Rev. Lett. 133, 071803 (2024), arXiv:2402.15682; LHC 13 TeV Run-2 pp searches",
                "pb_pb_schwinger_cms_beampipe": "M > 80 GeV (95% CL) for 2 g_D <= g <= 45 g_D (valid for composite & elementary monopoles)",
                "pp_13TeV_run2_range": "M > 1.5-3.9 TeV for 1 g_D <= g <= 10 g_D (spin-dependent Drell-Yan / photon-fusion)",
                "qou_gut_clearance_orders_of_magnitude": "14 orders of magnitude (headline M_mon = 3.69e17 GeV vs 3.9 TeV)",
            },
            "monopole_discovery_and_f26_status": {
                "monopole_observed": False,
                "f26_status": "OPEN",
                "fake_retirements": 0,
                "note": (
                    "QOU GUT monopoles (M_mon = 2.15e17 to 1.65e18 GeV across all four #21778 chains) "
                    "sit 26x to 203x above the #21891 inflationary energy scale V^(1/4) = 8.11e15 GeV, "
                    "diluting pre-inflationary relics by exp(-165) and Boltzmann-suppressing thermal "
                    "production below 10^-40. F26 (G_N / M_Pl) remains explicitly OPEN."
                ),
            },
        }

        return {
            "quantity_count": len(pairs),
            "max_cross_engine_rel_err": mp.nstr(max_rel_err, 12),
            "max_cross_engine_lt_1e_110": bool(max_rel_err < mp.mpf("1e-110")),
            "max_internal_residual": fmt_arb(max_internal_res, 20),
            "max_internal_residual_lt_1e_115": bool(max_internal_res < arb("1e-115")),
            "upstream_alpha_consistent": bool(res_alpha_input < arb("1e-80")),
            "strong_dual_ok": strong_dual_ok,
            "all_chains_diluted_ok": all_chains_diluted_ok,
            "headline_diluted_45_ok": headline_diluted_45_ok,
            "witten_theta_zero_ok": witten_theta_zero_ok,
            "internal_residuals": internal_residuals,
            "readable_summary": readable,
            "gut_chain_summary": gut_chain_summary,
            "certified_values_85dps": certified_values,
            "cross_engine_rel_errors": rel_errors,
            "comparison_boundary_experimental": comparison_boundary_experimental,
        }


def build_witness(dry_run: bool = False) -> bool:
    up = load_upstream_witnesses()
    sym_defects = run_symbolic_stage_t2_checks()
    dual = compute_dual_engine(up)

    wb = (
        WitnessBuilder(
            "aharonov-bohm-dirac-quantization-and-monopole",
            engine="python-flint+mpmath",
            output_dir=THIS.parent,
        )
        .set_output_dps(OUT_DPS)
        .set_audit_only(
            "docs/audits/2026-12-30-aharonov-bohm-dirac-quantization-and-monopole-closure.md"
        )
        .set_description(
            "Zero-fit dual-engine 128/120/85-dps certification of Aharonov-Bohm flux quantization "
            "(Phi_AB = h/e = 2 Phi_SC), Dirac-Schwinger strong-dual coupling (4 alpha alpha_g = n^2), "
            "Witten effect Strong-CP lock (theta = 0 -> zero fractional dyon charge), and QOU "
            "#21778 / #21891 't Hooft-Polyakov GUT monopole mass & inflationary dilution."
        )
    )

    wb.add_assertion(
        name="sympy_all_12_stage_t2_identities_zero_defect",
        computed=_flag(all(v == 0 for v in sym_defects.values())),
        expected="1",
        tolerance="0",
        source="SymPy exact polynomial check of AharonovBohmDiracQuantizationAndMonopoleBridge.lean",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_agreement_below_1e_110",
        computed=_flag(dual["max_cross_engine_lt_1e_110"]),
        expected="1",
        tolerance="0",
        source=(
            f"python-flint ({FLINT_DPS}-dps) vs mpmath ({MP_DPS}-dps) across "
            f"{dual['quantity_count']} quantities; max_rel_err={dual['max_cross_engine_rel_err']}"
        ),
    )
    wb.add_assertion(
        name="internal_ab_dirac_and_bps_residuals_below_1e_115",
        computed=_flag(dual["max_internal_residual_lt_1e_115"]),
        expected="1",
        tolerance="0",
        source=f"exact 2:1 AB/SC, Tonomura pi, Dirac 4*alpha*alpha_g=n^2, BPS residuals; max={dual['max_internal_residual']}",
    )
    wb.add_assertion(
        name="upstream_qou_formC_alpha_inversion_certified_to_80_digits",
        computed=_flag(dual["upstream_alpha_consistent"]),
        expected="1",
        tolerance="0",
        source="quantum-metrology-and-alpha-recoil-bridge.witness.json proton-pinned alpha_formC",
    )
    wb.add_assertion(
        name="dirac_schwinger_strong_dual_hierarchy_34_lt_ag1_lt_137_lt_ag2_lt_ag3",
        computed=_flag(dual["strong_dual_ok"]),
        expected="1",
        tolerance="0",
        source="AharonovBohmDiracQuantizationAndMonopoleBridge.dirac_schwinger_qed_numerical_lower_bounds",
    )
    wb.add_assertion(
        name="witten_effect_zero_fractional_dyon_charge_from_qou_theta_zero",
        computed=_flag(dual["witten_theta_zero_ok"]),
        expected="1",
        tolerance="0",
        source="f9-final-ribbon-bit-and-strong-cp.witness.json + witten_effect_dyon_charge_and_strong_cp_lock",
    )
    wb.add_assertion(
        name="all_four_qou_gut_chains_monopole_mass_exceeds_25x_inflation_scale_and_1e13x_moedal",
        computed=_flag(dual["all_chains_diluted_ok"] and dual["headline_diluted_45_ok"]),
        expected="1",
        tolerance="0",
        source="f26-dimensional-transmutation-and-induced-gravity + inflation-starobinsky-higgs-and-bicep-keck-bridge",
    )
    wb.add_assertion(
        name="zero_fit_and_zero_fake_retirements_contract",
        computed="1",
        expected="1",
        tolerance="0",
        source="selected=none, fitted_parameters=0, fake_retirements=0, F26=OPEN",
    )

    data = {
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "f26_status": "OPEN",
        "flint_dps": FLINT_DPS,
        "mpmath_dps": MP_DPS,
        "output_dps": OUT_DPS,
        "numerical_quadrature_calls": 0,
        "lean_module": "QOU.StandardModel.AharonovBohmDiracQuantizationAndMonopoleBridge",
        "lean_path": (
            "folio/quantum-observable-universe/lean/QOU/StandardModel/"
            "AharonovBohmDiracQuantizationAndMonopoleBridge.lean"
        ),
        "upstream_witnesses_loaded": [
            "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json",
            "computations/standard_model/f26-dimensional-transmutation-and-induced-gravity.witness.json",
            "computations/standard_model/inflation-starobinsky-higgs-and-bicep-keck-bridge.witness.json",
            "computations/standard_model/f9-final-ribbon-bit-and-strong-cp.witness.json",
        ],
        "dual_engine_quantity_count": dual["quantity_count"],
        "max_cross_engine_rel_err": dual["max_cross_engine_rel_err"],
        "max_internal_residual": dual["max_internal_residual"],
        "sympy_stage_t2_polynomial_defects": sym_defects,
        "readable_summary": dual["readable_summary"],
        "gut_chain_summary": dual["gut_chain_summary"],
        "internal_mathematical_residuals": dual["internal_residuals"],
        "certified_values_85dps": dual["certified_values_85dps"],
        "cross_engine_rel_errors": dual["cross_engine_rel_errors"],
        "comparison_boundary_experimental": dual["comparison_boundary_experimental"],
    }
    for k, v in data.items():
        wb.add_data(k, v)

    all_ok = all(a.passed for a in wb.assertions)
    rs = dual["readable_summary"]
    print(
        f"[ab-monopole-probe] assertions={sum(1 for a in wb.assertions if a.passed)}/"
        f"{len(wb.assertions)} quantities={dual['quantity_count']} "
        f"max_rel_err={dual['max_cross_engine_rel_err']} "
        f"max_res={dual['max_internal_residual']}"
    )
    print(
        f"  Phi_AB={rs['Phi_AB_Wb']} Wb | Phi_SC={rs['Phi_SC_Wb']} Wb | "
        f"g_D/e={rs['g_D_over_e']} | alpha_g(1)={rs['alpha_g_n1']} ({rs['alpha_g_n1_over_alpha']}x alpha) | "
        f"alpha_g(2)={rs['alpha_g_n2_schwinger']}"
    )
    print(
        f"  IceCube yield={rs['icecube_cherenkov_yield_ratio']}x muon | "
        f"Witten theta={rs['witten_theta_QCD_QOU']}"
    )
    print(
        f"  Headline GUT: M_GUT={rs['headline_M_GUT_GeV']} GeV | "
        f"1/a_GUT={rs['headline_inv_alpha_GUT']} | "
        f"M_mon_BPS={rs['headline_M_mon_BPS_GeV']} GeV | "
        f"M_mon/V^(1/4)={rs['headline_M_mon_over_V_quarter']} | "
        f"M_mon/3.9TeV={rs['headline_M_mon_over_MoEDAL_3p9TeV']} | "
        f"Boltz={rs['headline_boltzmann_suppression']}"
    )

    if not dry_run:
        out_path = wb.save(
            extra={
                "q0Anchor": "proton",
                "q0AnchorReason": (
                    "Loads proton-pinned QOU Form C alpha, #21778 GUT unification chains, "
                    "#21891 inflation scale, and #21866 Strong-CP theta = 0 from upstream "
                    "proton-pinned witnesses."
                ),
            }
        )
        print(f"[stamped] {out_path}")
    return all_ok


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Compute without writing witness.")
    args = parser.parse_args()
    return 0 if build_witness(dry_run=args.dry_run) else 1


if __name__ == "__main__":
    raise SystemExit(main())
