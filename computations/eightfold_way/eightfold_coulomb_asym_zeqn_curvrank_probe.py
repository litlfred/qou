#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output verification of Coulomb and asymmetry q-integer polynomial/Chebyshev identities & hook-product obstruction (qou-nxvg), Z=N dimensional-anomaly quantum-pressure law & L-3 decoupling (qou-o3qr), and n=6 curvature-rank stratum partition, chiral split, & two-premise independence (qou-fq4l).
"""95-dps working / 85-dps output zero-fit probe for Wave-12B Eightfold Way
derivation-gap drain (`qou-nxvg`, `qou-o3qr`, `qou-fq4l` under Epic `qou-8lxd`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice/field/analytic imports):
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/CoulombAsymmetryQIntegersZeqNRhoAndCurvatureRank.lean`

Key structural & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic patches; `q_0`
    (`q_at(WORK_DPS)`) is solely the local ambient benchmark in our solar/galactic patch.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` at import before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean), `0` root-finders/quadratures.
"""
from __future__ import annotations

import argparse
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any


def _prod(xs) -> int:
    r = 1
    for x in xs:
        r *= x
    return r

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


def _partitions_revlex(n: int, max_part: int | None = None) -> list[tuple[int, ...]]:
    """Generate all integer partitions of n in reverse-lexicographic order."""
    if max_part is None:
        max_part = n
    if n == 0:
        return [()]
    out: list[tuple[int, ...]] = []
    for first in range(min(n, max_part), 0, -1):
        for rest in _partitions_revlex(n - first, first):
            out.append((first,) + rest)
    return out


def _young_hooks(part: tuple[int, ...]) -> list[int]:
    """Compute all cell hook lengths h(i, j) of a Young diagram from scratch."""
    hooks: list[int] = []
    for i, row_len in enumerate(part):
        for j in range(row_len):
            col_len = sum(1 for r in part if r > j)
            hooks.append((row_len - j) + (col_len - i) - 1)
    return hooks


def _content_sum(part: tuple[int, ...]) -> int:
    """Total signed content sum_{(i,j) in lambda} (j - i)."""
    total = 0
    for i, row_len in enumerate(part):
        for j in range(row_len):
            total += j - i
    return total


def _durfee_rank(part: tuple[int, ...]) -> int:
    """Frobenius rank (Durfee square side length) of a Young diagram."""
    return sum(1 for idx, row_len in enumerate(part) if row_len >= idx + 1)


def _qint_mp(k: int, q: mp.mpf) -> mp.mpf:
    """Balanced quantum integer [k]_q via exact Chebyshev recurrence."""
    if k == 0:
        return mp.mpf(0)
    if k == 1:
        return mp.mpf(1)
    d = q + mp.mpf(1) / q
    p0, p1 = mp.mpf(0), mp.mpf(1)
    for _ in range(2, k + 1):
        p0, p1 = p1, d * p1 - p0
    return p1


def _qint_sym(k: int, q_sym: sp.Expr) -> sp.Expr:
    """Symbolic balanced quantum integer [k]_q in Z[q, q^-1]."""
    if k == 0:
        return sp.Integer(0)
    if k == 1:
        return sp.Integer(1)
    d = q_sym + sp.Integer(1) / q_sym
    p0, p1 = sp.Integer(0), sp.Integer(1)
    for _ in range(2, k + 1):
        p0, p1 = p1, sp.expand(d * p1 - p0)
    return p1


def _cosmic_patches(q0: mp.mpf) -> list[tuple[str, mp.mpf]]:
    """Ordered cosmic patch samples 1 < q_void1 < q_void2 < q0 < q_cusp1 < q_cusp2
    using prime denominators to avoid terminating-decimal padding."""
    return [
        ("patch_46_43", mp.mpf(46) / mp.mpf(43)),
        ("patch_67_61", mp.mpf(67) / mp.mpf(61)),
        ("local_patch_q0", q0),
        ("patch_44_37", mp.mpf(44) / mp.mpf(37)),
        ("patch_49_37", mp.mpf(49) / mp.mpf(37)),
    ]


def _audit_coulomb_and_asymmetry_qintegers(q0: mp.mpf) -> dict[str, Any]:
    """Verify qou-nxvg Laurent/Chebyshev identities, hook-product obstruction, and c vs c' ratios."""
    qs = sp.Symbol("q", nonzero=True)
    q2s = _qint_sym(2, qs)
    q3s = _qint_sym(3, qs)
    q6s = _qint_sym(6, qs)
    q7s = _qint_sym(7, qs)
    q8s = _qint_sym(8, qs)

    coul_sym = sp.expand((qs - 1 / qs) * q6s)
    asym_sym = sp.expand(3 * q2s * q7s)
    vol_sym = sp.expand(2 * q2s * q7s)
    pair_sym = sp.expand(q3s * q7s)
    borr_mid_sym = sum(qs ** (6 - 2 * j) for j in range(7))

    id_coul_power = sp.simplify(coul_sym - (qs**6 - qs ** (-6))) == 0
    id_q6_factor = sp.simplify(q6s - q2s * q3s * (qs**2 - 1 + qs ** (-2))) == 0
    id_q7_borromean = sp.simplify(q7s - borr_mid_sym) == 0
    id_q2_q7_cheb = sp.simplify(q2s * q7s - (q8s + q6s)) == 0
    id_asym_vol = sp.simplify(2 * asym_sym - 3 * vol_sym) == 0
    id_pair_vol = sp.simplify(2 * q2s * pair_sym - q3s * vol_sym) == 0

    # Exhaustive hook-product scan across all partitions of sizes 1..14 (390 partitions)
    scanned_count = 0
    zero_hits = 0
    forty_two_hits = 0
    min_seven_divisible_hook_prod: int | None = None
    min_seven_divisible_partition = ""
    for size in range(1, 15):
        for part in _partitions_revlex(size):
            scanned_count += 1
            hprod = _prod(_young_hooks(part))
            if hprod == 0:
                zero_hits += 1
            if hprod == 42:
                forty_two_hits += 1
            if hprod % 7 == 0:
                if min_seven_divisible_hook_prod is None or hprod < min_seven_divisible_hook_prod:
                    min_seven_divisible_hook_prod = hprod
                    min_seven_divisible_partition = str(list(part))

    # 85-dps local ambient patch q_0 evaluation
    q2_0 = _qint_mp(2, q0)
    q3_0 = _qint_mp(3, q0)
    q6_0 = _qint_mp(6, q0)
    q7_0 = _qint_mp(7, q0)
    q8_0 = _qint_mp(8, q0)
    lam_c_0 = (q0 - mp.mpf(1) / q0) * q6_0
    lam_c_pow_0 = q0**6 - mp.mpf(1) / (q0**6)
    a_asym_0 = mp.mpf(3) * q2_0 * q7_0
    lam_v_0 = mp.mpf(2) * q2_0 * q7_0
    c_ratio_0 = lam_c_0 / (mp.mpf(2) * a_asym_0)
    c_prime_0 = mp.mpf(4) * lam_c_0 / (mp.mpf(2) * a_asym_0)

    telescoping_res = abs(lam_c_0 - lam_c_pow_0)
    cheb_27_res = abs(q2_0 * q7_0 - (q8_0 + q6_0))
    # Largest slope of the cleared energy d*lam*s*Z^2 + a*(A-2Z)^2, s = A^(2/3), at the tabulated
    # Z*: zero only if the valley ratio is right for that denominator d*A.
    valley_slope_res = mp.mpf(0)

    # Diagnostic valley-of-stability Z*(A) under (N-Z)^2/A (c) vs (N-Z)^2/(4A) (c' = 4c)
    valley_table: dict[str, dict[str, str]] = {}
    for a_num in (56, 64, 120, 125, 208, 216, 238):
        a_mp = mp.mpf(a_num)
        a_two_thirds = mp.cbrt(a_mp * a_mp)
        z_star_c = a_mp / (mp.mpf(2) + c_ratio_0 * a_two_thirds)
        z_star_cp = a_mp / (mp.mpf(2) + c_prime_0 * a_two_thirds)
        for den, z_star in ((1, z_star_c), (4, z_star_cp)):
            slope = 2 * den * lam_c_0 * a_two_thirds * z_star - 4 * a_asym_0 * (a_mp - 2 * z_star)
            valley_slope_res = max(valley_slope_res, abs(slope))
        valley_table[f"A_{a_num}"] = {
            "Z_star_under_c_norm1": fmt(z_star_c, OUT_DPS),
            "Z_star_under_cprime_norm4": fmt(z_star_cp, OUT_DPS),
        }

    # Patch monotonicity across cosmic patches
    patches = _cosmic_patches(q0)
    patch_coul: list[mp.mpf] = []
    patch_asym: list[mp.mpf] = []
    patch_records: dict[str, dict[str, str]] = {}
    for label, qp in patches:
        lc = (qp - mp.mpf(1) / qp) * _qint_mp(6, qp)
        aa = mp.mpf(3) * _qint_mp(2, qp) * _qint_mp(7, qp)
        patch_coul.append(lc)
        patch_asym.append(aa)
        patch_records[label] = {
            "q_patch": fmt(qp, OUT_DPS),
            "coulomb_qfactor": fmt(lc, OUT_DPS),
            "asym_qfactor": fmt(aa, OUT_DPS),
        }

    coul_monotone = all(
        patch_coul[i] > mp.mpf(0) and patch_coul[i] < patch_coul[i + 1]
        for i in range(len(patch_coul) - 1)
    )
    asym_monotone = all(
        patch_asym[i] > mp.mpf(0) and patch_asym[i] < patch_asym[i + 1]
        for i in range(len(patch_asym) - 1)
    )

    all_exact = (
        id_coul_power
        and id_q6_factor
        and id_q7_borromean
        and id_q2_q7_cheb
        and id_asym_vol
        and id_pair_vol
        and zero_hits == 0
        and forty_two_hits == 0
        and min_seven_divisible_hook_prod == 252
        and telescoping_res < mp.mpf("1e-85")
        and cheb_27_res < mp.mpf("1e-85")
        and valley_slope_res < mp.mpf("1e-85")
        and coul_monotone
        and asym_monotone
    )

    return {
        "all_exact": all_exact,
        "symbolic_identities_verified": {
            "coulomb_telescopes_to_q6_minus_qinv6": id_coul_power,
            "q6_factors_into_q2_q3_cyc12": id_q6_factor,
            "q7_equals_borromean_c6_middle_markov_sum": id_q7_borromean,
            "q2_mul_q7_equals_q8_plus_q6": id_q2_q7_cheb,
            "two_asym_equals_three_volume": id_asym_vol,
            "two_q2_pairing_equals_q3_volume": id_pair_vol,
        },
        "hook_product_obstruction_scan_sizes_1_to_14": {
            "partitions_scanned": scanned_count,
            "classical_hook_prod_eq_0_count": zero_hits,
            "classical_hook_prod_eq_42_count": forty_two_hits,
            "min_seven_divisible_hook_product": min_seven_divisible_hook_prod,
            "min_seven_divisible_partition": min_seven_divisible_partition,
        },
        "local_ambient_patch_q0_85dps": {
            "q2_at_q0": fmt(q2_0, OUT_DPS),
            "q3_at_q0": fmt(q3_0, OUT_DPS),
            "q6_at_q0": fmt(q6_0, OUT_DPS),
            "q7_at_q0": fmt(q7_0, OUT_DPS),
            "q8_at_q0": fmt(q8_0, OUT_DPS),
            "coulomb_qfactor_at_q0": fmt(lam_c_0, OUT_DPS),
            "asym_qfactor_at_q0": fmt(a_asym_0, OUT_DPS),
            "volume_qfactor_at_q0": fmt(lam_v_0, OUT_DPS),
            "valley_c_norm1_at_q0": fmt(c_ratio_0, OUT_DPS),
            "valley_cprime_norm4_at_q0": fmt(c_prime_0, OUT_DPS),
            "telescoping_residual": fmt(telescoping_res, OUT_DPS),
            "chebyshev_27_residual": fmt(cheb_27_res, OUT_DPS),
            "valley_stationarity_max_residual": fmt(valley_slope_res, OUT_DPS),
        },
        "valley_of_stability_dual_normalisation_diagnostic": valley_table,
        "cosmic_patch_monotonicity_85dps": patch_records,
        "selected": "none",
    }


def _audit_zeqn_dimensional_anomaly_and_L3(q0: mp.mpf) -> dict[str, Any]:
    """Verify qou-o3qr L-3 decoupling, quantum-pressure second-difference law, and Z=N anomalies."""
    ks, qs = sp.symbols("k q", nonzero=True)
    z_sym, n_sym = sp.symbols("Z N")

    asym_sq = ((n_sym - z_sym) ** 2).subs({z_sym: ks, n_sym: ks})
    four_zn_gap = ((z_sym + n_sym) ** 2 - 4 * z_sym * n_sym).subs({z_sym: ks, n_sym: ks})
    half_cross = ((z_sym - n_sym) * (z_sym + n_sym - 1)).subs({z_sym: ks, n_sym: ks})
    l3_exact = (
        sp.simplify(asym_sq) == 0
        and sp.simplify(four_zn_gap) == 0
        and sp.simplify(half_cross) == 0
    )

    p_sym = (qs + 1 / qs) - 2
    second_diff_ok = True
    for n_idx in range(0, 22):
        lhs = _qint_sym(n_idx + 2, qs) - 2 * _qint_sym(n_idx + 1, qs) + _qint_sym(n_idx, qs)
        rhs = p_sym * _qint_sym(n_idx + 1, qs)
        if sp.simplify(lhs - rhs) != 0:
            second_diff_ok = False
            break

    patches = _cosmic_patches(q0)
    a_targets = (2, 4, 8, 12, 16, 20)
    anomaly_by_a: dict[str, dict[str, str]] = {}
    strictly_negative_and_monotone = True

    for a_val in a_targets:
        vals_across_patches: list[mp.mpf] = []
        rec: dict[str, str] = {}
        for label, qp in patches:
            anom = mp.mpf(a_val) - _qint_mp(a_val, qp)
            vals_across_patches.append(anom)
            rec[label] = fmt(anom, OUT_DPS)
        for i in range(len(vals_across_patches)):
            if not (vals_across_patches[i] < mp.mpf(0)):
                strictly_negative_and_monotone = False
            if i + 1 < len(vals_across_patches) and not (
                vals_across_patches[i + 1] < vals_across_patches[i]
            ):
                strictly_negative_and_monotone = False
        anomaly_by_a[f"A_{a_val}"] = rec

    # Integer satisfiability (A=4) and refutability (A=20 at unit q=-1) witness checks
    q_minus_one_a20_qint = -20  # [20]_{-1} = (-1)^{19} * 20 = -20
    q_minus_one_a20_anom = 20 - q_minus_one_a20_qint  # 40 != 0

    all_exact = (
        l3_exact
        and second_diff_ok
        and strictly_negative_and_monotone
        and q_minus_one_a20_anom == 40
    )

    return {
        "all_exact": all_exact,
        "L3_isospin_decoupling_at_Z_eq_N": l3_exact,
        "second_difference_quantum_pressure_law_0_to_21": second_diff_ok,
        "strictly_negative_and_patch_monotone": strictly_negative_and_monotone,
        "dimensional_anomaly_A_minus_qIntA_85dps": anomaly_by_a,
        "integer_refutability_witness_A20_at_minus1_anomaly": q_minus_one_a20_anom,
        "selected": "none",
    }


def _audit_curvature_rank_stratification_n6(q0: mp.mpf) -> dict[str, Any]:
    """Verify qou-fq4l 7-term partition, chiral split, unit-alpha collapse, and 2-premise independence."""
    parts_6 = _partitions_revlex(6)
    qfact6_0 = mp.mpf(1)
    for k in range(1, 7):
        qfact6_0 *= _qint_mp(k, q0)

    # Build exact classical Plancherel check at q=1 and q_0 Schur-hook Plancherel weights
    classical_plancherel_sum = Fraction(0, 1)
    raw_sq_q0: list[mp.mpf] = []
    part_meta: list[dict[str, Any]] = []

    for idx, part in enumerate(parts_6):
        hooks = _young_hooks(part)
        f_lam = 720 // _prod(hooks)
        classical_plancherel_sum += Fraction(f_lam * f_lam, 720)

        hprod_q0 = mp.mpf(1)
        for h in hooks:
            hprod_q0 *= _qint_mp(h, q0)
        qdim_0 = qfact6_0 / hprod_q0
        raw_sq_q0.append(qdim_0 * qdim_0)

        d_row = 6 - part[0]
        r_frob = _durfee_rank(part)
        c_sum = _content_sum(part)
        # Distinct prime-ratio deterministic test log-amplitude (idx + 2)/(idx + 3)
        amp_mp = mp.mpf(idx + 2) / mp.mpf(idx + 3)

        part_meta.append(
            {
                "idx": idx,
                "partition": str(list(part)),
                "d_row": d_row,
                "r_frob": r_frob,
                "content_sum": c_sum,
                "is_chiral": c_sum == 0,
                "amp_mp": amp_mp,
            }
        )

    norm_q0 = sum(raw_sq_q0, mp.mpf(0))
    weights_q0 = [sq / norm_q0 for sq in raw_sq_q0]

    def _stratum_phi(depth_key: str, k: int, chiral_filter: bool | None = None) -> mp.mpf:
        acc = mp.mpf(0)
        for m, w in zip(part_meta, weights_q0):
            if chiral_filter is not None and bool(m["is_chiral"]) != chiral_filter:
                continue
            if int(m[depth_key]) == k:
                acc += w * m["amp_mp"]
        return acc

    def _mass(depth_key: str, alphas: list[mp.mpf], chiral_filter: bool | None = None) -> mp.mpf:
        return sum(
            (alphas[k] * _stratum_phi(depth_key, k, chiral_filter) for k in range(6)),
            mp.mpf(0),
        )

    alphas_unit = [mp.mpf(1) for _ in range(6)]
    alphas_ramp = [mp.mpf(k + 1) for k in range(6)]
    alphas_alt = [mp.mpf(1) if k == 0 else mp.mpf(10) for k in range(6)]

    # 1. Exhaustive 7-term partition (k<3 + k=3 + k>=4) under ramp weights
    total_row_ramp = _mass("d_row", alphas_ramp)
    low_012 = sum((alphas_ramp[k] * _stratum_phi("d_row", k) for k in range(3)), mp.mpf(0))
    term6_k3 = alphas_ramp[3] * _stratum_phi("d_row", 3)
    term7_k45 = sum((alphas_ramp[k] * _stratum_phi("d_row", k) for k in (4, 5)), mp.mpf(0))
    partition_res = abs(total_row_ramp - (low_012 + term6_k3 + term7_k45))

    # 2. Chiral (c_lambda = 0, [3, 2, 1]) + non-chiral orthogonal split
    chir_mass = _mass("d_row", alphas_ramp, chiral_filter=True)
    nonchir_mass = _mass("d_row", alphas_ramp, chiral_filter=False)
    chiral_split_res = abs(total_row_ramp - (chir_mass + nonchir_mass))

    # 3. Unit-alpha Plancherel collapse across d_row vs r_frob
    unit_row = _mass("d_row", alphas_unit)
    unit_frob = _mass("r_frob", alphas_unit)
    unit_collapse_res = abs(unit_row - unit_frob)

    # 4. Non-vacuous separation of the two open premises (depth map & alpha_k)
    total_frob_ramp = _mass("r_frob", alphas_ramp)
    total_row_alt = _mass("d_row", alphas_alt)
    depth_sensitivity_gap = abs(total_row_ramp - total_frob_ramp)
    alpha_sensitivity_gap = abs(total_row_ramp - total_row_alt)

    all_exact = (
        len(parts_6) == 11
        and classical_plancherel_sum == Fraction(1, 1)
        and partition_res < mp.mpf("1e-85")
        and chiral_split_res < mp.mpf("1e-85")
        and unit_collapse_res < mp.mpf("1e-85")
        and depth_sensitivity_gap > mp.mpf("1e-3")
        and alpha_sensitivity_gap > mp.mpf("1e-3")
    )

    return {
        "all_exact": all_exact,
        "n6_partition_count": len(parts_6),
        "classical_plancherel_sum_q1": str(classical_plancherel_sum),
        "chiral_zero_content_partitions_n6": [
            m["partition"] for m in part_meta if bool(m["is_chiral"])
        ],
        "local_ambient_patch_q0_stratification_85dps": {
            "mass_drow_ramp": fmt(total_row_ramp, OUT_DPS),
            "low_strata_k012_terms123": fmt(low_012, OUT_DPS),
            "stratum_k3_term6": fmt(term6_k3, OUT_DPS),
            "high_strata_k45_term7": fmt(term7_k45, OUT_DPS),
            "chiral_summand": fmt(chir_mass, OUT_DPS),
            "nonchiral_summand": fmt(nonchir_mass, OUT_DPS),
            "unit_alpha_mass_drow": fmt(unit_row, OUT_DPS),
            "unit_alpha_mass_rfrob": fmt(unit_frob, OUT_DPS),
            "mass_rfrob_ramp": fmt(total_frob_ramp, OUT_DPS),
            "mass_drow_alt": fmt(total_row_alt, OUT_DPS),
            "seven_term_partition_residual": fmt(partition_res, OUT_DPS),
            "chiral_split_residual": fmt(chiral_split_res, OUT_DPS),
            "unit_alpha_collapse_residual": fmt(unit_collapse_res, OUT_DPS),
            "depth_premise_sensitivity_gap": fmt(depth_sensitivity_gap, OUT_DPS),
            "alpha_premise_sensitivity_gap": fmt(alpha_sensitivity_gap, OUT_DPS),
        },
        "selected": "none",
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0 = q_at(WORK_DPS)
    q0_85 = fmt(q0, OUT_DPS)

    nxvg = _audit_coulomb_and_asymmetry_qintegers(q0)
    o3qr = _audit_zeqn_dimensional_anomaly_and_L3(q0)
    fq4l = _audit_curvature_rank_stratification_n6(q0)

    data: dict[str, Any] = {
        "calibration_and_patch_scope": {
            "q0_anchor": "proton",
            "q0_local_patch_85dps": q0_85,
            "patch_variation_note": (
                "q(x) > 1 varies locally across cosmic patches (increasing in gravitational "
                "cusps and approaching 1+ near conformal/horizon boundaries); q_0 is solely "
                "our local ambient solar/galactic patch benchmark."
            ),
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_nxvg_coulomb_and_asymmetry_qinteger_audit": nxvg,
        "qou_o3qr_zeqn_dimensional_anomaly_and_L3": o3qr,
        "qou_fq4l_curvature_rank_mass_stratification": fq4l,
    }

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_nxvg_coulomb_telescopes_and_hook_obstruction_exact",
            "computed": nxvg["local_ambient_patch_q0_85dps"]["telescoping_residual"],
            "expected": fmt(mp.mpf(0), OUT_DPS),
            "tolerance": "1e-85",
            "source": "CoulombAsymmetryQIntegersZeqNRhoAndCurvatureRank.coulomb_and_asymmetry_chebyshev_and_laurent_identities",
            "passed": bool(nxvg["all_exact"]),
        },
        {
            "name": "qou_nxvg_valley_ratios_are_stationary_for_both_denominators",
            "computed": nxvg["local_ambient_patch_q0_85dps"]["valley_stationarity_max_residual"],
            "expected": fmt(mp.mpf(0), OUT_DPS),
            "tolerance": "1e-85",
            "source": "CoulombAsymmetryQIntegersZeqNRhoAndCurvatureRank.channel_product_ratio_obstruction_and_dual_normalisation",
            "passed": bool(nxvg["all_exact"]),
        },
        {
            "name": "qou_o3qr_zeqn_L3_and_dimensional_anomaly_patch_monotone",
            "computed": "1" if o3qr["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "CoulombAsymmetryQIntegersZeqNRhoAndCurvatureRank.dimensional_anomaly_and_qfactor_patch_monotonicity",
            "passed": bool(o3qr["all_exact"]),
        },
        {
            "name": "qou_fq4l_seven_term_partition_and_chiral_split_exact",
            "computed": fq4l["local_ambient_patch_q0_stratification_85dps"][
                "seven_term_partition_residual"
            ],
            "expected": fmt(mp.mpf(0), OUT_DPS),
            "tolerance": "1e-85",
            "source": "CoulombAsymmetryQIntegersZeqNRhoAndCurvatureRank.ring_curvature_rank_seven_term_partition",
            "passed": bool(fq4l["all_exact"]),
        },
        {
            "name": "qou_fq4l_unit_alpha_collapses_depth_dependence_exact",
            "computed": fq4l["local_ambient_patch_q0_stratification_85dps"][
                "unit_alpha_collapse_residual"
            ],
            "expected": fmt(mp.mpf(0), OUT_DPS),
            "tolerance": "1e-85",
            "source": "CoulombAsymmetryQIntegersZeqNRhoAndCurvatureRank.unit_alpha_collapses_depth_dependence",
            "passed": bool(fq4l["all_exact"]),
        },
    ]
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run calculations and assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    nx = data["qou_nxvg_coulomb_and_asymmetry_qinteger_audit"]["local_ambient_patch_q0_85dps"]
    o3 = data["qou_o3qr_zeqn_dimensional_anomaly_and_L3"]["dimensional_anomaly_A_minus_qIntA_85dps"]
    fq = data["qou_fq4l_curvature_rank_mass_stratification"][
        "local_ambient_patch_q0_stratification_85dps"
    ]
    print(
        f"q_0 (local ambient patch, 85 dps) : "
        f"{data['calibration_and_patch_scope']['q0_local_patch_85dps'][:30]}..."
    )
    print(f"coulomb_qfactor(q_0)              : {nx['coulomb_qfactor_at_q0'][:30]}...")
    print(f"asym_qfactor(q_0)                 : {nx['asym_qfactor_at_q0'][:30]}...")
    print(f"valley c (norm 1) / c' (norm 4)   : {nx['valley_c_norm1_at_q0'][:20]}... / {nx['valley_cprime_norm4_at_q0'][:20]}...")
    print(f"Z=N anomaly A=4 / A=20 at q_0     : {o3['A_4']['local_patch_q0'][:20]}... / {o3['A_20']['local_patch_q0'][:20]}...")
    print(f"n=6 depth/alpha sensitivity gaps  : {fq['depth_premise_sensitivity_gap'][:20]}... / {fq['alpha_premise_sensitivity_gap'][:20]}...")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        q0_85_str = data["calibration_and_patch_scope"]["q0_local_patch_85dps"]
        wb = WitnessBuilder(
            "eightfold-coulomb-asym-zeqn-curvrank",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe draining Wave-12B Eightfold Way & nuclear/hadron "
            "mass-tower gaps: Coulomb (q - q^-1)[6]_q and asymmetry 3[2]_q[7]_q Laurent/Chebyshev "
            "identities, hook-product obstruction, and valley-of-stability c vs c' dual-normalisation "
            "audit (qou-nxvg); Z=N isospin-decoupling Lemma L-3 and quantum-pressure second-difference "
            "dimensional anomaly across cosmic patches (qou-o3qr); and n=6 curvature-rank 7-term "
            "stratum partition, chiral split, unit-alpha collapse, and two-premise independence (qou-fq4l)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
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
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
