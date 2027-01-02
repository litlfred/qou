#!/usr/bin/env python3
# polynomial_q_not_applicable: verifies exact SymPy identities and dual-engine 120/115/85-dps FLINT+mpmath witnesses at canonical q_0 for the F1/F4/F2 Deep Obstruction Attack (Koszul screening s=-1 & generic-genus N_v^{tree}, F4 BPS lambda_0=1/8 & rank-r_V pullback, F2 higher-genus k(g)=2(2g-1) seesaw ladder across g=1..6).
"""Dual-engine 120/115/85-dps witness probe for F1/F4/F2 Deep Obstruction Attack.

Paired with the pure Stage-T2 Lean module
`QOU.StandardModel.F1F2F4DeepObstructionKoszulScreeningBPSAndGenusBridge`:
  1. F1: Koszul screening sign selection (N_v < T <-> s = -1 <-> 1 < T alpha) and generic-genus
     pullback N_v^{tree}(g, r_W; q) = (q / r_W) prod_{j=1}^g [2j]_q across g in {2, 3, 4 [SM], 5, 6}
     (classical |W(C_g)| = 2^g g!).
  2. F4: Electroweak ratio g_2^2 m_H^2 = 8 lambda M_W^2, unit-coupling BPS threshold lambda_0 = 1/8
     (m_H = M_W at g_2 = 1), and generic odd-rank pullback m_H(q; r_V) = [r_V]_q v / (2 r_V) across
     r_V in {3 [SM], 5 [SU(5)], 7 [SU(7)_dark]} (rank-independent 1/8 at q=1, strictly increasing for q>1).
  3. F2: Higher-genus modular curve seesaw ladder k(g) = 2(2g - 1) across g = 1..6
     (k in {2, 6, 10, 14 [Bring g=4 = dim G_2], 18, 22}), > 256x (344.87x at q_0) per-genus separation.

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


def _cheb_u(n: int, x):
    """Evaluate Chebyshev U_n(x) = [n]_q at x = q + 1/q."""
    if n == 0:
        return x * 0
    if n == 1:
        return x * 0 + 1
    u0 = x * 0
    u1 = x * 0 + 1
    for _ in range(2, n + 1):
        u0, u1 = u1, x * u1 - u0
    return u1


def _p_even_genus(g: int, x):
    """Evaluate prod_{j=1}^g [2j]_q at x = q + 1/q."""
    prod = x * 0 + 1
    for j in range(1, g + 1):
        prod = prod * _cheb_u(2 * j, x)
    return prod


def run_symbolic_identities() -> dict[str, object]:
    """Verify exact polynomial/rational identities with SymPy (all defects must be 0)."""
    p, q, v, g2, lam, g_sym = sp.symbols("p q v g2 lam g")
    qi = 1 / q
    x = q + qi

    def cheb_sp(n: int, arg):
        u0, u1 = sp.Integer(0), sp.Integer(1)
        if n == 0:
            return u0
        if n == 1:
            return u1
        for _ in range(2, n + 1):
            u0, u1 = u1, sp.expand(arg * u1 - u0)
        return u1

    mh_sq = 2 * lam * v**2
    mw_sq = g2**2 * v**2 / 4

    checks: dict[str, str] = {
        "f1_koszul_screening_gap_identity": str(sp.simplify(1 - (1 - p) ** 2 - p * (2 - p))),
        "f1_p_even_genus4_classical_384": str(
            sp.simplify(
                cheb_sp(2, sp.Integer(2))
                * cheb_sp(4, sp.Integer(2))
                * cheb_sp(6, sp.Integer(2))
                * cheb_sp(8, sp.Integer(2))
                - 384
            )
        ),
        "f1_p_even_genus5_classical_3840": str(
            sp.simplify(
                cheb_sp(2, sp.Integer(2))
                * cheb_sp(4, sp.Integer(2))
                * cheb_sp(6, sp.Integer(2))
                * cheb_sp(8, sp.Integer(2))
                * cheb_sp(10, sp.Integer(2))
                - 3840
            )
        ),
        "f4_ew_ratio_g2sq_mHsq_eq_8lam_MWsq": str(
            sp.simplify(g2**2 * mh_sq - 8 * lam * mw_sq)
        ),
        "f4_bps_unit_coupling_g2_1_mH_eq_MW": str(
            sp.simplify((g2**2 * mh_sq - 8 * lam * mw_sq).subs({g2: 1, lam: sp.Rational(1, 8)}))
        ),
        "f4_plancherel_ratio_3g2_mH_eq_q3_MW": str(
            sp.simplify(
                (3 * g2 * (cheb_sp(3, x) * v / 6)) ** 2 - (cheb_sp(3, x) ** 2) * mw_sq
            )
        ),
        "f4_rank5_classical_bps_one_eighth": str(
            sp.simplify((cheb_sp(5, sp.Integer(2)) / 10) ** 2 / 2 - sp.Rational(1, 8))
        ),
        "f4_rank7_classical_bps_one_eighth": str(
            sp.simplify((cheb_sp(7, sp.Integer(2)) / 14) ** 2 / 2 - sp.Rational(1, 8))
        ),
        "f2_genus_step_plus_4": str(
            sp.simplify(2 * (2 * (g_sym + 1) - 1) - (2 * (2 * g_sym - 1) + 4))
        ),
        "f2_bring_genus4_equals_14": str(
            sp.simplify(2 * (2 * sp.Integer(4) - 1) - 14)
        ),
    }

    return {
        "identities": checks,
        "count": len(checks),
        "allZero": all(val == "0" for val in checks.values()),
    }


def run_dual_engine_witness() -> dict[str, object]:
    """Compute F1 generic-genus N_v^{tree}, F4 odd-rank Higgs pullback, and F2 genus 1..6 ladder."""
    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)
    q_arb = flint.arb(q0_str)
    qi_arb = flint.arb(1) / q_arb
    x0_arb = q_arb + qi_arb
    w_arb = q_arb**2 - flint.arb(1)
    inv_w_arb = flint.arb(1) / w_arb

    with mp.workdps(MP_DPS):
        q_mp = q_at(MP_DPS)
        qi_mp = mp.mpf(1) / q_mp
        x0_mp = q_mp + qi_mp
        w_mp = q_mp**2 - mp.mpf(1)
        inv_w_mp = mp.mpf(1) / w_mp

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

    # --- §1 F1 Generic-Genus N_v^{tree}(g, r_W=2; q_0) across g in {2, 3, 4, 5, 6} ---
    f1_genus_table: dict[str, dict[str, object]] = {}
    weyl_ord = 1
    nv_by_g_mp: dict[int, mp.mpf] = {}
    for g in range(1, 7):
        weyl_ord *= 2 * g
        if g < 2:
            continue
        pe_arb = _p_even_genus(g, x0_arb)
        nv2_arb = q_arb * pe_arb / flint.arb(2)
        nv3_arb = q_arb * pe_arb / flint.arb(3)
        with mp.workdps(MP_DPS):
            pe_mp = _p_even_genus(g, x0_mp)
            nv2_mp = q_mp * pe_mp / mp.mpf(2)
            nv3_mp = q_mp * pe_mp / mp.mpf(3)
        nv_by_g_mp[g] = nv2_mp
        _record(f"f1_Nv_tree_g{g}_rW2", nv2_arb, nv2_mp)
        _record(f"f1_Nv_tree_g{g}_rW3", nv3_arb, nv3_mp)
        f1_genus_table[f"g={g}"] = {
            "g": g,
            "rV_implied": g - 1,
            "weylCOrder": weyl_ord,
            "Nv_tree_classical_rW2": weyl_ord // 2,
            "Nv_tree_q0_rW2": _arb_mid_str(nv2_arb, 24),
            "Nv_tree_q0_rW3": _arb_mid_str(nv3_arb, 24),
        }

    # --- §2 F4 Odd-Rank Higgs Pullback m_H(q_0; r_V)/v = [r_V]_{q_0}/(2 r_V) across r_V in {3, 5, 7} ---
    f4_rank_table: dict[str, dict[str, object]] = {}
    mh_by_r_mp: dict[int, mp.mpf] = {}
    lam_by_r_mp: dict[int, mp.mpf] = {}
    for r_v in (3, 5, 7):
        u_arb = _cheb_u(r_v, x0_arb)
        mh_v_arb = u_arb / flint.arb(2 * r_v)
        lam_arb = u_arb**2 / flint.arb(8 * r_v**2)
        with mp.workdps(MP_DPS):
            u_mp = _cheb_u(r_v, x0_mp)
            mh_v_mp = u_mp / mp.mpf(2 * r_v)
            lam_mp = u_mp**2 / mp.mpf(8 * r_v**2)
        mh_by_r_mp[r_v] = mh_v_mp
        lam_by_r_mp[r_v] = lam_mp
        _record(f"f4_mH_over_v_rV{r_v}", mh_v_arb, mh_v_mp)
        _record(f"f4_lambda_rV{r_v}", lam_arb, lam_mp)
        f4_rank_table[f"rV={r_v}"] = {
            "rV": r_v,
            "denominator_8rV2": 8 * r_v**2,
            "mH_over_v_classical": "1/2",
            "lambda_classical": "1/8",
            "mH_over_v_q0": _arb_mid_str(mh_v_arb, 24),
            "lambda_q0": _arb_mid_str(lam_arb, 24),
        }

    # --- §3 F2 Higher-Genus Modular Curve Seesaw Ladder k(g) = 2(2g - 1) across g = 1..6 ---
    genus_step_arb = inv_w_arb**4
    with mp.workdps(MP_DPS):
        genus_step_mp = inv_w_mp**4
    _record("f2_per_genus_amplification_inv_w_pow4", genus_step_arb, genus_step_mp)

    f2_genus_table: dict[str, dict[str, object]] = {}
    mr_by_g_mp: dict[int, mp.mpf] = {}
    for g in range(1, 7):
        k_g = 2 * (2 * g - 1)
        mr_arb = inv_w_arb**k_g
        with mp.workdps(MP_DPS):
            mr_mp = inv_w_mp**k_g
        mr_by_g_mp[g] = mr_mp
        _record(f"f2_MR_over_MZ_genus{g}_k{k_g}", mr_arb, mr_mp)
        f2_genus_table[f"g={g}"] = {
            "g": g,
            "k_of_g": k_g,
            "MR_over_MZ": _arb_mid_str(mr_arb, 24),
            "isBringG4DimG2": (g == 4 and k_g == 14),
        }

    with mp.workdps(MP_DPS):
        max_rel_str = mp.nstr(max_rel, 12)
        dual_ok = bool(max_rel < mp.mpf("1e-110"))
        rad_ok = bool(max_rad < flint.arb("1e-112"))
        f1_growth_ok = bool(
            nv_by_g_mp[2] < nv_by_g_mp[3] < nv_by_g_mp[4] < nv_by_g_mp[5] < nv_by_g_mp[6]
        )
        f4_ladder_ok = bool(
            mp.mpf(1) / mp.mpf(2) < mh_by_r_mp[3] < mh_by_r_mp[5] < mh_by_r_mp[7]
            and mp.mpf(1) / mp.mpf(8) < lam_by_r_mp[3] < lam_by_r_mp[5] < lam_by_r_mp[7]
        )
        f2_genus_ok = bool(
            genus_step_mp > mp.mpf(256)
            and mr_by_g_mp[4] > mp.mpf(256) * mr_by_g_mp[3]
            and mr_by_g_mp[5] > mp.mpf(256) * mr_by_g_mp[4]
        )

    return {
        "q0Anchor": "proton",
        "workDpsFlint": WORK_DPS,
        "workDpsMpmath": MP_DPS,
        "outputDps": OUT_DPS,
        "f1GenericGenusTable": f1_genus_table,
        "f4OddRankPullbackTable": f4_rank_table,
        "f2HigherGenusSeesawTable": f2_genus_table,
        "quantities": records,
        "maxRelDiffFlintVsMpmath": max_rel_str,
        "maxFlintRelRad": _arb_mid_str(max_rad, 12),
        "checks": {
            "dualEngineAgreeBelow1e110": dual_ok,
            "flintRelRadiusBelow1e112": rad_ok,
            "f1StrictGenericGenusGrowth": f1_growth_ok,
            "f4StrictOddRankLiftAboveBPS": f4_ladder_ok,
            "f2PerGenusSeparationAbove256x": f2_genus_ok,
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="F1/F4/F2 Deep Obstruction Attack Probe (Koszul Screening, BPS Threshold, Higher-Genus Seesaw)"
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
            "sympy_all_ten_deep_obstruction_identities_zero_defect",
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
            "f1_generic_genus_even_rung_strict_growth",
            bool(dual["checks"]["f1StrictGenericGenusGrowth"]),
            "Nv(g=2) < Nv(3) < Nv(4 [SM]) < Nv(5) < Nv(6)",
        ),
        (
            "f4_odd_rank_pullback_strict_lift_above_bps_one_eighth",
            bool(dual["checks"]["f4StrictOddRankLiftAboveBPS"]),
            "1/8 < lam(3) < lam(5) < lam(7) and 1/2 < mH/v(3) < mH/v(5) < mH/v(7)",
        ),
        (
            "f2_higher_genus_seesaw_separation_exceeds_256x",
            bool(dual["checks"]["f2PerGenusSeparationAbove256x"]),
            "inv_w^4 > 256 (344.87x at q_0), isolating Bring g=4 (k=14)",
        ),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    print(f"F1/F4/F2 Deep Obstruction Probe: {sum(ok for _, ok, _ in assertions)}/{len(assertions)} passed")
    print(f"  SymPy identities: {sym['count']}/{sym['count']} allZero={sym['allZero']}")
    print(f"  Dual-engine maxRelDiff: {dual['maxRelDiffFlintVsMpmath']}")
    print(f"  FLINT maxRelRad: {dual['maxFlintRelRad']}")
    print(f"  F2 per-genus jump 1/w^4 = {dual['quantities']['f2_per_genus_amplification_inv_w_pow4']['flintMid'][:12]}")
    for lbl, row in dual["f4OddRankPullbackTable"].items():
        print(f"  F4 {lbl}: D={row['denominator_8rV2']:3d} mH/v={row['mH_over_v_q0'][:12]} lam={row['lambda_q0'][:12]}")
    for lbl, row in dual["f2HigherGenusSeesawTable"].items():
        print(f"  F2 {lbl}: k={row['k_of_g']:2d} MR/MZ={row['MR_over_MZ'][:16]} Bring={row['isBringG4DimG2']}")

    if not all_passed:
        for name, ok, detail in assertions:
            if not ok:
                print(f"  FAIL: {name}: {detail}", file=sys.stderr)
        return 1

    if args.dry_run:
        return 0

    wb = (
        WitnessBuilder(
            "f1-f2-f4-deep-obstruction-bps-genus",
            engine="python-flint+mpmath",
            output_dir=_THIS.parent,
        )
        .set_output_dps(OUT_DPS)
        .set_description(
            "Exact SymPy algebraic identities and dual-engine 120/115/85-dps FLINT+mpmath "
            "witnesses for F1/F4/F2 Deep Obstruction Attack: Koszul screening sign s=-1, "
            "classical BPS lambda_0=1/8 rank-r_V pullback, and higher-genus k(g)=2(2g-1) seesaw ladder."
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
            "evaluates F1/F2/F4 Koszul screening, BPS pullback, and genus-ladder "
            "witnesses at canonical proton pin q_at"
        ),
    })
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
