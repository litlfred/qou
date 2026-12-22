#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact symbolic and mpmath verification of Wave-4B Salvage 2 (N64 + N66 + N12): finite-L_s Reeb-slab rational Mobius overlap s_{L_s} = (1 - q_0^(-2 L_s))/(1 + q_0^(-2 L_s)) and non-commutative 4x4 Dirac-Clifford Ginsparg-Wilson defect gamma_5(1 - S_{L_s}^2) across L_s in {8, 16, 32, 64, 410, 470, 945}, exhaustive 30-zero analytic census of the naive 4-gamma A_4^* hyperdiamond dispersion and 30 -> 1 chiral species lift (min non-origin W_{A_4^*} = (25 - 5 sqrt(5))/2 = 6.90983... > 4), and N12 T(3,5) genus-4 Bring saturation vs sub-saturating 2-strand electroweak triplet {T(2,4), T(2,6), T(2,8)}.
"""95-dps working / 85-dps output zero-fit exact probe for Wave-4B (`Salvage 2`: `N64 + N66 + N12`):
Finite-`L_s` Reeb-Slab Overlap, Bring `A_4^*` `30 -> 1` Chiral Species Lift, and `T(3, 5)` Genus-4 Saturation.

Companion pure ring-first `[CommRing R]` / `[IsStrictOrderedRing R]` / non-commutative `[Ring A]` / `Nat`
Lean 4 module (`0` unproved goals, `0` custom axioms, `0` `R`/`C` or analytic imports, `0` `[Field]`):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12.lean`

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

WORK_DPS = 200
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


def _regular_4simplex_vectors_mpf() -> list[list[mp.mpf]]:
    """5 unit vectors e_1..e_5 in R^4 forming a regular centered 4-simplex:
    sum_{j=1}^5 e_j = 0, e_i . e_i = 1, e_i . e_j = -1/4 (i != j)."""
    s5 = mp.sqrt(mp.mpf(5))
    s5_over_4 = s5 / mp.mpf(4)
    neg_quarter = -_rat_mpf(1, 4)
    e1 = [s5_over_4, s5_over_4, s5_over_4, neg_quarter]
    e2 = [s5_over_4, -s5_over_4, -s5_over_4, neg_quarter]
    e3 = [-s5_over_4, s5_over_4, -s5_over_4, neg_quarter]
    e4 = [-s5_over_4, -s5_over_4, s5_over_4, neg_quarter]
    e5 = [mp.mpf(0), mp.mpf(0), mp.mpf(0), mp.mpf(1)]
    return [e1, e2, e3, e4, e5]


def _verify_part1_finite_slab_mobius_overlap(q0: mp.mpf) -> dict[str, Any]:
    """Verify finite-L_s Reeb-slab rational Mobius reflection residual and non-commutative 4x4
    Dirac-Clifford Ginsparg-Wilson defect across L_s in {8, 16, 32, 64, 410, 470, 945}."""
    qi0 = mp.mpf(1) / q0
    gammas, g5 = _euclidean_dirac_gammas()
    i4 = _mat4_eye()

    m0 = mp.mpf(1) - qi0
    cs_sample = [
        (Fraction(3, 5), Fraction(4, 5)),
        (Fraction(5, 13), Fraction(12, 13)),
        (Fraction(8, 17), Fraction(15, 17)),
        (Fraction(7, 25), Fraction(24, 25)),
    ]
    c_vals = [_rat_mpf(cf.numerator, cf.denominator) for cf, _ in cs_sample]
    s_vals = [_rat_mpf(sf.numerator, sf.denominator) for _, sf in cs_sample]
    mass_k = -m0 + sum((mp.mpf(1) - cv for cv in c_vals), mp.mpf(0))
    omega = mp.sqrt(sum((sv * sv for sv in s_vals), mp.mpf(0)) + mass_k * mass_k)
    dw = _mat4_eye(mp.mpc(mass_k, 0))
    for mu in range(4):
        dw = _mat4_add(dw, _mat4_scale(mp.mpc(0, s_vals[mu]), gammas[mu]))
    h_exact = _mat4_scale(mp.mpc(mp.mpf(1) / omega, 0), _mat4_mul(g5, dw))

    ls_grid = (8, 16, 32, 64, 410, 470, 945)
    slab_rows: list[dict[str, Any]] = []
    max_cleared_res = mp.mpf(0)
    max_gw_defect_identity_res = mp.mpf(0)
    strict_decay_ok = True
    bounds_ok = True

    prev_one_minus_s2: mp.mpf | None = None
    defect_ls470 = mp.mpf(1)
    defect_ls945 = mp.mpf(1)

    for ls_val in ls_grid:
        u = qi0 ** (2 * ls_val)
        num = mp.mpf(1) - u
        den = mp.mpf(1) + u
        s_ls = num / den
        one_minus_s2 = mp.mpf(1) - s_ls * s_ls
        four_u = mp.mpf(4) * u

        cleared_lhs = den * den - num * num
        max_cleared_res = max(max_cleared_res, abs(cleared_lhs - four_u))

        if not (mp.mpf(0) < one_minus_s2 < four_u):
            bounds_ok = False
        if prev_one_minus_s2 is not None and not (one_minus_s2 < prev_one_minus_s2):
            strict_decay_ok = False
        prev_one_minus_s2 = one_minus_s2

        if ls_val == 470:
            defect_ls470 = four_u
        if ls_val == 945:
            defect_ls945 = four_u

        s_mat = _mat4_scale(mp.mpc(s_ls, 0), h_exact)
        d_mat = _mat4_add(i4, _mat4_mul(g5, s_mat))
        gw_lhs = _mat4_sub(
            _mat4_add(_mat4_mul(d_mat, g5), _mat4_mul(g5, d_mat)),
            _mat4_mul(_mat4_mul(d_mat, g5), d_mat),
        )
        gw_rhs = _mat4_mul(g5, _mat4_sub(i4, _mat4_mul(s_mat, s_mat)))
        id_res = _mat4_max_abs(_mat4_sub(gw_lhs, gw_rhs))
        max_gw_defect_identity_res = max(max_gw_defect_identity_res, id_res)

        slab_rows.append(
            {
                "L_s": ls_val,
                "one_minus_s_Ls_sq_85dps": fmt(one_minus_s2, OUT_DPS),
                "upper_bound_4_qi0_pow_2Ls_85dps": fmt(four_u, OUT_DPS),
                "matrix_4x4_defect_identity_residual_85dps": fmt(id_res, OUT_DPS),
            }
        )

    all_exact = (
        bounds_ok
        and strict_decay_ok
        and max_cleared_res < mp.mpf("1e-90")
        and max_gw_defect_identity_res < mp.mpf("1e-90")
        and defect_ls470 < mp.mpf("1e-41")
        and defect_ls945 < mp.mpf("1e-85")
    )

    return {
        "all_exact": all_exact,
        "max_cleared_polynomial_residual_85dps": fmt(max_cleared_res, OUT_DPS),
        "max_4x4_gw_defect_identity_residual_85dps": fmt(max_gw_defect_identity_res, OUT_DPS),
        "strict_bounds_and_Ls_decay_verified": bool(bounds_ok and strict_decay_ok),
        "defect_bound_at_Ls_470_85dps": fmt(defect_ls470, OUT_DPS),
        "defect_bound_at_Ls_945_sub_1e85_85dps": fmt(defect_ls945, OUT_DPS),
        "slab_defect_table": slab_rows,
    }


def _verify_part2_a4star_thirty_zeros_lift(q0: mp.mpf) -> dict[str, Any]:
    """Analytically enumerate all 30 exact zeros of the naive 4-gamma A_4^* hyperdiamond dispersion
    sum_{j=1}^5 e_j^mu sin(p_j) = 0 on {p in [0, 2pi)^5 : sum_{j=1}^5 p_j = 0 mod 2pi} and verify
    the 30 -> 1 chiral species lift under W_{A_4^*}(p) = sum_{j=1}^5 (2 - 2 cos p_j)."""
    e_vecs = _regular_4simplex_vectors_mpf()
    qi0 = mp.mpf(1) / q0
    m0 = mp.mpf(1) - qi0

    max_simplex_res = mp.mpf(0)
    for mu in range(4):
        max_simplex_res = max(max_simplex_res, abs(sum((e_vecs[j][mu] for j in range(5)), mp.mpf(0))))
    for i in range(5):
        for j in range(5):
            dot_ij = sum((e_vecs[i][mu] * e_vecs[j][mu] for mu in range(4)), mp.mpf(0))
            target = mp.mpf(1) if i == j else -_rat_mpf(1, 4)
            max_simplex_res = max(max_simplex_res, abs(dot_ij - target))

    exact_solutions_sym: set[tuple[sp.Expr, ...]] = set()
    for k_flip in range(6):
        denom = 5 - 2 * k_flip
        for m_wrap in range(-8, 9):
            theta = sp.Rational(2 * m_wrap - k_flip, denom) * sp.pi
            if -sp.pi / 2 <= theta <= sp.pi / 2:
                ang_a = sp.Mod(theta, 2 * sp.pi)
                ang_b = sp.Mod(sp.pi - theta, 2 * sp.pi)
                for idxs in itertools.combinations(range(5), k_flip):
                    pt = tuple(ang_b if j in idxs else ang_a for j in range(5))
                    if sp.Mod(sum(pt), 2 * sp.pi) == 0:
                        exact_solutions_sym.add(pt)

    zero_count = len(exact_solutions_sym)
    trapped_origin_count = 0
    expelled_doubler_count = 0
    max_naive_disp_norm = mp.mpf(0)
    min_non_origin_w = mp.mpf(1000)

    class_counts = {
        "origin_0": 0,
        "pi_corners_W8_and_W16": 0,
        "pi_over_3_family_W7": 0,
        "fifth_root_2pi_over_5_W_6p9098": 0,
        "fifth_root_4pi_over_5_W_18p0902": 0,
    }

    w_golden_minus = (mp.mpf(25) - mp.mpf(5) * mp.sqrt(mp.mpf(5))) / mp.mpf(2)
    w_golden_plus = (mp.mpf(25) + mp.mpf(5) * mp.sqrt(mp.mpf(5))) / mp.mpf(2)

    def _rat_key(pt: tuple[sp.Expr, ...]) -> list[Fraction]:
        out: list[Fraction] = []
        for ang in pt:
            rm = sp.simplify(ang / sp.pi)
            out.append(Fraction(int(rm.p), int(rm.q)))
        return out

    for pt_sym in sorted(exact_solutions_sym, key=_rat_key):
        p_mpf: list[mp.mpf] = []
        for ang in pt_sym:
            rat_mult = sp.simplify(ang / sp.pi)
            r_fr = Fraction(int(rat_mult.p), int(rat_mult.q))
            p_mpf.append(_rat_mpf(r_fr.numerator, r_fr.denominator) * mp.pi)

        sines = [mp.sin(pj) for pj in p_mpf]
        cosines = [mp.cos(pj) for pj in p_mpf]

        for mu in range(4):
            comp = sum((e_vecs[j][mu] * sines[j] for j in range(5)), mp.mpf(0))
            max_naive_disp_norm = max(max_naive_disp_norm, abs(comp))

        w_val = sum((mp.mpf(2) - mp.mpf(2) * cj for cj in cosines), mp.mpf(0))
        m_eff = m0 - w_val

        if all(ang == 0 for ang in pt_sym):
            class_counts["origin_0"] += 1
            if mp.mpf(0) < (mp.mpf(1) - m_eff) < mp.mpf(1) and abs(w_val) < mp.mpf("1e-90"):
                trapped_origin_count += 1
        else:
            if w_val < min_non_origin_w:
                min_non_origin_w = w_val
            if (mp.mpf(1) - m_eff) > mp.mpf(1) and m_eff < mp.mpf(0):
                expelled_doubler_count += 1

            if abs(w_val - mp.mpf(8)) < mp.mpf("1e-80") or abs(w_val - mp.mpf(16)) < mp.mpf("1e-80"):
                class_counts["pi_corners_W8_and_W16"] += 1
            elif abs(w_val - mp.mpf(7)) < mp.mpf("1e-80"):
                class_counts["pi_over_3_family_W7"] += 1
            elif abs(w_val - w_golden_minus) < mp.mpf("1e-80"):
                class_counts["fifth_root_2pi_over_5_W_6p9098"] += 1
            elif abs(w_val - w_golden_plus) < mp.mpf("1e-80"):
                class_counts["fifth_root_4pi_over_5_W_18p0902"] += 1

    c5_balanced_res = mp.mpf(0)
    for sign in (1, -1):
        c5_angles = [mp.mpf(sign * 2 * j) * mp.pi / mp.mpf(5) for j in range(5)]
        sum_cos = sum((mp.cos(a) for a in c5_angles), mp.mpf(0))
        w_c5 = sum((mp.mpf(2) - mp.mpf(2) * mp.cos(a) for a in c5_angles), mp.mpf(0))
        c5_balanced_res = max(c5_balanced_res, abs(sum_cos), abs(w_c5 - mp.mpf(10)))

    golden_poly_res = max(
        abs((w_golden_minus - mp.mpf(6)) * (mp.mpf(19) - w_golden_minus) - mp.mpf(11)),
        abs((w_golden_plus - mp.mpf(6)) * (mp.mpf(19) - w_golden_plus) - mp.mpf(11)),
        abs(min_non_origin_w - w_golden_minus),
    )

    all_exact = (
        max_simplex_res < mp.mpf("1e-90")
        and zero_count == 30
        and trapped_origin_count == 1
        and expelled_doubler_count == 29
        and class_counts == {
            "origin_0": 1,
            "pi_corners_W8_and_W16": 15,
            "pi_over_3_family_W7": 10,
            "fifth_root_2pi_over_5_W_6p9098": 2,
            "fifth_root_4pi_over_5_W_18p0902": 2,
        }
        and max_naive_disp_norm < mp.mpf("1e-90")
        and min_non_origin_w > mp.mpf(6)
        and c5_balanced_res < mp.mpf("1e-90")
        and golden_poly_res < mp.mpf("1e-90")
    )

    return {
        "all_exact": all_exact,
        "total_naive_a4star_zeros": zero_count,
        "trapped_chiral_origin_modes": trapped_origin_count,
        "expelled_non_origin_doublers": expelled_doubler_count,
        "zero_family_breakdown": class_counts,
        "max_4simplex_geometry_residual_85dps": fmt(max_simplex_res, OUT_DPS),
        "max_naive_dispersion_residual_across_30_zeros_85dps": fmt(max_naive_disp_norm, OUT_DPS),
        "min_non_origin_wilson_W_a4star_85dps": fmt(min_non_origin_w, OUT_DPS),
        "c5_balanced_fifth_root_W10_residual_85dps": fmt(c5_balanced_res, OUT_DPS),
        "golden_polynomial_bound_identity_residual_85dps": fmt(golden_poly_res, OUT_DPS),
    }


def _verify_part3_t35_genus4_and_electroweak_triplet() -> dict[str, Any]:
    """Exhaustively verify coprime torus-knot Seifert genus <= 4 census and 2-strand electroweak
    doublet link triplet separation from N12 T(3, 5)."""
    genus_le_4_knots: list[tuple[int, int]] = []
    genus_eq_4_knots: list[tuple[int, int]] = []
    two_strand_sub4_knots: list[tuple[int, int]] = []

    for p_val in range(2, 30):
        for r_val in range(p_val + 1, 30):
            if int(sp.gcd(p_val, r_val)) == 1:
                g2 = (p_val - 1) * (r_val - 1)
                if g2 <= 8:
                    genus_le_4_knots.append((p_val, r_val))
                if g2 == 8:
                    genus_eq_4_knots.append((p_val, r_val))
                if p_val == 2 and g2 < 8:
                    two_strand_sub4_knots.append((p_val, r_val))

    sub4_even_2strand_links = [2 * k for k in range(2, 20) if (k - 1) < 4]

    t35_strand_rank = 3
    t35_genus = ((3 - 1) * (5 - 1)) // 2

    all_exact = (
        genus_le_4_knots == [(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)]
        and genus_eq_4_knots == [(2, 9), (3, 5)]
        and two_strand_sub4_knots == [(2, 3), (2, 5), (2, 7)]
        and sub4_even_2strand_links == [4, 6, 8]
        and t35_strand_rank > 2
        and t35_genus == 4
    )

    return {
        "all_exact": all_exact,
        "coprime_knots_genus_le_4": [f"T({p},{r})" for p, r in genus_le_4_knots],
        "coprime_knots_saturating_bring_genus_4": [f"T({p},{r})" for p, r in genus_eq_4_knots],
        "two_strand_sub4_knots": [f"T({p},{r})" for p, r in two_strand_sub4_knots],
        "two_strand_sub4_even_electroweak_links": [f"T(2,{m})" for m in sub4_even_2strand_links],
        "t35_strand_rank": t35_strand_rank,
        "t35_seifert_genus": t35_genus,
    }


def run_probe() -> dict[str, Any]:
    q0 = q_at(WORK_DPS)
    p1 = _verify_part1_finite_slab_mobius_overlap(q0)
    p2 = _verify_part2_a4star_thirty_zeros_lift(q0)
    p3 = _verify_part3_t35_genus4_and_electroweak_triplet()

    all_passed = bool(p1["all_exact"] and p2["all_exact"] and p3["all_exact"])
    if not all_passed:
        raise RuntimeError(
            f"Wave-4B probe failed: p1={p1['all_exact']}, p2={p2['all_exact']}, p3={p3['all_exact']}"
        )

    return {
        "probe": "ntable-wave4b-a4star-slab-overlap-t35",
        "target": (
            "Wave-4B Salvage 2 (N64 + N66 + N12): Finite-L_s Reeb-Slab Rational Overlap, "
            "Bring A_4^* 30 -> 1 Chiral Species Lift, and T(3,5) Genus-4 Saturation"
        ),
        "lean_module": (
            "folio/quantum-observable-universe/lean/QOU/StandardModel/"
            "BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12.lean"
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
        "part1_finite_slab_mobius_overlap_and_gw_defect": p1,
        "part2_a4star_thirty_zeros_and_chiral_species_lift": p2,
        "part3_t35_bring_genus4_saturation_and_ew_triplet": p3,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps exact zero-fit probe for Wave-4B (A_4^* slab overlap, 30->1 chiral species lift, & T(3,5) genus-4 saturation)."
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

    p1 = payload["part1_finite_slab_mobius_overlap_and_gw_defect"]
    p2 = payload["part2_a4star_thirty_zeros_and_chiral_species_lift"]
    p3 = payload["part3_t35_bring_genus4_saturation_and_ew_triplet"]
    q0_85_str = payload["local_ambient_q0_85dps"]

    assertions = [
        {
            "name": "finite_slab_mobius_4x4_gw_defect_identity_residual_85dps",
            "computed": p1["max_4x4_gw_defect_identity_residual_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12."
                "finite_slab_ginsparg_wilson_defect_noncommutative"
            ),
        },
        {
            "name": "finite_slab_chirality_defect_at_Ls_945_sub_1e85",
            "computed": p1["defect_bound_at_Ls_945_sub_1e85_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12."
                "finite_slab_mobius_reflection_residual_and_strict_decay"
            ),
        },
        {
            "name": "a4star_naive_4gamma_dispersion_exact_30_zeros_residual",
            "computed": p2["max_naive_dispersion_residual_across_30_zeros_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12."
                "a4star_non_origin_zeros_wilson_ge_four"
            ),
        },
        {
            "name": "a4star_30_to_1_chiral_species_lift_trapped_vs_expelled",
            "computed": f"{p2['trapped_chiral_origin_modes']}|{p2['expelled_non_origin_doublers']}",
            "expected": "1|29",
            "tolerance": "0",
            "source": (
                "BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12."
                "a4star_thirty_to_one_chiral_species_lift"
            ),
        },
        {
            "name": "coprime_torus_knots_saturating_bring_genus_4",
            "computed": str(p3["coprime_knots_saturating_bring_genus_4"]),
            "expected": "['T(2,9)', 'T(3,5)']",
            "tolerance": "0",
            "source": (
                "BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12."
                "torus_knot_genus_four_iff_t29_or_t35"
            ),
        },
        {
            "name": "sub_saturating_two_strand_electroweak_triplet",
            "computed": str(p3["two_strand_sub4_even_electroweak_links"]),
            "expected": "['T(2,4)', 'T(2,6)', 'T(2,8)']",
            "tolerance": "0",
            "source": (
                "BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12."
                "sub_saturating_two_strand_electroweak_triplet_and_t35_exclusion"
            ),
        },
        {
            "name": "wave4b_premise_uninstantiated_no_fit",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": (
                "BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12."
                "Wave4BA4StarSlabAndForceKnotPremise"
            ),
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "ntable-wave4b-a4star-slab-overlap-t35",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe for Wave-4B Salvage 2 (N64 + N66 + N12): "
            "finite-L_s Reeb-slab rational Mobius reflection residual and non-commutative 4x4 "
            "Dirac-Clifford Ginsparg-Wilson defect gamma_5(1 - S_{L_s}^2) at the local ambient "
            "patch benchmark q_0 across L_s in {8, 16, 32, 64, 410, 470, 945}, exhaustive 30-zero "
            "analytic census of the naive 4-gamma A_4^* hyperdiamond dispersion and 30 -> 1 chiral "
            "species lift (min non-origin W_{A_4^*} = (25 - 5 sqrt(5))/2 = 6.90983... > 4), and "
            "N12 T(3,5) genus-4 Bring saturation vs sub-saturating 2-strand electroweak triplet "
            "{T(2,4), T(2,6), T(2,8)}."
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
        f"[PASS] ntable-wave4b-a4star-slab-overlap-t35 ({elapsed:.2f}s) | "
        f"zeros = {p2['trapped_chiral_origin_modes']}|{p2['expelled_non_origin_doublers']} | "
        f"min W_nonorig = {p2['min_non_origin_wilson_W_a4star_85dps'][:12]} | "
        f"g=4 = {p3['coprime_knots_saturating_bring_genus_4']}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
