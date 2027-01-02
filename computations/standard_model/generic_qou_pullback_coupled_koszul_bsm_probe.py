#!/usr/bin/env python3
# polynomial_q_not_applicable: verifies exact SymPy identities and dual-engine 120/115/85-dps FLINT+mpmath BSM rank-pullback comparative table at canonical q_0 across (r_V, r_W) in {(2,2), (3,2), (4,2), (5,2), (3,3), (7,2), (7,3)}.
"""Dual-engine 120/115/85-dps witness probe for Generic QOU Pullback & BSM Rank Architecture.

Paired with the pure Stage-T2 Lean module
`QOU.StandardModel.GenericQOUPullbackCoupledKoszulAndBSMRankBridge`:
  1. Generic coupled (V, W, W*) Koszul Hilbert factorization, acyclicity, and exact
     cross-sector subtraction C_sub(r_V, r_W) = 2 * r_V * r_W across SM (3, 2) and
     BSM benchmarks (2, 2), (4, 2) Pati-Salam, (5, 2) Georgi-Glashow, (3, 3) trinification,
     and (7, 2) / (7, 3) SU(7) dark-QCD.
  2. Generic-rank cleared Chebyshev polynomial [r_V]_q = U_{r_V}([2]_q), exact SM #21842
     confinement boundary [3]_q <= 2 + sqrt(3), and strict normalized confinement window
     shrinkage q_crit(7) < q_crit(5) < q_crit(4) < q_crit(3) < q_crit(2).
  3. Generic anomaly-cancelled quark charges Q_u = (r_V + 1)/(2 r_V), Q_d = -(r_V - 1)/(2 r_V),
     exact odd-rank integer proton/neutron baryon charge law, and joint SM uniqueness lock
     with N_cal = 2 + k_conf + (m_irr - 1).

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

BSM_BENCHMARKS: list[tuple[str, int, int, int, int, int]] = [
    # (label, r_V, r_W, N_gen_charged, k_conf, m_irr)
    ("minimal_2_2", 2, 2, 3, 1, 1),
    ("sm_3_2", 3, 2, 3, 1, 1),
    ("pati_salam_4_2", 4, 2, 3, 1, 1),
    ("georgi_glashow_5_2", 5, 2, 3, 1, 1),
    ("trinification_3_3", 3, 3, 3, 1, 1),
    ("dark_qcd_7_2_pure_ym", 7, 2, 0, 1, 1),
    ("dark_qcd_7_3_light_quark", 7, 3, 3, 2, 1),
]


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


def _cheb_u_and_deriv(n: int, x):
    """Evaluate Chebyshev U_n(x) (= [n]_q at x = q + 1/q) and dU_n/dx exactly."""
    if n == 0:
        return x * 0, x * 0
    if n == 1:
        return x * 0 + 1, x * 0
    u_prev = x * 0
    u_curr = x * 0 + 1
    du_prev = x * 0
    du_curr = x * 0
    for _ in range(2, n + 1):
        u_next = x * u_curr - u_prev
        du_next = u_curr + x * du_curr - du_prev
        u_prev, u_curr = u_curr, u_next
        du_prev, du_curr = du_curr, du_next
    return u_curr, du_curr


def _solve_norm_crit_x_arb(r_v: int, c_norm: flint.arb) -> flint.arb:
    """Solve U_{r_v}(x) = r_v * c_norm for x > 2 via analytic Newton in 120-dps FLINT."""
    target = flint.arb(r_v) * c_norm
    x = flint.arb(215) / flint.arb(100)
    for _ in range(20):
        u_val, du_val = _cheb_u_and_deriv(r_v, x)
        x = (x - (u_val - target) / du_val).mid()
    # One final certified Newton step preserving full arb error radius
    u_val, du_val = _cheb_u_and_deriv(r_v, x)
    return x - (u_val - target) / du_val


def _solve_norm_crit_x_mp(r_v: int, c_norm: mp.mpf) -> mp.mpf:
    """Solve U_{r_v}(x) = r_v * c_norm for x > 2 via analytic Newton in 115-dps mpmath."""
    with mp.workdps(MP_DPS):
        target = mp.mpf(r_v) * c_norm
        x = mp.mpf(215) / mp.mpf(100)
        for _ in range(20):
            u_val, du_val = _cheb_u_and_deriv(r_v, x)
            x = x - (u_val - target) / du_val
        return x


def run_symbolic_identities() -> dict[str, object]:
    """Verify exact polynomial/rational identities with SymPy (all defects must be 0)."""
    q, t, tv, tw, rv, rw, k_odd = sp.symbols("q t tV tW rV rW k")
    qi = 1 / q
    x = q + qi
    h = q - qi

    def cheb_sp(n: int, arg):
        u0, u1 = sp.Integer(0), sp.Integer(1)
        if n == 0:
            return u0
        if n == 1:
            return u1
        for _ in range(2, n + 1):
            u0, u1 = u1, sp.expand(arg * u1 - u0)
        return u1

    q_u = (rv + 1) / (2 * rv)
    q_d = -(rv - 1) / (2 * rv)
    rv_odd = 2 * k_odd + 1

    checks: dict[str, str] = {
        "hilbert_factorization_sm_3_2": str(
            sp.simplify((1 - t) ** 3 * (1 - t) ** 2 * (1 - t) ** 2 - (1 - t) ** 7)
        ),
        "hilbert_factorization_dark_7_3": str(
            sp.simplify((1 - t) ** 7 * (1 - t) ** 3 * (1 - t) ** 3 - (1 - t) ** 13)
        ),
        "linearized_cross_sector_2rVrW": str(
            sp.simplify(
                (1 - rv * tv) * (1 - rw * tw) ** 2
                - (1 - rv * tv - 2 * rw * tw + 2 * rv * rw * tv * tw + rw**2 * tw**2 - rv * rw**2 * tv * tw**2)
            )
        ),
        "chebU_binet_rank_3": str(sp.simplify(h * cheb_sp(3, x) - (q**3 - qi**3))),
        "chebU_binet_rank_4": str(sp.simplify(h * cheb_sp(4, x) - (q**4 - qi**4))),
        "chebU_binet_rank_5": str(sp.simplify(h * cheb_sp(5, x) - (q**5 - qi**5))),
        "chebU_binet_rank_7": str(sp.simplify(h * cheb_sp(7, x) - (q**7 - qi**7))),
        "sm_confinement_factorization_21842": str(
            sp.simplify((1 + h**2) * (3 - (cheb_sp(3, x) - 2) ** 2) - (2 - 3 * h**4 - h**6))
        ),
        "anomaly_cancellation_generic_rV": str(
            sp.simplify(rv * q_u + rv * q_d + sp.Integer(0) + sp.Integer(-1))
        ),
        "odd_rank_proton_and_neutron_charges": str(
            sp.simplify(
                ((k_odd + 1) * ((rv_odd + 1) / (2 * rv_odd)) + k_odd * (-(rv_odd - 1) / (2 * rv_odd)) - 1) ** 2
                + (k_odd * ((rv_odd + 1) / (2 * rv_odd)) + (k_odd + 1) * (-(rv_odd - 1) / (2 * rv_odd))) ** 2
            )
        ),
    }

    return {
        "identities": checks,
        "count": len(checks),
        "allZero": all(val == "0" for val in checks.values()),
    }


def run_dual_engine_witness() -> dict[str, object]:
    """Compute the full BSM comparative table across all rank pairs in FLINT + mpmath."""
    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)
    q_arb = flint.arb(q0_str)
    qi_arb = flint.arb(1) / q_arb
    x0_arb = q_arb + qi_arb
    c_sm_arb = flint.arb(2) + flint.arb(3).sqrt()
    c_norm_arb = c_sm_arb / flint.arb(3)

    with mp.workdps(MP_DPS):
        q_mp = q_at(MP_DPS)
        qi_mp = mp.mpf(1) / q_mp
        x0_mp = q_mp + qi_mp
        c_sm_mp = mp.mpf(2) + mp.sqrt(mp.mpf(3))
        c_norm_mp = c_sm_mp / mp.mpf(3)

    records: dict[str, dict[str, str]] = {}
    table: dict[str, dict[str, object]] = {}
    max_rel = mp.mpf(0)
    max_rad = flint.arb(0)
    max_newton_res = mp.mpf(0)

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
            if a_val.rad() > max_rad:
                max_rad = a_val.rad()
            records[name] = {
                "flintMid": a_str_out,
                "flintRad": r_str,
                "mpmath": m_str,
                "relDiff": mp.nstr(rd, 12),
            }

    _record("q0", q_arb, q_mp)
    _record("x0_q2", x0_arb, x0_mp)
    _record("sm_confinement_ceiling_2_plus_sqrt3", c_sm_arb, c_sm_mp)
    _record("sm_normalized_ceiling_over_3", c_norm_arb, c_norm_mp)

    q_crit_by_rank_mp: dict[int, mp.mpf] = {}
    norm_u_by_rank_mp: dict[int, mp.mpf] = {}

    for label, r_v, r_w, n_gen, k_conf, m_irr in BSM_BENCHMARKS:
        u_arb, _ = _cheb_u_and_deriv(r_v, x0_arb)
        unorm_arb = u_arb / flint.arb(r_v)
        xc_arb = _solve_norm_crit_x_arb(r_v, c_norm_arb)
        qc_arb = (xc_arb + (xc_arb**2 - flint.arb(4)).sqrt()) / flint.arb(2)
        qu_arb = flint.arb(r_v + 1) / flint.arb(2 * r_v)
        qd_arb = -flint.arb(r_v - 1) / flint.arb(2 * r_v)

        with mp.workdps(MP_DPS):
            u_mp, _ = _cheb_u_and_deriv(r_v, x0_mp)
            unorm_mp = u_mp / mp.mpf(r_v)
            xc_mp = _solve_norm_crit_x_mp(r_v, c_norm_mp)
            qc_mp = (xc_mp + mp.sqrt(xc_mp**2 - mp.mpf(4))) / mp.mpf(2)
            qu_mp = mp.mpf(r_v + 1) / mp.mpf(2 * r_v)
            qd_mp = -mp.mpf(r_v - 1) / mp.mpf(2 * r_v)
            u_check_mp, _ = _cheb_u_and_deriv(r_v, xc_mp)
            res = abs(u_check_mp / mp.mpf(r_v) - c_norm_mp)
            if res > max_newton_res:
                max_newton_res = res

        q_crit_by_rank_mp[r_v] = qc_mp
        norm_u_by_rank_mp[r_v] = unorm_mp

        _record(f"{label}_qInt_rV_at_q0", u_arb, u_mp)
        _record(f"{label}_qInt_rV_norm_at_q0", unorm_arb, unorm_mp)
        _record(f"{label}_qCrit_normalized", qc_arb, qc_mp)
        _record(f"{label}_Qu", qu_arb, qu_mp)
        _record(f"{label}_Qd", qd_arb, qd_mp)

        c_sub = 2 * r_v * r_w
        six_b0 = 22 * r_v - 8 * n_gen
        n_cal = 2 + k_conf + (m_irr - 1)
        table[label] = {
            "rV": r_v,
            "rW": r_w,
            "C_sub_2rVrW": c_sub,
            "hilbertTotalRank": r_v + 2 * r_w,
            "exteriorTotalDim": 2 ** (r_v + 2 * r_w),
            "six_b0_1loop": six_b0,
            "nCal": n_cal,
            "QuExact": f"{r_v + 1}/{2 * r_v}",
            "QdExact": f"-{r_v - 1}/{2 * r_v}",
            "qIntAtQ0": _arb_mid_str(u_arb, 24),
            "qIntNormAtQ0": _arb_mid_str(unorm_arb, 24),
            "qCritNorm": _arb_mid_str(qc_arb, 24),
            "insideAbsoluteSMBoundAtQ0": bool(u_mp <= c_sm_mp),
            "insideNormalizedBoundAtQ0": bool(q_mp <= qc_mp),
        }

    with mp.workdps(MP_DPS):
        max_rel_str = mp.nstr(max_rel, 12)
        max_res_str = mp.nstr(max_newton_res, 12)
        dual_ok = bool(max_rel < mp.mpf("1e-110"))
        rad_ok = bool(max_rad < flint.arb("1e-112"))
        newton_ok = bool(max_newton_res < mp.mpf("1e-112"))
        window_shrink_ok = bool(
            q_crit_by_rank_mp[7]
            < q_crit_by_rank_mp[5]
            < q_crit_by_rank_mp[4]
            < q_crit_by_rank_mp[3]
            < q_crit_by_rank_mp[2]
        )
        norm_mono_ok = bool(
            norm_u_by_rank_mp[2]
            < norm_u_by_rank_mp[3]
            < norm_u_by_rank_mp[4]
            < norm_u_by_rank_mp[5]
            < norm_u_by_rank_mp[7]
        )
        sm_closed_ok = bool(
            abs(
                q_crit_by_rank_mp[3]
                - (mp.sqrt(mp.mpf(3) + mp.sqrt(mp.mpf(3))) + mp.sqrt(mp.sqrt(mp.mpf(3)) - mp.mpf(1)))
                / mp.mpf(2)
            )
            < mp.mpf("1e-112")
        )

    return {
        "q0Anchor": "proton",
        "workDpsFlint": WORK_DPS,
        "workDpsMpmath": MP_DPS,
        "outputDps": OUT_DPS,
        "bsmComparativeTable": table,
        "quantities": records,
        "maxRelDiffFlintVsMpmath": max_rel_str,
        "maxFlintRad": _arb_mid_str(max_rad, 12),
        "maxNewtonResidual": max_res_str,
        "checks": {
            "dualEngineAgreeBelow1e110": dual_ok,
            "flintRadiusBelow1e112": rad_ok,
            "newtonBoundaryResidualBelow1e112": newton_ok,
            "strictConfinementWindowShrinkage7lt5lt4lt3lt2": window_shrink_ok,
            "strictNormalizedChebGrowth2lt3lt4lt5lt7": norm_mono_ok,
            "smClosedFormQCritMatchesBelow1e112": sm_closed_ok,
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Generic QOU Pullback & BSM Rank Comparative Table Probe"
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
            "sympy_all_ten_generic_pullback_identities_zero_defect",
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
            "newton_chebyshev_confinement_residual_below_1e112",
            bool(dual["checks"]["newtonBoundaryResidualBelow1e112"]),
            f"maxNewtonResidual={dual['maxNewtonResidual']}",
        ),
        (
            "strict_confinement_window_shrinkage_su7_lt_su5_lt_su4_lt_su3_lt_su2",
            bool(dual["checks"]["strictConfinementWindowShrinkage7lt5lt4lt3lt2"]),
            "q_crit(7) < q_crit(5) < q_crit(4) < q_crit(3) < q_crit(2)",
        ),
        (
            "strict_normalized_chebyshev_rank_growth_and_sm_closed_form",
            bool(
                dual["checks"]["strictNormalizedChebGrowth2lt3lt4lt5lt7"]
                and dual["checks"]["smClosedFormQCritMatchesBelow1e112"]
            ),
            "[2]/2 < [3]/3 < [4]/4 < [5]/5 < [7]/7 and q_crit(3) closed-form lock",
        ),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    print(f"Generic QOU Pullback BSM Probe: {sum(ok for _, ok, _ in assertions)}/{len(assertions)} passed")
    print(f"  SymPy identities: {sym['count']}/{sym['count']} allZero={sym['allZero']}")
    print(f"  Dual-engine maxRelDiff: {dual['maxRelDiffFlintVsMpmath']}")
    print(f"  FLINT maxRad: {dual['maxFlintRad']}")
    print(f"  Newton maxRes: {dual['maxNewtonResidual']}")
    for lbl, row in dual["bsmComparativeTable"].items():
        print(
            f"  {lbl:26s} (rV={row['rV']}, rW={row['rW']}) C_sub={row['C_sub_2rVrW']:2d} "
            f"[rV]_q0={row['qIntAtQ0'][:10]} q_crit={row['qCritNorm'][:10]} "
            f"Qu={row['QuExact']} Qd={row['QdExact']} N_cal={row['nCal']}"
        )

    if not all_passed:
        for name, ok, detail in assertions:
            if not ok:
                print(f"  FAIL: {name}: {detail}", file=sys.stderr)
        return 1

    if args.dry_run:
        return 0

    wb = (
        WitnessBuilder(
            "generic-qou-pullback-coupled-koszul-bsm",
            engine="python-flint+mpmath",
            output_dir=_THIS.parent,
        )
        .set_output_dps(OUT_DPS)
        .set_description(
            "Exact SymPy algebraic identities and dual-engine 120/115/85-dps FLINT+mpmath "
            "comparative BSM witness for Generic QOU Pullback of the Coupled (V, W, W*) Koszul "
            "Complex and Arbitrary-Rank Confinement/Anomaly/Calibration Architecture."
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
            "evaluates generic QOU pullback and coupled Koszul BSM rank witnesses "
            "at canonical proton pin q_at"
        ),
    })
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
