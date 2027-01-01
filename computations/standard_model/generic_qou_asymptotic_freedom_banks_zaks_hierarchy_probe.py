"""Track-2 Pillar 10: Generic-QOU (r_V, N_g) Asymptotic Freedom, 2-Loop Banks-Zaks
Conformal Window, and Exponential Planck-to-Hadron / SU(7)_dark Scale Hierarchy Probe.

Zero-fit, dual-engine (SymPy exact rational + python-flint arb 480-bit +
mpmath 130-dps) certification backing:
  folio/quantum-observable-universe/lean/QOU/StandardModel/
    GenericQOUAsymptoticFreedomBanksZaksAndHierarchyBridge.lean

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

WORK_DPS = 130
OUT_DPS = 90
FLINT_PREC_BITS = 480  # ~144 decimal digits

# Upstream landed #21859 / #21778 headline Bidoublet_100 anchor strings (85+ dps, zero float64)
M_GUT_HEADLINE_GEV_STR = (
    "8249269726871747.266738190078897515770732999680369371276108841975089700159228705681600"
)
INV_ALPHA_GUT_HEADLINE_STR = (
    "44.76383231056008517769468092454873379092741225694775871116660917827553730169866833140"
)
ALPHA_INV_0_FORMC_STR = "137.035999174"
LAMBDA_QCD_NF3_21859_GEV_STR = "0.3658139102360982285157337922368634066451008475954878912522456310402509584887256555116"
R_BAR_UV_21859_STR = "295.2168544266767537301781243748540678060221094948739496679009940771552289576151470655"
M_P_CODATA_GEV_STR = "0.93827208816"


def _mp_str(val: mp.mpf, dps: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS + 20):
        return mp.nstr(val, dps, strip_zeros=False)


def _arb_str(val: flint.arb, dps: int = OUT_DPS) -> str:
    flint.ctx.prec = FLINT_PREC_BITS
    return val.str(dps, radius=False)


def _rel_diff_mp_arb(val_mp: mp.mpf, val_arb: flint.arb) -> mp.mpf:
    with mp.workdps(WORK_DPS + 20):
        arb_mid = mp.mpf(val_arb.str(WORK_DPS + 12, radius=False))
        diff = abs(val_mp - arb_mid)
        denom = abs(val_mp)
        if denom == 0:
            return diff
        return diff / denom


def _rat_to_mp(r: sp.Rational) -> mp.mpf:
    with mp.workdps(WORK_DPS + 20):
        return mp.mpf(int(r.p)) / mp.mpf(int(r.q))


def _rat_to_arb(r: sp.Rational) -> flint.arb:
    flint.ctx.prec = FLINT_PREC_BITS
    return flint.arb(int(r.p)) / flint.arb(int(r.q))


def _beta_exact(r_v: int, n_g: int) -> tuple[sp.Rational, sp.Rational]:
    """Exact Caswell-Jones 1-loop b_0 and 2-loop b_1 for SU(r_V) with n_f = 2*N_g Dirac quarks."""
    b0 = sp.Rational(11 * r_v - 4 * n_g, 3)
    b1 = sp.Rational(34 * r_v**3 - 26 * r_v**2 * n_g + 6 * n_g, 3 * r_v)
    return b0, b1


def _two_loop_lambda_dual(
    m_uv_mp: mp.mpf,
    m_uv_arb: flint.arb,
    inv_alpha_mp: mp.mpf,
    inv_alpha_arb: flint.arb,
    b0_rat: sp.Rational,
    b1_rat: sp.Rational,
) -> tuple[dict[str, str], mp.mpf]:
    """Dual-engine 130-dps computation of 1-loop and exact 2-loop RG-invariant
    confinement scale Lambda_conf from UV scale M_UV and inverse coupling 1/alpha_UV:
      Lambda_1L = M_UV * exp(-2*pi / (b0 * alpha_UV))
      Lambda_2L_asymp = Lambda_1L * (b0 * alpha_UV / (4*pi))^(-b1 / (2*b0^2))
      Lambda_2L_exact = Lambda_2L_asymp * (1 + b1 * alpha_UV / (4*pi*b0))^(+b1 / (2*b0^2))
    """
    flint.ctx.prec = FLINT_PREC_BITS
    b0_arb = _rat_to_arb(b0_rat)
    b1_arb = _rat_to_arb(b1_rat)
    pi_arb = flint.arb.pi()
    alpha_arb = flint.arb(1) / inv_alpha_arb
    exp_pow_arb = b1_arb / (flint.arb(2) * b0_arb * b0_arb)

    l1_arb = (flint.arb(2) * pi_arb * inv_alpha_arb) / b0_arb
    lam1_arb = m_uv_arb * (-l1_arb).exp()
    arg_arb = (b0_arb * alpha_arb) / (flint.arb(4) * pi_arb)
    lam2_asymp_arb = lam1_arb * (arg_arb ** (-exp_pow_arb))
    corr_arb = (flint.arb(1) + (b1_arb * alpha_arb) / (flint.arb(4) * pi_arb * b0_arb)) ** exp_pow_arb
    lam2_exact_arb = lam2_asymp_arb * corr_arb
    log10_hier_arb = (m_uv_arb / lam2_exact_arb).log() / flint.arb(10).log()

    with mp.workdps(WORK_DPS + 20):
        b0_mp = _rat_to_mp(b0_rat)
        b1_mp = _rat_to_mp(b1_rat)
        pi_mp = mp.pi
        alpha_mp = mp.mpf(1) / inv_alpha_mp
        exp_pow_mp = b1_mp / (mp.mpf(2) * b0_mp * b0_mp)

        l1_mp = (mp.mpf(2) * pi_mp * inv_alpha_mp) / b0_mp
        lam1_mp = m_uv_mp * mp.exp(-l1_mp)
        arg_mp = (b0_mp * alpha_mp) / (mp.mpf(4) * pi_mp)
        lam2_asymp_mp = lam1_mp * mp.power(arg_mp, -exp_pow_mp)
        corr_mp = mp.power(
            mp.mpf(1) + (b1_mp * alpha_mp) / (mp.mpf(4) * pi_mp * b0_mp),
            exp_pow_mp,
        )
        lam2_exact_mp = lam2_asymp_mp * corr_mp
        log10_hier_mp = mp.log10(m_uv_mp / lam2_exact_mp)

        rds = [
            _rel_diff_mp_arb(lam1_mp, lam1_arb),
            _rel_diff_mp_arb(lam2_asymp_mp, lam2_asymp_arb),
            _rel_diff_mp_arb(lam2_exact_mp, lam2_exact_arb),
            _rel_diff_mp_arb(log10_hier_mp, log10_hier_arb),
        ]
        max_rd = max(rds)

        row = {
            "L_1L_ln_MUV_over_Lambda1L_mp": _mp_str(l1_mp, OUT_DPS),
            "Lambda_1L_GeV_mp": _mp_str(lam1_mp, OUT_DPS),
            "Lambda_1L_GeV_arb": _arb_str(lam1_arb, OUT_DPS),
            "Lambda_2L_asymp_GeV_mp": _mp_str(lam2_asymp_mp, OUT_DPS),
            "Lambda_2L_exact_GeV_mp": _mp_str(lam2_exact_mp, OUT_DPS),
            "Lambda_2L_exact_GeV_arb": _arb_str(lam2_exact_arb, OUT_DPS),
            "log10_MUV_over_Lambda_2L_exact_mp": _mp_str(log10_hier_mp, OUT_DPS),
            "log10_MUV_over_Lambda_2L_exact_arb": _arb_str(log10_hier_arb, OUT_DPS),
            "max_rel_diff": mp.nstr(max_rd, 12),
        }
        return row, max_rd


def _build_phase_diagram_audit() -> tuple[dict[str, Any], list[mp.mpf]]:
    """Exact SymPy + 130-dps FLINT/mpmath phase diagram across r_V in {2, 3, 5, 7}."""
    flint.ctx.prec = FLINT_PREC_BITS
    pi_arb = flint.arb.pi()
    rel_diffs: list[mp.mpf] = []

    # Verify algebraic Casimir identity symbolically
    rv_s, ng_s = sp.symbols("r_V N_g")
    ca_s = rv_s
    cf_s = (rv_s**2 - 1) / (2 * rv_s)
    tf_s = sp.Rational(1, 2)
    nf_s = 2 * ng_s
    b1_casimir = sp.Rational(34, 3) * ca_s**2 - (sp.Rational(20, 3) * ca_s + 4 * cf_s) * tf_s * nf_s
    b1_closed = (34 * rv_s**3 - 26 * rv_s**2 * ng_s + 6 * ng_s) / (3 * rv_s)
    casimir_identity_exact = sp.simplify(b1_casimir - b1_closed) == 0

    phase_tables: dict[str, list[dict[str, Any]]] = {}
    phase_summaries: dict[str, dict[str, Any]] = {}

    for r_v in (2, 3, 5, 7):
        max_ng_scan = max(9, (11 * r_v) // 4 + 2)
        rows: list[dict[str, Any]] = []
        confining_ngs: list[int] = []
        bz_ngs: list[int] = []
        landau_first: int | None = None

        for n_g in range(max_ng_scan + 1):
            b0, b1 = _beta_exact(r_v, n_g)
            if b0 <= 0:
                phase = "LANDAU_POLE"
                if landau_first is None:
                    landau_first = n_g
            elif b1 > 0:
                phase = "CONFINING"
                confining_ngs.append(n_g)
            elif b1 < 0:
                phase = "BANKS_ZAKS_CONFORMAL"
                bz_ngs.append(n_g)
            else:
                phase = "CRITICAL_B1_ZERO"

            entry: dict[str, Any] = {
                "r_V": r_v,
                "N_g": n_g,
                "n_f": 2 * n_g,
                "b0_exact": str(b0),
                "b1_exact": str(b1),
                "phase": phase,
            }

            if phase == "BANKS_ZAKS_CONFORMAL":
                with mp.workdps(WORK_DPS + 20):
                    b0_mp = _rat_to_mp(b0)
                    b1_mp = _rat_to_mp(b1)
                    alpha_star_mp = -mp.mpf(4) * mp.pi * b0_mp / b1_mp
                    b0_arb = _rat_to_arb(b0)
                    b1_arb = _rat_to_arb(b1)
                    alpha_star_arb = -(flint.arb(4) * pi_arb * b0_arb) / b1_arb
                    rd = _rel_diff_mp_arb(alpha_star_mp, alpha_star_arb)
                    rel_diffs.append(rd)
                    entry["alpha_star_BZ_mp"] = _mp_str(alpha_star_mp, OUT_DPS)
                    entry["alpha_star_BZ_arb"] = _arb_str(alpha_star_arb, OUT_DPS)
                    entry["alpha_star_rel_diff"] = mp.nstr(rd, 12)

            if n_g <= 9 or phase == "BANKS_ZAKS_CONFORMAL" or n_g == landau_first:
                rows.append(entry)

        phase_tables[f"SU_{r_v}"] = rows
        phase_summaries[f"SU_{r_v}"] = {
            "r_V": r_v,
            "confining_Ng_window": [min(confining_ngs), max(confining_ngs)],
            "banks_zaks_Ng_window": [min(bz_ngs), max(bz_ngs)],
            "landau_pole_onset_Ng": landau_first,
            "confining_count": len(confining_ngs),
            "banks_zaks_count": len(bz_ngs),
        }

    return {
        "casimir_identity_exact_zero": casimir_identity_exact,
        "phase_summaries": phase_summaries,
        "phase_tables": phase_tables,
    }, rel_diffs


def _build_hierarchy_and_su7_audit() -> tuple[dict[str, Any], dict[str, str], str, list[mp.mpf]]:
    """130-dps dual-engine dimensional-transmutation hierarchy across (r_V, N_g)
    and non-fitted SU(7)_dark UV-coupling census (selected = 'none').
    """
    flint.ctx.prec = FLINT_PREC_BITS
    q0_arb = q0_ball(FLINT_PREC_BITS)
    m_gut_arb = flint.arb(M_GUT_HEADLINE_GEV_STR)
    inv_a_gut_arb = flint.arb(INV_ALPHA_GUT_HEADLINE_STR)
    inv_a0_arb = flint.arb(ALPHA_INV_0_FORMC_STR)
    s_cell_arb = (q0_arb - flint.arb(1)) ** 2 / (q0_arb**3)
    inv_s_cell_arb = flint.arb(1) / s_cell_arb
    hbar_q_sq_arb = (flint.arb(1) - flint.arb(1) / q0_arb) ** 2
    inv_hbar_q_sq_arb = flint.arb(1) / hbar_q_sq_arb
    lam_qcd_21859_arb = flint.arb(LAMBDA_QCD_NF3_21859_GEV_STR)
    r_bar_uv_arb = flint.arb(R_BAR_UV_21859_STR)

    rel_diffs: list[mp.mpf] = []

    with mp.workdps(WORK_DPS + 20):
        q0_mp = q_at(WORK_DPS + 10)
        m_gut_mp = mp.mpf(M_GUT_HEADLINE_GEV_STR)
        inv_a_gut_mp = mp.mpf(INV_ALPHA_GUT_HEADLINE_STR)
        inv_a0_mp = mp.mpf(ALPHA_INV_0_FORMC_STR)
        s_cell_mp = mp.power(q0_mp - mp.mpf(1), 2) / mp.power(q0_mp, 3)
        inv_s_cell_mp = mp.mpf(1) / s_cell_mp
        hbar_q_sq_mp = mp.power(mp.mpf(1) - mp.mpf(1) / q0_mp, 2)
        inv_hbar_q_sq_mp = mp.mpf(1) / hbar_q_sq_mp
        lam_qcd_21859_mp = mp.mpf(LAMBDA_QCD_NF3_21859_GEV_STR)
        r_bar_uv_mp = mp.mpf(R_BAR_UV_21859_STR)

        rel_diffs.extend(
            [
                _rel_diff_mp_arb(q0_mp, q0_arb),
                _rel_diff_mp_arb(inv_s_cell_mp, inv_s_cell_arb),
                _rel_diff_mp_arb(inv_hbar_q_sq_mp, inv_hbar_q_sq_arb),
            ]
        )

        # 1. Unified-coupling (alpha_UV = alpha_GUT) confinement scale across confining (r_V, N_g)
        unified_benchmarks = [
            ("SU2_pure_glue", 2, 0),
            ("SU2_Ng2", 2, 2),
            ("SU3_pure_glue", 3, 0),
            ("SU3_SM_Ng3", 3, 3),
            ("SU3_Ng4_edge", 3, 4),
            ("SU5_pure_glue", 5, 0),
            ("SU5_Ng3", 5, 3),
            ("SU7_dark_pure_glue", 7, 0),
            ("SU7_dark_Ng3", 7, 3),
            ("SU7_dark_Ng9_edge", 7, 9),
        ]
        unified_rows: list[dict[str, Any]] = []
        sm_lam2_mp = mp.mpf(0)
        su7_at_gut_lam2_mp = mp.mpf(0)
        su7_at_gut_lam2_arb = flint.arb(0)
        for label, r_v, n_g in unified_benchmarks:
            b0, b1 = _beta_exact(r_v, n_g)
            calc, rd = _two_loop_lambda_dual(
                m_gut_mp, m_gut_arb, inv_a_gut_mp, inv_a_gut_arb, b0, b1
            )
            rel_diffs.append(rd)
            row = {
                "label": label,
                "r_V": r_v,
                "N_g": n_g,
                "b0_exact": str(b0),
                "b1_exact": str(b1),
                **calc,
            }
            if label == "SU3_SM_Ng3":
                sm_lam2_mp = mp.mpf(calc["Lambda_2L_exact_GeV_mp"])
            if label == "SU7_dark_pure_glue":
                su7_at_gut_lam2_mp = mp.mpf(calc["Lambda_2L_exact_GeV_mp"])
                su7_at_gut_lam2_arb = flint.arb(calc["Lambda_2L_exact_GeV_arb"])
            unified_rows.append(row)

        # 2. Pure-glue SU(7)_dark (b0 = 77/3, b1 = 1666/3) non-fitted UV-coupling census
        b0_su7, b1_su7 = _beta_exact(7, 0)
        su7_uv_arms = [
            ("arm_1_alpha_GUT_21778", "1/alpha_GUT = 44.7638", inv_a_gut_mp, inv_a_gut_arb),
            ("arm_2_hbar_q0_sq", "1/hbar_q0^2 = 101.8622", inv_hbar_q_sq_mp, inv_hbar_q_sq_arb),
            ("arm_3_S_cell_4", "1/S_cell_4 = 113.0648", inv_s_cell_mp, inv_s_cell_arb),
            ("arm_4_alpha_0_FormC", "1/alpha_0 = 137.0360", inv_a0_mp, inv_a0_arb),
            (
                "arm_5_equal_L_11_over_3_inv_alpha_GUT",
                "(11/3) / alpha_GUT = 164.1341",
                mp.mpf(11) * inv_a_gut_mp / mp.mpf(3),
                flint.arb(11) * inv_a_gut_arb / flint.arb(3),
            ),
        ]
        su7_census_rows: list[dict[str, Any]] = []
        su7_at_a0_lam2_mp = mp.mpf(0)
        su7_at_a0_lam2_arb = flint.arb(0)
        for arm_id, desc, inv_a_mp, inv_a_arb in su7_uv_arms:
            calc, rd = _two_loop_lambda_dual(
                m_gut_mp, m_gut_arb, inv_a_mp, inv_a_arb, b0_su7, b1_su7
            )
            rel_diffs.append(rd)
            lam2_mp = mp.mpf(calc["Lambda_2L_exact_GeV_mp"])
            ratio_to_qcd_21859 = lam2_mp / lam_qcd_21859_mp
            ratio_to_sm_1step = lam2_mp / sm_lam2_mp
            if arm_id == "arm_4_alpha_0_FormC":
                su7_at_a0_lam2_mp = lam2_mp
                su7_at_a0_lam2_arb = flint.arb(calc["Lambda_2L_exact_GeV_arb"])
            su7_census_rows.append(
                {
                    "arm": arm_id,
                    "uv_coupling_description": desc,
                    "inv_alpha_UV_mp": _mp_str(inv_a_mp, OUT_DPS),
                    "ratio_Lambda_SU7_over_Lambda_QCD_21859_mp": _mp_str(ratio_to_qcd_21859, OUT_DPS),
                    "ratio_Lambda_SU7_over_Lambda_SM_1step_mp": _mp_str(ratio_to_sm_1step, OUT_DPS),
                    **calc,
                }
            )

        # 3. Exact required inv_alpha_{SU(7)}(M_GUT) (1-loop leading target) to land at
        #    1 GeV and 5 GeV (bracketing W12 #22098 dark-baryon 4.38-5.63 GeV window)
        b0_su7_mp = _rat_to_mp(b0_su7)
        b0_su7_arb = _rat_to_arb(b0_su7)
        inv_a_req_1gev_mp = (b0_su7_mp / (mp.mpf(2) * mp.pi)) * mp.log(m_gut_mp / mp.mpf(1))
        inv_a_req_1gev_arb = (b0_su7_arb / (flint.arb(2) * flint.arb.pi())) * (m_gut_arb / flint.arb(1)).log()
        inv_a_req_5gev_mp = (b0_su7_mp / (mp.mpf(2) * mp.pi)) * mp.log(m_gut_mp / mp.mpf(5))
        inv_a_req_5gev_arb = (b0_su7_arb / (flint.arb(2) * flint.arb.pi())) * (m_gut_arb / flint.arb(5)).log()
        rel_diffs.extend(
            [
                _rel_diff_mp_arb(inv_a_req_1gev_mp, inv_a_req_1gev_arb),
                _rel_diff_mp_arb(inv_a_req_5gev_mp, inv_a_req_5gev_arb),
            ]
        )

        # 4. Honest F26 remaining Planck-clock dilation factor (from #21859 / #22050)
        f26_rem_mp = r_bar_uv_mp / inv_s_cell_mp
        f26_rem_arb = r_bar_uv_arb / inv_s_cell_arb
        rel_diffs.append(_rel_diff_mp_arb(f26_rem_mp, f26_rem_arb))

        q0_mp_str = _mp_str(q0_mp, OUT_DPS)
        payload = {
            "upstream_anchors": {
                "M_GUT_GeV_21778_21859": M_GUT_HEADLINE_GEV_STR,
                "inv_alpha_GUT_21778_21859": INV_ALPHA_GUT_HEADLINE_STR,
                "inv_S_cell_4_mp": _mp_str(inv_s_cell_mp, OUT_DPS),
                "inv_hbar_q0_sq_mp": _mp_str(inv_hbar_q_sq_mp, OUT_DPS),
                "inv_alpha_0_FormC": ALPHA_INV_0_FORMC_STR,
                "Lambda_QCD_nf3_21859_GeV": LAMBDA_QCD_NF3_21859_GEV_STR,
            },
            "unified_alpha_GUT_hierarchy_table": unified_rows,
            "su7_dark_nonfitted_uv_coupling_census": su7_census_rows,
            "su7_dark_required_inv_alpha_at_MGUT_1loop": {
                "target_Lambda_1GeV_inv_alpha_mp": _mp_str(inv_a_req_1gev_mp, OUT_DPS),
                "target_Lambda_1GeV_inv_alpha_arb": _arb_str(inv_a_req_1gev_arb, OUT_DPS),
                "target_Lambda_5GeV_inv_alpha_mp": _mp_str(inv_a_req_5gev_mp, OUT_DPS),
                "target_Lambda_5GeV_inv_alpha_arb": _arb_str(inv_a_req_5gev_arb, OUT_DPS),
            },
            "f26_honest_quarantine": {
                "status": "OPEN",
                "fake_retirements": 0,
                "R_bar_UV_21859": R_BAR_UV_21859_STR,
                "remaining_dilation_factor_RbarUV_times_Scell_mp": _mp_str(f26_rem_mp, OUT_DPS),
                "remaining_dilation_factor_RbarUV_times_Scell_arb": _arb_str(f26_rem_arb, OUT_DPS),
                "note": (
                    "Stage-1 QCD dimensional transmutation generates ~16.5 decades exponentially "
                    "without fine-tuning; 1/S_cell_4 adds 2.05 decades; the remaining O(2.611) "
                    "geometric dilation prefactor stays honestly OPEN."
                ),
            },
        }
        nums = {
            "q0_mp_str": q0_mp_str,
            "q0_arb_str": _arb_str(q0_arb, OUT_DPS),
            "sm_log10_hier_mp": unified_rows[3]["log10_MUV_over_Lambda_2L_exact_mp"],
            "sm_log10_hier_arb": unified_rows[3]["log10_MUV_over_Lambda_2L_exact_arb"],
            "su7_gut_lam2_mp": _mp_str(su7_at_gut_lam2_mp, OUT_DPS),
            "su7_gut_lam2_arb": _arb_str(su7_at_gut_lam2_arb, OUT_DPS),
            "su7_a0_lam2_mp": _mp_str(su7_at_a0_lam2_mp, OUT_DPS),
            "su7_a0_lam2_arb": _arb_str(su7_at_a0_lam2_arb, OUT_DPS),
            "req_5gev_mp": _mp_str(inv_a_req_5gev_mp, OUT_DPS),
            "req_5gev_arb": _arb_str(inv_a_req_5gev_arb, OUT_DPS),
            "f26_rem_mp": _mp_str(f26_rem_mp, OUT_DPS),
            "f26_rem_arb": _arb_str(f26_rem_arb, OUT_DPS),
        }
        return payload, nums, q0_mp_str, rel_diffs


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for witness JSON (default: script directory)",
    )
    args = parser.parse_args()

    phase_audit, rds1 = _build_phase_diagram_audit()
    hier_audit, nums, q0_str, rds2 = _build_hierarchy_and_su7_audit()

    with mp.workdps(WORK_DPS + 20):
        max_rel_diff = max(rds1 + rds2)
        max_rel_diff_str = mp.nstr(max_rel_diff, 12)

    wb = WitnessBuilder(
        name="generic-qou-asymptotic-freedom-banks-zaks-hierarchy",
        engine="python",
        output_dir=args.out_dir,
        _script_path=THIS,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_description(
        "Track-2 Pillar 10: Generic-QOU (r_V, N_g) asymptotic freedom, 2-loop Caswell-Jones "
        "Banks-Zaks conformal window across r_V in {2, 3, 5, 7}, exponential dimensional-"
        "transmutation hierarchy, non-fitted SU(7)_dark UV-coupling census (selected='none'), "
        "and honest F26 quarantine (130-dps dual FLINT+mpmath)."
    )

    sums = phase_audit["phase_summaries"]
    wb.add_assertion(
        "caswell_jones_b1_casimir_identity_exact",
        str(int(phase_audit["casimir_identity_exact_zero"])),
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "su2_confining_max_Ng_equals_2",
        str(sums["SU_2"]["confining_Ng_window"][1]),
        "2",
        tolerance="0",
    )
    wb.add_assertion(
        "su2_landau_onset_Ng_equals_6",
        str(sums["SU_2"]["landau_pole_onset_Ng"]),
        "6",
        tolerance="0",
    )
    wb.add_assertion(
        "su3_confining_max_Ng_equals_4",
        str(sums["SU_3"]["confining_Ng_window"][1]),
        "4",
        tolerance="0",
    )
    wb.add_assertion(
        "su3_banks_zaks_count_equals_4_Ng_5_to_8",
        str(sums["SU_3"]["banks_zaks_count"]),
        "4",
        tolerance="0",
    )
    wb.add_assertion(
        "su3_landau_onset_Ng_equals_9",
        str(sums["SU_3"]["landau_pole_onset_Ng"]),
        "9",
        tolerance="0",
    )
    wb.add_assertion(
        "su5_confining_max_Ng_equals_6",
        str(sums["SU_5"]["confining_Ng_window"][1]),
        "6",
        tolerance="0",
    )
    wb.add_assertion(
        "su5_landau_onset_Ng_equals_14",
        str(sums["SU_5"]["landau_pole_onset_Ng"]),
        "14",
        tolerance="0",
    )
    wb.add_assertion(
        "su7_confining_max_Ng_equals_9",
        str(sums["SU_7"]["confining_Ng_window"][1]),
        "9",
        tolerance="0",
    )
    wb.add_assertion(
        "su7_banks_zaks_count_equals_10_Ng_10_to_19",
        str(sums["SU_7"]["banks_zaks_count"]),
        "10",
        tolerance="0",
    )
    wb.add_assertion(
        "su7_landau_onset_Ng_equals_20",
        str(sums["SU_7"]["landau_pole_onset_Ng"]),
        "20",
        tolerance="0",
    )

    # Dual-engine 130-dps parity assertions
    su3_ng8_bz = [r for r in phase_audit["phase_tables"]["SU_3"] if r["N_g"] == 8][0]
    wb.add_assertion(
        "dual_engine_su3_Ng8_banks_zaks_alpha_star_parity",
        su3_ng8_bz["alpha_star_BZ_mp"],
        su3_ng8_bz["alpha_star_BZ_arb"],
        tolerance="1e-110",
    )
    wb.add_assertion(
        "dual_engine_q0_parity",
        nums["q0_mp_str"],
        nums["q0_arb_str"],
        tolerance="1e-110",
    )
    wb.add_assertion(
        "dual_engine_sm_log10_hierarchy_parity",
        nums["sm_log10_hier_mp"],
        nums["sm_log10_hier_arb"],
        tolerance="1e-110",
    )
    wb.add_assertion(
        "dual_engine_su7_at_alpha_GUT_Lambda2L_parity",
        nums["su7_gut_lam2_mp"],
        nums["su7_gut_lam2_arb"],
        tolerance="1e-110",
    )
    wb.add_assertion(
        "dual_engine_su7_at_alpha_0_Lambda2L_parity",
        nums["su7_a0_lam2_mp"],
        nums["su7_a0_lam2_arb"],
        tolerance="1e-110",
    )
    wb.add_assertion(
        "dual_engine_su7_required_inv_alpha_5GeV_parity",
        nums["req_5gev_mp"],
        nums["req_5gev_arb"],
        tolerance="1e-110",
    )
    wb.add_assertion(
        "dual_engine_f26_remaining_dilation_parity",
        nums["f26_rem_mp"],
        nums["f26_rem_arb"],
        tolerance="1e-110",
    )

    payload = {
        "q0Anchor": "proton",
        "q0Value": q0_str,
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "f26_verdict": "OPEN",
        "parameters": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "q0": q0_str,
        },
        "generic_qou_phase_diagram": phase_audit,
        "dimensional_transmutation_and_su7_dark_hierarchy": hier_audit,
        "max_dual_engine_rel_diff": max_rel_diff_str,
    }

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
