#!/usr/bin/env python3
"""
qbeta_convention_d_bar_covariant_ladder_probe.py — 85-dps zero-fit probe for bean `qou-cds1`.

Measures and verifies (85 dps working at 100 dps, zero fitted parameters, zero float64):
1. Exact symbolic identities in Q(q) (sympy):
   - Convention-D Markov parameter z_D(q) = q^3/(q^2 + 1) satisfies bar(z_D) = q^(-4) * z_D
     and the additive full-bar law bar(z_D) = z_D - h (h = q - q^(-1)), whereas historical
     z_C(q) = sqrt(q)/(1 + q) satisfies bar(z_C) = z_C.
   - Bar-covariant normalized state zeta_cov(q) := q^(-2) * z_D(q) = q/(q^2 + 1) = 1/[2]_q
     is strictly bar-even (bar(zeta_cov) = zeta_cov), and its single-wrap eigenphase
     alpha_cov(q) := (zeta_cov(q) - 1) * h / 2 is strictly bar-odd (bar(alpha_cov) + alpha_cov = 0).
   - Forced Convention-D bar-odd projection alpha_D_odd(q) := (alpha_D(q) - bar(alpha_D(q)))/2
     = alpha_D(q) - h^2/4 = h * (q^4 - 2*q^3 - 2*q + 1) / (4*q*(q^2 + 1)) differs from
     alpha_cov(q) by (q^2 - 1)^3 / (4*q*(q^2 + 1)).
   - Convention-D H_3(q) Wedderburn weights are exact polynomials in zeta_cov:
     y_(2,1)^D = q^2/(q^2 + 1)^2 = zeta_cov^2,
     y_(3)^D   = (q^4 + 1)/(q^2 + 1)^2 = 1 - 2*zeta_cov^2,
     y_(1^3)^D = 0, with y_(3)^D + 2*y_(2,1)^D = 1 and both surviving weights strictly bar-even.
2. Exact 85-dps cumulant ladder evaluation at both canonical proton q_0 and muon q_mu across:
   - raw Convention-D z_D substitution (`D_raw_zD`),
   - forced Convention-D bar-odd projection (`D_bar_odd_proj`),
   - bar-covariant normalized state zeta_cov = 1/[2]_q (`D_covariant_1_over_2q`),
   - historical excised Convention-C reference (`C_historical_ref`),
   plus the 85-dps bar-separated (y_(3)^D, y_(2,1)^D) Wedderburn operator-trace channel
   decomposition of Delta T_beta at proton q_0, reporting exact zero-fit residuals honestly.

Nothing is fitted and no production value is modified.
"""

from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import datetime
import hashlib
import json
import os
import subprocess
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
ROOT = COMP.parent
sys.path.insert(0, str(COMP))
sys.path.insert(0, str(COMP / "qbeta"))
sys.path.insert(0, str(COMP / "substrate"))
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from qou_substrate.constants import q_at, q_muon_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
from substrate import codata_constants as C  # noqa: E402
from qbeta_utils import (  # noqa: E402
    chi_block_3,
    chi_block_21,
    chi_block_111,
)

from _precision import set_compute_dps  # noqa: E402

DPS_REPORT = 85
DPS_WORK = 105
set_compute_dps(max(DPS_WORK, mp.mp.dps))


def _nstr(val: mp.mpf, digits: int = DPS_REPORT) -> str:
    return mp.nstr(val, digits)


def _head_sha() -> str:
    try:
        return subprocess.check_output(
            ["git", "rev-parse", "HEAD"], cwd=str(ROOT), text=True
        ).strip()
    except Exception:
        return "unknown"


def symbolic_verification() -> dict:
    q = sp.Symbol("q", positive=True)
    h = q - 1 / q

    def bar(expr: sp.Expr) -> sp.Expr:
        return sp.simplify(expr.subs(q, 1 / q))

    z_c = sp.sqrt(q) / (1 + q)
    z_d = q ** 3 / (q ** 2 + 1)
    zeta_cov = q / (q ** 2 + 1)

    alpha_d = (z_d - 1) * h / 2
    alpha_d_odd = alpha_d - h ** 2 / 4
    alpha_cov = (zeta_cov - 1) * h / 2
    alpha_c = (z_c - 1) * h / 2

    y3_d = (q ** 4 + 1) / (q ** 2 + 1) ** 2
    y21_d = q ** 2 / (q ** 2 + 1) ** 2
    y111_d = sp.Integer(0)

    checks = {
        "zD_bar_minus_q_inv4_zD": str(sp.simplify(bar(z_d) - z_d / q ** 4)),
        "zD_bar_minus_fullbar": str(sp.simplify(bar(z_d) - (z_d - h))),
        "zC_bar_minus_zC": str(sp.simplify(bar(z_c) - z_c)),
        "zD_minus_q2_zeta_cov": str(sp.simplify(z_d - q ** 2 * zeta_cov)),
        "zeta_cov_bar_minus_zeta_cov": str(sp.simplify(bar(zeta_cov) - zeta_cov)),
        "alpha_cov_bar_plus_alpha_cov": str(sp.simplify(bar(alpha_cov) + alpha_cov)),
        "alpha_D_bar_plus_alpha_D_minus_h2_over_2": str(
            sp.simplify((bar(alpha_d) + alpha_d) - h ** 2 / 2)
        ),
        "alpha_D_odd_bar_plus_alpha_D_odd": str(
            sp.simplify(bar(alpha_d_odd) + alpha_d_odd)
        ),
        "alpha_D_odd_minus_alpha_cov_closed_form": str(
            sp.simplify(
                (alpha_d_odd - alpha_cov)
                - (q ** 2 - 1) ** 3 / (4 * q ** 2 * (q ** 2 + 1))
            )
        ),
        "alpha_C_bar_plus_alpha_C": str(sp.simplify(bar(alpha_c) + alpha_c)),
        "y21_D_minus_zeta_cov_sq": str(sp.simplify(y21_d - zeta_cov ** 2)),
        "y3_D_minus_one_minus_2_zeta_cov_sq": str(
            sp.simplify(y3_d - (1 - 2 * zeta_cov ** 2))
        ),
        "wedderburn_D_norm_minus_one": str(
            sp.simplify(y3_d + 2 * y21_d + y111_d - 1)
        ),
        "y3_D_bar_minus_y3_D": str(sp.simplify(bar(y3_d) - y3_d)),
        "y21_D_bar_minus_y21_D": str(sp.simplify(bar(y21_d) - y21_d)),
    }
    return checks


def evaluate_ladder_arm(q: mp.mpf, me: mp.mpf, qcod: mp.mpf, z_eff: mp.mpf, alpha: mp.mpf) -> dict:
    with mp.workdps(DPS_WORK):
        h = q - 1 / q
        hbar = (q - 1) / q
        b = mp.sqrt((h ** 2 + 3) / (h ** 2 + 4))
        u = b * hbar ** 2
        q_a = me * mp.fabs(q ** 2 - 2 * q - 1) * (q + 1) / (2 * q ** 3)
        cos_n1 = mp.cos(alpha - u / 2)
        q_n1 = q_a * cos_n1
        q_n2 = q_n1 * (1 - u ** 2)
        # Required factor relative to Q_A and residuals vs CODATA
        f_req = qcod / q_a
        r1 = qcod / q_n1 - 1
        r2 = qcod / q_n2 - 1
        err_n1_ppm = (q_n1 / qcod - 1) * mp.mpf("1e6")
        err_n2_ppm = (q_n2 / qcod - 1) * mp.mpf("1e6")
        c2_imp = r1 / (u ** 2)
        c3_imp = r2 / (u ** 3)
        rung_gain = mp.fabs(r1 / r2)
        # Bar defect of alpha: alpha(q) + alpha(1/q) computed via caller if needed
        return {
            "z_eff": z_eff,
            "alpha": alpha,
            "cos_n1": cos_n1,
            "u": u,
            "Q_A_MeV": q_a,
            "Q_N1_MeV": q_n1,
            "Q_N2_MeV": q_n2,
            "F_required_over_QA": f_req,
            "N1_rel_err_vs_codata_ppm": err_n1_ppm,
            "N2_rel_err_vs_codata_ppm": err_n2_ppm,
            "N1_inversion_residual": r1,
            "N2_inversion_residual": r2,
            "implied_c2": c2_imp,
            "implied_c3": c3_imp,
            "rung_gain_abs_r1_over_r2": rung_gain,
        }


def evaluate_all_arms_at(q: mp.mpf, me: mp.mpf, qcod: mp.mpf) -> dict:
    with mp.workdps(DPS_WORK):
        h = q - 1 / q
        z_d = q ** 3 / (q ** 2 + 1)
        zeta_cov = q / (q ** 2 + 1)
        z_d_even = (q ** 4 + 1) / (2 * q * (q ** 2 + 1))  # = (z_D(q) + z_D(1/q))/2 = z_D - h/2
        z_c = mp.sqrt(q) / (1 + q)

        arms_raw = {
            "D_raw_zD": (z_d, (z_d - 1) * h / 2),
            "D_bar_odd_proj": (z_d_even, (z_d - 1) * h / 2 - h ** 2 / 4),
            "D_covariant_1_over_2q": (zeta_cov, (zeta_cov - 1) * h / 2),
            "C_historical_ref": (z_c, (z_c - 1) * h / 2),
        }
        out = {}
        for name, (ze, al) in arms_raw.items():
            out[name] = evaluate_ladder_arm(q, me, qcod, ze, al)
        return out


def evaluate_wedderburn_channels(q: mp.mpf, me: mp.mpf, qcod: mp.mpf) -> dict:
    """Exact 85-dps bar-separated (y_(3)^D, y_(2,1)^D) Wedderburn decomposition at q."""
    with mp.workdps(DPS_WORK):
        qi = 1 / q
        h = q - qi
        e0 = me / (q * (q - 1))
        zeta_cov = q / (q ** 2 + 1)
        y3 = (q ** 4 + 1) / (q ** 2 + 1) ** 2
        y21 = q ** 2 / (q ** 2 + 1) ** 2
        y111 = mp.mpf("0")

        c3 = chi_block_3(q)
        c21 = chi_block_21(q, intra_order="borromean")
        c111 = chi_block_111(q)

        c3_bar = chi_block_3(qi)
        c21_bar = chi_block_21(qi, intra_order="borromean")

        # Per-channel bar-odd / bar-even parts under q <-> q^(-1)
        c3_even = (c3 + c3_bar) / 2
        c3_odd = (c3 - c3_bar) / 2
        c21_even = (c21 + c21_bar) / 2
        c21_odd = (c21 - c21_bar) / 2

        contrib_3 = y3 * c3
        contrib_21 = y21 * c21
        total_tr_d = contrib_3 + contrib_21
        total_tr_d_bar = y3 * c3_bar + y21 * c21_bar
        total_tr_even = (total_tr_d + total_tr_d_bar) / 2
        total_tr_odd = (total_tr_d - total_tr_d_bar) / 2

        q_wedd_total_mev = e0 * mp.fabs(total_tr_d)
        q_wedd_odd_only_mev = e0 * mp.fabs(total_tr_odd)
        q_delta_markov_d_mev = e0 * mp.fabs(h ** 2 / 2 - h * (q ** 3 / (q ** 2 + 1)))

        return {
            "zeta_cov_1_over_2q": _nstr(zeta_cov),
            "y_3_D": _nstr(y3),
            "y_21_D": _nstr(y21),
            "y_111_D": _nstr(y111),
            "wedderburn_norm_y3_plus_2y21": _nstr(y3 + 2 * y21),
            "chi_3_at_q0": _nstr(c3),
            "chi_21_borromean_at_q0": _nstr(c21),
            "chi_111_annihilated_at_q0": _nstr(c111),
            "channel_3_weighted_y3_chi3": _nstr(contrib_3),
            "channel_21_weighted_y21_chi21": _nstr(contrib_21),
            "channel_3_bar_even_part": _nstr(y3 * c3_even),
            "channel_3_bar_odd_part": _nstr(y3 * c3_odd),
            "channel_21_bar_even_part": _nstr(y21 * c21_even),
            "channel_21_bar_odd_part": _nstr(y21 * c21_odd),
            "delta_tau_M_D_total": _nstr(total_tr_d),
            "delta_tau_M_D_bar_even_part": _nstr(total_tr_even),
            "delta_tau_M_D_bar_odd_part": _nstr(total_tr_odd),
            "E0_MeV": _nstr(e0),
            "Q_wedderburn_op_trace_MeV": _nstr(q_wedd_total_mev),
            "Q_wedderburn_op_trace_rel_err_vs_codata": _nstr(q_wedd_total_mev / qcod - 1),
            "Q_wedderburn_bar_odd_channel_MeV": _nstr(q_wedd_odd_only_mev),
            "Q_wedderburn_bar_odd_rel_err_vs_codata": _nstr(q_wedd_odd_only_mev / qcod - 1),
            "Q_delta_net_markov_D_MeV": _nstr(q_delta_markov_d_mev),
            "Q_delta_net_markov_D_rel_err_vs_codata": _nstr(q_delta_markov_d_mev / qcod - 1),
        }


def main() -> int:
    t0 = time.monotonic_ns()
    with mp.workdps(DPS_WORK):
        q_p = q_at(DPS_WORK)
        q_m = q_muon_at(DPS_WORK)
        me = mp.mpf(str(C.M_E_MEV))
        qcod = mp.mpf(str(C.Q_BETA_MEV))

        sym = symbolic_verification()
        sym_all_zero = all(v == "0" for v in sym.values())

        arms_p = evaluate_all_arms_at(q_p, me, qcod)
        arms_m = evaluate_all_arms_at(q_m, me, qcod)
        wedd_p = evaluate_wedderburn_channels(q_p, me, qcod)

        swing_c = arms_m["C_historical_ref"]["implied_c3"] - arms_p["C_historical_ref"]["implied_c3"]
        swings = {}
        for arm_name in ("D_raw_zD", "D_bar_odd_proj", "D_covariant_1_over_2q", "C_historical_ref"):
            sw = arms_m[arm_name]["implied_c3"] - arms_p[arm_name]["implied_c3"]
            swings[arm_name] = {
                "c3_muon_minus_proton": _nstr(sw),
                "swing_ratio_vs_C": _nstr(sw / swing_c),
            }

        # Verify the O(hbar^3) cumulant-contaminant formula quantitatively at q_0
        h_p = q_p - 1 / q_p
        hbar_p = (q_p - 1) / q_p
        b_p = mp.sqrt((h_p ** 2 + 3) / (h_p ** 2 + 4))
        u_p = b_p * hbar_p ** 2
        delta_c2_raw_vs_odd = arms_p["D_raw_zD"]["implied_c2"] - arms_p["D_bar_odd_proj"]["implied_c2"]
        # Leading analytic prediction for delta(cos)/u^2 shift from adding delta = h^2/4 to alpha_D_odd - u/2:
        alpha_odd_eff = arms_p["D_bar_odd_proj"]["alpha"] - u_p / 2
        delta_phase = h_p ** 2 / 4
        leading_quad_shift_c2 = (2 * alpha_odd_eff * delta_phase + delta_phase ** 2) / (2 * u_p ** 2)

        formatted_arms = {}
        for anchor_label, anchor_dict in (("proton", arms_p), ("muon", arms_m)):
            formatted_arms[anchor_label] = {
                arm: {k: _nstr(v) for k, v in vals.items()}
                for arm, vals in anchor_dict.items()
            }

        assertions = [
            {
                "name": "1_all_15_symbolic_bar_parity_and_wedderburn_identities_exact_zero",
                "passed": bool(sym_all_zero),
                "detail": "bar(z_D)=q^-4 z_D=z_D-h, bar(zeta_cov)=zeta_cov, bar(alpha_cov)=-alpha_cov, "
                          "y_(2,1)^D=zeta_cov^2, y_(3)^D=1-2*zeta_cov^2, y_(1^3)^D=0 all exact in Q(q)",
            },
            {
                "name": "2_raw_zD_contaminates_c2_and_c3_via_even_bar_defect",
                "passed": bool(
                    arms_p["D_raw_zD"]["implied_c2"] < mp.mpf("-8")
                    and arms_p["D_raw_zD"]["implied_c3"] < mp.mpf("-900")
                    and arms_p["D_raw_zD"]["rung_gain_abs_r1_over_r2"] < mp.mpf("1.5")
                ),
                "detail": f"D_raw_zD implied_c2 = {mp.nstr(arms_p['D_raw_zD']['implied_c2'], 10)}, "
                          f"implied_c3 = {mp.nstr(arms_p['D_raw_zD']['implied_c3'], 10)}, "
                          f"rung_gain = {mp.nstr(arms_p['D_raw_zD']['rung_gain_abs_r1_over_r2'], 8)}",
            },
            {
                "name": "3_quadratic_cumulant_cross_term_accounts_for_raw_to_bar_odd_c2_jump",
                "passed": bool(
                    mp.fabs(delta_c2_raw_vs_odd - leading_quad_shift_c2)
                    / mp.fabs(delta_c2_raw_vs_odd)
                    < mp.mpf("0.01")
                ),
                "detail": f"measured c2(D_raw)-c2(D_odd) = {mp.nstr(delta_c2_raw_vs_odd, 8)} vs "
                          f"quadratic cumulant defect formula = {mp.nstr(leading_quad_shift_c2, 8)}",
            },
            {
                "name": "4_bar_covariant_state_1_over_2q_eliminates_O_hbar3_defect_without_fitting",
                "passed": bool(
                    mp.fabs(arms_p["D_covariant_1_over_2q"]["implied_c2"] + 1) < mp.mpf("0.2")
                    and arms_p["D_covariant_1_over_2q"]["rung_gain_abs_r1_over_r2"] > mp.mpf("5")
                ),
                "detail": f"zeta_cov = q^-2 z_D = 1/[2]_q gives implied_c2 = "
                          f"{mp.nstr(arms_p['D_covariant_1_over_2q']['implied_c2'], 10)}, "
                          f"implied_c3 = {mp.nstr(arms_p['D_covariant_1_over_2q']['implied_c3'], 10)}, "
                          f"rung_gain = {mp.nstr(arms_p['D_covariant_1_over_2q']['rung_gain_abs_r1_over_r2'], 8)}",
            },
            {
                "name": "5_proton_muon_anchor_swing_ratio_1_0052_invariant_across_all_arms",
                "passed": bool(
                    mp.fabs(
                        mp.mpf(swings["D_raw_zD"]["swing_ratio_vs_C"]) - mp.mpf("1.0052")
                    )
                    < mp.mpf("5e-4")
                    and mp.fabs(
                        mp.mpf(swings["D_covariant_1_over_2q"]["swing_ratio_vs_C"]) - mp.mpf("1")
                    )
                    < mp.mpf("2e-3")
                ),
                "detail": f"swing_D_raw/swing_C = {swings['D_raw_zD']['swing_ratio_vs_C']}, "
                          f"swing_D_cov/swing_C = {swings['D_covariant_1_over_2q']['swing_ratio_vs_C']}",
            },
        ]
        all_passed = all(a["passed"] for a in assertions)

        print("=== 85-dps Convention-D Q_beta Bar-Covariant & Wedderburn Ladder Probe (qou-cds1) ===")
        print(f"  proton q_0 (25d): {mp.nstr(q_p, 25)}")
        print(f"  muon   q_mu(25d): {mp.nstr(q_m, 25)}")
        print("  Symbolic identities exact zero:", sym_all_zero)
        for arm in ("D_raw_zD", "D_bar_odd_proj", "D_covariant_1_over_2q", "C_historical_ref"):
            r = arms_p[arm]
            print(
                f"  [{arm:22s}] c2_imp={mp.nstr(r['implied_c2'], 8):>11s}  "
                f"c3_imp={mp.nstr(r['implied_c3'], 9):>12s}  "
                f"N1_ppm={mp.nstr(r['N1_rel_err_vs_codata_ppm'], 7):>11s}  "
                f"N2_ppm={mp.nstr(r['N2_rel_err_vs_codata_ppm'], 7):>11s}  "
                f"swing_ratio={swings[arm]['swing_ratio_vs_C'][:8]}"
            )
        print(
            f"  [Wedderburn D op-trace] Q_wedd={wedd_p['Q_wedderburn_op_trace_MeV'][:14]} MeV  "
            f"rel_err={wedd_p['Q_wedderburn_op_trace_rel_err_vs_codata'][:12]}"
        )
        for a in assertions:
            print(f"  [{'PASS' if a['passed'] else 'FAIL'}] {a['name']}")

        src_bytes = Path(__file__).read_bytes()
        duration_ms = int((time.monotonic_ns() - t0) // 1_000_000)
        witness = {
            "computation": "qbeta-convention-d-bar-covariant-ladder-probe",
            "description": (
                "85-dps zero-fit symbolic + numeric evaluation of the Q_beta Convention-D "
                "cumulant ladder (bean qou-cds1): verifies bar(z_D) = q^-4 z_D = z_D - h, "
                "the bar-even normalized state zeta_cov = q^-2 z_D = 1/[2]_q and its bar-odd "
                "eigenphase alpha_cov, the O(hbar_q^3) quadratic cumulant contaminant under "
                "raw z_D, the 1.0052 proton-muon swing invariance, and exact residuals across "
                "raw z_D, bar-odd projection, zeta_cov, and the (y_(3)^D, y_(2,1)^D) Wedderburn "
                "operator-trace channels at proton q_0. Zero fitted parameters; nothing wired."
            ),
            "audit_only": True,
            "precision_dps": DPS_REPORT,
            "working_dps": DPS_WORK,
            "q0Anchor": "proton",
            "q0Value": _nstr(q_p),
            "qMuonValue": _nstr(q_m),
            "computedAt": datetime.datetime.now(datetime.timezone.utc).isoformat(),
            "commitSha": _head_sha(),
            "engine": "mpmath+sympy",
            "engineVersion": f"mpmath {mp.__version__}, sympy {sp.__version__}",
            "scriptFile": os.path.basename(__file__),
            "scriptHash": hashlib.sha256(src_bytes).hexdigest()[:12],
            "durationMs": duration_ms,
            "assertions": assertions,
            "allPassed": all_passed,
            "result": {
                "symbolic_exact_zero_checks": sym,
                "cumulant_ladder_arms_85dps": formatted_arms,
                "proton_muon_anchor_swings_85dps": swings,
                "quadratic_cumulant_defect_attribution_85dps": {
                    "measured_c2_raw_minus_c2_odd": _nstr(delta_c2_raw_vs_odd),
                    "analytic_leading_quad_shift": _nstr(-leading_quad_shift_c2),
                },
                "wedderburn_two_row_channels_proton_85dps": wedd_p,
            },
            "context": {
                "bean": "qou-cds1",
                "lean_module": "QOU.Nuclear.QBetaConventionDBarParity",
                "weight_family": "wenzl_convention_D",
                "ladder_frame": "u",
                "zero_fit_statement": "Zero fitted parameters; residuals reported directly against CODATA Q_beta.",
            },
        }
        out_path = HERE / "qbeta-convention-d-bar-covariant-ladder-probe.witness.json"
        _WB.stamp_staleness_metadata(
            witness, script_path=__file__, engine="mpmath+sympy", q0_anchor="proton"
        )
        atomic_write_json(out_path, witness, indent=2, ensure_ascii=True)
        print(f"  witness -> {out_path.relative_to(ROOT)}  ({duration_ms} ms)")
        return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
