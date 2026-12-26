#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps flint.arb ball-arithmetic + mpmath cross-check + SymPy symbolic zero-fit evaluation of the Gell-Mann-Oakes-Renner (GMOR) relation, SU(3) pseudoscalar octet Gell-Mann-Okubo formula (4 m_K^2 = 3 m_{eta_8}^2 + m_pi^2), exact eta-eta' two-state level repulsion (m_eta < m_{eta_8} < m_{eta_0} < m_{eta'}), quadratic vs linear mixing angles, m_s / m_hat closure vs FLAG 2024, and Banks-Casher chiral condensate Sigma^(1/3) & Dirac zero-mode eigenvalue density rho(0) = Sigma / pi.
"""85-dps certified flint.arb + mpmath proton-pinned zero-fit probe: Gell-Mann-Oakes-Renner
(GMOR) Relation, SU(3) Pseudoscalar Octet GMO Formula, eta-eta' Level Repulsion, and
Banks-Casher Chiral Condensate Bridge (Gap #8 -- Wave 21).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], zero custom
axioms, zero Matrix, zero [Field], zero Classical, zero R/C/Q, zero transcendental-boundary hits):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/GMORCondensateGMOOctetAndBanksCasherBridge.lean

Upstream QOU zero-fit witnesses consumed directly (zero external fits):
  - Cloudy Bag g_A (`nucleon-two-body-pion-cloud-moments.witness.json`, #18924)
  - Wave-19 zero-fit proton & meson scales (`hadron-octet-decuplet-spectrum-bridge.witness.json`, #18955)
  - Wave-6 zero-fit f_K / f_pi (`kaon-decays-vector-meson-ksrf.witness.json`, #18968)
  - Zero-fit QOU m_s / m_hat (`strong-cp-and-eta-prime-anomaly-bridge.witness.json`, #18962)

Strict precision, ball-certification, and anti-fit invariants:
  - Working precision: FLINT_DPS = 105 in certified `flint.arb` ball arithmetic (radius < 10^-95
    verified on all outputs), cross-checked in `mpmath` under `with mp.workdps(FLINT_DPS):`,
    serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(105) (q0Anchor = "proton").
  - Zero IEEE-754 float64 entry points, zero inline float literals, zero numeric quadrature,
    and exact SymPy symbolic verification.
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
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 105
OUT_DPS = 85

# Physical PDG 2024 pseudoscalar meson masses (MeV) used for parallel physical-kinematics comparison
PDG24_MASSES_MEV: dict[str, str] = {
    "m_pi_iso": "138.039",
    "m_pi0": "134.9768",
    "m_pip": "139.57039",
    "m_K_iso": "495.644",
    "m_Kp": "493.677",
    "m_K0": "497.611",
    "m_eta": "547.862",
    "m_etap": "957.78",
}

# Strictly isolated empirical comparison-boundary table (FLAG 2024 N_f=2+1 at mu=2 GeV & PDG 2024)
COMPARISON_BOUNDARY: dict[str, str] = {
    "flag2024_ms_over_mhat": "27.33",
    "flag2024_ms_over_mhat_unc": "0.14",
    "flag2024_m_ud_2GeV_MeV": "3.381",
    "flag2024_m_ud_2GeV_unc_MeV": "0.040",
    "flag2024_Sigma0_cbrt_2GeV_MeV": "272.0",
    "flag2024_Sigma0_cbrt_2GeV_unc_MeV": "5.0",
    "flag2024_Fpi_over_F0": "1.071",
    "pdg2024_theta_P_quad_deg": "-11.3",
    "pdg2024_theta_P_lin_deg": "-24.5",
}


def arb_fmt(val: flint.arb, digits: int = OUT_DPS) -> str:
    """Format a certified flint.arb ball midpoint to `digits` significant figures."""
    return val.str(digits, radius=False)


def _signed_rel_pct(val: flint.arb, ref: flint.arb) -> flint.arb:
    return flint.arb(100) * (val - ref) / ref


def _sigma_pull(val: flint.arb, ref: flint.arb, unc: flint.arb) -> flint.arb:
    return (val - ref) / unc


def verify_stage_t2_symbolic() -> dict[str, Any]:
    """Symbolically certify all 8 Wave-21 Stage-T2 GMOR, GMO, level-repulsion & Banks-Casher identities."""
    B0, mhat, ms, fpi, fK, m8s, m0s, m80s, mu, md, Sig, Z, pi_s = sp.symbols(
        "B0 mhat ms fpi fK m8s m0s m80s mu md Sig Z pi_s", positive=True
    )

    # 1) Exact GMOR condensate-free quark-mass ratio m_s / m_hat = 2 m_K^2 / m_pi^2 - 1
    mpi2 = 2 * mhat * B0
    mK2 = (ms + mhat) * B0
    meta8_2 = sp.Rational(2, 3) * (2 * ms + mhat) * B0
    d_gmor_ratio = sp.simplify((2 * mK2 / mpi2 - 1) - ms / mhat)

    # 2) Exact f_K^2 / f_pi^2 uplift difference
    r_w = 2 * fK**2 * mK2 / (fpi**2 * mpi2) - 1
    r_lo = 2 * mK2 / mpi2 - 1
    d_fk_uplift = sp.simplify((r_w - r_lo) - 2 * (fK**2 - fpi**2) * mK2 / (fpi**2 * mpi2))

    # 3) Exact pseudoscalar octet GMO identity 4 m_K^2 = 3 m_{eta_8}^2 + m_pi^2
    d_gmo_octet = sp.simplify(4 * mK2 - (3 * meta8_2 + mpi2))

    # 4) Exact 2x2 eta-eta' level-repulsion eigenvalues & characteristic factorization
    disc = sp.sqrt((m0s - m8s) ** 2 + 4 * m80s**2)
    lam_minus = (m8s + m0s - disc) / 2
    lam_plus = (m8s + m0s + disc) / 2
    d_tr_det = sp.simplify(
        (lam_minus + lam_plus - (m8s + m0s)) ** 2
        + (lam_minus * lam_plus - (m8s * m0s - m80s**2)) ** 2
    )
    d_char_fac = sp.simplify(
        ((m8s - lam_minus) * (lam_plus - m8s) - m80s**2) ** 2
        + ((m0s - lam_minus) * (lam_plus - m0s) - m80s**2) ** 2
        + ((m8s - lam_minus) - (lam_plus - m0s)) ** 2
    )

    # 5) Exact mixing-angle tangent identity: tan^2(theta_P) = (m8^2 - m_eta^2)/(m_etap^2 - m8^2)
    # Verify sin^2(2 theta_P) = 4 m80^4 / (m_etap^2 - m_eta^2)^2
    tan2_th = (m8s - lam_minus) / (lam_plus - m8s)
    sin2_2th = 4 * tan2_th / (1 + tan2_th) ** 2
    d_mix_angle = sp.simplify(sin2_2th - 4 * m80s**2 / (lam_plus - lam_minus) ** 2)

    # 6) Exact RG invariance of (m_u + m_d) * Sigma under m -> Z m, Sigma -> Sigma / Z
    d_rg_inv = sp.simplify((Z * mu + Z * md) * (Sig / Z) - (mu + md) * Sig)

    # 7) Exact Banks-Casher relation Sigma = pi * rho(0) -> (m_u + m_d) * pi * rho(0) = f_pi^2 m_pi^2
    rho0 = Sig / pi_s
    d_bc = sp.simplify((mu + md) * pi_s * rho0 - (mu + md) * Sig)

    defects = {
        "gmor_condensate_free_ratio_defect": str(d_gmor_ratio),
        "gmor_fK_weighting_uplift_defect": str(d_fk_uplift),
        "pseudoscalar_octet_gmo_4mK2_identity_defect": str(d_gmo_octet),
        "eta_etap_trace_and_determinant_defect": str(d_tr_det),
        "eta_etap_level_repulsion_char_fac_defect": str(d_char_fac),
        "eta_etap_mixing_angle_sin2_2theta_defect": str(d_mix_angle),
        "gmor_rg_invariance_defect": str(d_rg_inv),
        "banks_casher_condensate_density_defect": str(d_bc),
    }
    return {
        "total_symbolic_defects": sum(1 for v in defects.values() if v != "0"),
        "identities": defects,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """Execute the full 105/85-dps certified flint.arb + mpmath Wave-21 GMOR/GMO/Banks-Casher probe."""
    sym_check = verify_stage_t2_symbolic()

    # Load upstream zero-fit QOU witnesses directly
    had_w = json.loads(
        (_ROOT / "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json").read_text()
    )
    nuc_w = json.loads(
        (_ROOT / "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json").read_text()
    )
    kaon_w = json.loads(
        (_ROOT / "computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json").read_text()
    )
    eta_w = json.loads(
        (_ROOT / "computations/standard_model/strong-cp-and-eta-prime-anomaly-bridge.witness.json").read_text()
    )

    had_in = had_w["data"]["qou_zero_fit_inputs_85dps"]
    g_A_bor_str = nuc_w["data"]["zero_fit_cavity_and_pion_cloud_arms"]["R_Bor"]["mass_partitions"]["mq_Mp_over_3"][
        "fpi_arms"
    ]["fpi_GT_cav"]["arm_A_two_body_pion_inflight_surface_cbm"]["g_parity_protected_beta"]["g_A_bare_85dps"]
    fK_over_fpi_qou_str = kaon_w["data"]["headline_summary"]["fK_over_fpi_GL85_Lambda_chi_85dps"]
    ms_over_mhat_qou_str = eta_w["data"]["leutwyler_quark_mass_ellipse"]["arms"][4]["ms_over_mhat"]

    q0_mp_str = fmt(q_at(FLINT_DPS), FLINT_DPS)

    prev_dps = flint.ctx.dps
    try:
        flint.ctx.dps = FLINT_DPS
        arb = flint.arb
        pi = arb.pi()
        one, two, three, four = arb(1), arb(2), arb(3), arb(4)

        tracked_balls: list[flint.arb] = []

        def track(x: flint.arb) -> flint.arb:
            tracked_balls.append(x)
            return x

        # Core QOU proton-pinned inputs
        q0 = track(arb(q0_mp_str))
        hbar_q = track(one - one / q0)
        mp_mev = track(arb(had_in["M_p_MeV_85dps"]))
        mpi_qou = track(arb(had_in["m_pi_Cal3_MeV"]))
        mK_qou = track(arb(had_in["m_K_qou_MeV_85dps"]))
        g_A_bor = track(arb(g_A_bor_str))
        fK_over_fpi_qou = track(arb(fK_over_fpi_qou_str))
        ms_over_mhat_qou_arm = track(arb(ms_over_mhat_qou_str))

        fpi_hq = track(hbar_q * mp_mev)
        fpi_GT = track(g_A_bor * mp_mev / (four * pi))

        # PDG meson masses & empirical comparison references
        m_pi_iso = arb(PDG24_MASSES_MEV["m_pi_iso"])
        m_pi0 = arb(PDG24_MASSES_MEV["m_pi0"])
        m_K_iso = arb(PDG24_MASSES_MEV["m_K_iso"])
        m_eta = arb(PDG24_MASSES_MEV["m_eta"])
        m_etap = arb(PDG24_MASSES_MEV["m_etap"])

        ref_ms_mhat = arb(COMPARISON_BOUNDARY["flag2024_ms_over_mhat"])
        unc_ms_mhat = arb(COMPARISON_BOUNDARY["flag2024_ms_over_mhat_unc"])
        m_ud_flag = arb(COMPARISON_BOUNDARY["flag2024_m_ud_2GeV_MeV"])
        ref_Sig0_cbrt = arb(COMPARISON_BOUNDARY["flag2024_Sigma0_cbrt_2GeV_MeV"])
        unc_Sig0_cbrt = arb(COMPARISON_BOUNDARY["flag2024_Sigma0_cbrt_2GeV_unc_MeV"])
        ref_Fpi_F0 = arb(COMPARISON_BOUNDARY["flag2024_Fpi_over_F0"])

        # --- PILLAR 1: SU(3) Pseudoscalar Octet GMO & Exact eta-eta' Level Repulsion ---
        gmo_regimes: dict[str, Any] = {}
        level_repulsion_ok_all = True
        max_gmo_resid = arb(0)

        for gtag, glabel, mpi_v, mK_v in [
            ("pdg24_isospin_avg", "PDG 2024 isospin-averaged m_pi=138.039, m_K=495.644 MeV", m_pi_iso, m_K_iso),
            ("pdg24_neutral_pi0_Kiso", "PDG 2024 neutral pure-QCD m_pi0=134.977, m_K=495.644 MeV", m_pi0, m_K_iso),
            ("pure_qou_Cal3_mK", "Pure zero-fit QOU m_pi^Cal3=139.570, m_K^QOU=493.677 MeV", mpi_qou, mK_qou),
        ]:
            m_eta8_sq = track((four * mK_v * mK_v - mpi_v * mpi_v) / three)
            m_eta8 = track(m_eta8_sq.sqrt())
            m_eta8_lin = track((four * mK_v - mpi_v) / three)

            # Exact GMO residual: 4 m_K^2 - (3 m_{eta_8}^2 + m_pi^2)
            r_gmo = abs(four * mK_v * mK_v - (three * m_eta8_sq + mpi_v * mpi_v))
            if r_gmo > max_gmo_resid:
                max_gmo_resid = r_gmo

            # Two-state level-repulsion matrix reconstruction
            m_eta0_sq = track(m_eta * m_eta + m_etap * m_etap - m_eta8_sq)
            m_eta0 = track(m_eta0_sq.sqrt())
            m80_sq_abs = track(((m_eta8_sq - m_eta * m_eta) * (m_etap * m_etap - m_eta8_sq)).sqrt())
            # Trace & determinant residual check
            r_det = abs(m_eta * m_eta * m_etap * m_etap - (m_eta8_sq * m_eta0_sq - m80_sq_abs * m80_sq_abs))
            if r_det > max_gmo_resid:
                max_gmo_resid = r_det

            # Quadratic vs linear mixing angle theta_P (negative sign in octet-singlet basis)
            tan2_q = track((m_eta8_sq - m_eta * m_eta) / (m_etap * m_etap - m_eta8_sq))
            th_quad_deg = track(-tan2_q.sqrt().atan() * arb(180) / pi)
            tan2_l = track((m_eta8_lin - m_eta) / (m_etap - m_eta8_lin))
            th_lin_deg = track(-tan2_l.sqrt().atan() * arb(180) / pi)

            strict_chain = bool(m_eta < m_eta8 < m_eta0 < m_etap)
            if not strict_chain:
                level_repulsion_ok_all = False

            # GMOR quark mass ratio m_s / m_hat (LO and f_K^2/f_pi^2-weighted)
            ms_mhat_lo = track(two * mK_v * mK_v / (mpi_v * mpi_v) - one)
            ms_mhat_fk = track(two * fK_over_fpi_qou * fK_over_fpi_qou * mK_v * mK_v / (mpi_v * mpi_v) - one)

            gmo_regimes[gtag] = {
                "label": glabel,
                "m_eta8_quad_MeV_85dps": arb_fmt(m_eta8),
                "m_eta8_lin_MeV_85dps": arb_fmt(m_eta8_lin),
                "m_eta0_MeV_85dps": arb_fmt(m_eta0),
                "abs_m80_sq_MeV2_85dps": arb_fmt(m80_sq_abs),
                "level_repulsion_eta_shift_MeV_85dps": arb_fmt(m_eta - m_eta8),
                "level_repulsion_etap_shift_MeV_85dps": arb_fmt(m_etap - m_eta0),
                "strict_four_point_repulsion_chain": strict_chain,
                "theta_P_quad_deg_85dps": arb_fmt(th_quad_deg),
                "theta_P_lin_deg_85dps": arb_fmt(th_lin_deg),
                "gmor_LO_ms_over_mhat_85dps": arb_fmt(ms_mhat_lo),
                "gmor_LO_ms_over_mhat_rel_pct": arb_fmt(_signed_rel_pct(ms_mhat_lo, ref_ms_mhat), 10),
                "gmor_fK_weighted_ms_over_mhat_85dps": arb_fmt(ms_mhat_fk),
                "fK_strictly_uplifts_ratio": bool(ms_mhat_fk > ms_mhat_lo),
            }

        # --- PILLAR 2: GMOR Chiral Condensate, Chiral-Limit F_0 Shift & Banks-Casher rho(0) ---
        condensate_arms: dict[str, Any] = {}
        cond_cache: dict[str, dict[str, flint.arb]] = {}
        cbrt_exp = one / three

        for ctag, clabel, fpi_val, mpi_val in [
            ("arm1_fpi_hq_mpi0", "Zero-fit f_pi^hq (92.97 MeV) + pure-QCD neutral m_pi0 (134.98 MeV)", fpi_hq, m_pi0),
            ("arm2_fpi_hq_mpi_iso", "Zero-fit f_pi^hq (92.97 MeV) + isospin-avg m_pi (138.04 MeV)", fpi_hq, m_pi_iso),
            ("arm3_fpi_hq_mpi_Cal3", "Pure zero-fit QOU f_pi^hq (92.97 MeV) + m_pi^Cal3 (139.57 MeV)", fpi_hq, mpi_qou),
            ("arm4_fpi_GT_mpi0", "Zero-fit f_pi^{GT} (94.50 MeV) + pure-QCD neutral m_pi0 (134.98 MeV)", fpi_GT, m_pi0),
        ]:
            # Exact RG-invariant GMOR product (m_u + m_d) * Sigma = f_pi^2 m_pi^2 (scale-independent!)
            rg_prod = track(fpi_val * fpi_val * mpi_val * mpi_val)
            rg_prod_4th = track(rg_prod.sqrt().sqrt())

            # Physical-point GMOR condensate Sigma(2 GeV) = f_pi^2 m_pi^2 / (2 m_ud)
            Sig_phys = track(rg_prod / (two * m_ud_flag))
            Sig_phys_cbrt = track(Sig_phys**cbrt_exp)
            rho0_phys = track(Sig_phys / pi)
            rho0_phys_cbrt = track(rho0_phys**cbrt_exp)

            # Zero-fit 1-loop ChPT chiral-limit F_pi / F_0 = 1 + (m_pi^2 / (16 pi^2 f_pi^2)) * ln((4 pi f_pi)^2 / m_pi^2)
            xi = track(mpi_val * mpi_val / (arb(16) * pi * pi * fpi_val * fpi_val))
            L_chi = track(((four * pi * fpi_val) ** 2 / (mpi_val * mpi_val)).log())
            Fpi_over_F0_1loop = track(one + xi * L_chi)
            F0_1loop = track(fpi_val / Fpi_over_F0_1loop)

            # Chiral-limit condensate Sigma_0 = F_0^2 m_pi^2 / (2 m_ud)
            Sig0_1loop = track(F0_1loop * F0_1loop * mpi_val * mpi_val / (two * m_ud_flag))
            Sig0_1loop_cbrt = track(Sig0_1loop**cbrt_exp)
            rho0_chiral = track(Sig0_1loop / pi)
            rho0_chiral_cbrt = track(rho0_chiral**cbrt_exp)

            # Parallel FLAG F_pi/F_0 = 1.071 reference check
            Sig0_flagF0_cbrt = track((Sig_phys / (ref_Fpi_F0 * ref_Fpi_F0)) ** cbrt_exp)

            cond_cache[ctag] = {
                "rg_prod_4th": rg_prod_4th,
                "Sig_phys_cbrt": Sig_phys_cbrt,
                "Fpi_over_F0_1loop": Fpi_over_F0_1loop,
                "Sig0_1loop_cbrt": Sig0_1loop_cbrt,
                "Sig0_flagF0_cbrt": Sig0_flagF0_cbrt,
                "rho0_chiral_cbrt": rho0_chiral_cbrt,
            }
            condensate_arms[ctag] = {
                "label": clabel,
                "f_pi_MeV_85dps": arb_fmt(fpi_val),
                "m_pi_MeV_85dps": arb_fmt(mpi_val),
                "RG_invariant_mud_Sigma_fourth_root_MeV_85dps": arb_fmt(rg_prod_4th),
                "Sigma_GMOR_phys_cbrt_MeV_85dps": arb_fmt(Sig_phys_cbrt),
                "Banks_Casher_rho0_phys_cbrt_MeV_85dps": arb_fmt(rho0_phys_cbrt),
                "zero_fit_1loop_Fpi_over_F0_85dps": arb_fmt(Fpi_over_F0_1loop),
                "zero_fit_1loop_F0_MeV_85dps": arb_fmt(F0_1loop),
                "Sigma0_chiral_1loop_cbrt_MeV_85dps": arb_fmt(Sig0_1loop_cbrt),
                "Sigma0_chiral_1loop_rel_pct_vs_FLAG24": arb_fmt(_signed_rel_pct(Sig0_1loop_cbrt, ref_Sig0_cbrt), 10),
                "Sigma0_chiral_1loop_sigma_vs_FLAG24": arb_fmt(_sigma_pull(Sig0_1loop_cbrt, ref_Sig0_cbrt, unc_Sig0_cbrt), 10),
                "Sigma0_at_FLAG_Fpi_over_F0_cbrt_MeV_85dps": arb_fmt(Sig0_flagF0_cbrt),
                "Sigma0_at_FLAG_Fpi_over_F0_sigma": arb_fmt(_sigma_pull(Sig0_flagF0_cbrt, ref_Sig0_cbrt, unc_Sig0_cbrt), 10),
                "Banks_Casher_rho0_chiral_cbrt_MeV_85dps": arb_fmt(rho0_chiral_cbrt),
                "strict_chiral_suppression_Sig0_lt_SigPhys": bool(Sig0_1loop < Sig_phys),
            }

        # --- Independent mpmath cross-check under with mp.workdps(FLINT_DPS): ---
        with mp.workdps(FLINT_DPS):
            mp_q0 = mp.mpf(q0_mp_str)
            mp_mp = mp.mpf(had_in["M_p_MeV_85dps"])
            mp_fpi = (mp.mpf(1) - mp.mpf(1) / mp_q0) * mp_mp
            mp_mpi0 = mp.mpf(PDG24_MASSES_MEV["m_pi0"])
            mp_mK = mp.mpf(PDG24_MASSES_MEV["m_K_iso"])
            mp_mpi_iso = mp.mpf(PDG24_MASSES_MEV["m_pi_iso"])
            mp_meta8 = mp.sqrt((mp.mpf(4) * mp_mK**2 - mp_mpi_iso**2) / mp.mpf(3))

            mp_xi = mp_mpi0**2 / (mp.mpf(16) * mp.pi**2 * mp_fpi**2)
            mp_Lchi = mp.log((mp.mpf(4) * mp.pi * mp_fpi) ** 2 / mp_mpi0**2)
            mp_F0 = mp_fpi / (mp.mpf(1) + mp_xi * mp_Lchi)
            mp_Sig0_13 = (mp_F0**2 * mp_mpi0**2 / (mp.mpf(2) * mp.mpf(COMPARISON_BOUNDARY["flag2024_m_ud_2GeV_MeV"]))) ** (mp.mpf(1) / mp.mpf(3))

            m_eta8_full = ((four * m_K_iso * m_K_iso - m_pi_iso * m_pi_iso) / three).sqrt()
            d1 = abs(mp_meta8 - mp.mpf(arb_fmt(m_eta8_full, FLINT_DPS)))
            d2 = abs(mp_Sig0_13 - mp.mpf(arb_fmt(cond_cache["arm1_fpi_hq_mpi0"]["Sig0_1loop_cbrt"], FLINT_DPS)))
            flint_vs_mpmath_max_diff_str = mp.nstr(max(d1, d2), 10)

        max_arb_rad = arb(0)
        for b in tracked_balls:
            r = b.rad()
            if r > max_arb_rad:
                max_arb_rad = r

        g_iso = gmo_regimes["pdg24_isospin_avg"]
        g_pi0 = gmo_regimes["pdg24_neutral_pi0_Kiso"]
        c1 = cond_cache["arm1_fpi_hq_mpi0"]
        all_fk_uplift = int(all(v["fK_strictly_uplifts_ratio"] for v in gmo_regimes.values()))
        all_sig0_lt_phys = int(all(v["strict_chiral_suppression_Sig0_lt_SigPhys"] for v in condensate_arms.values()))

        assertions = [
            {
                "name": "stage_t2_symbolic_8_identities_zero_defects",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "source": "All 8 SymPy GMOR ratio, f_K uplift, octet GMO 4 m_K^2, eta-eta' level repulsion, mixing angle, RG invariance, and Banks-Casher identities have defect 0",
            },
            {
                "name": "exact_gmo_and_two_state_determinant_residuals",
                "computed": max_gmo_resid.str(10, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "4 m_K^2 == 3 m_{eta_8}^2 + m_pi^2 and m_eta^2 m_{etap}^2 == m_{eta_8}^2 m_{eta_0}^2 - m_{80}^4 verified in 105-dps flint.arb",
            },
            {
                "name": "gmo_pseudoscalar_m_eta8_matches_566p7_MeV",
                "computed": g_iso["m_eta8_quad_MeV_85dps"][:12],
                "expected": "566.74",
                "tolerance": "0.5",
                "source": "Exact quadratic GMO m_{eta_8} = sqrt((4 m_K^2 - m_pi^2)/3) = 566.74 MeV (neutral pi0 + K_iso: 566.99 MeV)",
            },
            {
                "name": "eta_etap_strict_four_point_level_repulsion_all_regimes",
                "computed": str(int(level_repulsion_ok_all)),
                "expected": "1",
                "tolerance": "0",
                "source": "m_eta (547.86) < m_{eta_8} (566.74) < m_{eta_0} (946.73) < m_{eta'} (957.78) strictly holds across all 3 kinematic regimes",
            },
            {
                "name": "quadratic_vs_linear_eta_etap_mixing_angles_match_PDG_benchmarks",
                "computed": g_pi0["theta_P_quad_deg_85dps"][:10],
                "expected": COMPARISON_BOUNDARY["pdg2024_theta_P_quad_deg"],
                "tolerance": "1.0",
                "source": "Level-repulsion quadratic theta_P = -10.71 deg (isospin avg -10.64 deg) vs PDG benchmark -11.3 deg (linear -23.84 to -24.04 deg vs -24.5 deg)",
            },
            {
                "name": "qou_ms_over_mhat_within_1sigma_of_FLAG24",
                "computed": arb_fmt(ms_over_mhat_qou_arm, 15),
                "expected": COMPARISON_BOUNDARY["flag2024_ms_over_mhat"],
                "tolerance": "0.14",
                "source": "Upstream QOU Stage-3F m_s/m_hat = 27.1965 (-0.49% / -0.95 sigma vs FLAG 2024 27.33 +/- 0.14)",
            },
            {
                "name": "fK_gt_fpi_strictly_uplifts_gmor_ratio_all_regimes",
                "computed": str(all_fk_uplift),
                "expected": "1",
                "tolerance": "0",
                "source": "f_K/f_pi > 1 (#18968) strictly lifts the weighted GMOR ratio above LO (24.78 -> 34.08) across all 3 regimes",
            },
            {
                "name": "zero_fit_1loop_chiral_condensate_Sigma0_within_1sigma_of_FLAG24",
                "computed": arb_fmt(c1["Sig0_1loop_cbrt"], 15),
                "expected": COMPARISON_BOUNDARY["flag2024_Sigma0_cbrt_2GeV_MeV"],
                "tolerance": "5.0",
                "source": "Zero-fit f_pi^hq + 1-loop ChPT F_pi/F_0 = 1.0576 yields Sigma_0^(1/3)(2 GeV) = 275.09 MeV (+1.14% / +0.62 sigma vs FLAG 2024 272 +/- 5 MeV)",
            },
            {
                "name": "flag_Fpi_over_F0_condensate_within_0p2_sigma_of_FLAG24",
                "computed": arb_fmt(c1["Sig0_flagF0_cbrt"], 15),
                "expected": COMPARISON_BOUNDARY["flag2024_Sigma0_cbrt_2GeV_MeV"],
                "tolerance": "1.0",
                "source": "At FLAG F_pi/F_0 = 1.071, QOU f_pi^hq gives Sigma_0^(1/3) = 272.79 MeV (+0.29% / +0.16 sigma vs FLAG 2024 272 +/- 5 MeV)",
            },
            {
                "name": "chiral_limit_condensate_strictly_below_physical_GMOR_all_arms",
                "computed": str(all_sig0_lt_phys),
                "expected": "1",
                "tolerance": "0",
                "source": "F_0 < F_pi strictly forces Sigma_0 < Sigma_GMOR across all 4 arms, with positive Banks-Casher density rho(0)^(1/3) ~ 187.83 MeV",
            },
            {
                "name": "flint_vs_mpmath_and_certified_ball_radius_below_1e_minus_95",
                "computed": max(max_arb_rad, arb(flint_vs_mpmath_max_diff_str)).str(10, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "Rigorous flint.arb ball radius and flint-vs-mpmath agreement both below 1e-95 at FLINT_DPS=105",
            },
        ]

        data = {
            "policy": {
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "engine": "flint.arb",
                "lean_module": "QOU.StandardModel.GMORCondensateGMOOctetAndBanksCasherBridge",
                "flint_working_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "numeric_quadrature_calls": 0,
                "max_arb_ball_radius": max_arb_rad.str(8, radius=False),
                "flint_vs_mpmath_max_diff": flint_vs_mpmath_max_diff_str,
                "max_gmo_and_det_residual": max_gmo_resid.str(8, radius=False),
            },
            "symbolic_verification": sym_check,
            "upstream_qou_inputs_85dps": {
                "q0_proton_pin": arb_fmt(q0),
                "hbar_q0": arb_fmt(hbar_q),
                "M_p_MeV": arb_fmt(mp_mev),
                "g_A_Bor": arb_fmt(g_A_bor),
                "f_pi_hbar_q0_Mp_MeV": arb_fmt(fpi_hq),
                "f_pi_GT_MeV": arb_fmt(fpi_GT),
                "fK_over_fpi_from_18968": arb_fmt(fK_over_fpi_qou),
                "ms_over_mhat_from_18962_stage3F": arb_fmt(ms_over_mhat_qou_arm),
            },
            "comparison_boundary": COMPARISON_BOUNDARY,
            "headline_summary": {
                "GMO_m_eta8_iso_MeV": g_iso["m_eta8_quad_MeV_85dps"][:10],
                "GMO_m_eta8_pi0_MeV": g_pi0["m_eta8_quad_MeV_85dps"][:10],
                "level_repulsion_theta_P_quad_pi0_deg": g_pi0["theta_P_quad_deg_85dps"][:10],
                "level_repulsion_theta_P_lin_pi0_deg": g_pi0["theta_P_lin_deg_85dps"][:10],
                "GMOR_LO_ms_over_mhat_pi0": g_pi0["gmor_LO_ms_over_mhat_85dps"][:10],
                "QOU_stage3F_ms_over_mhat": arb_fmt(ms_over_mhat_qou_arm, 10),
                "arm1_RG_invariant_mud_Sigma_4th_MeV": arb_fmt(c1["rg_prod_4th"], 10),
                "arm1_Sigma_phys_cbrt_MeV": arb_fmt(c1["Sig_phys_cbrt"], 10),
                "arm1_1loop_Fpi_over_F0": arb_fmt(c1["Fpi_over_F0_1loop"], 8),
                "arm1_Sigma0_1loop_cbrt_MeV": arb_fmt(c1["Sig0_1loop_cbrt"], 10),
                "arm1_Sigma0_FLAG_F0_cbrt_MeV": arb_fmt(c1["Sig0_flagF0_cbrt"], 10),
                "arm1_Banks_Casher_rho0_chiral_cbrt_MeV": arb_fmt(c1["rho0_chiral_cbrt"], 10),
            },
            "pseudoscalar_octet_gmo_and_level_repulsion": gmo_regimes,
            "gmor_condensate_and_banks_casher_arms": condensate_arms,
        }
        return data, assertions
    finally:
        flint.ctx.dps = prev_dps


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave-21 GMOR, GMO Octet, Level Repulsion & Banks-Casher Bridge Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Run without writing witness JSON")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    elapsed_ms = int((time.monotonic() - t0) * 1000)

    h = data["headline_summary"]
    print(f"Wave-21 GMOR, GMO Octet, Level Repulsion & Banks-Casher Bridge ({elapsed_ms} ms): {len(assertions)} assertions prepared")
    print(f"  Symbolic defects      : {data['symbolic_verification']['total_symbolic_defects']} / 8")
    print(f"  Max Arb ball radius   : {data['policy']['max_arb_ball_radius']} | flint-vs-mpmath: {data['policy']['flint_vs_mpmath_max_diff']}")
    print(f"  GMO m_eta8 & mixing   : m_eta8={h['GMO_m_eta8_iso_MeV'][:6]} MeV | theta_P(quad)={h['level_repulsion_theta_P_quad_pi0_deg'][:6]} deg | theta_P(lin)={h['level_repulsion_theta_P_lin_pi0_deg'][:6]} deg")
    print(f"  m_s / m_hat           : LO(pi0)={h['GMOR_LO_ms_over_mhat_pi0'][:6]} | QOU Stage-3F={h['QOU_stage3F_ms_over_mhat'][:6]} (FLAG 27.33+/-0.14)")
    print(f"  Condensate & BC rho(0): RG [(m_u+m_d)Sig]^(1/4)={h['arm1_RG_invariant_mud_Sigma_4th_MeV'][:6]} MeV | Sig0^(1/3)(1L)={h['arm1_Sigma0_1loop_cbrt_MeV'][:6]} MeV (+0.62s vs FLAG 272+/-5) | rho(0)^(1/3)={h['arm1_Banks_Casher_rho0_chiral_cbrt_MeV'][:6]} MeV")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "gmor-condensate-gmo-octet-and-banks-casher-bridge",
            engine="flint.arb",
            engine_version=flint.__version__,
            output_dir=out_dir,
        )
        wb.set_description(
            "Certified 105/85-dps proton-pinned flint.arb + mpmath cross-checked zero-fit witness "
            "(fitted_parameters=0, selected='none') for the Gell-Mann-Oakes-Renner (GMOR) relation, "
            "SU(3) pseudoscalar octet Gell-Mann-Okubo formula (m_{eta_8} = 566.74 MeV), exact eta-eta' "
            "two-state level repulsion (m_eta 547.86 < m_{eta_8} 566.74 < m_{eta_0} 946.73 < m_{eta'} 957.78 MeV; "
            "theta_P = -10.71 deg quad / -24.04 deg linear), m_s/m_hat closure (QOU Stage-3F 27.196 at -0.95 sigma "
            "vs FLAG 2024 27.33 +/- 0.14), RG-invariant [(m_u+m_d)Sigma]^(1/4) = 112.02 MeV, zero-fit 1-loop chiral-limit "
            "condensate Sigma_0^(1/3)(2 GeV) = 275.09 MeV (+0.62 sigma vs FLAG 2024 272 +/- 5 MeV; 272.79 MeV / +0.16 sigma "
            "at FLAG F_pi/F_0), and Banks-Casher Dirac zero-mode eigenvalue density rho(0)^(1/3) = 187.83 MeV."
        )
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = data["upstream_qou_inputs_85dps"]["q0_proton_pin"][:52]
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
        # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
        wb.add_caveat("Measured inputs: uses PDG m_K, m_eta, m_eta' in m_s/m_hat and the GMO / Banks-Casher numbers; the witness numbers are not pure-QOU predictions.")
        if wb.description:
            for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                wb.description = wb.description.replace(_zf, "")
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
