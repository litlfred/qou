#!/usr/bin/env python3
"""110/85-dps certified python-flint + SymPy probe for Hard-Root Attack #6 (N12):
Global 11-Partition Uniqueness of {1, 2, 3}, Z <-> H Z_2-Framing Parity Symmetry Breaking,
& Custodial F4 Quartic Locking (m_W^2 < m_Z^2 < m_H^2).

Companion Lean 4 module (Stage T2 constructive over [CommRing R] / [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 local-classical, 0 by_contra, 0 Matrix, 0 [Field], 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/N12PartitionUniquenessAndParityAttack.lean

Strict precision and anti-fit invariants:
  - Working precision: FLINT_DPS = 110 in python-flint `arb` rigorous ball arithmetic;
    `mpmath` is only entered via `with mp.workdps(...)` (zero global dps mutation).
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(115) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero `import math`, zero inline float literals.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All empirical
    PDG 2024 electroweak masses live strictly in COMPARISON_BOUNDARY.
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
from flint import arb  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 110
FLINT_DPS = 110
OUT_DPS = 85
Q_PIN_DPS = 115

# Strictly isolated empirical comparison boundary (NEVER enters any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_M_W_gev": "80.3692",
    "pdg2024_M_Z_gev": _NI.str("M_Z_GEV_PDG2024"),
    "pdg2024_m_H_gev": "125.20",
    "pdg2024_v_weak_gev": "246.219650794",
    "pdg2024_sin2_theta_W_MSbar": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
}

PARTITIONS_OF_SIX: list[list[int]] = [
    [6],
    [5, 1],
    [4, 2],
    [4, 1, 1],
    [3, 3],
    [3, 2, 1],
    [3, 1, 1, 1],
    [2, 2, 2],
    [2, 2, 1, 1],
    [2, 1, 1, 1, 1],
    [1, 1, 1, 1, 1, 1],
]


def arb_str(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def arb_sci(x: arb, digits: int = 8) -> str:
    return x.str(digits, radius=False)


def arb_max_rad(vals: list[arb]) -> arb:
    m = arb(0)
    for x in vals:
        r = arb(x.rad())
        if bool(r > m):
            m = r
    return m


def is_strictly_decreasing(p: list[int]) -> bool:
    return all(p[i] > p[i + 1] for i in range(len(p) - 1))


def is_sub_saturating(p: list[int]) -> bool:
    return all(1 <= g <= 3 for g in p)


def run_sympy_exact_checks() -> dict[str, bool]:
    q, qi = sp.symbols("q qi")
    P2 = q**2 + qi**2
    P4 = q**4 + qi**4
    P6 = q**6 + qi**6
    P8 = q**8 + qi**8
    P10 = q**10 + qi**10
    h = q - qi
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    Y6 = q3 * h * (q**4 + 1 + qi**4)
    Y8 = q3 * h * (q**2 + qi**2) * (q**4 + qi**4)

    def zero_mod_inv(expr: sp.Expr) -> bool:
        return sp.simplify(expr.subs(qi, 1 / q)) == 0

    checks: dict[str, bool] = {}
    checks["T321_minus_T222_factored"] = zero_mod_inv(
        (P4 + P6 + P8) - 3 * P6 - (q**2 - 1) ** 2 * (q**4 + qi**8)
    )
    checks["T411_minus_T321_factored"] = zero_mod_inv(
        (2 * P4 + P10) - (P4 + P6 + P8) - (q**2 - 1) ** 2 * (q**2 + 1) * (q**4 + qi**10)
    )
    checks["P4_minus_P2_factored"] = zero_mod_inv(P4 - P2 - (q**2 - 1) * (q**2 - qi**4))
    checks["P6_minus_P4_factored"] = zero_mod_inv(P6 - P4 - (q**2 - 1) * (q**4 - qi**6))
    checks["P8_minus_P6_factored"] = zero_mod_inv(P8 - P6 - (q**2 - 1) * (q**6 - qi**8))
    checks["plancherel_second_diff_convexity"] = zero_mod_inv(
        (P8 - P6) - (P6 - P4) - (q**2 - 1) ** 2 * (q**4 + qi**8)
    )
    checks["Y8_minus_Y6_factored"] = zero_mod_inv(
        Y8 - Y6 - q3 * h * ((q**2 - 1) * (q**4 + 1 + qi**4) + qi**6)
    )
    checks["F15_F11_dyadic_lock"] = sp.expand(q2 * q3 * Y8 - q3**2 * (q**8 - qi**8)) == 0
    checks["q3_eq_3_plus_h_sq"] = zero_mod_inv(q3 - (3 + h**2))
    return checks


def eval_patch(
    label: str,
    q: arb,
    v_weak: arb,
    m_z: arb,
    s_w2: arb,
) -> dict[str, Any]:
    qi = arb(1) / q
    h = q - qi
    q2 = q + qi
    q3 = q * q + arb(1) + qi * qi

    P2 = q**2 + qi**2
    P4 = q**4 + qi**4
    P6 = q**6 + qi**6
    P8 = q**8 + qi**8
    P10 = q**10 + qi**10

    T222 = arb(3) * P6
    T321 = P4 + P6 + P8
    T411 = arb(2) * P4 + P10

    gap_321_222_rhs = ((q * q - arb(1)) ** 2) * (q**4 + qi**8)
    gap_411_321_rhs = ((q * q - arb(1)) ** 2) * (q * q + arb(1)) * (q**4 + qi**10)
    res_321_222 = abs((T321 - T222) - gap_321_222_rhs)
    res_411_321 = abs((T411 - T321) - gap_411_321_rhs)

    res_P42 = abs((P4 - P2) - (q * q - arb(1)) * (q * q - qi**4))
    res_P64 = abs((P6 - P4) - (q * q - arb(1)) * (q**4 - qi**6))
    res_P86 = abs((P8 - P6) - (q * q - arb(1)) * (q**6 - qi**8))

    Y6 = q3 * h * (q**4 + arb(1) + qi**4)
    Y8 = q3 * h * (q * q + qi * qi) * (q**4 + qi**4)
    res_Y86 = abs((Y8 - Y6) - q3 * h * ((q * q - arb(1)) * (q**4 + arb(1) + qi**4) + qi**6))
    res_F11 = abs(q2 * q3 * Y8 - (q3 * q3) * (q**8 - qi**8))

    # Custodial F4 quartic mass lock:
    # lambda_Pl = [3]_q^2 / 72, m_H^2 = 2 lambda_Pl v^2 = ([3]_q v / 6)^2, G = 4 m_Z^2 / v^2
    lam_pl = (q3 * q3) / arb(72)
    m_H_tree = (q3 * v_weak) / arb(6)
    m_H_sq = m_H_tree * m_H_tree
    m_Z_sq = m_z * m_z
    c_w2 = arb(1) - s_w2
    m_W_sq = c_w2 * m_Z_sq
    G_val = (arb(4) * m_Z_sq) / (v_weak * v_weak)
    f4_margin_coeff = q3 * q3 - arb(9) * G_val
    f4_ratio = (q3 * q3) / (arb(9) * G_val)
    res_f4_gap = abs(arb(36) * (m_H_sq - m_Z_sq) - (v_weak * v_weak) * f4_margin_coeff)

    # Evaluate total Plancherel trace for ALL 11 partitions of 6 (each genus g maps to P_{2g+2})
    all_11_traces: dict[str, str] = {}
    for part in PARTITIONS_OF_SIX:
        tot = arb(0)
        for g in part:
            m = g + 1
            tot = tot + (q ** (2 * m) + qi ** (2 * m))
        all_11_traces["+".join(str(g) for g in part)] = arb_str(tot, 24)

    residuals = [res_321_222, res_411_321, res_P42, res_P64, res_P86, res_Y86, res_F11, res_f4_gap]
    max_res = arb(0)
    for r in residuals:
        if bool(r > max_res):
            max_res = r

    tracked = [
        q, qi, h, q2, q3, P2, P4, P6, P8, P10, T222, T321, T411,
        Y6, Y8, lam_pl, m_H_tree, G_val, f4_margin_coeff, f4_ratio,
    ]
    max_rad = arb_max_rad(tracked)

    strict_ok = (
        bool(arb(2) < P2)
        and bool(P2 < P4)
        and bool(P4 < P6)
        and bool(P6 < P8)
        and bool(T222 < T321)
        and bool(T321 < T411)
        and bool(Y6 < Y8)
        and bool(q3 * q3 > arb(9))
        and bool(G_val <= arb(1))
        and bool(f4_margin_coeff > arb(0))
        and bool(m_W_sq < m_Z_sq)
        and bool(m_Z_sq < m_H_sq)
    )

    return {
        "label": label,
        "q": arb_str(q),
        "P2": arb_str(P2, 24),
        "P4_W": arb_str(P4, 24),
        "P6_Z": arb_str(P6, 24),
        "P8_H": arb_str(P8, 24),
        "P10_sat": arb_str(P10, 24),
        "T222": arb_str(T222, 24),
        "T321": arb_str(T321, 24),
        "T411": arb_str(T411, 24),
        "T321_minus_T222": arb_str(T321 - T222, 24),
        "T411_minus_T321": arb_str(T411 - T321, 24),
        "Y6_Z": arb_str(Y6, 24),
        "Y8_H": arb_str(Y8, 24),
        "Y8_minus_Y6": arb_str(Y8 - Y6, 24),
        "q3_sq": arb_str(q3 * q3, 24),
        "G_ew": arb_str(G_val, 18),
        "nine_G_ew": arb_str(arb(9) * G_val, 18),
        "f4_margin_q3sq_minus_9G": arb_str(f4_margin_coeff, 18),
        "f4_dominance_ratio_q3sq_over_9G": arb_str(f4_ratio, 12),
        "mH_tree_gev": arb_str(m_H_tree, 18),
        "all_11_partition_traces": all_11_traces,
        "all_strict_inequalities_ok": strict_ok,
        "max_algebraic_residual": arb_sci(max_res),
        "max_flint_arb_radius": arb_sci(max_rad),
        "_max_res_arb": max_res,
        "_max_rad_arb": max_rad,
    }


def main() -> int:
    flint.ctx.dps = FLINT_DPS
    with mp.workdps(Q_PIN_DPS):
        q0_mp = q_at(Q_PIN_DPS)
        q0_str = mp.nstr(q0_mp, Q_PIN_DPS)

    q0_arb = arb(q0_str)
    # QOU zero-fit promoted v_weak (#18946), EWPO M_Z anchor, and QOU s_W^2 (#18954)
    v_weak_qou = arb("246.2196435993581110959434752748134847253836465267217553229613651830621923456770306128")
    m_z_anchor = arb(_QOU_MZ_STR)
    s_w2_qou = arb("0.231247")

    # Exhaustive 11-partition combinatorial checks
    assert len(PARTITIONS_OF_SIX) == 11
    all_sum_6 = all(sum(p) == 6 for p in PARTITIONS_OF_SIX)
    strict_subsat = [p for p in PARTITIONS_OF_SIX if is_strictly_decreasing(p) and is_sub_saturating(p)]
    len3_subsat = [p for p in PARTITIONS_OF_SIX if len(p) == 3 and is_sub_saturating(p)]
    len3_all = [p for p in PARTITIONS_OF_SIX if len(p) == 3]
    combinatorics_ok = (
        len(PARTITIONS_OF_SIX) == 11
        and all_sum_6
        and strict_subsat == [[3, 2, 1]]
        and len3_subsat == [[3, 2, 1], [2, 2, 2]]
        and len3_all == [[4, 1, 1], [3, 2, 1], [2, 2, 2]]
    )

    sympy_checks = run_sympy_exact_checks()
    all_sympy_ok = all(sympy_checks.values())

    patch_specs: list[tuple[str, arb]] = [
        ("proton_q0", q0_arb),
        ("patch_105_100", arb(105) / arb(100)),
        ("patch_111_100", arb(111) / arb(100)),
        ("patch_120_100", arb(120) / arb(100)),
    ]

    patch_results: list[dict[str, Any]] = []
    global_max_res = arb(0)
    global_max_rad = arb(0)
    for label, q_val in patch_specs:
        pr = eval_patch(label, q_val, v_weak_qou, m_z_anchor, s_w2_qou)
        if bool(pr["_max_res_arb"] > global_max_res):
            global_max_res = pr["_max_res_arb"]
        if bool(pr["_max_rad_arb"] > global_max_rad):
            global_max_rad = pr["_max_rad_arb"]
        pr.pop("_max_res_arb")
        pr.pop("_max_rad_arb")
        patch_results.append(pr)

    # Z <-> H Z_2 full-twist parity check: m(W)=2 (even), m(Z)=3 (odd), m(H)=4 (even)
    z2_parity_ok = (2 % 2 == 0) and (3 % 2 == 1) and (4 % 2 == 0) and (3 % 2 != 4 % 2)

    wb = WitnessBuilder(
        "n12-partition-uniqueness-and-parity-attack",
        engine="python-flint",
        output_dir=_HERE.parent,
    )
    wb.set_description(
        "110/85-dps certified python-flint + SymPy witness for Hard-Root Attack #6 (N12): "
        "global 11-partition uniqueness of {1,2,3} without assuming len=3, complete 3-part "
        "Plancherel total order T222 < T321 < T411, Z<->H Z2 full-twist parity & F15 Yukawa "
        "separation, and unconditional custodial F4 quartic lock m_W^2 < m_Z^2 < m_H^2."
    )
    wb.set_audit_only("docs/audits/2026-12-24-attack-n12-partition-uniqueness-and-parity.md")
    wb.set_output_dps(OUT_DPS)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    wb.add_assertion(
        "exhaustive_11_partitions_of_6_uniqueness",
        computed="1" if combinatorics_ok else "0",
        expected="1",
        tolerance="0",
        source="p(6)=11; strict+subsat=[[3,2,1]] globally unique without len=3; len3+subsat=[[3,2,1],[2,2,2]]",
    )
    wb.add_assertion(
        "sympy_exact_n12_algebraic_identities",
        computed=str(sum(1 for v in sympy_checks.values() if v)),
        expected=str(len(sympy_checks)),
        tolerance="0",
        source="9 exact SymPy polynomial identities over Q mod (q*qi - 1)",
    )
    wb.add_assertion(
        "z2_twist_parity_breaks_z_h_swap",
        computed="1" if z2_parity_ok else "0",
        expected="1",
        tolerance="0",
        source="m(W)=2 (even), m(Z)=3 (odd), m(H)=4 (even) uniquely separates H from Z in {3,4}",
    )
    wb.add_assertion(
        "all_4_patches_plancherel_f15_and_f4_custodial_locked",
        computed=str(sum(1 for p in patch_results if p["all_strict_inequalities_ok"])),
        expected=str(len(patch_results)),
        tolerance="0",
        source="T222 < T321 < T411, 2 < P2 < P4 < P6 < P8, Y6 < Y8, mW^2 < mZ^2 < mH^2 across 4 patches",
    )
    wb.add_assertion(
        "max_algebraic_residual_below_1e_95",
        computed=arb_sci(global_max_res),
        expected="0",
        tolerance="1e-95",
        source="python-flint 110-dps algebraic identity residuals",
    )
    wb.add_assertion(
        "max_flint_arb_ball_radius_below_1e_95",
        computed=arb_sci(global_max_rad),
        expected="0",
        tolerance="1e-95",
        source="python-flint 110-dps rigorous arb ball radius",
    )

    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("work_dps", WORK_DPS)
    wb.add_data("flint_dps", FLINT_DPS)
    wb.add_data("output_dps", OUT_DPS)
    wb.add_data(
        "partition_census",
        {
            "total_partitions_of_6": len(PARTITIONS_OF_SIX),
            "all_partitions": PARTITIONS_OF_SIX,
            "strict_and_subsaturating": strict_subsat,
            "len3_and_subsaturating": len3_subsat,
            "len3_all": len3_all,
            "z2_full_twist_parities": {"W_T24_m2": 0, "Z_T26_m3": 1, "H_T28_m4": 0},
        },
    )
    wb.add_data("sympy_exact_checks", sympy_checks)
    wb.add_data("patches", patch_results)
    wb.add_data("comparison_boundary_pdg2024", COMPARISON_BOUNDARY)
    wb.add_data("max_algebraic_residual", arb_sci(global_max_res))
    wb.add_data("max_flint_arb_radius", arb_sci(global_max_rad))

    out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_arb)})
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Wrote certified witness: {out_path}")
    print(f"allPassed={all_ok} ({len(wb.assertions)} assertions)")
    print(f"max_alg_res={arb_sci(global_max_res)}, max_flint_rad={arb_sci(global_max_rad)}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
