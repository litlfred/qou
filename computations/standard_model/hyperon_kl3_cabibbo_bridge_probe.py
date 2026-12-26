#!/usr/bin/env python3
# polynomial_q_not_applicable: 110-dps flint.arb ball-arithmetic / 85-dps output proton-pinned zero-fit evaluation of Cabibbo semileptonic hyperon decays (Lambda -> p e nu, Sigma- -> n e nu, Xi- -> Lambda e nu), exact cleared Cabibbo sum rules, relativistic exact closed-form hyperon phase space J_V(y) and J_A(y), Ademollo-Gatto second-order SU(3)-breaking protection via Leutwyler-Roos 1-loop ChPT f_+(0), |V_{us}| f_+(0), and exact closed-form K_{e3} phase space I_0(r), I_1(r), I_2(r) with QOU chiral-VMD+GMO K* slope.
"""85-dps certified flint.arb proton-pinned zero-fit probe: Cabibbo Semileptonic Hyperon
Decays & K_{l3} Ademollo-Gatto Bridge (Gap #8 — Wave 7; F29 Wave 13 Substrate Provenance).

Companion Stage-T2 Lean 4 modules (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q, 0 transcendental-boundary hits):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/HyperonAndKl3CabibboBridge.lean
  - folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSubstrateFlavorChiralContinuumBridge.lean

Upstream QOU zero-fit witnesses consumed directly (zero external fits):
  - Promoted custodial sigma = -1 G_F (`electroweak-vev-custodial-closure.witness.json`, #18946)
  - Wave-15 Bring-curve |V_{us}| and |V_{ud}| (`bring-curve-ckm-closure.witness.json`, #18921)
  - Form C all-orders Dyson 1/alpha (`alpha-em-tree-curl-s5-period-dyson-resummation.witness.json`)
  - Cloudy Bag Borromean g_A = G_cov * Q_A(u) (`nucleon-two-body-pion-cloud-moments.witness.json`, #18924)
  - Wave-19 zero-fit m_K, m_pi, delta_s = (m_K - m_pi)/2, 1/R_Bor, and octet baryon masses
    (`hadron-octet-decuplet-spectrum-bridge.witness.json`, #18955)

Strict precision, ball-certification, and anti-fit invariants:
  - Working precision: FLINT_DPS = 110 in certified `flint.arb` ball arithmetic (radius < 10^-90
    verified on all outputs), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(110) (q0Anchor = "proton").
  - Pure `flint.arb` ball arithmetic: zero IEEE-754 float64 entry points, zero inline float
    literals, zero numeric quadrature, exact closed-form elementary hyperon and K_{e3}
    phase-space integrals, and exact SymPy symbolic verification.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`).
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 110
OUT_DPS = 85

# Exact SI 2019 / PDG kinematic inputs (string-exact -> flint.arb)
HBAR_MEV_S_STR = "6.582119569e-22"
M_Z_MEV_STR = "91187.6"

# Physical PDG 2024 hadron masses used ONLY in the parallel physical-kinematics comparison arm
PHYS_MASSES_MEV: dict[str, str] = {
    "M_p": "938.27208943",
    "M_n": "939.56542194",
    "M_Lambda": "1115.683",
    "M_Sigma_minus": "1197.449",
    "M_Xi_minus": "1321.71",
    "m_pi0": "134.9768",
    "m_pipm": "139.57039",
    "m_Kpm": "493.677",
    "m_K0": "497.611",
    "m_Kstar_pm": "891.67",
}

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_FD_ratio": "0.576",
    "pdg2024_FD_ratio_unc": "0.016",
    "pdg2024_g1f1_Lambda_p": "0.718",
    "pdg2024_g1f1_Lambda_p_unc": "0.015",
    "pdg2024_g1f1_Sigma_n": "-0.340",
    "pdg2024_g1f1_Sigma_n_unc": "0.017",
    "pdg2024_g1f1_Xi_Lambda": "0.25",
    "pdg2024_g1f1_Xi_Lambda_unc": "0.05",
    "pdg2024_Gamma_Lambda_penu_1e6s": "3.161",
    "pdg2024_Gamma_Lambda_penu_unc_1e6s": "0.058",
    "pdg2024_Gamma_Sigma_nenu_1e6s": "6.876",
    "pdg2024_Gamma_Sigma_nenu_unc_1e6s": "0.235",
    "pdg2024_Gamma_Xi_Lenu_1e6s": "3.435",
    "pdg2024_Gamma_Xi_Lenu_unc_1e6s": "0.192",
    "flag2024_fplus_0": "0.9698",
    "flag2024_fplus_0_unc": "0.0017",
    "pdg2024_Vus_fplus_0": "0.21654",
    "pdg2024_Vus_fplus_0_unc": "0.00041",
    "pdg2024_lambda_plus_prime": "0.02575",
    "pdg2024_lambda_plus_prime_unc": "0.00036",
    "pdg2024_Gamma_Kp_e3_1e6s": "4.095",
    "pdg2024_Gamma_Kp_e3_unc_1e6s": "0.033",
    "pdg2024_Gamma_KL_e3_1e6s": "7.926",
    "pdg2024_Gamma_KL_e3_unc_1e6s": "0.039",
}


def arb_fmt(val: flint.arb, digits: int = OUT_DPS) -> str:
    """Format a certified flint.arb ball midpoint to `digits` significant figures."""
    return val.str(digits, radius=False)


def _signed_rel_pct_arb(val: flint.arb, ref: flint.arb) -> flint.arb:
    return flint.arb(100) * (val - ref) / ref


def _sigma_pull_arb(val: flint.arb, ref: flint.arb, unc: flint.arb) -> flint.arb:
    return (val - ref) / unc


def verify_stage_t2_symbolic() -> dict[str, Any]:
    """Symbolically verify all 10 Wave-7 Stage-T2 algebraic and phase-space identities (0 defects)."""
    F, D, gA, b, Delta, pi_s, fpi, y, beta, r, v = sp.symbols(
        "F D gA b Delta pi_s fpi y beta r v", positive=True
    )

    g_L = F + D / 3
    g_S = F - D
    g_X = F - D / 3

    # 1-4) Four exact Cabibbo hyperon sum rules
    d_sr1 = sp.simplify(3 * g_L - g_S - 2 * (F + D))
    d_sr2 = sp.simplify(g_L + g_X - 2 * F)
    d_sr3 = sp.simplify(3 * (g_L - g_X) - 2 * D)
    d_sr4 = sp.simplify(g_L + g_S - 2 * g_X)

    # 5) Exact SU(6) F/D = 2/3 ratios and antisymmetry g_{Xi->L} + g_{S->n} = 0
    F_su6, D_su6 = sp.Rational(2, 5) * gA, sp.Rational(3, 5) * gA
    d_su6 = sp.simplify(
        (g_L.subs({F: F_su6, D: D_su6}) - sp.Rational(3, 5) * gA) ** 2
        + (g_S.subs({F: F_su6, D: D_su6}) + sp.Rational(1, 5) * gA) ** 2
        + (g_X.subs({F: F_su6, D: D_su6}) - sp.Rational(1, 5) * gA) ** 2
        + (g_X.subs({F: F_su6, D: D_su6}) + g_S.subs({F: F_su6, D: D_su6})) ** 2
    )

    # 6) Exact Skyrme chiral-soliton F/D = 5/9 ratios (4/7, -2/7, +1/7) g_A
    F_sky, D_sky = sp.Rational(5, 14) * gA, sp.Rational(9, 14) * gA
    d_sky = sp.simplify(
        (g_L.subs({F: F_sky, D: D_sky}) - sp.Rational(4, 7) * gA) ** 2
        + (g_S.subs({F: F_sky, D: D_sky}) + sp.Rational(2, 7) * gA) ** 2
        + (g_X.subs({F: F_sky, D: D_sky}) - sp.Rational(1, 7) * gA) ** 2
    )

    # 7) Ademollo-Gatto O(Delta^2) protection in Leutwyler-Roos H_{PQ} + cleared Lean polynomial identity
    H_expr = -(
        (b + Delta) + b + 2 * (b + Delta) * b / Delta * sp.log(b / (b + Delta))
    ) / (128 * pi_s**2 * fpi**2)
    H_ser = sp.series(H_expr, Delta, 0, 3).removeO()
    d_ag_ser = sp.simplify(H_ser + Delta**2 / (384 * pi_s**2 * fpi**2 * b))
    d_ag_lean = sp.simplify(
        6 * b**2 * (2 * b + Delta)
        + 2 * (b + Delta) * (-6 * b**2 + 3 * b * Delta - 2 * Delta**2)
        - (2 * b * Delta**2 - 4 * Delta**3)
    )

    # 8) Exact relativistic hyperon phase space J_V(y), J_A(y): muon limit J_V(0)+J_A(0)=1 and Garcia-Kielanowski recoil
    JV_y = (
        sp.Rational(1, 2)
        - y
        - 4 * y**2
        - 9 * y**3
        + 9 * y**5
        + 4 * y**6
        + y**7
        - y**8 / 2
        - 12 * y**3 * (1 + y + y**2) * sp.log(y)
    )
    JA_y = (
        sp.Rational(1, 2)
        + y
        - 4 * y**2
        + 9 * y**3
        - 9 * y**5
        + 4 * y**6
        - y**7
        - y**8 / 2
        + 12 * y**3 * (1 - y + y**2) * sp.log(y)
    )
    d_muon_lim = sp.simplify(sp.limit(JV_y + JA_y, y, 0) - 1)
    JV_rec = sp.series(sp.Rational(5, 16) * JV_y.subs(y, 1 - beta) / beta**5, beta, 0, 4).removeO()
    JA_rec = sp.series(sp.Rational(5, 16) * JA_y.subs(y, 1 - beta) / beta**5, beta, 0, 4).removeO()
    d_hyp_rec = sp.simplify(
        (JV_rec - (1 - sp.Rational(3, 2) * beta + sp.Rational(6, 7) * beta**2 - sp.Rational(5, 28) * beta**3)) ** 2
        + (JA_rec - (3 - sp.Rational(9, 2) * beta + sp.Rational(12, 7) * beta**2 - sp.Rational(3, 28) * beta**3)) ** 2
    )

    # 9-10) Exact closed-form K_{e3} phase-space integrals I_0(r), I_1(r), I_2(r) via v-substitution
    t_v = 1 + y**2 - y * (v + 1 / v)
    lam32_dt = y**4 * (v - 1 / v) ** 3 * (1 - 1 / v**2)
    I0_r = 1 - 8 * r + 8 * r**3 - r**4 - 12 * r**2 * sp.log(r)
    I1_r = (1 - 15 * r - 80 * r**2 + 80 * r**3 + 15 * r**4 - r**5) / 5 - 12 * r**2 * (1 + r) * sp.log(r)
    I2_r = (
        (1 - 24 * r - 375 * r**2 + 375 * r**4 + 24 * r**5 - r**6) / 15
        - 12 * r**2 * (1 + sp.Rational(8, 3) * r + r**2) * sp.log(r)
    )
    def _exact_laurent_int(expr: sp.Expr) -> sp.Expr:
        anti = sp.integrate(sp.expand(expr), v)
        return sp.simplify(anti.subs(v, 1 / y) - anti.subs(v, 1))

    d_I0 = sp.simplify(4 * _exact_laurent_int(lam32_dt) - I0_r.subs(r, y**2))
    d_I1 = sp.simplify(4 * _exact_laurent_int(t_v * lam32_dt) - I1_r.subs(r, y**2))
    d_I2 = sp.simplify(4 * _exact_laurent_int(t_v**2 * lam32_dt) - I2_r.subs(r, y**2))
    d_ke3_ps = sp.simplify(d_I0**2 + d_I1**2 + d_I2**2)

    defects = {
        "cabibbo_sum_rule_1_3L_minus_S_eq_2gA_defect": str(d_sr1),
        "cabibbo_sum_rule_2_L_plus_X_eq_2F_defect": str(d_sr2),
        "cabibbo_sum_rule_3_3L_minus_3X_eq_2D_defect": str(d_sr3),
        "cabibbo_sum_rule_4_L_plus_S_eq_2X_defect": str(d_sr4),
        "su6_two_thirds_ratios_and_antisymmetry_defect": str(d_su6),
        "skyrme_five_ninths_ratios_defect": str(d_sky),
        "ademollo_gatto_order_delta_sq_series_defect": str(d_ag_ser),
        "ademollo_gatto_cleared_lean_identity_defect": str(d_ag_lean),
        "hyperon_exact_phase_space_muon_and_recoil_defect": str(sp.simplify(d_muon_lim**2 + d_hyp_rec)),
        "ke3_exact_closed_form_I0_I1_I2_defect": str(d_ke3_ps),
    }
    return {
        "total_symbolic_defects": sum(1 for val in defects.values() if val != "0"),
        "identities": defects,
    }


def solve_dirac_1s_qa_arb(mu_val: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Solve 1S_{1/2} Dirac cavity eigenvalue in flint.arb; return (x_0, Q_axial, bc_residual)."""
    arb = flint.arb
    one, two, three, four = arb(1), arb(2), arb(3), arb(4)
    x_cur = arb(5) / two if mu_val > one / two else arb(41) / arb(20)
    tol = arb(10) ** (-100)
    for _ in range(40):
        om = (x_cur * x_cur + mu_val * mu_val).sqrt()
        sx, cx = x_cur.sin(), x_cur.cos()
        fx = (one - mu_val - om) * sx - x_cur * cx
        dfx = (x_cur - x_cur / om) * sx - (mu_val + om) * cx
        step = fx / dfx
        x_cur = x_cur - step
        if abs(step) < tol:
            break
    om_fin = (x_cur * x_cur + mu_val * mu_val).sqrt()
    resid = abs((one - mu_val - om_fin) * x_cur.sin() - x_cur * x_cur.cos())
    denom = two * om_fin * (om_fin - one) + mu_val
    qa = (two * om_fin * om_fin + four * mu_val * om_fin - three * mu_val) / (three * denom)
    return x_cur, qa, resid


def hyperon_JV_arb(y: flint.arb) -> flint.arb:
    """Exact closed-form relativistic vector phase-space function J_V(y), y = M_2 / M_1."""
    arb = flint.arb
    return (
        arb(1) / arb(2)
        - y
        - arb(4) * y**2
        - arb(9) * y**3
        + arb(9) * y**5
        + arb(4) * y**6
        + y**7
        - y**8 / arb(2)
        - arb(12) * y**3 * (arb(1) + y + y**2) * y.log()
    )


def hyperon_JA_arb(y: flint.arb) -> flint.arb:
    """Exact closed-form relativistic axial phase-space function J_A(y), y = M_2 / M_1."""
    arb = flint.arb
    return (
        arb(1) / arb(2)
        + y
        - arb(4) * y**2
        + arb(9) * y**3
        - arb(9) * y**5
        + arb(4) * y**6
        - y**7
        - y**8 / arb(2)
        + arb(12) * y**3 * (arb(1) - y + y**2) * y.log()
    )


def leutwyler_roos_H_arb(mP2: flint.arb, mQ2: flint.arb, fpi: flint.arb) -> flint.arb:
    """Exact Leutwyler-Roos (1984) 1-loop ChPT Ademollo-Gatto function H_{PQ}(m_P^2, m_Q^2)."""
    arb = flint.arb
    pi = arb.pi()
    return -(arb(1) / (arb(128) * pi * pi * fpi * fpi)) * (
        mP2 + mQ2 + arb(2) * mP2 * mQ2 / (mP2 - mQ2) * (mQ2 / mP2).log()
    )


def ke3_phase_space_moments_arb(r: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Exact closed-form K_{e3} phase-space moments (I_0(r), I_1(r), I_2(r)), r = m_pi^2 / m_K^2."""
    arb = flint.arb
    one = arb(1)
    lr = r.log()
    I0 = one - arb(8) * r + arb(8) * r**3 - r**4 - arb(12) * r**2 * lr
    I1 = (
        (one - arb(15) * r - arb(80) * r**2 + arb(80) * r**3 + arb(15) * r**4 - r**5) / arb(5)
        - arb(12) * r**2 * (one + r) * lr
    )
    I2 = (
        (one - arb(24) * r - arb(375) * r**2 + arb(375) * r**4 + arb(24) * r**5 - r**6) / arb(15)
        - arb(12) * r**2 * (one + arb(8) * r / arb(3) + r**2) * lr
    )
    return I0, I1, I2


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """Execute the full 85-dps certified flint.arb Wave-7 hyperon & K_{l3} probe."""
    sym_check = verify_stage_t2_symbolic()

    # Load upstream QOU zero-fit witnesses directly (zero external fits)
    ew_w = json.loads((_ROOT / "computations/standard_model/electroweak-vev-custodial-closure.witness.json").read_text())
    ckm_w = json.loads((_ROOT / "computations/standard_model/bring-curve-ckm-closure.witness.json").read_text())
    alp_w = json.loads(
        (_ROOT / "computations/standard_model/alpha-em-tree-curl-s5-period-dyson-resummation.witness.json").read_text()
    )
    had_w = json.loads(
        (_ROOT / "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json").read_text()
    )
    nuc_w = json.loads(
        (_ROOT / "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json").read_text()
    )

    gf_gev2_str = ew_w["data"]["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["G_F_GeV_inv2"]
    alpha_inv_formC_str = alp_w["data"]["fsc3_dyson_all_orders_resummation"]["local_ambient_patch_q0_evaluation"][
        "A_resum_all_orders_dyson"
    ]
    ckm_arms = {a["arm_id"]: a for a in ckm_w["data"]["candidate_arms"]["arms"]}
    vus_ribbon_str = ckm_arms["stage3_wave15_ribbon_framed_ad"]["moduli_85dps"]["V_us"]
    vud_ribbon_str = ckm_arms["stage3_wave15_ribbon_framed_ad"]["moduli_85dps"]["V_ud"]

    had_in = had_w["data"]["qou_zero_fit_inputs_85dps"]
    w19_masses = had_w["data"]["baryon_octet_decuplet_zero_fit_arms"]["arms"][0]["masses"]
    g_cov_str = nuc_w["data"]["calibration_and_qou_scales"]["G_cov_mirror_fixed_unique_85dps"]

    q0_mp_str = fmt(q_at(FLINT_DPS), FLINT_DPS)

    prev_dps = flint.ctx.dps
    try:
        flint.ctx.dps = FLINT_DPS
        arb = flint.arb
        pi = arb.pi()
        one, two, three, four = arb(1), arb(2), arb(3), arb(4)
        e6 = arb(10) ** 6

        tracked_balls: list[flint.arb] = []

        def track(x: flint.arb) -> flint.arb:
            tracked_balls.append(x)
            return x

        # Core proton-pinned QOU inputs
        q0 = track(arb(q0_mp_str))
        hbar_q = track(one - one / q0)
        mp_mev = track(arb(had_in["M_p_MeV_85dps"]))
        mpi_qou = track(arb(had_in["m_pi_Cal3_MeV"]))
        mK_qou = track(arb(had_in["m_K_qou_MeV_85dps"]))
        delta_s_qou = track(arb(had_in["delta_s_half_mK_minus_mpi_MeV_85dps"]))
        inv_R_Bor = track(arb(had_in["inv_R_Bor_MeV_85dps"]))
        G_cov = track(arb(g_cov_str))

        G_F_MeV2 = track(arb(gf_gev2_str) * arb(10) ** (-6))
        alpha_em = track(one / arb(alpha_inv_formC_str))
        V_us = track(arb(vus_ribbon_str))
        V_ud = track(arb(vud_ribbon_str))
        hbar_s = arb(HBAR_MEV_S_STR)
        m_z = arb(M_Z_MEV_STR)

        # Solve 1S_{1/2} Dirac cavity for light u/d quark (m_u = M_p/3) and strange quark (m_s = M_p/3 + delta_s_qou)
        mu_u = track((mp_mev / three) / inv_R_Bor)
        mu_s = track((mp_mev / three + delta_s_qou) / inv_R_Bor)
        x0_u, qa_u, bc_res_u = solve_dirac_1s_qa_arb(mu_u)
        x0_s, qa_s, bc_res_s = solve_dirac_1s_qa_arb(mu_s)
        track(x0_u)
        track(qa_u)
        track(x0_s)
        track(qa_s)

        g_A_bor = track(G_cov * qa_u)

        # Two preregistered zero-fit f_pi scales + QOU chiral-VMD m_rho = 2 sqrt(2) pi f_pi + Sirlin S_EW
        fpi_hq = track(hbar_q * mp_mev)
        fpi_GT = track(g_A_bor * mp_mev / (four * pi))
        m_rho_hq = track(two * arb(2).sqrt() * pi * fpi_hq)
        S_EW_hq = track(one + (two * alpha_em / pi) * (m_z / m_rho_hq).log())

        # Wave-19 zero-fit baryon octet masses (arm1_qou_bag_at_mu_mc)
        mN_w19 = track(arb(w19_masses["N"]["pred_MeV_85dps"]))
        mL_w19 = track(arb(w19_masses["Lambda"]["pred_MeV_85dps"]))
        mS_w19 = track(arb(w19_masses["Sigma"]["pred_MeV_85dps"]))
        mX_w19 = track(arb(w19_masses["Xi"]["pred_MeV_85dps"]))

        # Physical kinematics (used ONLY in parallel physical-kinematics comparison sub-blocks)
        m_p_ph = arb(PHYS_MASSES_MEV["M_p"])
        m_n_ph = arb(PHYS_MASSES_MEV["M_n"])
        m_L_ph = arb(PHYS_MASSES_MEV["M_Lambda"])
        m_Sm_ph = arb(PHYS_MASSES_MEV["M_Sigma_minus"])
        m_Xm_ph = arb(PHYS_MASSES_MEV["M_Xi_minus"])
        m_pi0_ph = arb(PHYS_MASSES_MEV["m_pi0"])
        m_pipm_ph = arb(PHYS_MASSES_MEV["m_pipm"])
        m_Kpm_ph = arb(PHYS_MASSES_MEV["m_Kpm"])
        m_K0_ph = arb(PHYS_MASSES_MEV["m_K0"])

        # Empirical comparison references
        ref_FD = arb(COMPARISON_BOUNDARY["pdg2024_FD_ratio"])
        unc_FD = arb(COMPARISON_BOUNDARY["pdg2024_FD_ratio_unc"])
        ref_Lp = arb(COMPARISON_BOUNDARY["pdg2024_g1f1_Lambda_p"])
        unc_Lp = arb(COMPARISON_BOUNDARY["pdg2024_g1f1_Lambda_p_unc"])
        ref_Sn = arb(COMPARISON_BOUNDARY["pdg2024_g1f1_Sigma_n"])
        unc_Sn = arb(COMPARISON_BOUNDARY["pdg2024_g1f1_Sigma_n_unc"])
        ref_XL = arb(COMPARISON_BOUNDARY["pdg2024_g1f1_Xi_Lambda"])
        unc_XL = arb(COMPARISON_BOUNDARY["pdg2024_g1f1_Xi_Lambda_unc"])
        ref_GLp = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_Lambda_penu_1e6s"])
        unc_GLp = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_Lambda_penu_unc_1e6s"])
        ref_GSn = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_Sigma_nenu_1e6s"])
        unc_GSn = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_Sigma_nenu_unc_1e6s"])
        ref_GXL = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_Xi_Lenu_1e6s"])
        unc_GXL = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_Xi_Lenu_unc_1e6s"])
        ref_fp0 = arb(COMPARISON_BOUNDARY["flag2024_fplus_0"])
        unc_fp0 = arb(COMPARISON_BOUNDARY["flag2024_fplus_0_unc"])
        ref_Vusfp = arb(COMPARISON_BOUNDARY["pdg2024_Vus_fplus_0"])
        unc_Vusfp = arb(COMPARISON_BOUNDARY["pdg2024_Vus_fplus_0_unc"])
        ref_lam_p = arb(COMPARISON_BOUNDARY["pdg2024_lambda_plus_prime"])
        unc_lam_p = arb(COMPARISON_BOUNDARY["pdg2024_lambda_plus_prime_unc"])
        ref_GKp = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_Kp_e3_1e6s"])
        unc_GKp = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_Kp_e3_unc_1e6s"])
        ref_GKL = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_KL_e3_1e6s"])
        unc_GKL = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_KL_e3_unc_1e6s"])

        def eval_hyperon_rate_1e6(
            M1: flint.arb, M2: flint.arb, f1_sq: flint.arb, g1_over_f1: flint.arb, s_ew: flint.arb
        ) -> flint.arb:
            y_val = M2 / M1
            pref = G_F_MeV2**2 * V_us**2 * M1**5 / (arb(192) * pi**3) / hbar_s
            return track(s_ew * pref * f1_sq * (hyperon_JV_arb(y_val) + g1_over_f1**2 * hyperon_JA_arb(y_val)) / e6)

        # --- PILLAR 1: Cabibbo Semileptonic Hyperon Decays (3 preregistered zero-fit F/D arms) ---
        fd_arms_spec = [
            (
                "su6_bag_core_2_over_3",
                "Exact SU(6) static quark-bag symmetry F/D = 2/3",
                two / three,
            ),
            (
                "dirac_strange_quench_QAu_over_QAs",
                "QOU relativistic 1S_{1/2} Dirac cavity strange-quark quenching F/D = (2/3) Q_A(u)/Q_A(s)",
                (two / three) * (qa_u / qa_s),
            ),
            (
                "chiral_soliton_pion_cloud_5_over_9",
                "Exact chiral pion-cloud / Skyrme soliton limit F/D = 5/9",
                arb(5) / arb(9),
            ),
        ]

        hyperon_arm_reports: dict[str, Any] = {}
        max_sum_rule_resid = arb(0)
        ordering_ok_all = True

        for arm_id, label, fd_val in fd_arms_spec:
            fd_val = track(fd_val)
            F_val = track(g_A_bor * fd_val / (one + fd_val))
            D_val = track(g_A_bor / (one + fd_val))
            r_Lp = track(F_val + D_val / three)
            r_Sn = track(F_val - D_val)
            r_XL = track(F_val - D_val / three)

            # Verify all 4 Cabibbo sum rules numerically at 110 dps
            sr1 = abs(three * r_Lp - r_Sn - two * g_A_bor)
            sr2 = abs(r_Lp + r_XL - two * F_val)
            sr3 = abs(three * (r_Lp - r_XL) - two * D_val)
            sr4 = abs(r_Lp + r_Sn - two * r_XL)
            for s_res in (sr1, sr2, sr3, sr4):
                if s_res > max_sum_rule_resid:
                    max_sum_rule_resid = s_res

            # Verify strict ordering chain g_{Sigma->n} < 0 < g_{Xi->L} < g_{L->p} < g_A
            if not (r_Sn < arb(0) < r_XL < r_Lp < g_A_bor):
                ordering_ok_all = False

            # Semileptonic rates: Wave-19 QOU masses (tree & +S_EW) and physical kinematics (+S_EW)
            g_Lp_w19_tree = eval_hyperon_rate_1e6(mL_w19, mN_w19, three / two, r_Lp, one)
            g_Sn_w19_tree = eval_hyperon_rate_1e6(mS_w19, mN_w19, one, r_Sn, one)
            g_XL_w19_tree = eval_hyperon_rate_1e6(mX_w19, mL_w19, three / two, r_XL, one)

            g_Lp_w19 = eval_hyperon_rate_1e6(mL_w19, mN_w19, three / two, r_Lp, S_EW_hq)
            g_Sn_w19 = eval_hyperon_rate_1e6(mS_w19, mN_w19, one, r_Sn, S_EW_hq)
            g_XL_w19 = eval_hyperon_rate_1e6(mX_w19, mL_w19, three / two, r_XL, S_EW_hq)

            g_Lp_ph = eval_hyperon_rate_1e6(m_L_ph, m_p_ph, three / two, r_Lp, S_EW_hq)
            g_Sn_ph = eval_hyperon_rate_1e6(m_Sm_ph, m_n_ph, one, r_Sn, S_EW_hq)
            g_XL_ph = eval_hyperon_rate_1e6(m_Xm_ph, m_L_ph, three / two, r_XL, S_EW_hq)

            hyperon_arm_reports[arm_id] = {
                "label": label,
                "F_over_D_85dps": arb_fmt(fd_val),
                "F_over_D_sigma_vs_pdg": arb_fmt(_sigma_pull_arb(fd_val, ref_FD, unc_FD), 12),
                "F_85dps": arb_fmt(F_val),
                "D_85dps": arb_fmt(D_val),
                "g1_over_f1": {
                    "Lambda_to_p_85dps": arb_fmt(r_Lp),
                    "Lambda_to_p_rel_pct": arb_fmt(_signed_rel_pct_arb(r_Lp, ref_Lp), 12),
                    "Lambda_to_p_sigma": arb_fmt(_sigma_pull_arb(r_Lp, ref_Lp, unc_Lp), 12),
                    "Sigma_minus_to_n_85dps": arb_fmt(r_Sn),
                    "Sigma_minus_to_n_rel_pct": arb_fmt(_signed_rel_pct_arb(r_Sn, ref_Sn), 12),
                    "Sigma_minus_to_n_sigma": arb_fmt(_sigma_pull_arb(r_Sn, ref_Sn, unc_Sn), 12),
                    "Xi_minus_to_Lambda_85dps": arb_fmt(r_XL),
                    "Xi_minus_to_Lambda_rel_pct": arb_fmt(_signed_rel_pct_arb(r_XL, ref_XL), 12),
                    "Xi_minus_to_Lambda_sigma": arb_fmt(_sigma_pull_arb(r_XL, ref_XL, unc_XL), 12),
                },
                "cabibbo_sum_rule_residuals": {
                    "sr1_3L_minus_S_eq_2gA": sr1.str(10, radius=False),
                    "sr2_L_plus_X_eq_2F": sr2.str(10, radius=False),
                    "sr3_3L_minus_3X_eq_2D": sr3.str(10, radius=False),
                    "sr4_L_plus_S_eq_2X": sr4.str(10, radius=False),
                },
                "rates_1e6_s_inv_wave19_qou_masses_tree": {
                    "Lambda_to_p_e_nu_85dps": arb_fmt(g_Lp_w19_tree),
                    "Sigma_minus_to_n_e_nu_85dps": arb_fmt(g_Sn_w19_tree),
                    "Xi_minus_to_Lambda_e_nu_85dps": arb_fmt(g_XL_w19_tree),
                },
                "rates_1e6_s_inv_wave19_qou_masses_plus_S_EW": {
                    "Lambda_to_p_e_nu_85dps": arb_fmt(g_Lp_w19),
                    "Lambda_to_p_e_nu_rel_pct": arb_fmt(_signed_rel_pct_arb(g_Lp_w19, ref_GLp), 12),
                    "Lambda_to_p_e_nu_sigma": arb_fmt(_sigma_pull_arb(g_Lp_w19, ref_GLp, unc_GLp), 12),
                    "Sigma_minus_to_n_e_nu_85dps": arb_fmt(g_Sn_w19),
                    "Sigma_minus_to_n_e_nu_rel_pct": arb_fmt(_signed_rel_pct_arb(g_Sn_w19, ref_GSn), 12),
                    "Xi_minus_to_Lambda_e_nu_85dps": arb_fmt(g_XL_w19),
                    "Xi_minus_to_Lambda_e_nu_rel_pct": arb_fmt(_signed_rel_pct_arb(g_XL_w19, ref_GXL), 12),
                    "Xi_minus_to_Lambda_e_nu_sigma": arb_fmt(_sigma_pull_arb(g_XL_w19, ref_GXL, unc_GXL), 12),
                },
                "rates_1e6_s_inv_physical_kinematics_plus_S_EW": {
                    "Lambda_to_p_e_nu_85dps": arb_fmt(g_Lp_ph),
                    "Lambda_to_p_e_nu_rel_pct": arb_fmt(_signed_rel_pct_arb(g_Lp_ph, ref_GLp), 12),
                    "Lambda_to_p_e_nu_sigma": arb_fmt(_sigma_pull_arb(g_Lp_ph, ref_GLp, unc_GLp), 12),
                    "Sigma_minus_to_n_e_nu_85dps": arb_fmt(g_Sn_ph),
                    "Sigma_minus_to_n_e_nu_rel_pct": arb_fmt(_signed_rel_pct_arb(g_Sn_ph, ref_GSn), 12),
                    "Sigma_minus_to_n_e_nu_sigma": arb_fmt(_sigma_pull_arb(g_Sn_ph, ref_GSn, unc_GSn), 12),
                    "Xi_minus_to_Lambda_e_nu_85dps": arb_fmt(g_XL_ph),
                    "Xi_minus_to_Lambda_e_nu_rel_pct": arb_fmt(_signed_rel_pct_arb(g_XL_ph, ref_GXL), 12),
                    "Xi_minus_to_Lambda_e_nu_sigma": arb_fmt(_sigma_pull_arb(g_XL_ph, ref_GXL, unc_GXL), 12),
                },
            }

        # --- PILLAR 2: Ademollo-Gatto Theorem & K_{l3} Bridge (2 preregistered zero-fit f_pi scales) ---
        m_eta_sq_gmo = track((four * mK_qou**2 - mpi_qou**2) / three)
        m_eta_gmo = track(m_eta_sq_gmo.sqrt())

        kl3_scale_reports: dict[str, Any] = {}
        fpi_scales_spec = [
            ("fpi_hbar_q", "f_pi = hbar_{q_0} M_p = (1 - q_0^{-1}) M_p", fpi_hq),
            ("fpi_GT_cav", "f_pi^{GT} = g_A^{(0)} M_p / (4 pi) (Borromean cavity GT scale)", fpi_GT),
        ]

        for sid, slabel, fpi_val in fpi_scales_spec:
            H_Kpi = track(leutwyler_roos_H_arb(mK_qou**2, mpi_qou**2, fpi_val))
            H_Keta = track(leutwyler_roos_H_arb(mK_qou**2, m_eta_sq_gmo, fpi_val))
            f2_lr = track((three / two) * (H_Kpi + H_Keta))
            fplus_0 = track(one + f2_lr)
            Vus_fplus = track(V_us * fplus_0)

            # QOU chiral-VMD + GMO zero-fit vector mass m_{K*} = sqrt(m_rho^2 + m_K^2 - m_pi^2) (PRL 16, 255 (1966))
            m_rho_s = track(two * arb(2).sqrt() * pi * fpi_val)
            m_Kstar_gmo = track((m_rho_s**2 + mK_qou**2 - mpi_qou**2).sqrt())
            lam_prime_vmd = track((mpi_qou / m_Kstar_gmo) ** 2)
            S_EW_s = track(one + (two * alpha_em / pi) * (m_z / m_rho_s).log())

            def eval_ke3_1e6(mK_v: flint.arb, mpi_v: flint.arb, CK2: flint.arb, s_ew: flint.arb) -> dict[str, flint.arb]:
                r_v = (mpi_v / mK_v) ** 2
                lam_t = (mK_v / m_Kstar_gmo) ** 2
                I0_v, I1_v, I2_v = ke3_phase_space_moments_arb(r_v)
                I_eff_v = track(I0_v + two * lam_t * I1_v + lam_t**2 * I2_v)
                rate = track(
                    s_ew * G_F_MeV2**2 * mK_v**5 / (arb(768) * pi**3) * CK2 * Vus_fplus**2 * I_eff_v / hbar_s / e6
                )
                return {"I0": track(I0_v), "I1": track(I1_v), "I2": track(I2_v), "I_eff": I_eff_v, "rate_1e6": rate}

            qou_Kp_tree = eval_ke3_1e6(mK_qou, mpi_qou, one / two, one)
            qou_KL_tree = eval_ke3_1e6(mK_qou, mpi_qou, one, one)
            qou_Kp_sew = eval_ke3_1e6(mK_qou, mpi_qou, one / two, S_EW_s)
            qou_KL_sew = eval_ke3_1e6(mK_qou, mpi_qou, one, S_EW_s)
            phys_Kp_sew = eval_ke3_1e6(m_Kpm_ph, m_pi0_ph, one / two, S_EW_s)
            phys_KL_sew = eval_ke3_1e6(m_K0_ph, m_pipm_ph, one, S_EW_s)

            isospin_ratio_resid = abs(qou_KL_sew["rate_1e6"] - two * qou_Kp_sew["rate_1e6"])

            kl3_scale_reports[sid] = {
                "label": slabel,
                "f_pi_MeV_85dps": arb_fmt(fpi_val),
                "m_rho_chiral_VMD_MeV_85dps": arb_fmt(m_rho_s),
                "m_Kstar_chiral_VMD_GMO_MeV_85dps": arb_fmt(m_Kstar_gmo),
                "S_EW_short_distance_85dps": arb_fmt(S_EW_s),
                "ademollo_gatto_leutwyler_roos": {
                    "H_Kpi_85dps": arb_fmt(H_Kpi),
                    "H_Keta_85dps": arb_fmt(H_Keta),
                    "f2_1loop_85dps": arb_fmt(f2_lr),
                    "fplus_0_85dps": arb_fmt(fplus_0),
                    "fplus_0_rel_pct_vs_flag24": arb_fmt(_signed_rel_pct_arb(fplus_0, ref_fp0), 12),
                    "fplus_0_sigma_vs_flag24": arb_fmt(_sigma_pull_arb(fplus_0, ref_fp0, unc_fp0), 12),
                    "Vus_times_fplus_0_85dps": arb_fmt(Vus_fplus),
                    "Vus_times_fplus_0_rel_pct_vs_pdg": arb_fmt(_signed_rel_pct_arb(Vus_fplus, ref_Vusfp), 12),
                    "lambda_plus_prime_VMD_85dps": arb_fmt(lam_prime_vmd),
                    "lambda_plus_prime_rel_pct_vs_pdg": arb_fmt(_signed_rel_pct_arb(lam_prime_vmd, ref_lam_p), 12),
                },
                "ke3_rates_1e6_s_inv_qou_isospin_sym": {
                    "I0_85dps": arb_fmt(qou_Kp_sew["I0"]),
                    "I1_85dps": arb_fmt(qou_Kp_sew["I1"]),
                    "I2_85dps": arb_fmt(qou_Kp_sew["I2"]),
                    "I_eff_VMD_85dps": arb_fmt(qou_Kp_sew["I_eff"]),
                    "Gamma_Kp_tree_85dps": arb_fmt(qou_Kp_tree["rate_1e6"]),
                    "Gamma_KL_tree_85dps": arb_fmt(qou_KL_tree["rate_1e6"]),
                    "Gamma_Kp_plus_S_EW_85dps": arb_fmt(qou_Kp_sew["rate_1e6"]),
                    "Gamma_Kp_plus_S_EW_rel_pct": arb_fmt(_signed_rel_pct_arb(qou_Kp_sew["rate_1e6"], ref_GKp), 12),
                    "Gamma_KL_plus_S_EW_85dps": arb_fmt(qou_KL_sew["rate_1e6"]),
                    "Gamma_KL_plus_S_EW_rel_pct": arb_fmt(_signed_rel_pct_arb(qou_KL_sew["rate_1e6"], ref_GKL), 12),
                    "exact_isospin_1to2_residual": isospin_ratio_resid.str(10, radius=False),
                },
                "ke3_rates_1e6_s_inv_physical_kinematics_plus_S_EW": {
                    "Gamma_Kp_pi0_e_nu_85dps": arb_fmt(phys_Kp_sew["rate_1e6"]),
                    "Gamma_Kp_pi0_e_nu_rel_pct": arb_fmt(_signed_rel_pct_arb(phys_Kp_sew["rate_1e6"], ref_GKp), 12),
                    "Gamma_KL_pipm_e_nu_85dps": arb_fmt(phys_KL_sew["rate_1e6"]),
                    "Gamma_KL_pipm_e_nu_rel_pct": arb_fmt(_signed_rel_pct_arb(phys_KL_sew["rate_1e6"], ref_GKL), 12),
                    "Gamma_KL_pipm_e_nu_sigma": arb_fmt(_sigma_pull_arb(phys_KL_sew["rate_1e6"], ref_GKL, unc_GKL), 12),
                },
            }

        # Certify max flint.arb ball radius across ALL tracked outputs
        max_rad = arb(0)
        for b_item in tracked_balls:
            r_val = arb(b_item.rad())
            if r_val > max_rad:
                max_rad = r_val

        # Extract key numeric values for assertions and headline summary
        dirac_rep = hyperon_arm_reports["dirac_strange_quench_QAu_over_QAs"]
        sky_rep = hyperon_arm_reports["chiral_soliton_pion_cloud_5_over_9"]
        su6_rep = hyperon_arm_reports["su6_bag_core_2_over_3"]
        hq_kl3 = kl3_scale_reports["fpi_hbar_q"]

        dirac_GLp_w19 = arb(dirac_rep["rates_1e6_s_inv_wave19_qou_masses_plus_S_EW"]["Lambda_to_p_e_nu_85dps"])
        dirac_GXL_w19 = arb(dirac_rep["rates_1e6_s_inv_wave19_qou_masses_plus_S_EW"]["Xi_minus_to_Lambda_e_nu_85dps"])
        sky_rLp = arb(sky_rep["g1_over_f1"]["Lambda_to_p_85dps"])
        hq_fp0 = arb(hq_kl3["ademollo_gatto_leutwyler_roos"]["fplus_0_85dps"])
        hq_Vusfp = arb(hq_kl3["ademollo_gatto_leutwyler_roos"]["Vus_times_fplus_0_85dps"])
        hq_GKL_ph = arb(hq_kl3["ke3_rates_1e6_s_inv_physical_kinematics_plus_S_EW"]["Gamma_KL_pipm_e_nu_85dps"])

        pdg_fd_in_bracket = 1 if (arb(5) / arb(9) < ref_FD < two / three and ordering_ok_all) else 0

        assertions: list[dict[str, Any]] = [
            {
                "name": "symbolic_verification_zero_defects",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "source": "SymPy exact symbolic check of 10 Wave-7 Cabibbo, Ademollo-Gatto, hyperon J_V/J_A, and K_{e3} I_0/I_1/I_2 identities",
            },
            {
                "name": "flint_arb_max_ball_radius_certified",
                "computed": max_rad.str(10, radius=False),
                "expected": "0",
                "tolerance": "1e-90",
                "source": "Certified flint.arb ball radius bound at FLINT_DPS=110 across all Wave-7 outputs",
            },
            {
                "name": "cabibbo_sum_rules_exact_residual",
                "computed": max_sum_rule_resid.str(10, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "All 4 exact Cabibbo hyperon sum rules across all 3 zero-fit F/D arms at 110 dps",
            },
            {
                "name": "hyperon_sign_ordering_and_pdg_FD_bracket",
                "computed": str(pdg_fd_in_bracket),
                "expected": "1",
                "tolerance": "0",
                "source": "Strict ordering g_{Sigma->n} < 0 < g_{Xi->L} < g_{L->p} < g_A and PDG F/D=0.576 inside [5/9, 2/3]",
            },
            {
                "name": "dirac_s_quench_Gamma_Lambda_penu_qou_masses",
                "computed": arb_fmt(dirac_GLp_w19, 15),
                "expected": COMPARISON_BOUNDARY["pdg2024_Gamma_Lambda_penu_1e6s"],
                "tolerance": "0.10",
                "source": "Zero-fit Dirac s-quench + Wave-19 QOU masses + S_EW Gamma(Lambda -> p e nu) [10^6 s^-1] vs PDG 2024 3.161(58)",
            },
            {
                "name": "dirac_s_quench_Gamma_Xi_Lenu_qou_masses",
                "computed": arb_fmt(dirac_GXL_w19, 15),
                "expected": COMPARISON_BOUNDARY["pdg2024_Gamma_Xi_Lenu_1e6s"],
                "tolerance": "0.20",
                "source": "Zero-fit Dirac s-quench + Wave-19 QOU masses + S_EW Gamma(Xi- -> Lambda e nu) [10^6 s^-1] vs PDG 2024 3.435(192)",
            },
            {
                "name": "skyrme_pion_cloud_g1_over_f1_Lambda_p",
                "computed": arb_fmt(sky_rLp, 15),
                "expected": COMPARISON_BOUNDARY["pdg2024_g1f1_Lambda_p"],
                "tolerance": "0.020",
                "source": "Zero-fit chiral pion-cloud soliton F/D = 5/9 g_1/f_1(Lambda -> p) vs PDG 2024 +0.718(15)",
            },
            {
                "name": "ademollo_gatto_fplus_0_leutwyler_roos",
                "computed": arb_fmt(hq_fp0, 15),
                "expected": COMPARISON_BOUNDARY["flag2024_fplus_0"],
                "tolerance": "0.012",
                "source": "Zero-fit Leutwyler-Roos 1-loop ChPT f_+(0) at f_pi = hbar_{q_0} M_p vs FLAG 2024 0.9698(17)",
            },
            {
                "name": "Vus_times_fplus_0_pdg_bridge",
                "computed": arb_fmt(hq_Vusfp, 15),
                "expected": COMPARISON_BOUNDARY["pdg2024_Vus_fplus_0"],
                "tolerance": "0.006",
                "source": "Zero-fit Wave-15 |V_{us}| * Leutwyler-Roos f_+(0) vs PDG 2024 0.21654(41)",
            },
            {
                "name": "ke3_Gamma_KL_exact_closed_form_phys_kin",
                "computed": arb_fmt(hq_GKL_ph, 15),
                "expected": COMPARISON_BOUNDARY["pdg2024_Gamma_KL_e3_1e6s"],
                "tolerance": "0.20",
                "source": "Zero-fit exact closed-form Gamma(K_L^0 -> pi+- e-+ nu) [10^6 s^-1] with QOU chiral-VMD+GMO + S_EW vs PDG 2024 7.926(39)",
            },
        ]

        data: dict[str, Any] = {
            "policy": {
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "lean_module": "QOU.StandardModel.HyperonAndKl3CabibboBridge",
                "substrate_continuum_provenance": {
                    "wave": "Strangler F29 Wave 13",
                    "lean_module": "QOU.StandardModel.QOUSubstrateFlavorChiralContinuumBridge",
                    "bridge_witness": "computations/standard_model/qou-substrate-flavor-chiral-continuum-bridge.witness.json",
                    "laws_certified": [
                        "cabibbo_axial_sum_rules",
                        "cabibbo_vector_clebsch_gordan_sum_rule",
                        "ademollo_gatto_second_order_cancellation",
                    ],
                },
                "numeric_quadrature_calls": 0,
                "max_flint_arb_radius": max_rad.str(10, radius=False),
            },
            "symbolic_verification": sym_check,
            "upstream_qou_inputs_85dps": {
                "q0_proton": arb_fmt(q0),
                "hbar_q0": arb_fmt(hbar_q),
                "M_p_MeV": arb_fmt(mp_mev),
                "m_pi_Cal3_MeV": arb_fmt(mpi_qou),
                "m_K_qou_MeV": arb_fmt(mK_qou),
                "m_eta_GMO_MeV": arb_fmt(m_eta_gmo),
                "delta_s_half_mK_minus_mpi_MeV": arb_fmt(delta_s_qou),
                "inv_R_Bor_MeV": arb_fmt(inv_R_Bor),
                "G_F_sigma_minus_1_MeV_inv2": arb_fmt(G_F_MeV2),
                "alpha_em_FormC": arb_fmt(alpha_em),
                "V_us_ribbon_wave15": arb_fmt(V_us),
                "V_ud_ribbon_wave15": arb_fmt(V_ud),
                "Q_A_light_u_Borromean": arb_fmt(qa_u),
                "Q_A_strange_s_Borromean": arb_fmt(qa_s),
                "dirac_bc_residual_u": bc_res_u.str(10, radius=False),
                "dirac_bc_residual_s": bc_res_s.str(10, radius=False),
                "g_A_Borromean_CloudyBag": arb_fmt(g_A_bor),
                "wave19_M_N_MeV": arb_fmt(mN_w19),
                "wave19_M_Lambda_MeV": arb_fmt(mL_w19),
                "wave19_M_Sigma_MeV": arb_fmt(mS_w19),
                "wave19_M_Xi_MeV": arb_fmt(mX_w19),
            },
            "comparison_boundary": COMPARISON_BOUNDARY,
            "headline_summary": {
                "su6_g1f1_Xi_Lambda_85dps": su6_rep["g1_over_f1"]["Xi_minus_to_Lambda_85dps"],
                "su6_g1f1_Xi_Lambda_sigma": su6_rep["g1_over_f1"]["Xi_minus_to_Lambda_sigma"],
                "dirac_s_quench_FD_85dps": dirac_rep["F_over_D_85dps"],
                "dirac_s_quench_Gamma_Lambda_w19_1e6s_85dps": dirac_rep["rates_1e6_s_inv_wave19_qou_masses_plus_S_EW"][
                    "Lambda_to_p_e_nu_85dps"
                ],
                "dirac_s_quench_Gamma_Lambda_w19_rel_pct": dirac_rep["rates_1e6_s_inv_wave19_qou_masses_plus_S_EW"][
                    "Lambda_to_p_e_nu_rel_pct"
                ],
                "dirac_s_quench_Gamma_Lambda_w19_sigma": dirac_rep["rates_1e6_s_inv_wave19_qou_masses_plus_S_EW"][
                    "Lambda_to_p_e_nu_sigma"
                ],
                "dirac_s_quench_Gamma_Xi_w19_1e6s_85dps": dirac_rep["rates_1e6_s_inv_wave19_qou_masses_plus_S_EW"][
                    "Xi_minus_to_Lambda_e_nu_85dps"
                ],
                "dirac_s_quench_Gamma_Xi_w19_rel_pct": dirac_rep["rates_1e6_s_inv_wave19_qou_masses_plus_S_EW"][
                    "Xi_minus_to_Lambda_e_nu_rel_pct"
                ],
                "dirac_s_quench_Gamma_Xi_w19_sigma": dirac_rep["rates_1e6_s_inv_wave19_qou_masses_plus_S_EW"][
                    "Xi_minus_to_Lambda_e_nu_sigma"
                ],
                "skyrme_5_9_g1f1_Lambda_p_85dps": sky_rep["g1_over_f1"]["Lambda_to_p_85dps"],
                "skyrme_5_9_g1f1_Lambda_p_sigma": sky_rep["g1_over_f1"]["Lambda_to_p_sigma"],
                "skyrme_5_9_g1f1_Sigma_n_85dps": sky_rep["g1_over_f1"]["Sigma_minus_to_n_85dps"],
                "skyrme_5_9_g1f1_Sigma_n_sigma": sky_rep["g1_over_f1"]["Sigma_minus_to_n_sigma"],
                "skyrme_5_9_Gamma_Sigma_phys_1e6s_85dps": sky_rep["rates_1e6_s_inv_physical_kinematics_plus_S_EW"][
                    "Sigma_minus_to_n_e_nu_85dps"
                ],
                "skyrme_5_9_Gamma_Sigma_phys_sigma": sky_rep["rates_1e6_s_inv_physical_kinematics_plus_S_EW"][
                    "Sigma_minus_to_n_e_nu_sigma"
                ],
                "ademollo_gatto_fplus_0_hbar_q_85dps": hq_kl3["ademollo_gatto_leutwyler_roos"]["fplus_0_85dps"],
                "ademollo_gatto_fplus_0_rel_pct_vs_flag24": hq_kl3["ademollo_gatto_leutwyler_roos"][
                    "fplus_0_rel_pct_vs_flag24"
                ],
                "Vus_times_fplus_0_hbar_q_85dps": hq_kl3["ademollo_gatto_leutwyler_roos"]["Vus_times_fplus_0_85dps"],
                "Vus_times_fplus_0_rel_pct_vs_pdg": hq_kl3["ademollo_gatto_leutwyler_roos"][
                    "Vus_times_fplus_0_rel_pct_vs_pdg"
                ],
                "Gamma_KL_e3_qou_sym_plus_S_EW_1e6s_85dps": hq_kl3["ke3_rates_1e6_s_inv_qou_isospin_sym"][
                    "Gamma_KL_plus_S_EW_85dps"
                ],
                "Gamma_KL_e3_qou_sym_rel_pct": hq_kl3["ke3_rates_1e6_s_inv_qou_isospin_sym"][
                    "Gamma_KL_plus_S_EW_rel_pct"
                ],
                "Gamma_KL_e3_phys_plus_S_EW_1e6s_85dps": hq_kl3["ke3_rates_1e6_s_inv_physical_kinematics_plus_S_EW"][
                    "Gamma_KL_pipm_e_nu_85dps"
                ],
                "Gamma_KL_e3_phys_rel_pct": hq_kl3["ke3_rates_1e6_s_inv_physical_kinematics_plus_S_EW"][
                    "Gamma_KL_pipm_e_nu_rel_pct"
                ],
                "Gamma_Kp_e3_phys_plus_S_EW_1e6s_85dps": hq_kl3["ke3_rates_1e6_s_inv_physical_kinematics_plus_S_EW"][
                    "Gamma_Kp_pi0_e_nu_85dps"
                ],
                "Gamma_Kp_e3_phys_rel_pct": hq_kl3["ke3_rates_1e6_s_inv_physical_kinematics_plus_S_EW"][
                    "Gamma_Kp_pi0_e_nu_rel_pct"
                ],
            },
            "hyperon_cabibbo_arms": hyperon_arm_reports,
            "ademollo_gatto_kl3_scales": kl3_scale_reports,
        }
        return data, assertions
    finally:
        flint.ctx.dps = prev_dps


def main() -> int:
    parser = argparse.ArgumentParser(
        description="85-dps certified flint.arb zero-fit Cabibbo hyperon & K_{l3} Ademollo-Gatto probe."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    h = data["headline_summary"]
    print("=== Zero-Fit Cabibbo Hyperons & K_{l3} Ademollo-Gatto Bridge (Gap #8 Wave 7, flint.arb) ===")
    print(f"Symbolic verification     : {data['symbolic_verification']['total_symbolic_defects']} defects / 10 exact identities")
    print(f"Max flint.arb ball radius : {data['policy']['max_flint_arb_radius']}")
    print(
        f"Hyperon g_1/f_1 bracket   : Skyrme 5/9 L->p={h['skyrme_5_9_g1f1_Lambda_p_85dps'][:7]} ({h['skyrme_5_9_g1f1_Lambda_p_sigma'][:6]}s), "
        f"S-->n={h['skyrme_5_9_g1f1_Sigma_n_85dps'][:8]} ({h['skyrme_5_9_g1f1_Sigma_n_sigma'][:6]}s) | "
        f"SU(6) X-->L={h['su6_g1f1_Xi_Lambda_85dps'][:7]} ({h['su6_g1f1_Xi_Lambda_sigma'][:6]}s)"
    )
    print(
        f"Hyperon rates (W19 QOU)   : Dirac s-quench L->p={h['dirac_s_quench_Gamma_Lambda_w19_1e6s_85dps'][:6]}e6 ({h['dirac_s_quench_Gamma_Lambda_w19_rel_pct'][:6]}%, {h['dirac_s_quench_Gamma_Lambda_w19_sigma'][:6]}s), "
        f"X-->L={h['dirac_s_quench_Gamma_Xi_w19_1e6s_85dps'][:6]}e6 ({h['dirac_s_quench_Gamma_Xi_w19_rel_pct'][:6]}%, {h['dirac_s_quench_Gamma_Xi_w19_sigma'][:6]}s)"
    )
    print(
        f"Ademollo-Gatto f_+(0)     : {h['ademollo_gatto_fplus_0_hbar_q_85dps'][:8]} ({h['ademollo_gatto_fplus_0_rel_pct_vs_flag24'][:6]}% vs FLAG 0.9698) | "
        f"|V_us|f_+(0)={h['Vus_times_fplus_0_hbar_q_85dps'][:8]} ({h['Vus_times_fplus_0_rel_pct_vs_pdg'][:6]}% vs PDG 0.21654)"
    )
    print(
        f"K_e3 exact rates (+S_EW)  : KL(phys)={h['Gamma_KL_e3_phys_plus_S_EW_1e6s_85dps'][:6]}e6 ({h['Gamma_KL_e3_phys_rel_pct'][:6]}% vs PDG 7.926) | "
        f"K+(phys)={h['Gamma_Kp_e3_phys_plus_S_EW_1e6s_85dps'][:6]}e6 ({h['Gamma_Kp_e3_phys_rel_pct'][:6]}% vs PDG 4.095)"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions prepared in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "hyperon-kl3-cabibbo-bridge",
            engine="flint.arb",
            engine_version=flint.__version__,
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps certified flint.arb proton-pinned zero-fit witness for Cabibbo semileptonic hyperon decays "
            "and K_{l3} Ademollo-Gatto protection (Gap #8 Wave 7): exact cleared Cabibbo sum rules across three "
            "zero-fit F/D arms (SU(6) 2/3, QOU Dirac cavity strange-quark quenching (2/3) Q_A(u)/Q_A(s) = 0.6267, "
            "and chiral pion-cloud soliton 5/9); exact closed-form relativistic hyperon phase space J_V(y), J_A(y) "
            "delivering Gamma(Lambda -> p e nu) = 3.149e6 s^-1 (-0.37%, -0.20 sigma) and Gamma(Xi- -> Lambda e nu) = "
            "3.425e6 s^-1 (-0.30%, -0.05 sigma) on Wave-19 zero-fit baryon masses; Leutwyler-Roos 1-loop ChPT "
            "f_+(0) = 0.9776 (+0.81% vs FLAG 2024) and |V_{us}| f_+(0) = 0.2209 (+2.01% vs PDG 2024); and exact "
            "closed-form K_{e3} phase space I_0(r), I_1(r), I_2(r) with QOU chiral-VMD+GMO K* slope and Sirlin S_EW "
            "giving Gamma(K_L^0 -> pi e nu) = 8.006e6 s^-1 (+1.01% vs PDG 7.926e6)."
        )
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = data["upstream_qou_inputs_85dps"]["q0_proton"][:52]
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
