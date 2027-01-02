#!/usr/bin/env python3
# polynomial_q_not_applicable: verifies exact SymPy identities and dual-engine 120/115/85-dps FLINT+mpmath BSM ladder for generic bare Weinberg angle, 1-loop unification B-ratio, baryon hyper-stability, and Witten SU(2) parity across r_V in {2, 3, 4, 5, 7}.
"""Dual-engine 120/115/85-dps witness probe for Generic QOU Pullback Wave 2.

Paired with the pure Stage-T2 Lean module
`QOU.StandardModel.GenericQOUGaugeUnificationWeinbergAndStabilityBridge`:
  1. Generic bare Weinberg angle sin^2(theta_W^(0))(r_V) = r_V / (2 (r_V + 1)) and hypercharge
     trace normalization k_Y(r_V) = (r_V + 2) / r_V across r_V in {2, 3, 4, 5, 7}.
  2. Generic one-loop gauge beta-function unification triangle (b_V, b_W, b_1) and exact
     B-ratio B_unif(r_V, n_g, n_H), verifying B_SM = 115 / 218 is generation-independent
     uniquely at r_V = 3.
  3. Generic baryon-decay operator dimension d_op(r_V) = (3/2)(r_V + 1), UV suppression
     exponent p_Gamma(r_V) = 3 r_V - 5 (4 at SM, 10 at SU(5), 16 at SU(7)_dark), and
     exponential hyper-stability boost Lambda^{12} for SU(7)_dark over SM protons.
  4. Witten global SU(2) anomaly parity check (r_V + 1 even iff r_V odd).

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

RANK_LADDER: list[tuple[str, int, int, int]] = [
    # (label, r_V, n_g, n_H)
    ("minimal_r2", 2, 3, 1),
    ("sm_r3", 3, 3, 1),
    ("pati_salam_r4", 4, 3, 1),
    ("georgi_glashow_r5", 5, 3, 1),
    ("dark_qcd_r7_charged", 7, 3, 1),
    ("dark_qcd_r7_pure_ym", 7, 0, 0),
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


def run_symbolic_identities() -> dict[str, object]:
    """Verify exact polynomial/rational identities with SymPy (all defects must be 0)."""
    rv, ng, ng1, ng2, nh, au, bv, bw, b1, t, k_odd = sp.symbols(
        "rV nG nG1 nG2 nH aU bV bW b1 t k"
    )
    yq = sp.Integer(1) / (2 * rv)
    yu = (rv + 1) / (2 * rv)
    yd = -(rv - 1) / (2 * rv)
    yl = -sp.Rational(1, 2)
    ye = sp.Integer(-1)

    tr_y2 = 2 * rv * yq**2 + rv * yu**2 + rv * yd**2 + 2 * yl**2 + ye**2
    tr_t3_sq = (rv + 1) / sp.Integer(2)
    k_y = tr_y2 / tr_t3_sq
    sin2_w0 = sp.Integer(1) / (1 + k_y)

    bv_expr = (22 * rv - 8 * ng) / sp.Integer(6)
    bw_expr = (44 - 2 * (rv + 1) * ng - nh) / sp.Integer(6)
    b1_expr = -(2 * (rv + 1) * (rv + 2) * ng + rv * nh) / (6 * (rv + 2))

    b_num = (rv + 2) * ((22 * rv - 8 * ng) - (44 - 2 * (rv + 1) * ng - nh))
    b_den = (rv + 2) * (44 - 2 * (rv + 1) * ng - nh) + (2 * (rv + 1) * (rv + 2) * ng + rv * nh)

    av = au - bv * t
    aw = au - bw * t
    a1 = au - b1 * t

    checks: dict[str, str] = {
        "tr_y2_exact_factorization": str(sp.simplify(tr_y2 - (rv + 1) * (rv + 2) / (2 * rv))),
        "k_y_exact_cancellation": str(sp.simplify(k_y - (rv + 2) / rv)),
        "sin2_theta_w0_exact": str(sp.simplify(sin2_w0 - rv / (2 * (rv + 1)))),
        "tr_q2_sum_identity": str(sp.simplify((tr_t3_sq + tr_y2) - (rv + 1) ** 2 / rv)),
        "unification_triangle_elimination": str(
            sp.simplify((b1 - bw) * (aw - av) - (bw - bv) * (a1 - aw))
        ),
        "b_unif_den_ng_independent_all_rV": str(sp.simplify(b_den - (44 * (rv + 2) - 2 * nh))),
        "b_unif_num_rV_sub_3_ng_factor": str(
            sp.simplify(b_num - (rv + 2) * (22 * (rv - 2) + 2 * (rv - 3) * ng + nh))
        ),
        "b_unif_ratio_equals_beta_ratio": str(
            sp.simplify((bw_expr - bv_expr) / (b1_expr - bw_expr) - b_num / b_den)
        ),
        "b_unif_sm_115_over_218_all_ng": str(
            sp.simplify(
                ((b_num / b_den).subs({rv: 3, nh: 1})) - sp.Rational(115, 218)
            )
        ),
        "odd_rank_baryon_decay_suppression_6k_sub_2": str(
            sp.simplify(2 * (sp.Rational(3, 2) * (2 * k_odd + 2) - 4) - (6 * k_odd - 2))
        ),
    }

    return {
        "identities": checks,
        "count": len(checks),
        "allZero": all(val == "0" for val in checks.values()),
    }


def run_dual_engine_witness() -> dict[str, object]:
    """Compute the full Wave-2 BSM Weinberg / Unification / Hyper-Stability table in FLINT + mpmath."""
    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)
    q_arb = flint.arb(q0_str)
    with mp.workdps(MP_DPS):
        q_mp = q_at(MP_DPS)

    records: dict[str, dict[str, str]] = {}
    ladder: dict[str, dict[str, object]] = {}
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

    sin2_by_rank_mp: dict[int, mp.mpf] = {}
    ky_by_rank_mp: dict[int, mp.mpf] = {}

    for label, r_v, n_g, n_h in RANK_LADDER:
        ky_arb = flint.arb(r_v + 2) / flint.arb(r_v)
        s2_arb = flint.arb(r_v) / flint.arb(2 * (r_v + 1))
        bv_arb = flint.arb(22 * r_v - 8 * n_g) / flint.arb(6)
        bw_arb = flint.arb(44 - 2 * (r_v + 1) * n_g - n_h) / flint.arb(6)
        b1_arb = -flint.arb(2 * (r_v + 1) * (r_v + 2) * n_g + r_v * n_h) / flint.arb(6 * (r_v + 2))
        bunif_num = (r_v + 2) * (22 * (r_v - 2) + 2 * (r_v - 3) * n_g + n_h)
        bunif_den = 44 * (r_v + 2) - 2 * n_h
        bunif_arb = flint.arb(bunif_num) / flint.arb(bunif_den)

        with mp.workdps(MP_DPS):
            ky_mp = mp.mpf(r_v + 2) / mp.mpf(r_v)
            s2_mp = mp.mpf(r_v) / mp.mpf(2 * (r_v + 1))
            bv_mp = mp.mpf(22 * r_v - 8 * n_g) / mp.mpf(6)
            bw_mp = mp.mpf(44 - 2 * (r_v + 1) * n_g - n_h) / mp.mpf(6)
            b1_mp = -mp.mpf(2 * (r_v + 1) * (r_v + 2) * n_g + r_v * n_h) / mp.mpf(6 * (r_v + 2))
            bunif_mp = mp.mpf(bunif_num) / mp.mpf(bunif_den)

        ky_by_rank_mp[r_v] = ky_mp
        sin2_by_rank_mp[r_v] = s2_mp

        _record(f"{label}_kY", ky_arb, ky_mp)
        _record(f"{label}_sin2ThetaW0", s2_arb, s2_mp)
        _record(f"{label}_bV", bv_arb, bv_mp)
        _record(f"{label}_bW", bw_arb, bw_mp)
        _record(f"{label}_b1", b1_arb, b1_mp)
        _record(f"{label}_B_unif", bunif_arb, bunif_mp)

        p_gamma = 3 * r_v - 5 if r_v >= 2 else 0
        witten_single_gen_free = (r_v + 1) % 2 == 0
        ladder[label] = {
            "rV": r_v,
            "nG": n_g,
            "nH": n_h,
            "kYExact": f"{r_v + 2}/{r_v}",
            "sin2ThetaW0Exact": f"{r_v}/{2 * (r_v + 1)}",
            "sin2ThetaW0": _arb_mid_str(s2_arb, 24),
            "six_bV": 22 * r_v - 8 * n_g,
            "six_bW": 44 - 2 * (r_v + 1) * n_g - n_h,
            "B_unifExact": f"{bunif_num}/{bunif_den}",
            "B_unif": _arb_mid_str(bunif_arb, 24),
            "baryonDecayOpDimDoubled": 3 * (r_v + 1),
            "decayWidthUvSuppressionExp": p_gamma,
            "wittenDoubletsSingleGen": r_v + 1,
            "wittenSingleGenAnomalyFree": witten_single_gen_free,
        }

    # Exponential hyper-stability comparison at canonical UV-to-baryon benchmark Lambda = 10^15
    lam_arb = flint.arb(10) ** 15
    boost_su5_vs_sm_arb = lam_arb ** 6
    boost_su7_vs_sm_arb = lam_arb ** 12
    # Also evaluate using q_0^{12} scale comparison
    q0_pow12_arb = q_arb ** 12

    with mp.workdps(MP_DPS):
        lam_mp = mp.mpf(10) ** 15
        boost_su5_vs_sm_mp = lam_mp ** 6
        boost_su7_vs_sm_mp = lam_mp ** 12
        q0_pow12_mp = q_mp ** 12

    _record("hyperstability_boost_su5_vs_sm_at_1e15", boost_su5_vs_sm_arb, boost_su5_vs_sm_mp)
    _record("hyperstability_boost_su7_vs_sm_at_1e15", boost_su7_vs_sm_arb, boost_su7_vs_sm_mp)
    _record("q0_pow12_benchmark", q0_pow12_arb, q0_pow12_mp)

    with mp.workdps(MP_DPS):
        max_rel_str = mp.nstr(max_rel, 12)
        dual_ok = bool(max_rel < mp.mpf("1e-110"))
        rad_ok = bool(max_rad < flint.arb("1e-112"))
        weinberg_ladder_ok = bool(
            sin2_by_rank_mp[2]
            < sin2_by_rank_mp[3]
            < sin2_by_rank_mp[4]
            < sin2_by_rank_mp[5]
            < sin2_by_rank_mp[7]
            < mp.mpf(1) / mp.mpf(2)
        )
        ky_ladder_ok = bool(
            ky_by_rank_mp[7]
            < ky_by_rank_mp[5]
            < ky_by_rank_mp[4]
            < ky_by_rank_mp[3]
            < ky_by_rank_mp[2]
        )
        sm_exact_ok = bool(
            abs(sin2_by_rank_mp[3] - mp.mpf(3) / mp.mpf(8)) < mp.mpf("1e-114")
            and abs(ky_by_rank_mp[3] - mp.mpf(5) / mp.mpf(3)) < mp.mpf("1e-114")
            and ladder["sm_r3"]["B_unifExact"] == "115/218"
        )
        witten_parity_ok = bool(
            ladder["sm_r3"]["wittenSingleGenAnomalyFree"] is True
            and ladder["georgi_glashow_r5"]["wittenSingleGenAnomalyFree"] is True
            and ladder["dark_qcd_r7_charged"]["wittenSingleGenAnomalyFree"] is True
            and ladder["minimal_r2"]["wittenSingleGenAnomalyFree"] is False
            and ladder["pati_salam_r4"]["wittenSingleGenAnomalyFree"] is False
        )

    return {
        "q0Anchor": "proton",
        "workDpsFlint": WORK_DPS,
        "workDpsMpmath": MP_DPS,
        "outputDps": OUT_DPS,
        "rankLadder": ladder,
        "quantities": records,
        "maxRelDiffFlintVsMpmath": max_rel_str,
        "maxFlintRad": _arb_mid_str(max_rad, 12),
        "checks": {
            "dualEngineAgreeBelow1e110": dual_ok,
            "flintRadiusBelow1e112": rad_ok,
            "weinbergAngleStrictLadderBelowHalf": weinberg_ladder_ok,
            "hyperchargeNormStrictDescendingLadder": ky_ladder_ok,
            "smExactWeinberg3Over8AndBUnif115Over218": sm_exact_ok,
            "wittenParityLocksOddColorRanks": witten_parity_ok,
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Generic QOU Pullback Wave 2 Probe (Weinberg Angle, Unification, Hyper-Stability, Witten Parity)"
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
            "sympy_all_ten_wave2_unification_stability_identities_zero_defect",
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
            "weinberg_and_ky_strict_bsm_rank_ladders",
            bool(
                dual["checks"]["weinbergAngleStrictLadderBelowHalf"]
                and dual["checks"]["hyperchargeNormStrictDescendingLadder"]
            ),
            "1/3 < 3/8 < 2/5 < 5/12 < 7/16 < 1/2 and k_Y descending",
        ),
        (
            "sm_exact_3_over_8_5_over_3_and_b_unif_115_over_218",
            bool(dual["checks"]["smExactWeinberg3Over8AndBUnif115Over218"]),
            "k_Y(3)=5/3, sin^2(3)=3/8, B_SM=115/218",
        ),
        (
            "witten_global_su2_parity_locks_odd_ranks_3_5_7",
            bool(dual["checks"]["wittenParityLocksOddColorRanks"]),
            "odd r_V in {3,5,7} free; even r_V in {2,4} anomalous per single gen",
        ),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    print(f"Generic QOU Wave-2 Probe: {sum(ok for _, ok, _ in assertions)}/{len(assertions)} passed")
    print(f"  SymPy identities: {sym['count']}/{sym['count']} allZero={sym['allZero']}")
    print(f"  Dual-engine maxRelDiff: {dual['maxRelDiffFlintVsMpmath']}")
    print(f"  FLINT maxRad: {dual['maxFlintRad']}")
    for lbl, row in dual["rankLadder"].items():
        print(
            f"  {lbl:22s} rV={row['rV']} kY={row['kYExact']:4s} "
            f"sin2={row['sin2ThetaW0Exact']:5s} B_unif={row['B_unifExact']:8s} "
            f"p_Gam={row['decayWidthUvSuppressionExp']:2d} WittenFree={row['wittenSingleGenAnomalyFree']}"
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
            "generic-qou-weinberg-unification-stability",
            engine="python-flint+mpmath",
            output_dir=_THIS.parent,
        )
        .set_output_dps(OUT_DPS)
        .set_description(
            "Exact SymPy algebraic identities and dual-engine 120/115/85-dps FLINT+mpmath "
            "witnesses for Generic QOU Pullback Wave 2: Bare Weinberg Angle, One-Loop "
            "Unification Triangle, Baryon Hyper-Stability, and Witten Global SU(2) Parity Lock."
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
            "evaluates generic QOU Weinberg-angle unification and stability "
            "witnesses at canonical proton pin q_at"
        ),
    })
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
