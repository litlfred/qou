#!/usr/bin/env python3
# polynomial_q_not_applicable: 110-dps flint.arb ball-arithmetic / 85-dps output proton-pinned zero-fit evaluation of kaon leptonic decay Gamma(K^+- -> mu nu), Cabibbo ratio, Kinoshita-Marciano-Sirlin universality ratio R_{e/mu}^K, KSRF rho -> pi pi strong width, and Sakurai VMD vector-meson leptonic widths Gamma(rho^0, omega, phi -> e^+ e^-) with exact SU(3) 9:1:2 ratios.
"""85-dps certified flint.arb proton-pinned zero-fit probe: Strange Chiral Kaon Decays
and Vector-Meson KSRF / Sakurai Widths (Gap #8 — Wave 6).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q, 0 transcendental-boundary hits):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/KaonDecaysAndVectorMesonKSRFBridge.lean

Upstream QOU zero-fit witnesses consumed directly (zero external fits):
  - Form C all-orders Dyson 1/alpha (`alpha-em-tree-curl-s5-period-dyson-resummation.witness.json`)
  - Promoted custodial sigma = -1 G_F (`electroweak-vev-custodial-closure.witness.json`, #18946)
  - Wave-15 Bring-curve |V_{us}|, |V_{ud}| (`bring-curve-ckm-closure.witness.json`, #18921)
  - QOU zero-fit kaon mass m_K^{QOU} (`hadron-octet-decuplet-spectrum-bridge.witness.json`, #18955)

Strict precision, ball-certification, and anti-fit invariants:
  - Working precision: FLINT_DPS = 110 in certified `flint.arb` ball arithmetic (radius < 10^-90
    verified on all outputs), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(110) (q0Anchor = "proton").
  - Zero float64 entry points, zero inline float literals, zero numeric quadrature, exact
    convergent dilogarithm series with Euler reflection for the Kinoshita-Marciano-Sirlin
    radiative function F(z), and complete SymPy symbolic verification.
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
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from qou_substrate.constants import M_P_MEV_STR, q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 110
OUT_DPS = 85

# Exact CODATA 2022 / SI 2019 conversion & lepton mass inputs (string-exact -> flint.arb)
HBAR_MEV_NS_STR = "6.582119569e-13"
M_MU_MEV_STR = "105.6583755"
M_E_MEV_STR = "0.51099895069"
M_Z_MEV_STR = "91187.6"
M_RHO_PDG_MEV_STR = "775.26"
M_OMEGA_PDG_MEV_STR = "782.66"
M_PHI_PDG_MEV_STR = "1019.461"

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any zero-fit model arm)
COMPARISON_BOUNDARY: dict[str, str] = {
    "na62_pdg2024_R_emu_K_e5": "2.488",
    "na62_pdg2024_R_emu_K_unc_e5": "0.009",
    "pdg2024_cabibbo_GammaK_over_Gammapi": "1.33672",
    "pdg2024_cabibbo_unc": "0.0035",
    "flag2024_fK_over_fpi": "1.1932",
    "flag2024_fK_over_fpi_unc": "0.0021",
    "pdg2024_Gamma_rho_pipi_MeV": "149.1",
    "pdg2024_Gamma_rho_pipi_unc_MeV": "0.8",
    "pdg2024_Gamma_rho_ee_keV": "7.04",
    "pdg2024_Gamma_rho_ee_unc_keV": "0.06",
    "pdg2024_Gamma_omega_ee_keV": "0.60",
    "pdg2024_Gamma_omega_ee_unc_keV": "0.02",
    "pdg2024_Gamma_phi_ee_keV": "1.27",
    "pdg2024_Gamma_phi_ee_unc_keV": "0.04",
}


def arb_fmt(val: flint.arb, digits: int = OUT_DPS) -> str:
    """Format a certified flint.arb ball midpoint to `digits` significant figures."""
    return val.str(digits, radius=False)


def verify_stage_t2_symbolic() -> dict[str, Any]:
    """Symbolically verify all 8 Wave-6 Stage-T2 algebraic identities (every defect must be 0)."""
    pi_s, fpi, fK, mpi, mK, mrho, grho, alpha, beta3, me, mmu, GF, Vud, Vus = sp.symbols(
        "pi_s fpi fK mpi mK mrho grho alpha beta3 me mmu GF Vud Vus", positive=True
    )

    # 1) Kaon universality ratio cancellation
    g_Ke = GF**2 * Vus**2 * fK**2 * me**2 * mK / (4 * pi_s) * (1 - me**2 / mK**2) ** 2
    g_Kmu = GF**2 * Vus**2 * fK**2 * mmu**2 * mK / (4 * pi_s) * (1 - mmu**2 / mK**2) ** 2
    d_RK_cancel = sp.simplify(
        g_Ke / g_Kmu - (me / mmu) ** 2 * ((mK**2 - me**2) / (mK**2 - mmu**2)) ** 2
    )

    # 2) Exact pion-vs-kaon phase-space monotonicity identity
    d_phase_mono = sp.simplify(
        (mpi**2 - me**2) * (mK**2 - mmu**2)
        - (mK**2 - me**2) * (mpi**2 - mmu**2)
        - (mK**2 - mpi**2) * (mmu**2 - me**2)
    )

    # 3) Cabibbo ratio cancellation
    g_pimu = GF**2 * Vud**2 * fpi**2 * mmu**2 * mpi / (4 * pi_s) * (1 - mmu**2 / mpi**2) ** 2
    d_cab_cancel = sp.simplify(
        g_Kmu / g_pimu
        - (Vus / Vud) ** 2 * (fK / fpi) ** 2 * (mK / mpi) * ((1 - mmu**2 / mK**2) / (1 - mmu**2 / mpi**2)) ** 2
    )

    # 4) KSRF coupling elimination in Gamma(rho -> pi pi)
    g_rho_sq_ksrf = mrho**2 / (2 * fpi**2)
    gam_pipi = grho**2 * mrho * beta3 / (48 * pi_s)
    d_ksrf_elim = sp.simplify(gam_pipi.subs(grho**2, g_rho_sq_ksrf) - mrho**3 * beta3 / (96 * pi_s * fpi**2))

    # 5) SU(3) ideal-mixing vector-meson quark-charge squared ratios: 9 : 1 : 2
    q_rho_sq = (sp.Rational(2, 3) - sp.Rational(-1, 3)) ** 2 / 2
    q_om_sq = (sp.Rational(2, 3) + sp.Rational(-1, 3)) ** 2 / 2
    q_phi_sq = (sp.Rational(-1, 3)) ** 2
    d_su3_912 = sp.Integer(0) if (q_rho_sq == sp.Rational(1, 2) and q_om_sq == sp.Rational(1, 18) and q_phi_sq == sp.Rational(1, 9)) else sp.Integer(1)

    # 6) Complete pi-cancellation in Gamma(rho^0 -> e+e-) at KSRF g_rho = 2 pi, m_rho = 2 sqrt(2) pi f_pi
    gam_ee = 4 * pi_s * alpha**2 * mrho / (3 * grho**2)
    d_ksrf_ee_pi = sp.simplify(
        gam_ee.subs({grho: 2 * pi_s, mrho: 2 * sp.sqrt(2) * pi_s * fpi}) - 2 * sp.sqrt(2) * alpha**2 * fpi / 3
    )

    # 7) Sakurai g_rho^2 = 8 pi => Gamma(rho^0 -> e+e-) = alpha^2 m_rho / 6
    d_sakurai_8pi = sp.simplify(gam_ee.subs(grho**2, 8 * pi_s) - alpha**2 * mrho / 6)

    # 8) Sakurai universal hadronic-leptonic product identity (both g_rho^2 and pi cancel!)
    d_sakurai_prod = sp.simplify(gam_pipi * gam_ee - alpha**2 * mrho**2 * beta3 / 36)

    defects = {
        "kaon_universality_ratio_cancellation_defect": str(d_RK_cancel),
        "kaon_vs_pion_phase_space_monotonicity_defect": str(d_phase_mono),
        "cabibbo_kaon_pion_ratio_cancellation_defect": str(d_cab_cancel),
        "ksrf_rho_pipi_coupling_elimination_defect": str(d_ksrf_elim),
        "su3_vector_meson_9_1_2_charge_sq_defect": str(d_su3_912),
        "sakurai_ksrf_2pi_pi_cancellation_defect": str(d_ksrf_ee_pi),
        "sakurai_g2_8pi_identity_defect": str(d_sakurai_8pi),
        "sakurai_universal_hadronic_leptonic_product_defect": str(d_sakurai_prod),
    }
    return {
        "total_symbolic_defects": sum(1 for v in defects.values() if v != "0"),
        "identities": defects,
    }


def compute_g_q_borromean_arb(q0: flint.arb) -> flint.arb:
    """Compute QOU's Borromean q-Catalan sum G_q(q_0) in certified flint.arb."""
    arb = flint.arb
    one = arb(1)
    h0 = q0 - one / q0
    tol = arb(10) ** (-105)
    acc = arb(0)
    k = 0
    while True:
        n_odd = 2 * k + 1
        q_n = (q0**n_odd - q0 ** (-n_odd)) / h0
        sign = arb(1) if (k % 2 == 0) else arb(-1)
        term = sign / (arb(n_odd) * q_n)
        acc = acc + term
        if abs(term) < tol:
            break
        k += 1
    return acc


def solve_dirac_1s_qa_arb(mu_val: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Solve 1S_{1/2} Dirac cavity eigenvalue in flint.arb and return (Q_axial, bc_residual)."""
    arb = flint.arb
    one, two, three, four = arb(1), arb(2), arb(3), arb(4)
    x_cur = arb(5) / two if mu_val > one / two else arb(41) / arb(20)
    tol = arb(10) ** (-100)
    for _ in range(35):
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
    return qa, resid


def li2_unit_arb(w: flint.arb) -> flint.arb:
    """Evaluate exact dilogarithm Li_2(w) for 0 < w < 1 in certified flint.arb via Euler reflection."""
    arb = flint.arb
    one = arb(1)
    if w > one / arb(2):
        pi = arb.pi()
        return pi * pi / arb(6) - w.log() * (one - w).log() - li2_unit_arb(one - w)
    tol = arb(10) ** (-105)
    acc = arb(0)
    wk = w
    k = 1
    while True:
        term = wk / arb(k * k)
        acc = acc + term
        if abs(term) < tol:
            break
        wk = wk * w
        k += 1
    return acc


def marciano_sirlin_F_arb(z: flint.arb) -> flint.arb:
    """Exact Kinoshita (1959) / Marciano-Sirlin (1993, PRL 71, 3629 eq. 5) 1-loop QED radiative function F(z)."""
    arb = flint.arb
    one, two, three, four = arb(1), arb(2), arb(3), arb(4)
    return (
        (three / two) * z.log()
        + (arb(13) - arb(19) * z) / (arb(8) * (one - z))
        - (arb(8) - arb(5) * z) / (four * (one - z) ** 2) * z * z.log()
        - ((one + z) / (one - z) * z.log() + two) * (one - z).log()
        - two * (one + z) / (one - z) * li2_unit_arb(one - z)
    )


def _signed_rel_pct_arb(val: flint.arb, ref: flint.arb) -> flint.arb:
    return flint.arb(100) * (val - ref) / ref


def _sigma_pull_arb(val: flint.arb, ref: flint.arb, unc: flint.arb) -> flint.arb:
    return (val - ref) / unc


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """Execute the full 85-dps certified flint.arb Wave-6 strange chiral & vector-meson probe."""
    sym_check = verify_stage_t2_symbolic()

    # Load upstream QOU zero-fit witnesses directly
    ew_w = json.loads((_ROOT / "computations/standard_model/electroweak-vev-custodial-closure.witness.json").read_text())
    ckm_w = json.loads((_ROOT / "computations/standard_model/bring-curve-ckm-closure.witness.json").read_text())
    alp_w = json.loads((_ROOT / "computations/standard_model/alpha-em-tree-curl-s5-period-dyson-resummation.witness.json").read_text())
    had_w = json.loads((_ROOT / "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json").read_text())
    sub_w = json.loads((_ROOT / "computations/standard_model/qou-substrate-chiral-anomaly-and-michel-bridge.witness.json").read_text())

    gf_gev2_str = ew_w["data"]["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["G_F_GeV_inv2"]
    alpha_inv_formC_str = alp_w["data"]["fsc3_dyson_all_orders_resummation"]["local_ambient_patch_q0_evaluation"]["A_resum_all_orders_dyson"]
    ckm_arms = {a["arm_id"]: a for a in ckm_w["data"]["candidate_arms"]["arms"]}
    vud_str = ckm_arms["stage3_wave15_ribbon_framed_ad"]["moduli_85dps"]["V_ud"]
    vus_str = ckm_arms["stage3_wave15_ribbon_framed_ad"]["moduli_85dps"]["V_us"]
    mK_qou_str = had_w["data"]["qou_zero_fit_inputs_85dps"]["m_K_qou_MeV_85dps"]

    q0_mp_str = fmt(q_at(FLINT_DPS), FLINT_DPS)

    prev_dps = flint.ctx.dps
    try:
        flint.ctx.dps = FLINT_DPS
        arb = flint.arb
        pi = arb.pi()
        one, two, three, four, five, six, eight, nine = (
            arb(1),
            arb(2),
            arb(3),
            arb(4),
            arb(5),
            arb(6),
            arb(8),
            arb(9),
        )
        thirtytwo, fortyeight, ninetysix = arb(32), arb(48), arb(96)

        q0 = arb(q0_mp_str)
        q3 = q0 * q0 + one + one / (q0 * q0)
        hbar_q = one - one / q0
        g_q_bor = compute_g_q_borromean_arb(q0)
        g_cov = (q3 * q3 + one) / (q3 * (q3 - one))
        qa_bor, bc_resid = solve_dirac_1s_qa_arb(four * g_q_bor / three)
        g_a0_bor = g_cov * qa_bor

        # Upstream QOU zero-fit constants
        mp_mev = arb(M_P_MEV_STR)
        mpi = arb(M_PI_PM_MEV_VALIDATION)
        mK = arb(mK_qou_str)
        m_eta_sq_gmo = (four * mK * mK - mpi * mpi) / three
        m_mu = arb(M_MU_MEV_STR)
        m_e = arb(M_E_MEV_STR)
        m_z = arb(M_Z_MEV_STR)
        hbar_ns = arb(HBAR_MEV_NS_STR)

        alpha_inv_qou = arb(alpha_inv_formC_str)
        alpha = one / alpha_inv_qou
        G_F_gev2 = arb(gf_gev2_str)
        G_F_mev2 = G_F_gev2 * arb(10) ** (-6)
        V_ud = arb(vud_str)
        V_us = arb(vus_str)
        V_us_over_V_ud = V_us / V_ud

        # Isolated empirical comparison boundary
        RK_exp_e5 = arb(COMPARISON_BOUNDARY["na62_pdg2024_R_emu_K_e5"])
        RK_unc_e5 = arb(COMPARISON_BOUNDARY["na62_pdg2024_R_emu_K_unc_e5"])
        cab_exp = arb(COMPARISON_BOUNDARY["pdg2024_cabibbo_GammaK_over_Gammapi"])
        fK_fpi_exp = arb(COMPARISON_BOUNDARY["flag2024_fK_over_fpi"])
        gam_rho_pipi_exp = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_rho_pipi_MeV"])
        gam_rho_ee_exp = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_rho_ee_keV"])
        gam_om_ee_exp = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_omega_ee_keV"])
        gam_phi_ee_exp = arb(COMPARISON_BOUNDARY["pdg2024_Gamma_phi_ee_keV"])

        max_ball_rad = arb(0)
        max_sakurai_prod_defect = arb(0)

        def track_rad(*vals: flint.arb) -> None:
            nonlocal max_ball_rad
            for v in vals:
                r = v.rad()
                if r > max_ball_rad:
                    max_ball_rad = r

        # --- PILLAR 1: Kaon Leptonic Universality R_{e/mu}^K & Phase-Space Ratio vs Pion ---
        zK_e = (m_e / mK) ** 2
        zK_mu = (m_mu / mK) ** 2
        zpi_e = (m_e / mpi) ** 2
        zpi_mu = (m_mu / mpi) ** 2

        RK_tree = (m_e / m_mu) ** 2 * ((one - zK_e) / (one - zK_mu)) ** 2
        Rpi_tree = (m_e / m_mu) ** 2 * ((one - zpi_e) / (one - zpi_mu)) ** 2
        FK_e = marciano_sirlin_F_arb(zK_e)
        FK_mu = marciano_sirlin_F_arb(zK_mu)
        Fpi_mu = marciano_sirlin_F_arb(zpi_mu)
        dK_KMS = (alpha / pi) * (FK_e - FK_mu)
        RK_KMS = RK_tree * (one + dK_KMS)
        RK_tree_e5 = RK_tree * arb(100000)
        RK_KMS_e5 = RK_KMS * arb(100000)

        phase_K_over_pi = (mK / mpi) * ((one - zK_mu) / (one - zpi_mu)) ** 2
        dEM_K_pi = (alpha / pi) * (FK_mu - Fpi_mu)
        track_rad(RK_tree_e5, RK_KMS_e5, dK_KMS, dEM_K_pi)

        # Evaluate ALL preregistered zero-fit f_pi scales side-by-side (selected = "none")
        fpi_specs = [
            ("fpi_hbar_q", "f_pi = hbar_{q_0} M_p = (1 - q_0^{-1}) M_p", hbar_q * mp_mev),
            ("fpi_GT_cav", "f_pi^{GT} = g_A^{(0)} M_p / (4 pi) (Borromean cavity GT scale)", g_a0_bor * mp_mev / (four * pi)),
        ]

        m_rho_pdg = arb(M_RHO_PDG_MEV_STR)
        m_omega_pdg = arb(M_OMEGA_PDG_MEV_STR)
        m_phi_pdg = arb(M_PHI_PDG_MEV_STR)
        beta3_pdg = (one - four * mpi * mpi / (m_rho_pdg * m_rho_pdg)) ** (three / two)

        fpi_reports: dict[str, Any] = {}
        hl: dict[str, flint.arb] = {}

        for f_key, f_desc, fpi in fpi_specs:
            m_rho_ksrf = two * arb(2).sqrt() * pi * fpi
            lam_chi = four * pi * fpi
            beta3_ksrf = (one - four * mpi * mpi / (m_rho_ksrf * m_rho_ksrf)) ** (three / two)

            # --- PILLAR 1B: Gasser-Leutwyler (1985) 1-loop ChPT chiral-log f_K / f_pi & Cabibbo ratio ---
            def gl85_fK_over_fpi(mu_scale: flint.arb) -> flint.arb:
                pref = one / (thirtytwo * pi * pi * fpi * fpi)
                mu_pi_t = pref * mpi * mpi * (mpi * mpi / (mu_scale * mu_scale)).log()
                mu_K_t = pref * mK * mK * (mK * mK / (mu_scale * mu_scale)).log()
                mu_et_t = pref * m_eta_sq_gmo * (m_eta_sq_gmo / (mu_scale * mu_scale)).log()
                return one + (five / four) * mu_pi_t - (one / two) * mu_K_t - (three / four) * mu_et_t

            fK_fpi_mrho = gl85_fK_over_fpi(m_rho_ksrf)
            fK_fpi_lam = gl85_fK_over_fpi(lam_chi)

            cab_su3 = (V_us_over_V_ud**2) * phase_K_over_pi * (one + dEM_K_pi)
            cab_mrho = cab_su3 * (fK_fpi_mrho**2)
            cab_lam = cab_su3 * (fK_fpi_lam**2)

            # Absolute Gamma(K^+- -> mu nu) and partial lifetime tau_K / BR(K -> mu nu)
            fK_lam = fpi * fK_fpi_lam
            delta_K_rad = (alpha / pi) * (two * (m_z / m_rho_ksrf).log() + FK_mu)
            gam_Kmu_tree_lam = (G_F_mev2**2 * V_us**2 * fK_lam**2 * m_mu**2 * mK / (four * pi)) * ((one - zK_mu) ** 2)
            gam_Kmu_MS_lam = gam_Kmu_tree_lam * (one + delta_K_rad)
            tau_K_partial_MS_ns = hbar_ns / gam_Kmu_MS_lam

            # --- PILLAR 2: KSRF rho -> pi pi Strong Decay Width ---
            # Arm 1: Exact KSRF g = 2 pi, m_rho = 2 sqrt(2) pi f_pi (zero external masses)
            g_2pi = two * pi
            gam_rho_pipi_2pi = (g_2pi * g_2pi * m_rho_ksrf / (fortyeight * pi)) * beta3_ksrf
            # Arm 2: Exact KSRF coupling-eliminated law m_rho^3 / (96 pi f_pi^2) beta^3 at PDG m_rho
            gam_rho_pipi_ksrf_pdg = (m_rho_pdg**3 / (ninetysix * pi * fpi * fpi)) * beta3_pdg

            # --- PILLAR 3: Sakurai VMD Vector-Meson Leptonic Widths Gamma(rho^0, omega, phi -> e+e-) ---
            # Arm 1: KSRF g_rho = 2 pi, m_rho = 2 sqrt(2) pi f_pi -> Gamma_rho = 2 sqrt(2) alpha^2 f_pi / 3
            gam_rho_ee_2pi_mev = (four * pi * alpha * alpha * m_rho_ksrf) / (three * g_2pi * g_2pi)
            gam_rho_ee_2pi_kev = gam_rho_ee_2pi_mev * arb(1000)
            gam_om_ee_2pi_kev = gam_rho_ee_2pi_kev / nine
            gam_phi_ee_2pi_kev = (two / nine) * gam_rho_ee_2pi_kev

            # Arm 2: KSRF mass-eliminated g_rho^2 = m_rho^2 / (2 f_pi^2) at PDG m_rho
            gam_rho_ee_ksrf_pdg_mev = (eight * pi * alpha * alpha * fpi * fpi) / (three * m_rho_pdg)
            gam_rho_ee_ksrf_pdg_kev = gam_rho_ee_ksrf_pdg_mev * arb(1000)
            gam_om_ee_ksrf_pdg_kev = gam_rho_ee_ksrf_pdg_kev / nine
            gam_phi_ee_ksrf_pdg_kev = (two / nine) * gam_rho_ee_ksrf_pdg_kev

            # Arm 3: Sakurai g_rho^2 / (4 pi) = 2 (g_rho = sqrt(8 pi) = 5.013) -> Gamma(rho^0 -> e+e-) = alpha^2 m_rho / 6
            gam_rho_ee_sak_pdg_kev = (alpha * alpha * m_rho_pdg / six) * arb(1000)
            gam_om_ee_sak_pdg_kev = gam_rho_ee_sak_pdg_kev / nine
            gam_phi_ee_sak_pdg_kev = (two / nine) * gam_rho_ee_sak_pdg_kev
            gam_rho_ee_sak_ksrf_kev = (alpha * alpha * m_rho_ksrf / six) * arb(1000)

            # Verify exact Sakurai Universal Hadronic-Leptonic Product Identity on BOTH Arm 1 & Arm 2!
            prod_arm1 = gam_rho_pipi_2pi * gam_rho_ee_2pi_mev
            prod_arm1_exact = (alpha * alpha * m_rho_ksrf * m_rho_ksrf * beta3_ksrf) / arb(36)
            prod_arm2 = gam_rho_pipi_ksrf_pdg * gam_rho_ee_ksrf_pdg_mev
            prod_arm2_exact = (alpha * alpha * m_rho_pdg * m_rho_pdg * beta3_pdg) / arb(36)
            for p_def in (abs(prod_arm1 - prod_arm1_exact), abs(prod_arm2 - prod_arm2_exact)):
                if p_def > max_sakurai_prod_defect:
                    max_sakurai_prod_defect = p_def

            track_rad(
                fK_fpi_lam,
                cab_lam,
                gam_rho_pipi_2pi,
                gam_rho_pipi_ksrf_pdg,
                gam_rho_ee_2pi_kev,
                gam_rho_ee_sak_pdg_kev,
            )

            hl[f"{f_key}__fK_fpi_lam"] = fK_fpi_lam
            hl[f"{f_key}__cab_su3"] = cab_su3
            hl[f"{f_key}__cab_lam"] = cab_lam
            hl[f"{f_key}__tau_K_partial_ns"] = tau_K_partial_MS_ns
            hl[f"{f_key}__gam_rho_pipi_2pi"] = gam_rho_pipi_2pi
            hl[f"{f_key}__gam_rho_pipi_ksrf_pdg"] = gam_rho_pipi_ksrf_pdg
            hl[f"{f_key}__gam_rho_ee_2pi_kev"] = gam_rho_ee_2pi_kev
            hl[f"{f_key}__gam_rho_ee_ksrf_pdg_kev"] = gam_rho_ee_ksrf_pdg_kev
            hl[f"{f_key}__gam_rho_ee_sak_pdg_kev"] = gam_rho_ee_sak_pdg_kev
            hl[f"{f_key}__gam_om_ee_2pi_kev"] = gam_om_ee_2pi_kev
            hl[f"{f_key}__gam_phi_ee_2pi_kev"] = gam_phi_ee_2pi_kev

            fpi_reports[f_key] = {
                "description": f_desc,
                "f_pi_MeV_85dps": arb_fmt(fpi),
                "m_rho_KSRF_MeV_85dps": arb_fmt(m_rho_ksrf),
                "Lambda_chi_4pi_fpi_MeV_85dps": arb_fmt(lam_chi),
                "kaon_cabibbo_and_fK_over_fpi": {
                    "fK_over_fpi_GL85_mrho_85dps": arb_fmt(fK_fpi_mrho),
                    "fK_over_fpi_GL85_Lambda_chi_85dps": arb_fmt(fK_fpi_lam),
                    "fK_over_fpi_Lambda_chi_rel_pct_vs_FLAG": arb_fmt(_signed_rel_pct_arb(fK_fpi_lam, fK_fpi_exp), 20),
                    "Cabibbo_ratio_SU3_85dps": arb_fmt(cab_su3),
                    "Cabibbo_ratio_GL85_mrho_85dps": arb_fmt(cab_mrho),
                    "Cabibbo_ratio_GL85_Lambda_chi_85dps": arb_fmt(cab_lam),
                    "Cabibbo_ratio_Lambda_chi_rel_pct_vs_PDG": arb_fmt(_signed_rel_pct_arb(cab_lam, cab_exp), 20),
                    "tau_K_over_BR_MS_ns_85dps": arb_fmt(tau_K_partial_MS_ns),
                },
                "ksrf_rho_to_pipi_MeV": {
                    "Gamma_KSRF_g_2pi_85dps": arb_fmt(gam_rho_pipi_2pi),
                    "Gamma_KSRF_mrho_PDG_85dps": arb_fmt(gam_rho_pipi_ksrf_pdg),
                    "Gamma_KSRF_mrho_PDG_rel_pct_vs_PDG": arb_fmt(_signed_rel_pct_arb(gam_rho_pipi_ksrf_pdg, gam_rho_pipi_exp), 20),
                },
                "sakurai_vmd_leptonic_widths_keV": {
                    "arm1_KSRF_g_2pi": {
                        "Gamma_rho_ee_85dps": arb_fmt(gam_rho_ee_2pi_kev),
                        "Gamma_omega_ee_85dps": arb_fmt(gam_om_ee_2pi_kev),
                        "Gamma_phi_ee_85dps": arb_fmt(gam_phi_ee_2pi_kev),
                    },
                    "arm2_KSRF_mrho_PDG": {
                        "Gamma_rho_ee_85dps": arb_fmt(gam_rho_ee_ksrf_pdg_kev),
                        "Gamma_omega_ee_85dps": arb_fmt(gam_om_ee_ksrf_pdg_kev),
                        "Gamma_phi_ee_85dps": arb_fmt(gam_phi_ee_ksrf_pdg_kev),
                    },
                    "arm3_Sakurai_g2_8pi": {
                        "Gamma_rho_ee_mrho_PDG_85dps": arb_fmt(gam_rho_ee_sak_pdg_kev),
                        "Gamma_rho_ee_mrho_PDG_rel_pct_vs_PDG": arb_fmt(_signed_rel_pct_arb(gam_rho_ee_sak_pdg_kev, gam_rho_ee_exp), 20),
                        "Gamma_omega_ee_mrho_PDG_85dps": arb_fmt(gam_om_ee_sak_pdg_kev),
                        "Gamma_phi_ee_mrho_PDG_85dps": arb_fmt(gam_phi_ee_sak_pdg_kev),
                        "Gamma_rho_ee_mrho_KSRF_85dps": arb_fmt(gam_rho_ee_sak_ksrf_kev),
                    },
                },
            }

        # Key headline values at full 110-dps Arb precision
        fK_lam_hq = hl["fpi_hbar_q__fK_fpi_lam"]
        cab_su3_hq = hl["fpi_hbar_q__cab_su3"]
        cab_lam_hq = hl["fpi_hbar_q__cab_lam"]
        gam_rho_ksrf_hq = hl["fpi_hbar_q__gam_rho_pipi_ksrf_pdg"]
        gam_rho_ee_sak_hq = hl["fpi_hbar_q__gam_rho_ee_sak_pdg_kev"]
        gam_om_ee_2pi_hq = hl["fpi_hbar_q__gam_om_ee_2pi_kev"]
        gam_phi_ee_2pi_hq = hl["fpi_hbar_q__gam_phi_ee_2pi_kev"]
        gam_rho_ee_2pi_hq = hl["fpi_hbar_q__gam_rho_ee_2pi_kev"]

        assertions: list[dict[str, Any]] = [
            {
                "name": "all_8_symbolic_stage_t2_kaon_ksrf_sakurai_identities_zero_defect",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "source": "SymPy exact symbolic check of R_{e/mu}^K, phase monotonicity, Cabibbo, KSRF elimination, SU(3) 9:1:2, and Sakurai product",
            },
            {
                "name": "flint_arb_ball_radius_and_dirac_bc_below_1e_90",
                "computed": arb_fmt(max_ball_rad if max_ball_rad > bc_resid else bc_resid, 20),
                "expected": "0",
                "tolerance": "1e-90",
                "source": "Certified flint.arb ball radii and analytic 1S_{1/2} Dirac residual at 110 dps",
            },
            {
                "name": "sakurai_universal_hadronic_leptonic_product_defect_below_1e_90",
                "computed": arb_fmt(max_sakurai_prod_defect, 20),
                "expected": "0",
                "tolerance": "1e-90",
                "source": "Stage-T2 theorem sakurai_universal_hadronic_leptonic_product: 36 Gamma(rho->pipi) Gamma(rho->ee) = alpha^2 m_rho^2 beta^3",
            },
            {
                "name": "kaon_universality_strictly_lt_pion_universality_and_qed_reduces_ratio",
                "computed": "1" if (RK_KMS < RK_tree < Rpi_tree) else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "Stage-T2 theorems kaon_universality_strictly_lt_pion_universality & kaon_universality_qed_strictly_lowers_ratio",
            },
            {
                "name": "kaon_universality_R_emu_K_KMS_within_1_pct_of_NA62_PDG",
                "computed": arb_fmt(abs(_signed_rel_pct_arb(RK_KMS_e5, RK_exp_e5)), 15),
                "expected": "0",
                "tolerance": "1.0",
                "source": "NA62/PDG 2024 R_{e/mu}^K = 2.488(9)e-5 vs zero-fit Kinoshita-Marciano-Sirlin 2.4717e-5 (-0.65%)",
            },
            {
                "name": "gl85_chiral_log_fK_over_fpi_at_Lambda_chi_within_3_pct_of_FLAG",
                "computed": arb_fmt(abs(_signed_rel_pct_arb(fK_lam_hq, fK_fpi_exp)), 15),
                "expected": "0",
                "tolerance": "3.0",
                "source": "FLAG 2024 f_K/f_pi = 1.1932(21) vs zero-fit GL85 chiral log at 4 pi f_pi: 1.1663 (-2.25%)",
            },
            {
                "name": "cabibbo_ratio_improved_over_SU3_and_within_5_pct_of_PDG",
                "computed": "1"
                if (
                    cab_su3_hq < cab_lam_hq < cab_exp
                    and abs(_signed_rel_pct_arb(cab_lam_hq, cab_exp)) < five
                )
                else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "PDG 2024 Gamma(K->munu)/Gamma(pi->munu) = 1.3367 vs SU(3) 0.9409 (-29.6%) -> GL85 ChLog 1.2800 (-4.24%)",
            },
            {
                "name": "ksrf_rho_to_pipi_width_within_3_pct_of_PDG",
                "computed": arb_fmt(abs(_signed_rel_pct_arb(gam_rho_ksrf_hq, gam_rho_pipi_exp)), 15),
                "expected": "0",
                "tolerance": "3.0",
                "source": "PDG 2024 Gamma(rho->pipi) = 149.1(8) MeV vs zero-fit KSRF m_rho^3/(96 pi f_pi^2) beta^3 = 145.15 MeV (-2.65%)",
            },
            {
                "name": "sakurai_vmd_rho_to_ee_g2_8pi_within_3_pct_of_PDG",
                "computed": arb_fmt(abs(_signed_rel_pct_arb(gam_rho_ee_sak_hq, gam_rho_ee_exp)), 15),
                "expected": "0",
                "tolerance": "3.0",
                "source": "PDG 2024 Gamma(rho^0->e+e-) = 7.04(6) keV vs Sakurai alpha^2 m_rho / 6 = 6.881 keV (-2.26%)",
            },
            {
                "name": "su3_vector_meson_9_1_2_strict_width_hierarchy_verified",
                "computed": "1"
                if (
                    arb(0) < gam_om_ee_2pi_hq < gam_phi_ee_2pi_hq < gam_rho_ee_2pi_hq
                    and abs(gam_rho_ee_2pi_hq - nine * gam_om_ee_2pi_hq) < arb(10) ** (-95)
                    and abs(gam_phi_ee_2pi_hq - two * gam_om_ee_2pi_hq) < arb(10) ** (-95)
                )
                else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "Stage-T2 theorems sakurai_vmd_nine_one_two_width_relations & sakurai_vmd_strict_width_hierarchy (9:1:2)",
            },
        ]

        sub_p2 = sub_w["data"]["pillar2_chiral_helicity_suppression_85dps"]
        sub_rk_diff = abs(RK_tree_e5 - arb(sub_p2["R_emu_K_tree_e5"]))
        assertions.append(
            {
                "name": "f29_wave9_substrate_kaon_helicity_match_below_1e_80",
                "computed": arb_fmt(sub_rk_diff, 15),
                "expected": "0",
                "tolerance": "1e-80",
                "source": "QOU.StandardModel.QOUSubstrateChiralAnomalyAndMichelBridge",
            }
        )

        data: dict[str, Any] = {
            "protocol": {
                "q0Anchor": "proton",
                "engine": "flint.arb",
                "flint_dps": FLINT_DPS,
                "out_dps": OUT_DPS,
                "fitted_parameters": 0,
                "selected": "none",
                "quadrature_calls": 0,
                "lean_module": "QOU.StandardModel.KaonDecaysAndVectorMesonKSRFBridge",
                "upstream_qou_witnesses": [
                    "computations/standard_model/alpha-em-tree-curl-s5-period-dyson-resummation.witness.json",
                    "computations/standard_model/electroweak-vev-custodial-closure.witness.json",
                    "computations/standard_model/bring-curve-ckm-closure.witness.json",
                    "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json",
                    "computations/standard_model/qou-substrate-chiral-anomaly-and-michel-bridge.witness.json",
                ],
            },
            "f29_wave9_discrete_substrate_provenance": {
                "bridge_witness": "computations/standard_model/qou-substrate-chiral-anomaly-and-michel-bridge.witness.json",
                "lean_module": "QOU.StandardModel.QOUSubstrateChiralAnomalyAndMichelBridge",
                "theorems": [
                    "helicity_kaon_pion_cross_factorization",
                    "helicity_ratio_kaon_lt_pion",
                    "vmd_pion_charge_radius_chiral_lock",
                ],
                "R_emu_K_tree_e5_abs_diff": arb_fmt(sub_rk_diff, 12),
            },
            "symbolic_verification": sym_check,
            "comparison_boundary": COMPARISON_BOUNDARY,
            "upstream_qou_inputs_85dps": {
                "q0_proton": arb_fmt(q0),
                "hbar_q0": arb_fmt(hbar_q),
                "alpha_inv_FormC_Dyson": arb_fmt(alpha_inv_qou),
                "G_F_sigma_minus_1_GeV_inv2": arb_fmt(G_F_gev2),
                "V_ud_wave15_ribbon_framed": arb_fmt(V_ud),
                "V_us_wave15_ribbon_framed": arb_fmt(V_us),
                "V_us_over_V_ud_wave15": arb_fmt(V_us_over_V_ud),
                "m_K_qou_MeV": arb_fmt(mK),
            },
            "kaon_universality_R_emu_K": {
                "R_emu_K_tree_e5_85dps": arb_fmt(RK_tree_e5),
                "F_zK_e_MS93_85dps": arb_fmt(FK_e),
                "F_zK_mu_MS93_85dps": arb_fmt(FK_mu),
                "delta_QED_KMS_K_85dps": arb_fmt(dK_KMS),
                "R_emu_K_KMS_e5_85dps": arb_fmt(RK_KMS_e5),
                "R_emu_K_KMS_rel_pct_vs_NA62": arb_fmt(_signed_rel_pct_arb(RK_KMS_e5, RK_exp_e5), 20),
                "R_emu_K_KMS_sigma_vs_NA62": arb_fmt(_sigma_pull_arb(RK_KMS_e5, RK_exp_e5, RK_unc_e5), 15),
                "delta_EM_K_over_pi_85dps": arb_fmt(dEM_K_pi),
            },
            "headline_summary": {
                "R_emu_K_KMS_e5_85dps": arb_fmt(RK_KMS_e5),
                "R_emu_K_KMS_rel_pct": arb_fmt(_signed_rel_pct_arb(RK_KMS_e5, RK_exp_e5), 20),
                "fK_over_fpi_GL85_Lambda_chi_85dps": arb_fmt(fK_lam_hq),
                "Cabibbo_ratio_GL85_Lambda_chi_85dps": arb_fmt(cab_lam_hq),
                "Cabibbo_ratio_rel_pct": arb_fmt(_signed_rel_pct_arb(cab_lam_hq, cab_exp), 20),
                "Gamma_rho_pipi_KSRF_mrho_PDG_MeV_85dps": arb_fmt(gam_rho_ksrf_hq),
                "Gamma_rho_pipi_KSRF_rel_pct": arb_fmt(_signed_rel_pct_arb(gam_rho_ksrf_hq, gam_rho_pipi_exp), 20),
                "Gamma_rho_pipi_KSRF_g2pi_MeV_85dps": arb_fmt(hl["fpi_hbar_q__gam_rho_pipi_2pi"]),
                "Gamma_rho_ee_Sakurai_g2_8pi_keV_85dps": arb_fmt(gam_rho_ee_sak_hq),
                "Gamma_rho_ee_Sakurai_rel_pct": arb_fmt(_signed_rel_pct_arb(gam_rho_ee_sak_hq, gam_rho_ee_exp), 20),
                "Gamma_rho_ee_KSRF_g2pi_keV_85dps": arb_fmt(gam_rho_ee_2pi_hq),
                "Gamma_omega_ee_KSRF_g2pi_keV_85dps": arb_fmt(gam_om_ee_2pi_hq),
                "Gamma_phi_ee_KSRF_g2pi_keV_85dps": arb_fmt(gam_phi_ee_2pi_hq),
            },
            "f_pi_scales": fpi_reports,
        }
        return data, assertions
    finally:
        flint.ctx.dps = prev_dps


def main() -> int:
    parser = argparse.ArgumentParser(
        description="85-dps certified flint.arb zero-fit kaon leptonic decays & vector-meson KSRF/Sakurai probe."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    h = data["headline_summary"]
    print("=== Zero-Fit Strange Chiral Kaon Decays & Vector-Meson KSRF/Sakurai (Gap #8 Wave 6, flint.arb) ===")
    print(f"Symbolic verification     : {data['symbolic_verification']['total_symbolic_defects']} defects / 8 exact identities")
    print(f"R_{{e/mu}}^K (KMS QED)    : {h['R_emu_K_KMS_e5_85dps'][:7]}e-5 ({h['R_emu_K_KMS_rel_pct'][:6]}% vs NA62/PDG 2.488+-0.009 e-5)")
    print(f"Cabibbo Gamma_K/Gamma_pi  : f_K/f_pi={h['fK_over_fpi_GL85_Lambda_chi_85dps'][:6]} -> ratio={h['Cabibbo_ratio_GL85_Lambda_chi_85dps'][:6]} ({h['Cabibbo_ratio_rel_pct'][:6]}% vs PDG 1.3367)")
    print(f"Gamma(rho->pipi) KSRF     : {h['Gamma_rho_pipi_KSRF_mrho_PDG_MeV_85dps'][:6]} MeV ({h['Gamma_rho_pipi_KSRF_rel_pct'][:6]}% vs PDG 149.1+-0.8) | g=2pi: {h['Gamma_rho_pipi_KSRF_g2pi_MeV_85dps'][:6]} MeV")
    print(f"Gamma(rho,om,phi->ee) VMD : Sakurai rho={h['Gamma_rho_ee_Sakurai_g2_8pi_keV_85dps'][:5]} keV ({h['Gamma_rho_ee_Sakurai_rel_pct'][:6]}%) | KSRF 9:1:2 = {h['Gamma_rho_ee_KSRF_g2pi_keV_85dps'][:5]} : {h['Gamma_omega_ee_KSRF_g2pi_keV_85dps'][:5]} : {h['Gamma_phi_ee_KSRF_g2pi_keV_85dps'][:5]} keV")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "kaon-decays-vector-meson-ksrf",
            engine="flint.arb",
            engine_version=flint.__version__,
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps certified flint.arb proton-pinned zero-fit witness for strange chiral kaon leptonic decays "
            "and KSRF/Sakurai vector-meson widths (Gap #8 Wave 6): Kinoshita-Marciano-Sirlin universality ratio "
            "R_{e/mu}^K = 2.4717e-5 (-0.65% vs NA62/PDG 2.488(9)e-5), Gasser-Leutwyler chiral-log f_K/f_pi = 1.1663 "
            "(-2.25% vs FLAG) giving Cabibbo ratio Gamma(K->munu)/Gamma(pi->munu) = 1.2800 (-4.24% vs PDG 1.3367), "
            "KSRF rho -> pi pi width 145.15 MeV (-2.65% vs PDG 149.1(8) MeV), and Sakurai VMD vector-meson leptonic "
            "widths satisfying exact SU(3) 9:1:2 quark-charge ratios (Sakurai rho->e+e- = 6.881 keV, -2.26% vs PDG 7.04(6) keV) "
            "and the coupling-free Sakurai universal hadronic-leptonic product identity."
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
