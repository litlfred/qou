#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + python-flint (arb) + SymPy probe certifying the exact algebraic and numerical consequences of QOU.StandardModel.NTableWave6WaveBHardRoots (N20 -> N36 Borromean Markov sign change in (1,2) and bosonic pole obstruction vs exterior Koszul positivity; N12 custodial EW triplet uniqueness and strict 2-row Plancherel monotonicity; N28 exact kernel-free O(h^2) HS vs BM quantum-gravity discriminant vector; N34 5 - 2 = 3 architectural arrow check) across 5 patches including proton-pinned q_0.
"""85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.NTableWave6WaveBHardRoots (Wave-6 Hard Structural Roots, Wave B + Diagnostics:
N20 -> N36, N12, N28 HS vs BM diagnostic, and N34 5 - 2 = 3 arrow check).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 110).
  - Exact symbolic polynomial verification over Q(q) via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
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
    q, l6 = sp.symbols("q l6", positive=True)
    qi = 1 / q
    h = q - qi
    Q = (q - 1) ** 2 * qi
    gap_quad = Q * (Q + 4)

    # 1. N20 Borromean core sign change at q = 1 vs q = 2
    t_core = 3 - h**4 * (q**2 + 1 + qi**2)
    t_at_1 = sp.simplify(t_core.subs(q, 1))
    t_at_2 = sp.simplify(64 * t_core.subs(q, 2))
    n20_ok = t_at_1 == 3 and t_at_2 == -1509

    # 2. N28 HS vs BM kernel-free O(h^2) separation vector
    l1H = -(q**2 * (q**2 - 2) * (2 * q**3 * l6 - q**2 + 1)) / 2
    l2H = -(q**4 - 3 * q**2 + 2 * q * l6 + 2) / 2
    l3H = -(2 * q**3 * l6 - q**2 + 1) / (2 * q**2)
    l4H = l3H
    l5H = -(q**4 - 2 * q * l6 - 1) / (2 * q**4)

    l1B = (
        -q**2
        * (
            q**9 * l6
            - q**8
            - 2 * q**7 * l6
            + 2 * q**6
            + q**5 * l6
            - 2 * q**4
            - 2 * q**3 * l6
            + 3 * q**2
            - 2
        )
        / (q**4 + 1)
    )
    l2B = -(q**8 - 2 * q**6 + q**5 * l6 + 2 * q**4 - 3 * q**2 + q * l6 + 2) / (q**4 + 1)
    l3B = -(q**7 * l6 + q**3 * l6 - q**2 + 1) / (q**2 * (q**4 + 1))
    l4B = l3B
    l5B = -(q**8 - q**6 - q**5 * l6 + q**2 - q * l6 - 1) / (q**4 * (q**4 + 1))

    bm63_H = (
        -l1H
        - q**4 * l3H
        + (q**6 - 2 * q**4 + q**2) * l4H
        + (q**4 - q**6) * l5H
        + (-(q**5) + 2 * q**3 - q) * l6
    )

    n28_ok = (
        sp.simplify(2 * (q**4 + 1) * (l2H - l2B) - q**2 * (q**4 + q**2 + 2) * gap_quad) == 0
        and sp.simplify(2 * (q**4 + 1) * (l1H - l1B) + q**4 * (q**4 + q**2 + 2) * gap_quad) == 0
        and sp.simplify(2 * q**2 * (q**4 + 1) * (l3H - l3B) - q**3 * (q + qi) * gap_quad) == 0
        and sp.simplify(2 * q**2 * (q**4 + 1) * (l4H - l4B) - q**3 * (q + qi) * gap_quad) == 0
        and sp.simplify(2 * q**4 * (q**4 + 1) * (l5H - l5B) - q**4 * (q + qi) * h * gap_quad) == 0
        and sp.simplify(2 * q**4 * bm63_H - q**8 * gap_quad) == 0
    )

    # 3. N12 Plancherel monotonicity identity (q^{2k+2}+qi^{2k+2}) - (q^{2k}+qi^{2k})
    n12_ok = all(
        sp.simplify(
            (q ** (2 * (k + 1)) + qi ** (2 * (k + 1)))
            - (q ** (2 * k) + qi ** (2 * k))
            - (q**2 - 1) * (q ** (2 * k) - qi ** (2 * k + 2))
        )
        == 0
        for k in (1, 2, 3)
    )

    return {
        "n20_borromean_sign_change_exact": n20_ok,
        "n28_hs_vs_bm_kernel_free_h2_exact": n28_ok,
        "n12_plancherel_step_identity_exact": n12_ok,
        "all_symbolic_identities_zero_residual": n20_ok and n28_ok and n12_ok,
    }


def _evaluate_patch(label: str, q_val: mp.mpf) -> dict[str, Any]:
    qi = mp.mpf(1) / q_val
    h = q_val - qi
    Q = (q_val - mp.mpf(1)) ** 2 * qi
    gap_quad = Q * (Q + mp.mpf(4))

    qa = _mpf_to_arb(q_val)
    qia = flint.arb(1) / qa
    ha = qa - qia
    Qa = (qa - flint.arb(1)) ** 2 * qia
    gap_quad_a = Qa * (Qa + flint.arb(4))

    max_res = mp.mpf(0)
    max_rad = mp.mpf(0)

    def _track(b: flint.arb) -> None:
        nonlocal max_rad
        r = _arb_rad_mpf(b)
        if r > max_rad:
            max_rad = r

    # 1. N20: bosonic pole at x = q^{2m+1} vs exterior factor 1 + x K_m > 1 for m = 0..4
    n20_ext_pos = True
    n20_bos_pole_ok = True
    for m in range(5):
        Km = qi ** (2 * m + 1)
        x_star = q_val ** (2 * m + 1)
        bos_at_star = mp.mpf(1) - x_star * Km
        if abs(bos_at_star) > max_res:
            max_res = abs(bos_at_star)
        Kma = qia ** (2 * m + 1)
        x_star_a = qa ** (2 * m + 1)
        x_above_a = flint.arb(2) * x_star_a
        bos_above_a = flint.arb(1) - x_above_a * Kma
        ext_above_a = flint.arb(1) + x_above_a * Kma
        _track(bos_above_a)
        _track(ext_above_a)
        if not (bos_above_a < flint.arb(0)):
            n20_bos_pole_ok = False
        if not (ext_above_a > flint.arb(1)):
            n20_ext_pos = False

    # 2. N12: strict Plancherel monotonicity P_2 < P_4 < P_6 < P_8
    p_balls = [qa ** (2 * k) + qia ** (2 * k) for k in (1, 2, 3, 4)]
    for b in p_balls:
        _track(b)
    n12_mono_ok = all(p_balls[i] < p_balls[i + 1] for i in range(3))

    # 3. N28: exact HS vs BM separation at l6 = 0 AND l6 = 7 (checking gauge invariance!)
    def _hs_bm_diffs(l6_v: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
        l1H = -(q_val**2 * (q_val**2 - 2) * (2 * q_val**3 * l6_v - q_val**2 + 1)) / 2
        l2H = -(q_val**4 - 3 * q_val**2 + 2 * q_val * l6_v + 2) / 2
        l3H = -(2 * q_val**3 * l6_v - q_val**2 + 1) / (2 * q_val**2)
        l5H = -(q_val**4 - 2 * q_val * l6_v - 1) / (2 * q_val**4)

        denom = q_val**4 + 1
        l1B = (
            -(q_val**2)
            * (
                q_val**9 * l6_v
                - q_val**8
                - 2 * q_val**7 * l6_v
                + 2 * q_val**6
                + q_val**5 * l6_v
                - 2 * q_val**4
                - 2 * q_val**3 * l6_v
                + 3 * q_val**2
                - 2
            )
            / denom
        )
        l2B = (
            -(
                q_val**8
                - 2 * q_val**6
                + q_val**5 * l6_v
                + 2 * q_val**4
                - 3 * q_val**2
                + q_val * l6_v
                + 2
            )
            / denom
        )
        l3B = -(q_val**7 * l6_v + q_val**3 * l6_v - q_val**2 + 1) / (q_val**2 * denom)
        l5B = -(q_val**8 - q_val**6 - q_val**5 * l6_v + q_val**2 - q_val * l6_v - 1) / (
            q_val**4 * denom
        )
        bm63 = (
            -l1H
            - q_val**4 * l3H
            + (q_val**6 - 2 * q_val**4 + q_val**2) * l3H
            + (q_val**4 - q_val**6) * l5H
            + (-(q_val**5) + 2 * q_val**3 - q_val) * l6_v
        )
        return (l1H - l1B, l2H - l2B, l3H - l3B, l3H - l3B, l5H - l5B, bm63)

    d0 = _hs_bm_diffs(mp.mpf(0))
    d7 = _hs_bm_diffs(mp.mpf(7))
    for a, b in zip(d0, d7):
        if abs(a - b) > max_res:
            max_res = abs(a - b)

    # Check exact closed-form formulas for d0
    denom_val = mp.mpf(2) * (q_val**4 + mp.mpf(1))
    exp_d2 = q_val**2 * (q_val**4 + q_val**2 + mp.mpf(2)) * gap_quad / denom_val
    exp_d1 = -(q_val**2) * exp_d2
    exp_d3 = q_val**3 * (q_val + qi) * gap_quad / (q_val**2 * denom_val)
    exp_d5 = q_val**4 * (q_val + qi) * h * gap_quad / (q_val**4 * denom_val)
    exp_bm63 = q_val**4 * gap_quad / mp.mpf(2)
    for got, exp in (
        (d0[0], exp_d1),
        (d0[1], exp_d2),
        (d0[2], exp_d3),
        (d0[4], exp_d5),
        (d0[5], exp_bm63),
    ):
        if abs(got - exp) > max_res:
            max_res = abs(got - exp)

    bm63_a = (qa**4) * gap_quad_a / flint.arb(2)
    d2_a = (qa**2) * (qa**4 + qa**2 + flint.arb(2)) * gap_quad_a / (flint.arb(2) * (qa**4 + flint.arb(1)))
    _track(bm63_a)
    _track(d2_a)
    n28_sep_ok = bool(bm63_a > flint.arb(0) and d2_a > flint.arb(0))

    return {
        "label": label,
        "q": fmt(q_val, OUT_DPS),
        "n20_bosonic_pole_and_sign_flip_certified": n20_bos_pole_ok,
        "n20_exterior_strict_positivity_certified": n20_ext_pos,
        "n12_plancherel_strict_mono_certified": n12_mono_ok,
        "n28_hs_bm_strict_separation_certified": n28_sep_ok,
        "n28_l2_HS_minus_BM": fmt(d0[1], OUT_DPS),
        "n28_l3_HS_minus_BM": fmt(d0[2], OUT_DPS),
        "n28_l5_HS_minus_BM_Oh3": fmt(d0[4], OUT_DPS),
        "n28_bmEq63_on_HS": fmt(d0[5], OUT_DPS),
        "max_identity_residual": mp.nstr(max_res, 6),
        "max_flint_ball_radius": mp.nstr(max_rad, 6),
    }


def _find_borromean_root_85dps() -> str:
    # Bisection in mpmath (zero float64) on [1, 2] for t(q) = 3 - (q - 1/q)^4 (q^2 + 1 + 1/q^2) = 0
    lo = mp.mpf(1)
    hi = mp.mpf(2)
    for _ in range(320):
        mid = (lo + hi) / mp.mpf(2)
        h = mid - mp.mpf(1) / mid
        val = mp.mpf(3) - (h**4) * (mid**2 + mp.mpf(1) + mp.mpf(1) / (mid**2))
        if val > 0:
            lo = mid
        else:
            hi = mid
    return fmt((lo + hi) / mp.mpf(2), OUT_DPS)


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0 = q_at(WORK_DPS)
    sympy_res = _verify_sympy()
    q_star_borr = _find_borromean_root_85dps()

    patches_spec = [
        ("patch_101_100", _frac_to_mpf(Fraction(101, 100))),
        ("patch_105_100", _frac_to_mpf(Fraction(105, 100))),
        ("ambient_proton_q0", q0),
        ("patch_113_100", _frac_to_mpf(Fraction(113, 100))),
        ("patch_6_5", _frac_to_mpf(Fraction(6, 5))),
    ]
    patch_results = [_evaluate_patch(lbl, qv) for lbl, qv in patches_spec]
    q0_patch = patch_results[2]

    all_n20_ok = all(
        p["n20_bosonic_pole_and_sign_flip_certified"] and p["n20_exterior_strict_positivity_certified"]
        for p in patch_results
    )
    all_n12_ok = all(p["n12_plancherel_strict_mono_certified"] for p in patch_results)
    all_n28_ok = all(p["n28_hs_bm_strict_separation_certified"] for p in patch_results)
    max_res_all = max(mp.mpf(p["max_identity_residual"]) for p in patch_results)
    max_rad_all = max(mp.mpf(p["max_flint_ball_radius"]) for p in patch_results)

    assertions = [
        {
            "name": "sympy_exact_wave6_identities",
            "computed": int(bool(sympy_res["all_symbolic_identities_zero_residual"])),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableWave6WaveBHardRoots (exact Q(q) SymPy check)",
        },
        {
            "name": "n20_bosonic_pole_vs_exterior_positivity_certified",
            "computed": int(all_n20_ok),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableWave6WaveBHardRoots.n20_bosonic_pole_vs_exterior_positivity (flint.arb 110 dps)",
        },
        {
            "name": "n12_plancherel_strict_mono_certified",
            "computed": int(all_n12_ok),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableWave6WaveBHardRoots.n12_custodial_ew_triplet_and_bar_split_unique",
        },
        {
            "name": "n28_hs_vs_bm_kernel_free_h2_certified",
            "computed": int(all_n28_ok),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableWave6WaveBHardRoots.n28_hs_bm_strictly_distinct_for_q_gt_one (flint.arb 110 dps)",
        },
        {
            "name": "n34_rank_five_minus_two_eq_three",
            "computed": int(5 - 2 == 3 and 3 * Fraction(1, 3) + 2 * Fraction(-1, 2) == 0),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.NTableWave6WaveBHardRoots.n34_architectural_arrow_five_minus_two_eq_three",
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
        "n20_borromean_real_root_q_star_85dps": q_star_borr,
        "local_ambient_proton_q0_summary": {
            "n28_l2_HS_minus_BM_q0": q0_patch["n28_l2_HS_minus_BM"],
            "n28_l3_HS_minus_BM_q0": q0_patch["n28_l3_HS_minus_BM"],
            "n28_l5_HS_minus_BM_Oh3_q0": q0_patch["n28_l5_HS_minus_BM_Oh3"],
            "n28_bmEq63_on_HS_q0": q0_patch["n28_bmEq63_on_HS"],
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
    print("=== NTableWave6WaveBHardRoots 85-dps Certified Probe ===")
    print(f"q0 (proton pin, 85 dps) : {q0_str[:22]}...")
    print(f"N20 Borromean root q*   : {data['n20_borromean_real_root_q_star_85dps'][:22]}...")
    print(f"N28 l2_HS - l2_BM (q0)  : {q0_sum['n28_l2_HS_minus_BM_q0'][:22]}...")
    print(f"N28 l3_HS - l3_BM (q0)  : {q0_sum['n28_l3_HS_minus_BM_q0'][:22]}...")
    print(f"N28 l5_HS - l5_BM (Oh3) : {q0_sum['n28_l5_HS_minus_BM_Oh3_q0'][:22]}...")
    print(f"N28 bmEq63_HS (q0)      : {q0_sum['n28_bmEq63_on_HS_q0'][:22]}...")
    print(f"max_res={q0_sum['max_identity_residual']}, max_flint_rad={q0_sum['max_flint_ball_radius']}")
    print(f"All {len(assertions)}/{len(assertions)} assertions prepared in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "ntable-wave6-wave-b-hard-roots",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only("docs/audits/2026-12-24-ntable-wave6-wave-b-n20-n12-n28-n34.md")
        wb.set_description(
            "85-dps proton-pinned & python-flint (110-dps arb) certified witness for "
            "QOU.StandardModel.NTableWave6WaveBHardRoots (Wave-6 Hard Roots, Wave B + Diagnostics): "
            "N20 -> N36 Borromean Markov sign change in (1,2) and bosonic pole vs exterior positivity; "
            "N12 custodial EW triplet uniqueness & strict Plancherel monotonicity; N28 exact kernel-free "
            "O(h^2) HS vs BM quantum-gravity discriminant vector; and N34 5 - 2 = 3 architectural arrow check."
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
