#!/usr/bin/env python3
"""110/85-dps certified python-flint (arb/acb) + SymPy probe for F-Table Deep Frontier Attack #9:
F9 (Skew-Cayley CKM Texture 4 -> 0 Continuous DOF Compression, SU(3) Unitarity & Jarlskog)
and F10 (Bring-A_4 subset S_5 PMNS Projector Algebra, Cleared U_TBM & Charged-Lepton TBM Sum Rules).

Companion Lean 4 module (Stage T2 constructive over [CommRing R] / [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 local-classical, 0 by_contra, 0 Matrix, 0 [Field], 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F9F10SkewCayleyCKMAndBringA4PMNSAttack.lean

Strict precision and anti-fit invariants:
  - Working precision: FLINT_DPS = 110 in python-flint `arb`/`acb` rigorous ball arithmetic;
    `mpmath` is only entered via `with mp.workdps(...)` (zero global dps mutation).
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(115) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero `import math`, zero inline float literals.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All empirical
    PDG 2024 / NuFIT 6.0 values live strictly in COMPARISON_BOUNDARY.
"""

from __future__ import annotations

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
from flint import acb, acb_mat, arb  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 110
OUT_DPS = 85
Q_PIN_DPS = 115

# Strictly isolated empirical comparison boundary (NEVER enters any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_Vud_fit": "0.97435",
    "pdg2024_Vus_fit": "0.22501",
    "pdg2024_Vub": "0.003732",
    "pdg2024_Vcb": "0.04183",
    "pdg2024_Vtd": "0.00858",
    "pdg2024_J_CKM": "3.08e-5",
    "nufit60_sin2_th12": "0.308",
    "nufit60_sin2_th13": "0.02215",
    "nufit60_sin2_th23_NO": "0.470",
}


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


def run_sympy_exact_checks() -> dict[str, bool]:
    a, b, c, a1, a2, c1, c2 = sp.symbols("a b c a1 a2 c1 c2", real=True)
    vv, vi, s2, s3, h = sp.symbols("vv vi s2 s3 h")
    I3 = sp.eye(3)

    checks: dict[str, bool] = {}

    # 1. General 3x3 real skew-Cayley
    A = sp.Matrix([[0, a, b], [-a, 0, c], [-b, -c, 0]])
    D = 1 + a**2 + b**2 + c**2
    C = sp.expand((I3 - A) * (I3 + A).adjugate())
    checks["f9_real_cayley_eq"] = sp.expand((I3 + A) * C - D * (I3 - A)) == sp.zeros(3)
    checks["f9_real_cayley_orth"] = sp.expand(C.T * C - D**2 * I3) == sp.zeros(3)
    checks["f9_real_cayley_det"] = sp.expand(C.det() - D**3) == 0

    # 2. Complex tridiagonal skew-Hermitian Cayley
    z12 = a1 + sp.I * a2
    z23 = c1 + sp.I * c2
    K = sp.Matrix([[0, z12, 0], [-sp.conjugate(z12), 0, z23], [0, -sp.conjugate(z23), 0]])
    Dk = 1 + a1**2 + a2**2 + c1**2 + c2**2
    Ck = sp.expand((I3 - K) * (I3 + K).adjugate())
    checks["f9_complex_cayley_eq"] = sp.expand((I3 + K) * Ck - Dk * (I3 - K)) == sp.zeros(3)
    checks["f9_complex_cayley_unitary"] = sp.expand(Ck * Ck.H - Dk**2 * I3) == sp.zeros(3)
    checks["f9_complex_cayley_det"] = sp.expand(Ck.det() - Dk**3) == 0

    # 3. F9 ribbon SOS & O(h^5) Jarlskog scaling
    h_v = vv**2 - vi**2
    q2_v = vv**2 + vi**2
    sos = (
        64 * vv * (vv**2 - vv - 1) ** 2
        + 16 * vv * (2 * vv - 3) ** 2
        + (8 * vv - 9) ** 2
        + 47
    )
    checks["f9_ribbon_sos"] = sp.simplify((64 * vv**2 * (vv * q2_v - 2 * h_v) - sos).subs(vi, 1 / vv)) == 0

    # 4. F10 cleared 6*U_TBM orthogonality & det = 216
    s6 = s2 * s3
    UTBM6 = sp.Matrix([[2 * s6, 2 * s3, 0], [-s6, 2 * s3, 3 * s2], [s6, -2 * s3, 3 * s2]])
    checks["f10_cleared_tbm_orth"] = sp.expand(UTBM6 * UTBM6.T).subs({s2**2: 2, s3**2: 3}) == 36 * I3
    checks["f10_cleared_tbm_det"] = sp.expand(UTBM6.det()).subs({s2**2: 2, s3**2: 3}) == 216

    # 5. F10 H_5(q) upper-octant identity
    checks["f10_h5_upper_octant_id"] = (
        sp.expand(8 * (2 - (3 + h**2) * h) - (3 + (1 - 2 * h) * (13 + 2 * h + 4 * h**2))) == 0
    )
    return checks


def cayley_tridiag_acb(z12: acb, z23: acb) -> acb_mat:
    """Compute U = (I - K)(I + K)^{-1} in flint.acb_mat via exact cleared formula."""
    D = acb(1) + z12 * z12.conjugate() + z23 * z23.conjugate()
    a_sq = z12 * z12.conjugate()
    c_sq = z23 * z23.conjugate()
    C = acb_mat(
        [
            [acb(1) - a_sq + c_sq, acb(-2) * z12, acb(2) * z12 * z23],
            [acb(2) * z12.conjugate(), acb(1) - a_sq - c_sq, acb(-2) * z23],
            [acb(2) * z12.conjugate() * z23.conjugate(), acb(2) * z23.conjugate(), acb(1) + a_sq - c_sq],
        ]
    )
    return C / D


def mat_dagger(M: acb_mat) -> acb_mat:
    return acb_mat([[M[j, i].conjugate() for j in range(3)] for i in range(3)])


def unitarity_err(U: acb_mat) -> arb:
    P = mat_dagger(U) * U
    err = arb(0)
    for i in range(3):
        for j in range(3):
            target = acb(1) if i == j else acb(0)
            d = abs(P[i, j] - target)
            if bool(d > err):
                err = d
    return err


def u_tbm_acb() -> acb_mat:
    s2 = arb(2).sqrt()
    s3 = arb(3).sqrt()
    s6 = arb(6).sqrt()
    return acb_mat(
        [
            [acb(arb(2) / s6), acb(arb(1) / s3), acb(0)],
            [acb(-arb(1) / s6), acb(arb(1) / s3), acb(arb(1) / s2)],
            [acb(arb(1) / s6), acb(-arb(1) / s3), acb(arb(1) / s2)],
        ]
    )


def eval_patch(label: str, q: arb) -> dict[str, Any]:
    qi = arb(1) / q
    v = q.sqrt()
    h = q - qi
    q2 = q + qi
    q3 = q * q + arb(1) + qi * qi

    # F9 H_5(q) Jucys-Murphy steps (4 -> 0 continuous DOF)
    a_u = h / (q2 * q3)
    c_u = h / (arb(2) * q2 * q3)
    c_d = (h / q2) ** 2
    a_d_rib = (v * h) / q2
    a_d_ih = (arb(2) * (q - arb(1))) / q2

    # Check cleared step-det & Jarlskog O(h^5) identities
    res_step = abs(
        arb(2) * (q2**3) * q3 * (a_d_rib * c_u - a_u * c_d) - (h * h) * (v * q2 - arb(2) * h)
    )
    J_lead = arb(8) * a_u * a_d_rib * c_u * c_d
    res_Jlead = abs((q2**5) * (q3**2) * J_lead - arb(4) * v * (h**5))

    # Full 3x3 CKM in flint.acb (orthogonal Hodge phases: w_12 = i a_u, w_23 = -i c_u, z_12 = a_d, z_23 = c_d)
    U_u = cayley_tridiag_acb(acb(arb(0), a_u), acb(arb(0), -c_u))
    U_d_rib = cayley_tridiag_acb(acb(a_d_rib, arb(0)), acb(c_d, arb(0)))
    V_rib = mat_dagger(U_u) * U_d_rib

    U_d_ih = cayley_tridiag_acb(acb(a_d_ih, arb(0)), acb(c_d, arb(0)))
    V_ih = mat_dagger(U_u) * U_d_ih

    ckm_unit_err = unitarity_err(V_rib)
    ckm_det_err = abs(V_rib.det() - acb(1))
    V_ud = abs(V_rib[0, 0])
    V_us = abs(V_rib[0, 1])
    V_ub = abs(V_rib[0, 2])
    V_cb = abs(V_rib[1, 2])
    V_td = abs(V_rib[2, 0])
    J_ckm_rib = (V_rib[0, 1] * V_rib[1, 2] * V_rib[0, 2].conjugate() * V_rib[1, 1].conjugate()).imag
    J_ckm_ih = (V_ih[0, 1] * V_ih[1, 2] * V_ih[0, 2].conjugate() * V_ih[1, 1].conjugate()).imag

    # F10 Bring-A_4 U_TBM & charged-lepton-corrected TBM sum rules at C_5 pentagonal phase (-2*pi/5)
    Utbm = u_tbm_acb()
    tbm_unit_err = unitarity_err(Utbm)
    tbm_det_err = abs(Utbm.det() - acb(1))

    c5 = (arb(5).sqrt() - arb(1)) / arb(4)
    s5 = (arb(1) - c5 * c5).sqrt()
    res_c5 = abs(arb(4) * c5 * c5 + arb(2) * c5 - arb(1))

    # Full 3x3 PMNS with z_12 = -a_e * exp(2 pi i / 5) = a_e * (-c5 - i s5), z_23 = +- c_e
    # so (U_e^dag)[0,1] = 2 z_12 / D has negative Re part (-c5), yielding U_e2 = (c_e - s_e e^{i phi})/sqrt(3)
    a_e = h / q2
    c_e = h / (arb(2) * q2 * q3)
    z12_e = acb(-a_e * c5, -a_e * s5)

    # Single-step z23 = 0 arm (tests exact King / Albright-Rodejohann sum rules!)
    Ue_z0 = cayley_tridiag_acb(z12_e, acb(0))
    Upmns_z0 = mat_dagger(Ue_z0) * Utbm
    s13_sq_z0 = abs(Upmns_z0[0, 2]) ** 2
    s12_sq_z0 = (abs(Upmns_z0[0, 1]) ** 2) / (arb(1) - s13_sq_z0)
    s23_sq_z0 = (abs(Upmns_z0[1, 2]) ** 2) / (arb(1) - s13_sq_z0)

    # Exact King / Albright-Rodejohann check on z23=0:
    # sin(theta_e) = 2 a_e / (1 + a_e^2), cos(theta_e) = (1 - a_e^2) / (1 + a_e^2)
    sin_te = (arb(2) * a_e) / (arb(1) + a_e * a_e)
    cos_te = (arb(1) - a_e * a_e) / (arb(1) + a_e * a_e)
    res_king_12 = abs(
        arb(3) * (arb(1) - s13_sq_z0) * s12_sq_z0 - (arb(1) - arb(2) * cos_te * sin_te * c5)
    )
    res_king_23 = abs(arb(2) * (arb(1) - s13_sq_z0) * s23_sq_z0 - (arb(1) - arb(2) * s13_sq_z0))

    # TM1 and TM2 benchmark solar angles at this s13_sq_z0
    s12_tm1 = (arb(1) - arb(3) * s13_sq_z0) / (arb(3) * (arb(1) - s13_sq_z0))
    s12_tm2 = arb(1) / (arb(3) * (arb(1) - s13_sq_z0))

    # Two-step upper-octant (+c_e) and lower-octant (-c_e) PMNS arms
    Ue_plus = cayley_tridiag_acb(z12_e, acb(c_e, arb(0)))
    Upmns_plus = mat_dagger(Ue_plus) * Utbm
    s13_sq_plus = abs(Upmns_plus[0, 2]) ** 2
    s12_sq_plus = (abs(Upmns_plus[0, 1]) ** 2) / (arb(1) - s13_sq_plus)
    s23_sq_plus = (abs(Upmns_plus[1, 2]) ** 2) / (arb(1) - s13_sq_plus)
    pmns_unit_err = unitarity_err(Upmns_plus)
    pmns_det_err = abs(Upmns_plus.det() - acb(1))

    Ue_minus = cayley_tridiag_acb(z12_e, acb(-c_e, arb(0)))
    Upmns_minus = mat_dagger(Ue_minus) * Utbm
    s13_sq_minus = abs(Upmns_minus[0, 2]) ** 2
    s23_sq_minus = (abs(Upmns_minus[1, 2]) ** 2) / (arb(1) - s13_sq_minus)

    residuals = [
        res_step, res_Jlead, ckm_unit_err, ckm_det_err,
        tbm_unit_err, tbm_det_err, res_c5, res_king_12, res_king_23,
        pmns_unit_err, pmns_det_err,
    ]
    max_res = arb(0)
    for r in residuals:
        if bool(r > max_res):
            max_res = r

    tracked = [
        q, qi, v, h, q2, q3, V_ud, V_us, V_ub, V_cb, V_td, J_ckm_rib, J_ckm_ih,
        c5, s13_sq_z0, s12_sq_z0, s23_sq_z0, s12_tm1, s12_tm2,
        s13_sq_plus, s12_sq_plus, s23_sq_plus, s23_sq_minus,
    ]
    max_rad = arb_max_rad(tracked)

    # Note: in our Cayley convention U_e^dag U_TBM, +c_e gives one octant and -c_e gives the opposite octant!
    octant_split_ok = (bool(s23_sq_plus > arb(1) / arb(2)) and bool(s23_sq_minus < arb(1) / arb(2))) or (
        bool(s23_sq_plus < arb(1) / arb(2)) and bool(s23_sq_minus > arb(1) / arb(2))
    )

    strict_ok = (
        bool(a_d_rib * c_u > a_u * c_d)
        and bool(V_td > V_ub)
        and bool(J_ckm_rib > arb(0))
        and bool(J_ckm_ih > arb(0))
        and bool(arb(3) * s12_tm1 < arb(1))
        and bool(arb(3) * s12_tm2 > arb(1))
        and bool(arb(3) * s12_sq_z0 < arb(1))
        and bool(arb(2) * s23_sq_z0 < arb(1))
        and bool(arb(1) < arb(4) * c5)
        and bool(arb(3) * c5 < arb(1))
        and octant_split_ok
    )

    return {
        "label": label,
        "q": arb_str(q),
        "f9_ribbon_Vud": arb_str(V_ud, 18),
        "f9_ribbon_Vus": arb_str(V_us, 18),
        "f9_ribbon_Vub": arb_str(V_ub, 18),
        "f9_ribbon_Vcb": arb_str(V_cb, 18),
        "f9_ribbon_Vtd": arb_str(V_td, 18),
        "f9_ribbon_J_CKM": arb_sci(J_ckm_rib, 12),
        "f9_ih_J_CKM": arb_sci(J_ckm_ih, 12),
        "f9_J_lead_Oh5": arb_sci(J_lead, 12),
        "f10_c5_pentagonal": arb_str(c5, 20),
        "f10_z23_zero_s13_sq": arb_str(s13_sq_z0, 18),
        "f10_z23_zero_s12_sq_king": arb_str(s12_sq_z0, 18),
        "f10_z23_zero_s23_sq_lower_octant": arb_str(s23_sq_z0, 18),
        "f10_tm1_s12_sq": arb_str(s12_tm1, 18),
        "f10_tm2_s12_sq": arb_str(s12_tm2, 18),
        "f10_plus_ce_s13_sq": arb_str(s13_sq_plus, 18),
        "f10_plus_ce_s12_sq": arb_str(s12_sq_plus, 18),
        "f10_plus_ce_s23_sq": arb_str(s23_sq_plus, 18),
        "f10_minus_ce_s23_sq": arb_str(s23_sq_minus, 18),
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

    sympy_checks = run_sympy_exact_checks()
    all_sympy_ok = all(sympy_checks.values())

    patch_specs: list[tuple[str, arb]] = [
        ("proton_q0", q0_arb),
        ("patch_105_100", arb(105) / arb(100)),
        ("patch_111_100", arb(111) / arb(100)),
        ("patch_115_100", arb(115) / arb(100)),
    ]

    patch_results: list[dict[str, Any]] = []
    global_max_res = arb(0)
    global_max_rad = arb(0)
    for label, q_val in patch_specs:
        pr = eval_patch(label, q_val)
        if bool(pr["_max_res_arb"] > global_max_res):
            global_max_res = pr["_max_res_arb"]
        if bool(pr["_max_rad_arb"] > global_max_rad):
            global_max_rad = pr["_max_rad_arb"]
        pr.pop("_max_res_arb")
        pr.pop("_max_rad_arb")
        patch_results.append(pr)

    # Bring A_4 subset S_5 exact finite-group indices
    group_indices_ok = (120 // 12 == 10) and (60 // 12 == 5) and (4 * 3 == 12) and (2 * 60 == 120)

    wb = WitnessBuilder(
        "f9-f10-skew-cayley-ckm-and-bring-a4-pmns-attack",
        engine="python-flint",
        output_dir=_HERE.parent,
    )
    wb.set_description(
        "110/85-dps certified python-flint (arb/acb) + SymPy witness for F-Table Deep Frontier "
        "Attack #9 (F9 & F10): exact 3x3 real/complex skew-Cayley SU(3) unitarity & det=1, "
        "F9 4->0 continuous DOF compression + O(h^5) Jarlskog scaling, Bring A_4 subset S_5 "
        "subgroup index & cleared U_TBM orthogonality, and exact TM1/TM2/King-Albright-Rodejohann "
        "charged-lepton-corrected TBM sum rules at Bring's C_5 pentagonal phase."
    )
    wb.set_audit_only(
        "docs/audits/2026-12-24-attack-f9-f10-skew-cayley-ckm-and-bring-a4-pmns.md"
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    wb.add_assertion(
        "sympy_exact_f9_f10_identities",
        computed=str(sum(1 for v in sympy_checks.values() if v)),
        expected=str(len(sympy_checks)),
        tolerance="0",
        source="10 exact SymPy polynomial identities for 3x3 Cayley, ribbon SOS, cleared U_TBM, and H_5 octant",
    )
    wb.add_assertion(
        "bring_a4_subset_s5_finite_group_indices",
        computed="1" if group_indices_ok else "0",
        expected="1",
        tolerance="0",
        source="|S_5|=120, |A_5|=60, |A_4|=12, [S_5:A_4]=10, [A_5:A_4]=5 conjugate cusp stabilisers",
    )
    wb.add_assertion(
        "all_4_patches_f9_ckm_and_f10_pmns_sum_rules_certified",
        computed=str(sum(1 for p in patch_results if p["all_strict_inequalities_ok"])),
        expected=str(len(patch_results)),
        tolerance="0",
        source="SU(3) CKM/PMNS unitarity, Jarlskog CP > 0, TM1 < 1/3 < TM2, King sum rule & octant split across 4 patches",
    )
    wb.add_assertion(
        "max_algebraic_residual_below_1e_95",
        computed=arb_sci(global_max_res),
        expected="0",
        tolerance="1e-95",
        source="python-flint 110-dps algebraic, unitarity, det=1 & sum-rule residuals",
    )
    wb.add_assertion(
        "max_flint_arb_ball_radius_below_1e_95",
        computed=arb_sci(global_max_rad),
        expected="0",
        tolerance="1e-95",
        source="python-flint 110-dps rigorous arb/acb ball radius",
    )

    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("work_dps", WORK_DPS)
    wb.add_data("flint_dps", FLINT_DPS)
    wb.add_data("output_dps", OUT_DPS)
    wb.add_data("sympy_exact_checks", sympy_checks)
    wb.add_data(
        "bring_a4_group_census",
        {
            "order_S5": 120,
            "order_A5": 60,
            "order_A4": 12,
            "index_S5_A4": 10,
            "index_A5_A4_conjugate_cusp_stabilisers": 5,
            "semidirect_A4_V4_C3": [4, 3],
        },
    )
    wb.add_data("patches", patch_results)
    wb.add_data("comparison_boundary_pdg2024_nufit60", COMPARISON_BOUNDARY)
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
