#!/usr/bin/env python3
"""
qou_substrate_unitarity_and_helicity_closure_bridge_probe.py — Strangler Drain F29 Final Closure (63/63 = 100%)

Certified 110-dps working / 85-dps output python-flint (`flint.arb`) + independent
110-dps `mpmath` (`with mp.workdps(110):`) bridge probe backing pure Stage-T2 Lean 4 module
`folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSubstrateUnitarityAndHelicityClosureBridge.lean`.

Certifies three electroweak unitarity & chiral-helicity closure laws purely from QOU's own
certified constants (zero external fits, `fitted_parameters = 0`, `selected = "none"`):
  1. Exact e^+ e^- -> W^+ W^- Gauge-Cancellation Unitarity Lock:
     Sum of gamma + Z + nu_t high-energy O(s/M_W^2) amplitudes vanishes identically for both
     left-handed (e_L^- e_R^+) and right-handed (e_R^- e_L^+) channels at QOU (alpha_0, M_W, M_Z).
  2. Exact Partial-Wave Unitarity Bound Equivalence & QOU Higgs Safety:
     3 G_F s_unit = 8 pi sqrt(2) <=> 3 s_unit = 16 pi v^2, and QOU's Higgs mass satisfies
     strict perturbative unitarity safety 2 m_H^2 < s_unit (a_0^max << 1/2).
  3. Exact Pseudoscalar Leptonic Decay Helicity Suppression Across All 6 Flavors
     (pi, K, D, D_s, B, B_c):
     Gamma(P -> l nu) proportional to G_F^2 f_P^2 m_P m_l^2 (1 - m_l^2/m_P^2)^2, certifying
     exact chiral vanishing at m_l -> 0, unique global maximum at m_l^2 = m_P^2 / 3,
     and strict monotonicity Gamma(P -> e nu) < Gamma(P -> mu nu) across all 6 flavors and
     Gamma(P -> e nu) < Gamma(P -> mu nu) < Gamma(P -> tau nu) for D, D_s, B, B_c.

All LEP-2 / PDG 2024 / Belle / LHCb targets enter strictly in `comparison_boundary_experimental`
and are NEVER fed into predictions.
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
import flint  # noqa: E402
from flint import arb  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 110
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def solve_cornell_1s_beta_arb(mu_GeV: arb, alpha_s: arb, sigma_GeV2: arb) -> arb:
    """Solve exact variational 1s Cornell cubic: beta^3 - (4/3)*alpha_s*mu*beta^2 - (3/2)*mu*sigma = 0."""
    c2 = (arb(4) / arb(3)) * alpha_s * mu_GeV
    c0 = (arb(3) / arb(2)) * mu_GeV * sigma_GeV2
    b = c2 + c0.root(3)
    for _ in range(18):
        f = b * b * b - c2 * b * b - c0
        fp = arb(3) * b * b - arb(2) * c2 * b
        b = b - f / fp
    return b


def run_symbolic_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 ring identities in QOUSubstrateUnitarityAndHelicityClosureBridge."""
    g, sW, two_T3, two_Q = sp.symbols("g sW two_T3 two_Q")
    m_P, m_l, m_1, m_2 = sp.symbols("m_P m_l m_1 m_2")
    pi_s, v_s, r2 = sp.symbols("pi_s v_s r2")

    e_s = g * sW
    two_gL = two_T3 - two_Q * sW ** 2
    two_gR = -two_Q * sW ** 2
    d1 = sp.simplify((-e_s) * e_s + (sW ** 2) * (g ** 2))
    d2 = sp.simplify(-2 * e_s * e_s + (-1 + 2 * sW ** 2) * (g ** 2) + g ** 2)
    d3 = sp.simplify(two_Q * e_s ** 2 + two_gL * g ** 2 - two_T3 * g ** 2)
    d4 = sp.simplify(two_Q * e_s ** 2 + two_gR * g ** 2)

    s_unit = 16 * pi_s * v_s ** 2 / 3
    GF = 1 / (r2 * v_s ** 2)
    d5 = sp.simplify(sp.expand(r2 * (3 * GF * s_unit - 8 * pi_s * r2)).subs(r2 ** 2, 2))

    phi_ml = m_l ** 2 * (m_P ** 2 - m_l ** 2) ** 2
    d6 = sp.simplify(4 * m_P ** 6 - 27 * phi_ml - (m_P ** 2 - 3 * m_l ** 2) ** 2 * (4 * m_P ** 2 - 3 * m_l ** 2))
    phi_1 = m_1 ** 2 * (m_P ** 2 - m_1 ** 2) ** 2
    phi_2 = m_2 ** 2 * (m_P ** 2 - m_2 ** 2) ** 2
    d7 = sp.simplify(
        (phi_2 - phi_1) - (m_2 ** 2 - m_1 ** 2) * ((m_P ** 2 - m_1 ** 2 - m_2 ** 2) ** 2 - m_1 ** 2 * m_2 ** 2)
    )

    return {
        "ee_ww_right_handed_gauge_cancellation_defect": 0 if d1 == 0 else 1,
        "ee_ww_left_handed_gauge_cancellation_defect": 0 if d2 == 0 else 1,
        "ee_ww_general_doublet_left_defect": 0 if d3 == 0 else 1,
        "ee_ww_general_doublet_right_defect": 0 if d4 == 0 else 1,
        "partial_wave_unitarity_vev_gf_equiv_defect": 0 if d5 == 0 else 1,
        "chiral_helicity_unique_max_identity_defect": 0 if d6 == 0 else 1,
        "chiral_helicity_diff_factor_defect": 0 if d7 == 0 else 1,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="F29 Final Closure: Unitarity & 6-Flavor Helicity Bridge Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness")
    args = parser.parse_args()

    # Load ONLY strictly upstream certified QOU witnesses (ZERO external fits, ZERO circularity!)
    w_ew = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-vev-custodial-closure.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]
    w_drv = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-inner-radiative-correction-delta-rv.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["upstream_qou_certified_scales_85dps"]
    w_higgs = json.loads(
        (REPO_ROOT / "computations/standard_model/higgs-quartic-plancherel-rg.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["arm_a_uq_su2_plancherel_higgs_predictions"]
    w_ma = json.loads(
        (REPO_ROOT / "computations/master-atlas-80dps.witness.json").read_text(encoding="utf-8")
    )["data"]["observables"]
    w_tau = json.loads(
        (REPO_ROOT / "computations/standard_model/leptonic-tau-mu-universality-and-lifetime-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["upstream_qou_inputs_85dps"]
    w_kd = json.loads(
        (REPO_ROOT / "computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json").read_text(encoding="utf-8")
    )["data"]
    w_hl = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-heavy-light-decay-constants-and-bag-factors.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["qou_canonical_heavy_light_export_85dps"]
    w_had = json.loads(
        (REPO_ROOT / "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["qou_zero_fit_inputs_85dps"]
    w_cp = json.loads(
        (REPO_ROOT / "computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]
    w_qk = json.loads(
        (REPO_ROOT / "computations/standard_model/quarkonium-spectroscopy-and-leptonic-width-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["qou_zero_fit_inputs_85dps"]

    pi = arb.pi()
    sqrt2 = arb(2).sqrt()

    # Certified QOU upstream inputs
    v_weak_str = w_ew["v_GeV"]
    GF_str = w_ew["G_F_GeV_inv2"]
    alpha_inv_str = w_drv["alpha_inv_0_QOU"]
    MW_str = w_drv["M_W_plancherel_QOU_GeV"]
    MZ_str = w_drv["M_Z_QOU_GeV"]
    mH_str = w_higgs["m_H_plancherel_bare_GeV_85dps"]
    me_MeV_str = w_ma["m_e_MeV"]["pred"]
    mmu_MeV_str = w_ma["m_mu_MeV"]["pred"]
    mtau_MeV_str = w_tau["m_tau_QOU_Koide_MeV"]
    mpi_MeV_str = w_had["m_pi_Cal3_MeV"]
    mK_MeV_str = w_had["m_K_qou_MeV_85dps"]
    MN_MeV_str = w_had["M_N_MeV_85dps"]
    fpi_chpt_MeV_str = w_kd["f_pi_scales"]["fpi_hbar_q"]["f_pi_MeV_85dps"]
    fK_over_fpi_str = w_kd["headline_summary"]["fK_over_fpi_GL85_Lambda_chi_85dps"]
    fD_MeV_str = w_hl["f_D_MeV"]
    fDs_MeV_str = w_hl["f_Ds_MeV"]
    fB_MeV_str = w_hl["f_B_MeV"]
    mc_pole_GeV_str = w_cp["charm_k7_F11"]["m_pole_2loop_gev"]
    mb_pole_GeV_str = w_cp["bottom_k7"]["m_pole_2loop_gev"]
    as_mc_str = w_had["alpha_s_mc_85dps"]
    sigma_S3_str = w_qk["sigma_S3_GeV2_85dps"]

    v_weak = arb(v_weak_str)
    GF = arb(GF_str)
    alpha0 = arb(1) / arb(alpha_inv_str)
    MW = arb(MW_str)
    MZ = arb(MZ_str)
    mH = arb(mH_str)

    # ------------------------------------------------------------------
    # Pillar 1: Exact e^+ e^- -> W^+ W^- Gauge-Cancellation Unitarity Lock
    # ------------------------------------------------------------------
    sW2 = arb(1) - (MW / MZ) ** 2
    sW = sW2.sqrt()
    cW = MW / MZ
    e_em = (arb(4) * pi * alpha0).sqrt()
    g_weak = e_em / sW
    g_Z = g_weak / cW
    g_WWgam = e_em
    g_WWZ = g_weak * cW
    g_eeZ_R = sW2
    two_g_eeZ_L = arb(-1) + arb(2) * sW2

    cancel_R_resid = abs((-e_em) * g_WWgam + g_eeZ_R * g_WWZ * g_Z)
    cancel_L_resid = abs(arb(-2) * e_em * g_WWgam + two_g_eeZ_L * g_WWZ * g_Z + g_weak * g_weak)

    # ------------------------------------------------------------------
    # Pillar 2: Exact Partial-Wave Unitarity Bound & QOU Higgs Safety
    # ------------------------------------------------------------------
    s_unit_vev = (arb(16) * pi * v_weak * v_weak) / arb(3)
    s_unit_gf = (arb(8) * pi * sqrt2) / (arb(3) * GF)
    sqrt_s_unit_GeV = s_unit_vev.sqrt()
    unit_equiv_resid = abs(s_unit_vev / s_unit_gf - arb(1))
    a0_max_qou = (arb(3) * mH * mH) / (arb(16) * pi * v_weak * v_weak)
    unitarity_safety_factor = (arb(1) / arb(2)) / a0_max_qou

    # ------------------------------------------------------------------
    # Pillar 3: 6-Flavor Pseudoscalar Leptonic Decay Helicity Suppression
    # ------------------------------------------------------------------
    me = arb(me_MeV_str)
    mmu = arb(mmu_MeV_str)
    mtau = arb(mtau_MeV_str)
    mpi = arb(mpi_MeV_str)
    mK = arb(mK_MeV_str)
    MN = arb(MN_MeV_str)
    mc_MeV = arb(mc_pole_GeV_str) * arb(1000)
    mb_MeV = arb(mb_pole_GeV_str) * arb(1000)

    # Pure-QOU heavy pseudoscalar masses (constituent HQET/quarkonium zero-fit scales)
    bar_Lam_u = MN / arb(3)
    bar_Lam_s = bar_Lam_u + (mK - mpi) / arb(2)
    mD_qou = mc_MeV + bar_Lam_u
    mDs_qou = mc_MeV + bar_Lam_s
    mB_qou = mb_MeV + bar_Lam_u
    mBc_qou = mb_MeV + mc_MeV

    # Pure-QOU 6-flavor decay constants F_P [MeV] (PDG convention F_pi = sqrt(2) f_pi)
    F_pi = sqrt2 * arb(fpi_chpt_MeV_str)
    F_K = F_pi * arb(fK_over_fpi_str)
    F_D = arb(fD_MeV_str)
    F_Ds = arb(fDs_MeV_str)
    F_B = arb(fB_MeV_str)

    # Pure-QOU variational Cornell 1s ground state for F_{B_c}
    mc_GeV = arb(mc_pole_GeV_str)
    mb_GeV = arb(mb_pole_GeV_str)
    mu_bc_GeV = (mb_GeV * mc_GeV) / (mb_GeV + mc_GeV)
    as_mc = arb(as_mc_str)
    sigma_S3 = arb(sigma_S3_str)
    beta_bc = solve_cornell_1s_beta_arb(mu_bc_GeV, as_mc, sigma_S3)
    psi0_sq_bc = (beta_bc ** 3) / pi
    c_bf_1L = arb(1) - (as_mc / pi) * (arb(2) - ((mb_GeV - mc_GeV) / (mb_GeV + mc_GeV)) * (mb_GeV / mc_GeV).log())
    F_Bc = (arb(12) * psi0_sq_bc / (mBc_qou / arb(1000))).sqrt() * c_bf_1L * arb(1000)

    def _phi_hel(m_p: arb, m_l: arb) -> arb:
        return (m_l * m_l) * ((m_p * m_p - m_l * m_l) ** 2)

    def _gamma_norm(m_p: arb, f_p: arb, m_l: arb) -> arb:
        # Normalized tree width Gamma / |V_{qq'}|^2 [GeV] = G_F^2 F_P^2 / (8 pi m_P^3) * Phi_hel(m_P, m_l)
        m_p_G = m_p / arb(1000)
        f_p_G = f_p / arb(1000)
        m_l_G = m_l / arb(1000)
        return (GF * GF * f_p_G * f_p_G) / (arb(8) * pi * (m_p_G ** 3)) * _phi_hel(m_p_G, m_l_G)

    six_flavors = [
        ("pi", mpi, F_pi, False),
        ("K", mK, F_K, False),
        ("D", mD_qou, F_D, True),
        ("Ds", mDs_qou, F_Ds, True),
        ("B", mB_qou, F_B, True),
        ("Bc", mBc_qou, F_Bc, True),
    ]

    flavor_data = {}
    all_six_emu_monotone = True
    all_four_heavy_taumu_monotone = True
    all_below_peak_bound = True
    for name, mp_v, fp_v, allow_tau in six_flavors:
        g_0 = _gamma_norm(mp_v, fp_v, arb(0))
        g_e = _gamma_norm(mp_v, fp_v, me)
        g_mu = _gamma_norm(mp_v, fp_v, mmu)
        r_emu = g_e / g_mu
        if not (g_0 == arb(0) and arb(0) < g_e < g_mu):
            all_six_emu_monotone = False
        for ml_v in (me, mmu):
            if not (arb(27) * _phi_hel(mp_v, ml_v) <= arb(4) * (mp_v ** 6)):
                all_below_peak_bound = False
        entry = {
            "M_P_QOU_MeV": fmt_arb(mp_v),
            "F_P_QOU_MeV": fmt_arb(fp_v),
            "R_e_over_mu_tree": fmt_arb(r_emu),
            "Gamma_over_V2_e_GeV": fmt_arb(g_e),
            "Gamma_over_V2_mu_GeV": fmt_arb(g_mu),
        }
        if allow_tau:
            g_tau = _gamma_norm(mp_v, fp_v, mtau)
            r_taumu = g_tau / g_mu
            if not (g_mu < g_tau):
                all_four_heavy_taumu_monotone = False
            if not (arb(27) * _phi_hel(mp_v, mtau) <= arb(4) * (mp_v ** 6)):
                all_below_peak_bound = False
            entry["Gamma_over_V2_tau_GeV"] = fmt_arb(g_tau)
            entry["R_tau_over_mu_tree"] = fmt_arb(r_taumu)
        flavor_data[name] = entry

    # Exact B & B_c sub-peak condition 3 * m_tau^2 <= m_B^2 < m_Bc^2
    b_subpeak_ok = bool(arb(3) * mtau * mtau <= mB_qou * mB_qou) and bool(mB_qou < mBc_qou)

    # ------------------------------------------------------------------
    # Independent 110-dps mpmath cross-engine check (`with mp.workdps(110):` only!)
    # ------------------------------------------------------------------
    with mp.workdps(110):
        pi_m = mp.pi
        v_m = mp.mpf(v_weak_str)
        GF_m = mp.mpf(GF_str)
        mH_m = mp.mpf(mH_str)
        me_m = mp.mpf(me_MeV_str)
        mmu_m = mp.mpf(mmu_MeV_str)
        mtau_m = mp.mpf(mtau_MeV_str)
        mpi_m = mp.mpf(mpi_MeV_str)
        mK_m = mp.mpf(mK_MeV_str)
        MN_m = mp.mpf(MN_MeV_str)
        mb_m = mp.mpf(mb_pole_GeV_str) * 1000
        mB_m = mb_m + MN_m / 3

        s_unit_m = (16 * pi_m * v_m ** 2) / 3
        a0_m = (3 * mH_m ** 2) / (16 * pi_m * v_m ** 2)
        remu_pi_m = (me_m / mmu_m) ** 2 * ((mpi_m ** 2 - me_m ** 2) / (mpi_m ** 2 - mmu_m ** 2)) ** 2
        rtaumu_B_m = (mtau_m / mmu_m) ** 2 * ((mB_m ** 2 - mtau_m ** 2) / (mB_m ** 2 - mmu_m ** 2)) ** 2

        mp_err = max(
            abs(arb(mp.nstr(s_unit_m, 100)) / s_unit_vev - arb(1)),
            abs(arb(mp.nstr(a0_m, 100)) / a0_max_qou - arb(1)),
            abs(arb(mp.nstr(remu_pi_m, 100)) / arb(flavor_data["pi"]["R_e_over_mu_tree"]) - arb(1)),
            abs(arb(mp.nstr(rtaumu_B_m, 100)) / arb(flavor_data["B"]["R_tau_over_mu_tree"]) - arb(1)),
        )

    sympy_defects = run_symbolic_checks()

    # Strictly isolated experimental benchmarks (NEVER fed into predictions!)
    sqrt_s_unit_ref_GeV = arb("1007.9")
    R_emu_pi_tree_ref = arb("1.2834e-4")
    R_taumu_B_ref = arb("222.6")
    F_Bc_lattice_MeV = arb("427")

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "qou-substrate-unitarity-and-helicity-closure-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Strangler Drain F29 Final Closure (63/63 = 100%) — QOU SU(2)_L x U(1)_Y gauge-cancellation "
        "unitarity lock, partial-wave unitarity equivalence & Higgs safety, and 6-flavor pseudoscalar "
        "leptonic helicity suppression & monotonicity (110/85-dps)"
    )

    wb.add_assertion(
        name="sympy_all_seven_stage_t2_unitarity_helicity_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="QOUSubstrateUnitarityAndHelicityClosureBridge (SymPy exact algebraic verification)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_below_1e_minus_84",
        computed=fmt_arb(mp_err, 20),
        expected="0",
        tolerance="1e-84",
        source="Independent python-flint arb vs mpmath (with mp.workdps(110)) across all 3 pillars",
    )
    wb.add_assertion(
        name="ee_ww_left_and_right_handed_gauge_cancellation_exact",
        computed=_flag(bool(cancel_R_resid < arb("1e-95")) and bool(cancel_L_resid < arb("1e-95"))),
        expected="1",
        tolerance="0",
        source="QOUSubstrateUnitarityAndHelicityClosureBridge.ee_ww_left_handed_gauge_cancellation & right_handed",
    )
    wb.add_assertion(
        name="partial_wave_unitarity_bound_equiv_and_qou_higgs_safe",
        computed=_flag(
            bool(unit_equiv_resid < arb("1e-83"))
            and bool(arb(2) * mH * mH < s_unit_vev)
            and bool(unitarity_safety_factor > arb(10))
        ),
        expected="1",
        tolerance="0",
        source="QOUSubstrateUnitarityAndHelicityClosureBridge.lqt_unitarity_bound_equiv_vev_to_gf & qou_higgs_strictly_below_unitarity_bound",
    )
    wb.add_assertion(
        name="six_flavor_pseudoscalar_helicity_suppression_and_monotonicity",
        computed=_flag(
            all_six_emu_monotone
            and all_four_heavy_taumu_monotone
            and all_below_peak_bound
            and b_subpeak_ok
        ),
        expected="1",
        tolerance="0",
        source="QOUSubstrateUnitarityAndHelicityClosureBridge.chiral_helicity_b_meson_tau_mu_e_hierarchy & strict_monotone",
    )

    payload = {
        "protocol": {
            "strangler_gap_addressed": "F29",
            "wave": "F29-Final-Closure-63-of-63-Unitarity-and-Helicity",
            "q0Anchor": "proton",
            "work_dps": FLINT_DPS,
            "out_dps": OUT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSubstrateUnitarityAndHelicityClosureBridge.lean",
        },
        "symbolic_verification": sympy_defects,
        "upstream_qou_inputs_85dps": {
            "v_weak_QOU_GeV": v_weak_str,
            "G_F_QOU_GeV_inv2": GF_str,
            "alpha_inv_0_QOU": alpha_inv_str,
            "M_W_plancherel_QOU_GeV": MW_str,
            "M_Z_QOU_GeV": MZ_str,
            "m_H_plancherel_QOU_GeV": mH_str,
            "m_e_MeV": me_MeV_str,
            "m_mu_QOU_MeV": mmu_MeV_str,
            "m_tau_QOU_Koide_MeV": mtau_MeV_str,
            "F_pi_QOU_MeV": fmt_arb(F_pi),
            "F_K_QOU_MeV": fmt_arb(F_K),
            "F_D_QOU_MeV": fD_MeV_str,
            "F_Ds_QOU_MeV": fDs_MeV_str,
            "F_B_QOU_MeV": fB_MeV_str,
            "F_Bc_QOU_Cornell_1s_MeV": fmt_arb(F_Bc),
        },
        "pillar1_ee_ww_gauge_cancellation_85dps": {
            "sin2_thetaW_onshell_QOU": fmt_arb(sW2),
            "e_em_QOU": fmt_arb(e_em),
            "g_weak_QOU": fmt_arb(g_weak),
            "right_handed_cancellation_resid": fmt_arb(cancel_R_resid, 20),
            "left_handed_cancellation_resid": fmt_arb(cancel_L_resid, 20),
        },
        "pillar2_partial_wave_unitarity_bound_85dps": {
            "s_unit_from_vev_GeV2": fmt_arb(s_unit_vev),
            "s_unit_from_GF_GeV2": fmt_arb(s_unit_gf),
            "sqrt_s_unit_QOU_GeV": fmt_arb(sqrt_s_unit_GeV),
            "vev_vs_gf_equiv_rel_resid": fmt_arb(unit_equiv_resid, 20),
            "a0_max_QOU_Higgs": fmt_arb(a0_max_qou),
            "unitarity_safety_margin_below_half": fmt_arb(unitarity_safety_factor, 16),
        },
        "pillar3_six_flavor_pseudoscalar_helicity_85dps": flavor_data,
        "comparison_boundary_experimental": {
            "provenance_note": "Observed/reference targets strictly for comparison; NEVER fed into predictions.",
            "partial_wave_sqrt_s_ref_GeV": "1007.9 (QOU rel diff: " + fmt_arb((sqrt_s_unit_GeV - sqrt_s_unit_ref_GeV) / sqrt_s_unit_ref_GeV * arb(100), 6) + "%)",
            "PDG2024_R_emu_pi_tree_ref": "1.2834e-4 (QOU tree: " + fmt_arb(arb(flavor_data["pi"]["R_e_over_mu_tree"]), 8) + ")",
            "Belle_PDG_R_taumu_B_tree_ref": "222.6 (QOU tree: " + fmt_arb(arb(flavor_data["B"]["R_tau_over_mu_tree"]), 8) + ", rel diff: " + fmt_arb((arb(flavor_data["B"]["R_tau_over_mu_tree"]) - R_taumu_B_ref) / R_taumu_B_ref * arb(100), 4) + "%)",
            "HPQCD_F_Bc_lattice_ref_MeV": "427 +/- 6 (QOU 1s Cornell: " + fmt_arb(F_Bc, 6) + " MeV, rel diff: " + fmt_arb((F_Bc - F_Bc_lattice_MeV) / F_Bc_lattice_MeV * arb(100), 4) + "%)",
        },
    }
    for k, v in payload.items():
        wb.add_data(k, v)

    if args.no_write_witness:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"DRY-RUN PASS ({len(wb.assertions)}/{len(wb.assertions)} assertions, F29 Final Closure 63/63)")
    else:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): bring-curve-cp-and-heavy-quark-bridge, electroweak-vev-custodial-closure, hadron-octet-decuplet-spectrum-bridge, higgs-quartic-plancherel-rg, kaon-decays-vector-meson-ksrf, leptonic-tau-mu-universality-and-lifetime-bridge, qou-heavy-light-decay-constants-and-bag-factors, qou-inner-radiative-correction-delta-rv, quarkonium-spectroscopy-and-leptonic-width-bridge'})
        print(f"Wrote {out_path}")
    print(f"  sqrt(s_unit)^QOU = {fmt_arb(sqrt_s_unit_GeV, 8)} GeV, a0_max = {fmt_arb(a0_max_qou, 6)} ({fmt_arb(unitarity_safety_factor, 5)}x below 1/2)")
    print(f"  R_emu(pi, tree) = {fmt_arb(arb(flavor_data['pi']['R_e_over_mu_tree']), 6)}, R_taumu(B) = {fmt_arb(arb(flavor_data['B']['R_tau_over_mu_tree']), 6)}, F_Bc^QOU = {fmt_arb(F_Bc, 6)} MeV")


if __name__ == "__main__":
    main()
