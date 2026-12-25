#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of N-Table Tier 2B — Root N68 q != 1 Drinfeld-Jimbo rank-2 braiding naturality Schur simplicity (End(V_0) = R * id) + classical q = 1 five-axiom independence witness, and N20 Euler divided-power positivity, monotonicity, and q-derivative / mass-tower slot series agreement (qou-sdp4).
"""85-dps proton-pinned zero-fit verification probe for Owner-Approved N-Table Tier 2B
(Root `N68` Drinfeld-Jimbo Braiding-Naturality Schur Simplicity + Classical `q = 1`
Five-Axiom Independence Witness & `N20` Divided-Power Euler Positivity `qou-sdp4`,
tracking `#15355`).

Companion ring-first Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` unproved goals, `0` custom axioms, `0` coordinate-array matrix or linear-algebra module imports,
`0` classical choice tactics, `0` division-ring hypotheses, `0` empirical literals):
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/BraidingNaturalitySimplicityN68AndEulerPositivityN20.lean`

Audit report:
  - `docs/audits/2026-12-17-ntable-tier2-n68-braiding-n20-euler.md`

Strict precision & anti-fit invariants (only `(Cal_e, Cal_q, Cal_pi)` exist in the framework):
  - Working precision: `WORK_DPS = 95` (`>= 85` dps) via `set_compute_dps(WORK_DPS)`, serialized at
    `OUT_DPS = 85`.
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that `q(x) > 1` varies locally across cosmic patches while `q_0` enters solely as our local
    ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`.
  - Zero `float64` entry points (`0` `float(...)`, `0` `math.*`, runs cleanly under
    `QOU_WITNESS_STRICT_FLOAT64=1`).
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _mat_max_abs(a: mp.matrix) -> mp.mpf:
    best = mp.mpf(0)
    for r in range(a.rows):
        for c in range(a.cols):
            v = abs(a[r, c])
            if v > best:
                best = v
    return best


def _kron(a: mp.matrix, b: mp.matrix) -> mp.matrix:
    out = mp.matrix(a.rows * b.rows, a.cols * b.cols)
    for r1 in range(a.rows):
        for c1 in range(a.cols):
            for r2 in range(b.rows):
                for c2 in range(b.cols):
                    out[r1 * b.rows + r2, c1 * b.cols + c2] = a[r1, c1] * b[r2, c2]
    return out


def _dj_braiding_mat4(q: mp.mpf, qi: mp.mpf) -> mp.matrix:
    z = mp.mpf(0)
    o = mp.mpf(1)
    # Basis: e00 = e+ otimes e+, e01 = e+ otimes e-, e10 = e- otimes e+, e11 = e- otimes e-
    # c_q(e00) = q e00, c_q(e01) = e10, c_q(e10) = e01 + (q - qi) e10, c_q(e11) = q e11
    return mp.matrix(
        [
            [q, z, z, z],
            [z, z, o, z],
            [z, o, q - qi, z],
            [z, z, z, q],
        ]
    )


def _vol_row(q: mp.mpf) -> mp.matrix:
    return mp.matrix([[mp.mpf(0), q, mp.mpf(-1), mp.mpf(0)]])


def _jackson_qint(q: mp.mpf, k: int) -> mp.mpf:
    acc = mp.mpf(0)
    one = mp.mpf(1)
    for _ in range(k):
        acc = one + q * acc
    return acc


def _jackson_qfact(q: mp.mpf, n: int) -> mp.mpf:
    acc = mp.mpf(1)
    for k in range(1, n + 1):
        acc = acc * _jackson_qint(q, k)
    return acc


def _cleared_euler_qexp(q: mp.mpf, x: mp.mpf, n: int) -> mp.mpf:
    acc = mp.mpf(1)
    for k in range(1, n + 1):
        acc = _jackson_qint(q, k) * acc + (x**k)
    return acc


def _slot_poch_prod(p: mp.mpf, n: int) -> mp.mpf:
    acc = mp.mpf(1)
    one = mp.mpf(1)
    for k in range(1, n + 1):
        acc = acc * (one - (p ** (2 * k)))
    return acc


def _cleared_slot_euler(p: mp.mpf, x: mp.mpf, n: int) -> mp.mpf:
    acc = mp.mpf(1)
    one = mp.mpf(1)
    for k in range(1, n + 1):
        acc = (one - (p ** (2 * k))) * acc + (x**k) * (p ** (k * k))
    return acc


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)

    q0 = q_at(WORK_DPS)
    p0 = one / q0
    h0 = q0 - p0
    eye2 = mp.eye(2)
    eye4 = mp.eye(4)

    # -----------------------------------------------------------------------
    # Part 1: Root N68 — q != 1 Drinfeld-Jimbo braiding naturality & Schur simplicity
    # -----------------------------------------------------------------------
    cq = _dj_braiding_mat4(q0, p0)
    cq_inv = cq - h0 * eye4
    hecke_err = _mat_max_abs((cq - q0 * eye4) * (cq + p0 * eye4))
    inv_err = max(_mat_max_abs(cq * cq_inv - eye4), _mat_max_abs(cq_inv * cq - eye4))
    vol_q = _vol_row(q0)
    vol_eigen_err = _mat_max_abs(vol_q * cq - (-p0) * vol_q)

    cq12 = _kron(cq, eye2)
    cq23 = _kron(eye2, cq)
    yb_err = _mat_max_abs(cq12 * cq23 * cq12 - cq23 * cq12 * cq23)

    # Test general symbolic sample M = [[a, b], [c, d]] against Lean 16-entry formula
    a_val = mp.mpf(7) / mp.mpf(5)
    b_val = mp.mpf(-3) / mp.mpf(11)
    c_val = mp.mpf(9) / mp.mpf(13)
    d_val = mp.mpf(-2) / mp.mpf(7)
    m_test = mp.matrix([[a_val, b_val], [c_val, d_val]])
    nat_diff = cq * _kron(m_test, eye2) - _kron(eye2, m_test) * cq
    expected_cols = mp.matrix(
        [
            [zero, zero, (q0 - one) * b_val, zero],
            [-(q0 - one) * c_val, zero, zero, zero],
            [h0 * c_val, zero, -h0 * (a_val - d_val), -(q0 - one) * b_val],
            [zero, (q0 - one) * c_val, -h0 * c_val, zero],
        ]
    )
    nat_formula_err = _mat_max_abs(nat_diff - expected_cols)

    # Scalar M = r * I_2 commutes identically; non-scalar basis directions have strictly positive residual
    m_scalar = (mp.mpf(17) / mp.mpf(19)) * eye2
    scalar_nat_err = max(
        _mat_max_abs(cq * _kron(m_scalar, eye2) - _kron(eye2, m_scalar) * cq),
        _mat_max_abs(_kron(m_scalar, eye2) * cq - cq * _kron(eye2, m_scalar)),
    )

    nonscalar_min_defect = mp.mpf("1e99")
    for q_patch in (mp.mpf(41) / mp.mpf(37), q0, mp.mpf(111) / mp.mpf(100)):
        c_patch = _dj_braiding_mat4(q_patch, one / q_patch)
        for m_ns in (
            mp.matrix([[zero, one], [zero, zero]]),
            mp.matrix([[zero, zero], [one, zero]]),
            mp.matrix([[one, zero], [zero, mp.mpf(-1)]]),
        ):
            defect = _mat_max_abs(c_patch * _kron(m_ns, eye2) - _kron(eye2, m_ns) * c_patch)
            if defect < nonscalar_min_defect:
                nonscalar_min_defect = defect

    # -----------------------------------------------------------------------
    # Part 2: Classical q = 1 sharpness & 5-axiom independence witness
    # -----------------------------------------------------------------------
    c1 = _dj_braiding_mat4(one, one)
    vol1 = _vol_row(one)
    m_unip = mp.matrix([[one, one], [zero, one]])
    m_c3 = mp.matrix([[zero, mp.mpf(-1)], [one, mp.mpf(-1)]])
    m_proj = mp.matrix([[one, zero], [zero, zero]])

    c1_involution_err = _mat_max_abs(c1 * c1 - eye4)
    c1_nat_max_err = max(
        _mat_max_abs(c1 * _kron(m_test, eye2) - _kron(eye2, m_test) * c1),
        _mat_max_abs(c1 * _kron(m_unip, eye2) - _kron(eye2, m_unip) * c1),
        _mat_max_abs(c1 * _kron(m_c3, eye2) - _kron(eye2, m_c3) * c1),
        _mat_max_abs(c1 * _kron(m_proj, eye2) - _kron(eye2, m_proj) * c1),
    )
    c3_order3_err = _mat_max_abs(m_c3 * m_c3 * m_c3 - eye2)
    vol1_inv_err = max(
        _mat_max_abs(vol1 * c1 + vol1),
        _mat_max_abs(vol1 * _kron(m_unip, m_unip) - vol1),
        _mat_max_abs(vol1 * _kron(m_c3, m_c3) - vol1),
    )

    # -----------------------------------------------------------------------
    # Part 3: N20 Euler divided-power positivity, monotonicity, & q-derivative (qou-sdp4)
    # -----------------------------------------------------------------------
    max_qderiv_err = zero
    qexp_monotone_ok = True
    x_samples = (mp.mpf(1) / mp.mpf(3), one, mp.mpf(2))
    for x_val in x_samples:
        prev_e = one
        for n_idx in range(0, 30):
            lhs_qd = _cleared_euler_qexp(q0, q0 * x_val, n_idx + 1) - _cleared_euler_qexp(
                q0, x_val, n_idx + 1
            )
            rhs_qd = (
                (q0 - one)
                * x_val
                * _jackson_qint(q0, n_idx + 1)
                * _cleared_euler_qexp(q0, x_val, n_idx)
            )
            err = abs(lhs_qd - rhs_qd) / max(one, abs(rhs_qd))
            if err > max_qderiv_err:
                max_qderiv_err = err
            cur_e = _cleared_euler_qexp(q0, x_val, n_idx + 1) / _jackson_qfact(q0, n_idx + 1)
            if not (cur_e > prev_e and cur_e > one):
                qexp_monotone_ok = False
            prev_e = cur_e

    max_slot_qdiff_err = zero
    slot_monotone_ok = True
    for x_val in x_samples:
        prev_xi = one
        for n_idx in range(0, 35):
            lhs_sd = _cleared_slot_euler(p0, x_val, n_idx + 1) - _cleared_slot_euler(
                p0, (p0**2) * x_val, n_idx + 1
            )
            rhs_sd = (
                p0
                * x_val
                * (one - (p0 ** (2 * (n_idx + 1))))
                * _cleared_slot_euler(p0, (p0**2) * x_val, n_idx)
            )
            err = abs(lhs_sd - rhs_sd) / max(one, abs(rhs_sd))
            if err > max_slot_qdiff_err:
                max_slot_qdiff_err = err
            cur_xi = _cleared_slot_euler(p0, x_val, n_idx + 1) / _slot_poch_prod(p0, n_idx + 1)
            if not (cur_xi > prev_xi and cur_xi > one):
                slot_monotone_ok = False
            prev_xi = cur_xi

    # Cross-check qou-sdp4 slot divided-power f(x) = h_0 ln Xi_N(x) against exclusion log-product
    # across x = 1 > 1 / q_0 (where naive sum x^k / (k [k]_q) diverges!)
    n_slot = 50
    xi_at_1 = _cleared_slot_euler(p0, one, n_slot) / _slot_poch_prod(p0, n_slot)
    f_divided_power_at_1 = h0 * mp.log(xi_at_1)
    log_prod_acc = zero
    for m_idx in range(0, 1300):
        term = mp.log1p(p0 ** (2 * m_idx + 1))
        log_prod_acc += term
        if abs(term) < mp.mpf("1e-98"):
            break
    f_product_at_1 = h0 * log_prod_acc
    slot_f_at_1_agreement_err = abs(f_divided_power_at_1 - f_product_at_1)

    tol = mp.mpf("1e-88")
    assertions: list[dict[str, Any]] = [
        {
            "name": "dj_braiding_hecke_volume_and_yang_baxter_exact",
            "computed": fmt(max(hecke_err, inv_err, vol_eigen_err, yb_err), OUT_DPS),
            "expected": "0",
            "tolerance": "1e-88",
            "passed": bool(max(hecke_err, inv_err, vol_eigen_err, yb_err) <= tol),
            "source": "QOU.StandardModel.dj_braiding_hecke_volume_and_yang_baxter",
        },
        {
            "name": "dj_braiding_16_entry_naturality_and_schur_simplicity_exact",
            "computed": fmt(max(nat_formula_err, scalar_nat_err), OUT_DPS),
            "expected": "0",
            "tolerance": "1e-88",
            "passed": bool(
                max(nat_formula_err, scalar_nat_err) <= tol
                and nonscalar_min_defect > mp.mpf("0.1")
            ),
            "source": "QOU.StandardModel.n68_schur_simplicity_from_chiral_braiding_naturality",
        },
        {
            "name": "classical_q1_flip_all_end2_and_five_axiom_independence_exact",
            "computed": fmt(
                max(c1_involution_err, c1_nat_max_err, c3_order3_err, vol1_inv_err), OUT_DPS
            ),
            "expected": "0",
            "tolerance": "1e-88",
            "passed": bool(
                max(c1_involution_err, c1_nat_max_err, c3_order3_err, vol1_inv_err) <= tol
            ),
            "source": "QOU.StandardModel.n68_classical_five_axiom_independence_witness",
        },
        {
            "name": "n20_jackson_euler_divided_power_qderiv_and_positivity_exact",
            "computed": fmt(max_qderiv_err, OUT_DPS),
            "expected": "0",
            "tolerance": "1e-88",
            "passed": bool(max_qderiv_err <= tol and qexp_monotone_ok),
            "source": "QOU.StandardModel.n20_euler_divided_power_qderiv_and_positivity",
        },
        {
            "name": "n20_slot_euler_qdiff_and_beyond_disc_x1_agreement_exact",
            "computed": fmt(max(max_slot_qdiff_err, slot_f_at_1_agreement_err), OUT_DPS),
            "expected": "0",
            "tolerance": "1e-88",
            "passed": bool(
                max(max_slot_qdiff_err, slot_f_at_1_agreement_err) <= tol and slot_monotone_ok
            ),
            "source": "QOU.StandardModel.n20_slot_euler_divided_power_positivity",
        },
    ]

    e10_at_1 = _cleared_euler_qexp(q0, one, 10) / _jackson_qfact(q0, 10)
    data: dict[str, Any] = {
        "substrate_benchmark_q0": {
            "q0_anchor": "proton",
            "patch_note": (
                "q(x) > 1 varies locally across cosmic patches; q_0 enters solely as our local "
                "ambient patch benchmark."
            ),
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "p0_inv_85dps": fmt(p0, OUT_DPS),
            "h0_chiral_step_85dps": fmt(h0, OUT_DPS),
        },
        "part1_n68_braiding_naturality_simplicity": {
            "selected": "none",
            "hecke_inv_vol_yb_max_residual_85dps": fmt(
                max(hecke_err, inv_err, vol_eigen_err, yb_err), OUT_DPS
            ),
            "naturality_16_entry_formula_residual_85dps": fmt(nat_formula_err, OUT_DPS),
            "scalar_endomorphism_residual_85dps": fmt(scalar_nat_err, OUT_DPS),
            "min_nonscalar_basis_defect_across_patches_85dps": fmt(
                nonscalar_min_defect, OUT_DPS
            ),
            "braided_endomorphism_kernel_dim_for_q_gt_1": 1,
        },
        "part2_n68_classical_q1_independence": {
            "selected": "none",
            "classical_q1_braided_endomorphism_kernel_dim": 4,
            "c1_all_end2_naturality_max_residual_85dps": fmt(c1_nat_max_err, OUT_DPS),
            "c3_gauge_order3_and_volume_invariance_residual_85dps": fmt(
                max(c3_order3_err, vol1_inv_err), OUT_DPS
            ),
        },
        "part3_n20_euler_divided_powers_qou_sdp4": {
            "selected": "none",
            "jackson_euler_E10_at_x1_85dps": fmt(e10_at_1, OUT_DPS),
            "jackson_cleared_qderiv_max_residual_85dps": fmt(max_qderiv_err, OUT_DPS),
            "slot_euler_Xi48_at_x1_85dps": fmt(xi_at_1, OUT_DPS),
            "slot_f_divided_power_at_x1_85dps": fmt(f_divided_power_at_1, OUT_DPS),
            "slot_f_log_product_at_x1_85dps": fmt(f_product_at_1, OUT_DPS),
            "slot_f_at_x1_agreement_residual_85dps": fmt(slot_f_at_1_agreement_err, OUT_DPS),
            "slot_cleared_qdiff_max_residual_85dps": fmt(max_slot_qdiff_err, OUT_DPS),
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    args = parser.parse_args()

    out_dir = _ROOT / "computations" / "standard_model"
    out_dir.mkdir(parents=True, exist_ok=True)
    wb = WitnessBuilder(
        "ntable-tier2-n68-braiding-n20-euler",
        engine="mpmath",
        output_dir=out_dir,
    )

    data, assertions = run_probe()
    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:32]} expected={a['expected'][:32]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for N-Table Tier 2B: "
            "Root N68 q != 1 Drinfeld-Jimbo rank-2 braiding naturality Schur simplicity "
            "(End(V_0) = R * id) + classical q = 1 five-axiom independence witness, and "
            "N20 Euler divided-power positivity, monotonicity, q-derivative step, and "
            "beyond-disc x = 1 mass-tower slot series agreement (qou-sdp4)."
        )
        wb.set_audit_only("docs/audits/2026-12-17-ntable-tier2-n68-braiding-n20-euler.md")
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["substrate_benchmark_q0"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("fitted_parameters", 0)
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
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "role": "experimental_comparison_target_only",
                "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
                "benchmarks": {
                    "m_p_over_m_e": {
                        "value": "1836.152673426",
                        "uncertainty": "0.000000032",
                        "citation": "CODATA 2022 / PDG 2024",
                    },
                    "alpha_em_inv_0": {
                        "value": "137.035999177",
                        "uncertainty": "0.000000021",
                        "citation": "CODATA 2022 (NIST)",
                    },
                },
            },
        )
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
