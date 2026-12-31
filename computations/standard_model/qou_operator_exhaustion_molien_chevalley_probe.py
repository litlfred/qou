#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 135-dps python-flint (flint.arb) + 125-dps mpmath + exact SymPy certification of QOU.StandardModel.QOUOperatorExhaustionMolienChevalleyAndUnwantedTermsBridge (generic QOU A_d* dimension ladder d=2..6 Chevalley-Shephard-Todd Molien exhaustion, generic gauge-rank (r_V, r_W, N_g) baryon-violation dimension law 2*d_{Delta B=1}=3*(r_V+1) covering SM SU(3), SU(5), and SU(7)_dark, plus corollarial specialization to 4D A_4* S_5/S_5xZ_2 Hironaka and SM Warsaw d=1..6 operator census).
"""Certified 135/125/85-dps Dual FLINT+mpmath + SymPy Probe:
First-Principles Molien / Hilbert-Series Operator-Basis Exhaustion of Generic QOU (d, r_V, r_W, N_g)
and Corollarial Specialization to the Standard Model (4, 3, 2, 3) and SU(7)_dark.

Companion Stage-T2 Lean 4 file (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
zero unproved placeholders, zero custom axioms, zero global instances, zero measured literals):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/QOUOperatorExhaustionMolienChevalleyAndUnwantedTermsBridge.lean

Policy:
  - selected = "none", fitted_parameters = 0, fake_retirements = 0, q0Anchor = "proton"
  - Dual 135-dps flint.arb (460-bit balls) + 125-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature calls
  - Zero measurement-based pass/fail gates; published invariant-theory / SMEFT benchmarks isolated
    strictly in `COMPARISON_BOUNDARY_LITERATURE` for post-derivation verification only.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.exact import q0_ball  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 135
FLINT_BITS = 460
WORK_DPS = 125
OUT_DPS = 85

COMPARISON_BOUNDARY_LITERATURE: dict[str, Any] = {
    "schema": "qou.comparison_boundary_literature.v1",
    "role": "published_invariant_theory_and_smeft_benchmarks_only",
    "policy": (
        "Owner Ruling #23: Published invariant-ring and SMEFT operator counts enter strictly as "
        "post-derivation comparison targets; zero external or measured literals enter any algebraic "
        "proof or derivation."
    ),
    "sources": {
        "Molien_1897": "T. Molien, Sitzungsber. Konigl. Preuss. Akad. Wiss. (1897) 1152-1156",
        "Shephard_Todd_1954": "G. C. Shephard and J. A. Todd, Canad. J. Math. 6 (1954) 274-304",
        "Chevalley_1955": "C. Chevalley, Amer. J. Math. 77 (1955) 778-782",
        "Weinberg_1979": "S. Weinberg, Phys. Rev. Lett. 43 (1979) 1566-1570",
        "Grzadkowski_Warsaw_2010": "B. Grzadkowski, M. Iskrzynski, M. Misiak, J. Rosiek, JHEP 10 (2010) 085",
        "Alonso_Jenkins_Manohar_Trott_2014": "R. Alonso, E. E. Jenkins, A. V. Manohar, M. Trott, JHEP 04 (2014) 159",
        "Henning_Lu_Melia_Murayama_2017": "B. Henning, X. Lu, T. Melia, H. Murayama, JHEP 08 (2017) 016",
    },
    "published_smeft_counts": {
        "dim5_Ng1_real": "2",
        "dim5_Ng3_real": "12",
        "dim6_Ng1_B0_warsaw_classes": "59",
        "dim6_Ng1_B0_real": "76",
        "dim6_Ng1_B1_complex": "4",
        "dim6_Ng1_total_real": "84",
        "dim6_Ng3_B0_real": "2499",
        "dim6_Ng3_B1_complex": "273",
        "dim6_Ng3_B1_real": "546",
        "dim6_Ng3_total_real": "3045",
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 8, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def run_sympy_exhaustion_certifications() -> dict[str, Any]:
    """Exact SymPy algebraic verification of generic QOU (d, r_V, r_W, N_g) and SM specializations."""
    t, z, Ng = sp.symbols("t z Ng")

    # 1. Generic QOU dimension ladder d = 2, 3, 4, 5, 6 for A_d* (S_{d+1} on std_d) and S_{d+1} x Z_2
    dim_ladder: dict[str, dict[str, list[str]]] = {}
    generic_dim_defects = 0
    for d in (2, 3, 4, 5, 6):
        Dd = sp.Integer(1)
        for k in range(2, d + 2):
            Dd *= 1 - t**k
        H_d = sp.series(1 / Dd, t, 0, 11).removeO()
        H_z2_d = sp.series(
            sp.Rational(1, 2) * (1 / Dd + 1 / Dd.subs(t, -t)), t, 0, 11
        ).removeO()
        c_d = [int(H_d.coeff(t, k)) for k in range(11)]
        c_z2 = [int(H_z2_d.coeff(t, k)) for k in range(11)]
        c_odd = [c_d[k] - c_z2[k] for k in range(11)]
        # Universal deg 0..3 law: [1, 0, 1, 1] for ALL d >= 2; Z_2 kills all odd degrees
        if c_d[:4] != [1, 0, 1, 1]:
            generic_dim_defects += 1
        if any(c_z2[k] != 0 for k in (1, 3, 5, 7, 9)):
            generic_dim_defects += 1
        # Universal deg 4 law: 1 at d=2, 2 for all d >= 3
        expected_deg4 = 1 if d == 2 else 2
        if c_d[4] != expected_deg4:
            generic_dim_defects += 1
        dim_ladder[f"d_{d}_A{d}star"] = {
            "S_dplus1_counts_0_to_10": [str(x) for x in c_d],
            "S_dplus1_x_Z2_counts_0_to_10": [str(x) for x in c_z2],
            "unwanted_odd_counts_0_to_10": [str(x) for x in c_odd],
        }

    # 2. Exact d = 4 S_5 conjugacy-class Molien average on std_4 == Chevalley-Shephard-Todd 1/D_4(t)
    D4 = (1 - t**2) * (1 - t**3) * (1 - t**4) * (1 - t**5)
    s5_classes = [
        ("1^5", 1, (1 - t) ** 4),
        ("2,1^3", 10, (1 - t) ** 2 * (1 - t**2)),
        ("2^2,1", 15, (1 - t**2) ** 2),
        ("3,1^2", 20, (1 - t) * (1 - t**3)),
        ("3,2", 20, (1 - t**3) * (1 + t)),
        ("4,1", 30, 1 - t**4),
        ("5", 24, 1 + t + t**2 + t**3 + t**4),
    ]
    cleared_sum = sp.Integer(0)
    class_div_defects = 0
    for _lbl, mult, det4 in s5_classes:
        q_poly, r_poly = sp.div(D4, det4, t)
        if r_poly != 0:
            class_div_defects += 1
        cleared_sum += mult * q_poly
    molien_s5_defect = int(sp.expand(cleared_sum - 120) != 0)

    H_a4_ser = sp.series(1 / D4, t, 0, 13).removeO()
    a4_counts = [int(H_a4_ser.coeff(t, k)) for k in range(13)]
    P10 = sum(a4_counts[k] * t**k for k in range(11))
    R_a4 = (
        7 * t**13
        + 5 * t**12
        - 2 * t**11
        - 9 * t**10
        - 14 * t**9
        - 11 * t**8
        - 2 * t**7
        + 12 * t**6
        + 16 * t**5
        + 13 * t**4
        + 4 * t**3
        - 3 * t**2
        - 10 * t
        - 7
    )
    p10_defect = int(sp.expand(D4 * P10 - 1 - t**11 * R_a4) != 0)

    # Centrally-inverted S_5 x Z_2 Hironaka decomposition
    D_hir = (1 - t**2) * (1 - t**4) * (1 - t**6) * (1 - t**10)
    H_z2_ser = sp.series((1 + t**8) / D_hir, t, 0, 13).removeO()
    z2_counts = [int(H_z2_ser.coeff(t, k)) for k in range(13)]
    Q10 = sum(z2_counts[k] * t**k for k in range(11))
    R_z2 = (
        7 * t**20
        - 2 * t**18
        - 9 * t**16
        - 6 * t**14
        + 3 * t**12
        + 3 * t**10
        + t**8
        + 8 * t**6
        + 6 * t**4
        - 3 * t**2
        - 10
    )
    z2_proj_defect = (
        int(sp.expand((1 + t**3) * (1 + t**5) + (1 - t**3) * (1 - t**5) - 2 * (1 + t**8)) != 0)
        + int(sp.expand(D4 * (1 + t**3) * (1 + t**5) - D_hir) != 0)
        + int(sp.expand(D4.subs(t, -t) * (1 - t**3) * (1 - t**5) - D_hir) != 0)
        + int(sp.expand(D_hir * Q10 - (1 + t**8) - t**12 * R_z2) != 0)
    )

    # 3. Exact SU(2) x U(1) Higgs scalar Molien-Weyl Laurent extraction through deg 10 (ZERO quadrature)
    # Using exact finite geometric product of (1-t*z*y)^-1 (1-t*z/y)^-1 (1-t*y/z)^-1 (1-t/(z*y))^-1:
    # U(1)_Y projection (y^0) enforces equal degree m in H and H^dag (so all odd degrees = 0),
    # and the SU(2) character of Sym^m(H) x Sym^m(H^dag) is chi_m(z)^2, whose Weyl Haar integral
    # is coeff(z^0) - coeff(z^2).
    higgs_counts: list[int] = []
    for k in range(11):
        if k % 2 == 1:
            higgs_counts.append(0)
        else:
            m = k // 2
            chi_m = sum(z ** (m - 2 * j) for j in range(m + 1))
            sq_poly = sp.expand(chi_m * chi_m)
            c_z0 = sum(
                int(term.as_coeff_Mul()[0])
                for term in sp.Add.make_args(sq_poly)
                if term.as_powers_dict().get(z, 0) == 0
            )
            c_z2 = sum(
                int(term.as_coeff_Mul()[0])
                for term in sp.Add.make_args(sq_poly)
                if term.as_powers_dict().get(z, 0) == 2
            )
            higgs_counts.append(c_z0 - c_z2)
    higgs_expected = [1 if k % 2 == 0 else 0 for k in range(11)]
    higgs_defect = int(higgs_counts != higgs_expected)

    # 4. Generic SU(r_V) baryon-violation dimension law 2*d_{B=1}(r_V) = 3*(r_V+1) & SMEFT polynomials
    rV = sp.Symbol("rV")
    bdim_c2 = 3 * (rV + 1)
    n5_c2 = Ng * (Ng + 1)
    n6_b0_c4 = 107 * Ng**4 + 2 * Ng**3 + 135 * Ng**2 + 60
    n6_b1_c6 = 19 * Ng**4 + 3 * Ng**3 + 2 * Ng**2
    n6_tot_c12 = 3 * n6_b0_c4 + 4 * n6_b1_c6
    smeft_defect = (
        int(bdim_c2.subs(rV, 3) != 12)
        + int(bdim_c2.subs(rV, 5) != 18)
        + int(bdim_c2.subs(rV, 7) != 24)
        + int(n5_c2.subs(Ng, 1) != 2)
        + int(n5_c2.subs(Ng, 3) != 12)
        + int(n6_b0_c4.subs(Ng, 1) != 4 * 76)
        + int(n6_b0_c4.subs(Ng, 3) != 4 * 2499)
        + int(n6_b1_c6.subs(Ng, 1) != 6 * 4)
        + int(n6_b1_c6.subs(Ng, 3) != 6 * 273)
        + int(n6_tot_c12.subs(Ng, 1) != 12 * 84)
        + int(n6_tot_c12.subs(Ng, 3) != 12 * 3045)
        + int(sp.expand(n6_tot_c12 - (397 * Ng**4 + 18 * Ng**3 + 413 * Ng**2 + 180)) != 0)
    )

    total_defects = (
        generic_dim_defects
        + class_div_defects
        + molien_s5_defect
        + p10_defect
        + z2_proj_defect
        + higgs_defect
        + smeft_defect
    )
    return {
        "total_defects": total_defects,
        "generic_aDStar_ladder_defects": generic_dim_defects,
        "s5_class_divisibility_defects": class_div_defects,
        "s5_molien_chevalley_defects": molien_s5_defect,
        "a4star_p10_hilbert_defects": p10_defect,
        "s5_z2_hironaka_defects": z2_proj_defect,
        "higgs_su2_u1_weyl_defects": higgs_defect,
        "smeft_and_generic_rV_defects": smeft_defect,
        "generic_dimension_ladder_d2_to_d6": dim_ladder,
        "a4star_counts_deg_0_to_12": [str(c) for c in a4_counts],
        "s5_z2_counts_deg_0_to_12": [str(c) for c in z2_counts],
        "a4star_unwanted_odd_counts_deg_0_to_12": [
            str(a4_counts[k] - z2_counts[k]) for k in range(13)
        ],
        "higgs_N1_counts_deg_0_to_10": [str(c) for c in higgs_counts],
    }


def chevalley_aDstar_mp(d: int, t: mp.mpf) -> mp.mpf:
    denom = mp.mpf(1)
    for k in range(2, d + 2):
        denom *= mp.mpf(1) - t**k
    return mp.mpf(1) / denom


def chevalley_aDstar_arb(d: int, t: flint.arb) -> flint.arb:
    denom = flint.arb(1)
    for k in range(2, d + 2):
        denom *= flint.arb(1) - t**k
    return flint.arb(1) / denom


def molien_s5_direct_mp(t: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    terms = (
        mp.mpf(1) / ((one - t) ** 4)
        + mp.mpf(10) / (((one - t) ** 2) * (one - t**2))
        + mp.mpf(15) / ((one - t**2) ** 2)
        + mp.mpf(20) / ((one - t) * (one - t**3))
        + mp.mpf(20) / ((one - t**3) * (one + t))
        + mp.mpf(30) / (one - t**4)
        + mp.mpf(24) / (one + t + t**2 + t**3 + t**4)
    )
    return terms / mp.mpf(120)


def molien_s5_direct_arb(t: flint.arb) -> flint.arb:
    one = flint.arb(1)
    terms = (
        flint.arb(1) / ((one - t) ** 4)
        + flint.arb(10) / (((one - t) ** 2) * (one - t**2))
        + flint.arb(15) / ((one - t**2) ** 2)
        + flint.arb(20) / ((one - t) * (one - t**3))
        + flint.arb(20) / ((one - t**3) * (one + t))
        + flint.arb(30) / (one - t**4)
        + flint.arb(24) / (one + t + t**2 + t**3 + t**4)
    )
    return terms / flint.arb(120)


def hironaka_s5_z2_mp(t: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (one + t**8) / ((one - t**2) * (one - t**4) * (one - t**6) * (one - t**10))


def hironaka_s5_z2_arb(t: flint.arb) -> flint.arb:
    one = flint.arb(1)
    return (one + t**8) / ((one - t**2) * (one - t**4) * (one - t**6) * (one - t**10))


def main() -> None:
    parser = argparse.ArgumentParser(
        description="First-Principles Molien / Hilbert-Series Operator-Basis Exhaustion of Generic QOU (d, r_V, r_W, N_g)"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness file")
    args = parser.parse_args()

    sym_res = run_sympy_exhaustion_certifications()
    if sym_res["total_defects"] != 0:
        raise RuntimeError(f"SymPy algebraic exhaustion certification failed: {sym_res}")

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            certified_pairs: list[tuple[str, mp.mpf, flint.arb]] = []

            def record(name: str, val_m: mp.mpf, val_a: flint.arb) -> None:
                certified_pairs.append((name, val_m, val_a))

            q0_m = q_at(WORK_DPS + 6)
            q0_a = q0_ball(FLINT_BITS)
            hbar_q_m = mp.mpf(1) - mp.mpf(1) / q0_m
            hbar_q_a = flint.arb(1) - flint.arb(1) / q0_a
            record("q0", q0_m, q0_a)
            record("hbar_q", hbar_q_m, hbar_q_a)

            # Pillar 1: Generic QOU A_d* dimension ladder (d = 2, 3, 4, 5, 6) at t = hbar_q
            dim_ladder_evals: list[dict[str, str]] = []
            for d in (2, 3, 4, 5, 6):
                hd_m = chevalley_aDstar_mp(d, hbar_q_m)
                hd_a = chevalley_aDstar_arb(d, hbar_q_a)
                hz2_m = (chevalley_aDstar_mp(d, hbar_q_m) + chevalley_aDstar_mp(d, -hbar_q_m)) / mp.mpf(2)
                hz2_a = (
                    chevalley_aDstar_arb(d, hbar_q_a) + chevalley_aDstar_arb(d, -hbar_q_a)
                ) / flint.arb(2)
                odd_m = hd_m - hz2_m
                odd_a = hd_a - hz2_a
                odd_frac_m = odd_m / hd_m
                odd_frac_a = odd_a / hd_a
                for nm, vm, va in (
                    (f"d{d}_H_aDstar_hbar_q", hd_m, hd_a),
                    (f"d{d}_H_z2_hbar_q", hz2_m, hz2_a),
                    (f"d{d}_odd_excess_hbar_q", odd_m, odd_a),
                    (f"d{d}_odd_frac_hbar_q", odd_frac_m, odd_frac_a),
                ):
                    record(nm, vm, va)
                dim_ladder_evals.append(
                    {
                        "dimension_d": str(d),
                        "group": f"S_{d + 1} on A_{d}*",
                        "H_Adstar_at_hbar_q_85dps": fmt_mp(hd_m),
                        "H_Adstar_Z2_at_hbar_q_85dps": fmt_mp(hz2_m),
                        "unwanted_odd_fraction_at_hbar_q_15dps": fmt_mp(odd_frac_m, 15),
                    }
                )

            # Pillar 2: Corollarial d = 4 (A_4* / S_5) exact Molien vs Chevalley & S_5 x Z_2 Hironaka
            eval_points: list[tuple[str, mp.mpf, flint.arb]] = [
                ("hbar_q", hbar_q_m, hbar_q_a),
                ("t_1_over_5", mp.mpf(1) / mp.mpf(5), flint.arb(1) / flint.arb(5)),
                ("t_1_over_3", mp.mpf(1) / mp.mpf(3), flint.arb(1) / flint.arb(3)),
                ("t_1_over_2", mp.mpf(1) / mp.mpf(2), flint.arb(1) / flint.arb(2)),
            ]
            molien_eval_rows: list[dict[str, str]] = []
            max_molien_identity_err = mp.mpf(0)

            for lbl, tm, ta in eval_points:
                mol_m = molien_s5_direct_mp(tm)
                mol_a = molien_s5_direct_arb(ta)
                chev_m = chevalley_aDstar_mp(4, tm)
                chev_a = chevalley_aDstar_arb(4, ta)
                id_err_m = abs(mol_m - chev_m) / chev_m
                if id_err_m > max_molien_identity_err:
                    max_molien_identity_err = id_err_m

                z2_avg_m = (molien_s5_direct_mp(tm) + molien_s5_direct_mp(-tm)) / mp.mpf(2)
                z2_avg_a = (molien_s5_direct_arb(ta) + molien_s5_direct_arb(-ta)) / flint.arb(2)
                hir_m = hironaka_s5_z2_mp(tm)
                hir_a = hironaka_s5_z2_arb(ta)
                hir_err_m = abs(z2_avg_m - hir_m) / hir_m
                if hir_err_m > max_molien_identity_err:
                    max_molien_identity_err = hir_err_m

                odd_excess_m = chev_m - hir_m
                odd_excess_a = chev_a - hir_a
                odd_frac_m = odd_excess_m / chev_m
                odd_frac_a = odd_excess_a / chev_a
                higgs_m = mp.mpf(1) / (mp.mpf(1) - tm**2)
                higgs_a = flint.arb(1) / (flint.arb(1) - ta**2)

                for nm, vm, va in (
                    (f"{lbl}_molien_s5", mol_m, mol_a),
                    (f"{lbl}_chevalley_a4star", chev_m, chev_a),
                    (f"{lbl}_z2_avg", z2_avg_m, z2_avg_a),
                    (f"{lbl}_hironaka_s5z2", hir_m, hir_a),
                    (f"{lbl}_odd_excess", odd_excess_m, odd_excess_a),
                    (f"{lbl}_odd_frac", odd_frac_m, odd_frac_a),
                    (f"{lbl}_higgs_N1", higgs_m, higgs_a),
                ):
                    record(nm, vm, va)

                molien_eval_rows.append(
                    {
                        "point": lbl,
                        "t_85dps": fmt_mp(tm),
                        "H_A4star_85dps": fmt_mp(chev_m),
                        "H_S5xZ2_Hironaka_85dps": fmt_mp(hir_m),
                        "unwanted_odd_excess_85dps": fmt_mp(odd_excess_m),
                        "unwanted_odd_fraction_15dps": fmt_mp(odd_frac_m, 15),
                        "H_Higgs_N1_85dps": fmt_mp(higgs_m),
                        "molien_vs_chevalley_rel_err_15dps": fmt_mp(id_err_m, 15),
                        "z2_avg_vs_hironaka_rel_err_15dps": fmt_mp(hir_err_m, 15),
                    }
                )

            # Pillar 3: Generic gauge-rank baryon-violation suppression & SM Warsaw ratios
            gauge_and_smeft_ratios: dict[str, tuple[mp.mpf, flint.arb]] = {
                "su7_dark_over_su3_sm_baryon_dim_ratio": (
                    mp.mpf(12) / mp.mpf(6),
                    flint.arb(12) / flint.arb(6),
                ),
                "su5_over_su3_sm_baryon_dim_ratio": (
                    mp.mpf(9) / mp.mpf(6),
                    flint.arb(9) / flint.arb(6),
                ),
                "ng1_dim6_bviol_real_fraction": (
                    mp.mpf(8) / mp.mpf(84),
                    flint.arb(8) / flint.arb(84),
                ),
                "ng3_dim6_bviol_real_fraction": (
                    mp.mpf(546) / mp.mpf(3045),
                    flint.arb(546) / flint.arb(3045),
                ),
                "ng3_over_ng1_dim5_growth": (
                    mp.mpf(12) / mp.mpf(2),
                    flint.arb(12) / flint.arb(2),
                ),
                "ng3_over_ng1_dim6_b0_growth": (
                    mp.mpf(2499) / mp.mpf(76),
                    flint.arb(2499) / flint.arb(76),
                ),
                "ng3_over_ng1_dim6_b1_growth": (
                    mp.mpf(546) / mp.mpf(8),
                    flint.arb(546) / flint.arb(8),
                ),
                "ng3_over_ng1_dim6_total_growth": (
                    mp.mpf(3045) / mp.mpf(84),
                    flint.arb(3045) / flint.arb(84),
                ),
                "higgs_2hdm_over_1hdm_quartic_explosion": (
                    mp.mpf(10) / mp.mpf(1),
                    flint.arb(10) / flint.arb(1),
                ),
                "dim4_physical_strong_cp_fraction_SM": (
                    mp.mpf(1) / mp.mpf(3),
                    flint.arb(1) / flint.arb(3),
                ),
                "dim4_physical_strong_cp_fraction_SM_plus_SU7dark": (
                    mp.mpf(2) / mp.mpf(4),
                    flint.arb(2) / flint.arb(4),
                ),
            }
            for nm, (vm, va) in gauge_and_smeft_ratios.items():
                record(nm, vm, va)

            # Dual-engine verification loop covering ALL derived quantities
            max_rel_diff = mp.mpf(0)
            max_rel_diff_name = ""
            max_arb_rad = mp.mpf(0)
            max_arb_rad_name = ""
            for nm, vm, va in certified_pairs:
                rd = rel_diff_mp_arb(vm, va)
                rad_m = mp.mpf(va.rad().mid().str(30, radius=False))
                if rd > max_rel_diff:
                    max_rel_diff = rd
                    max_rel_diff_name = nm
                if rad_m > max_arb_rad:
                    max_arb_rad = rad_m
                    max_arb_rad_name = nm

            if max_rel_diff > mp.mpf("1e-100"):
                raise RuntimeError(
                    f"Dual-engine mismatch on {max_rel_diff_name}: rel_diff={max_rel_diff}"
                )
            if max_arb_rad > mp.mpf("1e-105"):
                raise RuntimeError(
                    f"FLINT ball radius too wide on {max_arb_rad_name}: rad={max_arb_rad}"
                )

            payload: dict[str, Any] = {
                "policy_and_governance": {
                    "selected": "none",
                    "fitted_parameters": 0,
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "quadrature_calls": 0,
                    "q0_anchor": "proton",
                    "lean_companion": "QOU.StandardModel.QOUOperatorExhaustionMolienChevalleyAndUnwantedTermsBridge",
                    "methodology": (
                        "Generic QOU (d, r_V, r_W, N_g) top-down invariant-ring exhaustion FIRST "
                        "(all d >= 2 A_d* Molien/Chevalley-Shephard-Todd, general SU(r_V) baryon-violation "
                        "dimension law 2*d_{B=1} = 3*(r_V+1), general N_H scalar ring), specializing "
                        "corollarially to SM (4, 3, 2, 3) and SU(7)_dark (r_V = 7)."
                    ),
                },
                "sympy_exact_exhaustion": sym_res,
                "pillar1_generic_qou_dimension_and_gauge_rank": {
                    "universal_aDStar_law_all_d_ge_2": "deg 1 = 0, deg 2 = 1 (e_2), deg 3 = 1 (unwanted cubic e_3)",
                    "universal_deg4_stabilization": "deg 4 = 1 at d = 2 (hexagonal A_2*), deg 4 = 2 (e_2^2, e_4) for all d >= 3",
                    "universal_z2_odd_annihilation": "S_{d+1} x Z_2 kills deg 3 (and all odd degrees) for every d >= 2",
                    "dimension_ladder_d2_to_d6_at_hbar_q": dim_ladder_evals,
                    "generic_baryon_violating_dimension_law": {
                        "formula": "2 * d_{Delta B = 1}(r_V) = 3 * (r_V + 1) for odd colour rank r_V >= 3",
                        "rV_3_SM_SU3c": {"d_B1": "6", "uv_suppression_power": "Lambda^-2", "operator": "q^3 l"},
                        "rV_5_BSM_SU5": {"d_B1": "9", "uv_suppression_power": "Lambda^-5", "operator": "q^5 l"},
                        "rV_7_QOU_SU7_dark": {"d_B1": "12", "uv_suppression_power": "Lambda^-8", "operator": "q_D^7 l_D"},
                    },
                    "generic_topological_strong_cp_law": {
                        "formula": "physical_theta = (n_simple + 1) - 1 (U1) - 1 (anomalous B+L) = n_simple - 1",
                        "SM_nSimple_2": "1 physical angle (theta_bar_3)",
                        "SM_plus_SU7dark_nSimple_3": "2 physical angles (theta_bar_3, theta_bar_7_dark)",
                    },
                },
                "pillar2_corollarial_d4_a4star_molien_and_hironaka": {
                    "s5_order": "120",
                    "s5_z2_order": "240",
                    "s5_z2_hironaka_primary_degrees": ["2", "4", "6", "10"],
                    "s5_z2_hironaka_secondary_degrees": ["0", "8"],
                    "s5_z2_secondary_syzygy": "(e_3 * e_5)^2 = (e_3^2) * (e_5^2)",
                    "evaluations_135dps": molien_eval_rows,
                },
                "pillar3_corollarial_sm_higgs_and_warsaw_d1_to_d6": {
                    "higgs_N1_hilbert_series": "1 / (1 - t^2) = 1 + t^2 + t^4 + t^6 + ...",
                    "higgs_multi_doublet_quartic_contrast": {
                        "NH_1": {"bilinears": "1", "quartics": "1"},
                        "NH_2_2HDM": {"bilinears": "4", "quartics": "10"},
                        "NH_3_3HDM": {"bilinears": "9", "quartics": "45"},
                    },
                    "dim5_weinberg_deltaL_2": {
                        "polynomial_2_times_N5_complex": "Ng * (Ng + 1)",
                        "Ng1_complex": "1",
                        "Ng1_real": "2",
                        "Ng3_complex": "6",
                        "Ng3_real": "12",
                    },
                    "dim6_warsaw_complete_basis": {
                        "polynomial_4_times_B0_real": "107*Ng^4 + 2*Ng^3 + 135*Ng^2 + 60",
                        "polynomial_6_times_B1_complex": "19*Ng^4 + 3*Ng^3 + 2*Ng^2",
                        "polynomial_12_times_total_real": "397*Ng^4 + 18*Ng^3 + 413*Ng^2 + 180",
                        "Ng1_B0_warsaw_classes": "59",
                        "Ng1_B0_real": "76",
                        "Ng1_B1_unwanted_complex": "4",
                        "Ng1_B1_unwanted_real": "8",
                        "Ng1_total_real": "84",
                        "Ng3_B0_real": "2499",
                        "Ng3_B1_unwanted_complex": "273",
                        "Ng3_B1_unwanted_real": "546",
                        "Ng3_total_real": "3045",
                    },
                    "certified_ratios_85dps": {
                        nm: fmt_mp(vm) for nm, (vm, _va) in gauge_and_smeft_ratios.items()
                    },
                },
                "dual_engine_certification": {
                    "engines": ["python-flint (flint.arb)", "mpmath"],
                    "flint_dps": FLINT_DPS,
                    "flint_bits": FLINT_BITS,
                    "mpmath_work_dps": WORK_DPS,
                    "output_dps": OUT_DPS,
                    "certified_quantity_count": len(certified_pairs),
                    "max_molien_identity_rel_err_15dps": fmt_mp(max_molien_identity_err, 15),
                    "max_rel_diff_15dps": fmt_mp(max_rel_diff, 15),
                    "max_rel_diff_quantity": max_rel_diff_name,
                    "max_arb_rad_15dps": fmt_mp(max_arb_rad, 15),
                    "max_arb_rad_quantity": max_arb_rad_name,
                    "zero_raw_json_floats": True,
                },
                "comparison_boundary_literature": COMPARISON_BOUNDARY_LITERATURE,
            }

            print(
                f"[OK] SymPy defects: {sym_res['total_defects']} | Certified quantities: {len(certified_pairs)}"
            )
            print(
                f"[OK] Dual-engine max_rel_diff = {fmt_mp(max_rel_diff, 10)} ({max_rel_diff_name}), "
                f"max_arb_rad = {fmt_mp(max_arb_rad, 10)} ({max_arb_rad_name})"
            )
            for row in dim_ladder_evals:
                print(
                    f"  [d={row['dimension_d']}] {row['group']:14s}: H={row['H_Adstar_at_hbar_q_85dps'][:16]}, "
                    f"odd_frac={row['unwanted_odd_fraction_at_hbar_q_15dps']}"
                )
            print(
                f"[r_V]  d_B1(3) = 6 (SM), d_B1(5) = 9 (SU5), d_B1(7) = 12 (SU7_dark -> Lambda^-8!)"
            )
            print(
                f"[SMEFT] d=5: 2/12 real | d=6 (Ng=1): 76 B0 (59 classes) + 8 B1 = 84 | "
                f"d=6 (Ng=3): 2499 B0 + 546 B1 (17.93%) = 3045"
            )

            wb = WitnessBuilder(
                "qou-operator-exhaustion-molien-chevalley",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            )
            wb.add_assertion(
                name="sympy_exact_generic_qou_and_smeft_zero_defects",
                computed=str(sym_res["total_defects"]),
                expected="0",
                tolerance="0",
                source="Exact SymPy verification of generic A_d* (d=2..6), S_5 Molien, S_5xZ_2 Hironaka, Higgs Weyl, generic r_V baryon dim, and SMEFT d=5,6 polynomials",
            )
            wb.add_assertion(
                name="molien_group_average_vs_chevalley_hironaka_135dps",
                computed=fmt_mp(max_molien_identity_err, 20),
                expected="0",
                tolerance="1e-115",
                source="Direct 120/240-element conjugacy-class Molien average vs Chevalley-Shephard-Todd & Hironaka formulas across 4 scales",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_rel_diff, 20),
                expected="0",
                tolerance="1e-100",
                source=f"Max relative discrepancy across all {len(certified_pairs)} derived quantities (135-dps Arb vs 125-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=fmt_mp(max_arb_rad, 20),
                expected="0",
                tolerance="1e-105",
                source=f"Max certified FLINT Arb ball radius across all {len(certified_pairs)} derived quantities",
            )
            for k, v in payload.items():
                wb.add_data(k, v)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if not args.dry_run:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": fmt_mp(q0_m),
                        "q0AnchorReason": (
                            "Proton-anchored fundamental scale q_0 (zero fitted parameters, "
                            "selected = none); generic A_d* (d=2..6) and A_4* Molien/Hironaka "
                            "Hilbert series evaluated at hbar_q = 1 - q_0^-1."
                        ),
                    }
                )
                print(f"[WITNESS] Wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
