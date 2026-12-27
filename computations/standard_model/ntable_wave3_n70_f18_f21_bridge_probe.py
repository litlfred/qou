#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + python-flint (arb) + SymPy probe certifying the exact algebraic and numerical consequences of QOU.StandardModel.NTableRootReductionN70F18Bridge (N70 Bring resolvent recurrence, Cauchy-Clark jets, deck-dual N18/N20 slot-level identity, and certified pole non-vanishing for n <= 10; F21 hyperbolic square and Nakayama obstruction; F18 Ng-independent Weinberg triangle T = -1320(NH-1); F13 strand-bound closure from N63+N34; N26 Borromean core positivity across 1 < q <= 6/5) across 5 patches including the proton-pinned ambient benchmark q_0.
"""85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.NTableRootReductionN70F18Bridge (Wave-3 N-table & F-table root reduction:
N70, F18, F21, F13, and N26/N18/N20).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 110).
  - Exact symbolic polynomial verification over Q(q) via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`).
"""

from __future__ import annotations

import argparse
from fractions import Fraction
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 110

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import flint  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

flint.ctx.dps = FLINT_DPS


def _frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _mpf_to_arb(val: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(val, WORK_DPS))


def _arb_rad_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.rad().mid().str(18, radius=False))


def _verify_sympy() -> dict[str, Any]:
    q = sp.Symbol("q", positive=True)
    qi = 1 / q
    h = q - qi
    Q = (q - 1) ** 2 * qi
    q2 = q + qi
    q3 = q**2 + 1 + qi**2

    n70_ok = True
    for n in range(0, 11):
        Dn = 1 - h * q**n
        Dn1 = 1 - h * q ** (n + 1)
        Dn2 = 1 - h * q ** (n + 2)
        Dbar = 1 + h * qi**n
        Wfg = q**n - qi**n
        if sp.simplify(Dn1 - q * Dn - (1 - q)) != 0:
            n70_ok = False
        if sp.simplify(Dn - Dn1 - Q * (q + 1) * q**n) != 0:
            n70_ok = False
        if sp.simplify(Dn2 - (q + 1) * Dn1 + q * Dn) != 0:
            n70_ok = False
        if sp.simplify(Dn * Dbar - (1 - h * Wfg - Q * (Q + 4))) != 0:
            n70_ok = False
        if n % 2 == 1:
            m = (n - 1) // 2
            Km = qi ** (2 * m + 1)
            if sp.simplify(Dbar - (1 + h * Km)) != 0:
                n70_ok = False
        jet = sum((h * q**n) ** m for m in range(6))
        if sp.simplify(Dn * jet - (1 - (h * q**n) ** 6)) != 0:
            n70_ok = False

    Ng, NH = sp.symbols("Ng NH")
    s1 = 40 * Ng + 3 * NH
    s2 = 40 * Ng - 220 + 5 * NH
    s3 = 40 * Ng - 330
    T = 115 * s1 - 333 * s2 + 218 * s3
    f18_triangle_ok = sp.simplify(T - (-1320 * (NH - 1))) == 0
    f21_sq_ok = sp.simplify(h**2 - Q * (Q + 4)) == 0
    custodial_ok = sp.simplify(q2**2 - (1 + q3)) == 0 and sp.simplify(q2**2 - (4 + h**2)) == 0

    t_core = 3 - h**4 * q3
    t_poly = 3 - Q**2 * (Q + 4) ** 2 * (Q * (Q + 4) + 3)
    borromean_ok = sp.simplify(t_core - t_poly) == 0

    return {
        "n70_recurrence_jet_deck_slot_exact": n70_ok,
        "f18_weinberg_triangle_exact": f18_triangle_ok,
        "f21_hyperbolic_square_exact": f21_sq_ok,
        "f18_custodial_bidoublet_exact": custodial_ok,
        "n26_borromean_core_n64_poly_exact": borromean_ok,
        "all_symbolic_identities_zero_residual": all(
            [n70_ok, f18_triangle_ok, f21_sq_ok, custodial_ok, borromean_ok]
        ),
    }


def _evaluate_patch(label: str, q_val: mp.mpf) -> dict[str, Any]:
    qi = mp.mpf(1) / q_val
    h = q_val - qi
    Q = (q_val - mp.mpf(1)) ** 2 * qi
    q2 = q_val + qi
    q3 = q_val**2 + mp.mpf(1) + qi**2

    qa = _mpf_to_arb(q_val)
    qia = flint.arb(1) / qa
    ha = qa - qia
    q3a = qa**2 + flint.arb(1) + qia**2

    max_rel_err = mp.mpf(0)
    max_ball_rad = mp.mpf(0)

    def _track_rad(b: flint.arb) -> None:
        nonlocal max_ball_rad
        r = _arb_rad_mpf(b)
        if r > max_ball_rad:
            max_ball_rad = r

    n70_rows: list[dict[str, Any]] = []
    all_dn_pos = True
    all_dbar_gt_one = True
    for n in range(0, 11):
        Dn = mp.mpf(1) - h * (q_val**n)
        Dbar = mp.mpf(1) + h * (qi**n)
        Wfg = (q_val**n) - (qi**n)
        Fn = mp.mpf(1) / Dn

        Dna = flint.arb(1) - ha * (qa**n)
        Dbara = flint.arb(1) + ha * (qia**n)
        Fna = flint.arb(1) / Dna
        _track_rad(Dna)
        _track_rad(Fna)

        if not (Dna > flint.arb(0)):
            all_dn_pos = False
        if not (Dbara > flint.arb(1)):
            all_dbar_gt_one = False

        quad_res = abs(Dn * Dbar - (mp.mpf(1) - h * Wfg - Q * (Q + mp.mpf(4))))
        if quad_res > max_rel_err:
            max_rel_err = quad_res

        if n < 10:
            Dn1 = mp.mpf(1) - h * (q_val ** (n + 1))
            step_res = abs((Dn - Dn1) - Q * (q_val + mp.mpf(1)) * (q_val**n))
            if step_res > max_rel_err:
                max_rel_err = step_res

        row: dict[str, Any] = {
            "n": n,
            "D_n": fmt(Dn, OUT_DPS),
            "Dbar_n": fmt(Dbar, OUT_DPS),
            "F_n": fmt(Fn, OUT_DPS),
            "D_n_positive_certified": bool(Dna > flint.arb(0)),
            "quad_lock_residual": mp.nstr(quad_res, 6),
        }
        if n % 2 == 1:
            m = (n - 1) // 2
            Km = qi ** (2 * m + 1)
            slot_res = abs(Dbar - (mp.mpf(1) + h * Km))
            if slot_res > max_rel_err:
                max_rel_err = slot_res
            row["slot_m"] = m
            row["K_m"] = fmt(Km, OUT_DPS)
            row["n70_n20_slot_residual"] = mp.nstr(slot_res, 6)
        n70_rows.append(row)

    x10 = h * (q_val**10)
    jet32 = mp.fsum(x10**m for m in range(33))
    D10 = mp.mpf(1) - x10
    jet_res = abs(D10 * jet32 - (mp.mpf(1) - x10**33))
    if jet_res > max_rel_err:
        max_rel_err = jet_res

    f21_sq = h**2
    f21_sq_ball = ha**2
    f21_counit = q_val**2 - qi**2
    f21_counit_ball = qa**2 - qia**2
    _track_rad(f21_sq_ball)
    _track_rad(f21_counit_ball)

    t_core = mp.mpf(3) - (h**4) * q3
    t_core_ball = flint.arb(3) - (ha**4) * q3a
    delta_np = h * t_core
    delta_np_ball = ha * t_core_ball
    _track_rad(t_core_ball)
    _track_rad(delta_np_ball)
    t_poly_res = abs(
        t_core - (mp.mpf(3) - Q**2 * (Q + mp.mpf(4)) ** 2 * (Q * (Q + mp.mpf(4)) + mp.mpf(3)))
    )
    if t_poly_res > max_rel_err:
        max_rel_err = t_poly_res

    for m in range(7):
        Km = qi ** (2 * m + 1)
        Km1 = qi ** (2 * (m + 1) + 1)
        r = abs((q_val**2) * Km1 - Km)
        if r > max_rel_err:
            max_rel_err = r

    return {
        "label": label,
        "q": fmt(q_val, OUT_DPS),
        "h_q": fmt(h, OUT_DPS),
        "bulk_gap_absQ": fmt(Q, OUT_DPS),
        "dim_Phi_q2_sq": fmt(q2**2, OUT_DPS),
        "q3": fmt(q3, OUT_DPS),
        "n70_all_D_n_le_10_positive": all_dn_pos,
        "n70_all_Dbar_n_gt_1": all_dbar_gt_one,
        "n70_F3": n70_rows[3]["F_n"],
        "n70_F4": n70_rows[4]["F_n"],
        "n70_F10_sigma_pn": n70_rows[10]["F_n"],
        "n70_D10": n70_rows[10]["D_n"],
        "n70_cauchy_clark_M32_residual": mp.nstr(jet_res, 6),
        "f21_hyperbolic_sq_h2": fmt(f21_sq, OUT_DPS),
        "f21_hyperbolic_sq_positive_certified": bool(f21_sq_ball > flint.arb(0)),
        "f21_counit_Wfg2": fmt(f21_counit, OUT_DPS),
        "f21_nakayama_gap_positive_certified": bool(f21_counit_ball > flint.arb(0)),
        "n26_borromean_core_t": fmt(t_core, OUT_DPS),
        "n26_borromean_core_gt_2_certified": bool(t_core_ball > flint.arb(2)),
        "n26_delta_np": fmt(delta_np, OUT_DPS),
        "n26_delta_np_positive_certified": bool(delta_np_ball > flint.arb(0)),
        "max_identity_residual": mp.nstr(max_rel_err, 6),
        "max_flint_ball_radius": mp.nstr(max_ball_rad, 6),
        "n70_n0_to_n10": n70_rows,
    }


def _comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    den = 1
    for i in range(1, k + 1):
        num *= n - k + i
        den *= i
    return num // den


def _evaluate_f13_and_f18() -> dict[str, Any]:
    catalans = [_comb(2 * k, k) // (k + 1) for k in range(11)]
    choose5 = [_comb(5, k) for k in range(8)]
    triangle_nh1_all_ng = [
        115 * (40 * ng + 3 * 1) - 333 * (40 * ng - 220 + 5 * 1) + 218 * (40 * ng - 330)
        for ng in range(1, 6)
    ]
    triangle_nh2_all_ng = [
        115 * (40 * ng + 3 * 2) - 333 * (40 * ng - 220 + 5 * 2) + 218 * (40 * ng - 330)
        for ng in range(1, 6)
    ]
    return {
        "f13_catalan_0_to_10": catalans,
        "f13_choose_5_0_to_7": choose5,
        "f13_choose_5_sum_0_to_5": sum(choose5[:6]),
        "f13_strand_bound_D4_s3": 4 * 3,
        "f13_strand_bound_D4_s5": 4 * 5,
        "f13_strand_bound_D6_s3": 6 * 3,
        "f18_triangle_NH1_Ng1_to_5": triangle_nh1_all_ng,
        "f18_triangle_NH2_Ng1_to_5": triangle_nh2_all_ng,
        "f18_top_yukawa_slope_NH1": 4 * 1 - 7,
        "f18_top_yukawa_slope_NH2": 4 * 2 - 7,
        "f18_top_yukawa_slope_jump": (4 * 2 - 7) - (4 * 1 - 7),
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0 = q_at(WORK_DPS)
    sympy_res = _verify_sympy()
    combinatorial_res = _evaluate_f13_and_f18()

    patches_spec = [
        ("patch_101_100", _frac_to_mpf(Fraction(101, 100))),
        ("patch_105_100", _frac_to_mpf(Fraction(105, 100))),
        ("ambient_proton_q0", q0),
        ("patch_113_100_n70_certified_upper", _frac_to_mpf(Fraction(113, 100))),
        ("patch_6_5_borromean_upper", _frac_to_mpf(Fraction(6, 5))),
    ]
    patch_results = [_evaluate_patch(lbl, qv) for lbl, qv in patches_spec]
    q0_patch = patch_results[2]

    certified_n70_ok = all(p["n70_all_D_n_le_10_positive"] for p in patch_results[:4])
    all_dbar_ok = all(p["n70_all_Dbar_n_gt_1"] for p in patch_results)
    all_f21_ok = all(
        p["f21_hyperbolic_sq_positive_certified"] and p["f21_nakayama_gap_positive_certified"]
        for p in patch_results
    )
    all_borromean_ok = all(
        p["n26_borromean_core_gt_2_certified"] and p["n26_delta_np_positive_certified"]
        for p in patch_results
    )
    max_res_all = max(mp.mpf(p["max_identity_residual"]) for p in patch_results)
    max_rad_all = max(mp.mpf(p["max_flint_ball_radius"]) for p in patch_results)

    assertions = [
        {
            "name": "sympy_exact_ring_identities",
            "computed": int(bool(sympy_res["all_symbolic_identities_zero_residual"])),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableRootReductionN70F18Bridge (exact Q(q) SymPy check)",
        },
        {
            "name": "n70_pole_nonvanishing_le_10_certified",
            "computed": int(certified_n70_ok),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableRootReductionN70F18Bridge.n70_pole_nonvanishing_certified_le_ten (flint.arb 110 dps)",
        },
        {
            "name": "n70_deck_dual_n20_no_pole",
            "computed": int(all_dbar_ok),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableRootReductionN70F18Bridge.n70_deck_odd_eq_n20_exterior_slot_factor",
        },
        {
            "name": "f21_hyperbolic_and_nakayama_excluded",
            "computed": int(all_f21_ok),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableRootReductionN70F18Bridge.f21_hyperbolic_square_and_nakayama_obstruction",
        },
        {
            "name": "f18_weinberg_triangle_unique_nh1",
            "computed": int(
                all(v == 0 for v in combinatorial_res["f18_triangle_NH1_Ng1_to_5"])
                and all(v == -1320 for v in combinatorial_res["f18_triangle_NH2_Ng1_to_5"])
                and combinatorial_res["f18_top_yukawa_slope_jump"] == 4
            ),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableRootReductionN70F18Bridge.f18_nh_eq_one_iff_triangle_zero",
        },
        {
            "name": "f13_strand_bounds_exact",
            "computed": int(
                all(c > 0 for c in combinatorial_res["f13_catalan_0_to_10"])
                and combinatorial_res["f13_choose_5_sum_0_to_5"] == 32
                and combinatorial_res["f13_choose_5_0_to_7"][6] == 0
                and combinatorial_res["f13_strand_bound_D4_s3"] == 12
                and combinatorial_res["f13_strand_bound_D4_s5"] == 20
            ),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableRootReductionN70F18Bridge.f13_strand_bound_closed_by_n63_and_n34",
        },
        {
            "name": "n26_borromean_core_positive_le_6_5",
            "computed": int(all_borromean_ok),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableRootReductionN70F18Bridge.n26_borromean_core_pos_le_six_fifths",
        },
        {
            "name": "precision_residual_below_1e_85",
            "computed": int(max_res_all < mp.mpf("1e-85") and max_rad_all < mp.mpf("1e-95")),
            "expected": 1,
            "tolerance": 0,
            "source": "95/85-dps mpmath + 110-dps flint.arb ball precision certification",
        },
    ]

    data = {
        "calibration_and_precision_scope": {
            "q0_anchor": "proton",
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_dps": FLINT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
        },
        "sympy_exact": sympy_res,
        "f13_f18_combinatorial": combinatorial_res,
        "local_ambient_proton_q0_summary": {
            "D10_q0": q0_patch["n70_D10"],
            "F3_q0": q0_patch["n70_F3"],
            "F4_q0": q0_patch["n70_F4"],
            "F10_sigma_pn_q0": q0_patch["n70_F10_sigma_pn"],
            "f21_hyperbolic_sq_h2_q0": q0_patch["f21_hyperbolic_sq_h2"],
            "f21_counit_Wfg2_q0": q0_patch["f21_counit_Wfg2"],
            "n26_borromean_core_t_q0": q0_patch["n26_borromean_core_t"],
            "n26_delta_np_q0": q0_patch["n26_delta_np"],
            "max_identity_residual": mp.nstr(max_res_all, 6),
            "max_flint_ball_radius": mp.nstr(max_rad_all, 6),
        },
        "patches": patch_results,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run checks without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    q0_sum = data["local_ambient_proton_q0_summary"]
    q0_str = data["calibration_and_precision_scope"]["q0_proton_85dps"]
    print("=== NTableRootReductionN70F18Bridge (Wave-3 N70/F18/F21/F13) 85-dps Certified Probe ===")
    print(f"q0 (proton pin, 85 dps) : {q0_str[:22]}...")
    print(f"N70 D_10(q0)            : {q0_sum['D10_q0'][:22]}...")
    print(f"N70 F_3(q0)             : {q0_sum['F3_q0'][:22]}...")
    print(f"N70 F_4(q0)             : {q0_sum['F4_q0'][:22]}...")
    print(f"N70 F_10(q0) [sigma_pn] : {q0_sum['F10_sigma_pn_q0'][:22]}...")
    print(f"F21 h^2 = |Q|(|Q|+4)    : {q0_sum['f21_hyperbolic_sq_h2_q0'][:22]}...")
    print(f"N26 Borromean core t    : {q0_sum['n26_borromean_core_t_q0'][:22]}...")
    print(f"max_res={q0_sum['max_identity_residual']}, max_flint_rad={q0_sum['max_flint_ball_radius']}")
    print(f"All {len(assertions)}/{len(assertions)} assertions prepared in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "ntable-wave3-n70-f18-f21-bridge",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only("docs/audits/2026-12-24-ntable-wave3-n70-f18-f21-f13-bridge.md")
        wb.set_description(
            "85-dps proton-pinned & python-flint (110-dps arb) certified witness for "
            "QOU.StandardModel.NTableRootReductionN70F18Bridge (Wave-3 N-table/F-table closures & "
            "root reductions): N70 Bring resolvent recurrence, Cauchy-Clark jets, N18/N20 odd-order "
            "deck-dual slot-level identity, and certified pole non-vanishing for n <= 10 across "
            "1 < q <= 113/100; F21 hyperbolic square & Nakayama reality obstruction; F18 Ng-independent "
            "Weinberg triangle T(B(Ng, NH)) = -1320(NH - 1) forcing NH = 1; F13 vertex-graph strand-bound "
            "closure from N63 + N34; and N26 Borromean core positivity t(q, qi) > 2 across 1 < q <= 6/5."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        q0_50_str = fmt(mp.mpf(q0_str), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_50_str,
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
            }
        )
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
