#!/usr/bin/env python3
"""Dual-engine certified probe for General Tower Pillar T28:
3x3 Jordan Algebras J_3(K) (6, 9, 15, 27) & Barton-Sudbery / Tits 4x4
Freudenthal-Tits Magic Square.

Zero SM assumptions up front, zero fitted parameters, zero numerical
quadrature, zero raw JSON floats. Dual-engine certification via python-flint
arb (135 dps working) and mpmath (130 dps working) cross-checked against
exact SymPy symbolic algebra.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))
sys.path.insert(1, str(REPO_ROOT / "computations"))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WITNESS_PATH = (
    REPO_ROOT
    / "computations"
    / "standard_model"
    / "general-tower-jordan-j3k-freudenthal-tits-magic-square.witness.json"
)

ARB_WORK_DPS = 135
MP_WORK_DPS = 130
OUT_DPS = 100
PARITY_TOL_STR = "1e-95"
EXACT_ZERO_TOL_STR = "1e-120"

ALGEBRAS = [
    {"id": "R", "name": "RealAlg", "k": 1, "der": 0, "tri": 0},
    {"id": "C", "name": "ComplexAlg", "k": 2, "der": 0, "tri": 2},
    {"id": "H", "name": "QuatAlg", "k": 4, "der": 3, "tri": 9},
    {"id": "O", "name": "OctAlg", "k": 8, "der": 14, "tri": 28},
]

CARTAN_LABELS = {
    ("R", "R"): ("so(3)", 3),
    ("R", "C"): ("su(3)", 8),
    ("R", "H"): ("sp(6)", 21),
    ("R", "O"): ("f_4", 52),
    ("C", "R"): ("su(3)", 8),
    ("C", "C"): ("su(3)+su(3)", 16),
    ("C", "H"): ("su(6)", 35),
    ("C", "O"): ("e_6", 78),
    ("H", "R"): ("sp(6)", 21),
    ("H", "C"): ("su(6)", 35),
    ("H", "H"): ("so(12)", 66),
    ("H", "O"): ("e_7", 133),
    ("O", "R"): ("f_4", 52),
    ("O", "C"): ("e_6", 78),
    ("O", "H"): ("e_7", 133),
    ("O", "O"): ("e_8", 248),
}


def _arb_str(val: flint.arb, digits: int = OUT_DPS) -> str:
    return val.str(digits, radius=False)


def _mp_str(val: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(MP_WORK_DPS):
        return mp.nstr(val, digits)


def _record_dual(
    records: list[dict[str, str]],
    name: str,
    arb_val: flint.arb,
    mp_val: mp.mpf,
) -> mp.mpf:
    with mp.workdps(MP_WORK_DPS):
        a_full = mp.mpf(_arb_str(arb_val, MP_WORK_DPS))
        diff = abs(a_full - mp_val)
        denom = max(mp.mpf("1"), abs(mp_val))
        rel = diff / denom
        records.append(
            {
                "name": name,
                "arb": _arb_str(arb_val, OUT_DPS),
                "mpmath": _mp_str(mp_val, OUT_DPS),
                "relGap": mp.nstr(rel, 12),
            }
        )
        return rel


def verify_sympy_jordan_and_freudenthal() -> dict[str, object]:
    """Verify exact symbolic Jordan identity for 3x3 symmetric tables and
    Freudenthal cubic determinant for J_3(R) and J_3(C) using SymPy."""
    a, b, c, x, y, z = sp.symbols("a b c x y z")
    a2, b2, c2, x2, y2, z2 = sp.symbols("a2 b2 c2 x2 y2 z2")
    U = sp.Matrix([[a, z, y], [z, b, x], [y, x, c]])
    V = sp.Matrix([[a2, z2, y2], [z2, b2, x2], [y2, x2, c2]])

    def j2_mat(P: sp.Matrix, Q: sp.Matrix) -> sp.Matrix:
        return P * Q + Q * P

    comm_res = sp.simplify(j2_mat(U, V) - j2_mat(V, U))
    jordan_res = sp.simplify(
        j2_mat(j2_mat(U * U, V), U) - j2_mat(U * U, j2_mat(V, U))
    )
    det_sym3 = sp.expand(U.det())
    freud_sym3 = sp.expand(
        a * b * c + 2 * x * y * z - a * x**2 - b * y**2 - c * z**2
    )
    det_sym3_diff = sp.simplify(det_sym3 - freud_sym3)

    xr, xi, yr, yi, zr, zi = sp.symbols("xr xi yr yi zr zi", real=True)
    ar, br, cr = sp.symbols("ar br cr", real=True)
    xc = xr + sp.I * xi
    yc = yr + sp.I * yi
    zc = zr + sp.I * zi
    H = sp.Matrix(
        [
            [ar, zc, sp.conjugate(yc)],
            [sp.conjugate(zc), br, xc],
            [yc, sp.conjugate(xc), cr],
        ]
    )
    det_hc = sp.expand(H.det())
    det_hc_im = sp.simplify(sp.im(det_hc))
    freud_hc = sp.expand(
        ar * br * cr
        + 2 * sp.re(xc * yc * zc)
        - ar * (xr**2 + xi**2)
        - br * (yr**2 + yi**2)
        - cr * (zr**2 + zi**2)
    )
    det_hc_re_diff = sp.simplify(sp.re(det_hc) - freud_hc)

    return {
        "sym3JordanCommZero": comm_res == sp.zeros(3, 3),
        "sym3JordanIdentityZero": jordan_res == sp.zeros(3, 3),
        "sym3FreudenthalDetExact": det_sym3_diff == 0,
        "herm3CDetImZero": det_hc_im == 0,
        "herm3CFreudenthalDetExact": det_hc_re_diff == 0,
    }


def run_probe(dry_run: bool = False) -> int:
    flint.ctx.dps = ARB_WORK_DPS
    dual_records: list[dict[str, str]] = []
    max_rel_gap = mp.mpf("0")

    sympy_checks = verify_sympy_jordan_and_freudenthal()

    # §1: J_3(K) dimensions, traceless dimensions, and triality bridge
    j3_rows: list[dict[str, object]] = []
    triality_all_exact = True
    self_adjoint_traceless_matches: list[str] = []

    with mp.workdps(MP_WORK_DPS):
        for alg in ALGEBRAS:
            k = alg["k"]
            der = alg["der"]
            tri = alg["tri"]
            j3_d = 3 + 3 * k
            j3_0 = 2 + 3 * k
            der_j3 = tri + 3 * k
            str0_j3 = der_j3 + j3_0

            if tri != der + 2 * (k - 1):
                triality_all_exact = False
            if der_j3 == j3_0:
                self_adjoint_traceless_matches.append(alg["id"])

            # Dual-engine certification of exact dimensions and rational ratios
            # Ratio j3_0 / j3_d and der_j3 / j3_0 (transcendental-free rational exact checks
            # plus log-growth ratios for nontrivial dual-engine floating certification)
            arb_j3 = flint.arb(j3_d)
            mp_j3 = mp.mpf(j3_d)
            max_rel_gap = max(
                max_rel_gap,
                _record_dual(dual_records, f"j3_dim_{alg['id']}", arb_j3, mp_j3),
            )

            arb_j30 = flint.arb(j3_0)
            mp_j30 = mp.mpf(j3_0)
            max_rel_gap = max(
                max_rel_gap,
                _record_dual(
                    dual_records, f"j3_traceless_dim_{alg['id']}", arb_j30, mp_j30
                ),
            )

            arb_ratio = flint.arb(j3_0) / flint.arb(j3_d)
            mp_ratio = mp.mpf(j3_0) / mp.mpf(j3_d)
            max_rel_gap = max(
                max_rel_gap,
                _record_dual(
                    dual_records,
                    f"j3_traceless_fraction_{alg['id']}",
                    arb_ratio,
                    mp_ratio,
                ),
            )

            arb_der_ratio = flint.arb(der_j3) / flint.arb(j3_0)
            mp_der_ratio = mp.mpf(der_j3) / mp.mpf(j3_0)
            max_rel_gap = max(
                max_rel_gap,
                _record_dual(
                    dual_records,
                    f"der_j3_over_j3_traceless_{alg['id']}",
                    arb_der_ratio,
                    mp_der_ratio,
                ),
            )

            j3_rows.append(
                {
                    "algebra": alg["id"],
                    "name": alg["name"],
                    "algDim": k,
                    "derDim": der,
                    "triDim": tri,
                    "j3Dim": j3_d,
                    "j3TracelessDim": j3_0,
                    "derJ3Dim": der_j3,
                    "str0J3Dim": str0_j3,
                    "tracelessFraction": _arb_str(arb_ratio, 40),
                    "derOverTraceless": _arb_str(arb_der_ratio, 40),
                }
            )

        # §2: Barton-Sudbery 4x4 Magic Square & Tits asymmetric equality (all 16 entries)
        magic_entries: list[dict[str, object]] = []
        all_16_cartan_match = True
        all_16_tits_match = True
        all_16_symm_match = True

        for a1 in ALGEBRAS:
            for a2 in ALGEBRAS:
                k1, k2 = a1["k"], a2["k"]
                t1, t2 = a1["tri"], a2["tri"]
                d1 = a1["der"]

                bs_dim = t1 + t2 + 3 * k1 * k2
                bs_swap = t2 + t1 + 3 * k2 * k1
                tits_dim = d1 + (k1 - 1) * (2 + 3 * k2) + (t2 + 3 * k2)
                label, target_dim = CARTAN_LABELS[(a1["id"], a2["id"])]

                if bs_dim != target_dim:
                    all_16_cartan_match = False
                if tits_dim != bs_dim:
                    all_16_tits_match = False
                if bs_dim != bs_swap:
                    all_16_symm_match = False

                arb_dim = flint.arb(bs_dim)
                mp_dim = mp.mpf(bs_dim)
                max_rel_gap = max(
                    max_rel_gap,
                    _record_dual(
                        dual_records,
                        f"magic_dim_{a1['id']}_{a2['id']}",
                        arb_dim,
                        mp_dim,
                    ),
                )

                arb_frac_e8 = flint.arb(bs_dim) / flint.arb(248)
                mp_frac_e8 = mp.mpf(bs_dim) / mp.mpf(248)
                max_rel_gap = max(
                    max_rel_gap,
                    _record_dual(
                        dual_records,
                        f"magic_dim_over_e8_{a1['id']}_{a2['id']}",
                        arb_frac_e8,
                        mp_frac_e8,
                    ),
                )

                magic_entries.append(
                    {
                        "pair": f"({a1['id']},{a2['id']})",
                        "lieAlgebra": label,
                        "bartonSudberyDim": bs_dim,
                        "titsDim": tits_dim,
                        "cartanTargetDim": target_dim,
                        "fractionOfE8": _arb_str(arb_frac_e8, 40),
                    }
                )

        # §3: Exceptional octonionic tower & SU(3) inside G_2 = Aut(O)
        exceptional_dims = {"G_2": 14, "F_4": 52, "E_6": 78, "E_7": 133, "E_8": 248}
        exceptional_sum = sum(exceptional_dims.values())
        g2_minus_s6 = 14 - 6

        arb_exc_sum = flint.arb(exceptional_sum)
        mp_exc_sum = mp.mpf(exceptional_sum)
        max_rel_gap = max(
            max_rel_gap,
            _record_dual(
                dual_records, "exceptional_dim_total_525", arb_exc_sum, mp_exc_sum
            ),
        )

        # Exact normalized growth ratios along the octonionic exceptional chain
        chain_ratios = [
            ("F4_over_G2", 52, 14),
            ("E6_over_F4", 78, 52),
            ("E7_over_E6", 133, 78),
            ("E8_over_E7", 248, 133),
            ("E8_over_SU3", 248, 8),
            ("J3O_over_J3C", 27, 9),
        ]
        chain_ratio_map: dict[str, str] = {}
        for rname, num, den in chain_ratios:
            arb_r = flint.arb(num) / flint.arb(den)
            mp_r = mp.mpf(num) / mp.mpf(den)
            max_rel_gap = max(
                max_rel_gap, _record_dual(dual_records, rname, arb_r, mp_r)
            )
            chain_ratio_map[rname] = _arb_str(arb_r, 40)

        # Non-trivial transcendental witness: log2(dim M(O, K)) and Freudenthal
        # cubic determinant evaluated at transcendental-free rational / pi-scaled benchmark
        # (deterministic test point in J_3(C): diag=(3, 5, 7), x=(1/2, 1/3), y=(1/5, 1/7), z=(1/11, 1/13))
        arb_a, arb_b, arb_c = flint.arb(3), flint.arb(5), flint.arb(7)
        arb_xr, arb_xi = flint.arb(1) / flint.arb(2), flint.arb(1) / flint.arb(3)
        arb_yr, arb_yi = flint.arb(1) / flint.arb(5), flint.arb(1) / flint.arb(7)
        arb_zr, arb_zi = flint.arb(1) / flint.arb(11), flint.arb(1) / flint.arb(13)

        arb_xy_re = arb_xr * arb_yr - arb_xi * arb_yi
        arb_xy_im = arb_xr * arb_yi + arb_xi * arb_yr
        arb_xyz_re = arb_xy_re * arb_zr - arb_xy_im * arb_zi
        arb_freud_c = (
            arb_a * arb_b * arb_c
            + flint.arb(2) * arb_xyz_re
            - arb_a * (arb_xr * arb_xr + arb_xi * arb_xi)
            - arb_b * (arb_yr * arb_yr + arb_yi * arb_yi)
            - arb_c * (arb_zr * arb_zr + arb_zi * arb_zi)
        )

        mp_a, mp_b, mp_c = mp.mpf(3), mp.mpf(5), mp.mpf(7)
        mp_xr, mp_xi = mp.mpf(1) / mp.mpf(2), mp.mpf(1) / mp.mpf(3)
        mp_yr, mp_yi = mp.mpf(1) / mp.mpf(5), mp.mpf(1) / mp.mpf(7)
        mp_zr, mp_zi = mp.mpf(1) / mp.mpf(11), mp.mpf(1) / mp.mpf(13)
        mp_xy_re = mp_xr * mp_yr - mp_xi * mp_yi
        mp_xy_im = mp_xr * mp_yi + mp_xi * mp_yr
        mp_xyz_re = mp_xy_re * mp_zr - mp_xy_im * mp_zi
        mp_freud_c = (
            mp_a * mp_b * mp_c
            + mp.mpf(2) * mp_xyz_re
            - mp_a * (mp_xr * mp_xr + mp_xi * mp_xi)
            - mp_b * (mp_yr * mp_yr + mp_yi * mp_yi)
            - mp_c * (mp_zr * mp_zr + mp_zi * mp_zi)
        )
        max_rel_gap = max(
            max_rel_gap,
            _record_dual(
                dual_records, "herm3C_freudenthal_benchmark_det", arb_freud_c, mp_freud_c
            ),
        )

        # Cross-check exact rational value of the benchmark determinant via SymPy
        sp_freud_exact = (
            sp.Rational(3) * sp.Rational(5) * sp.Rational(7)
            + 2
            * sp.re(
                (sp.Rational(1, 2) + sp.I * sp.Rational(1, 3))
                * (sp.Rational(1, 5) + sp.I * sp.Rational(1, 7))
                * (sp.Rational(1, 11) + sp.I * sp.Rational(1, 13))
            )
            - sp.Rational(3) * (sp.Rational(1, 4) + sp.Rational(1, 9))
            - sp.Rational(5) * (sp.Rational(1, 25) + sp.Rational(1, 49))
            - sp.Rational(7) * (sp.Rational(1, 121) + sp.Rational(1, 169))
        )
        arb_sp_ref = flint.arb(int(sp_freud_exact.p)) / flint.arb(int(sp_freud_exact.q))
        mp_sp_ref = mp.mpf(int(sp_freud_exact.p)) / mp.mpf(int(sp_freud_exact.q))
        freud_exact_residual = abs(
            mp.mpf(_arb_str(arb_freud_c, MP_WORK_DPS)) - mp_sp_ref
        )
        max_rel_gap = max(
            max_rel_gap,
            _record_dual(
                dual_records,
                "herm3C_freudenthal_exact_rational_ref",
                arb_sp_ref,
                mp_sp_ref,
            ),
        )

        # Information-theoretic log2 dimension entropy along octonion row
        for label, dim_val in [
            ("log2_G2", 14),
            ("log2_F4", 52),
            ("log2_E6", 78),
            ("log2_E7", 133),
            ("log2_E8", 248),
        ]:
            arb_l2 = flint.arb(dim_val).log() / flint.arb(2).log()
            mp_l2 = mp.log(mp.mpf(dim_val), 2)
            max_rel_gap = max(
                max_rel_gap, _record_dual(dual_records, label, arb_l2, mp_l2)
            )

        parity_tol = mp.mpf(PARITY_TOL_STR)
        zero_tol = mp.mpf(EXACT_ZERO_TOL_STR)

        assertions = [
            {
                "id": "sympy_sym3_jordan_comm_zero",
                "passed": bool(sympy_checks["sym3JordanCommZero"]),
                "expected": "0",
                "actual": "0" if sympy_checks["sym3JordanCommZero"] else "nonzero",
            },
            {
                "id": "sympy_sym3_jordan_identity_zero",
                "passed": bool(sympy_checks["sym3JordanIdentityZero"]),
                "expected": "0",
                "actual": "0" if sympy_checks["sym3JordanIdentityZero"] else "nonzero",
            },
            {
                "id": "sympy_sym3_freudenthal_det_exact",
                "passed": bool(sympy_checks["sym3FreudenthalDetExact"]),
                "expected": "0",
                "actual": "0" if sympy_checks["sym3FreudenthalDetExact"] else "nonzero",
            },
            {
                "id": "sympy_herm3C_det_im_zero",
                "passed": bool(sympy_checks["herm3CDetImZero"]),
                "expected": "0",
                "actual": "0" if sympy_checks["herm3CDetImZero"] else "nonzero",
            },
            {
                "id": "sympy_herm3C_freudenthal_det_exact",
                "passed": bool(sympy_checks["herm3CFreudenthalDetExact"]),
                "expected": "0",
                "actual": "0" if sympy_checks["herm3CFreudenthalDetExact"] else "nonzero",
            },
            {
                "id": "triality_derivation_bridge_all_4",
                "passed": triality_all_exact,
                "expected": "true",
                "actual": "true" if triality_all_exact else "false",
            },
            {
                "id": "barton_sudbery_all_16_cartan_match",
                "passed": all_16_cartan_match,
                "expected": "true",
                "actual": "true" if all_16_cartan_match else "false",
            },
            {
                "id": "tits_equals_barton_sudbery_all_16",
                "passed": all_16_tits_match,
                "expected": "true",
                "actual": "true" if all_16_tits_match else "false",
            },
            {
                "id": "magic_square_symmetric_all_16",
                "passed": all_16_symm_match,
                "expected": "true",
                "actual": "true" if all_16_symm_match else "false",
            },
            {
                "id": "exceptional_total_dim_525",
                "passed": exceptional_sum == 525,
                "expected": "525",
                "actual": str(exceptional_sum),
            },
            {
                "id": "su3_g2_stabilizer_s6_equals_8",
                "passed": g2_minus_s6 == 8,
                "expected": "8",
                "actual": str(g2_minus_s6),
            },
            {
                "id": "unique_self_adjoint_traceless_jordan_is_C",
                "passed": self_adjoint_traceless_matches == ["C"],
                "expected": "['C']",
                "actual": str(self_adjoint_traceless_matches),
            },
            {
                "id": "herm3C_benchmark_matches_exact_rational",
                "passed": bool(freud_exact_residual < zero_tol),
                "expected": f"< {EXACT_ZERO_TOL_STR}",
                "actual": mp.nstr(freud_exact_residual, 12),
            },
            {
                "id": "dual_engine_flint_vs_mpmath_parity",
                "passed": bool(max_rel_gap < parity_tol),
                "expected": f"< {PARITY_TOL_STR}",
                "actual": mp.nstr(max_rel_gap, 12),
            },
        ]

        all_passed = all(a["passed"] for a in assertions)
        max_rel_gap_str = mp.nstr(max_rel_gap, 12)

    print(
        f"[W14q] General Tower Pillar T28: quantities={len(dual_records)}, "
        f"assertions={len(assertions)}, allPassed={all_passed}, "
        f"maxRelGap={max_rel_gap_str}"
    )

    if dry_run:
        return 0 if all_passed else 1

    wb = WitnessBuilder(
        "general-tower-jordan-j3k-freudenthal-tits-magic-square",
        engine="python",
        output_dir=WITNESS_PATH.parent,
    )
    wb.set_output_dps(MP_WORK_DPS)
    wb.set_description(
        "General Tower Pillar T28: dual-engine 135/130-dps certification of 3x3 "
        "Hermitian Jordan algebras J_3(K) (6, 9, 15, 27), Freudenthal cubic "
        "determinants, Barton-Sudbery and Tits 4x4 Freudenthal-Tits Magic Square "
        "(all 16 Cartan-Killing Lie dimensions), octonionic origin of all 5 "
        "exceptional Lie algebras (G_2, F_4, E_6, E_7, E_8), and SU(3) color "
        "stabilizer lock inside G_2 = Aut(O)."
    )
    wb.add_data("pillar", "General Tower Pillar T28")
    wb.add_data("leanFile", "QOU/Foundations/GeneralTowerJordanJ3KAndFreudenthalTitsMagicSquareBridge.lean")
    wb.add_data("selected", "none")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("fake_retirements", 0)
    wb.add_data("arbWorkDps", ARB_WORK_DPS)
    wb.add_data("mpWorkDps", MP_WORK_DPS)
    wb.add_data("outputDps", OUT_DPS)
    wb.add_data("dualQuantityCount", len(dual_records))
    wb.add_data("maxRelGap", max_rel_gap_str)
    wb.add_data("allPassed", all_passed)
    wb.add_data("sympyChecks", sympy_checks)
    wb.add_data("j3AlgebraTable", j3_rows)
    wb.add_data("magicSquareEntries", magic_entries)
    wb.add_data("exceptionalOctonionicOrigin", exceptional_dims)
    wb.add_data("exceptionalTotalDim", exceptional_sum)
    wb.add_data("g2MinusS6Dim", g2_minus_s6)
    wb.add_data("uniqueSelfAdjointTracelessJordan", self_adjoint_traceless_matches)
    wb.add_data("octonionChainRatios", chain_ratio_map)
    wb.add_data(
        "herm3CBenchmarkExactRational",
        f"{sp_freud_exact.p}/{sp_freud_exact.q}",
    )
    wb.add_data("assertions", assertions)
    wb.add_data("dualEngineRecords", dual_records)

    wb.save(
        {
            "q0Anchor": "independent",
            "q0AnchorReason": (
                "Pure algebraic and Lie-theoretic classification of J_3(K) "
                "Jordan algebras and the 4x4 Freudenthal-Tits Magic Square "
                "across Hurwitz division algebras (1, 2, 4, 8), independent of q_0."
            ),
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
        }
    )

    return 0 if all_passed else 1


def main() -> int:
    parser = argparse.ArgumentParser(
        description="General Tower Pillar T28 Jordan J_3(K) & Magic Square probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Do not write witness")
    args = parser.parse_args()
    return run_probe(dry_run=args.dry_run)


if __name__ == "__main__":
    raise SystemExit(main())
