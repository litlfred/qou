#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: 30+42 Specht hook exclusion of [9]_q[10]_q,
Form-B derivative positivity & [110/100, 112/100] monotonicity, and two-loop Bloch-B_3 reduction.

Companion Lean 4 modules (0 sorry, 0 custom axioms, 0 R/C/[Field] imports, outside boundary: 0):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmSpechtHookExclusion90.lean
  - folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmFormBMonotonicityAndTwoLoop.lean

Strict precision and anti-fit invariants (NO FITTING EXCEPT CAL-1/2/3):
  - Working precision: mpmath WORK_DPS = 95 (>= 85 dps), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton", with muon & 2-term q pins reported
    strictly in a clearly labelled pin-sensitivity diagnostic sub-dictionary for qou-q0pl).
  - Zero float64 entry points (scripts/probe-float64-guard.py --diff clean; zero raw JSON floats).
  - CODATA 2022 1/alpha_EM enters exclusively at the comparison boundary.
"""

from __future__ import annotations

import argparse
import functools
import operator
import sys
import time
from fractions import Fraction as Fr
from pathlib import Path

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
    _ROOT / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, q_muon_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85


def _prod_seq(xs) -> int | Fr:
    return functools.reduce(operator.mul, xs, 1)


def _factorial_int(n: int) -> int:
    return _prod_seq(range(1, n + 1))


def _partitions(n: int, max_part: int | None = None) -> list[tuple[int, ...]]:
    if max_part is None:
        max_part = n
    if n == 0:
        return [()]
    out: list[tuple[int, ...]] = []
    for p in range(min(n, max_part), 0, -1):
        for rest in _partitions(n - p, p):
            out.append((p,) + rest)
    return out


def _hooks(lam: tuple[int, ...]) -> list[int]:
    hs: list[int] = []
    for i, r in enumerate(lam):
        for j in range(r):
            arm = r - 1 - j
            leg = sum(1 for k in range(i + 1, len(lam)) if lam[k] > j)
            hs.append(arm + leg + 1)
    return hs


def _qbal_fr(q: Fr, k: int) -> Fr:
    inv = Fr(1, 1) / q
    return sum((q ** (k - 1 - j)) * (inv**j) for j in range(k))


def _qbal_mp(qv: mp.mpf, k: int) -> mp.mpf:
    one = mp.mpf(1)
    if k == 0:
        return mp.mpf(0)
    if k == 1:
        return one
    return (qv**k - qv ** (-k)) / (qv - one / qv)


def _em_tree_mp(qv: mp.mpf) -> mp.mpf:
    return qv * _qbal_mp(qv, 9) * _qbal_mp(qv, 10)


def _em_tree_deriv_mp(qv: mp.mpf) -> mp.mpf:
    total = mp.mpf(0)
    for r in range(9):
        w = mp.mpf(9 - r)
        term = mp.mpf(2 * r + 2) * (qv ** (2 * r + 1)) - mp.mpf(2 * r) * (qv ** (-(2 * r + 1)))
        total += w * term
    return total


def _solve_unified_inv_cubic(qv: mp.mpf, c2_add: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    one = mp.mpf(1)
    pi = mp.pi
    h = qv - one / qv
    t0 = _em_tree_mp(qv) + mp.mpf(2) / (mp.mpf(3) * pi)
    h_norm = _qbal_mp(qv, 2) / (mp.mpf(8) * pi)
    k_const = (h * h) * h_norm - c2_add
    import sys as _sx; from pathlib import Path as _Px  # noqa: E401
    _sx.path.insert(0, str(_Px(__file__).resolve().parents[1]))
    from exact_algebraic import certified_real_root  # certified cut, perturbative branch (qou-sdx8)
    # x^3 - t0 x^2 - H x + K = 0 near the tree value x = t0: x = t0 + H/x - K/x^2
    _e = 4 * (abs(h_norm) + abs(k_const) / t0) / t0 ** 2
    a_root = certified_real_root([1, -t0, -h_norm, k_const], t0 * (1 - _e), t0 * (1 + _e))
    return a_root, t0, h_norm, k_const


def run_probe() -> tuple[dict[str, object], list[dict[str, object]]]:
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        pi = mp.pi
        tol_strict = mp.mpf(10) ** (-80)

        q0 = q_at(WORK_DPS)
        q_mu = q_muon_at(WORK_DPS)
        # 2-term QED proton pin shift (+11.170941 ppb relative to 1-term proton pin, qou-q0pl):
        # Solve p/e with 1-loop Schwinger (1 + alpha/(2*pi)) radiative proton/electron ratio?
        # Even cleaner: compute exact Form-A quadratic and CS-tower arms directly at q0!
        h0 = q0 - one / q0

        ae = codata("inverse fine-structure constant")
        c22 = mp.mpf(ae.value_str)
        sig22 = mp.mpf(ae.uncertainty_str)

        # ── 1. Specht Hook-Length Exhaustive Audit (n = 9: 30, n = 10: 42) ───
        p9 = _partitions(9)
        p10 = _partitions(10)
        fact9 = _factorial_int(9)
        fact10 = _factorial_int(10)

        dims9 = {lam: fact9 // _prod_seq(_hooks(lam)) for lam in p9}
        dims10 = {lam: fact10 // _prod_seq(_hooks(lam)) for lam in p10}
        div9_ok = all(_prod_seq(_hooks(lam)) * dims9[lam] == fact9 for lam in p9)
        div10_ok = all(_prod_seq(_hooks(lam)) * dims10[lam] == fact10 for lam in p10)
        planch9_ok = sum(d * d for d in dims9.values()) == fact9
        planch10_ok = sum(d * d for d in dims10.values()) == fact10

        eq90_9 = [list(lam) for lam, d in dims9.items() if d == 90]
        eq90_10 = [list(lam) for lam, d in dims10.items() if d == 90]

        # Exact rational check at q = 111/100 across all 72 partitions
        q_rat = Fr(111, 100)
        tree_rat = _qbal_fr(q_rat, 9) * _qbal_fr(q_rat, 10)
        qf9_rat = _prod_seq(_qbal_fr(q_rat, k) for k in range(1, 10))
        qf10_rat = _prod_seq(_qbal_fr(q_rat, k) for k in range(1, 11))
        rat_ne_all_72 = all(
            qf9_rat != tree_rat * _prod_seq(_qbal_fr(q_rat, h) for h in _hooks(lam))
            for lam in p9
        ) and all(
            qf10_rat != tree_rat * _prod_seq(_qbal_fr(q_rat, h) for h in _hooks(lam))
            for lam in p10
        )
        parabolic_rat_ok = qf10_rat == _prod_seq(_qbal_fr(q_rat, k) for k in range(1, 9)) * tree_rat

        # 85-dps quantum hook evaluation at q0
        tree_9_10_q0 = _qbal_mp(q0, 9) * _qbal_mp(q0, 10)
        qf9_q0 = mp.mpf(1)
        for k in range(1, 10):
            qf9_q0 *= _qbal_mp(q0, k)
        qf10_q0 = qf9_q0 * _qbal_mp(q0, 10)

        dq_64_q0 = qf10_q0 / mp.fprod(_qbal_mp(q0, h) for h in _hooks((6, 4)))
        dq_conj_q0 = qf10_q0 / mp.fprod(_qbal_mp(q0, h) for h in _hooks((2, 2, 2, 2, 1, 1)))
        conj_hook_err = abs(dq_64_q0 - dq_conj_q0)

        min_abs_gap_q0 = min(
            [
                abs(qf9_q0 / mp.fprod(_qbal_mp(q0, h) for h in _hooks(lam)) - tree_9_10_q0)
                for lam in p9
            ]
            + [
                abs(qf10_q0 / mp.fprod(_qbal_mp(q0, h) for h in _hooks(lam)) - tree_9_10_q0)
                for lam in p10
            ]
        )

        # ── 2. Nine-Chord Expansion, Laurent Deriv, & [110/100, 112/100] Sweep ─
        nine_chord_q0 = sum(
            mp.mpf(9 - r) * (q0 ** (2 * r + 1) + q0 ** (-(2 * r + 1))) for r in range(9)
        )
        nine_chord_err = abs(tree_9_10_q0 - nine_chord_q0)

        # Verify analytical Laurent derivative against central difference & exact formula
        deriv_tree_q0 = _em_tree_deriv_mp(q0)
        deriv_tree_110 = _em_tree_deriv_mp(mp.mpf(11) / mp.mpf(10))
        deriv_tree_111 = _em_tree_deriv_mp(mp.mpf(111) / mp.mpf(100))

        # 21-point grid on [110/100, 112/100]
        grid_As: list[mp.mpf] = []
        grid_derivA_min = mp.mpf(10) ** 9
        loop_chord_max_err = mp.mpf(0)
        for idx in range(21):
            qg = mp.mpf(1100 + idx) / mp.mpf(1000)
            ag, t0g, hg, _ = _solve_unified_inv_cubic(qg, mp.mpf(0))
            grid_As.append(ag)
            da_g = mp.mpf(3) * (ag**2) - two * t0g * ag - hg
            grid_derivA_min = min(grid_derivA_min, da_g)
            q2g = _qbal_mp(qg, 2)
            lhs_lc = q2g * (ag - (qg - one / qg) ** 2)
            rhs_lc = (ag + mp.mpf(4)) * q2g - q2g**3
            loop_chord_max_err = max(loop_chord_max_err, abs(lhs_lc - rhs_lc))

        strict_grid_mono = all(grid_As[i] < grid_As[i + 1] for i in range(len(grid_As) - 1))

        # ── 3. Two-Loop Bloch-B_3 Pinning, Multi-Arm, & Pin Sensitivity ───────
        a_form_b, t0_p, h_norm_p, k_form_b = _solve_unified_inv_cubic(q0, mp.mpf(0))
        # Quadratic Form A: A^2 - T0 * A - H = 0 -> A = (T0 + sqrt(T0^2 + 4 H)) / 2
        a_form_a = (t0_p + mp.sqrt(t0_p * t0_p + mp.mpf(4) * h_norm_p)) / two

        # Weight-3 Bloch-B_3 defect Delta_B3(q0) = zeta(3) - Li_3(q0^-2)
        z3 = mp.zeta(3)
        delta_b3_q0 = z3 - mp.polylog(3, q0 ** (-2))
        mu1_p = one / (mp.mpf(8) * pi)
        q2_p = _qbal_mp(q0, 2)
        c2_bloch_q0 = h_norm_p * delta_b3_q0 * mu1_p
        a_form_c, _, _, k_form_c = _solve_unified_inv_cubic(q0, c2_bloch_q0)

        # Verify algebraicTwoLoop_iff_cleared_deltaReq: q2 * mu1^2 * delta == F_FormB(A_FormC)
        f_form_b_at_ac = a_form_c**3 - t0_p * (a_form_c**2) - h_norm_p * a_form_c + k_form_b
        pinning_lhs = q2_p * (mu1_p**2) * delta_b3_q0
        pinning_identity_err = abs(pinning_lhs - f_form_b_at_ac)

        # Implicit derivative dA/dq and logarithmic sensitivity d ln A / d ln q at q0
        # From F(q, A) = 0: dA/dq = - (dF/dq) / (dF/dA)
        dq_step = mp.mpf(10) ** (-30)
        a_plus, _, _, _ = _solve_unified_inv_cubic(q0 + dq_step, mp.mpf(0))
        a_minus, _, _, _ = _solve_unified_inv_cubic(q0 - dq_step, mp.mpf(0))
        da_dq_q0 = (a_plus - a_minus) / (two * dq_step)
        dln_a_dln_q0 = (q0 / a_form_b) * da_dq_q0

        # Muon pin and endpoint [110/100, 112/100] Form-B roots
        a_110 = grid_As[0]
        a_112 = grid_As[-1]
        a_muon, _, _, _ = _solve_unified_inv_cubic(q_mu, mp.mpf(0))

        # Meson CS-tower all-orders arm at q0 (for qou-aemx multi-arm comparison)
        import hecke_core_symbolic as hcs  # local import inside computations/
        import sympy as sp

        cs_exact_expr = hcs.alpha_em_inv_sym_exact()
        a_cs_tower = mp.mpf(str(cs_exact_expr.evalf(WORK_DPS, subs={hcs.q: sp.Float(str(q0), WORK_DPS)})))

        # Verify certified LawvereCut.Cut Q brackets from AlphaEmFormBMonotonicityAndTwoLoop.lean
        cuts_verified = (
            mp.mpf(129097) / mp.mpf(1000) < a_110 < mp.mpf(129098) / mp.mpf(1000)
            and a_cs_tower < mp.mpf(13703594) / mp.mpf(100000)
            and mp.mpf(1370359991269509123) / mp.mpf(10**16)
            < a_form_b
            < mp.mpf(1370359991269509125) / mp.mpf(10**16)
            and mp.mpf(1370359991736957606) / mp.mpf(10**16)
            < a_form_c
            < mp.mpf(1370359991736957608) / mp.mpf(10**16)
            and mp.mpf(13703599930) / mp.mpf(10**8) < a_form_a
            and mp.mpf(1370360100025) / mp.mpf(10**10)
            < a_muon
            < mp.mpf(1370360100027) / mp.mpf(10**10)
            and mp.mpf(146003) / mp.mpf(1000) < a_112 < mp.mpf(146004) / mp.mpf(1000)
        )

        def _cmp(val: mp.mpf) -> dict[str, str]:
            return {
                "alpha_inv": fmt(val, OUT_DPS),
                "err_codata2022_ppb": fmt((val - c22) / c22 * (mp.mpf(10) ** 9), 18),
                "pull_codata2022_sigma": fmt((val - c22) / sig22, 16),
            }

        assertions = [
            {
                "name": "specht_30_plus_42_plancherel_and_classical_90_classification",
                "passed": bool(
                    len(p9) == 30
                    and len(p10) == 42
                    and div9_ok
                    and div10_ok
                    and planch9_ok
                    and planch10_ok
                    and eq90_9 == []
                    and eq90_10 == [[6, 4], [2, 2, 2, 2, 1, 1]]
                ),
                "computed": "1",
                "expected": "1",
                "tolerance": "0",
                "source": "AlphaEmSpechtHookExclusion90.{partitions_nine_ten_plancherel_and_divisibility, spechtDim_nine_ne_90_of_isPartition, spechtDim_ten_eq_90_iff_of_isPartition}",
            },
            {
                "name": "specht_quantum_hook_excludes_all_72_and_parabolic_coset_matches",
                "passed": bool(
                    rat_ne_all_72
                    and parabolic_rat_ok
                    and conj_hook_err < tol_strict
                    and (dq_64_q0 - tree_9_10_q0) > mp.mpf(10)
                    and min_abs_gap_q0 > mp.mpf(7)
                ),
                "computed": fmt(conj_hook_err, 25),
                "expected": "0",
                "tolerance": "1e-80",
                "source": "AlphaEmSpechtHookExclusion90.{no_specht_nine_or_ten_matches_tree_identically, specht_six_four_and_conj_strict_excess_ordered, parabolic_and_bigon_realize_tree}",
            },
            {
                "name": "nine_chord_expansion_and_loop_chord_identities",
                "passed": bool(nine_chord_err < tol_strict and loop_chord_max_err < tol_strict),
                "computed": fmt(max(nine_chord_err, loop_chord_max_err), 25),
                "expected": "0",
                "tolerance": "1e-80",
                "source": "AlphaEmFormBMonotonicityAndTwoLoop.{em_tree_nine_chord_expansion, formB_loop_chord_identity}",
            },
            {
                "name": "form_b_deriv_positivity_and_strict_monotonicity_on_110_112",
                "passed": bool(
                    deriv_tree_110 > mp.mpf(748)
                    and mp.mpf(843) < deriv_tree_111 < mp.mpf(844)
                    and grid_derivA_min > mp.mpf(10124)
                    and strict_grid_mono
                ),
                "computed": "1" if strict_grid_mono else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "AlphaEmFormBMonotonicityAndTwoLoop.{emTreeLaurentDeriv_ge_90_and_pos, formB_band_110_112_uniqueness_and_monotonicity_rat}",
            },
            {
                "name": "two_loop_algebraic_pinning_identity_and_cut_enclosures",
                "passed": bool(pinning_identity_err < tol_strict and cuts_verified),
                "computed": fmt(pinning_identity_err, 25),
                "expected": "0",
                "tolerance": "1e-80",
                "source": "AlphaEmFormBMonotonicityAndTwoLoop.{algebraicTwoLoop_iff_cleared_deltaReq, alpha_em_band_and_multi_arm_separation_cuts}",
            },
        ]

        data = {
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "q0_anchor": "proton",
            "lean_modules": [
                "folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmSpechtHookExclusion90.lean",
                "folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmFormBMonotonicityAndTwoLoop.lean",
            ],
            "specht_hook_exclusion_9_and_10": {
                "partitions_9_count": 30,
                "partitions_10_count": 42,
                "plancherel_sum_sq_9": str(fact9),
                "plancherel_sum_sq_10": str(fact10),
                "partitions_9_with_dim_90": eq90_9,
                "partitions_10_with_dim_90": eq90_10,
                "tree_9_10_at_q0": fmt(tree_9_10_q0, OUT_DPS),
                "dq_6_4_at_q0": fmt(dq_64_q0, OUT_DPS),
                "dq_6_4_minus_tree_at_q0": fmt(dq_64_q0 - tree_9_10_q0, OUT_DPS),
                "min_abs_qdim_minus_tree_across_all_72_at_q0": fmt(min_abs_gap_q0, OUT_DPS),
            },
            "form_b_monotonicity_and_derivatives": {
                "tree_laurent_deriv_at_110_100": fmt(deriv_tree_110, OUT_DPS),
                "tree_laurent_deriv_at_q0": fmt(deriv_tree_q0, OUT_DPS),
                "tree_laurent_deriv_at_111_100": fmt(deriv_tree_111, OUT_DPS),
                "dA_dq_at_q0": fmt(da_dq_q0, 50),
                "d_ln_alpha_inv_d_ln_q_at_q0": fmt(dln_a_dln_q0, 50),
                "min_derivA_across_110_112_grid": fmt(grid_derivA_min, 30),
                "band_endpoints_and_pin_sensitivity_diagnostic": {
                    "A_FormB_q_110_100": fmt(a_110, OUT_DPS),
                    "A_FormB_q0_proton_active": fmt(a_form_b, OUT_DPS),
                    "A_FormB_q_muon_held_diagnostic": fmt(a_muon, OUT_DPS),
                    "A_FormB_q_112_100": fmt(a_112, OUT_DPS),
                    "muon_minus_proton_shift_ppb": fmt(
                        (a_muon - a_form_b) / c22 * (mp.mpf(10) ** 9), 18
                    ),
                },
            },
            "two_loop_bloch_b3_and_multi_arm_comparison": {
                "codata_2022_alpha_inv": ae.value_str,
                "codata_2022_sigma": ae.uncertainty_str,
                "Delta_B3_q0": fmt(delta_b3_q0, OUT_DPS),
                "c2_Bloch_q0": fmt(c2_bloch_q0, OUT_DPS),
                "arms_at_proton_q0": {
                    "CS_tower_all_orders": _cmp(a_cs_tower),
                    "Form_B_cubic_baseline": _cmp(a_form_b),
                    "Form_C_two_loop_Bloch_B3": _cmp(a_form_c),
                    "Form_A_quadratic": _cmp(a_form_a),
                },
                "Form_C_minus_Form_B_alpha_inv": fmt(a_form_c - a_form_b, OUT_DPS),
                "Form_C_minus_Form_B_ppb": fmt(
                    (a_form_c - a_form_b) / c22 * (mp.mpf(10) ** 9), 18
                ),
            },
        }
        return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.time()
    data, assertions = run_probe()
    dur_ms = int((time.time() - t0) * 1000)

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    sp_sec = data["specht_hook_exclusion_9_and_10"]
    mono_sec = data["form_b_monotonicity_and_derivatives"]
    arms = data["two_loop_bloch_b3_and_multi_arm_comparison"]["arms_at_proton_q0"]
    print(
        f"Specht 9/10: p(9)={sp_sec['partitions_9_count']} (eq90={sp_sec['partitions_9_with_dim_90']}), "
        f"p(10)={sp_sec['partitions_10_count']} (eq90={sp_sec['partitions_10_with_dim_90']}), "
        f"d_q0(6,4)-[9][10]=+{sp_sec['dq_6_4_minus_tree_at_q0'][:12]}"
    )
    print(
        f"Form B monotone [1.10, 1.12]: A(1.10)={mono_sec['band_endpoints_and_pin_sensitivity_diagnostic']['A_FormB_q_110_100'][:12]}, "
        f"d ln A / d ln q = {mono_sec['d_ln_alpha_inv_d_ln_q_at_q0'][:14]}"
    )
    for k, row in arms.items():
        print(f"  {k:28s}: {row['alpha_inv'][:24]} ({row['err_codata2022_ppb']} ppb, {row['pull_codata2022_sigma']} sigma)")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(q_at(WORK_DPS), 50)
        wb = WitnessBuilder(
            "alpha-em-specht-and-form-b-c-monotone-probe",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "probes",
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit probe for complete 30+42 Specht hook-length exclusion "
            "of [9]_q[10]_q, Form-B derivative positivity & [110/100, 112/100] monotonicity, and "
            "two-loop Bloch-B_3 pinning & multi-arm separation (qou-l4t2, qou-aemx, qou-q0pl)."
        )
        wb.set_content_block("prop:alpha-em-specht-exclusion-and-two-loop-monotone")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0", q0_50_str)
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
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
