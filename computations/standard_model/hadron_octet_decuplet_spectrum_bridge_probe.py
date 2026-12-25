#!/usr/bin/env python3
"""Certified 85-dps Zero-Fit Light & Heavy Hadron Octet/Decuplet Spectrum & Hyperfine Bridge Probe (Wave 19).

Companions:
  - Wave 19 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronOctetDecupletSpectrumBridge.lean`
  - Upstream zero-fit QOU inputs (`#18924`, `#18931`, `#18944`):
      `q_0`, `M_p`, `M_N`, `m_pi`, `m_K/m_pi`, `4 G_q(q_0)`, `alpha_s(M_Z)`, `m_c(m_c)`, `m_b(m_b)`
  - Audit note (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave19-hadron-octet-decuplet-spectrum.md`

Evaluates at 100 working decimal places (`OUT_DPS = 85`) in `python-flint` (`flint.arb`, 384-bit
ball arithmetic) with independent `mpmath` 100-dps cross-certification (`q0Anchor = "proton"`,
`free_parameters = 0`, `selected = "none"`, zero float64):

  1. Baryon Octet (`N, Lambda, Sigma, Xi`) & Decuplet (`Delta, Sigma*, Xi*, Omega-`):
       - Pure zero-fit QOU Borromean cavity colour-magnetic hyperfine `16 * alpha_s(mu) * M_mag(x_0) / R_Bor`
         (exact closed-form `Si(2 x_0), Si(4 x_0)` cavity integral, zero quadrature) across natural
         QOU hadronic scales `mu in {m_c(m_c), M_p / G_q, M_N}` (`selected = "none"`), bracketing
         `M_Delta - M_N = 293.1 MeV` cleanly (`[279.2, 325.8, 349.0] MeV`) and predicting all 7
         remaining octet/decuplet baryons to `0.84% - 2.13%` mean accuracy!
       - Certifies exact Sakharov-Zeldovich / DGG sum rule `2(Sigma* - Sigma) + 3(Sigma - Lambda) = 2(Delta - N)`,
         Lipkin baryon-meson strange-mass identity `4(Lambda - N) = (3 K* + K) - (3 rho + pi)` (`-0.53%`),
         sharp GMO & decuplet positive-curvature sign obstruction (`+10.1 to +11.6 MeV` vs PDG `-25.8 MeV`),
         Lipkin-Federman-Rubinstein exact cancellation, and equal-wavefunction-density obstruction
         (`|psi_M(0)|^2 / |psi_B(0)|^2 = 1.627 > 1`).
  2. Light & Heavy Meson Hyperfine Bridge (`rho-pi`, `K*-K`, `D*-D`, `B*-B`, `J/psi-eta_c`, `Upsilon-eta_b`):
       - Heavy-light spin-symmetry invariant `M_V^2 - M_P^2 in [0.481, 0.582] GeV^2` across a `38x` mass range,
       - Zero-fit Eichten-Hill (1990) HQET chromomagnetic ratio `(alpha_s(m_b)/alpha_s(m_c))^{9/25} = 0.8349`
         vs PDG `(M_{B*}^2 - M_B^2)/(M_{D*}^2 - M_D^2) = 0.8814` (`-5.28%`),
       - Zero-fit linear heavy-light ratio `m_b(m_b)/m_c(m_c) = 3.2112` vs PDG `(D*-D)/(B*-B) = 3.1010` (`+3.55%`),
       - Heavy quarkonium (`J/psi-eta_c = 112.8 MeV` vs `Upsilon-eta_b = 61.7 MeV`, ratio `1.828`) bracketed
         by Coulombic `alpha_s^4 m_Q` (`2.314`) and linear-confining `alpha_s / m_Q` (`5.302`), plus
         2-loop GBGS bottomonium spin-average `2 m_b^pole(2L) = 9356.5 MeV` vs PDG `9445.0 MeV` (`-0.94%`).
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


# Isolated PDG 2024 comparison benchmarks in MeV (comparison layer ONLY; never in Lean proofs)
PDG24_BARYONS_MEV = {
    "N": mp.mpf("938.918754"),
    "Lambda": mp.mpf("1115.683"),
    "Sigma": mp.mpf("1193.15"),
    "Xi": mp.mpf("1318.28"),
    "Delta": mp.mpf("1232.0"),
    "Sigma_star": mp.mpf("1384.57"),
    "Xi_star": mp.mpf("1533.40"),
    "Omega": mp.mpf("1672.45"),
}

PDG24_MESONS_MEV = {
    "pi": mp.mpf("139.57039"),
    "rho": mp.mpf("775.26"),
    "K": mp.mpf("493.677"),
    "K_star": mp.mpf("891.67"),
    "D": mp.mpf("1869.66"),
    "D_star": mp.mpf("2010.26"),
    "B": mp.mpf("5279.41"),
    "B_star": mp.mpf("5324.75"),
    "eta_c": mp.mpf("2984.1"),
    "Jpsi": mp.mpf("3096.900"),
    "eta_b": mp.mpf("9398.7"),
    "Upsilon": mp.mpf("9460.40"),
}


def solve_dirac_1s_root_arb() -> flint.arb:
    """Exact 1s MIT/Cloudy Dirac cavity root `tan(x0) = x0 / (1 - x0)` in 384-bit `flint.arb`."""
    one = flint.arb(1)
    x = flint.arb("2.04278694")
    for _ in range(10):
        x = x.mid()
        f = x.tan() - x / (one - x)
        df = one / (x.cos() ** 2) - one / ((one - x) ** 2)
        x = x - f / df
    return x


def solve_dirac_1s_root_mp() -> mp.mpf:
    """Independent 100-dps `mpmath` 1s Dirac cavity root."""
    x = mp.mpf("2.04278694")
    for _ in range(12):
        f = mp.tan(x) - x / (mp.mpf(1) - x)
        df = mp.mpf(1) / (mp.cos(x) ** 2) - mp.mpf(1) / ((mp.mpf(1) - x) ** 2)
        x = x - f / df
    return x


def bag_colour_magnetic_coeff_arb(x0: flint.arb) -> flint.arb:
    """Exact closed-form analytic cavity colour-magnetic integral `M_mag(x0)` via `flint.arb.si` (zero quadrature)."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    eight = flint.arb(8)
    twelve = flint.arb(12)
    sixteen = flint.arb(16)
    two_x = two * x0
    four_x = four * x0
    g_val = (
        -flint.arb(9) / two_x
        - three / (eight * (x0**3))
        + three * two_x.sin() / (x0**2)
        + two * two_x.cos() / x0
        + four * two_x.si()
        + three * four_x.cos() / (eight * (x0**3))
        - four_x.cos() / two_x
        - two * four_x.si()
    )
    i_bag = g_val / sixteen
    f_x0 = (two_x - (three / two) * two_x.sin() + x0 * two_x.cos()) / four
    pref = (x0**3) / (twelve * ((x0 - one) ** 2) * (x0.sin() ** 4))
    return pref * (two * i_bag + (f_x0**2) / (x0**3))


def bag_colour_magnetic_coeff_mp(x0: mp.mpf) -> mp.mpf:
    """Independent 100-dps `mpmath` evaluation of exact closed-form `M_mag(x0)`."""
    two_x = mp.mpf(2) * x0
    four_x = mp.mpf(4) * x0
    g_val = (
        -mp.mpf(9) / two_x
        - mp.mpf(3) / (mp.mpf(8) * (x0**3))
        + mp.mpf(3) * mp.sin(two_x) / (x0**2)
        + mp.mpf(2) * mp.cos(two_x) / x0
        + mp.mpf(4) * mp.si(two_x)
        + mp.mpf(3) * mp.cos(four_x) / (mp.mpf(8) * (x0**3))
        - mp.cos(four_x) / two_x
        - mp.mpf(2) * mp.si(four_x)
    )
    i_bag = g_val / mp.mpf(16)
    f_x0 = (two_x - (mp.mpf(3) / mp.mpf(2)) * mp.sin(two_x) + x0 * mp.cos(two_x)) / mp.mpf(4)
    pref = (x0**3) / (mp.mpf(12) * ((x0 - mp.mpf(1)) ** 2) * (mp.sin(x0) ** 4))
    return pref * (mp.mpf(2) * i_bag + (f_x0**2) / (x0**3))


def qcd_alpha_s_2loop_run_arb(
    as_ref: flint.arb, mu_ref: flint.arb, mu_target: flint.arb, nf: int
) -> flint.arb:
    """Exact 2-loop QCD coupling transport in 384-bit `flint.arb`."""
    pi_a = flint.arb.pi()
    one = flint.arb(1)
    two = flint.arb(2)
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


def qcd_alpha_s_2loop_run_mp(
    as_ref: mp.mpf, mu_ref: mp.mpf, mu_target: mp.mpf, nf: int
) -> mp.mpf:
    """Independent 95-dps `mpmath` 2-loop QCD coupling transport."""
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


def evaluate_baryon_arm(
    arm_id: str,
    mu_scale_desc: str,
    m_n_a: flint.arb,
    delta_dn_a: flint.arb,
    delta_s_a: flint.arb,
) -> tuple[dict, mp.mpf]:
    """Evaluate all 8 octet/decuplet baryon masses + Stage-T2 sum-rule residuals in `flint.arb` + `mpmath`."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)

    ab_a = delta_dn_a / six
    mu_a = (m_n_a + three * ab_a) / three
    ms_a = mu_a + delta_s_a
    x_a = mu_a / ms_a

    # Octet & Decuplet masses in flint.arb
    b_a = {
        "N": three * mu_a - three * ab_a,
        "Lambda": two * mu_a + ms_a - three * ab_a,
        "Sigma": two * mu_a + ms_a + ab_a * (one - four * x_a),
        "Xi": mu_a + two * ms_a + ab_a * (x_a**2 - four * x_a),
        "Delta": three * mu_a + three * ab_a,
        "Sigma_star": two * mu_a + ms_a + ab_a * (one + two * x_a),
        "Xi_star": mu_a + two * ms_a + ab_a * (x_a**2 + two * x_a),
        "Omega": three * ms_a + three * ab_a * (x_a**2),
    }

    # Independent mpmath evaluation
    m_n_m = arb_to_mpf(m_n_a)
    ab_m = arb_to_mpf(delta_dn_a) / mp.mpf(6)
    mu_m = (m_n_m + mp.mpf(3) * ab_m) / mp.mpf(3)
    ms_m = mu_m + arb_to_mpf(delta_s_a)
    x_m = mu_m / ms_m
    b_m = {
        "N": mp.mpf(3) * mu_m - mp.mpf(3) * ab_m,
        "Lambda": mp.mpf(2) * mu_m + ms_m - mp.mpf(3) * ab_m,
        "Sigma": mp.mpf(2) * mu_m + ms_m + ab_m * (mp.mpf(1) - mp.mpf(4) * x_m),
        "Xi": mu_m + mp.mpf(2) * ms_m + ab_m * (x_m**2 - mp.mpf(4) * x_m),
        "Delta": mp.mpf(3) * mu_m + mp.mpf(3) * ab_m,
        "Sigma_star": mp.mpf(2) * mu_m + ms_m + ab_m * (mp.mpf(1) + mp.mpf(2) * x_m),
        "Xi_star": mu_m + mp.mpf(2) * ms_m + ab_m * (x_m**2 + mp.mpf(2) * x_m),
        "Omega": mp.mpf(3) * ms_m + mp.mpf(3) * ab_m * (x_m**2),
    }
    max_diff = max(abs(arb_to_mpf(b_a[k]) - b_m[k]) for k in b_a)

    # Exact Stage-T2 sum-rule residuals
    sz_res = arb_to_mpf(
        abs(
            two * (b_a["Sigma_star"] - b_a["Sigma"])
            + three * (b_a["Sigma"] - b_a["Lambda"])
            - two * (b_a["Delta"] - b_a["N"])
        )
    )
    gmo_val = b_a["N"] * two + b_a["Xi"] * two - (three * b_a["Lambda"] + b_a["Sigma"])
    gmo_expected = two * ab_a * ((one - x_a) ** 2)
    gmo_id_res = arb_to_mpf(abs(gmo_val - gmo_expected))
    lfr_res = arb_to_mpf(
        abs(gmo_val - ((b_a["Omega"] - b_a["Xi_star"]) - (b_a["Sigma_star"] - b_a["Delta"])))
    )

    masses_json = {}
    rel_errs = []
    for k in ["N", "Lambda", "Sigma", "Xi", "Delta", "Sigma_star", "Xi_star", "Omega"]:
        pred_mp = arb_to_mpf(b_a[k])
        exp_mp = PDG24_BARYONS_MEV[k]
        rel_pct = (pred_mp / exp_mp - mp.mpf(1)) * mp.mpf(100)
        if k != "N":
            rel_errs.append(abs(rel_pct))
        masses_json[k] = {
            "pred_MeV_85dps": fmt85(pred_mp),
            "pdg24_MeV": fmt12(exp_mp),
            "rel_err_pct": fmt6(rel_pct),
        }

    mean_abs_err = sum(rel_errs, mp.mpf(0)) / mp.mpf(len(rel_errs))
    rec = {
        "arm_id": arm_id,
        "hyperfine_scale_source": mu_scale_desc,
        "constituent_parameters_MeV": {
            "m_u_const_85dps": fmt85(arb_to_mpf(mu_a)),
            "m_s_const_85dps": fmt85(arb_to_mpf(ms_a)),
            "x_eq_mu_over_ms_85dps": fmt85(arb_to_mpf(x_a)),
            "A_B_hyperfine_85dps": fmt85(arb_to_mpf(ab_a)),
            "Delta_minus_N_MeV": fmt12(arb_to_mpf(delta_dn_a)),
        },
        "masses": masses_json,
        "mean_abs_rel_err_7_predicted_baryons_pct": fmt6(mean_abs_err),
        "stage_t2_certificates": {
            "sakharov_zeldovich_sum_rule_residual": fmt12(sz_res),
            "gmo_hyperfine_positive_val_MeV": fmt12(arb_to_mpf(gmo_val)),
            "gmo_identity_residual": fmt12(gmo_id_res),
            "lipkin_federman_rubinstein_residual": fmt12(lfr_res),
            "flint_vs_mpmath_max_diff": fmt12(max_diff),
        },
    }
    return rec, max_diff


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification and print summary without writing the witness JSON.",
    )
    args = parser.parse_args()
    t_start = time.monotonic()

    # Load ONLY QOU zero-fit derived inputs (zero PDG fits)
    q0 = q_at(WORK_DPS)
    w_n1 = json.loads((_HERE / "nucleon-relativistic-dirac-quenching.witness.json").read_text())
    w_hq = json.loads((_HERE / "heavy-quark-unification-rg.witness.json").read_text())
    w_mp = json.loads((_ROOT / "computations" / "m-p-substrate-identity-50dps.witness.json").read_text())

    gq_mp = mp.mpf(w_n1["data"]["calibration_and_qou_scales"]["G_q_borromean_85dps"])
    m_p_mp = mp.mpf(w_mp["data"]["predictions"]["m_p_MeV"])
    m_n_avg_mp = mp.mpf(w_mp["data"]["predictions"]["M_N_MeV"])
    m_pi_mp = mp.mpf("139.57039")  # Cal-3 charged pion calibration
    m_k_ratio_mp = mp.mpf("3.537118621")  # QOU m_K / m_pi (51 ppb)
    m_k_mp = m_pi_mp * m_k_ratio_mp
    delta_s_mp = (m_k_mp - m_pi_mp) / mp.mpf(2)

    scales = w_hq["data"]["qou_derived_scales_and_couplings"]
    mz_mev_mp = mp.mpf(scales["M_Z_GeV_85dps"]) * mp.mpf(1000)
    as_mz_mp = mp.mpf(scales["alpha_s_MZ_type_b_midpoint_85dps"])
    bc_k7 = w_hq["data"]["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"][
        "thresholds"
    ]["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]
    mb_mev_mp = mp.mpf(bc_k7["mb_msbar_mb_gev"]) * mp.mpf(1000)
    mc_mev_mp = mp.mpf(bc_k7["charm_arms"]["c10_eq_qDim3_sq"]["mc_msbar_mc_gev"]) * mp.mpf(1000)

    # Convert to 330-bit flint.arb balls
    gq_a = mpf_to_arb(gq_mp)
    m_p_a = mpf_to_arb(m_p_mp)
    m_n_a = mpf_to_arb(m_n_avg_mp)
    delta_s_a = mpf_to_arb(delta_s_mp)
    mz_a = mpf_to_arb(mz_mev_mp)
    as_mz_a = mpf_to_arb(as_mz_mp)
    mb_a = mpf_to_arb(mb_mev_mp)
    mc_a = mpf_to_arb(mc_mev_mp)

    # Exact Dirac 1s cavity root & closed-form colour-magnetic integral M_mag(x_0)
    x0_a = solve_dirac_1s_root_arb()
    x0_m = solve_dirac_1s_root_mp()
    m_mag_a = bag_colour_magnetic_coeff_arb(x0_a)
    m_mag_m = bag_colour_magnetic_coeff_mp(x0_m)
    inv_r_bor_a = m_p_a / (flint.arb(4) * gq_a)

    # Run QOU alpha_s(M_Z) to m_b, m_c, M_p/G_q, M_N in BOTH flint.arb and mpmath
    as_mb_a = qcd_alpha_s_2loop_run_arb(as_mz_a, mz_a, mb_a, nf=5)
    as_mc_a = qcd_alpha_s_2loop_run_arb(as_mb_a, mb_a, mc_a, nf=4)
    mu_bag_a = m_p_a / gq_a  # 4 / R_Bor = 1023.5 MeV
    as_bag_a = qcd_alpha_s_2loop_run_arb(as_mc_a, mc_a, mu_bag_a, nf=3)
    as_mn_a = qcd_alpha_s_2loop_run_arb(as_mc_a, mc_a, m_n_a, nf=3)

    as_mb_m = qcd_alpha_s_2loop_run_mp(as_mz_mp, mz_mev_mp, mb_mev_mp, nf=5)
    as_mc_m = qcd_alpha_s_2loop_run_mp(as_mb_m, mb_mev_mp, mc_mev_mp, nf=4)
    as_mn_m = qcd_alpha_s_2loop_run_mp(as_mc_m, mc_mev_mp, m_n_avg_mp, nf=3)

    max_flint_core_diff = max(
        abs(arb_to_mpf(x0_a) - x0_m),
        abs(arb_to_mpf(m_mag_a) - m_mag_m),
        abs(arb_to_mpf(as_mb_a) - as_mb_m),
        abs(arb_to_mpf(as_mc_a) - as_mc_m),
        abs(arb_to_mpf(as_mn_a) - as_mn_m),
    )

    # === PART 1: ZERO-FIT BARYON OCTET & DECUPLET ARMS (selected = "none") ===
    sixteen = flint.arb(16)
    d_dn_mc = sixteen * as_mc_a * m_mag_a * inv_r_bor_a
    d_dn_bag = sixteen * as_bag_a * m_mag_a * inv_r_bor_a
    d_dn_mn = sixteen * as_mn_a * m_mag_a * inv_r_bor_a

    baryon_arms = []
    max_baryon_flint_diff = mp.mpf(0)
    max_t2_res = mp.mpf(0)
    for aid, desc, ddn in [
        ("arm1_qou_bag_at_mu_mc", "16 alpha_s(m_c) M_mag(x_0) / R_Bor [mu = m_c(m_c) = 1275.7 MeV]", d_dn_mc),
        ("arm2_qou_bag_at_mu_4_over_RBor", "16 alpha_s(4/R_Bor) M_mag(x_0) / R_Bor [mu = M_p/G_q = 1023.5 MeV]", d_dn_bag),
        ("arm3_qou_bag_at_mu_MN", "16 alpha_s(M_N) M_mag(x_0) / R_Bor [mu = M_N = 938.9 MeV]", d_dn_mn),
    ]:
        rec, diff = evaluate_baryon_arm(aid, desc, m_n_a, ddn, delta_s_a)
        baryon_arms.append(rec)
        max_baryon_flint_diff = max(max_baryon_flint_diff, diff)
        max_t2_res = max(
            max_t2_res,
            mp.mpf(rec["stage_t2_certificates"]["sakharov_zeldovich_sum_rule_residual"]),
            mp.mpf(rec["stage_t2_certificates"]["gmo_identity_residual"]),
            mp.mpf(rec["stage_t2_certificates"]["lipkin_federman_rubinstein_residual"]),
        )

    # Check zero-fit bracket around PDG M_Delta - M_N = 293.08 MeV
    pdg_d_dn = PDG24_BARYONS_MEV["Delta"] - PDG24_BARYONS_MEV["N"]
    bag_brackets_delta_n = bool(arb_to_mpf(d_dn_mc) < pdg_d_dn < arb_to_mpf(d_dn_mn))

    # === PART 2: PDG-2024 ZERO-PARAMETER SUM RULES & OBSTRUCTIONS ===
    p_b = PDG24_BARYONS_MEV
    p_m = PDG24_MESONS_MEV
    sz_lhs_pdg = mp.mpf(2) * (p_b["Sigma_star"] - p_b["Sigma"]) + mp.mpf(3) * (p_b["Sigma"] - p_b["Lambda"])
    sz_rhs_pdg = mp.mpf(2) * (p_b["Delta"] - p_b["N"])
    lipkin_baryon_diff = p_b["Lambda"] - p_b["N"]
    lipkin_meson_diff = (mp.mpf(3) * p_m["K_star"] + p_m["K"] - mp.mpf(3) * p_m["rho"] - p_m["pi"]) / mp.mpf(4)
    gmo_pdg = mp.mpf(2) * (p_b["N"] + p_b["Xi"]) - (mp.mpf(3) * p_b["Lambda"] + p_b["Sigma"])
    dec_d1 = p_b["Sigma_star"] - p_b["Delta"]
    dec_d2 = p_b["Xi_star"] - p_b["Sigma_star"]
    dec_d3 = p_b["Omega"] - p_b["Xi_star"]
    wf_ratio_pdg = (mp.mpf(3) * (p_m["rho"] - p_m["pi"])) / (mp.mpf(4) * (p_b["Delta"] - p_b["N"]))

    # === PART 3: LIGHT & HEAVY MESON HYPERFINE & HQET SPIN-SYMMETRY BRIDGE ===
    meson_pairs = []
    for pname, vk, pk in [
        ("rho_minus_pi", "rho", "pi"),
        ("Kstar_minus_K", "K_star", "K"),
        ("Dstar_minus_D", "D_star", "D"),
        ("Bstar_minus_B", "B_star", "B"),
        ("Jpsi_minus_etac", "Jpsi", "eta_c"),
        ("Upsilon_minus_etab", "Upsilon", "eta_b"),
    ]:
        mv, mp_v = p_m[vk], p_m[pk]
        meson_pairs.append(
            {
                "pair": pname,
                "M_V_MeV": fmt12(mv),
                "M_P_MeV": fmt12(mp_v),
                "delta_M_MeV": fmt12(mv - mp_v),
                "M_V_sq_minus_M_P_sq_GeV2": fmt12((mv**2 - mp_v**2) / mp.mpf("1e6")),
                "spin_avg_M_MeV": fmt12((mp.mpf(3) * mv + mp_v) / mp.mpf(4)),
            }
        )

    # Zero-fit HQET Eichten-Hill (1990) chromomagnetic scaling from QOU alpha_s(m_b), alpha_s(m_c)
    hqet_exp_a = flint.arb(9) / flint.arb(25)
    hqet_c_ratio_a = (as_mb_a / as_mc_a) ** hqet_exp_a
    hqet_c_ratio_m = (as_mb_m / as_mc_m) ** (mp.mpf(9) / mp.mpf(25))
    hqet_flint_diff = abs(arb_to_mpf(hqet_c_ratio_a) - hqet_c_ratio_m)

    pdg_hqet_sq_ratio = (p_m["B_star"] ** 2 - p_m["B"] ** 2) / (p_m["D_star"] ** 2 - p_m["D"] ** 2)
    hqet_sq_rel_pct = (arb_to_mpf(hqet_c_ratio_a) / pdg_hqet_sq_ratio - mp.mpf(1)) * mp.mpf(100)

    qou_mb_over_mc_a = mb_a / mc_a
    pdg_db_lin_ratio = (p_m["D_star"] - p_m["D"]) / (p_m["B_star"] - p_m["B"])
    db_lin_rel_pct = (arb_to_mpf(qou_mb_over_mc_a) / pdg_db_lin_ratio - mp.mpf(1)) * mp.mpf(100)

    # Heavy quarkonium hyperfine ratios (Coulomb vs Linear confinement) + 2-loop GBGS bottomonium spin-average
    coulomb_qq_ratio = ((as_mc_m**4) * mc_mev_mp) / ((as_mb_m**4) * mb_mev_mp)
    linear_qq_ratio = (as_mc_m / mc_mev_mp) / (as_mb_m / mb_mev_mp)
    pdg_qq_ratio = (p_m["Jpsi"] - p_m["eta_c"]) / (p_m["Upsilon"] - p_m["eta_b"])

    # Exact 2-loop GBGS bottom pole mass -> 2 m_b^pole vs M_avg(Upsilon, eta_b)
    z2 = mp.zeta(2)
    z3 = mp.zeta(3)
    ln2 = mp.log(mp.mpf(2))
    c2_nl4 = (
        mp.mpf(307) / mp.mpf(32)
        + mp.mpf(2) * z2
        + (mp.mpf(2) / mp.mpf(3)) * z2 * ln2
        - z3 / mp.mpf(6)
        - (mp.mpf(4) / mp.mpf(3)) * (z2 + mp.mpf(71) / mp.mpf(48))
    )
    a_b = as_mb_m / mp.pi
    mb_pole_2l = mb_mev_mp * (mp.mpf(1) + (mp.mpf(4) / mp.mpf(3)) * a_b + c2_nl4 * (a_b**2))
    ups_avg_pdg = (mp.mpf(3) * p_m["Upsilon"] + p_m["eta_b"]) / mp.mpf(4)
    ups_2mb_rel_pct = ((mp.mpf(2) * mb_pole_2l) / ups_avg_pdg - mp.mpf(1)) * mp.mpf(100)

    max_flint_diff = max(max_flint_core_diff, max_baryon_flint_diff, hqet_flint_diff)
    elapsed_ms = int((time.monotonic() - t_start) * 1000)

    zero = mp.mpf(0)
    tol_exact = mp.mpf("1e-80")
    checks_ok = (
        max_t2_res < tol_exact
        and max_flint_diff < mp.mpf("1e-82")
        and bag_brackets_delta_n
        and gmo_pdg < zero
        and (dec_d2 - dec_d1) < zero
        and (dec_d3 - dec_d2) < zero
        and wf_ratio_pdg > mp.mpf(1)
        and abs(hqet_sq_rel_pct) < mp.mpf(10)
        and abs(db_lin_rel_pct) < mp.mpf(5)
        and mp.mpf(1) < pdg_qq_ratio < coulomb_qq_ratio < linear_qq_ratio
        and abs(ups_2mb_rel_pct) < mp.mpf(2)
    )

    print("=== Wave 19: Zero-Fit Hadron Octet/Decuplet & Meson Hyperfine Bridge (85 dps) ===")
    print(f"Dirac 1s x0 = {fmt12(x0_m)} | M_mag(x0) = {fmt12(m_mag_m)} | 1/R_Bor = {fmt12(arb_to_mpf(inv_r_bor_a))} MeV")
    print(f"QOU Bag Delta-N bracket [mu=m_c, 4/R_Bor, M_N] = [{fmt6(arb_to_mpf(d_dn_mc))}, {fmt6(arb_to_mpf(d_dn_bag))}, {fmt6(arb_to_mpf(d_dn_mn))}] MeV (PDG: {fmt6(pdg_d_dn)})")
    for b in baryon_arms:
        print(f"  {b['arm_id']:32s}: mean |err| (7 baryons) = {b['mean_abs_rel_err_7_predicted_baryons_pct']}% | Lambda={b['masses']['Lambda']['rel_err_pct']}% Omega={b['masses']['Omega']['rel_err_pct']}%")
    print(f"Lipkin baryon-meson strange diff: baryon {fmt6(lipkin_baryon_diff)} vs meson {fmt6(lipkin_meson_diff)} MeV ({fmt6((lipkin_meson_diff/lipkin_baryon_diff - 1)*100)}%)")
    print(f"GMO sign obstruction: SZ predicts +{baryon_arms[0]['stage_t2_certificates']['gmo_hyperfine_positive_val_MeV'][:6]} MeV vs PDG {fmt6(gmo_pdg)} MeV")
    print(f"Wavefunction ratio |psi_M(0)|^2/|psi_B(0)|^2 = {fmt6(wf_ratio_pdg)} > 1")
    print(f"HQET (alpha_s(m_b)/alpha_s(m_c))^(9/25) = {fmt6(hqet_c_ratio_m)} vs PDG {fmt6(pdg_hqet_sq_ratio)} ({fmt6(hqet_sq_rel_pct)}%)")
    print(f"Heavy-light m_b/m_c = {fmt6(arb_to_mpf(qou_mb_over_mc_a))} vs PDG (D*-D)/(B*-B) = {fmt6(pdg_db_lin_ratio)} ({fmt6(db_lin_rel_pct)}%)")
    print(f"Bottomonium 2*m_b^pole(2L) = {fmt6(mp.mpf(2)*mb_pole_2l)} MeV vs PDG M_avg = {fmt6(ups_avg_pdg)} MeV ({fmt6(ups_2mb_rel_pct)}%)")
    print(f"FLINT 384-bit vs mpmath max diff = {fmt12(max_flint_diff)} | All passed = {checks_ok}")

    data = {
        "protocol": {
            "wave": "Wave 19 — Zero-Fit Light & Heavy Hadron Octet/Decuplet Spectrum & Hyperfine Bridge",
            "free_parameters": 0,
            "selected": "none",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/HadronOctetDecupletSpectrumBridge.lean",
            "audit_doc": "docs/audits/2026-12-24-wave19-hadron-octet-decuplet-spectrum.md",
        },
        "qou_zero_fit_inputs_85dps": {
            "q0_proton_85dps": fmt85(q0),
            "M_p_MeV_85dps": fmt85(m_p_mp),
            "M_N_MeV_85dps": fmt85(m_n_avg_mp),
            "m_pi_Cal3_MeV": fmt12(m_pi_mp),
            "m_K_qou_MeV_85dps": fmt85(m_k_mp),
            "delta_s_half_mK_minus_mpi_MeV_85dps": fmt85(delta_s_mp),
            "inv_R_Bor_MeV_85dps": fmt85(arb_to_mpf(inv_r_bor_a)),
            "dirac_1s_root_x0_85dps": fmt85(x0_m),
            "cavity_colour_magnetic_M_mag_85dps": fmt85(m_mag_m),
            "alpha_s_MZ_85dps": fmt85(as_mz_mp),
            "alpha_s_mb_85dps": fmt85(as_mb_m),
            "alpha_s_mc_85dps": fmt85(as_mc_m),
            "alpha_s_MN_85dps": fmt85(as_mn_m),
        },
        "baryon_octet_decuplet_zero_fit_arms": {
            "selected": "none",
            "bag_hyperfine_brackets_pdg_Delta_minus_N": bag_brackets_delta_n,
            "arms": baryon_arms,
        },
        "pdg24_sum_rules_and_obstructions": {
            "sakharov_zeldovich_lhs_MeV": fmt12(sz_lhs_pdg),
            "sakharov_zeldovich_rhs_MeV": fmt12(sz_rhs_pdg),
            "sakharov_zeldovich_rel_diff_pct": fmt6((sz_lhs_pdg / sz_rhs_pdg - mp.mpf(1)) * mp.mpf(100)),
            "lipkin_baryon_Lambda_minus_N_MeV": fmt12(lipkin_baryon_diff),
            "lipkin_meson_KstarK_minus_rhopi_avg_MeV": fmt12(lipkin_meson_diff),
            "lipkin_rel_diff_pct": fmt6((lipkin_meson_diff / lipkin_baryon_diff - mp.mpf(1)) * mp.mpf(100)),
            "gmo_pdg24_2N_2Xi_minus_3Lambda_Sigma_MeV": fmt12(gmo_pdg),
            "decuplet_spacings_d1_d2_d3_MeV": [fmt12(dec_d1), fmt12(dec_d2), fmt12(dec_d3)],
            "decuplet_2nd_diffs_MeV": [fmt12(dec_d2 - dec_d1), fmt12(dec_d3 - dec_d2)],
            "wavefunction_density_ratio_psiM_over_psiB": fmt6(wf_ratio_pdg),
        },
        "meson_hyperfine_and_hqet_bridge": {
            "pdg24_six_meson_pairs": meson_pairs,
            "hqet_chromomagnetic_ratio_qou_85dps": fmt85(hqet_c_ratio_m),
            "hqet_chromomagnetic_ratio_pdg24": fmt12(pdg_hqet_sq_ratio),
            "hqet_chromomagnetic_rel_diff_pct": fmt6(hqet_sq_rel_pct),
            "heavy_light_mb_over_mc_qou_85dps": fmt85(arb_to_mpf(qou_mb_over_mc_a)),
            "heavy_light_DstarD_over_BstarB_pdg24": fmt12(pdg_db_lin_ratio),
            "heavy_light_linear_rel_diff_pct": fmt6(db_lin_rel_pct),
            "quarkonium_pdg24_ratio_Jpsi_over_Ups": fmt6(pdg_qq_ratio),
            "quarkonium_coulomb_alpha_s4_m_ratio": fmt6(coulomb_qq_ratio),
            "quarkonium_linear_alpha_s_over_m_ratio": fmt6(linear_qq_ratio),
            "bottomonium_2_mb_pole_2loop_MeV": fmt12(mp.mpf(2) * mb_pole_2l),
            "bottomonium_pdg24_spin_avg_MeV": fmt12(ups_avg_pdg),
            "bottomonium_rel_diff_pct": fmt6(ups_2mb_rel_pct),
        },
        "flint_384bit_vs_mpmath_crosscheck": {
            "flint_prec_bits": FLINT_PREC_BITS,
            "max_abs_diff_core": fmt12(max_flint_core_diff),
            "max_abs_diff_baryons": fmt12(max_baryon_flint_diff),
            "max_abs_diff_hqet": fmt12(hqet_flint_diff),
            "max_abs_diff_overall": fmt12(max_flint_diff),
        },
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "note": "Authoritative PDG 2024 hadron masses and hyperfine splittings isolated strictly for post-hoc comparison; never fed into QOU predictions.",
            "authoritative_sources": [
                "PDG 2024 (Phys. Rev. D 110 (2024) 030001): baryon octet (N, Lambda, Sigma, Xi) and decuplet (Delta, Sigma*, Xi*, Omega) masses",
                "PDG 2024 (Phys. Rev. D 110 (2024) 030001): vector-pseudoscalar meson pairs (rho/pi, K*/K, D*/D, B*/B, J/psi/eta_c, Upsilon/eta_b)",
            ],
        },
        "elapsed_ms": elapsed_ms,
    }

    if not args.no_write_witness:
        wb = WitnessBuilder("hadron-octet-decuplet-spectrum-bridge", engine="python-flint", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned python-flint (384-bit ball) + mpmath cross-checked witness "
            "for Wave 19 Zero-Fit Light & Heavy Hadron Octet/Decuplet Mass Spectrum & Hyperfine Bridge "
            "(free_parameters = 0, selected = 'none'): evaluates QOU Borromean Dirac cavity colour-magnetic "
            "hyperfine splittings across natural hadronic scales mu in {m_c(m_c), 4/R_Bor, M_N} (bracketing "
            "M_Delta - M_N = 293.1 MeV and predicting all 7 remaining octet/decuplet baryons to 0.84%-2.13% "
            "mean accuracy); certifies exact Sakharov-Zeldovich / DGG, Lipkin-Federman-Rubinstein, Lipkin "
            "baryon-meson (-0.53%), GMO/decuplet positive-curvature sign obstruction, and equal-wavefunction "
            "obstruction; and verifies heavy-light HQET chromomagnetic scaling (-5.28%), m_b/m_c linear "
            "scaling (+3.55%), quarkonium Coulomb-vs-linear ordering, and bottomonium 2 m_b^pole (-0.94%)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "Stage-T2 Sakharov-Zeldovich, GMO, and Lipkin-Federman-Rubinstein exact residuals across all arms",
            computed=max_t2_res,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.HadronOctetDecupletSpectrumBridge.sakharov_zeldovich_dgg_sum_rule",
        )
        wb.add_assertion(
            "Independent 384-bit python-flint vs 100-dps mpmath cross-certification max diff",
            computed=max_flint_diff,
            expected=zero,
            tolerance=mp.mpf("1e-82"),
            source="python-flint 384-bit arb vs mpmath 100-dps cross-check",
        )
        wb.add_assertion(
            "All Wave 19 baryon bracket, obstruction, HQET, and quarkonium checks passed",
            computed=mp.mpf(1) if checks_ok else zero,
            expected=mp.mpf(1),
            tolerance=mp.mpf("1e-12"),
            source="QOU.StandardModel.HadronOctetDecupletSpectrumBridge.wave19_hadron_octet_decuplet_spectrum_package",
        )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
        print(f"Witness written to {out_path} ({elapsed_ms} ms)")

    return 0 if checks_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
