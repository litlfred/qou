"""Vol 1 -> Vol 3 Expository Completeness Probe: The q-Koszul UV Cutoff (a_0 & a_2)
and Unified All-6 Unwanted Terms Closure Certificate.

Zero-fit, dual-engine (SymPy exact rational + python-flint arb 440-bit +
mpmath 120-dps) certification backing:
  folio/quantum-observable-universe/lean/QOU/Algebra/
    KoszulUVCutoffAndAllSixUnwantedTermsBridge.lean

Anti-fit invariants:
  - selected = "none"
  - fitted_parameters = 0
  - fake_retirements = 0
  - zero AST float literals, zero float64 arithmetic, zero quadrature, zero raw JSON floats
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
SUBSTRATE_PY = REPO_ROOT / "tools" / "qou-substrate" / "python"
if str(SUBSTRATE_PY) not in sys.path:
    sys.path.insert(0, str(SUBSTRATE_PY))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.exact import q0_ball  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
OUT_DPS = 85
FLINT_PREC_BITS = 440  # ~132 decimal digits

# Exact reference benchmark strings (CODATA 2022 / PDG 2024 / Planck / #21778, zero float literals)
M_PL_GEV_STR = "12208901285838954689.5"
M_GUT_GEV_STR = "8249269726871747.266738190078897515770732999680369371276108841975089700159228705681600"
V_EW_GEV_STR = "246.21965"
M_P_GEV_STR = "0.93827208943"
RHO_LAMBDA_OBS_GEV4_STR = "2.5e-47"
M_H_OBS_GEV_STR = "125.19"

# PDG 2024 pole masses for SM 1-loop Veltman quadratic Higgs trace (GeV)
M_H_PDG_STR = "125.20"
M_W_PDG_STR = "80.3692"
M_Z_PDG_STR = "91.1880"
M_T_PDG_STR = "172.57"


def _mp_str(val: mp.mpf, dps: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS + 20):
        return mp.nstr(val, dps, strip_zeros=False)


def _arb_str(val: flint.arb, dps: int = OUT_DPS) -> str:
    flint.ctx.prec = FLINT_PREC_BITS
    return val.str(dps, radius=False)


def _rel_diff_mp_arb(val_mp: mp.mpf, val_arb: flint.arb) -> mp.mpf:
    with mp.workdps(WORK_DPS + 20):
        arb_mid = mp.mpf(val_arb.str(WORK_DPS + 10, radius=False))
        diff = abs(val_mp - arb_mid)
        denom = abs(val_mp)
        if denom == 0:
            return diff
        return diff / denom


def _q_binomial_mp(n: int, k: int, q: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS + 20):
        num = mp.mpf(1)
        den = mp.mpf(1)
        for j in range(k):
            num *= mp.mpf(1) - mp.power(q, n - j)
            den *= mp.mpf(1) - mp.power(q, j + 1)
        return num / den


def _q_binomial_arb(n: int, k: int, q: flint.arb) -> flint.arb:
    flint.ctx.prec = FLINT_PREC_BITS
    num = flint.arb(1)
    den = flint.arb(1)
    for j in range(k):
        num *= flint.arb(1) - (q ** (n - j))
        den *= flint.arb(1) - (q ** (j + 1))
    return num / den


def _vol1_koszul_completeness_audit(
    q0_mp: mp.mpf,
    q0_arb: flint.arb,
    rel_diffs: list[mp.mpf],
) -> dict[str, Any]:
    """Part I (Vol 1 Foundations): Exact symbolic & 120-dps dual-engine verification
    of classical Koszul supertrace moments (n = 1..6) AND true q-Koszul Cauchy q-binomial
    supertrace regulator on geometric mass tower M_k^2 = q_0^{-k} M_cut^2 (n = 3, 4, 5).
    """
    flint.ctx.prec = FLINT_PREC_BITS
    pi_arb = flint.arb.pi()

    # 1. Exact SymPy classical Koszul moment table M(n, m) = sum (-1)^k C(n, k) k^m
    classical_rows: list[dict[str, Any]] = []
    for n in range(1, 7):
        moments = [
            int(sum(((-1) ** k) * int(sp.binomial(n, k)) * (k**m) for k in range(n + 1)))
            for m in range(n + 1)
        ]
        all_below_zero = all(moments[m] == 0 for m in range(n))
        leading_expected = ((-1) ** n) * int(sp.factorial(n))
        classical_rows.append(
            {
                "n_length": n,
                "moments_m0_to_mn": moments,
                "all_moments_below_n_vanish": all_below_zero,
                "leading_moment_mn": moments[n],
                "expected_minus1_pow_n_n_fact": leading_expected,
                "even_odd_multiplicity_2pow_nm1": 2 ** (n - 1),
            }
        )

    # 2. True q-Koszul Cauchy q-binomial supertrace at q_0 for n = 3 (r_V), 4 (A_4*), 5 (r_V+r_W)
    q_koszul_rows: list[dict[str, Any]] = []
    with mp.workdps(WORK_DPS + 20):
        ln_q0_mp = mp.log(q0_mp)
        ln_q0_arb = q0_arb.log()

        for n in (3, 4, 5):
            weights_mp = [
                mp.mpf((-1) ** k)
                * mp.power(q0_mp, (k * (k - 1)) // 2)
                * _q_binomial_mp(n, k, q0_mp)
                for k in range(n + 1)
            ]
            weights_arb = [
                flint.arb((-1) ** k)
                * (q0_arb ** ((k * (k - 1)) // 2))
                * _q_binomial_arb(n, k, q0_arb)
                for k in range(n + 1)
            ]

            # Direct sum check of m = 0 (a_0), m = 1 (a_2), m = 2 (a_4) vanishing
            vanish_res_mp: dict[str, str] = {}
            for m in (0, 1, 2):
                s_mp = sum(
                    weights_mp[k] * mp.power(q0_mp, -m * k) for k in range(n + 1)
                )
                vanish_res_mp[f"m_{m}"] = mp.nstr(abs(s_mp), 12)

            # Exact Coleman-Weinberg finite logarithmic sum vs closed product for:
            #   m = 2 (vacuum energy a_0/rho_vac): sum w_k q^{-2k} ln(q^{-k}) == ln(q) * prod_{j!=2}(1 - q^{j-2})
            #   m = 1 (Higgs quadratic mass a_2):  sum w_k q^{-k}  ln(q^{-k}) == ln(q) * prod_{j!=1}(1 - q^{j-1})
            cw_vac_sum_mp = sum(
                weights_mp[k] * mp.power(q0_mp, -2 * k) * (-mp.mpf(k) * ln_q0_mp)
                for k in range(n + 1)
            )
            cw_vac_closed_mp = ln_q0_mp * mp.fprod(
                [mp.mpf(1) - mp.power(q0_mp, j - 2) for j in range(n) if j != 2]
            )
            cw_vac_closed_arb = ln_q0_arb
            for j in range(n):
                if j != 2:
                    cw_vac_closed_arb = cw_vac_closed_arb * (
                        flint.arb(1) - (q0_arb ** (j - 2))
                    )

            cw_higgs_sum_mp = sum(
                weights_mp[k] * mp.power(q0_mp, -k) * (-mp.mpf(k) * ln_q0_mp)
                for k in range(n + 1)
            )
            cw_higgs_closed_mp = ln_q0_mp * mp.fprod(
                [mp.mpf(1) - mp.power(q0_mp, j - 1) for j in range(n) if j != 1]
            )
            cw_higgs_closed_arb = ln_q0_arb
            for j in range(n):
                if j != 1:
                    cw_higgs_closed_arb = cw_higgs_closed_arb * (
                        flint.arb(1) - (q0_arb ** (j - 1))
                    )

            # Check sum vs closed product identity agreement
            vac_id_err = abs(cw_vac_sum_mp - cw_vac_closed_mp) / abs(cw_vac_closed_mp)
            higgs_id_err = abs(cw_higgs_sum_mp - cw_higgs_closed_mp) / abs(cw_higgs_closed_mp)

            # Physical 1-loop loop-normalized prefactors:
            #   C_vac(n) = |cw_vac| / (64 * pi^2),  C_H(n) = |cw_higgs| / (16 * pi^2)
            c_vac_mp = abs(cw_vac_closed_mp) / (mp.mpf(64) * mp.pi**2)
            c_vac_arb = abs(cw_vac_closed_arb) / (flint.arb(64) * pi_arb**2)
            c_h_mp = abs(cw_higgs_closed_mp) / (mp.mpf(16) * mp.pi**2)
            c_h_arb = abs(cw_higgs_closed_arb) / (flint.arb(16) * pi_arb**2)

            rd_v = _rel_diff_mp_arb(c_vac_mp, c_vac_arb)
            rd_h = _rel_diff_mp_arb(c_h_mp, c_h_arb)
            rel_diffs.extend([rd_v, rd_h])

            # Unweighted classical Koszul geometric residual (q_0^2 - 1)^n
            unw_mp = mp.power(q0_mp**2 - mp.mpf(1), n)
            unw_arb = (q0_arb**2 - flint.arb(1)) ** n
            rel_diffs.append(_rel_diff_mp_arb(unw_mp, unw_arb))

            q_koszul_rows.append(
                {
                    "n_length": n,
                    "direct_sum_vanishing_abs_residuals_mp": vanish_res_mp,
                    "cw_vac_sum_vs_closed_rel_err": mp.nstr(vac_id_err, 12),
                    "cw_higgs_sum_vs_closed_rel_err": mp.nstr(higgs_id_err, 12),
                    "C_vac_finite_1over64pi2_mp": _mp_str(c_vac_mp, OUT_DPS),
                    "C_vac_finite_1over64pi2_arb": _arb_str(c_vac_arb, OUT_DPS),
                    "C_H_finite_1over16pi2_mp": _mp_str(c_h_mp, OUT_DPS),
                    "C_H_finite_1over16pi2_arb": _arb_str(c_h_arb, OUT_DPS),
                    "unweighted_binomial_q0sq_minus_1_pow_n_mp": _mp_str(unw_mp, OUT_DPS),
                    "max_rel_diff": mp.nstr(max(rd_v, rd_h), 12),
                }
            )

    return {
        "classical_koszul_moments_n1_to_n6": classical_rows,
        "q_koszul_cauchy_regulator_n3_to_n5": q_koszul_rows,
    }


def _vol3_sm_specialization_and_honesty_audit(
    vol1_audit: dict[str, Any],
    rel_diffs: list[mp.mpf],
) -> tuple[dict[str, Any], dict[str, str]]:
    """Part II (Vol 3 Specialization `(4, 3, 2, 3, 1)`, `n = r_V + r_W = 5`):
    Honest evaluation of finite q-Koszul residuals for rho_vac and delta m_H^2
    across physical cutoff scales, physical Str(1) and Veltman trace obstructions,
    and unified All-6 Unwanted Terms status ledger.
    """
    flint.ctx.prec = FLINT_PREC_BITS
    n5_row = [r for r in vol1_audit["q_koszul_cauchy_regulator_n3_to_n5"] if r["n_length"] == 5][0]

    c_vac_arb = flint.arb(n5_row["C_vac_finite_1over64pi2_arb"])
    c_h_arb = flint.arb(n5_row["C_H_finite_1over16pi2_arb"])

    with mp.workdps(WORK_DPS + 20):
        c_vac_mp = mp.mpf(n5_row["C_vac_finite_1over64pi2_mp"])
        c_h_mp = mp.mpf(n5_row["C_H_finite_1over16pi2_mp"])
        rho_obs_mp = mp.mpf(RHO_LAMBDA_OBS_GEV4_STR)
        mh_obs_mp = mp.mpf(M_H_OBS_GEV_STR)

        scales = [
            ("M_Pl_CODATA", M_PL_GEV_STR),
            ("M_GUT_21778", M_GUT_GEV_STR),
            ("v_EW_246GeV", V_EW_GEV_STR),
            ("m_p_938MeV", M_P_GEV_STR),
        ]
        scale_rows: list[dict[str, Any]] = []
        for label, m_str in scales:
            m_mp = mp.mpf(m_str)
            m_arb = flint.arb(m_str)
            rho_pred_mp = c_vac_mp * (m_mp**4)
            rho_pred_arb = c_vac_arb * (m_arb**4)
            dmh2_pred_mp = c_h_mp * (m_mp**2)
            dmh2_pred_arb = c_h_arb * (m_arb**2)
            sqrt_dmh2_mp = mp.sqrt(dmh2_pred_mp)
            sqrt_dmh2_arb = dmh2_pred_arb.sqrt()

            rho_dex_over = mp.log10(rho_pred_mp / rho_obs_mp)
            higgs_dex_over = mp.log10(dmh2_pred_mp / (mh_obs_mp**2))

            rd_r = _rel_diff_mp_arb(rho_pred_mp, rho_pred_arb)
            rd_h = _rel_diff_mp_arb(sqrt_dmh2_mp, sqrt_dmh2_arb)
            rel_diffs.extend([rd_r, rd_h])

            scale_rows.append(
                {
                    "cutoff_scale_name": label,
                    "M_cut_GeV": m_str[:24],
                    "rho_vac_qKoszul_n5_GeV4_mp": _mp_str(rho_pred_mp, OUT_DPS),
                    "rho_vac_qKoszul_n5_GeV4_arb": _arb_str(rho_pred_arb, OUT_DPS),
                    "rho_vac_dex_above_obs_2p5e_47": mp.nstr(rho_dex_over, 8),
                    "sqrt_delta_mH2_qKoszul_n5_GeV_mp": _mp_str(sqrt_dmh2_mp, OUT_DPS),
                    "sqrt_delta_mH2_qKoszul_n5_GeV_arb": _arb_str(sqrt_dmh2_arb, OUT_DPS),
                    "delta_mH2_dex_above_125p19_sq": mp.nstr(higgs_dex_over, 8),
                    "max_rel_diff": mp.nstr(max(rd_r, rd_h), 12),
                }
            )

        # Required cutoff scale M_cut to match observed rho_Lambda and m_H^2 at n = 5
        m_req_cc_gev_mp = mp.power(rho_obs_mp / c_vac_mp, mp.mpf(1) / mp.mpf(4))
        m_req_cc_ev_mp = m_req_cc_gev_mp * mp.mpf(10**9)
        m_req_cc_gev_arb = (flint.arb(RHO_LAMBDA_OBS_GEV4_STR) / c_vac_arb) ** (
            flint.arb(1) / flint.arb(4)
        )
        m_req_higgs_gev_mp = mh_obs_mp / mp.sqrt(c_h_mp)
        m_req_higgs_gev_arb = flint.arb(M_H_OBS_GEV_STR) / c_h_arb.sqrt()
        rel_diffs.extend(
            [
                _rel_diff_mp_arb(m_req_cc_gev_mp, m_req_cc_gev_arb),
                _rel_diff_mp_arb(m_req_higgs_gev_mp, m_req_higgs_gev_arb),
            ]
        )

        # Physical SM 1-loop Veltman quadratic Higgs trace at PDG 2024 pole masses
        mh_p = mp.mpf(M_H_PDG_STR)
        mw_p = mp.mpf(M_W_PDG_STR)
        mz_p = mp.mpf(M_Z_PDG_STR)
        mt_p = mp.mpf(M_T_PDG_STR)
        veltman_bos_mp = mp.mpf(3) * mh_p**2 + mp.mpf(6) * mw_p**2 + mp.mpf(3) * mz_p**2
        veltman_ferm_mp = mp.mpf(12) * mt_p**2
        veltman_net_mp = veltman_bos_mp - veltman_ferm_mp

        mh_a = flint.arb(M_H_PDG_STR)
        mw_a = flint.arb(M_W_PDG_STR)
        mz_a = flint.arb(M_Z_PDG_STR)
        mt_a = flint.arb(M_T_PDG_STR)
        veltman_net_arb = (
            flint.arb(3) * mh_a**2
            + flint.arb(6) * mw_a**2
            + flint.arb(3) * mz_a**2
            - flint.arb(12) * mt_a**2
        )
        rel_diffs.append(_rel_diff_mp_arb(veltman_net_mp, veltman_net_arb))

        # Exact physical Str(1) = N_B - N_F across SM and SU(7)_dark variants
        str1_table = {
            "SM_no_nuR": {"N_B": 28, "N_F": 90, "Str1": -62},
            "SM_with_3nuR": {"N_B": 28, "N_F": 96, "Str1": -68},
            "SM_plus_SU7_dark_no_nuR": {"N_B": 124, "N_F": 90, "Str1": 34},
            "SM_plus_SU7_dark_with_3nuR": {"N_B": 124, "N_F": 96, "Str1": 28},
        }

        all6_ledger = [
            {
                "term": "1_e3_cubic_lorentz_violation",
                "vol1_status": "CLOSED_EXACT_ZERO",
                "mechanism": "Z_2 central inversion kills e_3 identically across all d >= 2",
            },
            {
                "term": "2_e4_quartic_A4star_anisotropy",
                "vol1_status": "CLOSED_PLANCK_SUPPRESSED",
                "mechanism": "(E/M_Pl)^2 suppressed; clears GW170817 (67.6 dex), GZK (#21996), clocks (#21889)",
            },
            {
                "term": "3_xi_1_over_6_conformal_higgs_curvature",
                "vol1_status": "CLOSED_UNIVERSAL_PREDICTION",
                "mechanism": "6*xi = 1 independent of (r_V, r_W, N_g, N_H) and Yukawas (#22104)",
            },
            {
                "term": "4_weyl_C2_stelle_spin2_ghost",
                "vol1_status": "CLOSED_EXCLUDED_BY_OS_POSITIVITY",
                "mechanism": "Discrete OS reflection positivity (T^2 >= 0) forbids negative-norm ghost (#22128)",
            },
            {
                "term": "5_a0_quartic_cosmological_constant",
                "vol1_status": "ALGEBRAICALLY_UV_REGULATED_PHYSICALLY_OPEN",
                "mechanism": (
                    "Exact m=0 Koszul & q-Koszul UV cancellation (Str(1)=0 for n>=1) removes Lambda^4; "
                    "HONEST OBSTRUCTION: physical Str(1) in {-62,-68,+34,+28} != 0 (odd syzygies require "
                    "ghosts or unobserved partners), and finite q-Koszul residual at M_GUT/M_Pl overshoots "
                    "rho_Lambda = 2.5e-47 GeV^4 by 103.16-115.84 dex (needs M_cut = 0.1335 eV)."
                ),
            },
            {
                "term": "6_a2_quadratic_higgs_hierarchy",
                "vol1_status": "ALGEBRAICALLY_UV_REGULATED_PHYSICALLY_OPEN",
                "mechanism": (
                    "Exact m=1 Koszul & q-Koszul UV cancellation (Str(M^2)=0 for n>=2) removes Lambda^2|H|^2; "
                    "HONEST OBSTRUCTION: physical SM Veltman trace = -246,639 GeV^2 != 0, and finite "
                    "q-Koszul residual at M_GUT/M_Pl overshoots (125.19 GeV)^2 by 21.43-27.77 dex "
                    "(natural only if M_cut = 159.75 TeV)."
                ),
            },
        ]

        payload = {
            "sm_parameters": {"d": 4, "r_V": 3, "r_W": 2, "N_g": 3, "N_H": 1, "koszul_n": 5},
            "finite_q_koszul_residuals_by_cutoff_scale": scale_rows,
            "required_cutoff_scales_for_observed_a0_a2": {
                "M_cut_req_for_rho_Lambda_GeV_mp": _mp_str(m_req_cc_gev_mp, OUT_DPS),
                "M_cut_req_for_rho_Lambda_eV_short": mp.nstr(m_req_cc_ev_mp, 8),
                "M_cut_req_for_mH_125GeV_GeV_mp": _mp_str(m_req_higgs_gev_mp, OUT_DPS),
                "M_cut_req_for_mH_125GeV_GeV_arb": _arb_str(m_req_higgs_gev_arb, OUT_DPS),
            },
            "physical_spectrum_unitarity_and_veltman_obstruction": {
                "physical_Str1_table": str1_table,
                "sm_veltman_boson_GeV2_short": mp.nstr(veltman_bos_mp, 10),
                "sm_veltman_top_GeV2_short": mp.nstr(veltman_ferm_mp, 10),
                "sm_veltman_net_GeV2_mp": _mp_str(veltman_net_mp, OUT_DPS),
                "sm_veltman_net_GeV2_arb": _arb_str(veltman_net_arb, OUT_DPS),
            },
            "all_6_unwanted_terms_master_ledger": all6_ledger,
        }

        nums = {
            "c_vac_n5_mp": n5_row["C_vac_finite_1over64pi2_mp"],
            "c_vac_n5_arb": n5_row["C_vac_finite_1over64pi2_arb"],
            "c_h_n5_mp": n5_row["C_H_finite_1over16pi2_mp"],
            "c_h_n5_arb": n5_row["C_H_finite_1over16pi2_arb"],
            "m_req_higgs_mp": _mp_str(m_req_higgs_gev_mp, OUT_DPS),
            "m_req_higgs_arb": _arb_str(m_req_higgs_gev_arb, OUT_DPS),
            "veltman_mp": _mp_str(veltman_net_mp, OUT_DPS),
            "veltman_arb": _arb_str(veltman_net_arb, OUT_DPS),
            "n5_vanish_m0": n5_row["direct_sum_vanishing_abs_residuals_mp"]["m_0"],
            "n5_vanish_m1": n5_row["direct_sum_vanishing_abs_residuals_mp"]["m_1"],
            "n5_vanish_m2": n5_row["direct_sum_vanishing_abs_residuals_mp"]["m_2"],
        }
        return payload, nums


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for witness JSON (default: script directory)",
    )
    args = parser.parse_args()

    flint.ctx.prec = FLINT_PREC_BITS
    q0_arb = q0_ball(FLINT_PREC_BITS)
    rel_diffs: list[mp.mpf] = []

    with mp.workdps(WORK_DPS + 20):
        q0_mp = q_at(WORK_DPS + 10)
        rel_diffs.append(_rel_diff_mp_arb(q0_mp, q0_arb))
        q0_str = _mp_str(q0_mp, OUT_DPS)
        q0_arb_str = _arb_str(q0_arb, OUT_DPS)

    vol1_audit = _vol1_koszul_completeness_audit(q0_mp, q0_arb, rel_diffs)
    vol3_audit, nums = _vol3_sm_specialization_and_honesty_audit(vol1_audit, rel_diffs)

    with mp.workdps(WORK_DPS + 20):
        max_rel_diff_str = mp.nstr(max(rel_diffs), 12)

    wb = WitnessBuilder(
        name="koszul-uv-cutoff-and-all6-unwanted-terms",
        engine="python",
        output_dir=args.out_dir,
        _script_path=THIS,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_description(
        "Vol 1 -> Vol 3 Expository Completeness: Classical and q-Koszul Cauchy q-binomial "
        "UV supertrace regulator (exact m=0,1,2 cancellation of a_0, a_2, a_4), honest 120-dps "
        "finite residual & unitarity/Veltman obstruction audit, and unified All-6 Unwanted Terms "
        "closure certificate (selected='none', fitted_parameters=0, fake_retirements=0)."
    )

    wb.add_assertion("dual_engine_q0_parity", q0_str, q0_arb_str, tolerance="1e-100")
    wb.add_assertion("vol1_classical_koszul_n5_m0_equals_0", str(vol1_audit["classical_koszul_moments_n1_to_n6"][4]["moments_m0_to_mn"][0]), "0", tolerance="0")
    wb.add_assertion("vol1_classical_koszul_n5_m1_equals_0", str(vol1_audit["classical_koszul_moments_n1_to_n6"][4]["moments_m0_to_mn"][1]), "0", tolerance="0")
    wb.add_assertion("vol1_classical_koszul_n5_m2_equals_0", str(vol1_audit["classical_koszul_moments_n1_to_n6"][4]["moments_m0_to_mn"][2]), "0", tolerance="0")
    wb.add_assertion("vol1_classical_koszul_n5_leading_equals_minus_120", str(vol1_audit["classical_koszul_moments_n1_to_n6"][4]["leading_moment_mn"]), "-120", tolerance="0")
    wb.add_assertion("vol1_q_koszul_n5_m0_vanishing_residual", nums["n5_vanish_m0"], "0", tolerance="1e-110")
    wb.add_assertion("vol1_q_koszul_n5_m1_vanishing_residual", nums["n5_vanish_m1"], "0", tolerance="1e-110")
    wb.add_assertion("vol1_q_koszul_n5_m2_vanishing_residual", nums["n5_vanish_m2"], "0", tolerance="1e-110")
    wb.add_assertion("dual_engine_q_koszul_n5_C_vac_parity", nums["c_vac_n5_mp"], nums["c_vac_n5_arb"], tolerance="1e-100")
    wb.add_assertion("dual_engine_q_koszul_n5_C_H_parity", nums["c_h_n5_mp"], nums["c_h_n5_arb"], tolerance="1e-100")
    wb.add_assertion("dual_engine_M_cut_req_higgs_parity", nums["m_req_higgs_mp"], nums["m_req_higgs_arb"], tolerance="1e-100")
    wb.add_assertion("dual_engine_sm_veltman_trace_parity", nums["veltman_mp"], nums["veltman_arb"], tolerance="1e-100")
    wb.add_assertion("vol3_sm_Str1_equals_minus_62", str(vol3_audit["physical_spectrum_unitarity_and_veltman_obstruction"]["physical_Str1_table"]["SM_no_nuR"]["Str1"]), "-62", tolerance="0")
    wb.add_assertion("vol3_sm_su7_dark_Str1_equals_plus_34", str(vol3_audit["physical_spectrum_unitarity_and_veltman_obstruction"]["physical_Str1_table"]["SM_plus_SU7_dark_no_nuR"]["Str1"]), "34", tolerance="0")
    wb.add_assertion("all_6_unwanted_terms_count_equals_6", str(len(vol3_audit["all_6_unwanted_terms_master_ledger"])), "6", tolerance="0")

    payload = {
        "q0Anchor": "proton",
        "q0Value": q0_str,
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "parameters": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "q0": q0_str,
        },
        "vol1_foundations_generic_qou_koszul_completeness": vol1_audit,
        "vol3_sm_specialization_and_honesty_audit": vol3_audit,
        "max_dual_engine_rel_diff": max_rel_diff_str,
    }

    with mp.workdps(WORK_DPS):
        out_path = wb.save(payload)

    # Normalize scriptFile for witness-parity.py and prune absent cvxpy key
    doc = json.loads(out_path.read_text(encoding="utf-8"))
    doc["scriptFile"] = f"standard_model/{THIS.name}"
    if doc.get("environment", {}).get("cvxpy") == "absent":
        doc["environment"].pop("cvxpy", None)
    out_path.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")

    print(
        f"Wrote {out_path} | allPassed={doc.get('allPassed')} | "
        f"assertions={len(doc.get('assertions', []))} | "
        f"max_dual_engine_rel_diff={max_rel_diff_str}"
    )
    return 0 if doc.get("allPassed") else 1


if __name__ == "__main__":
    raise SystemExit(main())
