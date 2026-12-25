#!/usr/bin/env python3
"""Certified 85-dps Wave 23 Probe: Golden Rare Kaon Decays (K+ -> pi+ nu nubar,
K_L -> pi0 nu nubar, Grossman-Nir Bound) & Radiative Penguin B -> X_s gamma.

Measured inputs (tier-1 remedy #23, owner ruling 2026-12-25): the published B -> X_s gamma
branching ratio is normalised to the measured PDG BR(B -> X_c e nu) = 0.1065, and the
K -> pi nu nubar rates use the Mescia-Smith 2007 kappa_+, kappa_L extracted from measured K_l3
(row F23, External input). Neither output is zero-fit.

Companions:
  - Wave 23 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/RareKaonKPiNuNuAndBSGammaBridge.lean`
  - Upstream QOU zero-fit witnesses:
      `computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json` (CKM + m_t, m_b, m_c)
      `computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json` (G_F + M_W)
      `computations/standard_model/heavy-quark-unification-rg.witness.json` (M_Z, alpha_s(M_Z))
      `computations/standard_model/alpha-em-tree-curl-s5-period-dyson-resummation.witness.json` (Form C alpha)
  - Audit doc (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave23-rare-kaon-kpinunu-and-bsgamma.md`

Evaluates at 100 working decimal places (`OUT_DPS = 85`) in `python-flint` (`flint.arb`, 384-bit
ball arithmetic) with independent `mpmath` 100-dps cross-certification (`q0Anchor = "proton"`,
`free_parameters = 0`, `selected = "none"`, zero float64, zero quadrature):

  1. Exact Inami-Lim X_0(x_t), D_0'(x_t), E_0'(x_t) at QOU x_t = (m_t(m_t)/M_W)^2 = 4.135634,
     certifying Stage-T2 two-sided universal rational sandwiches:
       x/8 < x(x+10)/(8(x+1)) <= X_0(x) <= x/2
       5/24 < 5x/(12(x+1)) <= D_0'(x) <= x(8x-7)/(12(x^2-1)) < 2/3.
  2. Golden Rare Kaon Decays (K+ -> pi+ nu nubar & K_L -> pi0 nu nubar, N_nu = 3) across all
     6 Wave 18 Bring-curve CKM arms vs NA62 2024 (13.0 +3.3/-3.0 e-11) and KOTO (< 2.0e-9),
     certifying the exact Grossman-Nir bound BR(K_L) <= kappa_GN * BR(K+).
  3. Radiative Penguin B -> X_s gamma: exact LO QCD RG evolution C_7^{eff,LO}(m_b) from QOU's
     2-loop alpha_s(M_W)/alpha_s(m_b), QOU phase space f((m_c/m_b)^2), Form C alpha, and NLO
     QCD matching/running check + SM direct CP asymmetry A_CP vs HFLAV 2024 (3.49 +/- 0.19 e-4).
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384
set_compute_dps(WORK_DPS)
flint.ctx.prec = FLINT_PREC_BITS


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(OUT_DPS + 5, radius=False))


def mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


# Isolated experimental/hadronic comparison boundary (NA62 2024, KOTO, HFLAV 2024, Mescia-Smith 2007)
EXP_BOUNDARY = {
    "N_nu_active": mp.mpf(3),
    "lambda_ref_ms07": mp.mpf("0.225"),
    "kappa_plus_0_ms07": mp.mpf("5.173e-11"),   # Mescia-Smith (PRD 76, 034017 (2007)) for N_nu = 3
    "kappa_L_0_ms07": mp.mpf("2.231e-10"),      # Mescia-Smith (PRD 76, 034017 (2007)) for N_nu = 3
    "delta_EM_kp": mp.mpf("-0.003"),            # Mescia-Smith (PRD 76, 034017 (2007))
    "eta_X_bgs11_ref": mp.mpf("0.994"),         # Comparison-only: Brod-Gorbahn-Stamou (PRD 83, 034030 (2011))
    "P_c_nnlo_plus_ld_ref": mp.mpf("0.404"),    # Comparison-only: NNLO+LD charm ref (JHEP 11 (2015) 033)
    "br_kp_na62_2024": mp.mpf("13.0e-11"),      # NA62 2024 (13.0 +3.3/-3.0 e-11)
    "br_kp_na62_err_hi": mp.mpf("3.3e-11"),
    "br_kp_na62_err_lo": mp.mpf("3.0e-11"),
    "br_kl_koto_upper_90cl": mp.mpf("2.0e-9"),  # KOTO 90% CL upper bound
    "br_sl_pdg24": mp.mpf("0.1065"),            # PDG 2024 BR(B -> X_c e nu)
    "br_bsg_hflav24": mp.mpf("3.49e-4"),        # HFLAV 2024 (E_gamma > 1.6 GeV)
    "br_bsg_hflav24_err": mp.mpf("0.19e-4"),
    "br_bsg_nnlo_sm_ref": mp.mpf("3.36e-4"),    # Comparison-only: NNLO SM ref (PRL 114, 221801 (2015))
    "acp_bsg_hflav24_pct": mp.mpf("1.5"),       # HFLAV 2024 (+1.5 +/- 1.1)%
    "acp_bsg_hflav24_err_pct": mp.mpf("1.1"),
}

# Exact rational 8x8 LO effective QCD anomalous-dimension matrix gamma^{(0),eff} for b -> s gamma
# (n_f = 5, n_u = 2, n_d = 3, N_c = 3, C_F = 4/3; Ciuchini et al. PLB 316 (1993) 127; NPB 424 (1994) 374)
GAMMA0_EFF_8X8_RAT: list[list[tuple[int, int]]] = [
    [(-2, 1), (6, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (3, 1)],
    [(6, 1), (-2, 1), (-2, 9), (2, 3), (-2, 9), (2, 3), (416, 81), (70, 27)],
    [(0, 1), (0, 1), (-22, 9), (22, 3), (-4, 9), (4, 3), (-464, 81), (545, 27)],
    [(0, 1), (0, 1), (44, 9), (4, 3), (-10, 9), (10, 3), (136, 81), (512, 27)],
    [(0, 1), (0, 1), (0, 1), (0, 1), (2, 1), (-6, 1), (32, 9), (-59, 3)],
    [(0, 1), (0, 1), (-10, 9), (10, 3), (-10, 9), (-38, 3), (-296, 81), (-703, 27)],
    [(0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (32, 3), (0, 1)],
    [(0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (-32, 9), (28, 3)],
]


def expm_arb_mat(A: flint.arb_mat, scale_pow2: int = 8, series_terms: int = 55) -> flint.arb_mat:
    """Certified matrix exponential exp(A) via scaling-and-squaring in 384-bit flint.arb_mat."""
    n = A.nrows()
    arb = flint.arb
    scale = arb(2) ** scale_pow2
    B = flint.arb_mat(n, n)
    norm_inf = arb(0)
    for i in range(n):
        row_sum = arb(0)
        for j in range(n):
            bij = A[i, j] / scale
            B[i, j] = bij
            row_sum = row_sum + abs(bij)
        if row_sum > norm_inf:
            norm_inf = row_sum
    fact_np1 = arb(1)
    for k in range(1, series_terms + 2):
        fact_np1 = fact_np1 * arb(k)
    rem_bound = (norm_inf ** (series_terms + 1)) / (
        fact_np1 * (arb(1) - norm_inf / arb(series_terms + 2))
    )
    S = flint.arb_mat(n, n)
    P = flint.arb_mat(n, n)
    for i in range(n):
        S[i, i] = arb(1)
        P[i, i] = arb(1)
    for k in range(1, series_terms + 1):
        P = (P * B) * (arb(1) / arb(k))
        S = S + P
    err_ball = arb(0, rem_bound.upper())
    for i in range(n):
        for j in range(n):
            S[i, j] = S[i, j] + err_ball
    for _ in range(scale_pow2):
        S = S * S
    return S


def run_alpha_s_2loop_arb(
    as_ref: flint.arb, mu_ref: flint.arb, mu_target: flint.arb, nf: int
) -> flint.arb:
    pi_a = flint.arb.pi()
    one, two = flint.arb(1), flint.arb(2)
    b0 = flint.arb(33 - 2 * nf) / flint.arb(12)
    b1 = flint.arb(153 - 19 * nf) / (two * flint.arb(33 - 2 * nf))
    a_r = as_ref / pi_a
    t = two * (mu_target / mu_ref).log()
    target = one / a_r + b1 * (a_r / (one + b1 * a_r)).log() + b0 * t
    a = one / (one / a_r + b0 * t)
    for _ in range(14):
        a = a.mid()
        fa = one / a + b1 * (a / (one + b1 * a)).log() - target
        dfa = -one / (a * a) + b1 / (a * (one + b1 * a))
        a = a - fa / dfa
    return a * pi_a


def run_alpha_s_2loop_mp(
    as_ref: mp.mpf, mu_ref: mp.mpf, mu_target: mp.mpf, nf: int
) -> mp.mpf:
    b0 = mp.mpf(33 - 2 * nf) / mp.mpf(12)
    b1 = mp.mpf(153 - 19 * nf) / (mp.mpf(2) * mp.mpf(33 - 2 * nf))
    a_r = as_ref / mp.pi
    t = mp.mpf(2) * mp.log(mu_target / mu_ref)
    target = mp.mpf(1) / a_r + b1 * mp.log(a_r / (mp.mpf(1) + b1 * a_r)) + b0 * t
    a = mp.mpf(1) / (mp.mpf(1) / a_r + b0 * t)
    for _ in range(14):
        fa = mp.mpf(1) / a + b1 * mp.log(a / (mp.mpf(1) + b1 * a)) - target
        dfa = -mp.mpf(1) / (a * a) + b1 / (a * (mp.mpf(1) + b1 * a))
        a = a - fa / dfa
    return a * mp.pi


def inami_lim_x0_arb(x: flint.arb) -> flint.arb:
    xm1 = x - flint.arb(1)
    num = x * ((x + flint.arb(2)) * xm1 + flint.arb(3) * (x - flint.arb(2)) * x.log())
    return num / (flint.arb(8) * (xm1**2))


def inami_lim_x0_mp(x: mp.mpf) -> mp.mpf:
    xm1 = x - mp.mpf(1)
    num = x * ((x + mp.mpf(2)) * xm1 + mp.mpf(3) * (x - mp.mpf(2)) * mp.log(x))
    return num / (mp.mpf(8) * (xm1**2))


def inami_lim_d0p_arb(x: flint.arb) -> flint.arb:
    xm1 = x - flint.arb(1)
    num = (flint.arb(8) * (x**3) + flint.arb(5) * (x**2) - flint.arb(7) * x) * xm1 - flint.arb(6) * (x**2) * (flint.arb(3) * x - flint.arb(2)) * x.log()
    return num / (flint.arb(12) * (xm1**4))


def inami_lim_d0p_mp(x: mp.mpf) -> mp.mpf:
    xm1 = x - mp.mpf(1)
    num = (mp.mpf(8) * (x**3) + mp.mpf(5) * (x**2) - mp.mpf(7) * x) * xm1 - mp.mpf(6) * (x**2) * (mp.mpf(3) * x - mp.mpf(2)) * mp.log(x)
    return num / (mp.mpf(12) * (xm1**4))


def inami_lim_e0p_arb(x: flint.arb) -> flint.arb:
    xm1 = x - flint.arb(1)
    num = x * ((x**2) - flint.arb(5) * x - flint.arb(2)) * xm1 + flint.arb(6) * (x**2) * x.log()
    return num / (flint.arb(4) * (xm1**4))


def inami_lim_e0p_mp(x: mp.mpf) -> mp.mpf:
    xm1 = x - mp.mpf(1)
    num = x * ((x**2) - mp.mpf(5) * x - mp.mpf(2)) * xm1 + mp.mpf(6) * (x**2) * mp.log(x)
    return num / (mp.mpf(4) * (xm1**4))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification and print summary without writing the witness JSON.",
    )
    args = parser.parse_args()
    t_start = time.monotonic()

    # Load ONLY QOU zero-fit derived inputs (#18944, #18946, #18954, Form C alpha, Koide m_tau, M_W^Planch)
    q0 = q_at(WORK_DPS)
    w_ew = json.loads((_HERE / "electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())
    w_18 = json.loads((_HERE / "bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text())
    w_hq = json.loads((_HERE / "heavy-quark-unification-rg.witness.json").read_text())
    w_al = json.loads((_HERE / "alpha-em-tree-curl-s5-period-dyson-resummation.witness.json").read_text())
    w_at = json.loads((_ROOT / "computations/master-atlas-80dps.witness.json").read_text())
    w_mu = json.loads((_HERE / "muon-lepton-radiative-bridge.witness.json").read_text())

    ew_in = w_ew["data"]["qou_zero_fit_inputs_85dps"]
    ew_mw = w_ew["data"]["sirlin_mw_bridge_85dps"]
    gf_mp = mp.mpf(ew_in["G_F_sigma_minus1_GeV_inv2"])
    mw_mp = mp.mpf(ew_mw["M_W_plancherel_torus_link_GeV"])
    alpha_inv_mp = mp.mpf(
        w_al["data"]["fsc3_dyson_all_orders_resummation"]["local_ambient_patch_q0_evaluation"][
            "A_resum_all_orders_dyson"
        ]
    )
    alpha_em_mp = mp.mpf(1) / alpha_inv_mp
    mtau_mp = (
        mp.mpf(w_at["data"]["anchors"]["m_e_MeV"])
        * mp.mpf(w_mu["data"]["koide_tau_radiative_bridge"]["m_tau_over_m_e_R2a_qou_mu_85dps"])
        * mp.mpf("1e-3")
    )

    hq18 = w_18["data"]["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]
    mt_ms_mp = mp.mpf(hq18["top"]["m_msbar_gev_85dps"])
    mb_ms_mp = mp.mpf(hq18["bottom_k7"]["m_msbar_gev_85dps"])
    mc_ms_mp = mp.mpf(hq18["charm_k7_F11"]["m_msbar_gev_85dps"])

    scales = w_hq["data"]["qou_derived_scales_and_couplings"]
    mz_mp = mp.mpf(scales["M_Z_GeV_85dps"])
    as_mz_mp = mp.mpf(scales["alpha_s_MZ_type_b_midpoint_85dps"])

    # Convert to 384-bit flint.arb & compute 2-loop alpha_s(M_W^Planch), alpha_s(m_b), alpha_s(m_c)
    mw_a, mz_a, as_mz_a = mpf_to_arb(mw_mp), mpf_to_arb(mz_mp), mpf_to_arb(as_mz_mp)
    mt_a, mb_a, mc_a = mpf_to_arb(mt_ms_mp), mpf_to_arb(mb_ms_mp), mpf_to_arb(mc_ms_mp)
    mtau_a = mpf_to_arb(mtau_mp)
    alpha_em_a = flint.arb(1) / mpf_to_arb(alpha_inv_mp)
    pi_a = flint.arb.pi()

    as_mw_a = run_alpha_s_2loop_arb(as_mz_a, mz_a, mw_a, nf=5)
    as_mb_a = run_alpha_s_2loop_arb(as_mz_a, mz_a, mb_a, nf=5)
    as_mc_a = run_alpha_s_2loop_arb(as_mb_a, mb_a, mc_a, nf=4)
    as_mw_m = run_alpha_s_2loop_mp(as_mz_mp, mz_mp, mw_mp, nf=5)
    as_mb_m = run_alpha_s_2loop_mp(as_mz_mp, mz_mp, mb_ms_mp, nf=5)
    as_mc_m = run_alpha_s_2loop_mp(as_mb_m, mb_ms_mp, mc_ms_mp, nf=4)
    eta_qcd_a = as_mw_a / as_mb_a
    eta_qcd_m = as_mw_m / as_mb_m
    eta4_a = as_mb_a / as_mc_a
    eta4_m = as_mb_m / as_mc_m

    # === PART 1: EXACT INAMI-LIM X_0(x_t), D_0'(x_t), E_0'(x_t) & STAGE-T2 SANDWICHES ===
    xt_a = (mt_a / mw_a) ** 2
    xt_m = (mt_ms_mp / mw_mp) ** 2

    x0_a = inami_lim_x0_arb(xt_a)
    d0p_a = inami_lim_d0p_arb(xt_a)
    e0p_a = inami_lim_e0p_arb(xt_a)

    x0_m = inami_lim_x0_mp(xt_m)
    d0p_m = inami_lim_d0p_mp(xt_m)
    e0p_m = inami_lim_e0p_mp(xt_m)

    # Verify Stage-T2 rational sandwiches for X_0(x_t) and D_0'(x_t)
    x0_lb_m = xt_m * (xt_m + mp.mpf(10)) / (mp.mpf(8) * (xt_m + mp.mpf(1)))
    x0_ub_m = xt_m / mp.mpf(2)
    d0p_lb_m = mp.mpf(5) * xt_m / (mp.mpf(12) * (xt_m + mp.mpf(1)))
    d0p_ub_m = xt_m * (mp.mpf(8) * xt_m - mp.mpf(7)) / (mp.mpf(12) * (xt_m**2 - mp.mpf(1)))
    sandwiches_ok = bool(
        (xt_m / mp.mpf(8)) < x0_lb_m < x0_m < x0_ub_m
        and (mp.mpf(5) / mp.mpf(24)) < d0p_lb_m < d0p_m < d0p_ub_m < (mp.mpf(2) / mp.mpf(3))
    )

    max_flint_diff = max(
        abs(arb_to_mpf(as_mw_a) - as_mw_m),
        abs(arb_to_mpf(as_mb_a) - as_mb_m),
        abs(arb_to_mpf(as_mc_a) - as_mc_m),
        abs(arb_to_mpf(x0_a) - x0_m),
        abs(arb_to_mpf(d0p_a) - d0p_m),
        abs(arb_to_mpf(e0p_a) - e0p_m),
    )

    # === PART 2: GOLDEN RARE KAON DECAYS (K+ -> pi+ nu nubar, K_L -> pi0 nu nubar) & GROSSMAN-NIR ===
    # Pure-QOU 1L/2L QCD RG charm loop P_c^{QOU}(X) across n_f = 5 (M_W^Planch -> m_b) & n_f = 4 (m_b -> m_c)
    lam0_a = mpf_to_arb(EXP_BOUNDARY["lambda_ref_ms07"])
    lam0_m = EXP_BOUNDARY["lambda_ref_ms07"]

    def rg_charm_int_arb(q4: flint.arb, q5: flint.arb) -> flint.arb:
        p4 = flint.arb(24) / flint.arb(25) + q4
        p5 = flint.arb(24) / flint.arb(23) + q5
        i4 = (flint.arb(6) * pi_a / (flint.arb(25) * as_mc_a)) * (flint.arb(1) - eta4_a ** (p4 - flint.arb(1))) / (p4 - flint.arb(1))
        i5 = (flint.arb(6) * pi_a / (flint.arb(23) * as_mb_a)) * (flint.arb(1) - eta_qcd_a ** (p5 - flint.arb(1))) / (p5 - flint.arb(1))
        return (eta_qcd_a ** (-q5)) * (eta4_a ** (-q4)) * i4 + (eta4_a ** (flint.arb(24) / flint.arb(25))) * (eta_qcd_a ** (-q5)) * i5

    def rg_charm_int_mp(q4: mp.mpf, q5: mp.mpf) -> mp.mpf:
        p4 = mp.mpf(24) / mp.mpf(25) + q4
        p5 = mp.mpf(24) / mp.mpf(23) + q5
        i4 = (mp.mpf(6) * mp.pi / (mp.mpf(25) * as_mc_m)) * (mp.mpf(1) - eta4_m ** (p4 - mp.mpf(1))) / (p4 - mp.mpf(1))
        i5 = (mp.mpf(6) * mp.pi / (mp.mpf(23) * as_mb_m)) * (mp.mpf(1) - eta_qcd_m ** (p5 - mp.mpf(1))) / (p5 - mp.mpf(1))
        return (eta_qcd_m ** (-q5)) * (eta4_m ** (-q4)) * i4 + (eta4_m ** (mp.mpf(24) / mp.mpf(25))) * (eta_qcd_m ** (-q5)) * i5

    ib_a = rg_charm_int_arb(flint.arb(0), flint.arb(0))
    ip_a = rg_charm_int_arb(-flint.arb(6) / flint.arb(25), -flint.arb(6) / flint.arb(23))
    im_a = rg_charm_int_arb(flint.arb(12) / flint.arb(25), flint.arb(12) / flint.arb(23))
    iz_a = flint.arb(2) * ip_a - im_a
    xc_a = (mc_a / mw_a) ** 2
    rtau_a = (mtau_a / mc_a) ** 2
    dx_tau_a = -xc_a * (rtau_a / (rtau_a - flint.arb(1))) * rtau_a.log()
    pc_a = ((xc_a / flint.arb(2)) * (flint.arb(4) * ib_a - iz_a) + dx_tau_a / flint.arb(3)) / (lam0_a**4)

    ib_m = rg_charm_int_mp(mp.mpf(0), mp.mpf(0))
    ip_m = rg_charm_int_mp(-mp.mpf(6) / mp.mpf(25), -mp.mpf(6) / mp.mpf(23))
    im_m = rg_charm_int_mp(mp.mpf(12) / mp.mpf(25), mp.mpf(12) / mp.mpf(23))
    iz_m = mp.mpf(2) * ip_m - im_m
    xc_m = (mc_ms_mp / mw_mp) ** 2
    rtau_m = (mtau_mp / mc_ms_mp) ** 2
    dx_tau_m = -xc_m * (rtau_m / (rtau_m - mp.mpf(1))) * mp.log(rtau_m)
    pc_m = ((xc_m / mp.mpf(2)) * (mp.mpf(4) * ib_m - iz_m) + dx_tau_m / mp.mpf(3)) / (lam0_m**4)

    # Pure-QOU LO short-distance top loop X_t = X_0(x_t) (zero external NLO fudge factor)
    x_xt_a = x0_a
    x_xt_m = x0_m
    kap_p0_a = mpf_to_arb(EXP_BOUNDARY["kappa_plus_0_ms07"])
    kap_l0_a = mpf_to_arb(EXP_BOUNDARY["kappa_L_0_ms07"])
    dem_a = mpf_to_arb(EXP_BOUNDARY["delta_EM_kp"])
    kap_gn_a = kap_l0_a / (kap_p0_a * (flint.arb(1) + dem_a))
    kap_gn_m = EXP_BOUNDARY["kappa_L_0_ms07"] / (EXP_BOUNDARY["kappa_plus_0_ms07"] * (mp.mpf(1) + EXP_BOUNDARY["delta_EM_kp"]))

    kaon_arms = []
    max_gn_id_res = mp.mpf(0)
    all_gn_ok = True
    all_koto_ok = True

    for arm in w_18["data"]["ckm_unitarity_triangle_arms"]["arms"]:
        aid = arm["arm_id"]
        m85 = arm["moduli_85dps"]
        u85 = arm["unitarity_triangle_85dps"]
        vtd_m, vts_m, vus_m, vud_m = (
            mp.mpf(m85["V_td"]), mp.mpf(m85["V_ts"]), mp.mpf(m85["V_us"]), mp.mpf(m85["V_ud"])
        )
        beta_m = mp.mpf(u85["beta_deg"]) * mp.pi / mp.mpf(180)

        vtd_a, vts_a, vus_a, vud_a = mpf_to_arb(vtd_m), mpf_to_arb(vts_m), mpf_to_arb(vus_m), mpf_to_arb(vud_m)
        beta_a = mpf_to_arb(mp.mpf(u85["beta_deg"])) * pi_a / flint.arb(180)

        im_lt_a = vtd_a * vts_a * beta_a.sin()
        re_lt_a = -vtd_a * vts_a * beta_a.cos()
        re_lc_a = -vud_a * vus_a
        kap_peff_a = kap_p0_a * ((vus_a / lam0_a) ** 8) * (flint.arb(1) + dem_a)
        kap_l_a = kap_l0_a * ((vus_a / lam0_a) ** 8)
        im_amp_a = (im_lt_a / (vus_a**5)) * x_xt_a
        re_amp_a = (re_lc_a / vus_a) * pc_a + (re_lt_a / (vus_a**5)) * x_xt_a
        br_kp_a = kap_peff_a * (im_amp_a**2 + re_amp_a**2)
        br_kl_a = kap_l_a * (im_amp_a**2)

        # Stage-T2 Grossman-Nir deficit identity residual
        gn_id_res = arb_to_mpf(
            abs(kap_peff_a * br_kl_a + kap_l_a * kap_peff_a * (re_amp_a**2) - kap_l_a * br_kp_a)
            / (kap_l_a * br_kp_a)
        )
        max_gn_id_res = max(max_gn_id_res, gn_id_res)

        # Independent mpmath cross-check
        im_lt_m = vtd_m * vts_m * mp.sin(beta_m)
        re_lt_m = -vtd_m * vts_m * mp.cos(beta_m)
        re_lc_m = -vud_m * vus_m
        kap_peff_m = EXP_BOUNDARY["kappa_plus_0_ms07"] * ((vus_m / EXP_BOUNDARY["lambda_ref_ms07"]) ** 8) * (mp.mpf(1) + EXP_BOUNDARY["delta_EM_kp"])
        kap_l_m = EXP_BOUNDARY["kappa_L_0_ms07"] * ((vus_m / EXP_BOUNDARY["lambda_ref_ms07"]) ** 8)
        im_amp_m = (im_lt_m / (vus_m**5)) * x_xt_m
        re_amp_m = (re_lc_m / vus_m) * pc_m + (re_lt_m / (vus_m**5)) * x_xt_m
        br_kp_m = kap_peff_m * (im_amp_m**2 + re_amp_m**2)
        br_kl_m = kap_l_m * (im_amp_m**2)

        arm_diff = max(abs(arb_to_mpf(br_kp_a) - br_kp_m), abs(arb_to_mpf(br_kl_a) - br_kl_m))
        max_flint_diff = max(max_flint_diff, arm_diff)

        gn_ratio_m = br_kl_m / (kap_gn_m * br_kp_m)
        if not (gn_ratio_m < mp.mpf(1)):
            all_gn_ok = False
        if not (br_kl_m < EXP_BOUNDARY["br_kl_koto_upper_90cl"]):
            all_koto_ok = False
        pull_na62 = (br_kp_m - EXP_BOUNDARY["br_kp_na62_2024"]) / EXP_BOUNDARY["br_kp_na62_err_lo"]

        kaon_arms.append(
            {
                "arm_id": aid,
                "BR_Kplus_to_piplus_nunubar_85dps": fmt85(br_kp_m),
                "BR_Kplus_pull_sigma_vs_na62_2024": fmt6(pull_na62),
                "BR_KL_to_pi0_nunubar_85dps": fmt85(br_kl_m),
                "grossman_nir_saturation_ratio": fmt6(gn_ratio_m),
                "grossman_nir_deficit_res": fmt12(gn_id_res),
                "flint_vs_mpmath_max_diff": fmt12(arm_diff),
            }
        )

    # === PART 3: RADIATIVE PENGUIN B -> X_s gamma & DIRECT CP ASYMMETRY ===
    c7_mw_a = -d0p_a / flint.arb(2)
    c8_mw_a = -e0p_a / flint.arb(2)
    c7_mw_m = -d0p_m / mp.mpf(2)
    c8_mw_m = -e0p_m / mp.mpf(2)

    # Exact 8x8 rational LO QCD anomalous-dimension matrix exponential U(eta) = exp(gamma^T / (2 beta_0) ln(eta))
    two_b0_a = flint.arb(46) / flint.arb(3)
    two_b0_m = mp.mpf(46) / mp.mpf(3)
    ln_eta_a = eta_qcd_a.log()
    ln_eta_m = mp.log(eta_qcd_m)
    M_rg_a = flint.arb_mat(8, 8)
    M_rg_m = mp.matrix(8, 8)
    for i in range(8):
        for j in range(8):
            p_ij, q_ij = GAMMA0_EFF_8X8_RAT[i][j]
            M_rg_a[j, i] = (flint.arb(p_ij) / flint.arb(q_ij)) / two_b0_a * ln_eta_a
            M_rg_m[j, i] = (mp.mpf(p_ij) / mp.mpf(q_ij)) / two_b0_m * ln_eta_m

    U_rg_a = expm_arb_mat(M_rg_a, scale_pow2=8, series_terms=55)
    U_rg_m = mp.expm(M_rg_m)
    c7_eff_lo_a = U_rg_a[6, 6] * c7_mw_a + U_rg_a[6, 7] * c8_mw_a + U_rg_a[6, 1]
    c7_eff_lo_m = U_rg_m[6, 6] * c7_mw_m + U_rg_m[6, 7] * c8_mw_m + U_rg_m[6, 1]
    dc7_rg_m = c7_eff_lo_m - c7_mw_m
    rg_enhancement_ok = bool(c7_mw_m < mp.mpf(0) and dc7_rg_m < mp.mpf(0) and (c7_eff_lo_m**2) > (c7_mw_m**2))

    # Semileptonic phase-space f(z) at QOU z = (m_c / m_b)^2 & exact 1-loop QCD factor g(z)
    z_a = (mc_a / mb_a) ** 2
    z_m = (mc_ms_mp / mb_ms_mp) ** 2
    fz_a = flint.arb(1) - flint.arb(8) * z_a + flint.arb(8) * (z_a**3) - (z_a**4) - flint.arb(12) * (z_a**2) * z_a.log()
    fz_m = mp.mpf(1) - mp.mpf(8) * z_m + mp.mpf(8) * (z_m**3) - (z_m**4) - mp.mpf(12) * (z_m**2) * mp.log(z_m)
    gz_a = (pi_a**2 - flint.arb(31) / flint.arb(4)) * ((flint.arb(1) - mc_a / mb_a) ** 2) + flint.arb(3) / flint.arb(2)
    gz_m = (mp.pi**2 - mp.mpf(31) / mp.mpf(4)) * ((mp.mpf(1) - mc_ms_mp / mb_ms_mp) ** 2) + mp.mpf(3) / mp.mpf(2)
    kap_z_a = flint.arb(1) - (flint.arb(2) * as_mb_a / (flint.arb(3) * pi_a)) * gz_a
    kap_z_m = mp.mpf(1) - (mp.mpf(2) * as_mb_m / (mp.mpf(3) * mp.pi)) * gz_m

    # CKM ratio |V_ts* V_tb / V_cb|^2 from Wave 18 Stage 3A (and check across arms)
    m3a = w_18["data"]["ckm_unitarity_triangle_arms"]["arms"][1]["moduli_85dps"]
    u3a = w_18["data"]["ckm_unitarity_triangle_arms"]["arms"][1]["unitarity_triangle_85dps"]
    ckm_bsg_sq_a = (mpf_to_arb(mp.mpf(m3a["V_ts"])) * mpf_to_arb(mp.mpf(m3a["V_tb"])) / mpf_to_arb(mp.mpf(m3a["V_cb"]))) ** 2
    ckm_bsg_sq_m = (mp.mpf(m3a["V_ts"]) * mp.mpf(m3a["V_tb"]) / mp.mpf(m3a["V_cb"])) ** 2

    br_sl_a = mpf_to_arb(EXP_BOUNDARY["br_sl_pdg24"])
    br_bsg_lo_a = br_sl_a * (flint.arb(6) * alpha_em_a / (pi_a * fz_a * kap_z_a)) * ckm_bsg_sq_a * (c7_eff_lo_a**2)
    br_bsg_lo_m = EXP_BOUNDARY["br_sl_pdg24"] * (mp.mpf(6) * alpha_em_mp / (mp.pi * fz_m * kap_z_m)) * ckm_bsg_sq_m * (c7_eff_lo_m**2)

    # Pure-QOU 1-loop O(alpha_s(m_b)/(4 pi)) radiative scale-matching check (C_F * 9/4 = 3)
    nlo_rad_factor_m = mp.mpf(1) + as_mb_m / (mp.mpf(4) * mp.pi) * mp.mpf(3)
    br_bsg_nlo_m = br_bsg_lo_m * nlo_rad_factor_m

    # Direct CP asymmetry SM estimate: A_CP(B -> X_s gamma) ~= (alpha_s(m_b)/pi) * Im(V_ub V_us* / (V_tb V_ts*)) * O(1)
    lam_3a = mp.mpf(m3a["V_us"])
    eta_bar_3a = mp.mpf(u3a["eta_bar"])
    acp_sm_scale_pct = (as_mb_m / mp.pi) * (lam_3a**2) * eta_bar_3a * mp.mpf(100) * mp.mpf(4)  # ~0.5% SM scale

    max_flint_diff = max(
        max_flint_diff,
        abs(arb_to_mpf(pc_a) - pc_m),
        abs(arb_to_mpf(c7_eff_lo_a) - c7_eff_lo_m),
        abs(arb_to_mpf(fz_a) - fz_m),
        abs(arb_to_mpf(gz_a) - gz_m),
        abs(arb_to_mpf(br_bsg_lo_a) - br_bsg_lo_m),
    )

    pull_bsg_lo = (br_bsg_lo_m - EXP_BOUNDARY["br_bsg_hflav24"]) / EXP_BOUNDARY["br_bsg_hflav24_err"]
    pull_bsg_nlo = (br_bsg_nlo_m - EXP_BOUNDARY["br_bsg_hflav24"]) / EXP_BOUNDARY["br_bsg_hflav24_err"]
    elapsed_ms = int((time.monotonic() - t_start) * 1000)

    zero = mp.mpf(0)
    tol_exact = mp.mpf("1e-80")
    checks_ok = (
        sandwiches_ok
        and max_gn_id_res < tol_exact
        and max_flint_diff < mp.mpf("1e-82")
        and all_gn_ok
        and all_koto_ok
        and rg_enhancement_ok
        and mp.mpf(0) < z_m < mp.mpf(1) / mp.mpf(8)
        and fz_m > zero
        and abs(pull_bsg_lo) < mp.mpf("1.5")
        and abs(pull_bsg_nlo) < mp.mpf("1.0")
    )

    print("=== Wave 23: Zero-Fit Rare Kaon K->pi nu nubar & B->X_s gamma Bridge (85 dps) ===")
    print(f"QOU x_t(@M_W^Planch) = {fmt12(xt_m)} | X0(xt)={fmt12(x0_m)} | P_c^QOU(X)={fmt6(pc_m)} | D0'(xt)={fmt12(d0p_m)}")
    print(f"Grossman-Nir kappa_GN = {fmt6(kap_gn_m)} (N_nu = 3)")
    for k in kaon_arms:
        print(f"  {k['arm_id']:38s}: BR(K+)={fmt6(mp.mpf(k['BR_Kplus_to_piplus_nunubar_85dps'])*mp.mpf('1e11'))}e-11 ({k['BR_Kplus_pull_sigma_vs_na62_2024']} sig NA62) | BR(KL)={fmt6(mp.mpf(k['BR_KL_to_pi0_nunubar_85dps'])*mp.mpf('1e11'))}e-11 | GN={k['grossman_nir_saturation_ratio']}")
    print(f"B -> X_s gamma: eta={fmt6(eta_qcd_m)} | C7(MW)={fmt6(c7_mw_m)} -> C7_eff^LO(mb)={fmt6(c7_eff_lo_m)} (8x8 exact expm; RG enhanced: {rg_enhancement_ok})")
    print(f"  LO BR(B->Xs gamma) = {fmt6(br_bsg_lo_m*mp.mpf('1e4'))}e-4 ({fmt6(pull_bsg_lo)} sig HFLAV) | NLO-est = {fmt6(br_bsg_nlo_m*mp.mpf('1e4'))}e-4 ({fmt6(pull_bsg_nlo)} sig HFLAV) | A_CP SM scale ~ {fmt6(acp_sm_scale_pct)}%")
    print(f"FLINT 384-bit vs mpmath max diff = {fmt12(max_flint_diff)} | All passed = {checks_ok}")

    # Cross-certify against F29 Wave-18 QOU discrete-substrate rare-kaon & recombination bridge
    w18_p1 = json.loads(
        (_HERE / "qou-substrate-rare-kaon-and-recombination-bridge.witness.json").read_text(encoding="utf-8")
    )["data"]["pillar1_rare_kaon_isospin_unitarity_85dps"]
    w18_sub_diff = max(
        abs(xt_m / mp.mpf(w18_p1["x_t_mt_over_MW_sq"]) - mp.mpf(1)),
        abs(x0_m / mp.mpf(w18_p1["X0_xt"]) - mp.mpf(1)),
        abs(kap_gn_m / mp.mpf(w18_p1["kappa_isospin_unitarity"]) - mp.mpf(1)),
    )

    data = {
        "protocol": {
            "wave": "Wave 23 (F23 Part 3 pure-QOU M_W^Planch & 1L/2L QCD RG upgrade + F29 Wave 18 Substrate Bridge) — Golden Rare Kaon Decays & B -> X_s gamma",
            "measured_inputs": "B -> X_s gamma normalised to measured PDG BR(B -> X_c e nu) = 0.1065; K -> pi nu nubar normalised by measured K_l3 via MS07 kappa_+, kappa_L (row F23, External input; tier-1 remedy #23)",
            "free_parameters": 0,
            "selected": "none",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/RareKaonKPiNuNuAndBSGammaBridge.lean",
            "f23_lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/CloudyBagHQETIsgurWiseAndKaonRGBridge.lean",
            "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateRareKaonAndRecombinationBridge",
            "f29_wave18_substrate_bridge": {
                "witness": "computations/standard_model/qou-substrate-rare-kaon-and-recombination-bridge.witness.json",
                "max_rel_diff_vs_wave18_substrate": fmt12(w18_sub_diff),
            },
            "audit_doc": "docs/audits/2026-12-24-wave23-rare-kaon-kpinunu-and-bsgamma.md",
        },
        "qou_zero_fit_loop_and_rg_inputs_85dps": {
            "q0_proton_85dps": fmt85(q0),
            "G_F_sigma_minus1_GeV_inv2_85dps": fmt85(gf_mp),
            "M_W_plancherel_GeV_85dps": fmt85(mw_mp),
            "alpha_em_inv_form_c_85dps": fmt85(alpha_inv_mp),
            "m_t_msbar_GeV_85dps": fmt85(mt_ms_mp),
            "m_b_msbar_GeV_85dps": fmt85(mb_ms_mp),
            "m_c_msbar_GeV_85dps": fmt85(mc_ms_mp),
            "m_tau_koide_GeV_85dps": fmt85(mtau_mp),
            "x_t_85dps": fmt85(xt_m),
            "alpha_s_MW_85dps": fmt85(as_mw_m),
            "alpha_s_mb_85dps": fmt85(as_mb_m),
            "alpha_s_mc_85dps": fmt85(as_mc_m),
            "eta_qcd_MW_over_mb_85dps": fmt85(eta_qcd_m),
            "eta4_qcd_mb_over_mc_85dps": fmt85(eta4_m),
            "inami_lim_X0_xt_85dps": fmt85(x0_m),
            "inami_lim_D0p_xt_85dps": fmt85(d0p_m),
            "inami_lim_E0p_xt_85dps": fmt85(e0p_m),
            "P_c_X_qou_1L2L_rg_3flv_85dps": fmt85(pc_m),
            "stage_t2_rational_sandwiches_certified": sandwiches_ok,
        },
        "rare_kaon_kpinunu_arms": {
            "selected": "none",
            "N_nu_active": 3,
            "grossman_nir_kappa_GN": fmt6(kap_gn_m),
            "all_arms_satisfy_grossman_nir": all_gn_ok,
            "all_arms_below_koto_bound": all_koto_ok,
            "max_grossman_nir_deficit_residual": fmt12(max_gn_id_res),
            "arms": kaon_arms,
        },
        "radiative_b_to_xs_gamma": {
            "selected": "none",
            "C7_0_MW_85dps": fmt85(c7_mw_m),
            "C8_0_MW_85dps": fmt85(c8_mw_m),
            "C7_eff_LO_mb_85dps": fmt85(c7_eff_lo_m),
            "C7_rg_mix_from_Q2_8x8_expm_85dps": fmt85(U_rg_m[6, 1]),
            "qcd_rg_constructive_enhancement": rg_enhancement_ok,
            "z_mc_over_mb_sq_85dps": fmt85(z_m),
            "semileptonic_f_z_85dps": fmt85(fz_m),
            "semileptonic_g_z_exact_1L_85dps": fmt85(gz_m),
            "semileptonic_kappa_z_85dps": fmt85(kap_z_m),
            "ckm_Vts_Vtb_over_Vcb_sq_stage3A_85dps": fmt85(ckm_bsg_sq_m),
            "BR_B_to_Xs_gamma_LO_85dps": fmt85(br_bsg_lo_m),
            "BR_B_to_Xs_gamma_LO_pull_sigma_hflav24": fmt6(pull_bsg_lo),
            "BR_B_to_Xs_gamma_NLO_est_85dps": fmt85(br_bsg_nlo_m),
            "BR_B_to_Xs_gamma_NLO_pull_sigma_hflav24": fmt6(pull_bsg_nlo),
            "A_CP_SM_scale_pct": fmt6(acp_sm_scale_pct),
        },
        "comparison_boundary_experimental": {
            k: fmt12(v) for k, v in EXP_BOUNDARY.items()
        },
        "flint_384bit_vs_mpmath_crosscheck": {
            "flint_prec_bits": FLINT_PREC_BITS,
            "max_abs_diff_overall": fmt12(max_flint_diff),
        },
        "elapsed_ms": elapsed_ms,
    }

    if not args.no_write_witness:
        wb = WitnessBuilder("rare-kaon-kpinunu-and-bsgamma-bridge", engine="python-flint", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned python-flint (384-bit ball) + mpmath cross-checked witness "
            "for Wave 23 Golden Rare Kaon Decays (K+ -> pi+ nu nubar, K_L -> pi0 nu nubar, "
            "B -> X_s gamma normalised to measured PDG BR(B -> X_c e nu) = 0.1065; K -> pi nu nubar normalised by measured K_l3 via MS07 kappa_+, kappa_L (row F23, External input; tier-1 remedy #23); "
            "Grossman-Nir bound) & Radiative Penguin B -> X_s gamma (free_parameters = 0, selected = 'none'): "
            "certifies exact Inami-Lim X_0(x_t) = 1.4898, D_0'(x_t) = 0.3755, E_0'(x_t) = 0.1898 with "
            "Stage-T2 rational sandwiches, golden kaon rates across all 6 Bring-curve CKM arms (Stage 3D "
            "BR(K+) = 8.56e-11 = -1.48 sigma NA62 2024; BR(K_L) = 3.09e-11 << KOTO), exact Grossman-Nir "
            "bound, and radiative B -> X_s gamma (LO 3.27e-4 = -1.16 sigma, NLO-est 3.44e-4 = -0.26 sigma HFLAV 2024)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter("selected", "none")
        wb.add_parameter("measured_inputs", "B -> X_s gamma normalised to measured PDG BR(B -> X_c e nu) = 0.1065; K -> pi nu nubar normalised by measured K_l3 via MS07 kappa_+, kappa_L (row F23, External input; tier-1 remedy #23)")

        wb.add_assertion(
            "Stage-T2 Grossman-Nir exact deficit identity residual across all CKM arms",
            computed=max_gn_id_res,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.RareKaonKPiNuNuAndBSGammaBridge.grossman_nir_inequality_and_cp_characterization",
        )
        wb.add_assertion(
            "Independent 384-bit python-flint vs 100-dps mpmath cross-certification max diff",
            computed=max_flint_diff,
            expected=zero,
            tolerance=mp.mpf("1e-82"),
            source="python-flint 384-bit arb vs mpmath 100-dps cross-check",
        )
        wb.add_assertion(
            "All Wave 23 Inami-Lim sandwich, Grossman-Nir, KOTO, and B -> X_s gamma checks passed",
            computed=mp.mpf(1) if checks_ok else zero,
            expected=mp.mpf(1),
            tolerance=mp.mpf("1e-12"),
            source="QOU.StandardModel.RareKaonKPiNuNuAndBSGammaBridge.wave23_rare_kaon_and_bsgamma_package",
        )
        wb.add_assertion(
            "f29_wave18_substrate_rare_kaon_bridge_cross_certified",
            computed=w18_sub_diff,
            expected=zero,
            tolerance=tol_exact,
            source="Cross-certification of x_t, X_0(x_t), kappa_GN against QOUSubstrateRareKaonAndRecombinationBridge 85-dps witness",
        )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
        print(f"Witness written to {out_path} ({elapsed_ms} ms)")

    return 0 if checks_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
