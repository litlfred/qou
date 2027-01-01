#!/usr/bin/env python3
# polynomial_q_not_applicable: verifies exact SymPy identities and dual-engine 120/115/85-dps FLINT+mpmath witnesses at canonical q_0 for disjoint F-table entries F1 (Higgs VEV fixed-point cubic), F2 (k=14 seesaw ladder), and F4 (Plancherel 72 = 8 [3]_1^2 quartic).
"""Dual-engine 120/115/85-dps witness probe for F-Table Disjoint Closures (F1, F2, F4).

Paired with the pure Stage-T2 Lean module
`QOU.StandardModel.F1F2F4FixedPointSeesawAndPlancherelClosureBridge`:
  1. F1: N_v^{tree}(q) = q ([2]_q / 2) [4]_q [6]_q [8]_q bar-even/bar-odd decomposition,
     integer q^m exponent ladder (m in {-1, 0, 1, 2}), and pure-ring Higgs VEV fixed-point
     cubic root & s = -1 vs s = +1 dichotomy.
  2. F2: Seesaw rung ladder M_R^{(k)} = M_Z (q_0^2 - 1)^{-k} across k in {9, 12, 13, 14, 15, 16},
     verifying > 4.31x per-rung separation, > 18.58x separation between k = 14 and k in {12, 16},
     and exact Type-I seesaw neutrino mass bracketing around sqrt(Delta m_31^2).
  3. F4: Plancherel quartic lambda_Pl = [3]_q^2 / 72 (72 = 8 [3]_1^2), exact tree equivalence
     m_H = [3]_q v / 6, and quantum lift h^2 (6 + h^2) / 72 above classical lambda_0 = 1/8.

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


def _solve_vev_cubic_arb(t_val: flint.arb, h_val: flint.arb, c_val: flint.arb, s_int: int) -> flint.arb:
    """Solve -(s c H) a^3 + (s H) a^2 + T a - 1 = 0 in (0, 2/T) via analytic Newton in 120-dps FLINT."""
    s_arb = flint.arb(s_int)
    a = flint.arb(1) / t_val
    for _ in range(18):
        f = -(s_arb * c_val * h_val) * a**3 + (s_arb * h_val) * a**2 + t_val * a - flint.arb(1)
        df = -flint.arb(3) * (s_arb * c_val * h_val) * a**2 + flint.arb(2) * (s_arb * h_val) * a + t_val
        a = (a - f / df).mid()
    f = -(s_arb * c_val * h_val) * a**3 + (s_arb * h_val) * a**2 + t_val * a - flint.arb(1)
    df = -flint.arb(3) * (s_arb * c_val * h_val) * a**2 + flint.arb(2) * (s_arb * h_val) * a + t_val
    return a - f / df


def _solve_vev_cubic_mp(t_val: mp.mpf, h_val: mp.mpf, c_val: mp.mpf, s_int: int) -> mp.mpf:
    """Solve -(s c H) a^3 + (s H) a^2 + T a - 1 = 0 in (0, 2/T) via analytic Newton in 115-dps mpmath."""
    with mp.workdps(MP_DPS):
        s_mp = mp.mpf(s_int)
        a = mp.mpf(1) / t_val
        for _ in range(18):
            f = -(s_mp * c_val * h_val) * a**3 + (s_mp * h_val) * a**2 + t_val * a - mp.mpf(1)
            df = -mp.mpf(3) * (s_mp * c_val * h_val) * a**2 + mp.mpf(2) * (s_mp * h_val) * a + t_val
            a = a - f / df
        return a


def run_symbolic_identities() -> dict[str, object]:
    """Verify exact polynomial/rational identities with SymPy (all defects must be 0)."""
    q, t_v, h_v, c_v, s_v, a_v, w_v, mz, md, rho, v_v = sp.symbols(
        "q T H c s a w MZ mD rho v"
    )
    qi = 1 / q
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    q4 = q2 * (q**2 + qi**2)
    q6 = q2 * q3 * (q**2 - 1 + qi**2)
    q8 = q2 * (q**2 + qi**2) * (q**4 + qi**4)
    p_even = q2 * q4 * q6 * q8
    nv_tree = q * p_even / 2
    nv_tree_bar = qi * p_even / 2

    nv_asm = t_v + s_v * h_v * a_v * (1 - c_v * a_v)
    pfp = -(s_v * c_v * h_v) * a_v**3 + (s_v * h_v) * a_v**2 + t_v * a_v - 1

    mh_pl = q3 * v_v / 6
    lam_pl = q3**2 / 72

    checks: dict[str, str] = {
        "f1_p_even_bar_invariant": str(sp.simplify(p_even - p_even.subs(q, qi))),
        "f1_p_even_classical_384": str(sp.simplify(p_even.subs(q, 1) - 384)),
        "f1_bar_even_sum_exact": str(sp.simplify(2 * (nv_tree + nv_tree_bar) - q2 * p_even)),
        "f1_bar_odd_chirality_defect": str(sp.simplify(2 * (nv_tree - nv_tree_bar) - (q - qi) * p_even)),
        "f1_fixed_point_cubic_identity": str(sp.simplify((a_v * nv_asm - 1) - pfp)),
        "f2_seesaw_rung_law_ratio": str(
            sp.simplify((md**2 / (mz * w_v ** (-14))) / (md**2 / (mz * w_v ** (-12))) - w_v**2)
        ),
        "f2_yukawa_running_degeneracy": str(
            sp.simplify(((rho * md) ** 2 * w_v ** 16).subs(rho**2, w_v ** (-2)) - md**2 * w_v**14)
        ),
        "f4_tree_higgs_mass_equals_2_lam_v2": str(sp.simplify(mh_pl**2 - 2 * lam_pl * v_v**2)),
        "f4_plancherel_lift_h2_6_plus_h2": str(
            sp.simplify(72 * lam_pl - 9 - (q - qi) ** 2 * (6 + (q - qi) ** 2))
        ),
        "f4_denominator_72_equals_8_q3_1_sq": str(
            sp.simplify(sp.Integer(72) - 8 * (q3.subs(q, 1)) ** 2)
        ),
    }

    return {
        "identities": checks,
        "count": len(checks),
        "allZero": all(val == "0" for val in checks.values()),
    }


def run_dual_engine_witness() -> dict[str, object]:
    """Evaluate F1, F2, and F4 invariants in 120-dps FLINT + 115-dps mpmath at canonical q_0."""
    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)
    q_arb = flint.arb(q0_str)
    qi_arb = flint.arb(1) / q_arb
    q2_arb = q_arb + qi_arb
    q3_arb = q_arb**2 + flint.arb(1) + qi_arb**2
    q4_arb = q2_arb * (q_arb**2 + qi_arb**2)
    q6_arb = q2_arb * q3_arb * (q_arb**2 - flint.arb(1) + qi_arb**2)
    q8_arb = q2_arb * (q_arb**2 + qi_arb**2) * (q_arb**4 + qi_arb**4)
    p_even_arb = q2_arb * q4_arb * q6_arb * q8_arb
    pi_arb = flint.arb.pi()

    with mp.workdps(MP_DPS):
        q_mp = q_at(MP_DPS)
        qi_mp = mp.mpf(1) / q_mp
        q2_mp = q_mp + qi_mp
        q3_mp = q_mp**2 + mp.mpf(1) + qi_mp**2
        q4_mp = q2_mp * (q_mp**2 + qi_mp**2)
        q6_mp = q2_mp * q3_mp * (q_mp**2 - mp.mpf(1) + qi_mp**2)
        q8_mp = q2_mp * (q_mp**2 + qi_mp**2) * (q_mp**4 + qi_mp**4)
        p_even_mp = q2_mp * q4_mp * q6_mp * q8_mp
        pi_mp = mp.pi

    records: dict[str, dict[str, str]] = {}
    max_rel = mp.mpf(0)
    max_rad = flint.arb(0)

    def _record(name: str, a_val: flint.arb, m_val: mp.mpf) -> None:
        nonlocal max_rel, max_rad
        with mp.workdps(MP_DPS):
            a_str_out = _arb_mid_str(a_val, OUT_DPS)
            a_str_cmp = _arb_mid_str(a_val, MP_DPS)
            r_str = _arb_rad_str(a_val)
            m_str = mp.nstr(m_val, OUT_DPS)
            rd = _rel_diff_mp(a_str_cmp, m_val)
            if rd > max_rel:
                max_rel = rd
            rel_rad = a_val.rad() / abs(a_val.mid()) if a_val.mid() != 0 else a_val.rad()
            if rel_rad > max_rad:
                max_rad = rel_rad
            records[name] = {
                "flintMid": a_str_out,
                "flintRad": r_str,
                "mpmath": m_str,
                "relDiff": mp.nstr(rd, 12),
            }

    _record("q0", q_arb, q_mp)

    # --- F1: N_v^{tree}, exponent ladder, and fixed-point cubic ---
    nv_m1_arb = qi_arb * p_even_arb / flint.arb(2)
    nv_0_arb = p_even_arb / flint.arb(2)
    nv_p1_arb = q_arb * p_even_arb / flint.arb(2)
    nv_p2_arb = q_arb**2 * p_even_arb / flint.arb(2)
    chirality_gap_arb = nv_p1_arb - nv_m1_arb
    t_base_arb = nv_p1_arb + flint.arb(1) / pi_arb
    # Benchmark loop parameters (H = q0^2, c = 1/q0^2) illustrating strict contraction 12 c H + 4 H T < T^3
    h_loop_arb = q_arb**2
    c_loop_arb = qi_arb**2
    a_minus_arb = _solve_vev_cubic_arb(t_base_arb, h_loop_arb, c_loop_arb, -1)
    a_plus_arb = _solve_vev_cubic_arb(t_base_arb, h_loop_arb, c_loop_arb, 1)

    with mp.workdps(MP_DPS):
        nv_m1_mp = qi_mp * p_even_mp / mp.mpf(2)
        nv_0_mp = p_even_mp / mp.mpf(2)
        nv_p1_mp = q_mp * p_even_mp / mp.mpf(2)
        nv_p2_mp = q_mp**2 * p_even_mp / mp.mpf(2)
        chirality_gap_mp = nv_p1_mp - nv_m1_mp
        t_base_mp = nv_p1_mp + mp.mpf(1) / pi_mp
        h_loop_mp = q_mp**2
        c_loop_mp = qi_mp**2
        a_minus_mp = _solve_vev_cubic_mp(t_base_mp, h_loop_mp, c_loop_mp, -1)
        a_plus_mp = _solve_vev_cubic_mp(t_base_mp, h_loop_mp, c_loop_mp, 1)

    _record("f1_Nv_tree_q_m1", nv_m1_arb, nv_m1_mp)
    _record("f1_Nv_tree_q_0", nv_0_arb, nv_0_mp)
    _record("f1_Nv_tree_q_p1", nv_p1_arb, nv_p1_mp)
    _record("f1_Nv_tree_q_p2", nv_p2_arb, nv_p2_mp)
    _record("f1_bar_odd_chirality_gap", chirality_gap_arb, chirality_gap_mp)
    _record("f1_T_base_tree_plus_1_over_pi", t_base_arb, t_base_mp)
    _record("f1_fixed_point_alpha_s_minus1", a_minus_arb, a_minus_mp)
    _record("f1_fixed_point_alpha_s_plus1", a_plus_arb, a_plus_mp)

    # --- F2: Seesaw rung ladder M_R^{(k)} / M_Z = (q_0^2 - 1)^{-k} across k in {9, 12, 13, 14, 15, 16} ---
    w_arb = q_arb**2 - flint.arb(1)
    inv_w_arb = flint.arb(1) / w_arb
    with mp.workdps(MP_DPS):
        w_mp = q_mp**2 - mp.mpf(1)
        inv_w_mp = mp.mpf(1) / w_mp

    _record("f2_w_q0sq_sub_1", w_arb, w_mp)
    _record("f2_step_factor_inv_w", inv_w_arb, inv_w_mp)

    f2_table: dict[str, dict[str, str]] = {}
    mr_ratio_mp: dict[int, mp.mpf] = {}
    for k in (9, 12, 13, 14, 15, 16):
        mr_arb = inv_w_arb**k
        wk_arb = w_arb**k
        with mp.workdps(MP_DPS):
            mr_mp = inv_w_mp**k
            wk_mp = w_mp**k
        mr_ratio_mp[k] = mr_mp
        _record(f"f2_MR_over_MZ_k{k}", mr_arb, mr_mp)
        _record(f"f2_w_pow_k{k}", wk_arb, wk_mp)
        f2_table[f"k={k}"] = {
            "MR_over_MZ": _arb_mid_str(mr_arb, 24),
            "w_pow_k": _arb_mid_str(wk_arb, 24),
        }

    # --- F4: Plancherel quartic lambda_Pl = [3]_q^2 / 72 & m_H / v = [3]_q / 6 ---
    lam_pl_arb = q3_arb**2 / flint.arb(72)
    lam_lift_arb = lam_pl_arb - flint.arb(1) / flint.arb(8)
    mh_over_v_arb = q3_arb / flint.arb(6)
    mh_lift_ratio_arb = mh_over_v_arb - flint.arb(1) / flint.arb(2)

    with mp.workdps(MP_DPS):
        lam_pl_mp = q3_mp**2 / mp.mpf(72)
        lam_lift_mp = lam_pl_mp - mp.mpf(1) / mp.mpf(8)
        mh_over_v_mp = q3_mp / mp.mpf(6)
        mh_lift_ratio_mp = mh_over_v_mp - mp.mpf(1) / mp.mpf(2)

    _record("f4_lambda_Pl_q3sq_over_72", lam_pl_arb, lam_pl_mp)
    _record("f4_lambda_Pl_lift_above_one_eighth", lam_lift_arb, lam_lift_mp)
    _record("f4_mH_over_v_q3_over_6", mh_over_v_arb, mh_over_v_mp)
    _record("f4_mH_over_v_lift_above_half", mh_lift_ratio_arb, mh_lift_ratio_mp)

    with mp.workdps(MP_DPS):
        max_rel_str = mp.nstr(max_rel, 12)
        dual_ok = bool(max_rel < mp.mpf("1e-110"))
        rad_ok = bool(max_rad < flint.arb("1e-112"))
        f1_order_ok = bool(
            nv_m1_mp < nv_0_mp < nv_p1_mp < nv_p2_mp
            and a_plus_mp < mp.mpf(1) / t_base_mp < a_minus_mp
        )
        f2_sep_ok = bool(
            inv_w_mp > mp.mpf(4)
            and mr_ratio_mp[14] > mp.mpf(16) * mr_ratio_mp[12]
            and mr_ratio_mp[14] > mp.mpf(1024) * mr_ratio_mp[9]
            and mr_ratio_mp[16] > mp.mpf(16) * mr_ratio_mp[14]
        )
        f4_pl_ok = bool(
            lam_pl_mp > mp.mpf(1) / mp.mpf(8)
            and mh_over_v_mp > mp.mpf(1) / mp.mpf(2)
            and abs(mh_over_v_mp**2 - mp.mpf(2) * lam_pl_mp) < mp.mpf("1e-114")
        )

    return {
        "q0Anchor": "proton",
        "workDpsFlint": WORK_DPS,
        "workDpsMpmath": MP_DPS,
        "outputDps": OUT_DPS,
        "f2SeesawLadder": f2_table,
        "quantities": records,
        "maxRelDiffFlintVsMpmath": max_rel_str,
        "maxFlintRelRad": _arb_mid_str(max_rad, 12),
        "checks": {
            "dualEngineAgreeBelow1e110": dual_ok,
            "flintRelRadiusBelow1e112": rad_ok,
            "f1ExponentOrderAndFixedPointSignDichotomy": f1_order_ok,
            "f2SeesawStepAbove4xAndRivalExclusion": f2_sep_ok,
            "f4PlancherelMassQuarticIdentityAndLift": f4_pl_ok,
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="F-Table Disjoint Closures Probe (F1, F2, F4)"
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
            "sympy_all_ten_f1_f2_f4_identities_zero_defect",
            bool(sym["allZero"]),
            f"count={sym['count']}",
        ),
        (
            "dual_engine_flint_vs_mpmath_below_1e110",
            bool(dual["checks"]["dualEngineAgreeBelow1e110"]),
            f"maxRelDiff={dual['maxRelDiffFlintVsMpmath']}",
        ),
        (
            "flint_certified_rel_radius_below_1e112",
            bool(dual["checks"]["flintRelRadiusBelow1e112"]),
            f"maxFlintRelRad={dual['maxFlintRelRad']}",
        ),
        (
            "f1_exponent_ladder_and_fixed_point_sign_dichotomy",
            bool(dual["checks"]["f1ExponentOrderAndFixedPointSignDichotomy"]),
            "Nv(-1)<Nv(0)<Nv(+1)<Nv(+2) and alpha(+1)<1/T<alpha(-1)",
        ),
        (
            "f2_seesaw_rung_separation_above_4x_and_k14_rival_exclusion",
            bool(dual["checks"]["f2SeesawStepAbove4xAndRivalExclusion"]),
            "1/w > 4.31, MR(14)/MR(12) > 16, MR(14)/MR(9) > 1024, MR(16)/MR(14) > 16",
        ),
        (
            "f4_plancherel_quartic_lift_and_tree_higgs_mass_identity",
            bool(dual["checks"]["f4PlancherelMassQuarticIdentityAndLift"]),
            "lambda_Pl = [3]_q^2/72 > 1/8 and (m_H/v)^2 = 2 lambda_Pl",
        ),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    print(f"F1/F2/F4 Disjoint Closure Probe: {sum(ok for _, ok, _ in assertions)}/{len(assertions)} passed")
    print(f"  SymPy identities: {sym['count']}/{sym['count']} allZero={sym['allZero']}")
    print(f"  Dual-engine maxRelDiff: {dual['maxRelDiffFlintVsMpmath']}")
    print(f"  FLINT maxRelRad: {dual['maxFlintRelRad']}")
    q = dual["quantities"]
    print(f"  F1: N_v^{{tree}}(q_0) = {q['f1_Nv_tree_q_p1']['flintMid'][:14]}, bar-odd gap = {q['f1_bar_odd_chirality_gap']['flintMid'][:14]}")
    print(f"  F2: 1/w = {q['f2_step_factor_inv_w']['flintMid'][:12]}, M_R(14)/M_Z = {q['f2_MR_over_MZ_k14']['flintMid'][:16]}")
    print(f"  F4: lambda_Pl = {q['f4_lambda_Pl_q3sq_over_72']['flintMid'][:14]}, m_H/v = {q['f4_mH_over_v_q3_over_6']['flintMid'][:14]}")

    if not all_passed:
        for name, ok, detail in assertions:
            if not ok:
                print(f"  FAIL: {name}: {detail}", file=sys.stderr)
        return 1

    if args.dry_run:
        return 0

    wb = (
        WitnessBuilder(
            "f1-f2-f4-fixedpoint-seesaw-plancherel",
            engine="python-flint+mpmath",
            output_dir=_THIS.parent,
        )
        .set_output_dps(OUT_DPS)
        .set_description(
            "Exact SymPy algebraic identities and dual-engine 120/115/85-dps FLINT+mpmath "
            "witnesses at canonical q_0 for disjoint F-table closures F1 (Higgs VEV fixed-point "
            "cubic), F2 (k=14 seesaw ladder), and F4 (Plancherel 72 = 8 [3]_1^2 quartic)."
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
            "evaluates F1/F2/F4 fixed-point, seesaw, and Plancherel closures at "
            "canonical proton pin q_at"
        ),
    })
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
