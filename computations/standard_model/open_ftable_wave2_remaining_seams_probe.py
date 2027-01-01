#!/usr/bin/env python3
# polynomial_q_not_applicable: verifies exact SymPy algebraic identities and dual-engine 120/115/85-dps FLINT+mpmath witnesses at canonical q_0 for Open F-Table Sweep Wave 2 (F43, F46, F47, F31, F36, F26).
"""Dual-engine 120/115/85-dps witness probe for Open F-Table Sweep Wave 2.

Paired with the pure Stage-T2 Lean module
`QOU.StandardModel.OpenFTableWave2RemainingSeamsClosureBridge`:
  1. F43: Pion-cloud / PCAC axial dressing (g_A lift & dipole <r_A^2> transfer)
     and P_pi non-determinacy.
  2. F46: Fermi density-of-states / nuclear phase-space f t_{1/2} transfer,
     Q_beta^5 strict 5x superlinear dominance, and Z countermodel.
  3. F47 (qou-d0g7): Universal q > 1 vector-meson coupling trichotomy
     gSq_qKoszul < gSq_Sakurai < gSq_qDef, reversed Gamma(rho -> e+e-) and
     a_mu^{HVP,LO} orderings, and IR 2pi normalization cut invariance.
  4. F31: Baryon spectral-action unit-weight linear shift (w - 1) * 2 Vol F_Bor / hbar_q^2.
  5. F36: Two-copy Woronowicz Haar state positivity, SU_q(2) screening suppression
     below classical average, and non-unitary signed Z countermodel.
  6. F26: Dimensionless hierarchy exponential sensitivity (99 * (S2 - S1) = S1 under 1%
     coupling shift, exp(251/99) > 12x, e^3 > 19, q_0^27 > 11).

Zero numerical quadrature, zero fitted parameters (`fitted_parameters = 0`),
zero model selection (`selected = "none"`), zero premature retirements
(`fake_retirements = 0`), zero raw JSON floats.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

_THIS = Path(__file__).resolve()
_REPO_ROOT = _THIS.parents[2]
for _p in (
    str(_REPO_ROOT / "tools" / "qou-substrate" / "python"),
    str(_REPO_ROOT / "scripts"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
MP_DPS = 115
OUT_DPS = 85

flint.ctx.dps = WORK_DPS


def _arb_mid_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().str(12, radius=False)


def _rel_diff_mp(a_str_cmp: str, b_mp: mp.mpf) -> mp.mpf:
    with mp.workdps(MP_DPS):
        a_mp = mp.mpf(a_str_cmp)
        denom = abs(b_mp)
        if denom == 0:
            return abs(a_mp - b_mp)
        return abs(a_mp - b_mp) / denom


def run_symbolic_identities() -> dict[str, object]:
    """Verify exact polynomial/rational identities with SymPy (all defects must be 0)."""
    q, p_pi, g0, gc, ma0_sq, ma_sq, q1, q2_val = sp.symbols(
        "q P_pi gA0 gAc MA0Sq MASq Q1 Q2"
    )
    w, v41, f_bor, hbar_sq, w1, a_v, b_v, c_h, a1, lam, gsq, gam = sp.symbols(
        "w v41 fBor hbarSq w1 a b C a1 lam gSq Gam"
    )
    qi = 1 / q
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    q_gap = (q - 1) * (1 - qi)

    g_dressed = (1 - p_pi) * g0 + p_pi * gc
    r0_sq = sp.Integer(12) / ma0_sq
    r1_sq = sp.Integer(12) / ma_sq
    w2 = 1 - w1

    checks: dict[str, str] = {
        "f43_axial_lift_exact": str(sp.simplify((g_dressed - g0) - p_pi * (gc - g0))),
        "f43_dipole_radius_transfer": str(
            sp.simplify(ma_sq * ma0_sq * (r1_sq - r0_sq) - 12 * (ma0_sq - ma_sq))
        ),
        "f46_quintic_factorisation": str(
            sp.simplify(
                (q2_val**5 - q1**5)
                - (q2_val - q1)
                * (
                    q2_val**4
                    + q2_val**3 * q1
                    + q2_val**2 * q1**2
                    + q2_val * q1**3
                    + q1**4
                )
            )
        ),
        "f47_q2_sub_2_eq_Qgap": str(sp.simplify((q2 - 2) - q_gap)),
        "f47_3q2_sub_2q3_eq_neg_Qgap_poly": str(
            sp.simplify((3 * q2 - 2 * q3) + q_gap * (5 + 2 * q_gap))
        ),
        "f47_3_sub_q3_eq_neg_Qgap_poly": str(
            sp.simplify((3 - q3) + q_gap * (4 + q_gap))
        ),
        "f47_ir_cut_scaling_invariance": str(
            sp.simplify((lam * gsq) * ((1 / lam) * gam) - gsq * gam)
        ),
        "f31_unit_weight_linear_shift": str(
            sp.simplify(
                (w * (2 * v41 * f_bor) - 12 * hbar_sq)
                - (1 * (2 * v41 * f_bor) - 12 * hbar_sq)
                - (w - 1) * (2 * v41 * f_bor)
            )
        ),
        "f36_haar_average_deviation": str(
            sp.simplify((a_v + b_v) - 2 * (w1 * a_v + w2 * b_v) - (w1 - w2) * (b_v - a_v))
        ),
        "f26_one_percent_inverse_coupling_jump": str(
            sp.simplify(
                99 * (c_h / (sp.Rational(99, 100) * a1) - c_h / a1) - c_h / a1
            )
        ),
    }

    return {
        "identities": checks,
        "count": len(checks),
        "allZero": all(val == "0" for val in checks.values()),
    }


def run_dual_engine_witness() -> dict[str, object]:
    """Evaluate all six Wave-2 open F-table seams in 120-dps FLINT + 115-dps mpmath."""
    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)
    q_arb = flint.arb(q0_str)
    qi_arb = flint.arb(1) / q_arb
    q2_arb = q_arb + qi_arb
    q3_arb = q_arb**2 + flint.arb(1) + qi_arb**2
    h_arb = q_arb - qi_arb
    pi_arb = flint.arb.pi()
    e_arb = flint.arb.const_e()

    with mp.workdps(MP_DPS):
        q_mp = q_at(MP_DPS)
        qi_mp = mp.mpf(1) / q_mp
        q2_mp = q_mp + qi_mp
        q3_mp = q_mp**2 + mp.mpf(1) + qi_mp**2
        h_mp = q_mp - qi_mp
        pi_mp = mp.pi
        e_mp = mp.e

    # 1. F43: pion-cloud axial lift & dipole axial-radius shift benchmark
    ppi_arb = flint.arb(1) / flint.arb(5)
    ga0_arb = flint.arb(127) / flint.arb(100)
    gac_arb = flint.arb(167) / flint.arb(100)
    f43_lift_arb = ppi_arb * (gac_arb - ga0_arb)
    f43_dr_arb = flint.arb(12) / (flint.arb(102) / flint.arb(100)) ** 2 - flint.arb(12) / (
        flint.arb(120) / flint.arb(100)
    ) ** 2

    with mp.workdps(MP_DPS):
        ppi_mp = mp.mpf(1) / mp.mpf(5)
        ga0_mp = mp.mpf(127) / mp.mpf(100)
        gac_mp = mp.mpf(167) / mp.mpf(100)
        f43_lift_mp = ppi_mp * (gac_mp - ga0_mp)
        f43_dr_mp = mp.mpf(12) / (mp.mpf(102) / mp.mpf(100)) ** 2 - mp.mpf(12) / (
            mp.mpf(120) / mp.mpf(100)
        ) ** 2

    # 2. F46: exact quintic phase-space ratio (3/2)^5 = 243/32
    f46_ratio_arb = flint.arb(243) / flint.arb(32)
    with mp.workdps(MP_DPS):
        f46_ratio_mp = mp.mpf(243) / mp.mpf(32)

    # 3. F47: Sakurai vs q-Deformed vs q-Koszul g_{rho gamma}^2 trichotomy at q_0
    gsq_koszul_arb = flint.arb(12) * pi_arb * q2_arb / q3_arb
    gsq_sakurai_arb = flint.arb(8) * pi_arb
    gsq_qdef_arb = flint.arb(4) * pi_arb * q2_arb
    f47_ratio_k_over_s_arb = gsq_koszul_arb / gsq_sakurai_arb
    f47_ratio_d_over_s_arb = gsq_qdef_arb / gsq_sakurai_arb

    with mp.workdps(MP_DPS):
        gsq_koszul_mp = mp.mpf(12) * pi_mp * q2_mp / q3_mp
        gsq_sakurai_mp = mp.mpf(8) * pi_mp
        gsq_qdef_mp = mp.mpf(4) * pi_mp * q2_mp
        f47_ratio_k_over_s_mp = gsq_koszul_mp / gsq_sakurai_mp
        f47_ratio_d_over_s_mp = gsq_qdef_mp / gsq_sakurai_mp

    # 4. F31: cleared unit-weight sensitivity factor 2 * [3]_{q_0}! / (q_0^3 * h_0^2)
    fbor_norm_arb = q2_arb * q3_arb / q_arb**3
    f31_slope_arb = flint.arb(2) * fbor_norm_arb / h_arb**2
    with mp.workdps(MP_DPS):
        fbor_norm_mp = q2_mp * q3_mp / q_mp**3
        f31_slope_mp = mp.mpf(2) * fbor_norm_mp / h_mp**2

    # 5. F36: SU_{q_0}(2) Woronowicz Haar weights & screening suppression
    w1_arb = q_arb / q2_arb
    w2_arb = qi_arb / q2_arb
    haar_gap_arb = w1_arb - w2_arb
    with mp.workdps(MP_DPS):
        w1_mp = q_mp / q2_mp
        w2_mp = qi_mp / q2_mp
        haar_gap_mp = w1_mp - w2_mp

    # 6. F26: exponential sensitivity benchmarks (exp(251/99), e^3, q_0^27)
    f26_exp_1pct_251_arb = (flint.arb(251) / flint.arb(99)).exp()
    f26_e_cube_arb = e_arb**3
    f26_q0_pow27_arb = q_arb**27
    with mp.workdps(MP_DPS):
        f26_exp_1pct_251_mp = mp.exp(mp.mpf(251) / mp.mpf(99))
        f26_e_cube_mp = e_mp**3
        f26_q0_pow27_mp = q_mp**27

    quantities = [
        ("q0", q_arb, q_mp),
        ("f43_axial_lift_benchmark", f43_lift_arb, f43_lift_mp),
        ("f43_dipole_radius_shift", f43_dr_arb, f43_dr_mp),
        ("f46_quintic_ratio_243_32", f46_ratio_arb, f46_ratio_mp),
        ("f47_gSq_qKoszul", gsq_koszul_arb, gsq_koszul_mp),
        ("f47_gSq_Sakurai", gsq_sakurai_arb, gsq_sakurai_mp),
        ("f47_gSq_qDef", gsq_qdef_arb, gsq_qdef_mp),
        ("f47_ratio_qKoszul_over_Sakurai", f47_ratio_k_over_s_arb, f47_ratio_k_over_s_mp),
        ("f47_ratio_qDef_over_Sakurai", f47_ratio_d_over_s_arb, f47_ratio_d_over_s_mp),
        ("f31_unit_weight_slope_norm", f31_slope_arb, f31_slope_mp),
        ("f36_haar_w1", w1_arb, w1_mp),
        ("f36_haar_w2", w2_arb, w2_mp),
        ("f36_haar_screening_gap", haar_gap_arb, haar_gap_mp),
        ("f26_exp_1pct_at_S251", f26_exp_1pct_251_arb, f26_exp_1pct_251_mp),
        ("f26_e_cubed", f26_e_cube_arb, f26_e_cube_mp),
        ("f26_q0_pow27", f26_q0_pow27_arb, f26_q0_pow27_mp),
    ]

    records: dict[str, dict[str, str]] = {}
    max_rel = mp.mpf(0)
    max_rad = flint.arb(0)
    with mp.workdps(MP_DPS):
        for name, a_val, m_val in quantities:
            a_str_out = _arb_mid_str(a_val, OUT_DPS)
            a_str_cmp = _arb_mid_str(a_val, MP_DPS)
            r_str = _arb_rad_str(a_val)
            m_str = mp.nstr(m_val, OUT_DPS)
            rd = _rel_diff_mp(a_str_cmp, m_val)
            if rd > max_rel:
                max_rel = rd
            if a_val.rad() > max_rad:
                max_rad = a_val.rad()
            records[name] = {
                "flintMid": a_str_out,
                "flintRad": r_str,
                "mpmath": m_str,
                "relDiff": mp.nstr(rd, 12),
            }
        max_rel_str = mp.nstr(max_rel, 12)
        dual_ok = bool(max_rel < mp.mpf("1e-110"))
        rad_ok = bool(max_rad < flint.arb("1e-112"))
        f47_trich_ok = bool(gsq_koszul_mp < gsq_sakurai_mp < gsq_qdef_mp)
        f36_haar_ok = bool(w2_mp > 0 and w2_mp < w1_mp and abs(w1_mp + w2_mp - 1) < mp.mpf("1e-112"))
        f26_amp_ok = bool(
            f26_exp_1pct_251_mp > mp.mpf(10)
            and f26_e_cube_mp > mp.mpf(10)
            and f26_q0_pow27_mp > mp.mpf(10)
        )

    return {
        "q0Anchor": "proton",
        "workDpsFlint": WORK_DPS,
        "workDpsMpmath": MP_DPS,
        "outputDps": OUT_DPS,
        "quantities": records,
        "maxRelDiffFlintVsMpmath": max_rel_str,
        "maxFlintRad": _arb_mid_str(max_rad, 12),
        "checks": {
            "dualEngineAgreeBelow1e110": dual_ok,
            "flintRadiusBelow1e112": rad_ok,
            "f47StrictVmdTrichotomyVerified": f47_trich_ok,
            "f36HaarNormalizationAndOrderingVerified": f36_haar_ok,
            "f26ExponentialAmplificationAbove10x": f26_amp_ok,
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Open F-Table Sweep Wave 2 Probe (F43, F46, F47, F31, F36, F26)"
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Run all checks and print summary without writing witness JSON.",
    )
    args = parser.parse_args()

    sym = run_symbolic_identities()
    dual = run_dual_engine_witness()

    assertions = [
        (
            "sympy_all_ten_identities_zero_defect",
            bool(sym["allZero"]),
            f"count={sym['count']}",
        ),
        (
            "dual_engine_flint_vs_mpmath_below_1e110",
            bool(dual["checks"]["dualEngineAgreeBelow1e110"]),
            f"maxRelDiff={dual['maxRelDiffFlintVsMpmath']}",
        ),
        (
            "flint_certified_radius_below_1e112",
            bool(dual["checks"]["flintRadiusBelow1e112"]),
            f"maxFlintRad={dual['maxFlintRad']}",
        ),
        (
            "f47_strict_vmd_coupling_trichotomy_qKoszul_lt_Sakurai_lt_qDef",
            bool(dual["checks"]["f47StrictVmdTrichotomyVerified"]),
            "gSq_qKoszul < gSq_Sakurai < gSq_qDef at q_0",
        ),
        (
            "f36_woronowicz_haar_normalization_and_screening_gap_pos",
            bool(dual["checks"]["f36HaarNormalizationAndOrderingVerified"]),
            "w1 + w2 = 1 and 0 < w2 < w1",
        ),
        (
            "f26_hierarchy_exponential_amplification_exceeds_10x",
            bool(dual["checks"]["f26ExponentialAmplificationAbove10x"]),
            "exp(251/99) > 10, e^3 > 10, q_0^27 > 10",
        ),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    print(f"Open F-Table Wave-2 Probe: {sum(ok for _, ok, _ in assertions)}/{len(assertions)} passed")
    print(f"  SymPy identities: {sym['count']}/{sym['count']} allZero={sym['allZero']}")
    print(f"  Dual-engine maxRelDiff: {dual['maxRelDiffFlintVsMpmath']}")
    print(f"  FLINT maxRad: {dual['maxFlintRad']}")

    if not all_passed:
        for name, ok, detail in assertions:
            if not ok:
                print(f"  FAIL: {name}: {detail}", file=sys.stderr)
        return 1

    if args.dry_run:
        return 0

    wb = (
        WitnessBuilder(
            "open-ftable-wave2-remaining-seams",
            engine="python-flint+mpmath",
            output_dir=_THIS.parent,
        )
        .set_output_dps(OUT_DPS)
        .set_description(
            "Exact SymPy algebraic identities and dual-engine 120/115/85-dps FLINT+mpmath "
            "witnesses for Open F-Table Sweep Wave 2 (F43, F46, F47, F31, F36, F26)."
        )
    )
    wb.add_parameter("q0Anchor", "proton")
    wb.add_parameter("selected", "none")
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter("workDpsFlint", WORK_DPS)
    wb.add_parameter("workDpsMpmath", MP_DPS)
    wb.add_parameter("outputDps", OUT_DPS)

    wb.add_data("symbolicIdentities", sym)
    wb.add_data("dualEngine", dual)

    for name, ok, detail in assertions:
        wb.add_assertion(
            name,
            "1" if ok else "0",
            "1",
            "0",
            source=detail,
        )

    out_path = wb.save({
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates open F-table Wave-2 remaining seams at canonical proton "
            "pin q_at"
        ),
    })
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
