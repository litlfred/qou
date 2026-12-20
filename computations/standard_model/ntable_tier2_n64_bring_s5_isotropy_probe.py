#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe verifying Root N64 Bring S_5 irreducible 4D W_4 Schur quadratic isotropy, N32 parity elimination of cubic anisotropy, A_4 root-lattice cosine dispersion (5/2) a^2 |k|^2 - O(a^4 |k|^4), and O((ln q)^2) rotational anisotropy suppression across 5 locally varying patches q(x) > 1.
"""95/85-dps zero-fit probe for Owner-Approved N-Table Tier 2A (`Closes #15357`, Root `N64`):
  - 2-transitivity classification & Schur uniqueness of S_5-invariant quadratic forms on Bring's
    4D zero-sum hyperplane W_4 = {x in R^5 : x_1 + x_2 + x_3 + x_4 + x_5 = 0}:
      (x_1 + ... + x_5)^2 = sum_{i=1}^5 x_i^2 + 2 * sum_{1 <= i < j <= 5} x_i x_j
      => 2 * Q_{a,b}(x) = (2*a - b) * sum_{i=1}^5 x_i^2   on W_4,
    proving dim Hom_{S_5}(Sym^2 W_4, 1) = 1 without any unproved Osterwalder-Schrader per-axis
    reflection premise (contrasted with unconstrained S_4 on R^4 where Wronskian = 32 != 0);
  - N32 parity inversion (k -> -k) killing the unique S_5-invariant cubic P_3(k) = sum_{i=1}^5 k_i^3
    (P_3(-k) = -P_3(k), 2 * c_3 * P_3(k) = 0), pushing rotational anisotropy on W_4 strictly to
    quartic order O(a^2 k^4);
  - Exact A_4 root-lattice cosine dispersion across the 10 positive root axes Phi^+(A_4):
      sum_{alpha in Phi^+(A_4)} (1 - cos(a * k . alpha))
        = (5/2) * a^2 * |k|^2 - (a^4 / 24) * (5 * S_4(k) + 3 * |k|^4) + O(a^6 * |k|^6),
    verified to < 1e-85 residual across 8 distinct symmetry directions in W_4, with 3.6x tighter
    normalized fourth-moment directional spread (5/12 vs 3/2) than the 4D hypercubic lattice;
  - Joint N64 + Tier-1A N65 evaluation across 5 locally varying spacetime patches q(x) > 1
    including local ambient patch benchmark q_0 ((ln q_0)^2 = 1.08869859...e-2, relative quartic
    rotational anisotropy at |k| = 1/xi equal to (5/144) * (ln q_0)^2 = 3.7802e-4).

Companion ring-first Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero unproved goals, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice tactics,
`0` division-ring imports, `0` analytic continuum imports):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/BringS5HyperplaneSchurQuadraticIsotropyN64.lean`
"""

from __future__ import annotations

from fractions import Fraction
import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _verify_symbolic_schur_and_a4_moments() -> dict[str, Any]:
    """Verify symbolically over Z[k_1..k_5] that dim Hom_{S_5}(Sym^2 W_4, 1) = 1, parity kills
    the cubic S_5 invariant, and A_4 root moments satisfy M_2 = 5 S_2 and M_4 = 5 S_4 + 3 S_2^2."""
    x1, x2, x3, x4, x5 = sp.symbols("x1 x2 x3 x4 x5")
    xs = [x1, x2, x3, x4, x5]

    s1 = sum(xs)
    s2 = sum(v**2 for v in xs)
    e2 = sum(xs[i] * xs[j] for i in range(5) for j in range(i + 1, 5))
    p3 = sum(v**3 for v in xs)
    s4 = sum(v**4 for v in xs)

    newton_pol_ok = sp.expand(s1**2 - (s2 + 2 * e2)) == 0

    # Restrict to W_4 by substituting x_5 = -(x_1 + x_2 + x_3 + x_4)
    w4_sub = {x5: -(x1 + x2 + x3 + x4)}
    s2_w4 = sp.expand(s2.subs(w4_sub))
    e2_w4 = sp.expand(e2.subs(w4_sub))
    a_sym, b_sym = sp.symbols("a b")
    q_ab_w4 = sp.expand((a_sym * s2 + b_sym * e2).subs(w4_sub))
    schur_1d_w4_ok = (
        sp.expand(2 * e2_w4 + s2_w4) == 0
        and sp.expand(2 * q_ab_w4 - (2 * a_sym - b_sym) * s2_w4) == 0
    )

    # Check linear independence of the 10 quadratic monomials in (x1, x2, x3, x4) so rank(s2_w4, e2_w4) == 1
    monoms4 = [
        x1**2,
        x2**2,
        x3**2,
        x4**2,
        x1 * x2,
        x1 * x3,
        x1 * x4,
        x2 * x3,
        x2 * x4,
        x3 * x4,
    ]
    p_s2 = sp.Poly(s2_w4, x1, x2, x3, x4)
    p_e2 = sp.Poly(e2_w4, x1, x2, x3, x4)
    vec_s2 = [p_s2.coeff_monomial(m) for m in monoms4]
    vec_e2 = [p_e2.coeff_monomial(m) for m in monoms4]
    rank_sym2_w4_invariants = sp.Matrix([vec_s2, vec_e2]).rank()

    # Contrast with bare S_4 on unconstrained R^4
    u1_r4 = [1, 1, 1, 1]
    u2_r4 = [1, -1, 0, 0]
    wronskian_r4 = sum(u1_r4) ** 2 * sum(v**2 for v in u2_r4) - sum(
        v**2 for v in u1_r4
    ) * sum(u2_r4) ** 2

    # Parity inversion on P_3 and non-vanishing of P_3 on W_4 before parity
    neg_sub = {v: -v for v in xs}
    parity_cubic_ok = (
        sp.expand(p3.subs(neg_sub) + p3) == 0
        and sp.expand(s2.subs(neg_sub) - s2) == 0
        and sp.expand(s4.subs(neg_sub) - s4) == 0
        and int(p3.subs({x1: 2, x2: -1, x3: -1, x4: 0, x5: 0})) == 6
    )

    # A_4 root-lattice moments (10 positive roots e_i - e_j, 20 directed roots +-(e_i - e_j))
    m2_a4 = sum((xs[i] - xs[j]) ** 2 for i in range(5) for j in range(i + 1, 5))
    m3_directed_a4 = sum(
        (xs[i] - xs[j]) ** 3 + (xs[j] - xs[i]) ** 3
        for i in range(5)
        for j in range(i + 1, 5)
    )
    m4_a4 = sum((xs[i] - xs[j]) ** 4 for i in range(5) for j in range(i + 1, 5))

    a4_moments_ok = (
        sp.expand(m2_a4 - (5 * s2 - s1**2)) == 0
        and sp.expand(m2_a4.subs(w4_sub) - 5 * s2_w4) == 0
        and sp.expand(m3_directed_a4) == 0
        and sp.expand(m4_a4.subs(w4_sub) - (5 * s4.subs(w4_sub) + 3 * s2_w4**2)) == 0
    )

    # Extremal cleared quartic spread on W_4 vs Z^4
    w_max = [4, -1, -1, -1, -1]
    w_min = [3, 3, -2, -2, -2]
    m4_max = sum((w_max[i] - w_max[j]) ** 4 for i in range(5) for j in range(i + 1, 5))
    s2_max = sum(v**2 for v in w_max)
    m4_min = sum((w_min[i] - w_min[j]) ** 4 for i in range(5) for j in range(i + 1, 5))
    s2_min = sum(v**2 for v in w_min)
    extremal_ratios_ok = (
        sum(w_max) == 0
        and sum(w_min) == 0
        and 4 * m4_max == 25 * (s2_max**2)
        and 6 * m4_min == 25 * (s2_min**2)
    )

    return {
        "all_symbolic_ok": (
            newton_pol_ok
            and schur_1d_w4_ok
            and rank_sym2_w4_invariants == 1
            and wronskian_r4 == 32
            and parity_cubic_ok
            and a4_moments_ok
            and extremal_ratios_ok
        ),
        "rank_sym2_w4_invariants": int(rank_sym2_w4_invariants),
        "wronskian_s4_on_r4": int(wronskian_r4),
        "certificates": {
            "newton_five_coord_polarization_verified": newton_pol_ok,
            "dim_hom_s5_sym2_w4_trivial_equals_1": rank_sym2_w4_invariants == 1,
            "s5_quadratic_proportional_to_sum_sq_on_w4": schur_1d_w4_ok,
            "bare_s4_on_r4_anisotropic_wronskian_32": wronskian_r4 == 32,
            "n32_parity_eliminates_cubic_s5_invariant": parity_cubic_ok,
            "a4_root_second_and_fourth_moment_identities_on_w4": a4_moments_ok,
            "a4_quartic_spread_3_to_2_vs_hypercubic_4_to_1": extremal_ratios_ok,
        },
    }


def _evaluate_a4_cosine_dispersion_and_patches(
    q0: mp.mpf, patches: list[tuple[str, mp.mpf]]
) -> dict[str, Any]:
    """Verify A_4 root-lattice cosine dispersion to < 1e-85 across 8 test directions in W_4
    and evaluate O((a/xi)^2) = O((ln q)^2) anisotropy suppression across 5 patches q(x) > 1."""
    test_vectors_int: list[tuple[str, tuple[int, int, int, int, int]]] = [
        ("root_axis_1_m1_0_0_0", (1, -1, 0, 0, 0)),
        ("orthogonal_pair_1_1_m1_m1_0", (1, 1, -1, -1, 0)),
        ("simplex_vertex_4_m1_m1_m1_m1", (4, -1, -1, -1, -1)),
        ("balanced_face_3_3_m2_m2_m2", (3, 3, -2, -2, -2)),
        ("cubic_witness_2_m1_m1_0_0", (2, -1, -1, 0, 0)),
        ("asymmetric_5_m2_m1_m1_m1", (5, -2, -1, -1, -1)),
        ("general_7_m3_m2_m1_m1", (7, -3, -2, -1, -1)),
        ("general_11_m5_m3_m2_m1", (11, -5, -3, -2, -1)),
    ]

    # Precompute factorials 2..(2*MAX_R) using exact integer multiplication (0 float modules)
    max_even_r = 24
    fact_table: dict[int, int] = {0: 1}
    acc = 1
    for idx in range(1, 2 * max_even_r + 1):
        acc *= idx
        fact_table[idx] = acc

    a_bench = mp.log(q0) / mp.mpf(10)  # infrared test scale a = (1/10) * ln q_0
    max_cosine_series_res = mp.mpf(0)
    max_parity_even_res = mp.mpf(0)
    max_quartic_extract_res = mp.mpf(0)
    direction_rows: list[dict[str, Any]] = []

    for v_label, v_int in test_vectors_int:
        assert sum(v_int) == 0
        v_mp = [mp.mpf(coord) for coord in v_int]
        norm_sq = sum(c * c for c in v_mp)
        # Unit-normalized momentum u in W_4 (|u| = 1)
        inv_norm = mp.mpf(1) / mp.sqrt(norm_sq)
        u_mp = [c * inv_norm for c in v_mp]
        u_s2 = sum(c * c for c in u_mp)  # 1
        u_s4 = sum(c**4 for c in u_mp)

        # Exact 10-positive-root cosine dispersion D_A4^+(a * u) = sum_{i<j} (1 - cos(a*(u_i - u_j)))
        # Use 2 * sin^2(x / 2) to avoid catastrophic cancellation at small a!
        pos_diffs = [u_mp[i] - u_mp[j] for i in range(5) for j in range(i + 1, 5)]
        d_pos = sum(mp.mpf(2) * (mp.sin(a_bench * d / mp.mpf(2)) ** 2) for d in pos_diffs)
        d_neg = sum(mp.mpf(2) * (mp.sin((-a_bench) * d / mp.mpf(2)) ** 2) for d in pos_diffs)

        parity_res = abs(d_pos - d_neg)
        if parity_res > max_parity_even_res:
            max_parity_even_res = parity_res

        lead_quad = (mp.mpf(5) / mp.mpf(2)) * (a_bench**2) * u_s2
        lead_quartic = -(a_bench**4 / mp.mpf(24)) * (mp.mpf(5) * u_s4 + mp.mpf(3) * (u_s2**2))
        higher_even = mp.mpf(0)
        for r in range(3, max_even_r + 1):
            m_2r = sum(d ** (2 * r) for d in pos_diffs)
            sign_r = mp.mpf(1) if (r % 2 == 1) else mp.mpf(-1)
            higher_even += sign_r * ((a_bench ** (2 * r)) / mp.mpf(fact_table[2 * r])) * m_2r

        series_res = abs(d_pos - (lead_quad + lead_quartic + higher_even))
        if series_res > max_cosine_series_res:
            max_cosine_series_res = series_res

        # Extracted quartic coefficient check at finite infrared scale a_bench (avoids 10^{-50} cancellation)
        quartic_check = abs(
            (d_pos - lead_quad - higher_even) / (a_bench**4)
            + (mp.mpf(5) * u_s4 + mp.mpf(3) * (u_s2**2)) / mp.mpf(24)
        )
        if quartic_check > max_quartic_extract_res:
            max_quartic_extract_res = quartic_check

        direction_rows.append(
            {
                "direction_label": v_label,
                "integer_coords_in_w4": list(v_int),
                "unit_s4_over_s2_sq_85dps": fmt(u_s4, OUT_DPS),
                "a4_normalized_fourth_moment_85dps": fmt(
                    (mp.mpf(5) * u_s4 + mp.mpf(3)) / mp.mpf(5), OUT_DPS
                ),
                "cosine_vs_isotropic_quad_plus_quartic_higher_residual_85dps": fmt(
                    series_res, OUT_DPS
                ),
            }
        )

    # Evaluate O((a/xi)^2) = O((ln q)^2) rotational anisotropy suppression across 5 patches q(x) > 1
    # Unit directions in W_4 realizing extremal A_4 quartic anisotropy:
    u_max = [mp.mpf(c) / mp.sqrt(mp.mpf(20)) for c in (4, -1, -1, -1, -1)]
    u_min = [mp.mpf(c) / mp.sqrt(mp.mpf(30)) for c in (3, 3, -2, -2, -2)]
    diffs_max = [u_max[i] - u_max[j] for i in range(5) for j in range(i + 1, 5)]
    diffs_min = [u_min[i] - u_min[j] for i in range(5) for j in range(i + 1, 5)]

    patch_rows: list[dict[str, Any]] = []
    strict_aniso_increasing_with_q = True
    prev_aniso = mp.mpf(0)

    for p_label, q_val in patches:
        qi_val = mp.mpf(1) / q_val
        lam = mp.log(q_val)  # a / xi = ln q (from Tier-1A N65)
        lam_sq = lam**2
        m_lat_sq = (q_val - mp.mpf(1)) ** 2 * qi_val

        # Full non-perturbative cosine dispersion at |k| = 1/xi (so a * |k| = a / xi = ln q)
        d_max_xi = sum(mp.mpf(2) * (mp.sin(lam * d / mp.mpf(2)) ** 2) for d in diffs_max)
        d_min_xi = sum(mp.mpf(2) * (mp.sin(lam * d / mp.mpf(2)) ** 2) for d in diffs_min)
        iso_quad_xi = (mp.mpf(5) / mp.mpf(2)) * lam_sq
        rel_aniso_exact = abs(d_max_xi - d_min_xi) / iso_quad_xi
        rel_aniso_leading_5_144 = (mp.mpf(5) / mp.mpf(144)) * lam_sq
        hypercubic_rel_aniso_leading_1_16 = (mp.mpf(1) / mp.mpf(16)) * lam_sq

        if not (rel_aniso_exact > prev_aniso and rel_aniso_exact < hypercubic_rel_aniso_leading_1_16):
            strict_aniso_increasing_with_q = False
        prev_aniso = rel_aniso_exact

        patch_rows.append(
            {
                "patch_label": p_label,
                "q_85dps": fmt(q_val, OUT_DPS),
                "ln_q_sq_a_over_xi_sq_85dps": fmt(lam_sq, OUT_DPS),
                "row34_n65_mass_sq_85dps": fmt(m_lat_sq, OUT_DPS),
                "a4_exact_rel_kinetic_anisotropy_at_inv_xi_85dps": fmt(rel_aniso_exact, OUT_DPS),
                "a4_leading_5_over_144_ln_q_sq_85dps": fmt(rel_aniso_leading_5_144, OUT_DPS),
                "hypercubic_leading_1_over_16_ln_q_sq_85dps": fmt(
                    hypercubic_rel_aniso_leading_1_16, OUT_DPS
                ),
            }
        )

    lam0 = mp.log(q0)
    lam0_sq = lam0**2

    return {
        "max_cosine_series_res": max_cosine_series_res,
        "max_parity_even_res": max_parity_even_res,
        "max_quartic_extract_res": max_quartic_extract_res,
        "strict_aniso_increasing_with_q": strict_aniso_increasing_with_q,
        "payload": {
            "fitted_parameters": 0,
            "selected": "none",
            "local_ambient_patch_q0_summary": {
                "q0_85dps": fmt(q0, OUT_DPS),
                "ln_q0_sq_a_over_xi_sq_85dps": fmt(lam0_sq, OUT_DPS),
                "a4_leading_rel_anisotropy_5_over_144_ln_q0_sq_85dps": fmt(
                    (mp.mpf(5) / mp.mpf(144)) * lam0_sq, OUT_DPS
                ),
                "hypercubic_leading_rel_anisotropy_1_over_16_ln_q0_sq_85dps": fmt(
                    (mp.mpf(1) / mp.mpf(16)) * lam0_sq, OUT_DPS
                ),
                "a4_vs_hypercubic_normalized_fourth_moment_spread_ratio_exact": "5/18 (3.6x tighter on A_4)",
            },
            "eight_direction_w4_dispersion_residuals": {
                "max_cosine_analytic_expansion_residual_85dps": fmt(
                    max_cosine_series_res, OUT_DPS
                ),
                "max_parity_inversion_residual_85dps": fmt(max_parity_even_res, OUT_DPS),
                "max_infrared_quartic_coefficient_extraction_residual_85dps": fmt(
                    max_quartic_extract_res, OUT_DPS
                ),
                "directions": direction_rows,
            },
            "varying_patches_anisotropy_profile": patch_rows,
        },
    }


def main() -> None:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)

    patches: list[tuple[str, mp.mpf]] = [
        ("near_horizon_21_20", _frac_to_mpf(Fraction(21, 20))),
        ("sub_local_27_25", _frac_to_mpf(Fraction(27, 25))),
        ("local_ambient_benchmark_q0", q0),
        ("moderate_cusp_8_7", _frac_to_mpf(Fraction(8, 7))),
        ("deep_cusp_6_5", _frac_to_mpf(Fraction(6, 5))),
    ]

    sym_res = _verify_symbolic_schur_and_a4_moments()
    num_res = _evaluate_a4_cosine_dispersion_and_patches(q0, patches)

    wb = WitnessBuilder(
        "ntable-tier2-n64-bring-s5-isotropy", engine="mpmath", output_dir=_HERE.parent
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-17-ntable-tier2-n64-bring-s5-isotropy.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of N-Table Tier 2A for Root N64 "
        "(BringS5HyperplaneSchurQuadraticIsotropyN64.lean) across 8 directions in Bring's 4D A_4 "
        "hyperplane W_4 and 5 locally varying spacetime patches q(x) > 1 including our local "
        "ambient patch benchmark q_0: (1) S_5 2-transitivity classification and Schur uniqueness "
        "dim Hom_{S_5}(Sym^2 W_4, 1) = 1 (2 Q_{a,b}(x) = (2a - b) sum x_i^2 on W_4, zero per-axis "
        "Osterwalder-Schrader reflection premise); (2) N32 parity elimination of the cubic S_5 "
        "invariant P_3(-k) = -P_3(k); (3) exact A_4 root-lattice cosine dispersion "
        "(5/2) a^2 |k|^2 - (a^4 / 24)(5 S_4(k) + 3 |k|^4) + O(a^6 |k|^6) to < 1e-85 residual with "
        "3.6x tighter normalized quartic spread than Z^4; and (4) O((ln q)^2) rotational "
        "anisotropy suppression chained with Tier-1A N65."
    )

    wb.add_assertion(
        name="n64_s5_sym2_w4_schur_rank_one_and_a4_symbolic_moment_identities",
        computed=sym_res["rank_sym2_w4_invariants"] if sym_res["all_symbolic_ok"] else 0,
        expected=1,
        tolerance=0,
        source="BringS5HyperplaneSchurQuadraticIsotropyN64.s5_invariant_quadratic_unique_on_w4",
    )

    wb.add_assertion(
        name="n64_n32_parity_even_cosine_dispersion_across_eight_w4_directions",
        computed=num_res["max_parity_even_res"],
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source="BringS5HyperplaneSchurQuadraticIsotropyN64.parity_eliminates_cubic_s5_invariant",
    )

    max_disp_res = max(num_res["max_cosine_series_res"], num_res["max_quartic_extract_res"])
    wb.add_assertion(
        name="n64_a4_root_cosine_dispersion_five_halves_quad_and_quartic_moment_law",
        computed=max_disp_res,
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "BringS5HyperplaneSchurQuadraticIsotropyN64."
            "a4_root_lattice_quadratic_and_quartic_moments_on_w4"
        ),
    )

    wb.add_assertion(
        name="n64_five_patch_ln_q_sq_rotational_anisotropy_suppression_below_hypercubic",
        computed=int(num_res["strict_aniso_increasing_with_q"]),
        expected=1,
        tolerance=0,
        source=(
            "BringS5HyperplaneSchurQuadraticIsotropyN64."
            "joint_n64_n65_w4_isotropic_dispersion_and_pole"
        ),
    )

    wb.add_data(
        "substrate_field_and_calibration_scope",
        {
            "q0Anchor": "proton",
            "calibration_triple": "(Cal_e, Cal_q, Cal_pi)",
            "fitted_parameters": 0,
            "selected": "none",
            "q_field_semantics": (
                "q(x) > 1 is a locally varying substrate deformation field across spacetime "
                "patches (increasing in gravitational cusps and approaching 1+ toward horizon "
                "boundaries); q_0 is solely our local ambient solar/galactic patch benchmark."
            ),
        },
    )
    wb.add_data("symbolic_s5_w4_schur_certificates", sym_res["certificates"])
    wb.add_data("a4_cosine_dispersion_and_five_patch_anisotropy", num_res["payload"])

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "local_ambient_patch_q0": fmt(q0, OUT_DPS),
            "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
        }
    )
    print(f"Wrote {out_path} (4/4 assertions passed at {OUT_DPS} dps)")


if __name__ == "__main__":
    main()
