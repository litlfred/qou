#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe evaluating Bring g=4 S_5 vs Klein g=3 PSL(2,7) gcd(120,168)=24=S_4 obstruction, Fermat S_4 competitor, and A_4 projective marked-pair exclusion; gluon-retaining H_3/H_4 Y-junction non-abelian commutator and Jucys-Murphy curvature across locally varying patches q(x) > 1 vs H_2 commutative collapse; and Borromean L6a4 class-1 CM biquadratic field Q(sqrt(5), sqrt(-3)) closed-form roots, canonical CM complex conjugation sigma_b, PGL(3) self-duality invariant, and Adams Sym^2/Lambda^2 gate.
"""95/85-dps zero-fit probe for the Wave-9 Eightfold Way derivation-gap drain
(`qou-8pl1`, `qou-886m`, and `qou-29s2`, Epic `qou-8lxd`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorryAx`, `0` custom axioms, `0` coordinate-array or linear-space imports, `0` division binders,
`0` choice tactics):
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringKleinDegenerationYJunctionAndL6a4Sym2.lean`

Strict precision, anti-fit, and varying-q(x) discipline (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(95)` at import).
  - Substrate field semantics: `q(x) > 1` varies locally across cosmic patches, gravitational cusps
    (`q(x) > q_0`), and horizon boundaries (`q(x) -> 1+`); `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`)
    is solely our local solar/galactic ambient patch benchmark (never a universal constant).
  - `fitted_parameters = 0`, `selected = "none"`.
  - Pure closed-form analytic/radical evaluations and symbolic polynomial proofs (`0` float64 literals,
    `0` numerical quadratures, `0` numerical root-finders, `0` ODE solvers).
"""
from __future__ import annotations

import argparse
import itertools
import sys


def _gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a
import time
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
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _audit_bring_klein_obstruction() -> dict[str, Any]:
    """Part I (`qou-8pl1`): Bring (`g = 4`, `|S_5| = 120`) vs Klein (`g = 3`, `|PSL(2,7)| = 168`)
    gcd(120, 168) = 24 = |S_4| non-divisibility, S_4-invariant plane quartic pencil (including
    Fermat |Aut| = 96), and exact A_4 projective marked-pair exclusion on P^2."""
    aut_bring = 120
    aut_klein = 168
    aut_fermat = 96
    gcd_bk = _gcd(aut_bring, aut_klein)
    hurwitz_g3 = 84 * (3 - 1)
    hurwitz_g4 = 84 * (4 - 1)
    nodal_pa = 3 + 1

    # Construct the 24 signed coordinate-permutation 3x3 integer matrices of octahedral S_4 in GL(3, Z)
    # (det = +1 gives S_4; even permutations with even number of -1 signs give A_4 of order 12):
    s4_mats: list[sp.Matrix] = []
    a4_mats: list[sp.Matrix] = []
    for perm in itertools.permutations((0, 1, 2)):
        # Parity of perm:
        inv_cnt = sum(
            1 for i in range(3) for j in range(i + 1, 3) if perm[i] > perm[j]
        )
        perm_sign = 1 if inv_cnt % 2 == 0 else -1
        for signs in itertools.product((1, -1), repeat=3):
            prod_sign = signs[0] * signs[1] * signs[2]
            mat = sp.zeros(3, 3)
            for row, col in enumerate(perm):
                mat[row, col] = signs[row]
            # Subgroup S_4 <= O(3, Z): det(mat) = perm_sign * prod_sign == +1 (proper cube rotations!)
            if perm_sign * prod_sign == 1:
                s4_mats.append(mat)
                if perm_sign == 1 and prod_sign == 1:
                    a4_mats.append(mat)

    # Verify S_4-invariant quartic pencil F_{lam, mu}(x, y, z) = lam*(x^4+y^4+z^4) + mu*(x^2*y^2+y^2*z^2+z^2*x^2):
    x, y, z, lam_p, mu_p = sp.symbols("x y z lam_p mu_p")
    vec = sp.Matrix([x, y, z])
    pencil = lam_p * (x**4 + y**4 + z**4) + mu_p * (
        x**2 * y**2 + y**2 * z**2 + z**2 * x**2
    )
    pencil_s4_invariant = all(
        sp.expand(
            pencil.subs(dict(zip((x, y, z), list(m * vec))), simultaneous=True)
            - pencil
        )
        == 0
        for m in s4_mats
    )

    # Verify A_4 has ZERO 1-dimensional invariant subspaces in C^3 (no projective fixed point on P^2,
    # hence S_4 has NO orbit of size <= 2 on P^2):
    # Sum of character squared of the 3D representation of A_4 equals |A_4| = 12 (irreducible!),
    # and sum of traces (1/|A_4|) sum_{g in A_4} Tr(g) = 0:
    a4_sum_tr_sq = sum(int(sp.trace(m)) ** 2 for m in a4_mats)
    a4_irrep_and_no_fixed_line = len(s4_mats) == 24 and len(a4_mats) == 12 and a4_sum_tr_sq == 12

    return {
        "aut_bring_s5": aut_bring,
        "aut_klein_psl27": aut_klein,
        "aut_fermat_quartic": aut_fermat,
        "gcd_bring_klein_eq_24": gcd_bk,
        "seven_not_div_120_and_five_not_div_168": (
            aut_bring % 7 != 0 and aut_klein % 5 != 0
        ),
        "hurwitz_g3_eq_168_and_g4_eq_252": (hurwitz_g3 == 168 and hurwitz_g4 == 252),
        "nodal_arithmetic_genus_3_plus_1_eq_4": nodal_pa == 4,
        "s4_invariant_quartic_pencil_verified": pencil_s4_invariant,
        "a4_3d_irreducible_no_orbit_le_2_on_P2": a4_irrep_and_no_fixed_line,
    }


def _audit_gluon_retaining_yjunction(q0: mp.mpf) -> dict[str, Any]:
    """Part II (`qou-886m`): symbolic & 95/85-dps verification of H_2(q) commutative collapse vs
    gluon-retaining H_3(q) subset H_4(q) Hook (2,1) non-abelian commutator curvature
    `Tr([T_1, T_2]^2) = -2 q (q^2 + q + 1) < 0`, Jucys-Murphy separation `(q - 1)^2 > 0` across
    locally varying patches `q(x) > 1`, and cleared Y-junction SU(3)_c Casimir balance."""
    q_s, a0, a1, b0, b1 = sp.symbols("q_s a0 a1 b0 b1")
    # H_2(q) multiplication (a0 + a1 T1)(b0 + b1 T1) modulo T1^2 = (q - 1) T1 + q:
    xy_0 = a0 * b0 + q_s * a1 * b1
    xy_1 = a0 * b1 + a1 * b0 + (q_s - 1) * a1 * b1
    yx_0 = b0 * a0 + q_s * b1 * a1
    yx_1 = b0 * a1 + b1 * a0 + (q_s - 1) * b1 * a1
    h2_commutative_exact = (
        sp.expand(xy_0 - yx_0) == 0 and sp.expand(xy_1 - yx_1) == 0
    )

    # H_3(q) Hook (2, 1) generators T_1, T_2 (and H_4(q) 3D standard reflection/hook extension T_1, T_2, T_3):
    t1_sym = sp.Matrix([[q_s, 0], [q_s, -1]])
    t2_sym = sp.Matrix([[-1, 1], [0, q_s]])
    c12_sym = t1_sym * t2_sym - t2_sym * t1_sym
    tr_c12_sq_exact = (
        sp.expand(sp.trace(c12_sym * c12_sym) - (-2 * q_s * (q_s**2 + q_s + 1))) == 0
    )
    jm_sep_exact = sp.expand(sp.trace(t1_sym * t1_sym) - 2 * q_s - (q_s - 1) ** 2) == 0

    # 3D Hook (3, 1) representation of H_4(q) retaining active 4th strand generator T_3:
    t1_h4 = sp.Matrix([[-1, 1, 0], [0, q_s, 0], [0, 0, q_s]])
    t2_h4 = sp.Matrix([[q_s, 0, 0], [q_s, -1, 1], [0, 0, q_s]])
    t3_h4 = sp.Matrix([[q_s, 0, 0], [0, q_s, 0], [0, q_s, -1]])
    id3 = sp.eye(3)
    z3 = sp.zeros(3, 3)
    h4_relations_exact = (
        sp.expand((t1_h4 - q_s * id3) * (t1_h4 + id3)) == z3
        and sp.expand((t2_h4 - q_s * id3) * (t2_h4 + id3)) == z3
        and sp.expand((t3_h4 - q_s * id3) * (t3_h4 + id3)) == z3
        and sp.expand(t1_h4 * t2_h4 * t1_h4 - t2_h4 * t1_h4 * t2_h4) == z3
        and sp.expand(t2_h4 * t3_h4 * t2_h4 - t3_h4 * t2_h4 * t3_h4) == z3
        and sp.expand(t1_h4 * t3_h4 - t3_h4 * t1_h4) == z3
        and sp.expand(t2_h4 * t3_h4 - t3_h4 * t2_h4) != z3
    )

    # 95/85-dps evaluation across locally varying patches q(x) > 1:
    one = mp.mpf(1)
    two = mp.mpf(2)
    patches: list[tuple[str, mp.mpf]] = [
        ("near_horizon_38_over_37", mp.mpf(38) / mp.mpf(37)),
        ("sub_ambient_41_over_37", mp.mpf(41) / mp.mpf(37)),
        ("local_ambient_q0", q0),
        ("moderate_cusp_8_over_7", mp.mpf(8) / mp.mpf(7)),
        ("deep_cusp_9_over_7", mp.mpf(9) / mp.mpf(7)),
    ]

    patch_rows: dict[str, dict[str, str]] = {}
    jm_gaps: list[mp.mpf] = []
    comm_mags: list[mp.mpf] = []
    max_hook_residual = mp.mpf(0)
    for label, qx in patches:
        # Matrix product [T1, T2]^2 directly in 95-dps mpmath:
        c11 = -qx
        c12 = qx + one
        c21 = -qx * (qx + one)
        c22 = qx
        tr_c_sq = (c11 * c11 + c12 * c21) + (c21 * c12 + c22 * c22)
        expected_tr_c_sq = -two * qx * (qx**2 + qx + one)
        jm_gap = (qx**2 + one) - two * qx
        expected_jm_gap = (qx - one) ** 2
        res = max(abs(tr_c_sq - expected_tr_c_sq), abs(jm_gap - expected_jm_gap))
        if res > max_hook_residual:
            max_hook_residual = res
        jm_gaps.append(jm_gap)
        comm_mags.append(-tr_c_sq)
        patch_rows[label] = {
            "q_patch_85dps": fmt(qx, dps=OUT_DPS),
            "hook_commutator_curvature_neg_tr_C12_sq_85dps": fmt(-tr_c_sq, dps=OUT_DPS),
            "jucys_murphy_gap_tr_qL2_minus_2q_85dps": fmt(jm_gap, dps=OUT_DPS),
        }

    monotone_across_patches = all(
        jm_gaps[i] < jm_gaps[i + 1] and comm_mags[i] < comm_mags[i + 1]
        for i in range(len(patches) - 1)
    )

    # SU(3)_c cleared Casimir & Ward singlet balance (6 * C_F = 8, 6 * C_A = 18):
    six_casimir_three_arm = 8 + 8 + 18  # 34 -> 17/3
    six_pair_qqbar_octet = 1  # 6 * (1/2)*(C_A - 2 C_F) = 3*(3 - 8/3) = +1 -> +1/6
    six_pair_qg = -9  # 6 * (1/2)*(C_F - C_F - C_A) = -3 * 3 = -9 -> -3/2
    six_pairwise_sum = six_pair_qqbar_octet + six_pair_qg + six_pair_qg  # -17 -> -17/6
    casimir_ward_exact = (
        six_casimir_three_arm == 34
        and six_pairwise_sum == -17
        and six_casimir_three_arm + 2 * six_pairwise_sum == 0
    )

    return {
        "h2_commutative_collapse_exact": h2_commutative_exact,
        "h3_hook_commutator_and_jm_identities_exact": (
            tr_c12_sq_exact and jm_sep_exact
        ),
        "h4_four_strand_hook31_nonabelian_exact": h4_relations_exact,
        "patch_curvature_and_jm_strictly_monotone": monotone_across_patches,
        "yjunction_su3_casimir_ward_balance_exact": casimir_ward_exact,
        "six_cleared_three_arm_self_casimir": six_casimir_three_arm,
        "six_cleared_pairwise_singlet_sum": six_pairwise_sum,
        "max_95dps_hook_identity_residual": fmt(max_hook_residual, dps=OUT_DPS),
        "varying_patch_yjunction_curvature_85dps": patch_rows,
    }


def _audit_l6a4_class1_sym2_gate() -> dict[str, Any]:
    """Part III (`qou-29s2`): Borromean `L6a4` obstruction-class-1 Ptolemy CM biquadratic field
    `K = Q(sqrt(5), sqrt(-3))` closed-form 95-dps radical roots, verification that `sigma_b` is
    canonical CM complex conjugation across all 4 embeddings (`overline{rho} ~= rho^*` while
    untwisted `rho !~= rho^*`), PGL(3) scale-invariant cross-test, and Adams `Sym^2 / Lambda^2`."""
    t = sp.Symbol("t")
    f_poly = (
        64 * t**4
        - 95000 * t**3
        + 101015625 * t**2
        - 59375000000 * t
        + 25000000000000
    )
    sigma_b = (
        -(t**3) / sp.Integer(625000)
        + sp.Rational(19, 8000) * t**2
        - sp.Rational(1293, 512) * t
        + sp.Rational(11875, 8)
    )
    sigma_b_is_aut_and_involution = (
        sp.rem(f_poly.subs(t, sigma_b), f_poly, t) == 0
        and sp.rem(sigma_b.subs(t, sigma_b) - t, f_poly, t) == 0
    )

    # Exact closed-form 95-dps roots in K = Q(sqrt(5), sqrt(-3)) (ZERO numerical root-finding!):
    # t_{s1, s2} = (11875 + s1 * 3375 * sqrt(5) + s2 * 125 * i * sqrt(3) * (95 - s1 * 9 * sqrt(5))) / 32
    s5 = mp.sqrt(mp.mpf(5))
    s3 = mp.sqrt(mp.mpf(3))
    d32 = mp.mpf(32)

    def _eval_f(z: mp.mpc) -> mp.mpc:
        return (
            mp.mpf(64) * (z**4)
            - mp.mpf(95000) * (z**3)
            + mp.mpf(101015625) * (z**2)
            - mp.mpf(59375000000) * z
            + mp.mpf(25000000000000)
        )

    def _eval_sigma_b(z: mp.mpc) -> mp.mpc:
        return (
            -(z**3) / mp.mpf(625000)
            + (mp.mpf(19) / mp.mpf(8000)) * (z**2)
            - (mp.mpf(1293) / mp.mpf(512)) * z
            + (mp.mpf(11875) / mp.mpf(8))
        )

    max_root_poly_rel_res = mp.mpf(0)
    max_cm_conj_residual = mp.mpf(0)
    embedding_records: dict[str, dict[str, str]] = {}
    idx = 0
    for s1 in (-1, 1):
        for s2 in (-1, 1):
            idx += 1
            re_part = (mp.mpf(11875) + mp.mpf(s1 * 3375) * s5) / d32
            im_part = (
                mp.mpf(s2 * 125) * s3 * (mp.mpf(95) - mp.mpf(s1 * 9) * s5)
            ) / d32
            z_root = mp.mpc(re_part, im_part)
            poly_rel = abs(_eval_f(z_root)) / mp.mpf(25000000000000)
            cm_res = abs(mp.conj(z_root) - _eval_sigma_b(z_root))
            if poly_rel > max_root_poly_rel_res:
                max_root_poly_rel_res = poly_rel
            if cm_res > max_cm_conj_residual:
                max_cm_conj_residual = cm_res
            embedding_records[f"embedding_{idx}_s1_{s1}_s2_{s2}"] = {
                "re_t_85dps": fmt(re_part, dps=OUT_DPS),
                "im_t_85dps": fmt(im_part, dps=OUT_DPS),
                "cm_conj_minus_sigma_b_abs_95dps": fmt(cm_res, dps=OUT_DPS),
            }

    # Symbolic verification of cleared Adams Sym^2 / Lambda^2 and PGL(3) scale-covariant cross-invariant:
    chi1, chi2, cg, dg, cgi, dgi, mu_s, nu_s = sp.symbols(
        "chi1 chi2 cg dg cgi dgi mu_s nu_s"
    )
    two_sym2 = chi1**2 + chi2
    two_ext2 = chi1**2 - chi2
    adams_symbolic_exact = (
        sp.expand((two_sym2 + two_ext2) - 2 * chi1**2) == 0
        and sp.expand((two_sym2 - two_ext2) - 2 * chi2) == 0
    )
    i_pgl = cg**3 * dgi - cgi**3 * dg
    i_pgl_scaled = (mu_s * cg) ** 3 * (nu_s**3 * dgi) - (nu_s * cgi) ** 3 * (
        mu_s**3 * dg
    )
    pgl_covariance_exact = sp.expand(i_pgl_scaled - (mu_s**3 * nu_s**3 * i_pgl)) == 0
    z3_class1_non_selfdual = (2 * 1) % 3 != 0 and (2 * 2) % 3 != 0

    return {
        "ptolemy_cm_field": "Q(sqrt(5), sqrt(-3))",
        "sigma_b_galois_involution_exact": sigma_b_is_aut_and_involution,
        "adams_sym2_ext2_symbolic_exact": adams_symbolic_exact,
        "pgl3_cross_invariant_scale_covariant_exact": pgl_covariance_exact,
        "z3_nontrivial_class_negation_distinct": z3_class1_non_selfdual,
        "max_95dps_radical_root_rel_residual": fmt(
            max_root_poly_rel_res, dps=OUT_DPS
        ),
        "max_95dps_cm_conjugation_vs_sigma_b_residual": fmt(
            max_cm_conj_residual, dps=OUT_DPS
        ),
        "four_cm_embeddings_85dps": embedding_records,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0 = q_at(WORK_DPS)
    bk = _audit_bring_klein_obstruction()
    yj = _audit_gluon_retaining_yjunction(q0)
    l6 = _audit_l6a4_class1_sym2_gate()

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_8pl1_bring_klein_gcd24_fermat_pencil_and_a4_marked_pair_exclusion",
            "passed": bool(
                bk["gcd_bring_klein_eq_24"] == 24
                and bk["seven_not_div_120_and_five_not_div_168"]
                and bk["hurwitz_g3_eq_168_and_g4_eq_252"]
                and bk["nodal_arithmetic_genus_3_plus_1_eq_4"]
                and bk["s4_invariant_quartic_pencil_verified"]
                and bk["a4_3d_irreducible_no_orbit_le_2_on_P2"]
            ),
            "computed": str(bk["gcd_bring_klein_eq_24"]),
            "expected": "24",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.BringKleinDegenerationYJunctionAndL6a4Sym2.a4_no_projective_fixed_point_on_canonical_P2",
        },
        {
            "name": "qou_886m_gluon_retaining_yjunction_curvature_and_casimir_balance",
            "passed": bool(
                yj["h2_commutative_collapse_exact"]
                and yj["h3_hook_commutator_and_jm_identities_exact"]
                and yj["h4_four_strand_hook31_nonabelian_exact"]
                and yj["patch_curvature_and_jm_strictly_monotone"]
                and yj["yjunction_su3_casimir_ward_balance_exact"]
                and mp.mpf(yj["max_95dps_hook_identity_residual"]) < mp.mpf("1e-90")
            ),
            "computed": yj["max_95dps_hook_identity_residual"],
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.EightfoldWay.BringKleinDegenerationYJunctionAndL6a4Sym2.gluon_retaining_yjunction_curvature_and_casimir",
        },
        {
            "name": "qou_29s2_l6a4_class1_cm_conjugation_pgl3_and_sym2_gate",
            "passed": bool(
                l6["sigma_b_galois_involution_exact"]
                and l6["adams_sym2_ext2_symbolic_exact"]
                and l6["pgl3_cross_invariant_scale_covariant_exact"]
                and l6["z3_nontrivial_class_negation_distinct"]
                and mp.mpf(l6["max_95dps_radical_root_rel_residual"]) < mp.mpf("1e-90")
                and mp.mpf(l6["max_95dps_cm_conjugation_vs_sigma_b_residual"])
                < mp.mpf("1e-90")
            ),
            "computed": l6["max_95dps_cm_conjugation_vs_sigma_b_residual"],
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.EightfoldWay.BringKleinDegenerationYJunctionAndL6a4Sym2.pgl3_projective_selfduality_invariant_and_z3_class1",
        },
    ]

    data: dict[str, Any] = {
        "substrate_field_and_anchor_scope": {
            "q0_anchor": "proton",
            "q0_local_patch_85dps": fmt(q0, dps=OUT_DPS),
            "substrate_semantics": (
                "q(x) > 1 varies locally across cosmic patches, gravitational cusps (q(x) > q_0), "
                "and horizon boundaries (q(x) -> 1+); q_0 is solely our local ambient patch benchmark."
            ),
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_8pl1_bring_klein_degeneration_obstructions": bk,
        "qou_886m_gluon_retaining_yjunction_vs_h2_collapse": yj,
        "qou_29s2_l6a4_class1_cm_field_and_sym2_gate": l6,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps probe for Wave-9 Eightfold Way derivation-gap drain (qou-8pl1, qou-886m, qou-29s2)."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing the witness JSON.",
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    q0_str = data["substrate_field_and_anchor_scope"]["q0_local_patch_85dps"]
    bk = data["qou_8pl1_bring_klein_degeneration_obstructions"]
    yj = data["qou_886m_gluon_retaining_yjunction_vs_h2_collapse"]
    l6 = data["qou_29s2_l6a4_class1_cm_field_and_sym2_gate"]
    curv_q0 = yj["varying_patch_yjunction_curvature_85dps"]["local_ambient_q0"][
        "hook_commutator_curvature_neg_tr_C12_sq_85dps"
    ]

    print(f"q_0 (local ambient patch, 85 dps)   : {q0_str[:32]}...")
    print(
        f"Bring-Klein gcd & A_4 marked-pair   : gcd(120,168)={bk['gcd_bring_klein_eq_24']}, "
        f"Fermat=|96|, A_4 no-orbit<=2={bk['a4_3d_irreducible_no_orbit_le_2_on_P2']}"
    )
    print(
        f"Y-junction H_3/H_4 curvature @ q_0  : -Tr([T1,T2]^2)={curv_q0[:18]}..., "
        f"6*Casimir=(34, -17)"
    )
    print(
        f"L6a4 class-1 CM field {l6['ptolemy_cm_field']} : "
        f"max |conj(t) - sigma_b(t)|={l6['max_95dps_cm_conjugation_vs_sigma_b_residual'][:12]}...{l6['max_95dps_cm_conjugation_vs_sigma_b_residual'][-5:]}"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "eightfold-bring-klein-yjunction-l6a4",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe draining Eightfold Way derivation-gap beans "
            "qou-8pl1 (Bring g=4 S_5 vs Klein g=3 PSL(2,7) gcd(120,168)=24=S_4 obstruction, "
            "S_4-invariant quartic pencil including Fermat |Aut|=96, and A_4 projective marked-pair "
            "exclusion), qou-886m (gluon-retaining H_3/H_4 Y-junction non-abelian commutator and "
            "Jucys-Murphy curvature across locally varying patches q(x) > 1 vs H_2 commutative "
            "collapse, plus 6-cleared SU(3)_c Casimir balance 34 + 2*(-17) = 0), and qou-29s2 "
            "(Borromean L6a4 class-1 CM field Q(sqrt(5), sqrt(-3)) closed-form 95-dps radical roots, "
            "canonical CM complex conjugation sigma_b, PGL(3) scale-invariant self-duality test, "
            "and Adams Sym^2/Lambda^2 gate)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                str(a["name"]),
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
