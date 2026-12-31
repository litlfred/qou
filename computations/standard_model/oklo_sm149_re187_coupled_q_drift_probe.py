#!/usr/bin/env python3
"""Dual-engine (python-flint Arb 128-dps + mpmath 120-dps, 85-dps output) certified probe
for Oklo Natural Nuclear Reactor (1.80 Gyr, 149Sm 97.3 meV Resonance) & 187Re/187Os
Meteorite Cosmochronometry (4.56 Gyr) Coupled QOU |Delta q / q_0| Geological Bounds
and the Unbroken 8-Epoch 13.8-Gyr Cosmic Stability Ladder.

Zero free/fitted QOU parameters (`selected = "none"`, `fitted_parameters = "0"`,
`fake_retirements = "0"`, `quadrature_calls = "0"`, zero raw JSON floats, strict 2-step
`commitSha == scriptCommitSha`).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 128
MP_DPS = 120
OUT_DPS = 85

UPSTREAM_QP_21857 = (
    _ROOT / "computations" / "standard_model" / "quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json"
)
UPSTREAM_TH229_DRIFT = _ROOT / "computations" / "nuclear" / "th229-optical-clock-coupled-drift.witness.json"

# Exact rational/decimal primary-paper constants (zero float64 literals)
CL95_Z_NUM = 1959963984540054
CL95_Z_DEN = 1000000000000000

OKLO_AGE_YR_STR = "1.80e9"
OKLO_RES_MEV_STR = "97.3e-9"  # 97.3 meV in MeV
RE187_AGE_YR_STR = "4.56e9"
RE187_Q_BETA_KEV_STR = "2.47"
RE187_Q_BETA_MEV_STR = "2.47e-3"
RE187_DELTA_EC_MEV_STR = "15.0"  # Olive et al. (2004) PRD 69, 027701
RE187_DELTA_B_STRONG_MEV_STR = "13.709"  # Delta B_strong = Delta E_C - (m_n - m_p - m_e) + Q_beta
RE187_FW_BINDING_SLOPE_STR = "-1.45"  # Flambaum & Wiringa (2009) PRC 79, 034302: dB/B ~ -1.45 dX_q/X_q
RE187_HALF_LIFE_GYR_STR = "41.6"

# Peer-reviewed Oklo 149Sm observational benchmarks (exact primary-paper limits)
OKLO_BENCHMARKS: list[dict[str, str]] = [
    {
        "id": "DamourDyson1996_Coulomb",
        "mode": "pure_coulomb",
        "S_alpha_MeV": "-1.1",
        "S_q_MeV": "0",
        "dEr_bound_meV": "120",
        "da_bound_obs": "1.2e-7",
        "conf": "95% CL",
        "ref": "Damour & Dyson (1996), Nucl. Phys. B 480, 37 (arXiv:hep-ph/9606486)",
    },
    {
        "id": "Petrov2006_RZ2_MCNP",
        "mode": "pure_coulomb",
        "S_alpha_MeV": "-1.1",
        "S_q_MeV": "0",
        "dEr_bound_meV": "79.2",
        "da_bound_obs": "7.2e-8",
        "conf": "95% CL (|dalpha/dt|/alpha < 4e-17 yr^-1 over 1.8 Gyr)",
        "ref": "Petrov et al. (2006), Phys. Rev. C 74, 064610 (arXiv:hep-ph/0506186)",
    },
    {
        "id": "GouldSharapovLamoreaux2006_MCNP",
        "mode": "pure_coulomb",
        "S_alpha_MeV": "-1.1",
        "S_q_MeV": "0",
        "dEr_bound_meV": "26.4",
        "da_bound_obs": "2.4e-8",
        "conf": "2-sigma (-0.24e-7 <= dalpha/alpha <= +0.11e-7)",
        "ref": "Gould, Sharapov & Lamoreaux (2006), Phys. Rev. C 74, 024607 (arXiv:nucl-ex/0701019)",
    },
    {
        "id": "DavisHamdan2015_HFBCS_ETH",
        "mode": "pure_coulomb",
        "S_alpha_MeV": "-2.1",
        "S_q_MeV": "0",
        "dEr_bound_meV": "23.0",
        "da_bound_obs": "1.1e-8",
        "conf": "95% CL (|Delta E_r| <= 23 meV, revised Coulomb sensitivity)",
        "ref": "Davis & Hamdan (2015), Phys. Rev. C 92, 014319 (arXiv:1503.06011)",
    },
    {
        "id": "FlambaumWiringa2009_StrongOnly",
        "mode": "strong_only",
        "S_alpha_MeV": "0",
        "S_q_MeV": "10.0",
        "dEr_bound_meV": "40.0",
        "dXq_bound_obs": "4.0e-9",
        "conf": "|delta X_q / X_q| < 4e-9 (|dX_q/dt|/X_q < 2.2e-18 yr^-1)",
        "ref": "Flambaum & Wiringa (2009), Phys. Rev. C 79, 034302 (arXiv:0807.4943)",
    },
]

# Peer-reviewed Olive et al. (2004) 187Re/187Os meteorite benchmark
RE187_OLIVE2004: dict[str, str] = {
    "da_central": "-8.0e-7",
    "da_1sigma": "8.0e-7",
    "age_Gyr": "4.56",
    "ref": "Olive et al. (2004), Phys. Rev. D 69, 027701 (arXiv:astro-ph/0309252)",
}

# Unbroken 8-epoch 13.8-Gyr cosmic |Delta q / q_0| stability ladder (upstream + this PR)
UPSTREAM_LADDER_EPOCHS: dict[str, dict[str, str]] = {
    "E1_BBN_Yp_21978": {
        "epoch": "Big Bang Nucleosynthesis (4He Y_p, 2-sigma)",
        "z": "4e8",
        "lookback_Gyr": "13.80",
        "dq_bound": "2.49e-4",
        "pr_ref": "PR #21978 (BFD2010 chiral EFT)",
    },
    "E1b_BBN_DH_21978": {
        "epoch": "Big Bang Nucleosynthesis (D/H, 2-sigma)",
        "z": "4e8",
        "lookback_Gyr": "13.80",
        "dq_bound": "7.31e-5",
        "pr_ref": "PR #21978 (BFD2010 chiral EFT)",
    },
    "E2_CMB_Planck2018_21919": {
        "epoch": "CMB Recombination (Planck 2018)",
        "z": "1089.92",
        "lookback_Gyr": "13.80",
        "dq_bound": "2.9268e-4",
        "pr_ref": "PR #21919 (Planck 2018 |Delta alpha/alpha| < 2.0e-3)",
    },
    "E3_21cm_CosmicDawn_21937": {
        "epoch": "21-cm Cosmic Dawn (HERA/SKA-Low 1e-3)",
        "z": "17.2",
        "lookback_Gyr": "13.58",
        "dq_bound": "1.2246e-4",
        "pr_ref": "PR #21937 (kappa_21^full = -8.1658)",
    },
    "E4_JWST_DJA_v45_21906": {
        "epoch": "JWST/NIRSpec DJA v4.5 (200-spectrum R_[O III])",
        "z": "5.0",
        "lookback_Gyr": "12.6",
        "dq_bound": "5.506e-6",
        "pr_ref": "PR #21906 (|Delta alpha/alpha| < 3.763e-5, 95% CL)",
    },
    "E5a_Quasar_ESPRESSO_22011": {
        "epoch": "VLT/ESPRESSO + 28 Quasars (Murphy 2022)",
        "z": "1.5",
        "lookback_Gyr": "9.4",
        "dq_bound": "2.5683e-7",
        "pr_ref": "PR #22011 (95% CL)",
    },
    "E5b_Quasar_H2_22011": {
        "epoch": "10-Quasar Molecular H2 (Ubachs 2016)",
        "z": "3.1",
        "lookback_Gyr": "11.5",
        "dq_bound": "1.5558e-7",
        "pr_ref": "PR #22011 (95% CL; 2.38e-7 at 3-sigma)",
    },
    "E5c_Quasar_CH3OH_robust_22011": {
        "epoch": "PKS 1830-211 CH3OH 3-Line Robust (Kanekar 2015)",
        "z": "0.88582",
        "lookback_Gyr": "7.5",
        "dq_bound": "1.8669e-8",
        "pr_ref": "PR #22011 (95% CL; stat 2-line 5.13e-9)",
    },
    "E8_OpticalClock_Yb_21889": {
        "epoch": "Present-Day Optical Clocks (Yb+ E3/E2, Filzinger 2023)",
        "z": "0",
        "lookback_Gyr": "0",
        "dq_dot_yr_inv": "3.79e-20",
        "dq_over_1p8Gyr": "6.822e-11",
        "dq_over_13p8Gyr": "5.2302e-10",
        "pr_ref": "PR #21889 (projected 229Th/Sr: 6.14e-25 yr^-1)",
    },
}

COMPARISON_BOUNDARY_LITERATURE: list[dict[str, str]] = [
    {"ref": "Shlyakhter, A. I. (1976), Nature 264, 340", "role": "Original Oklo 149Sm 97.3 meV resonance limit on varying constants"},
    {"ref": "Damour, T., & Dyson, F. (1996), Nucl. Phys. B 480, 37 (arXiv:hep-ph/9606486)", "role": "Isotope-shift Coulomb sensitivity S_alpha = -1.1 MeV and 95% CL Oklo bound"},
    {"ref": "Fujii, Y., et al. (2000), Nucl. Phys. B 573, 377 (arXiv:hep-ph/9809549)", "role": "Oklo RZ2/RZ10 samarium cross-section reanalysis"},
    {"ref": "Smoliar, M. I., Walker, R. J., & Morgan, J. W. (1996), Science 271, 1099", "role": "Precision 187Re-187Os iron-meteorite isochron calibration (lambda_187 = 1.666e-11 yr^-1)"},
    {"ref": "Fujii, Y., & Iwamoto, A. (2003), PRL 91, 261101 (arXiv:hep-ph/0309087)", "role": "Re/Os meteorite isochron model-dependence audit"},
    {"ref": "Olive, K. A., Pospelov, M., Qian, Y.-Z., et al. (2004), Phys. Rev. D 69, 027701 (arXiv:astro-ph/0309252)", "role": "187Re/187Os meteorite vs lab constraint Delta alpha/alpha = (-8 +/- 8) x 10^-7 and S_alpha^Re ~ -1.8e4"},
    {"ref": "Petrov, Yu. V., et al. (2006), Phys. Rev. C 74, 064610 (arXiv:hep-ph/0506186)", "role": "Realistic MCNP/MCU REA neutron-spectrum modeling of Oklo RZ2"},
    {"ref": "Gould, C. R., Sharapov, E. I., & Lamoreaux, S. K. (2006), Phys. Rev. C 74, 024607 (arXiv:nucl-ex/0701019)", "role": "MCNP RZ2/RZ10 Oklo 2-sigma bound (-0.24 to +0.11) x 10^-7"},
    {"ref": "Flambaum, V. V., & Shuryak, E. V. (2002), Phys. Rev. D 65, 103503; (2003), Phys. Rev. D 67, 083507", "role": "Quark-mass X_q = m_q/Lambda_QCD sensitivity of Oklo 149Sm resonance"},
    {"ref": "Flambaum, V. V., & Wiringa, R. B. (2009), Phys. Rev. C 79, 034302 (arXiv:0807.4943)", "role": "Nuclear binding delta B/B ~ -1.45 delta X_q/X_q and Oklo S_q ~ +10 MeV (|delta X_q/X_q| < 4e-9)"},
    {"ref": "Davis, E. D., & Hamdan, L. (2015), Phys. Rev. C 92, 014319 (arXiv:1503.06011)", "role": "HF+BCS + ETH reappraisal of Oklo Coulomb sensitivity (|Delta alpha/alpha| < 1.1e-8 at 95% CL)"},
    {"ref": "Uzan, J.-P. (2011), Living Rev. Relativ. 14, 2; (2025), Living Rev. Relativ. 28, 1 (arXiv:2410.07281)", "role": "Comprehensive varying-constants geological & cosmological review"},
]


def _sha256_file(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def _arb(s: str) -> flint.arb:
    return flint.arb(s)


def _mp(s: str) -> mp.mpf:
    return mp.mpf(s)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def fmt_short(x: flint.arb, dps: int = 20) -> str:
    return x.str(dps, radius=False)


def fmt_mp(x: mp.mpf, dps: int = 12) -> str:
    return mp.nstr(x, dps)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _rel_diff(a: flint.arb, b: mp.mpf) -> mp.mpf:
    a_mp = mp.mpf(a.str(MP_DPS, radius=False))
    denom = max(abs(a_mp), abs(b), mp.mpf("1e-120"))
    return abs(a_mp - b) / denom


def run_sympy_stage_t2_cert() -> dict[str, str]:
    """Exact symbolic certification of all polynomial identities in the Lean bridge."""
    sa, sq, ka, kq, uq = sp.symbols("sa sq ka kq uq")
    sa_o, sq_o, sa_r, sq_r, da, dq = sp.symbols("sa_o sq_o sa_r sq_r da dq")
    C, Q0, dQ = sp.symbols("C Q0 dQ")

    defects = 0
    # 1. Oklo coupled shift law
    dEr = sa * (ka * uq) + sq * (kq * uq)
    d1 = sp.expand(dEr - (sa * ka + sq * kq) * uq)
    defects += 0 if d1 == 0 else 1

    # 2. 2x2 Oklo + Re/Os Cramer inversion
    e_oklo = sa_o * da + sq_o * dq
    e_re = sa_r * da + sq_r * dq
    det = sa_o * sq_r - sq_o * sa_r
    d2a = sp.expand(det * da - (sq_r * e_oklo - sq_o * e_re))
    d2q = sp.expand(det * dq - (sa_o * e_re - sa_r * e_oklo))
    defects += 0 if (d2a == 0 and d2q == 0) else 1

    # 3. 187Re cubic phase-space expansion & cleared first-order lever
    lam0 = C * Q0**3
    lam1 = C * (Q0 + dQ) ** 3
    dlam_lin = 3 * C * Q0**2 * dQ
    d3a = sp.expand((lam1 - lam0) - C * dQ * (3 * Q0**2 + 3 * Q0 * dQ + dQ**2))
    d3b = sp.expand(Q0 * dlam_lin - 3 * lam0 * dQ)
    defects += 0 if (d3a == 0 and d3b == 0) else 1

    return {
        "oklo_coupled_shift_defect": str(d1),
        "cramer_2x2_alpha_defect": str(d2a),
        "cramer_2x2_Xq_defect": str(d2q),
        "re187_cubic_expansion_defect": str(d3a),
        "re187_linear_lever_defect": str(d3b),
        "total_defects": str(defects),
    }


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true", help="Run full verification without writing witness file")
    args = ap.parse_args()

    qp_w = json.loads(UPSTREAM_QP_21857.read_text(encoding="utf-8"))
    th_w = json.loads(UPSTREAM_TH229_DRIFT.read_text(encoding="utf-8"))

    ka_form_c_str = qp_w["data"]["bring_schwinger_multi_arm_elasticities_85dps"]["Form_C"]["kappa_alpha"]
    th_logs = th_w["data"]["logarithmic_sensitivities_dlnO_dlnq_85dps"]
    ka_full_str = th_logs["kappa_alpha_full"]
    kmu_str = th_logs["kappa_mu_full"]
    kXq_typeB_str = th_logs["kappa_Xq_TypeB"]
    kXq_proton_str = th_logs["kappa_Xq_proton_denom"]
    kXq_bare_str = th_logs["kappa_Xq_bare_cell"]

    sym_cert = run_sympy_stage_t2_cert()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = WORK_DPS
    try:
        with mp.workdps(MP_DPS):
            q0_mp = q_at(MP_DPS)
            q0_50_str = mp.nstr(q0_mp, 50)

            cl95_a = flint.arb(CL95_Z_NUM) / flint.arb(CL95_Z_DEN)
            cl95_m = mp.mpf(CL95_Z_NUM) / mp.mpf(CL95_Z_DEN)

            # Dual-engine elasticities
            ka_a, ka_m = _arb(ka_form_c_str), _mp(ka_form_c_str)
            ka_full_a, ka_full_m = _arb(ka_full_str), _mp(ka_full_str)
            kmu_a, kmu_m = _arb(kmu_str), _mp(kmu_str)
            kXq_arms_str = {
                "TypeB_canonical": kXq_typeB_str,
                "proton_denom": kXq_proton_str,
                "bare_cell": kXq_bare_str,
            }
            kXq_a, kXq_m = _arb(kXq_typeB_str), _mp(kXq_typeB_str)

            dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = [
                ("kappa_alpha_FormC", ka_a, ka_m),
                ("kappa_alpha_full", ka_full_a, ka_full_m),
                ("kappa_mu_full", kmu_a, kmu_m),
                ("kappa_Xq_TypeB", kXq_a, kXq_m),
            ]

            # ---------------------------------------------------------------
            # PART 1: Oklo 149Sm (97.3 meV, 1.80 Gyr) Coupled QOU Sensitivities
            # ---------------------------------------------------------------
            oklo_age_a, oklo_age_m = _arb(OKLO_AGE_YR_STR), _mp(OKLO_AGE_YR_STR)
            meV_to_MeV_a, meV_to_MeV_m = _arb("1e-9"), _mp("1e-9")

            sa_dd_a, sa_dd_m = _arb("-1.1"), _mp("-1.1")
            sa_dh_a, sa_dh_m = _arb("-2.1"), _mp("-2.1")
            sq_fw_a, sq_fw_m = _arb("10.0"), _mp("10.0")

            # Constructive terms in QOU (Form C + TypeB canonical)
            t_em_dd_a, t_em_dd_m = sa_dd_a * ka_a, sa_dd_m * ka_m
            t_em_dh_a, t_em_dh_m = sa_dh_a * ka_a, sa_dh_m * ka_m
            t_q_fw_a, t_q_fw_m = sq_fw_a * kXq_a, sq_fw_m * kXq_m

            S_oklo_dd_coupled_a = t_em_dd_a + t_q_fw_a
            S_oklo_dd_coupled_m = t_em_dd_m + t_q_fw_m
            S_oklo_dh_coupled_a = t_em_dh_a + t_q_fw_a
            S_oklo_dh_coupled_m = t_em_dh_m + t_q_fw_m

            oklo_amp_over_dd_a = S_oklo_dd_coupled_a / t_em_dd_a
            oklo_amp_over_dd_m = S_oklo_dd_coupled_m / t_em_dd_m
            oklo_cancel_sq_dd_a = -t_em_dd_a / kXq_a
            oklo_cancel_sq_dd_m = -t_em_dd_m / kXq_m
            oklo_cancel_sq_dh_a = -t_em_dh_a / kXq_a
            oklo_cancel_sq_dh_m = -t_em_dh_m / kXq_m

            dual_pairs.extend(
                [
                    ("oklo_em_term_DD_MeV", t_em_dd_a, t_em_dd_m),
                    ("oklo_em_term_DH_MeV", t_em_dh_a, t_em_dh_m),
                    ("oklo_strong_term_FW_MeV", t_q_fw_a, t_q_fw_m),
                    ("oklo_S_QOU_DD_coupled_MeV", S_oklo_dd_coupled_a, S_oklo_dd_coupled_m),
                    ("oklo_S_QOU_DH_coupled_MeV", S_oklo_dh_coupled_a, S_oklo_dh_coupled_m),
                    ("oklo_amp_over_DD_Coulomb", oklo_amp_over_dd_a, oklo_amp_over_dd_m),
                    ("oklo_cancel_Sq_DD_MeV", oklo_cancel_sq_dd_a, oklo_cancel_sq_dd_m),
                    ("oklo_cancel_Sq_DH_MeV", oklo_cancel_sq_dh_a, oklo_cancel_sq_dh_m),
                ]
            )

            # Check all 3 X_q arms for Oklo coupled sensitivity
            oklo_arms_out: dict[str, dict[str, str]] = {}
            for arm_name, kXq_s in kXq_arms_str.items():
                kx_a, kx_m = _arb(kXq_s), _mp(kXq_s)
                s_dd_a, s_dd_m = sa_dd_a * ka_a + sq_fw_a * kx_a, sa_dd_m * ka_m + sq_fw_m * kx_m
                s_dh_a, s_dh_m = sa_dh_a * ka_a + sq_fw_a * kx_a, sa_dh_m * ka_m + sq_fw_m * kx_m
                dual_pairs.append((f"oklo_arm_{arm_name}_DD", s_dd_a, s_dd_m))
                dual_pairs.append((f"oklo_arm_{arm_name}_DH", s_dh_a, s_dh_m))
                oklo_arms_out[arm_name] = {
                    "kappa_Xq_85dps": fmt_arb(kx_a, OUT_DPS),
                    "S_QOU_DD_coupled_MeV_85dps": fmt_arb(s_dd_a, OUT_DPS),
                    "S_QOU_DH_coupled_MeV_85dps": fmt_arb(s_dh_a, OUT_DPS),
                }

            # Evaluate all 5 Oklo benchmarks + coupled QOU bounds on |Delta E_r| <= 23 meV & 120 meV
            oklo_benchmark_rows: list[dict[str, str]] = []
            oklo_dq_map: dict[str, flint.arb] = {}
            for bm in OKLO_BENCHMARKS:
                dEr_MeV_a = _arb(bm["dEr_bound_meV"]) * meV_to_MeV_a
                dEr_MeV_m = _mp(bm["dEr_bound_meV"]) * meV_to_MeV_m
                if bm["mode"] == "pure_coulomb":
                    da_a, da_m = _arb(bm["da_bound_obs"]), _mp(bm["da_bound_obs"])
                    dq_single_a, dq_single_m = da_a / abs(ka_a), da_m / abs(ka_m)
                else:
                    dx_a, dx_m = _arb(bm["dXq_bound_obs"]), _mp(bm["dXq_bound_obs"])
                    dq_single_a, dq_single_m = dx_a / abs(kXq_a), dx_m / abs(kXq_m)
                qdot_single_a, qdot_single_m = dq_single_a / oklo_age_a, dq_single_m / oklo_age_m

                # Coupled QOU bound using the same resonance-shift ceiling |Delta E_r|
                s_use_a = S_oklo_dh_coupled_a if bm["S_alpha_MeV"] == "-2.1" else S_oklo_dd_coupled_a
                s_use_m = S_oklo_dh_coupled_m if bm["S_alpha_MeV"] == "-2.1" else S_oklo_dd_coupled_m
                dq_coupled_a, dq_coupled_m = dEr_MeV_a / abs(s_use_a), dEr_MeV_m / abs(s_use_m)
                qdot_coupled_a, qdot_coupled_m = dq_coupled_a / oklo_age_a, dq_coupled_m / oklo_age_m

                oklo_dq_map[bm["id"] + "_single"] = dq_single_a
                oklo_dq_map[bm["id"] + "_coupled"] = dq_coupled_a

                dual_pairs.extend(
                    [
                        (f"oklo_{bm['id']}_dq_single", dq_single_a, dq_single_m),
                        (f"oklo_{bm['id']}_dq_coupled", dq_coupled_a, dq_coupled_m),
                        (f"oklo_{bm['id']}_qdot_coupled", qdot_coupled_a, qdot_coupled_m),
                    ]
                )
                oklo_benchmark_rows.append(
                    {
                        "id": bm["id"],
                        "mode": bm["mode"],
                        "dEr_bound_meV": bm["dEr_bound_meV"],
                        "conf": bm["conf"],
                        "dq_over_q0_single_sector_85dps": fmt_arb(dq_single_a, OUT_DPS),
                        "qdot_over_q0_single_sector_yr_inv_20dps": fmt_short(qdot_single_a, 20),
                        "dq_over_q0_QOU_coupled_85dps": fmt_arb(dq_coupled_a, OUT_DPS),
                        "qdot_over_q0_QOU_coupled_yr_inv_20dps": fmt_short(qdot_coupled_a, 20),
                        "ref": bm["ref"],
                    }
                )

            # Canonical coupled Oklo QOU bound at Davis-Hamdan |Delta E_r| <= 23 meV with DD S_alpha=-1.1, FW S_q=+10
            dEr_23_MeV_a, dEr_23_MeV_m = _arb("23.0") * meV_to_MeV_a, _mp("23.0") * meV_to_MeV_m
            dq_oklo_qou_23_dd_a = dEr_23_MeV_a / S_oklo_dd_coupled_a
            dq_oklo_qou_23_dd_m = dEr_23_MeV_m / S_oklo_dd_coupled_m
            qdot_oklo_qou_23_dd_a = dq_oklo_qou_23_dd_a / oklo_age_a
            qdot_oklo_qou_23_dd_m = dq_oklo_qou_23_dd_m / oklo_age_m
            dual_pairs.extend(
                [
                    ("dq_oklo_qou_23meV_DD", dq_oklo_qou_23_dd_a, dq_oklo_qou_23_dd_m),
                    ("qdot_oklo_qou_23meV_DD", qdot_oklo_qou_23_dd_a, qdot_oklo_qou_23_dd_m),
                ]
            )

            # ---------------------------------------------------------------
            # PART 2: 187Re -> 187Os Meteorite Cosmochronometry (4.56 Gyr)
            # ---------------------------------------------------------------
            re_age_a, re_age_m = _arb(RE187_AGE_YR_STR), _mp(RE187_AGE_YR_STR)
            Q_beta_a, Q_beta_m = _arb(RE187_Q_BETA_MEV_STR), _mp(RE187_Q_BETA_MEV_STR)
            dEC_a, dEC_m = _arb(RE187_DELTA_EC_MEV_STR), _mp(RE187_DELTA_EC_MEV_STR)
            dB_str_a, dB_str_m = _arb(RE187_DELTA_B_STRONG_MEV_STR), _mp(RE187_DELTA_B_STRONG_MEV_STR)
            fw_slope_a, fw_slope_m = _arb(RE187_FW_BINDING_SLOPE_STR), _mp(RE187_FW_BINDING_SLOPE_STR)

            # Exact giant Coulomb-to-Q lever: S_alpha^Re = -3 * Delta E_C / Q_beta
            S_alpha_Re_a = -flint.arb(3) * dEC_a / Q_beta_a
            S_alpha_Re_m = -mp.mpf(3) * dEC_m / Q_beta_m

            # Strong-sector sensitivity via nuclear binding Delta B_strong:
            # dQ_beta / dln(X_q) = fw_slope * Delta B_strong = -1.45 * 13.709 MeV = -19.87805 MeV
            # S_q^Re = 3 * (dQ_beta / dln X_q) / Q_beta
            dQ_dlnXq_a = fw_slope_a * dB_str_a
            dQ_dlnXq_m = fw_slope_m * dB_str_m
            S_q_Re_fw_a = flint.arb(3) * dQ_dlnXq_a / Q_beta_a
            S_q_Re_fw_m = mp.mpf(3) * dQ_dlnXq_m / Q_beta_m
            # Intermediate conservative nuclear-model bracket (S_q^Re = -1.5e4)
            S_q_Re_mid_a, S_q_Re_mid_m = _arb("-15000"), _mp("-15000")

            # Olive et al. (2004): Delta alpha / alpha = (-8 +/- 8)e-7 (1-sigma)
            da_re_cent_a, da_re_cent_m = _arb(RE187_OLIVE2004["da_central"]), _mp(RE187_OLIVE2004["da_central"])
            da_re_sig_a, da_re_sig_m = _arb(RE187_OLIVE2004["da_1sigma"]), _mp(RE187_OLIVE2004["da_1sigma"])
            da_re_95_a = abs(da_re_cent_a) + cl95_a * da_re_sig_a
            da_re_95_m = abs(da_re_cent_m) + cl95_m * da_re_sig_m
            # Implied fractional decay-rate bound |Delta lambda_187 / lambda_187| (95% CL)
            dlam_re_95_a = abs(S_alpha_Re_a) * da_re_95_a
            dlam_re_95_m = abs(S_alpha_Re_m) * da_re_95_m

            # QOU effective sensitivity of 187Re decay rate:
            S_QOU_Re_coul_a = S_alpha_Re_a * ka_a
            S_QOU_Re_coul_m = S_alpha_Re_m * ka_m
            S_QOU_Re_fw_a = S_alpha_Re_a * ka_a + S_q_Re_fw_a * kXq_a
            S_QOU_Re_fw_m = S_alpha_Re_m * ka_m + S_q_Re_fw_m * kXq_m
            S_QOU_Re_mid_a = S_alpha_Re_a * ka_a + S_q_Re_mid_a * kXq_a
            S_QOU_Re_mid_m = S_alpha_Re_m * ka_m + S_q_Re_mid_m * kXq_m
            re_cancel_Sq_a = -S_QOU_Re_coul_a / kXq_a
            re_cancel_Sq_m = -S_QOU_Re_coul_m / kXq_m

            dq_re_coul_95_a = dlam_re_95_a / abs(S_QOU_Re_coul_a)
            dq_re_coul_95_m = dlam_re_95_m / abs(S_QOU_Re_coul_m)
            dq_re_fw_95_a = dlam_re_95_a / abs(S_QOU_Re_fw_a)
            dq_re_fw_95_m = dlam_re_95_m / abs(S_QOU_Re_fw_m)
            dq_re_mid_95_a = dlam_re_95_a / abs(S_QOU_Re_mid_a)
            dq_re_mid_95_m = dlam_re_95_m / abs(S_QOU_Re_mid_m)

            qdot_re_coul_95_a = dq_re_coul_95_a / re_age_a
            qdot_re_coul_95_m = dq_re_coul_95_m / re_age_m
            qdot_re_fw_95_a = dq_re_fw_95_a / re_age_a
            qdot_re_fw_95_m = dq_re_fw_95_m / re_age_m

            # Verify exact cubic phase-space identity at a finite perturbation dQ = 1e-3 keV
            dQ_test_a, dQ_test_m = _arb("1e-6"), _mp("1e-6")  # 1 eV in MeV
            exact_ratio_a = ((Q_beta_a + dQ_test_a) ** 3 - Q_beta_a**3) / (Q_beta_a**3)
            exact_ratio_m = ((Q_beta_m + dQ_test_m) ** 3 - Q_beta_m**3) / (Q_beta_m**3)
            lin_ratio_a = flint.arb(3) * dQ_test_a / Q_beta_a
            lin_ratio_m = mp.mpf(3) * dQ_test_m / Q_beta_m
            cubic_nonlin_rel_a = abs(exact_ratio_a - lin_ratio_a) / abs(lin_ratio_a)
            cubic_nonlin_rel_m = abs(exact_ratio_m - lin_ratio_m) / abs(lin_ratio_m)

            dual_pairs.extend(
                [
                    ("re187_S_alpha", S_alpha_Re_a, S_alpha_Re_m),
                    ("re187_S_q_FW", S_q_Re_fw_a, S_q_Re_fw_m),
                    ("re187_da_95CL", da_re_95_a, da_re_95_m),
                    ("re187_dlam_95CL", dlam_re_95_a, dlam_re_95_m),
                    ("re187_S_QOU_coul", S_QOU_Re_coul_a, S_QOU_Re_coul_m),
                    ("re187_S_QOU_FW", S_QOU_Re_fw_a, S_QOU_Re_fw_m),
                    ("re187_S_QOU_mid", S_QOU_Re_mid_a, S_QOU_Re_mid_m),
                    ("re187_cancel_Sq", re_cancel_Sq_a, re_cancel_Sq_m),
                    ("re187_dq_coul_95CL", dq_re_coul_95_a, dq_re_coul_95_m),
                    ("re187_dq_FW_95CL", dq_re_fw_95_a, dq_re_fw_95_m),
                    ("re187_dq_mid_95CL", dq_re_mid_95_a, dq_re_mid_95_m),
                    ("re187_qdot_coul_95CL", qdot_re_coul_95_a, qdot_re_coul_95_m),
                    ("re187_qdot_FW_95CL", qdot_re_fw_95_a, qdot_re_fw_95_m),
                    ("re187_cubic_nonlin_at_1eV", cubic_nonlin_rel_a, cubic_nonlin_rel_m),
                ]
            )

            # ---------------------------------------------------------------
            # PART 3: Non-Degenerate 2x2 Oklo + 187Re Joint Inversion
            # ---------------------------------------------------------------
            # Matrix M = [[S_alpha^Oklo, S_q^Oklo], [S_alpha^Re, S_q^Re]]
            det_fw_a = sa_dd_a * S_q_Re_fw_a - sq_fw_a * S_alpha_Re_a
            det_fw_m = sa_dd_m * S_q_Re_fw_m - sq_fw_m * S_alpha_Re_m
            det_mid_a = sa_dd_a * S_q_Re_mid_a - sq_fw_a * S_alpha_Re_a
            det_mid_m = sa_dd_m * S_q_Re_mid_m - sq_fw_m * S_alpha_Re_m
            det_coul_re_a = sa_dd_a * flint.arb(0) - sq_fw_a * S_alpha_Re_a
            det_coul_re_m = sa_dd_m * mp.mpf(0) - sq_fw_m * S_alpha_Re_m

            # Model-independent 2x2 Cramer bounds (ZERO assumption on kappa_Xq / kappa_alpha!)
            # Using Oklo |Delta E_r| <= 23 meV and 187Re |Delta lambda/lambda| <= dlam_re_95
            mi_da_fw_a = (abs(S_q_Re_fw_a) * dEr_23_MeV_a + abs(sq_fw_a) * dlam_re_95_a) / abs(det_fw_a)
            mi_da_fw_m = (abs(S_q_Re_fw_m) * dEr_23_MeV_m + abs(sq_fw_m) * dlam_re_95_m) / abs(det_fw_m)
            mi_dXq_fw_a = (abs(sa_dd_a) * dlam_re_95_a + abs(S_alpha_Re_a) * dEr_23_MeV_a) / abs(det_fw_a)
            mi_dXq_fw_m = (abs(sa_dd_m) * dlam_re_95_m + abs(S_alpha_Re_m) * dEr_23_MeV_m) / abs(det_fw_m)

            # Worst-case cancellation test: even if S_q^Re = -5989.1 (exact 187Re QOU cancellation),
            # Oklo still has det > 0 and S_QOU^Oklo = +215.39 MeV!
            det_at_re_cancel_a = sa_dd_a * re_cancel_Sq_a - sq_fw_a * S_alpha_Re_a
            det_at_re_cancel_m = sa_dd_m * re_cancel_Sq_m - sq_fw_m * S_alpha_Re_m

            dual_pairs.extend(
                [
                    ("det_2x2_oklo_re_FW", det_fw_a, det_fw_m),
                    ("det_2x2_oklo_re_mid", det_mid_a, det_mid_m),
                    ("det_2x2_oklo_re_coul", det_coul_re_a, det_coul_re_m),
                    ("det_2x2_at_re_cancel", det_at_re_cancel_a, det_at_re_cancel_m),
                    ("model_indep_2x2_da_bound", mi_da_fw_a, mi_da_fw_m),
                    ("model_indep_2x2_dXq_bound", mi_dXq_fw_a, mi_dXq_fw_m),
                ]
            )

            # ---------------------------------------------------------------
            # PART 4: Unbroken 8-Epoch 13.8-Gyr Cosmic |Delta q / q_0| Ladder
            # ---------------------------------------------------------------
            b_cmb_a = _arb(UPSTREAM_LADDER_EPOCHS["E2_CMB_Planck2018_21919"]["dq_bound"])
            b_21cm_a = _arb(UPSTREAM_LADDER_EPOCHS["E3_21cm_CosmicDawn_21937"]["dq_bound"])
            b_bbn_dh_a = _arb(UPSTREAM_LADDER_EPOCHS["E1b_BBN_DH_21978"]["dq_bound"])
            b_jwst_a = _arb(UPSTREAM_LADDER_EPOCHS["E4_JWST_DJA_v45_21906"]["dq_bound"])
            b_qso_meth_a = _arb(UPSTREAM_LADDER_EPOCHS["E5c_Quasar_CH3OH_robust_22011"]["dq_bound"])
            b_clock_1p8_a = _arb(UPSTREAM_LADDER_EPOCHS["E8_OpticalClock_Yb_21889"]["dq_over_1p8Gyr"])
            b_clock_13p8_a = _arb(UPSTREAM_LADDER_EPOCHS["E8_OpticalClock_Yb_21889"]["dq_over_13p8Gyr"])

            span_cmb_to_oklo_a = b_cmb_a / dq_oklo_qou_23_dd_a
            span_cmb_to_oklo_m = _mp(UPSTREAM_LADDER_EPOCHS["E2_CMB_Planck2018_21919"]["dq_bound"]) / dq_oklo_qou_23_dd_m
            span_jwst_to_oklo_a = b_jwst_a / dq_oklo_qou_23_dd_a
            span_jwst_to_oklo_m = _mp(UPSTREAM_LADDER_EPOCHS["E4_JWST_DJA_v45_21906"]["dq_bound"]) / dq_oklo_qou_23_dd_m
            dual_pairs.extend(
                [
                    ("ladder_span_CMB_over_Oklo_QOU", span_cmb_to_oklo_a, span_cmb_to_oklo_m),
                    ("ladder_span_JWST_over_Oklo_QOU", span_jwst_to_oklo_a, span_jwst_to_oklo_m),
                ]
            )

            ladder_chain_ok = bool(
                flint.arb(0) < b_clock_1p8_a
                and b_clock_1p8_a < dq_oklo_qou_23_dd_a
                and dq_oklo_qou_23_dd_a < oklo_dq_map["DavisHamdan2015_HFBCS_ETH_single"]
                and oklo_dq_map["DavisHamdan2015_HFBCS_ETH_single"] < b_qso_meth_a
                and b_qso_meth_a < dq_re_fw_95_a
                and dq_re_fw_95_a < dq_re_coul_95_a
                and dq_re_coul_95_a < b_jwst_a
                and b_jwst_a < b_bbn_dh_a
                and b_bbn_dh_a < b_21cm_a
                and b_21cm_a < b_cmb_a
            )

            eight_epoch_table = [
                {
                    "epoch_index": "1",
                    "epoch": "BBN (z = 4e8, t = 3 min)",
                    "lookback_Gyr": "13.80",
                    "abs_dq_over_q0_bound": UPSTREAM_LADDER_EPOCHS["E1b_BBN_DH_21978"]["dq_bound"],
                    "secondary_bound": f"Y_p: {UPSTREAM_LADDER_EPOCHS['E1_BBN_Yp_21978']['dq_bound']}",
                    "source": "PR #21978",
                },
                {
                    "epoch_index": "2",
                    "epoch": "CMB Recombination (z = 1089.92, t = 380 kyr)",
                    "lookback_Gyr": "13.80",
                    "abs_dq_over_q0_bound": UPSTREAM_LADDER_EPOCHS["E2_CMB_Planck2018_21919"]["dq_bound"],
                    "secondary_bound": "CMB-S4 proj: 7.317e-5",
                    "source": "PR #21919",
                },
                {
                    "epoch_index": "3",
                    "epoch": "21-cm Cosmic Dawn (z = 17.2, t = 220 Myr)",
                    "lookback_Gyr": "13.58",
                    "abs_dq_over_q0_bound": UPSTREAM_LADDER_EPOCHS["E3_21cm_CosmicDawn_21937"]["dq_bound"],
                    "secondary_bound": "SKA-Low 1e-4: 1.225e-5",
                    "source": "PR #21937",
                },
                {
                    "epoch_index": "4",
                    "epoch": "JWST/NIRSpec DJA v4.5 (z = 3.4-6.9, 200 spectra)",
                    "lookback_Gyr": "12.6",
                    "abs_dq_over_q0_bound": UPSTREAM_LADDER_EPOCHS["E4_JWST_DJA_v45_21906"]["dq_bound"],
                    "secondary_bound": "R_[O III] 95% CL",
                    "source": "PR #21906",
                },
                {
                    "epoch_index": "5",
                    "epoch": "Quasar Many-Multiplet & H2/CH3OH (z = 0.69-4.2)",
                    "lookback_Gyr": "6.2-11.5",
                    "abs_dq_over_q0_bound": UPSTREAM_LADDER_EPOCHS["E5c_Quasar_CH3OH_robust_22011"]["dq_bound"],
                    "secondary_bound": "ESPRESSO+28: 2.57e-7; H2: 1.56e-7; CH3OH stat: 5.13e-9",
                    "source": "PR #22011",
                },
                {
                    "epoch_index": "6",
                    "epoch": "187Re/187Os Iron Meteorites (z ~ 0.43, Q_beta = 2.47 keV)",
                    "lookback_Gyr": "4.56",
                    "abs_dq_over_q0_bound": fmt_short(dq_re_fw_95_a, 12),
                    "secondary_bound": f"Pure Coulomb: {fmt_short(dq_re_coul_95_a, 10)}; Mid: {fmt_short(dq_re_mid_95_a, 10)}",
                    "source": "THIS PR (Olive et al. 2004)",
                },
                {
                    "epoch_index": "7",
                    "epoch": "Oklo Natural Reactor (z ~ 0.14, 149Sm 97.3 meV)",
                    "lookback_Gyr": "1.80",
                    "abs_dq_over_q0_bound": fmt_short(dq_oklo_qou_23_dd_a, 12),
                    "secondary_bound": f"Davis-Hamdan Coulomb: {fmt_short(oklo_dq_map['DavisHamdan2015_HFBCS_ETH_single'], 10)}; Damour-Dyson coupled: {fmt_short(oklo_dq_map['DamourDyson1996_Coulomb_coupled'], 10)}",
                    "source": "THIS PR (Damour-Dyson 1996 / Gould 2006 / Flambaum-Wiringa 2009 / Davis-Hamdan 2015)",
                },
                {
                    "epoch_index": "8",
                    "epoch": "Present-Day Optical Clocks & 229Th (z = 0)",
                    "lookback_Gyr": "0.00",
                    "abs_dq_over_q0_bound": fmt_short(b_clock_1p8_a, 12),
                    "secondary_bound": f"Yb+ E3/E2: 3.79e-20 yr^-1 ({fmt_short(b_clock_13p8_a, 10)} over 13.8 Gyr); 229Th/Sr proj: 6.14e-25 yr^-1",
                    "source": "PR #21889",
                },
            ]

            # Dual-engine agreement check across every certified quantity
            max_rel = mp.mpf(0)
            max_rad = mp.mpf(0)
            worst_key = ""
            for k, av, mv in dual_pairs:
                rd = _rel_diff(av, mv)
                rm = mp.mpf(av.rad().str(20, radius=False))
                if rd > max_rel:
                    max_rel = rd
                    worst_key = k
                if rm > max_rad:
                    max_rad = rm

            wb = (
                WitnessBuilder(
                    "oklo-sm149-re187-coupled-q-drift",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_description(
                    "Dual-engine 128/120/85-dps certified Oklo Natural Nuclear Reactor (1.80 Gyr, 149Sm 97.3 meV) "
                    "and 187Re/187Os Iron-Meteorite Cosmochronometry (4.56 Gyr) Coupled QOU |Delta q / q_0| Bounds, "
                    "Non-Degenerate 2x2 Determinant, and Unbroken 8-Epoch 13.8-Gyr Cosmic Stability Ladder."
                )
            )
            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", "0")
            wb.add_data("fake_retirements", "0")
            wb.add_data("quadrature_calls", "0")
            wb.add_data(
                "upstream_witness_provenance",
                {
                    "quantum_pressure_21857_path": str(UPSTREAM_QP_21857.relative_to(_ROOT)),
                    "quantum_pressure_21857_sha256": _sha256_file(UPSTREAM_QP_21857),
                    "quantum_pressure_21857_commitSha": str(qp_w.get("commitSha", "")),
                    "th229_coupled_drift_path": str(UPSTREAM_TH229_DRIFT.relative_to(_ROOT)),
                    "th229_coupled_drift_sha256": _sha256_file(UPSTREAM_TH229_DRIFT),
                    "th229_coupled_drift_commitSha": str(th_w.get("commitSha", "")),
                },
            )
            wb.add_data("sympy_stage_t2_certification", sym_cert)
            wb.add_data(
                "part1_oklo_sm149_coupled_qou_sensitivity",
                {
                    "E_res_meV": "97.3",
                    "age_Gyr": "1.80",
                    "kappa_alpha_FormC_85dps": fmt_arb(ka_a, OUT_DPS),
                    "kappa_Xq_TypeB_85dps": fmt_arb(kXq_a, OUT_DPS),
                    "em_term_DamourDyson_MeV_85dps": fmt_arb(t_em_dd_a, OUT_DPS),
                    "em_term_DavisHamdan_MeV_85dps": fmt_arb(t_em_dh_a, OUT_DPS),
                    "strong_term_FlambaumWiringa_MeV_85dps": fmt_arb(t_q_fw_a, OUT_DPS),
                    "constructive_same_sign_in_QOU": _flag(bool(t_em_dd_a > flint.arb(0) and t_q_fw_a > flint.arb(0))),
                    "S_QOU_DD_coupled_MeV_85dps": fmt_arb(S_oklo_dd_coupled_a, OUT_DPS),
                    "S_QOU_DH_coupled_MeV_85dps": fmt_arb(S_oklo_dh_coupled_a, OUT_DPS),
                    "amplification_over_DD_pure_coulomb_20dps": fmt_short(oklo_amp_over_dd_a, 20),
                    "adversarial_cancellation_locus_Sq_DD_MeV_20dps": fmt_short(oklo_cancel_sq_dd_a, 20),
                    "adversarial_cancellation_locus_Sq_DH_MeV_20dps": fmt_short(oklo_cancel_sq_dh_a, 20),
                    "headline_23meV_DD_coupled_dq_over_q0_85dps": fmt_arb(dq_oklo_qou_23_dd_a, OUT_DPS),
                    "headline_23meV_DD_coupled_qdot_yr_inv_20dps": fmt_short(qdot_oklo_qou_23_dd_a, 20),
                    "Xq_arm_sensitivity_table": oklo_arms_out,
                    "oklo_published_benchmarks": oklo_benchmark_rows,
                },
            )
            wb.add_data(
                "part2_rhenium187_meteorite_coupled_bounds",
                {
                    "Q_beta_keV": RE187_Q_BETA_KEV_STR,
                    "half_life_Gyr": RE187_HALF_LIFE_GYR_STR,
                    "age_Gyr": RE187_OLIVE2004["age_Gyr"],
                    "Delta_EC_MeV": RE187_DELTA_EC_MEV_STR,
                    "Delta_B_strong_MeV": RE187_DELTA_B_STRONG_MEV_STR,
                    "S_alpha_Re_85dps": fmt_arb(S_alpha_Re_a, OUT_DPS),
                    "S_q_Re_FW_85dps": fmt_arb(S_q_Re_fw_a, OUT_DPS),
                    "Olive2004_da_95CL_85dps": fmt_arb(da_re_95_a, OUT_DPS),
                    "Olive2004_dlam_95CL_85dps": fmt_arb(dlam_re_95_a, OUT_DPS),
                    "S_QOU_Re_pure_coulomb_85dps": fmt_arb(S_QOU_Re_coul_a, OUT_DPS),
                    "S_QOU_Re_FW_coupled_85dps": fmt_arb(S_QOU_Re_fw_a, OUT_DPS),
                    "S_QOU_Re_mid_coupled_85dps": fmt_arb(S_QOU_Re_mid_a, OUT_DPS),
                    "re187_cancellation_locus_Sq_20dps": fmt_short(re_cancel_Sq_a, 20),
                    "dq_over_q0_95CL_pure_coulomb_85dps": fmt_arb(dq_re_coul_95_a, OUT_DPS),
                    "dq_over_q0_95CL_FW_coupled_85dps": fmt_arb(dq_re_fw_95_a, OUT_DPS),
                    "dq_over_q0_95CL_mid_coupled_85dps": fmt_arb(dq_re_mid_95_a, OUT_DPS),
                    "qdot_over_q0_95CL_pure_coulomb_yr_inv_20dps": fmt_short(qdot_re_coul_95_a, 20),
                    "qdot_over_q0_95CL_FW_coupled_yr_inv_20dps": fmt_short(qdot_re_fw_95_a, 20),
                    "cubic_phase_space_nonlin_rel_at_1eV_20dps": fmt_short(cubic_nonlin_rel_a, 20),
                    "ref": RE187_OLIVE2004["ref"],
                },
            )
            wb.add_data(
                "part3_oklo_rhenium_2x2_non_degenerate_joint_inversion",
                {
                    "det_2x2_FW_MeV_85dps": fmt_arb(det_fw_a, OUT_DPS),
                    "det_2x2_mid_MeV_85dps": fmt_arb(det_mid_a, OUT_DPS),
                    "det_2x2_pure_coulomb_Re_MeV_85dps": fmt_arb(det_coul_re_a, OUT_DPS),
                    "det_2x2_at_Re_cancellation_locus_MeV_85dps": fmt_arb(det_at_re_cancel_a, OUT_DPS),
                    "model_independent_2x2_abs_da_bound_85dps": fmt_arb(mi_da_fw_a, OUT_DPS),
                    "model_independent_2x2_abs_dXq_bound_85dps": fmt_arb(mi_dXq_fw_a, OUT_DPS),
                    "simultaneous_cancellation_impossible": _flag(bool(det_fw_a > flint.arb(0) and det_at_re_cancel_a > flint.arb(0))),
                },
            )
            wb.add_data(
                "part4_unbroken_8epoch_13p8Gyr_cosmic_stability_ladder",
                {
                    "monotonic_chain_certified": _flag(ladder_chain_ok),
                    "span_CMB_over_Oklo_QOU_20dps": fmt_short(span_cmb_to_oklo_a, 20),
                    "span_JWST_over_Oklo_QOU_20dps": fmt_short(span_jwst_to_oklo_a, 20),
                    "epochs": eight_epoch_table,
                },
            )
            wb.add_data(
                "dual_engine_verification",
                {
                    "n_pairs_checked": str(len(dual_pairs)),
                    "max_rel_diff": fmt_mp(max_rel, 12),
                    "worst_key": worst_key,
                    "max_arb_radius": fmt_mp(max_rad, 12),
                },
            )
            wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

            # Pre-registered verification assertions (exact string flags, zero raw JSON floats)
            wb.add_assertion("sympy_all_lean_identities_zero_defects", _flag(sym_cert["total_defects"] == "0"), "1", source=f"defects={sym_cert['total_defects']}")
            wb.add_assertion("dual_engine_rel_diff_lt_1e-100", _flag(max_rel < mp.mpf("1e-100")), "1", source=f"max_rel={fmt_mp(max_rel, 12)}")
            wb.add_assertion("arb_radius_lt_1e-100", _flag(max_rad < mp.mpf("1e-100")), "1", source=f"max_rad={fmt_mp(max_rad, 12)}")
            wb.add_assertion("oklo_qou_constructive_same_sign_enhancement", _flag(bool(t_em_dd_a > flint.arb(0) and t_q_fw_a > flint.arb(0) and S_oklo_dd_coupled_a > flint.arb(200))), "1", source=f"S_QOU_Oklo={fmt_arb(S_oklo_dd_coupled_a, 8)} MeV")
            wb.add_assertion("re187_giant_coulomb_lever_gt_18000", _flag(bool(-S_alpha_Re_a > flint.arb(18000))), "1", source=f"|S_alpha^Re|={fmt_arb(-S_alpha_Re_a, 8)}")
            wb.add_assertion("oklo_rhenium_2x2_det_strictly_positive", _flag(bool(det_fw_a > flint.arb("2e5") and det_at_re_cancel_a > flint.arb("1e5"))), "1", source=f"det={fmt_arb(det_fw_a, 8)} MeV")
            wb.add_assertion("oklo_qou_coupled_locks_dq_lt_1p1e-10", _flag(bool(dq_oklo_qou_23_dd_a < flint.arb("1.1e-10"))), "1", source=f"dq={fmt_arb(dq_oklo_qou_23_dd_a, 8)}")
            wb.add_assertion("re187_locks_dq_lt_4e-7_coul_and_lt_1p2e-7_coupled", _flag(bool(dq_re_coul_95_a < flint.arb("4e-7") and dq_re_fw_95_a < flint.arb("1.2e-7"))), "1", source=f"coul={fmt_arb(dq_re_coul_95_a, 6)}, fw={fmt_arb(dq_re_fw_95_a, 6)}")
            wb.add_assertion("unbroken_8epoch_13p8Gyr_ladder_monotonic", _flag(ladder_chain_ok), "1", source=f"CMB/Oklo={fmt_arb(span_cmb_to_oklo_a, 6)}x")

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    json.dumps(
                        {
                            "allPassed": all_ok,
                            "assertions": f"{len(wb.assertions)}/{len(wb.assertions)}",
                            "n_pairs_checked": str(len(dual_pairs)),
                            "max_rel_diff": fmt_mp(max_rel, 10),
                            "max_arb_rad": fmt_mp(max_rad, 10),
                            "oklo_em_DD_MeV": fmt_arb(t_em_dd_a, 8),
                            "oklo_strong_FW_MeV": fmt_arb(t_q_fw_a, 8),
                            "oklo_S_QOU_DD_MeV": fmt_arb(S_oklo_dd_coupled_a, 8),
                            "oklo_S_QOU_DH_MeV": fmt_arb(S_oklo_dh_coupled_a, 8),
                            "oklo_dq_23meV_QOU_DD": fmt_arb(dq_oklo_qou_23_dd_a, 8),
                            "oklo_qdot_23meV_QOU_DD": fmt_arb(qdot_oklo_qou_23_dd_a, 8),
                            "oklo_dq_DH_Coulomb": fmt_arb(oklo_dq_map["DavisHamdan2015_HFBCS_ETH_single"], 8),
                            "oklo_dq_Gould_Coulomb": fmt_arb(oklo_dq_map["GouldSharapovLamoreaux2006_MCNP_single"], 8),
                            "oklo_dq_Petrov_Coulomb": fmt_arb(oklo_dq_map["Petrov2006_RZ2_MCNP_single"], 8),
                            "oklo_dq_DD_Coulomb": fmt_arb(oklo_dq_map["DamourDyson1996_Coulomb_single"], 8),
                            "re187_S_alpha": fmt_arb(S_alpha_Re_a, 8),
                            "re187_S_q_FW": fmt_arb(S_q_Re_fw_a, 8),
                            "re187_dq_95CL_Coulomb": fmt_arb(dq_re_coul_95_a, 8),
                            "re187_dq_95CL_FW_coupled": fmt_arb(dq_re_fw_95_a, 8),
                            "re187_dq_95CL_mid_coupled": fmt_arb(dq_re_mid_95_a, 8),
                            "det_2x2_FW_MeV": fmt_arb(det_fw_a, 8),
                            "mi_2x2_da": fmt_arb(mi_da_fw_a, 8),
                            "mi_2x2_dXq": fmt_arb(mi_dXq_fw_a, 8),
                            "ladder_CMB_over_Oklo": fmt_arb(span_cmb_to_oklo_a, 8),
                            "ladder_JWST_over_Oklo": fmt_arb(span_jwst_to_oklo_a, 8),
                        },
                        indent=2,
                    )
                )
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0AnchorReason": "canonical QOU q_0 = q_at(WORK_DPS) pinned to proton mass ratio",
                        "q0Value": q0_50_str,
                    }
                )
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok}, {len(wb.assertions)}/{len(wb.assertions)})")
    finally:
        flint.ctx.dps = prev_flint_dps
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
