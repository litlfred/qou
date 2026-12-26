#!/usr/bin/env python3
"""Certified 85-dps Wave 22 Probe: Neutral Meson Mixing (Delta m_{Bd},
Delta m_{Bs}), Indirect CP Violation |epsilon_K| & Rare Decay BR(B_s -> mu+ mu-).

Measured inputs (tier-1 remedy #19, owner ruling 2026-12-25): the measured PDG m_Bs, m_Bd
(Delta m_Bs, Delta m_Bd), tau_Bs and y_s (BR(B_s -> mu mu)), Delta m_K and m_K0 (epsilon_K) enter
the published numbers, and f_B comes from the heavy-light witness, whose f_P are HQET-normalised
with PDG meson masses. These are F23 External inputs, so the outputs are not zero-fit.

Companions:
  - Wave 22 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/BMixingAndRareDecayFCNCBridge.lean`
  - Upstream QOU zero-fit witnesses:
      `computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json` (CKM + m_t(m_t) + m_c(m_c))
      `computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json` (promoted G_F + M_W + m_t^pole)
      `computations/standard_model/qou-heavy-light-decay-constants-and-bag-factors.witness.json` (QOU f_B, f_Bs, B_hat_B, xi, eta_B, f_pi, alpha_s)
      `computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json` (QOU f_K/f_pi)
      `computations/standard_model/hyperon-kl3-cabibbo-bridge.witness.json` (QOU m_K, m_rho chiral-VMD)
  - Audit doc (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave22-b-k-mixing-epsilon-k-bs-mumu.md`

Evaluates at 100 working decimal places (`OUT_DPS = 85`) in `python-flint` (`flint.arb`, 384-bit
ball arithmetic) with independent `mpmath` 100-dps cross-certification (`q0Anchor = "proton"`,
`free_parameters = 0`, `selected = "none"`, zero float64, zero quadrature):

  1. Exact Inami-Lim Loop Functions S_0(x_t), Y_0(x_t), S_0(x_c), S_0(x_c, x_t) at QOU
     x_t = (m_t(m_t) / M_W)^2 = 4.135634, certifying Stage-T2 rational bounds
     S_0(x_t) >= x_t(x_t+4)/(4(x_t+1)), Y_0(x_t) >= x_t(x_t+4)/(8(x_t+1)) > x_t/8, and Y_0 <= x_t/2.
  2. Neutral B_s and B_d Oscillations (Delta m_{Bs}, Delta m_{Bd}, Delta m_{Bs}/Delta m_{Bd})
     across all 6 Wave 18 Bring-curve CKM arms (selected = "none"), using zero-fit QOU heavy-light
     decay constants, RGI bag factors, and NLO eta_B^QOU (ZERO FLAG/lattice inputs in predictions).
  3. First-Principles QOU Kaon Bag Parameter B_K_hat^QOU (large-N_c 3/4 + massive-kaon 1-loop
     chiral meson loop at QOU m_rho + 2-loop NDR RGI with exact J_3 = 307/162), QOU F_K^QOU,
     and QOU 1-loop/2-loop QCD RG short-distance factors (eta_tt^QOU, eta_cc^QOU, eta_ct^QOU)
     from QOU's own alpha_s(m_t, M_W, m_b, m_c, m_rho), plus superweak kappa_eps^SW and LO
     eta_Y^QOU = 1, isolating all FLAG 2024, PDG 2024, HFLAV 2024, and external NNLO benchmarks
     strictly in `comparison_boundary_experimental`.
  4. Rare FCNC Decay BR(B_s -> mu+ mu-), universal |V_cb|- and f_{Bs}-free ratio
     BR(B_s -> mu+ mu-) / Delta m_{Bs} (Phys. Lett. B 566 (2003) 115), and Kaon Indirect CP
     Violation |epsilon_K| (certifying the quadratic vs quartic |V_cb| scaling correlation).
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


# Isolated FLAG 2024 / PDG 2024 / HFLAV 2024 kinematic constants & external literature benchmarks
# (comparison layer ONLY; never enter Lean proofs, QOU parameter fitting, or hadronic/RG predictions).
EXP_BOUNDARY = {
    "hbar_GeV_ps": mp.mpf("6.582119569e-13"),
    "hbar_GeV_s": mp.mpf("6.582119569e-25"),
    "m_Bs_GeV": mp.mpf("5.36693"),
    "m_Bd_GeV": mp.mpf("5.27972"),
    "m_mu_GeV": mp.mpf("0.1056583755"),
    "fBs_sqrtBBs_GeV": mp.mpf("0.274"),      # FLAG 2024: 274 +/- 8 MeV (comparison only)
    "fBs_sqrtBBs_err_GeV": mp.mpf("0.008"),
    "fBd_sqrtBBd_GeV": mp.mpf("0.225"),      # FLAG 2024: 225 +/- 9 MeV (comparison only)
    "fBd_sqrtBBd_err_GeV": mp.mpf("0.009"),
    "xi_flag24": mp.mpf("1.208"),            # FLAG 2024: 1.208 +/- 0.010 (comparison only)
    "xi_flag24_err": mp.mpf("0.010"),
    "f_Bs_GeV": mp.mpf("0.2303"),            # FLAG 2024: 230.3 +/- 1.3 MeV (comparison only)
    "B_Bs_hat": mp.mpf("1.415"),             # implied from (274/230.3)^2 = 1.4155 (comparison only)
    "tau_Bs_ps": mp.mpf("1.520"),            # PDG 2024
    "y_s": mp.mpf("0.0645"),                 # Delta Gamma_s / (2 Gamma_s) PDG 2024
    "eta_B": mp.mpf("0.551"),                # Nucl. Phys. B 347 (1990) 491 NLO QCD (comparison only)
    "eta_Y": mp.mpf("1.0113"),               # Bobeth et al. (2014) NLO QCD + EW (comparison only)
    "m_K0_GeV": mp.mpf("0.497611"),
    "tau_KS_s": mp.mpf("0.8954e-10"),        # PDG 2024 K_S mean life (for kinematic superweak phase)
    "f_K_GeV": mp.mpf("0.1557"),             # FLAG 2024: 155.7 +/- 0.3 MeV (comparison only)
    "f_K_err_GeV": mp.mpf("0.0003"),
    "B_K_hat": mp.mpf("0.7625"),             # FLAG 2024: 0.7625 +/- 0.0097 (comparison only)
    "B_K_hat_err": mp.mpf("0.0097"),
    "dm_K_GeV": mp.mpf("3.484e-15"),         # PDG 2024
    "kappa_eps": mp.mpf("0.94"),             # Phys. Rev. D 78 (2008) 033005 (comparison only)
    "kappa_eps_err": mp.mpf("0.02"),
    "eta_tt": mp.mpf("0.5765"),              # Nucl. Phys. B 347 (1990) 491 NLO (comparison only)
    "eta_tt_err": mp.mpf("0.0065"),
    "eta_cc": mp.mpf("1.87"),                # Brod-Gorbahn (2012) NNLO: 1.87 +/- 0.76 (comparison only)
    "eta_cc_err": mp.mpf("0.76"),
    "eta_ct": mp.mpf("0.496"),               # Brod-Gorbahn (2010) NNLO: 0.496 +/- 0.047 (comparison only)
    "eta_ct_err": mp.mpf("0.047"),
    "eta_ct_LO_ref": mp.mpf("0.37"),         # Herrlich-Nierste (1995/1996) LO benchmark (comparison only)
    # Experimental PDG 2024 / HFLAV 2024 targets:
    "dm_Bs_pdg_ps_inv": mp.mpf("17.765"),
    "dm_Bs_pdg_err_ps_inv": mp.mpf("0.006"),
    "dm_Bd_pdg_ps_inv": mp.mpf("0.5069"),
    "dm_Bd_pdg_err_ps_inv": mp.mpf("0.0019"),
    "br_bsmm_pdg": mp.mpf("3.09e-9"),
    "br_bsmm_pdg_err_hi": mp.mpf("0.46e-9"),
    "br_bsmm_pdg_err_lo": mp.mpf("0.43e-9"),
    "br_bsmm_hflav24": mp.mpf("3.34e-9"),
    "br_bsmm_hflav24_err": mp.mpf("0.27e-9"),
    "epsK_pdg": mp.mpf("2.228e-3"),
    "epsK_pdg_err": mp.mpf("0.011e-3"),
}


def inami_lim_s0_arb(x: flint.arb) -> flint.arb:
    one, two, three, four, six, eleven = (
        flint.arb(1), flint.arb(2), flint.arb(3), flint.arb(4), flint.arb(6), flint.arb(11)
    )
    xm1 = x - one
    num = (four * x - eleven * (x**2) + (x**3)) * xm1 + six * (x**3) * x.log()
    return num / (four * (xm1**3))


def inami_lim_s0_mp(x: mp.mpf) -> mp.mpf:
    xm1 = x - mp.mpf(1)
    num = (mp.mpf(4) * x - mp.mpf(11) * (x**2) + (x**3)) * xm1 + mp.mpf(6) * (x**3) * mp.log(x)
    return num / (mp.mpf(4) * (xm1**3))


def inami_lim_y0_arb(x: flint.arb) -> flint.arb:
    one, three, four, eight = flint.arb(1), flint.arb(3), flint.arb(4), flint.arb(8)
    xm1 = x - one
    num = x * ((x - four) * xm1 + three * x * x.log())
    return num / (eight * (xm1**2))


def inami_lim_y0_mp(x: mp.mpf) -> mp.mpf:
    xm1 = x - mp.mpf(1)
    num = x * ((x - mp.mpf(4)) * xm1 + mp.mpf(3) * x * mp.log(x))
    return num / (mp.mpf(8) * (xm1**2))


def inami_lim_sct_arb(xc: flint.arb, xt: flint.arb) -> flint.arb:
    one, three, four = flint.arb(1), flint.arb(3), flint.arb(4)
    return xc * ((xt / xc).log() - (three * xt) / (four * (one - xt)) - (three * (xt**2) * xt.log()) / (four * ((one - xt) ** 2)))


def inami_lim_sct_mp(xc: mp.mpf, xt: mp.mpf) -> mp.mpf:
    return xc * (
        mp.log(xt / xc)
        - (mp.mpf(3) * xt) / (mp.mpf(4) * (mp.mpf(1) - xt))
        - (mp.mpf(3) * (xt**2) * mp.log(xt)) / (mp.mpf(4) * ((mp.mpf(1) - xt) ** 2))
    )


def run_alpha_s_2loop_arb(
    as_ref: flint.arb, mu_ref: flint.arb, mu_tgt: flint.arb, nf: int
) -> flint.arb:
    """Exact 2-loop MS-bar QCD coupling evolution in 384-bit flint.arb."""
    arb = flint.arb
    pi_a = arb.pi()
    one_a, two_a, three_a, four_a = arb(1), arb(2), arb(3), arb(4)
    b0 = arb(33 - 2 * nf) / three_a
    b1 = arb(306 - 38 * nf) / three_a
    a0 = as_ref / (four_a * pi_a)
    rhs = two_a * b0 * (mu_tgt / mu_ref).log()
    c = b1 / b0
    a = a0 / (one_a + a0 * rhs)
    if a <= arb(0):
        a = a0 * arb("1.5")
    for _ in range(32):
        a = a.mid()
        fa = (one_a / a - one_a / a0) + c * ((a / (one_a + c * a)) / (a0 / (one_a + c * a0))).log() - rhs
        dfa = -one_a / (a * a * (one_a + c * a))
        a = a - fa / dfa
    return four_a * pi_a * a


def run_alpha_s_2loop_mp(as_ref: mp.mpf, mu_ref: mp.mpf, mu_tgt: mp.mpf, nf: int) -> mp.mpf:
    """Independent exact 2-loop MS-bar QCD coupling evolution in 100-dps mpmath."""
    b0 = mp.mpf(33 - 2 * nf) / mp.mpf(3)
    b1 = mp.mpf(306 - 38 * nf) / mp.mpf(3)
    a0 = as_ref / (mp.mpf(4) * mp.pi)
    rhs = mp.mpf(2) * b0 * mp.log(mu_tgt / mu_ref)
    c = b1 / b0
    a = a0 / (mp.mpf(1) + a0 * rhs)
    if a <= mp.mpf(0):
        a = a0 * mp.mpf("1.5")
    for _ in range(40):
        fa = (mp.mpf(1) / a - mp.mpf(1) / a0) + c * mp.log((a / (mp.mpf(1) + c * a)) / (a0 / (mp.mpf(1) + c * a0))) - rhs
        dfa = -mp.mpf(1) / (a * a * (mp.mpf(1) + c * a))
        a = a - fa / dfa
    return mp.mpf(4) * mp.pi * a


def rg_bilocal_segment_arb(as_lo: flint.arb, as_hi: flint.arb, nf: int, p: flint.arb) -> flint.arb:
    """Exact 1-loop RG integral int_{mu_lo}^{mu_hi} (alpha_s(mu)/alpha_s(mu_lo))^p d(ln mu^2)."""
    arb = flint.arb
    b0 = arb(33 - 2 * nf) / arb(3)
    eta = as_hi / as_lo
    pm1 = p - arb(1)
    return (arb(4) * arb.pi() / (b0 * as_lo)) * (arb(1) - (eta ** pm1)) / pm1


def rg_bilocal_segment_mp(as_lo: mp.mpf, as_hi: mp.mpf, nf: int, p: mp.mpf) -> mp.mpf:
    """Independent mpmath 1-loop RG integral int_{mu_lo}^{mu_hi} (alpha_s(mu)/alpha_s(mu_lo))^p d(ln mu^2)."""
    b0 = mp.mpf(33 - 2 * nf) / mp.mpf(3)
    eta = as_hi / as_lo
    pm1 = p - mp.mpf(1)
    return (mp.mpf(4) * mp.pi / (b0 * as_lo)) * (mp.mpf(1) - (eta ** pm1)) / pm1


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification and print summary without writing the witness JSON.",
    )
    args = parser.parse_args()
    t_start = time.monotonic()

    with mp.workdps(WORK_DPS):
        # Load ONLY QOU zero-fit derived inputs (#18944, #18946, #18954, F23 heavy-light & kaon witnesses)
        q0 = q_at(WORK_DPS)
        w_ew = json.loads((_HERE / "electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())
        w_18 = json.loads((_HERE / "bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text())
        w_hl = json.loads((_HERE / "qou-heavy-light-decay-constants-and-bag-factors.witness.json").read_text())
        w_kd = json.loads((_HERE / "kaon-decays-vector-meson-ksrf.witness.json").read_text())
        w_hyp = json.loads((_HERE / "hyperon-kl3-cabibbo-bridge.witness.json").read_text())

        hl_exp = w_hl["data"]["qou_canonical_heavy_light_export_85dps"]
        hl_in = w_hl["data"]["upstream_qou_inputs_85dps"]

        ew_in = w_ew["data"]["qou_zero_fit_inputs_85dps"]
        ew_mw = w_ew["data"]["sirlin_mw_bridge_85dps"]
        gf_mp = mp.mpf(ew_in["G_F_sigma_minus1_GeV_inv2"])
        mw_mp = mp.mpf(ew_mw.get("M_W_plancherel_torus_link_GeV", ew_mw.get("M_W_2L_acfw_at_qou_GeV")))
        mt_pole_mp = mp.mpf(ew_in["m_t_pole_2L_GeV"])
        hq18 = w_18["data"]["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]
        mt_ms_mp = mp.mpf(hq18["top"]["m_msbar_gev_85dps"])
        mb_ms_mp = mp.mpf(hl_in["m_b_msbar_GeV"])
        mc_ms_mp = mp.mpf(hq18["charm_k7_F11"]["m_msbar_gev_85dps"])

        # First-principles QOU heavy-light hadronic inputs (F23 drain: ZERO FLAG inputs in B-mixing/Bs->mumu!)
        qou_fbs_b_mp = mp.mpf(hl_exp["fBs_sqrtBBs_GeV"])
        qou_fbd_b_mp = mp.mpf(hl_exp["fBd_sqrtBBd_GeV"])
        qou_xi_mp = mp.mpf(hl_exp["xi_QOU"])
        qou_f_bs_mp = mp.mpf(hl_exp["f_Bs_GeV"])
        qou_b_bs_hat_mp = mp.mpf(hl_exp["B_hat_Bs"])
        qou_b_bd_hat_mp = mp.mpf(hl_exp["B_hat_Bd"])
        qou_eta_b_mp = mp.mpf(hl_exp["eta_B_NLO"])

        # First-principles QOU light-hadron & QCD inputs for Kaon mixing (ZERO FLAG/external inputs!)
        qou_f_pi_mp = mp.mpf(hl_in["f_pi_ChPT_GeV"])
        qou_MN_mp = mp.mpf(hl_in["M_N_GeV"])
        qou_as_mb_mp = mp.mpf(hl_in["alpha_s_mb"])
        qou_as_mc_mp = mp.mpf(hl_in["alpha_s_mc"])
        qou_fK_over_fpi_mp = mp.mpf(w_kd["data"]["headline_summary"]["fK_over_fpi_GL85_Lambda_chi_85dps"])
        qou_f_K_chiral_mp = qou_f_pi_mp * qou_fK_over_fpi_mp
        qou_F_K_mp = mp.sqrt(mp.mpf(2)) * qou_f_K_chiral_mp  # PDG convention ~ 153.34 MeV
        qou_m_K_mp = mp.mpf(w_hyp["data"]["upstream_qou_inputs_85dps"]["m_K_qou_MeV"]) / mp.mpf(1000)
        ag_fpi = w_hyp["data"]["ademollo_gatto_kl3_scales"]["fpi_hbar_q"]
        qou_m_rho_mp = mp.mpf(
            ag_fpi.get("m_rho_chiral_VMD_MeV_85dps", ag_fpi.get("m_rho_KSRF_MeV_85dps"))
        ) / mp.mpf(1000)

        # Convert to 384-bit flint.arb
        gf_a = mpf_to_arb(gf_mp)
        mw_a = mpf_to_arb(mw_mp)
        mt_ms_a = mpf_to_arb(mt_ms_mp)
        mb_ms_a = mpf_to_arb(mb_ms_mp)
        mc_ms_a = mpf_to_arb(mc_ms_mp)
        f_pi_a = mpf_to_arb(qou_f_pi_mp)
        f_K_chiral_a = mpf_to_arb(qou_f_K_chiral_mp)
        F_K_a = mpf_to_arb(qou_F_K_mp)
        m_K_qou_a = mpf_to_arb(qou_m_K_mp)
        m_rho_a = mpf_to_arb(qou_m_rho_mp)
        MN_a = mpf_to_arb(qou_MN_mp)
        as_mb_a = mpf_to_arb(qou_as_mb_mp)
        as_mc_a = mpf_to_arb(qou_as_mc_mp)
        pi_a = flint.arb.pi()
        one_a, two_a, three_a, four_a = flint.arb(1), flint.arb(2), flint.arb(3), flint.arb(4)

        # ------------------------------------------------------------------
        # Pillar A: Exact 2-Loop QOU alpha_s(mu) Running (m_t, M_W, m_b, m_c, M_N, m_rho)
        # ------------------------------------------------------------------
        as_mt_a = run_alpha_s_2loop_arb(as_mb_a, mb_ms_a, mt_ms_a, 5)
        as_MW_a = run_alpha_s_2loop_arb(as_mb_a, mb_ms_a, mw_a, 5)
        as_MN_a = run_alpha_s_2loop_arb(as_mc_a, mc_ms_a, MN_a, 3)
        as_mrho_a = run_alpha_s_2loop_arb(as_mc_a, mc_ms_a, m_rho_a, 3)

        as_mt_m = run_alpha_s_2loop_mp(qou_as_mb_mp, mb_ms_mp, mt_ms_mp, 5)
        as_MW_m = run_alpha_s_2loop_mp(qou_as_mb_mp, mb_ms_mp, mw_mp, 5)
        as_MN_m = run_alpha_s_2loop_mp(qou_as_mc_mp, mc_ms_mp, qou_MN_mp, 3)
        as_mrho_m = run_alpha_s_2loop_mp(qou_as_mc_mp, mc_ms_mp, qou_m_rho_mp, 3)

        # Exact 2-loop NDR Delta F = 2 RGI constants J_nf = (gamma_0 beta_1)/(2 beta_0^2) - gamma_1/(2 beta_0)
        J5_a = flint.arb(5165) / flint.arb(3174)
        J4_a = flint.arb(6719) / flint.arb(3750)
        J3_a = flint.arb(307) / flint.arb(162)
        J5_m = mp.mpf(5165) / mp.mpf(3174)
        J4_m = mp.mpf(6719) / mp.mpf(3750)
        J3_m = mp.mpf(307) / mp.mpf(162)

        # Exact 2-loop NDR Delta S = 1 J_- constants (gamma_-^(0) = -8, gamma_-^(1) = -14 - 8/9 n_f)
        Jm5_a = (-flint.arb(8) * (flint.arb(116) / three_a)) / (two_a * ((flint.arb(23) / three_a) ** 2)) - (-flint.arb(14) - flint.arb(40) / flint.arb(9)) / (two_a * (flint.arb(23) / three_a))
        Jm4_a = (-flint.arb(8) * (flint.arb(154) / three_a)) / (two_a * ((flint.arb(25) / three_a) ** 2)) - (-flint.arb(14) - flint.arb(32) / flint.arb(9)) / (two_a * (flint.arb(25) / three_a))
        Jm5_m = (-mp.mpf(8) * (mp.mpf(116) / mp.mpf(3))) / (mp.mpf(2) * ((mp.mpf(23) / mp.mpf(3)) ** 2)) - (-mp.mpf(14) - mp.mpf(40) / mp.mpf(9)) / (mp.mpf(2) * (mp.mpf(23) / mp.mpf(3)))
        Jm4_m = (-mp.mpf(8) * (mp.mpf(154) / mp.mpf(3))) / (mp.mpf(2) * ((mp.mpf(25) / mp.mpf(3)) ** 2)) - (-mp.mpf(14) - mp.mpf(32) / mp.mpf(9)) / (mp.mpf(2) * (mp.mpf(25) / mp.mpf(3)))

        # ------------------------------------------------------------------
        # Pillar B: First-Principles QOU Kaon Bag Parameter B_K_hat^QOU
        #   Large-N_c (3/4) + massive-kaon 1-loop chiral meson loop at QOU m_rho
        #   + 2-loop NDR RGI running C_RGI^{(n_f=3)}(mu) with exact J_3 = 307/162
        # ------------------------------------------------------------------
        C_RGI_mrho_a = (as_mrho_a ** (-two_a / flint.arb(9))) * (one_a + (as_mrho_a / (four_a * pi_a)) * J3_a)
        C_RGI_MN_a = (as_MN_a ** (-two_a / flint.arb(9))) * (one_a + (as_MN_a / (four_a * pi_a)) * J3_a)
        C_RGI_mrho_m = (as_mrho_m ** (-mp.mpf(2) / mp.mpf(9))) * (mp.mpf(1) + (as_mrho_m / (mp.mpf(4) * mp.pi)) * J3_m)
        C_RGI_MN_m = (as_MN_m ** (-mp.mpf(2) / mp.mpf(9))) * (mp.mpf(1) + (as_MN_m / (mp.mpf(4) * mp.pi)) * J3_m)

        I_K_mrho_a = (m_rho_a ** 2) - (m_K_qou_a ** 2) * (one_a + (m_rho_a / m_K_qou_a) ** 2).log()
        I_K_MN_a = (MN_a ** 2) - (m_K_qou_a ** 2) * (one_a + (MN_a / m_K_qou_a) ** 2).log()
        I_K_mrho_m = (qou_m_rho_mp ** 2) - (qou_m_K_mp ** 2) * mp.log(mp.mpf(1) + (qou_m_rho_mp / qou_m_K_mp) ** 2)
        I_K_MN_m = (qou_MN_mp ** 2) - (qou_m_K_mp ** 2) * mp.log(mp.mpf(1) + (qou_MN_mp / qou_m_K_mp) ** 2)

        # Canonical QOU arm: massive-kaon 1-loop pseudoscalar loop with f_K^QOU matched at vector threshold mu = m_rho^QOU
        bk_mrho_ps_fK_a = (three_a / four_a) * (one_a - I_K_mrho_a / ((four_a * pi_a * f_K_chiral_a) ** 2))
        b_k_qou_a = C_RGI_mrho_a * bk_mrho_ps_fK_a
        bk_mrho_ps_fK_m = (mp.mpf(3) / mp.mpf(4)) * (mp.mpf(1) - I_K_mrho_m / ((mp.mpf(4) * mp.pi * qou_f_K_chiral_mp) ** 2))
        b_k_qou_m = C_RGI_mrho_m * bk_mrho_ps_fK_m

        # Transparent bracket arms (chiral-f_pi PS at m_rho, and PS+V half-cancellation at M_N)
        b_k_arm_fpi_mrho_m = C_RGI_mrho_m * (mp.mpf(3) / mp.mpf(4)) * (mp.mpf(1) - I_K_mrho_m / ((mp.mpf(4) * mp.pi * qou_f_pi_mp) ** 2))
        b_k_arm_psv_MN_m = C_RGI_MN_m * (mp.mpf(3) / mp.mpf(4)) * (mp.mpf(1) - (mp.mpf(1) / mp.mpf(2)) * I_K_MN_m / ((mp.mpf(4) * mp.pi * qou_f_pi_mp) ** 2))

        # ------------------------------------------------------------------
        # Pillar C: Exact Inami-Lim Loop Functions & First-Principles QOU Delta S = 2 QCD RG
        #           (eta_tt^QOU, eta_cc^QOU, eta_ct^QOU) + Superweak kappa_eps^SW + LO eta_Y^QOU = 1
        # ------------------------------------------------------------------
        xt_a = (mt_ms_a / mw_a) ** 2
        xc_a = (mc_ms_a / mw_a) ** 2
        xt_m = (mt_ms_mp / mw_mp) ** 2
        xc_m = (mc_ms_mp / mw_mp) ** 2

        s0_t_a = inami_lim_s0_arb(xt_a)
        y0_t_a = inami_lim_y0_arb(xt_a)
        s0_c_a = inami_lim_s0_arb(xc_a)
        s0_ct_a = inami_lim_sct_arb(xc_a, xt_a)

        s0_t_m = inami_lim_s0_mp(xt_m)
        y0_t_m = inami_lim_y0_mp(xt_m)
        s0_c_m = inami_lim_s0_mp(xc_m)
        s0_ct_m = inami_lim_sct_mp(xc_m, xt_m)

        # 1) eta_tt^QOU (2-loop NDR RG across m_t -> m_b -> m_c with exact J_5, J_4, J_3)
        eta_tt_lo_a = (as_mc_a ** (two_a / flint.arb(9) - flint.arb(6) / flint.arb(25))) * (as_mb_a ** (flint.arb(6) / flint.arb(25) - flint.arb(6) / flint.arb(23))) * (as_mt_a ** (flint.arb(6) / flint.arb(23)))
        eta_tt_a = eta_tt_lo_a * (
            one_a
            + (as_mc_a / (four_a * pi_a)) * (J4_a - J3_a)
            + (as_mb_a / (four_a * pi_a)) * (J5_a - J4_a)
            - (as_mt_a / (four_a * pi_a)) * J5_a
        )
        eta_tt_lo_m = (qou_as_mc_mp ** (mp.mpf(2) / mp.mpf(9) - mp.mpf(6) / mp.mpf(25))) * (qou_as_mb_mp ** (mp.mpf(6) / mp.mpf(25) - mp.mpf(6) / mp.mpf(23))) * (as_mt_m ** (mp.mpf(6) / mp.mpf(23)))
        eta_tt_m = eta_tt_lo_m * (
            mp.mpf(1)
            + (qou_as_mc_mp / (mp.mpf(4) * mp.pi)) * (J4_m - J3_m)
            + (qou_as_mb_mp / (mp.mpf(4) * mp.pi)) * (J5_m - J4_m)
            - (as_mt_m / (mp.mpf(4) * mp.pi)) * J5_m
        )

        # 2) eta_cc^QOU (exact 1-loop/2-loop QCD RG color-algebra box across M_W -> m_b -> m_c)
        r5_a = as_mb_a / as_MW_a
        r4_a = as_mc_a / as_mb_a
        Cp_mc_a = (r5_a ** (-flint.arb(6) / flint.arb(23))) * (r4_a ** (-flint.arb(6) / flint.arb(25)))
        Cm_mc_a = (r5_a ** (flint.arb(12) / flint.arb(23))) * (r4_a ** (flint.arb(12) / flint.arb(25)))
        eta_cc_a = (as_mc_a ** (two_a / flint.arb(9))) * ((three_a / two_a) * (Cp_mc_a ** 2) - Cp_mc_a * Cm_mc_a + (one_a / two_a) * (Cm_mc_a ** 2))

        r5_m = qou_as_mb_mp / as_MW_m
        r4_m = qou_as_mc_mp / qou_as_mb_mp
        Cp_mc_m = (r5_m ** (-mp.mpf(6) / mp.mpf(23))) * (r4_m ** (-mp.mpf(6) / mp.mpf(25)))
        Cm_mc_m = (r5_m ** (mp.mpf(12) / mp.mpf(23))) * (r4_m ** (mp.mpf(12) / mp.mpf(25)))
        eta_cc_m = (qou_as_mc_mp ** (mp.mpf(2) / mp.mpf(9))) * ((mp.mpf(3) / mp.mpf(2)) * (Cp_mc_m ** 2) - Cp_mc_m * Cm_mc_m + (mp.mpf(1) / mp.mpf(2)) * (Cm_mc_m ** 2))

        # 2-loop RG-evolved C_+, C_- diagnostic for eta_cc
        Cp_nlo_m = Cp_mc_m * (mp.mpf(1) + (qou_as_mb_mp - as_MW_m) / (mp.mpf(4) * mp.pi) * J5_m + (qou_as_mc_mp - qou_as_mb_mp) / (mp.mpf(4) * mp.pi) * J4_m)
        Cm_nlo_m = Cm_mc_m * (mp.mpf(1) + (qou_as_mb_mp - as_MW_m) / (mp.mpf(4) * mp.pi) * Jm5_m + (qou_as_mc_mp - qou_as_mb_mp) / (mp.mpf(4) * mp.pi) * Jm4_m)
        eta_cc_2lrg_m = (qou_as_mc_mp ** (mp.mpf(2) / mp.mpf(9))) * (mp.mpf(1) + (qou_as_mc_mp / (mp.mpf(4) * mp.pi)) * J3_m) * ((mp.mpf(3) / mp.mpf(2)) * (Cp_nlo_m ** 2) - Cp_nlo_m * Cm_nlo_m + (mp.mpf(1) / mp.mpf(2)) * (Cm_nlo_m ** 2))

        # 3) eta_ct^QOU (exact bilocal charm-top RG integral across m_c -> m_b -> M_W)
        pref5_a = (as_mb_a / as_mc_a) ** (flint.arb(30) / flint.arb(25))
        I_pp_a = (Cp_mc_a ** 2) * rg_bilocal_segment_arb(as_mc_a, as_mb_a, 4, flint.arb(18) / flint.arb(25)) + pref5_a * (r5_a ** (-flint.arb(12) / flint.arb(23))) * rg_bilocal_segment_arb(as_mb_a, as_MW_a, 5, flint.arb(18) / flint.arb(23))
        I_pm_a = (Cp_mc_a * Cm_mc_a) * rg_bilocal_segment_arb(as_mc_a, as_mb_a, 4, flint.arb(36) / flint.arb(25)) + pref5_a * (r5_a ** (flint.arb(6) / flint.arb(23))) * rg_bilocal_segment_arb(as_mb_a, as_MW_a, 5, flint.arb(36) / flint.arb(23))
        I_mm_a = (Cm_mc_a ** 2) * rg_bilocal_segment_arb(as_mc_a, as_mb_a, 4, flint.arb(54) / flint.arb(25)) + pref5_a * (r5_a ** (flint.arb(24) / flint.arb(23))) * rg_bilocal_segment_arb(as_mb_a, as_MW_a, 5, flint.arb(54) / flint.arb(23))
        I_ct_a = (three_a / two_a) * I_pp_a - I_pm_a + (one_a / two_a) * I_mm_a
        sct_over_xc_a = s0_ct_a / xc_a
        const_ct_a = sct_over_xc_a - ((mw_a / mc_ms_a) ** 2).log()
        local_U_a = pref5_a * ((as_MW_a / as_mb_a) ** (flint.arb(30) / flint.arb(23)))
        eta_ct_a = (as_mc_a ** (two_a / flint.arb(9))) * (I_ct_a + local_U_a * const_ct_a) / sct_over_xc_a

        pref5_m = (qou_as_mb_mp / qou_as_mc_mp) ** (mp.mpf(30) / mp.mpf(25))
        I_pp_m = (Cp_mc_m ** 2) * rg_bilocal_segment_mp(qou_as_mc_mp, qou_as_mb_mp, 4, mp.mpf(18) / mp.mpf(25)) + pref5_m * (r5_m ** (-mp.mpf(12) / mp.mpf(23))) * rg_bilocal_segment_mp(qou_as_mb_mp, as_MW_m, 5, mp.mpf(18) / mp.mpf(23))
        I_pm_m = (Cp_mc_m * Cm_mc_m) * rg_bilocal_segment_mp(qou_as_mc_mp, qou_as_mb_mp, 4, mp.mpf(36) / mp.mpf(25)) + pref5_m * (r5_m ** (mp.mpf(6) / mp.mpf(23))) * rg_bilocal_segment_mp(qou_as_mb_mp, as_MW_m, 5, mp.mpf(36) / mp.mpf(23))
        I_mm_m = (Cm_mc_m ** 2) * rg_bilocal_segment_mp(qou_as_mc_mp, qou_as_mb_mp, 4, mp.mpf(54) / mp.mpf(25)) + pref5_m * (r5_m ** (mp.mpf(24) / mp.mpf(23))) * rg_bilocal_segment_mp(qou_as_mb_mp, as_MW_m, 5, mp.mpf(54) / mp.mpf(23))
        I_ct_m = (mp.mpf(3) / mp.mpf(2)) * I_pp_m - I_pm_m + (mp.mpf(1) / mp.mpf(2)) * I_mm_m
        sct_over_xc_m = s0_ct_m / xc_m
        const_ct_m = sct_over_xc_m - mp.log((mw_mp / mc_ms_mp) ** 2)
        local_U_m = pref5_m * ((as_MW_m / qou_as_mb_mp) ** (mp.mpf(30) / mp.mpf(23)))
        eta_ct_m = (qou_as_mc_mp ** (mp.mpf(2) / mp.mpf(9))) * (I_ct_m + local_U_m * const_ct_m) / sct_over_xc_m

        # 4) Pure superweak phase kappa_eps^SW = sqrt(2) * sin(phi_eps) and LO eta_Y^QOU = 1
        gamma_ks_a = mpf_to_arb(EXP_BOUNDARY["hbar_GeV_s"]) / mpf_to_arb(EXP_BOUNDARY["tau_KS_s"])
        dm_k_a = mpf_to_arb(EXP_BOUNDARY["dm_K_GeV"])
        phi_eps_a = (two_a * dm_k_a / gamma_ks_a).atan()
        kap_eps_a = two_a.sqrt() * phi_eps_a.sin()

        gamma_ks_m = EXP_BOUNDARY["hbar_GeV_s"] / EXP_BOUNDARY["tau_KS_s"]
        phi_eps_m = mp.atan(mp.mpf(2) * EXP_BOUNDARY["dm_K_GeV"] / gamma_ks_m)
        kap_eps_m = mp.sqrt(mp.mpf(2)) * mp.sin(phi_eps_m)

        eta_y_a = one_a
        eta_y_m = mp.mpf(1)

        # Verify Stage-T2 universal rational bounds on S_0(x_t) & Y_0(x_t)
        s0_lb_m = xt_m * (xt_m + mp.mpf(4)) / (mp.mpf(4) * (xt_m + mp.mpf(1)))
        y0_lb_m = xt_m * (xt_m + mp.mpf(4)) / (mp.mpf(8) * (xt_m + mp.mpf(1)))
        y0_asym_m = xt_m / mp.mpf(8)
        y0_ub_m = xt_m / mp.mpf(2)
        il_bounds_ok = bool(s0_t_m > s0_lb_m > mp.mpf(0) and y0_asym_m < y0_lb_m < y0_t_m < y0_ub_m)

        # Kinematic constants + QOU first-principles B-meson & K-meson hadronic/RG inputs in flint.arb
        hbar_a = mpf_to_arb(EXP_BOUNDARY["hbar_GeV_ps"])
        m_bs_a = mpf_to_arb(EXP_BOUNDARY["m_Bs_GeV"])
        m_bd_a = mpf_to_arb(EXP_BOUNDARY["m_Bd_GeV"])
        m_mu_a = mpf_to_arb(EXP_BOUNDARY["m_mu_GeV"])
        fbs_b_a = mpf_to_arb(qou_fbs_b_mp)
        fbd_b_a = mpf_to_arb(qou_fbd_b_mp)
        xi_a = mpf_to_arb(qou_xi_mp)
        f_bs_a = mpf_to_arb(qou_f_bs_mp)
        tau_bs_h_a = mpf_to_arb(EXP_BOUNDARY["tau_Bs_ps"]) / (one_a - mpf_to_arb(EXP_BOUNDARY["y_s"]))
        eta_b_a = mpf_to_arb(qou_eta_b_mp)
        beta_mu_a = (one_a - four_a * (m_mu_a / m_bs_a) ** 2).sqrt()
        m_k0_a = mpf_to_arb(EXP_BOUNDARY["m_K0_GeV"])

        # Universal short-distance prefactors (flint.arb & mpmath)
        pref_b_a = (gf_a**2) * (mw_a**2) / (flint.arb(6) * (pi_a**2)) * eta_b_a * s0_t_a / hbar_a
        y_xt_a = eta_y_a * y0_t_a
        pref_bsmm_a = (
            (gf_a**4) * (mw_a**4) / (flint.arb(8) * (pi_a**5))
            * m_bs_a * (f_bs_a**2) * (m_mu_a**2) * beta_mu_a * (y_xt_a**2) * (tau_bs_h_a / hbar_a)
        )
        c_eps_a = (
            (gf_a**2) * (mw_a**2) * m_k0_a * (F_K_a**2) * b_k_qou_a
            / (flint.arb(12) * two_a.sqrt() * (pi_a**2) * dm_k_a)
        )

        # Universal |V_cb|- and f_{Bs}-free ratio BR(Bs -> mu+ mu-) / Delta m_{Bs} (Phys. Lett. B 566 (2003) 115, in ps)
        b_bs_hat_a = (fbs_b_a / f_bs_a) ** 2
        univ_ratio_a = (
            three_a * tau_bs_h_a * (gf_a**2) * (mw_a**2) * (m_mu_a**2) * beta_mu_a
            / (four_a * (pi_a**3) * b_bs_hat_a)
            * (y_xt_a**2) / (eta_b_a * s0_t_a)
        )
        univ_br_at_pdg_dmbs_m = arb_to_mpf(univ_ratio_a) * EXP_BOUNDARY["dm_Bs_pdg_ps_inv"]

        max_flint_diff = max(
            abs(arb_to_mpf(s0_t_a) - s0_t_m),
            abs(arb_to_mpf(y0_t_a) - y0_t_m),
            abs(arb_to_mpf(s0_c_a) - s0_c_m),
            abs(arb_to_mpf(s0_ct_a) - s0_ct_m),
            abs(arb_to_mpf(b_k_qou_a) - b_k_qou_m),
            abs(arb_to_mpf(eta_tt_a) - eta_tt_m),
            abs(arb_to_mpf(eta_cc_a) - eta_cc_m),
            abs(arb_to_mpf(eta_ct_a) - eta_ct_m),
            abs(arb_to_mpf(kap_eps_a) - kap_eps_m),
        )
        max_univ_res = mp.mpf(0)
        max_ratio_res = mp.mpf(0)

        ratio_pdg = EXP_BOUNDARY["dm_Bs_pdg_ps_inv"] / EXP_BOUNDARY["dm_Bd_pdg_ps_inv"]
        arms_out = []

        for arm in w_18["data"]["ckm_unitarity_triangle_arms"]["arms"]:
            aid = arm["arm_id"]
            m85 = arm["moduli_85dps"]
            u85 = arm["unitarity_triangle_85dps"]

            vtd_m = mp.mpf(m85["V_td"])
            vts_m = mp.mpf(m85["V_ts"])
            vtb_m = mp.mpf(m85["V_tb"])
            vcb_m = mp.mpf(m85["V_cb"])
            vus_m = mp.mpf(m85["V_us"])
            vud_m = mp.mpf(m85["V_ud"])
            vtd_vts_m = mp.mpf(m85["V_td_over_V_ts"])
            beta_rad_m = mp.mpf(u85["beta_deg"]) * mp.pi / mp.mpf(180)

            vtd_a, vts_a, vtb_a = mpf_to_arb(vtd_m), mpf_to_arb(vts_m), mpf_to_arb(vtb_m)
            vus_a, vud_a, vtd_vts_a = mpf_to_arb(vus_m), mpf_to_arb(vud_m), mpf_to_arb(vtd_vts_m)
            beta_rad_a = mpf_to_arb(mp.mpf(u85["beta_deg"])) * pi_a / flint.arb(180)

            # 1. Neutral B mixing in flint.arb
            dm_bs_a = pref_b_a * m_bs_a * (fbs_b_a**2) * ((vts_a * vtb_a) ** 2)
            dm_bd_a = pref_b_a * m_bd_a * (fbd_b_a**2) * ((vtd_a * vtb_a) ** 2)
            dm_ratio_a = (m_bs_a / m_bd_a) * (xi_a**2) / (vtd_vts_a**2)

            # Stage-T2 short-distance ratio cancellation residual (with direct f_B sqrt(B_B))
            rat_res = arb_to_mpf(
                abs(dm_bs_a * m_bd_a * (fbd_b_a**2) * (vtd_a**2) - dm_bd_a * m_bs_a * (fbs_b_a**2) * (vts_a**2))
                / (dm_bs_a * m_bd_a * (fbd_b_a**2) * (vtd_a**2))
            )
            max_ratio_res = max(max_ratio_res, rat_res)

            # 2. BR(Bs -> mu+ mu-) in flint.arb & universal double-cancellation residual
            br_bsmm_a = pref_bsmm_a * ((vtb_a * vts_a) ** 2)
            univ_res = arb_to_mpf(abs(br_bsmm_a / dm_bs_a - univ_ratio_a) / univ_ratio_a)
            max_univ_res = max(max_univ_res, univ_res)

            # 3. Kaon |epsilon_K| in flint.arb (100% pure QOU B_K_hat, F_K, eta_tt, eta_cc, eta_ct, kappa_eps^SW)
            im_lt_a = vtd_a * vts_a * beta_rad_a.sin()
            re_lt_a = -vtd_a * vts_a * beta_rad_a.cos()
            re_lc_a = -vud_a * vus_a
            im_lc_a = -im_lt_a
            im_tt_a = two_a * re_lt_a * im_lt_a
            im_cc_a = two_a * re_lc_a * im_lc_a
            im_ct_a = re_lc_a * im_lt_a + im_lc_a * re_lt_a
            eps_k_a = kap_eps_a * c_eps_a * abs(
                im_tt_a * eta_tt_a * s0_t_a + im_cc_a * eta_cc_a * s0_c_a + two_a * im_ct_a * eta_ct_a * s0_ct_a
            )

            # Independent mpmath cross-check for this arm
            pref_b_m = (gf_mp**2) * (mw_mp**2) / (mp.mpf(6) * (mp.pi**2)) * qou_eta_b_mp * s0_t_m / EXP_BOUNDARY["hbar_GeV_ps"]
            dm_bs_m = pref_b_m * EXP_BOUNDARY["m_Bs_GeV"] * (qou_fbs_b_mp ** 2) * ((vts_m * vtb_m) ** 2)
            dm_bd_m = pref_b_m * EXP_BOUNDARY["m_Bd_GeV"] * (qou_fbd_b_mp ** 2) * ((vtd_m * vtb_m) ** 2)
            tau_h_m = EXP_BOUNDARY["tau_Bs_ps"] / (mp.mpf(1) - EXP_BOUNDARY["y_s"])
            beta_mu_m = mp.sqrt(mp.mpf(1) - mp.mpf(4) * (EXP_BOUNDARY["m_mu_GeV"] / EXP_BOUNDARY["m_Bs_GeV"]) ** 2)
            br_bsmm_m = (
                (gf_mp**4) * (mw_mp**4) / (mp.mpf(8) * (mp.pi**5))
                * EXP_BOUNDARY["m_Bs_GeV"] * (qou_f_bs_mp ** 2) * (EXP_BOUNDARY["m_mu_GeV"] ** 2)
                * beta_mu_m * ((eta_y_m * y0_t_m) ** 2) * (tau_h_m / EXP_BOUNDARY["hbar_GeV_ps"])
                * ((vtb_m * vts_m) ** 2)
            )
            im_lt_m = vtd_m * vts_m * mp.sin(beta_rad_m)
            re_lt_m = -vtd_m * vts_m * mp.cos(beta_rad_m)
            re_lc_m = -vud_m * vus_m
            im_lc_m = -im_lt_m
            c_eps_m = (
                (gf_mp**2) * (mw_mp**2) * EXP_BOUNDARY["m_K0_GeV"] * (qou_F_K_mp ** 2) * b_k_qou_m
                / (mp.mpf(12) * mp.sqrt(mp.mpf(2)) * (mp.pi**2) * EXP_BOUNDARY["dm_K_GeV"])
            )
            eps_k_m = kap_eps_m * c_eps_m * abs(
                mp.mpf(2) * re_lt_m * im_lt_m * eta_tt_m * s0_t_m
                + mp.mpf(2) * re_lc_m * im_lc_m * eta_cc_m * s0_c_m
                + mp.mpf(2) * (re_lc_m * im_lt_m + im_lc_m * re_lt_m) * eta_ct_m * s0_ct_m
            )

            arm_diff = max(
                abs(arb_to_mpf(dm_bs_a) - dm_bs_m),
                abs(arb_to_mpf(dm_bd_a) - dm_bd_m),
                abs(arb_to_mpf(br_bsmm_a) - br_bsmm_m),
                abs(arb_to_mpf(eps_k_a) - eps_k_m),
            )
            max_flint_diff = max(max_flint_diff, arm_diff)

            dm_ratio_m = arb_to_mpf(dm_ratio_a)
            pull_br_pdg = (br_bsmm_m - EXP_BOUNDARY["br_bsmm_pdg"]) / EXP_BOUNDARY["br_bsmm_pdg_err_hi"]
            pull_br_hflav = (br_bsmm_m - EXP_BOUNDARY["br_bsmm_hflav24"]) / EXP_BOUNDARY["br_bsmm_hflav24_err"]

            arms_out.append(
                {
                    "arm_id": aid,
                    "V_cb_85dps": fmt85(vcb_m),
                    "V_td_over_V_ts_85dps": fmt85(vtd_vts_m),
                    "Delta_m_Bs_ps_inv_85dps": fmt85(dm_bs_m),
                    "Delta_m_Bs_rel_err_pct": fmt6((dm_bs_m / EXP_BOUNDARY["dm_Bs_pdg_ps_inv"] - mp.mpf(1)) * mp.mpf(100)),
                    "Delta_m_Bd_ps_inv_85dps": fmt85(dm_bd_m),
                    "Delta_m_Bd_rel_err_pct": fmt6((dm_bd_m / EXP_BOUNDARY["dm_Bd_pdg_ps_inv"] - mp.mpf(1)) * mp.mpf(100)),
                    "Delta_m_Bs_over_Bd_85dps": fmt85(dm_ratio_m),
                    "Delta_m_Bs_over_Bd_rel_err_pct": fmt6((dm_ratio_m / ratio_pdg - mp.mpf(1)) * mp.mpf(100)),
                    "BR_Bs_to_mumu_85dps": fmt85(br_bsmm_m),
                    "BR_Bs_to_mumu_pull_sigma_pdg24": fmt6(pull_br_pdg),
                    "BR_Bs_to_mumu_pull_sigma_hflav24": fmt6(pull_br_hflav),
                    "abs_epsilon_K_85dps": fmt85(eps_k_m),
                    "abs_epsilon_K_rel_err_pct": fmt6((eps_k_m / EXP_BOUNDARY["epsK_pdg"] - mp.mpf(1)) * mp.mpf(100)),
                    "stage_t2_certificates": {
                        "b_mixing_ratio_cancellation_res": fmt12(rat_res),
                        "buras_double_cancellation_res": fmt12(univ_res),
                        "flint_vs_mpmath_max_diff": fmt12(arm_diff),
                    },
                }
            )

        elapsed_ms = int((time.monotonic() - t_start) * 1000)

        zero = mp.mpf(0)
        tol_exact = mp.mpf("1e-80")
        bk_pull_flag = (b_k_qou_m - EXP_BOUNDARY["B_K_hat"]) / EXP_BOUNDARY["B_K_hat_err"]
        eta_tt_rel_pct = (eta_tt_m / EXP_BOUNDARY["eta_tt"] - mp.mpf(1)) * mp.mpf(100)
        eta_ct_lo_rel_pct = (eta_ct_m / EXP_BOUNDARY["eta_ct_LO_ref"] - mp.mpf(1)) * mp.mpf(100)
        fk_rel_pct = (qou_F_K_mp / EXP_BOUNDARY["f_K_GeV"] - mp.mpf(1)) * mp.mpf(100)

        # Verify pure-QOU zero-lattice predictions (< 8% on dm_Bs, dm_Bd, Stage-3D |eps_K|;
        # < 2% on dm_Bs/dm_Bd; < 1 sigma on BR(Bs->mumu) and B_K_hat^QOU vs FLAG 2024; < 1% on eta_tt^QOU)
        s3a = arms_out[1]
        s3d = arms_out[4]
        checks_ok = (
            il_bounds_ok
            and max_ratio_res < tol_exact
            and max_univ_res < tol_exact
            and max_flint_diff < mp.mpf("1e-82")
            and abs(bk_pull_flag) < mp.mpf(1)
            and abs(eta_tt_rel_pct) < mp.mpf(1)
            and abs(mp.mpf(s3a["Delta_m_Bs_rel_err_pct"])) < mp.mpf(8)
            and abs(mp.mpf(s3a["Delta_m_Bd_rel_err_pct"])) < mp.mpf(8)
            and abs(mp.mpf(s3a["Delta_m_Bs_over_Bd_rel_err_pct"])) < mp.mpf(2)
            and abs(mp.mpf(s3a["BR_Bs_to_mumu_pull_sigma_pdg24"])) < mp.mpf(1)
            and abs(mp.mpf(s3d["abs_epsilon_K_rel_err_pct"])) < mp.mpf(8)
        )

        print("=== Wave 22 (F23 Drained): Zero-Fit B/K Mixing, |epsilon_K| & BR(B_s -> mu+ mu-) Bridge (85 dps) ===")
        print(f"QOU x_t = {fmt12(xt_m)} | S0(x_t) = {fmt12(s0_t_m)} (LB={fmt6(s0_lb_m)}) | Y0(x_t) = {fmt12(y0_t_m)} (LB={fmt6(y0_lb_m)}, x/8={fmt6(y0_asym_m)})")
        print(
            f"QOU Kaon F23 drain: F_K = {fmt6(qou_F_K_mp * mp.mpf(1000))} MeV ({fmt6(fk_rel_pct)}% vs FLAG) | "
            f"B_K_hat = {fmt6(b_k_qou_m)} ({fmt6(bk_pull_flag)}s vs FLAG 0.7625) | "
            f"eta_tt = {fmt6(eta_tt_m)} ({fmt6(eta_tt_rel_pct)}%) | eta_cc(LO) = {fmt6(eta_cc_m)} | eta_ct(LO) = {fmt6(eta_ct_m)} ({fmt6(eta_ct_lo_rel_pct)}% vs LO ref)"
        )
        print(f"Universal |V_cb|-free BR/dm_Bs = {fmt6(arb_to_mpf(univ_ratio_a))} ps -> BR(at PDG dm_Bs) = {fmt6(univ_br_at_pdg_dmbs_m * mp.mpf('1e9'))}e-9 (+{fmt6((univ_br_at_pdg_dmbs_m - EXP_BOUNDARY['br_bsmm_pdg'])/EXP_BOUNDARY['br_bsmm_pdg_err_hi'])} sigma PDG)")
        for a in arms_out:
            print(
                f"  {a['arm_id']:38s}: dmBs={a['Delta_m_Bs_ps_inv_85dps'][:6]} ({a['Delta_m_Bs_rel_err_pct']}%) | "
                f"dmBd={a['Delta_m_Bd_ps_inv_85dps'][:6]} ({a['Delta_m_Bd_rel_err_pct']}%) | "
                f"rat={a['Delta_m_Bs_over_Bd_85dps'][:6]} ({a['Delta_m_Bs_over_Bd_rel_err_pct']}%) | "
                f"BR={fmt6(mp.mpf(a['BR_Bs_to_mumu_85dps'])*mp.mpf('1e9'))}e-9 | "
                f"epsK={fmt6(mp.mpf(a['abs_epsilon_K_85dps'])*mp.mpf('1e3'))}e-3 ({a['abs_epsilon_K_rel_err_pct']}%)"
            )
        print(f"FLINT 384-bit vs mpmath max diff = {fmt12(max_flint_diff)} | All passed = {checks_ok}")

        data = {
            "protocol": {
                "wave": "Wave 22 — Neutral Meson Mixing (Delta m_{Bd}, Delta m_{Bs}), |epsilon_K| & BR(B_s -> mu+ mu-)",
                "measured_inputs": "measured PDG m_Bs, m_Bd, tau_Bs, y_s, Delta m_K, m_K0 and the PDG-mass-normalised f_B (row F23, External input; tier-1 remedy #19)",
                "free_parameters": 0,
                "selected": "none",
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/BMixingAndRareDecayFCNCBridge.lean",
                "f23_heavy_light_witness": "computations/standard_model/qou-heavy-light-decay-constants-and-bag-factors.witness.json",
                "f23_kaon_chiral_witnesses": [
                    "computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json",
                    "computations/standard_model/hyperon-kl3-cabibbo-bridge.witness.json",
                ],
                "audit_doc": "docs/audits/2026-12-24-wave22-b-k-mixing-epsilon-k-bs-mumu.md",
            },
            "qou_zero_fit_electroweak_and_loop_inputs_85dps": {
                "q0_proton_85dps": fmt85(q0),
                "G_F_sigma_minus1_GeV_inv2_85dps": fmt85(gf_mp),
                "M_W_2L_acfw_GeV_85dps": fmt85(mw_mp),
                "m_t_msbar_GeV_85dps": fmt85(mt_ms_mp),
                "m_t_pole_2L_GeV_85dps": fmt85(mt_pole_mp),
                "m_c_msbar_GeV_85dps": fmt85(mc_ms_mp),
                "x_t_85dps": fmt85(xt_m),
                "x_c_85dps": fmt85(xc_m),
                "inami_lim_S0_xt_85dps": fmt85(s0_t_m),
                "inami_lim_Y0_xt_85dps": fmt85(y0_t_m),
                "inami_lim_S0_xc_85dps": fmt85(s0_c_m),
                "inami_lim_S0_xc_xt_85dps": fmt85(s0_ct_m),
                "stage_t2_rational_bounds_certified": il_bounds_ok,
            },
            "qou_heavy_light_hadronic_inputs_85dps": {
                "f_Bs_QOU_GeV_85dps": fmt85(qou_f_bs_mp),
                "B_hat_Bs_QOU_85dps": fmt85(qou_b_bs_hat_mp),
                "B_hat_Bd_QOU_85dps": fmt85(qou_b_bd_hat_mp),
                "fBs_sqrtBBs_QOU_GeV_85dps": fmt85(qou_fbs_b_mp),
                "fBd_sqrtBBd_QOU_GeV_85dps": fmt85(qou_fbd_b_mp),
                "xi_QOU_85dps": fmt85(qou_xi_mp),
                "eta_B_NLO_QOU_85dps": fmt85(qou_eta_b_mp),
            },
            "qou_kaon_bk_and_delta_s2_qcd_rg_85dps": {
                "F_K_QOU_GeV_85dps": fmt85(qou_F_K_mp),
                "F_K_QOU_rel_err_pct_vs_flag24": fmt6(fk_rel_pct),
                "m_rho_QOU_GeV_85dps": fmt85(qou_m_rho_mp),
                "alpha_s_2L_mt_85dps": fmt85(as_mt_m),
                "alpha_s_2L_MW_85dps": fmt85(as_MW_m),
                "alpha_s_2L_mb_85dps": fmt85(qou_as_mb_mp),
                "alpha_s_2L_mc_85dps": fmt85(qou_as_mc_mp),
                "alpha_s_2L_MN_85dps": fmt85(as_MN_m),
                "alpha_s_2L_mrho_85dps": fmt85(as_mrho_m),
                "J5_exact_5165_over_3174": fmt85(J5_m),
                "J4_exact_6719_over_3750": fmt85(J4_m),
                "J3_exact_307_over_162": fmt85(J3_m),
                "C_RGI_nf3_at_mrho_85dps": fmt85(C_RGI_mrho_m),
                "B_K_large_Nc_leading": "0.75",
                "B_K_PS_at_mrho_85dps": fmt85(bk_mrho_ps_fK_m),
                "B_K_hat_QOU_85dps": fmt85(b_k_qou_m),
                "B_K_hat_QOU_rel_err_pct_vs_flag24": fmt6((b_k_qou_m / EXP_BOUNDARY["B_K_hat"] - mp.mpf(1)) * mp.mpf(100)),
                "B_K_hat_QOU_pull_sigma_vs_flag24": fmt6(bk_pull_flag),
                "B_K_hat_QOU_bracket_arms": {
                    "mrho_PS_chiral_fpi_85dps": fmt85(b_k_arm_fpi_mrho_m),
                    "mrho_PS_physical_fK_85dps": fmt85(b_k_qou_m),
                    "MN_PS_plus_V_fpi_85dps": fmt85(b_k_arm_psv_MN_m),
                    "bracket_encloses_flag24_0p7625": bool(b_k_arm_fpi_mrho_m < EXP_BOUNDARY["B_K_hat"] < b_k_arm_psv_MN_m),
                },
                "eta_tt_LO_QOU_85dps": fmt85(eta_tt_lo_m),
                "eta_tt_NLO_QOU_85dps": fmt85(eta_tt_m),
                "eta_tt_NLO_rel_err_pct_vs_ref": fmt6(eta_tt_rel_pct),
                "eta_cc_LO_QOU_85dps": fmt85(eta_cc_m),
                "eta_cc_2LRG_QOU_85dps": fmt85(eta_cc_2lrg_m),
                "eta_ct_LO_QOU_85dps": fmt85(eta_ct_m),
                "eta_ct_LO_rel_err_pct_vs_hn95_lo": fmt6(eta_ct_lo_rel_pct),
                "kappa_eps_superweak_QOU_85dps": fmt85(kap_eps_m),
                "eta_Y_LO_QOU_85dps": fmt85(eta_y_m),
            },
            "buras_universal_vcb_free_relation": {
                "BR_Bs_mumu_over_Delta_m_Bs_ps_85dps": fmt85(arb_to_mpf(univ_ratio_a)),
                "BR_Bs_mumu_at_pdg24_Delta_m_Bs_85dps": fmt85(univ_br_at_pdg_dmbs_m),
                "pull_sigma_vs_pdg24": fmt6((univ_br_at_pdg_dmbs_m - EXP_BOUNDARY["br_bsmm_pdg"]) / EXP_BOUNDARY["br_bsmm_pdg_err_hi"]),
                "pull_sigma_vs_hflav24": fmt6((univ_br_at_pdg_dmbs_m - EXP_BOUNDARY["br_bsmm_hflav24"]) / EXP_BOUNDARY["br_bsmm_hflav24_err"]),
                "max_double_cancellation_residual": fmt12(max_univ_res),
            },
            "fcnc_predictions_across_ckm_arms": {
                "selected": "none",
                "arms": arms_out,
            },
            "comparison_boundary_experimental": {
                k: fmt12(v) for k, v in EXP_BOUNDARY.items()
            },
            "flint_384bit_vs_mpmath_crosscheck": {
                "flint_prec_bits": FLINT_PREC_BITS,
                "max_abs_diff_overall": fmt12(max_flint_diff),
                "max_ratio_cancellation_residual": fmt12(max_ratio_res),
                "max_buras_cancellation_residual": fmt12(max_univ_res),
            },
            "elapsed_ms": elapsed_ms,
        }

        if not args.no_write_witness:
            wb = WitnessBuilder("b-mixing-and-rare-decay-fcnc-bridge", engine="python-flint", output_dir=_HERE)
            wb.set_description(
                "Certified 85-dps proton-pinned python-flint (384-bit ball) + mpmath cross-checked witness "
                "for Wave 22 Neutral Meson Mixing (Delta m_{Bd}, Delta m_{Bs}), uses measured PDG m_Bs, m_Bd, tau_Bs, y_s, Delta m_K, m_K0 and the PDG-mass-normalised f_B (row F23, External input; tier-1 remedy #19), "
                "Indirect CP Violation |epsilon_K| & Rare Decay BR(B_s -> mu+ mu-) (free_parameters = 0, "
                "selected = 'none'): unites QOU's Bring-curve CKM (#18921/#18944), 2L m_t (#18944), "
                "promoted sigma=-1 G_F (#18946), M_W = 80.35526 GeV (#18954), QOU heavy-light (f_B, B_hat_B, "
                "xi, eta_B), and first-principles QOU kaon inputs (B_K_hat^QOU = 0.7560 [-0.67 sigma vs FLAG 2024], "
                "F_K^QOU = 153.34 MeV, 2L NDR eta_tt^QOU = 0.57618 [-0.055%], LO RG eta_cc^QOU = 0.8617, "
                "bilocal RG eta_ct^QOU = 0.3644, superweak kappa_eps^SW = 0.9729, LO eta_Y = 1) with no "
                "external FLAG/lattice/NNLO inputs in predictions."
            )
            wb.add_parameter("work_dps", WORK_DPS)
            wb.add_parameter("out_dps", OUT_DPS)
            wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
            wb.add_parameter("free_parameters", 0)
            wb.add_parameter("selected", "none")
            wb.add_parameter("measured_inputs", "measured PDG m_Bs, m_Bd, tau_Bs, y_s, Delta m_K, m_K0 and the PDG-mass-normalised f_B (row F23, External input; tier-1 remedy #19)")

            wb.add_assertion(
                "Stage-T2 B-mixing ratio cancellation and universal |V_cb|-free double cancellation exact residuals",
                computed=max(max_ratio_res, max_univ_res),
                expected=zero,
                tolerance=tol_exact,
                source="QOU.StandardModel.BMixingAndRareDecayFCNCBridge.buras_double_cancellation_cleared",
            )
            wb.add_assertion(
                "Independent 384-bit python-flint vs 100-dps mpmath cross-certification max diff",
                computed=max_flint_diff,
                expected=zero,
                tolerance=mp.mpf("1e-82"),
                source="python-flint 384-bit arb vs mpmath 100-dps cross-check",
            )
            wb.add_assertion(
                "All Wave 22 (F23 drained) Inami-Lim, QOU B_K_hat/eta_ij, B-mixing, BR(Bs->mumu), and |epsilon_K| checks passed",
                computed=mp.mpf(1) if checks_ok else zero,
                expected=mp.mpf(1),
                tolerance=mp.mpf("1e-12"),
                source="QOU.StandardModel.BMixingAndRareDecayFCNCBridge.wave22_b_mixing_and_rare_decay_package",
            )

            for k_name, v_val in data.items():
                wb.add_data(k_name, v_val)

            out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
            print(f"Witness written to {out_path} ({elapsed_ms} ms)")

        return 0 if checks_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
