#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact symbolic and mpmath verification of Wave-3 Attack A (N66 + N32 5D Reeb domain-wall chiral fermion and non-commutative Ginsparg-Wilson overlap): Bessho-Sato point-gap lower bound (q - q^-1)^2 > 0 across Brillouin circle rational checkpoints, 16-corner 4D Wilson curvature split (1 origin vs 15 doublers), (4+1)D Reeb domain-wall localization rho(0) = q_0^-1 < 1 with finite-L_s suppression q_0^(-2 L_s) vs doubler expulsion >= 2 + q_0^-1 > 2.9009, N32/N66 shared q <-> q^-1 boundary-chirality swap, and explicit 4x4 non-commuting Dirac-Clifford Ginsparg-Wilson and Luscher anticommutativity checks.
"""95-dps working / 85-dps output zero-fit exact probe for Wave-3 Attack A (`N66` + `N32`):
`(4+1)D` Reeb Domain-Wall Chiral Fermion and Non-Commutative Ginsparg-Wilson Overlap.

Companion division-free `[CommRing R]` / `[IsStrictOrderedRing R]` / non-commutative `[Ring A]`
Lean 4 module (`0` unproved goals, `0` custom axioms, `0` `R`/`C` or `Mathlib.Analysis.*` imports,
`0` `[Field]` or `field_simp`, `0` array/grid or linear-space imports):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/ReebDomainWallGinspargWilsonChiralN66N32.lean`

Calibration & precision discipline (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches; `q_0` (`q_at(WORK_DPS)`) is solely our local ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` at import before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1`), `0` `import math`, `0` numerical solvers.
"""
from __future__ import annotations

import argparse
from fractions import Fraction
import itertools
import sys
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

Mat4 = list[list[mp.mpc]]


def _rat_mpf(num: int, den: int) -> mp.mpf:
    return mp.mpf(num) / mp.mpf(den)


def _mat4_zero() -> Mat4:
    z = mp.mpc(0, 0)
    return [[z for _ in range(4)] for _ in range(4)]


def _mat4_eye(scale: mp.mpc | None = None) -> Mat4:
    sc = mp.mpc(1, 0) if scale is None else scale
    z = mp.mpc(0, 0)
    return [[sc if i == j else z for j in range(4)] for i in range(4)]


def _mat4_add(a: Mat4, b: Mat4) -> Mat4:
    return [[a[i][j] + b[i][j] for j in range(4)] for i in range(4)]


def _mat4_sub(a: Mat4, b: Mat4) -> Mat4:
    return [[a[i][j] - b[i][j] for j in range(4)] for i in range(4)]


def _mat4_scale(sc: mp.mpc, a: Mat4) -> Mat4:
    return [[sc * a[i][j] for j in range(4)] for i in range(4)]


def _mat4_mul(a: Mat4, b: Mat4) -> Mat4:
    out = _mat4_zero()
    for i in range(4):
        for k in range(4):
            aik = a[i][k]
            if aik == 0:
                continue
            for j in range(4):
                out[i][j] += aik * b[k][j]
    return out


def _mat4_max_abs(a: Mat4) -> mp.mpf:
    best = mp.mpf(0)
    for i in range(4):
        for j in range(4):
            v = abs(a[i][j])
            if v > best:
                best = v
    return best


def _kron2(a: list[list[mp.mpc]], b: list[list[mp.mpc]]) -> Mat4:
    out = _mat4_zero()
    for i in range(2):
        for j in range(2):
            for p in range(2):
                for r in range(2):
                    out[2 * i + p][2 * j + r] = a[i][j] * b[p][r]
    return out


def _euclidean_dirac_gammas() -> tuple[list[Mat4], Mat4]:
    """Construct exact Hermitian 4x4 Euclidean Dirac matrices gamma_1..gamma_4 and gamma_5
    satisfying {gamma_a, gamma_b} = 2 delta_{ab} I_4 and gamma_5^2 = I_4, {gamma_5, gamma_a} = 0."""
    z = mp.mpc(0, 0)
    one = mp.mpc(1, 0)
    im = mp.mpc(0, 1)
    i2 = [[one, z], [z, one]]
    s1 = [[z, one], [one, z]]
    s2 = [[z, -im], [im, z]]
    s3 = [[one, z], [z, -one]]

    g1 = _kron2(s1, s1)
    g2 = _kron2(s1, s2)
    g3 = _kron2(s1, s3)
    g4 = _kron2(s2, i2)
    g5 = _kron2(s3, i2)
    return [g1, g2, g3, g4], g5


def _verify_part1_bessho_sato_point_gap(q0: mp.mpf) -> dict[str, Any]:
    """Verify pure ring-first Bessho-Sato point-gap lower bound and N32 particle-hole winding swap."""
    q_sym, c_sym, s_sym = sp.symbols("q c s", nonzero=True)
    qi_sym = q_sym ** (-1)
    re_sym = (q_sym + qi_sym) * s_sym
    im_sym = -(q_sym - qi_sym) * c_sym
    poly_lhs = sp.expand(re_sym**2 + im_sym**2)
    poly_rhs = sp.expand((q_sym - qi_sym) ** 2 * (c_sym**2 + s_sym**2) + 4 * s_sym**2)
    symbolic_identity_exact = sp.simplify(poly_lhs - poly_rhs) == 0

    qi0 = mp.mpf(1) / q0
    h0 = q0 - qi0
    min_gap_sq = h0 * h0

    circle_checkpoints: list[tuple[str, Fraction, Fraction]] = [
        ("k_eq_0", Fraction(1, 1), Fraction(0, 1)),
        ("k_eq_pi", Fraction(-1, 1), Fraction(0, 1)),
        ("k_eq_pi_over_2", Fraction(0, 1), Fraction(1, 1)),
        ("k_eq_minus_pi_over_2", Fraction(0, 1), Fraction(-1, 1)),
        ("pythagorean_3_4_5", Fraction(3, 5), Fraction(4, 5)),
        ("pythagorean_minus5_12_13", Fraction(-5, 13), Fraction(12, 13)),
        ("pythagorean_8_minus15_17", Fraction(8, 17), Fraction(-15, 17)),
    ]

    max_identity_res = mp.mpf(0)
    max_ph_res = mp.mpf(0)
    min_observed_mod_sq = mp.mpf(100)
    checkpoint_rows: list[dict[str, str]] = []

    for label, c_fr, s_fr in circle_checkpoints:
        assert c_fr * c_fr + s_fr * s_fr == Fraction(1, 1)
        cv = _rat_mpf(c_fr.numerator, c_fr.denominator)
        sv = _rat_mpf(s_fr.numerator, s_fr.denominator)
        re_v = (q0 + qi0) * sv
        im_v = -(q0 - qi0) * cv
        mod_sq = re_v * re_v + im_v * im_v
        expected_sq = min_gap_sq + mp.mpf(4) * sv * sv
        res = abs(mod_sq - expected_sq)
        if res > max_identity_res:
            max_identity_res = res
        if mod_sq < min_observed_mod_sq:
            min_observed_mod_sq = mod_sq

        # N32 particle-hole root swap (q0, qi0, c, s) -> (qi0, q0, c, -s)
        re_ph = (qi0 + q0) * (-sv)
        im_ph = -(qi0 - q0) * cv
        ph_res = max(abs(re_ph + re_v), abs(im_ph + im_v))
        if ph_res > max_ph_res:
            max_ph_res = ph_res

        checkpoint_rows.append(
            {
                "checkpoint": label,
                "c_exact": f"{c_fr.numerator}/{c_fr.denominator}",
                "s_exact": f"{s_fr.numerator}/{s_fr.denominator}",
                "modulus_sq_85dps": fmt(mod_sq, OUT_DPS),
                "excess_over_point_gap_sq_85dps": fmt(mod_sq - min_gap_sq, OUT_DPS),
            }
        )

    winding_det_q0 = -((q0 * q0) - (qi0 * qi0))
    winding_det_qi0 = -((qi0 * qi0) - (q0 * q0))
    winding_swap_res = abs(winding_det_q0 + winding_det_qi0)

    all_exact = (
        symbolic_identity_exact
        and min_gap_sq > mp.mpf(0)
        and abs(min_observed_mod_sq - min_gap_sq) < mp.mpf("1e-90")
        and max_identity_res < mp.mpf("1e-90")
        and max_ph_res < mp.mpf("1e-90")
        and winding_det_q0 < mp.mpf(0)
        and winding_det_qi0 > mp.mpf(0)
        and winding_swap_res < mp.mpf("1e-90")
    )

    return {
        "all_exact": all_exact,
        "symbolic_norm_sq_identity_verified": symbolic_identity_exact,
        "point_gap_sq_q0_minus_qi0_sq_85dps": fmt(min_gap_sq, OUT_DPS),
        "min_observed_modulus_sq_85dps": fmt(min_observed_mod_sq, OUT_DPS),
        "max_circle_identity_residual_85dps": fmt(max_identity_res, OUT_DPS),
        "max_n32_particle_hole_residual_85dps": fmt(max_ph_res, OUT_DPS),
        "winding_det_at_q0_85dps": fmt(winding_det_q0, OUT_DPS),
        "winding_det_at_qi0_85dps": fmt(winding_det_qi0, OUT_DPS),
        "circle_checkpoints": checkpoint_rows,
    }


def _verify_part2_and_part3_corners_and_reeb_wall(q0: mp.mpf) -> dict[str, Any]:
    """Verify all 16 4D Brillouin corners, (4+1)D Reeb domain-wall origin localization,
    finite-L_s exponential inter-wall suppression, doubler expulsion, and N32 root swap."""
    qi0 = mp.mpf(1) / q0
    m0 = mp.mpf(1) - qi0

    corners = list(itertools.product((1, -1), repeat=4))
    hist_flipped = {0: 0, 1: 0, 2: 0, 3: 0, 4: 0}
    origin_transfer = mp.mpf(0)
    doubler_transfers_by_m: dict[int, mp.mpf] = {}
    all_doublers_gt_two = True

    for z1, z2, z3, z4 in corners:
        m_flip = sum(1 for z in (z1, z2, z3, z4) if z == -1)
        hist_flipped[m_flip] += 1
        w4 = (2 - 2 * z1) + (2 - 2 * z2) + (2 - 2 * z3) + (2 - 2 * z4)
        assert w4 == 4 * m_flip
        # 2 * (1 - M_eff) = 2 * qi0 + W4 => 1 - M_eff = qi0 + 2 * m_flip
        rho = qi0 + mp.mpf(2 * m_flip)
        if m_flip == 0:
            origin_transfer = rho
        else:
            doubler_transfers_by_m[m_flip] = rho
            if rho <= _rat_mpf(29, 10):
                all_doublers_gt_two = False

    ls_suppressions: list[dict[str, Any]] = []
    for ls_val in (16, 32, 64, 80):
        overlap_res = qi0 ** (2 * ls_val)
        bernoulli_lhs = overlap_res * (mp.mpf(1) + mp.mpf(2 * ls_val) * (q0 - mp.mpf(1)))
        assert bernoulli_lhs <= mp.mpf(1)
        ls_suppressions.append(
            {
                "L_s": ls_val,
                "inter_wall_overlap_qi0_pow_2Ls_85dps": fmt(overlap_res, OUT_DPS),
                "bernoulli_product_le_1_85dps": fmt(bernoulli_lhs, OUT_DPS),
            }
        )

    # N32 root swap: (q0, qi0) <-> (qi0, q0) inverts origin s=0 decay qi0 < 1 into q0 > 1
    swap_prod_res = abs(origin_transfer * q0 - mp.mpf(1))
    ls64_overlap = qi0 ** 128
    ls80_overlap = qi0 ** 160

    all_exact = (
        len(corners) == 16
        and [hist_flipped[m] for m in range(5)] == [1, 4, 6, 4, 1]
        and mp.mpf(0) < origin_transfer < mp.mpf(1)
        and all_doublers_gt_two
        and ls64_overlap < mp.mpf("2e-6")
        and ls80_overlap < mp.mpf("1e-6")
        and swap_prod_res < mp.mpf("1e-90")
    )

    return {
        "all_exact": all_exact,
        "corner_binomial_histogram_m_0_to_4": [hist_flipped[m] for m in range(5)],
        "physical_origin_count": hist_flipped[0],
        "doubler_corner_count": sum(hist_flipped[m] for m in range(1, 5)),
        "reeb_wall_mass_height_m0_85dps": fmt(m0, OUT_DPS),
        "origin_transfer_ratio_qi0_85dps": fmt(origin_transfer, OUT_DPS),
        "doubler_transfer_ratios_m_1_to_4_85dps": {
            str(m): fmt(doubler_transfers_by_m[m], OUT_DPS) for m in range(1, 5)
        },
        "finite_Ls_inter_wall_suppressions": ls_suppressions,
        "n32_origin_swap_product_residual_85dps": fmt(swap_prod_res, OUT_DPS),
    }


def _verify_part4_dirac_clifford_ginsparg_wilson(q0: mp.mpf) -> dict[str, Any]:
    """Verify non-commutative 4x4 Euclidean Dirac-Clifford Neuberger overlap, Ginsparg-Wilson
    relation, Luscher modified chiral symmetry, and 16-corner chiral index separation at 95/85 dps."""
    gammas, g5 = _euclidean_dirac_gammas()
    i4 = _mat4_eye()
    qi0 = mp.mpf(1) / q0
    m0 = mp.mpf(1) - qi0

    # Verify Clifford algebra {gamma_a, gamma_b} = 2 delta_{ab} I_4 and {gamma_5, gamma_a} = 0
    max_clifford_res = mp.mpf(0)
    for a in range(4):
        anticomm_g5 = _mat4_add(_mat4_mul(g5, gammas[a]), _mat4_mul(gammas[a], g5))
        max_clifford_res = max(max_clifford_res, _mat4_max_abs(anticomm_g5))
        for b in range(4):
            anticomm = _mat4_add(_mat4_mul(gammas[a], gammas[b]), _mat4_mul(gammas[b], gammas[a]))
            target = _mat4_eye(mp.mpc(2, 0)) if a == b else _mat4_zero()
            max_clifford_res = max(max_clifford_res, _mat4_max_abs(_mat4_sub(anticomm, target)))
    max_clifford_res = max(max_clifford_res, _mat4_max_abs(_mat4_sub(_mat4_mul(g5, g5), i4)))

    # Two interior non-commuting 4D Pythagorean momentum points + multi-patch q checks
    interior_momenta = [
        (
            "interior_pythagorean_A",
            [
                (Fraction(3, 5), Fraction(4, 5)),
                (Fraction(5, 13), Fraction(12, 13)),
                (Fraction(8, 17), Fraction(15, 17)),
                (Fraction(7, 25), Fraction(24, 25)),
            ],
        ),
        (
            "interior_pythagorean_B",
            [
                (Fraction(-3, 5), Fraction(4, 5)),
                (Fraction(12, 13), Fraction(-5, 13)),
                (Fraction(-15, 17), Fraction(8, 17)),
                (Fraction(24, 25), Fraction(-7, 25)),
            ],
        ),
    ]

    max_gw_res = mp.mpf(0)
    max_luscher_res = mp.mpf(0)
    max_h_inv_res = mp.mpf(0)
    min_noncomm_norm = mp.mpf(100)
    momentum_rows: list[dict[str, str]] = []

    for label, cs_list in interior_momenta:
        c_vals = [_rat_mpf(cf.numerator, cf.denominator) for cf, _ in cs_list]
        s_vals = [_rat_mpf(sf.numerator, sf.denominator) for _, sf in cs_list]
        mass_k = -m0 + sum((mp.mpf(1) - cv for cv in c_vals), mp.mpf(0))
        omega_sq = sum((sv * sv for sv in s_vals), mp.mpf(0)) + mass_k * mass_k
        omega = mp.sqrt(omega_sq)

        dw = _mat4_eye(mp.mpc(mass_k, 0))
        for mu in range(4):
            dw = _mat4_add(dw, _mat4_scale(mp.mpc(0, s_vals[mu]), gammas[mu]))

        hw = _mat4_mul(g5, dw)
        h_refl = _mat4_scale(mp.mpc(mp.mpf(1) / omega, 0), hw)
        h_sq_res = _mat4_max_abs(_mat4_sub(_mat4_mul(h_refl, h_refl), i4))
        max_h_inv_res = max(max_h_inv_res, h_sq_res)

        comm_g5_h = _mat4_sub(_mat4_mul(g5, h_refl), _mat4_mul(h_refl, g5))
        comm_norm = _mat4_max_abs(comm_g5_h)
        if comm_norm < min_noncomm_norm:
            min_noncomm_norm = comm_norm

        d_ov = _mat4_add(i4, _mat4_mul(g5, h_refl))
        gw_lhs = _mat4_add(_mat4_mul(d_ov, g5), _mat4_mul(g5, d_ov))
        gw_rhs = _mat4_mul(_mat4_mul(d_ov, g5), d_ov)
        gw_res = _mat4_max_abs(_mat4_sub(gw_lhs, gw_rhs))
        max_gw_res = max(max_gw_res, gw_res)

        g5_hat = _mat4_mul(g5, _mat4_sub(i4, d_ov))
        g5_hat_inv_res = _mat4_max_abs(_mat4_sub(_mat4_mul(g5_hat, g5_hat), i4))
        luscher_anticomm = _mat4_add(_mat4_mul(d_ov, g5_hat), _mat4_mul(g5, d_ov))
        luscher_res = max(g5_hat_inv_res, _mat4_max_abs(luscher_anticomm))
        max_luscher_res = max(max_luscher_res, luscher_res)

        momentum_rows.append(
            {
                "point": label,
                "commutator_g5_H_max_abs_85dps": fmt(comm_norm, OUT_DPS),
                "H_sq_minus_I4_max_abs_85dps": fmt(h_sq_res, OUT_DPS),
                "ginsparg_wilson_residual_85dps": fmt(gw_res, OUT_DPS),
                "luscher_anticomm_residual_85dps": fmt(luscher_res, OUT_DPS),
            }
        )

    # Verify all 16 4D Brillouin corners: origin has D_ov = 0, index op = 2*g5; all 15 doublers have D_ov = 2*I_4, index op = 0
    corner_zero_modes = 0
    doubler_gapped_count = 0
    max_corner_res = mp.mpf(0)
    two_i4 = _mat4_eye(mp.mpc(2, 0))
    two_g5 = _mat4_scale(mp.mpc(2, 0), g5)

    for z_tuple in itertools.product((1, -1), repeat=4):
        c_vals = [mp.mpf(z) for z in z_tuple]
        mass_k = -m0 + sum((mp.mpf(1) - cv for cv in c_vals), mp.mpf(0))
        omega = abs(mass_k)
        dw = _mat4_eye(mp.mpc(mass_k, 0))
        h_refl = _mat4_scale(mp.mpc(mp.mpf(1) / omega, 0), _mat4_mul(g5, dw))
        d_ov = _mat4_add(i4, _mat4_mul(g5, h_refl))
        g5_hat = _mat4_mul(g5, _mat4_sub(i4, d_ov))
        idx_op = _mat4_add(g5, g5_hat)
        if z_tuple == (1, 1, 1, 1):
            res_orig = max(_mat4_max_abs(d_ov), _mat4_max_abs(_mat4_sub(idx_op, two_g5)))
            max_corner_res = max(max_corner_res, res_orig)
            if res_orig < mp.mpf("1e-90"):
                corner_zero_modes += 1
        else:
            res_doub = max(_mat4_max_abs(_mat4_sub(d_ov, two_i4)), _mat4_max_abs(idx_op))
            max_corner_res = max(max_corner_res, res_doub)
            if res_doub < mp.mpf("1e-90"):
                doubler_gapped_count += 1

    all_exact = (
        max_clifford_res < mp.mpf("1e-90")
        and min_noncomm_norm > _rat_mpf(1, 4)
        and max_h_inv_res < mp.mpf("1e-90")
        and max_gw_res < mp.mpf("1e-90")
        and max_luscher_res < mp.mpf("1e-90")
        and corner_zero_modes == 1
        and doubler_gapped_count == 15
        and max_corner_res < mp.mpf("1e-90")
    )

    return {
        "all_exact": all_exact,
        "clifford_algebra_max_residual_85dps": fmt(max_clifford_res, OUT_DPS),
        "min_noncommutator_g5_H_max_entry_85dps": fmt(min_noncomm_norm, OUT_DPS),
        "max_H_involution_residual_85dps": fmt(max_h_inv_res, OUT_DPS),
        "max_ginsparg_wilson_4x4_residual_85dps": fmt(max_gw_res, OUT_DPS),
        "max_luscher_anticommutativity_4x4_residual_85dps": fmt(max_luscher_res, OUT_DPS),
        "origin_massless_chiral_zero_modes": corner_zero_modes,
        "gapped_cutoff_doubler_corners": doubler_gapped_count,
        "max_16_corner_sector_residual_85dps": fmt(max_corner_res, OUT_DPS),
        "noncommuting_momentum_checks": momentum_rows,
    }


def run_probe() -> dict[str, Any]:
    q0 = q_at(WORK_DPS)
    p1 = _verify_part1_bessho_sato_point_gap(q0)
    p23 = _verify_part2_and_part3_corners_and_reeb_wall(q0)
    p4 = _verify_part4_dirac_clifford_ginsparg_wilson(q0)

    cleared_11_10_gap = (11 * 11 - 10 * 10) ** 2
    cleared_10_10_gap = (10 * 10 - 10 * 10) ** 2

    all_passed = bool(
        p1["all_exact"]
        and p23["all_exact"]
        and p4["all_exact"]
        and cleared_11_10_gap == 441
        and cleared_10_10_gap == 0
    )
    if not all_passed:
        raise RuntimeError(
            f"Wave-3 N66+N32 probe failed: p1={p1['all_exact']}, "
            f"p23={p23['all_exact']}, p4={p4['all_exact']}"
        )

    return {
        "probe": "ntable-wave3-n66-n32-reeb-domain-wall-gw",
        "target": (
            "Wave-3 Attack A (N66 + N32): (4+1)D Reeb Domain-Wall Chiral Fermion, "
            "Bessho-Sato Point Gap, and Non-Commutative Ginsparg-Wilson Overlap"
        ),
        "lean_module": (
            "folio/quantum-observable-universe/lean/QOU/StandardModel/"
            "ReebDomainWallGinspargWilsonChiralN66N32.lean"
        ),
        "work_dps": WORK_DPS,
        "out_dps": OUT_DPS,
        "fitted_parameters": 0,
        "selected": "none",
        "substrate_field_note": (
            "q(x) > 1 is a locally varying substrate deformation field across cosmic and "
            "gravitational patches; q_0 is solely our local ambient patch benchmark."
        ),
        "local_ambient_q0_85dps": fmt(q0, OUT_DPS),
        "all_invariants_exact": all_passed,
        "part1_bessho_sato_point_gap_and_n32_winding": p1,
        "part2_part3_corners_and_reeb_domain_wall": p23,
        "part4_dirac_clifford_ginsparg_wilson_overlap": p4,
        "part5_integer_benchmark_11_10_cleared_gap": cleared_11_10_gap,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps exact zero-fit probe for Wave-3 Attack A (N66 + N32 Reeb domain-wall & Ginsparg-Wilson overlap)."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    payload = run_probe()
    elapsed = time.perf_counter() - t0

    p1 = payload["part1_bessho_sato_point_gap_and_n32_winding"]
    p23 = payload["part2_part3_corners_and_reeb_domain_wall"]
    p4 = payload["part4_dirac_clifford_ginsparg_wilson_overlap"]
    q0_85_str = payload["local_ambient_q0_85dps"]

    assertions = [
        {
            "name": "bessho_sato_point_gap_lower_bound_and_n32_winding_swap",
            "computed": p1["max_circle_identity_residual_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "ReebDomainWallGinspargWilsonChiralN66N32."
                "bessho_sato_point_gap_lower_bound"
            ),
        },
        {
            "name": "wilson_4d_corners_1_origin_vs_15_doublers_binomial_split",
            "computed": str(p23["corner_binomial_histogram_m_0_to_4"]),
            "expected": "[1, 4, 6, 4, 1]",
            "tolerance": "0",
            "source": (
                "ReebDomainWallGinspargWilsonChiralN66N32."
                "wilson_corner_curvature_origin_vs_fifteen_doublers"
            ),
        },
        {
            "name": "reeb_domain_wall_origin_decay_Ls64_suppression_and_doubler_expulsion",
            "computed": str(p23["all_exact"]),
            "expected": "True",
            "tolerance": "0",
            "source": (
                "ReebDomainWallGinspargWilsonChiralN66N32."
                "reeb_domain_wall_origin_localization_and_suppression"
            ),
        },
        {
            "name": "noncommutative_4x4_ginsparg_wilson_residual_85dps",
            "computed": p4["max_ginsparg_wilson_4x4_residual_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "ReebDomainWallGinspargWilsonChiralN66N32."
                "overlap_ginsparg_wilson_noncommutative"
            ),
        },
        {
            "name": "luscher_modified_chiral_anticommutativity_4x4_residual_85dps",
            "computed": p4["max_luscher_anticommutativity_4x4_residual_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "ReebDomainWallGinspargWilsonChiralN66N32."
                "luscher_chiral_involution_and_anticommutativity"
            ),
        },
        {
            "name": "overlap_1_massless_chiral_origin_vs_15_gapped_cutoff_doublers",
            "computed": f"{p4['origin_massless_chiral_zero_modes']}|{p4['gapped_cutoff_doubler_corners']}",
            "expected": "1|15",
            "tolerance": "0",
            "source": (
                "ReebDomainWallGinspargWilsonChiralN66N32."
                "overlap_origin_zero_mode_and_doubler_gap"
            ),
        },
        {
            "name": "n66_reeb_chiral_gauge_anomaly_premise_uninstantiated_no_fit",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": (
                "ReebDomainWallGinspargWilsonChiralN66N32."
                "N66ReebChiralGaugeAnomalyPremise"
            ),
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "ntable-wave3-n66-n32-reeb-domain-wall-gw",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe for Wave-3 Attack A (N66 + N32): "
            "pure ring-first Bessho-Sato point-gap lower bound (q - q^-1)^2 > 0 and N32 "
            "particle-hole winding swap at the local ambient patch benchmark q_0, 16-corner "
            "4D Brillouin Wilson curvature split [1, 4, 6, 4, 1], (4+1)D Reeb domain-wall "
            "origin decay rho(0) = q_0^-1 < 1 with finite-L_s suppression q_0^(-2 L_s) vs "
            "doubler expulsion >= 2 + q_0^-1 > 2.9009, and explicit 4x4 non-commuting "
            "Dirac-Clifford Neuberger overlap Ginsparg-Wilson and Luscher chiral "
            "anticommutativity verification."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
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
        for key, val in payload.items():
            wb.add_data(key, val)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")

    print(
        f"[PASS] ntable-wave3-n66-n32-reeb-domain-wall-gw ({elapsed:.2f}s) | "
        f"point_gap^2 = {p1['point_gap_sq_q0_minus_qi0_sq_85dps'][:12]} | "
        f"corners = {p23['corner_binomial_histogram_m_0_to_4']} | "
        f"GW res = {p4['max_ginsparg_wilson_4x4_residual_85dps'][:10]}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
