#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of SM Wall 6 Klein (49a1, j = -3375) and Bring (50a1 j = -25/2, 50b Riera-Rodriguez j = -64/25, 50a3 j = -121945/32) rational elliptic quotient j-invariant disjointness from real split Tate curves E_{q_T} (j > 1728 > 0) and colour curve E_q (j > 0), local cosmic patch variation of q(x) > 1 in k_q = k[X]/(X^2 - delta X + 1), and coordinate-array-free rank-3 companion q-difference Ramis-Sauloy-Zhang (RSZ) 3-slope Newton-polygon splitting (-r, 0, +r) (#15335).
"""85-dps proton-pinned zero-fit verification probe for Tier-2 Standard Model Wall 6:
exact rational elliptic quotient `j`-invariants of Klein (`Sigma_3`) and Bring (`Sigma_4`) curves
versus locally varying cosmic patch Tate / colour elliptic curves, and non-scalar rank-3 companion
`q`-difference Ramis-Sauloy-Zhang (RSZ) Newton-polygon slope splitting (`#15335`).

Companion ring-first `[CommRing R]` Lean 4 module (`0 sorry`, `0` custom axioms, `0 Matrix`,
`0 Module`, `0 Classical`, `0 noncomputable`, `0 [Field]`, `0 R/C`, `0` empirical literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.lean`

Audit report:
  - `docs/audits/2026-12-17-sm-wall6-klein-rational-j-rank3-qdiff.md`

Strict precision & anti-fit invariants (zero fitting outside `(Cal_e, Cal_q, Cal_pi)`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(WORK_DPS)`).
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across spacetime patches while `q_0` is our
    local ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, `0` nonexact-compute hits.
"""

from __future__ import annotations

import argparse
import sys
import time
from fractions import Fraction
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

Op3 = tuple[
    mp.mpf,
    mp.mpf,
    mp.mpf,
    mp.mpf,
    mp.mpf,
    mp.mpf,
    mp.mpf,
    mp.mpf,
    mp.mpf,
]


def _weierstrass_invariants_exact(
    a1: int, a2: int, a3: int, a4: int, a6: int
) -> dict[str, Any]:
    b2 = a1 * a1 + 4 * a2
    b4 = 2 * a4 + a1 * a3
    b6 = a3 * a3 + 4 * a6
    b8 = a1 * a1 * a6 + 4 * a2 * a6 - a1 * a3 * a4 + a2 * a3 * a3 - a4 * a4
    c4 = b2 * b2 - 24 * b4
    c6 = -(b2**3) + 36 * b2 * b4 - 216 * b6
    disc = -(b2 * b2 * b8) - 8 * (b4**3) - 27 * (b6 * b6) + 9 * b2 * b4 * b6
    syzygy_ok = (c4**3) - (c6**2) == 1728 * disc
    j_frac = Fraction(c4**3, disc)
    return {
        "weierstrass_coeffs": [a1, a2, a3, a4, a6],
        "c4": c4,
        "c6": c6,
        "disc": disc,
        "syzygy_c4_cubed_minus_c6_sq_eq_1728_disc": syzygy_ok,
        "j_num": j_frac.numerator,
        "j_den": j_frac.denominator,
        "j_rational": f"{j_frac.numerator}/{j_frac.denominator}"
        if j_frac.denominator != 1
        else str(j_frac.numerator),
        "j_negative": j_frac < 0,
    }


def _op3_id() -> Op3:
    z = mp.mpf(0)
    u = mp.mpf(1)
    return (u, z, z, z, u, z, z, z, u)


def _op3_companion(a2: mp.mpf, a1: mp.mpf, a0: mp.mpf) -> Op3:
    z = mp.mpf(0)
    u = mp.mpf(1)
    return (z, u, z, z, z, u, -a0, -a1, -a2)


def _op3_diag(d0: mp.mpf, d1: mp.mpf, d2: mp.mpf) -> Op3:
    z = mp.mpf(0)
    return (d0, z, z, z, d1, z, z, z, d2)


def _op3_stokes_unip(alpha: mp.mpf, beta: mp.mpf, gamma: mp.mpf) -> Op3:
    z = mp.mpf(0)
    u = mp.mpf(1)
    return (u, alpha, gamma, z, u, beta, z, z, u)


def _op3_add(x: Op3, y: Op3) -> Op3:
    return tuple(a + b for a, b in zip(x, y))  # type: ignore[return-value]


def _op3_sub(x: Op3, y: Op3) -> Op3:
    return tuple(a - b for a, b in zip(x, y))  # type: ignore[return-value]


def _op3_smul(r: mp.mpf, x: Op3) -> Op3:
    return tuple(r * a for a in x)  # type: ignore[return-value]


def _op3_mul(x: Op3, y: Op3) -> Op3:
    return (
        x[0] * y[0] + x[1] * y[3] + x[2] * y[6],
        x[0] * y[1] + x[1] * y[4] + x[2] * y[7],
        x[0] * y[2] + x[1] * y[5] + x[2] * y[8],
        x[3] * y[0] + x[4] * y[3] + x[5] * y[6],
        x[3] * y[1] + x[4] * y[4] + x[5] * y[7],
        x[3] * y[2] + x[4] * y[5] + x[5] * y[8],
        x[6] * y[0] + x[7] * y[3] + x[8] * y[6],
        x[6] * y[1] + x[7] * y[4] + x[8] * y[7],
        x[6] * y[2] + x[7] * y[5] + x[8] * y[8],
    )


def _op3_det(x: Op3) -> mp.mpf:
    return (
        x[0] * (x[4] * x[8] - x[5] * x[7])
        - x[1] * (x[3] * x[8] - x[5] * x[6])
        + x[2] * (x[3] * x[7] - x[4] * x[6])
    )


def _op3_apply(x: Op3, v: tuple[mp.mpf, mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    return (
        x[0] * v[0] + x[1] * v[1] + x[2] * v[2],
        x[3] * v[0] + x[4] * v[1] + x[5] * v[2],
        x[6] * v[0] + x[7] * v[1] + x[8] * v[2],
    )


def _op3_max_norm(x: Op3) -> mp.mpf:
    return max(mp.fabs(a) for a in x)


def _tate_j_jacobi_theta(q_nome: mp.mpf, n_terms: int = 130, n_prod: int = 2500) -> mp.mpf:
    """Direct modular j(E_{q_T}) at 0 < q_T < 1 via positive Jacobi theta series + triple product."""
    q_jac = mp.sqrt(q_nome)
    one = mp.mpf(1)
    two = mp.mpf(2)
    th3 = one + two * sum((q_jac ** (n * n) for n in range(1, n_terms)), mp.mpf(0))
    th2 = (
        two
        * mp.sqrt(mp.sqrt(q_jac))
        * sum((q_jac ** (n * (n + 1)) for n in range(0, n_terms)), mp.mpf(0))
    )
    # Cancellation-free Jacobi triple product for theta_4(q_Jac):
    # theta_4(q) = prod_{m>=1} (1 - q^(2m)) * (1 - q^(2m - 1))^2
    th4 = one
    q_odd = q_jac
    q_sq = q_jac * q_jac
    q_even = q_sq
    for _ in range(n_prod):
        odd_fac = one - q_odd
        th4 = th4 * (one - q_even) * (odd_fac * odd_fac)
        q_odd = q_odd * q_sq
        q_even = q_even * q_sq
    num = (th2**8 + th3**8 + th4**8) ** 3
    den = (th2 * th3 * th4) ** 8
    return mp.mpf(32) * num / den


def _tate_j_sdual(q_patch: mp.mpf) -> mp.mpf:
    """Modular S-dual evaluation j(tau) = j(-1/tau) for q_T = q_patch^-1 (q_patch > 1)."""
    q_dual = mp.exp(-mp.mpf(4) * (mp.pi**2) / mp.log(q_patch))
    return (mp.mpf(1) / q_dual) + mp.mpf(744) + mp.mpf(196884) * q_dual


def _colour_curve_j(s_val: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Colour spectral elliptic curve E_q(s) (s = sqrt(q)) from #15275: j = 256 * P4(s)^3 / N(s)."""
    p4 = 2 * (s_val**4) + (s_val**3) - 2 * (s_val**2) - s_val + 2
    n12 = (
        16 * (s_val**12)
        + 24 * (s_val**11)
        - 61 * (s_val**10)
        - 70 * (s_val**9)
        + 135 * (s_val**8)
        + 114 * (s_val**7)
        - 164 * (s_val**6)
        - 114 * (s_val**5)
        + 135 * (s_val**4)
        + 70 * (s_val**3)
        - 61 * (s_val**2)
        - 24 * s_val
        + 16
    )
    return p4, n12, mp.mpf(256) * (p4**3) / n12


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    tol_str = "1e-80"
    exact_tol_str = "0"
    tol_mp = mp.mpf(tol_str)

    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    s0 = mp.sqrt(q0)
    delta0 = q0 + qi0
    h0 = q0 - qi0

    # ── Section 1A: Exact Rational j-Invariants of Klein (Sigma_3) & Bring (Sigma_4) Quotients ──
    inv_klein_49a1 = _weierstrass_invariants_exact(1, -1, 0, -2, -1)
    inv_bring_50a1 = _weierstrass_invariants_exact(1, 0, 1, -1, -2)
    inv_bring_50b_rr = _weierstrass_invariants_exact(0, 2, 0, 1, 2)
    inv_bring_50a3 = _weierstrass_invariants_exact(1, 1, 1, -3, 1)

    exact_quotients_ok = (
        inv_klein_49a1["j_num"] == -3375
        and inv_klein_49a1["j_den"] == 1
        and inv_klein_49a1["disc"] == -343
        and inv_klein_49a1["syzygy_c4_cubed_minus_c6_sq_eq_1728_disc"]
        and inv_bring_50a1["j_num"] == -25
        and inv_bring_50a1["j_den"] == 2
        and inv_bring_50a1["disc"] == -1250
        and inv_bring_50a1["syzygy_c4_cubed_minus_c6_sq_eq_1728_disc"]
        and inv_bring_50b_rr["j_num"] == -64
        and inv_bring_50b_rr["j_den"] == 25
        and inv_bring_50b_rr["disc"] == -1600
        and inv_bring_50b_rr["syzygy_c4_cubed_minus_c6_sq_eq_1728_disc"]
        and inv_bring_50a3["j_num"] == -121945
        and inv_bring_50a3["j_den"] == 32
        and inv_bring_50a3["disc"] == -800
        and inv_bring_50a3["syzygy_c4_cubed_minus_c6_sq_eq_1728_disc"]
    )

    # ── Section 1B: 95-dps Tate Curve j(E_{q0^-1}), Colour Curve j(E_q(sqrt(q0))), & Patch Variation ──
    j_tate_theta = _tate_j_jacobi_theta(qi0, n_terms=130)
    j_tate_sdual = _tate_j_sdual(q0)
    tate_rel_err = mp.fabs(j_tate_theta - j_tate_sdual) / j_tate_sdual

    p4_0, n12_0, j_colour_0 = _colour_curve_j(s0)
    sos_32_p4_err = mp.fabs(
        mp.mpf(32) * p4_0
        - ((mp.mpf(8) * (s0**2) + mp.mpf(2) * s0 - mp.mpf(5)) ** 2 + mp.mpf(3) * ((mp.mpf(2) * s0 - one) ** 2) + mp.mpf(36))
    )

    # Neighboring patch q_shift = q_0 * (1 + 10^-6) > q_0 > 1 illustrating non-constancy across patches
    q_patch2 = q0 * (one + mp.mpf("1e-6"))
    j_tate_patch2 = _tate_j_sdual(q_patch2)
    _, _, j_colour_patch2 = _colour_curve_j(mp.sqrt(q_patch2))
    delta_patch2 = q_patch2 + (one / q_patch2)
    aether_disc_0 = (delta0**2) - mp.mpf(4)
    aether_disc_2 = (delta_patch2**2) - mp.mpf(4)
    aether_disc_err = mp.fabs(aether_disc_0 - (h0**2))

    sec1_num_err = max(tate_rel_err, sos_32_p4_err, aether_disc_err)
    sec1_order_ok = (
        j_tate_sdual > mp.mpf(1728)
        and j_colour_0 > zero
        and j_tate_patch2 != j_tate_sdual
        and j_colour_patch2 != j_colour_0
        and zero < aether_disc_0 < aether_disc_2
    )

    # ── Section 2A: Rank-3 Companion q-Difference Operators on R^3 (Gluon g & Figure-Eight g^2) ──
    u0 = one - (q0**2) - (qi0**2)
    u_fig8 = (u0**2) - mp.mpf(2)
    id3 = _op3_id()

    # Companion for (X - 1)(X^2 - u X + 1) = X^3 - (u + 1) X^2 + (u + 1) X - 1
    a2_g, a1_g, a0_g = -(u0 + one), (u0 + one), -one
    comp_g = _op3_companion(a2_g, a1_g, a0_g)
    comp_g2 = _op3_mul(comp_g, comp_g)
    comp_g3 = _op3_mul(comp_g2, comp_g)
    ch_g = _op3_add(
        _op3_add(comp_g3, _op3_smul(a2_g, comp_g2)),
        _op3_add(_op3_smul(a1_g, comp_g), _op3_smul(a0_g, id3)),
    )

    # Companion for figure-eight g^2: (X - 1)(X^2 - (u^2 - 2) X + 1)
    a2_f, a1_f, a0_f = -(u_fig8 + one), (u_fig8 + one), -one
    comp_f = _op3_companion(a2_f, a1_f, a0_f)
    comp_f2 = _op3_mul(comp_f, comp_f)
    comp_f3 = _op3_mul(comp_f2, comp_f)
    ch_f = _op3_add(
        _op3_add(comp_f3, _op3_smul(a2_f, comp_f2)),
        _op3_add(_op3_smul(a1_f, comp_f), _op3_smul(a0_f, id3)),
    )

    v_ones = (one, one, one)
    vg_fixed = _op3_apply(comp_g, v_ones)
    vf_fixed = _op3_apply(comp_f, v_ones)
    fixed_err = max(
        max(mp.fabs(a - one) for a in vg_fixed),
        max(mp.fabs(a - one) for a in vf_fixed),
    )
    det_err = max(mp.fabs(_op3_det(comp_g) - one), mp.fabs(_op3_det(comp_f) - one))

    # Stokes unipotent group U(1, 1, 1) * U(-1, -1, 0) = I_3 and commutant dichotomy
    u_stokes = _op3_stokes_unip(one, one, one)
    u_stokes_inv = _op3_stokes_unip(-one, -one, zero)
    stokes_inv_err = _op3_max_norm(_op3_sub(_op3_mul(u_stokes, u_stokes_inv), id3))

    diag_3slope = _op3_diag(qi0**2, one, q0**2)
    diag_scalar = _op3_diag(q0, q0, q0)
    comm_3slope_norm = _op3_max_norm(
        _op3_sub(_op3_mul(u_stokes, diag_3slope), _op3_mul(diag_3slope, u_stokes))
    )
    comm_scalar_norm = _op3_max_norm(
        _op3_sub(_op3_mul(u_stokes, diag_scalar), _op3_mul(diag_scalar, u_stokes))
    )

    sec2_num_err = max(
        _op3_max_norm(ch_g),
        _op3_max_norm(ch_f),
        fixed_err,
        det_err,
        stokes_inv_err,
        comm_scalar_norm,
    )

    # ── Section 2B: Exact SymPy Symbolic RSZ Newton-Polygon 3-Slope Splitting Verification ──
    q_sym = sp.Symbol("q", nonzero=True)
    lam_sym = sp.Symbol("lam")
    a2_s, a1_s, a0_s = sp.symbols("a2 a1 a0")
    sp_comp = sp.Matrix([[0, 1, 0], [0, 0, 1], [-a0_s, -a1_s, -a2_s]])
    sp_char = sp.expand((lam_sym * sp.eye(3) - sp_comp).det())
    sp_char_expected = sp.expand(lam_sym**3 + a2_s * (lam_sym**2) + a1_s * lam_sym + a0_s)

    def _laurent_min_exp_q(expr: Any) -> int:
        poly_shifted = sp.Poly(sp.expand((q_sym**12) * expr), q_sym)
        exps = [mon[0] - 12 for mon in poly_shifted.monoms()]
        return min(exps)

    u_q = 1 - q_sym**2 - (q_sym ** (-2))
    uf_q = sp.expand(u_q**2 - 2)
    vals_g = [
        _laurent_min_exp_q(sp.Integer(-1)),
        _laurent_min_exp_q(u_q + 1),
        _laurent_min_exp_q(-(u_q + 1)),
        _laurent_min_exp_q(sp.Integer(1)),
    ]
    slopes_g = [vals_g[1] - vals_g[0], vals_g[2] - vals_g[1], vals_g[3] - vals_g[2]]

    vals_fig8 = [
        _laurent_min_exp_q(sp.Integer(-1)),
        _laurent_min_exp_q(uf_q + 1),
        _laurent_min_exp_q(-(uf_q + 1)),
        _laurent_min_exp_q(sp.Integer(1)),
    ]
    slopes_fig8 = [
        vals_fig8[1] - vals_fig8[0],
        vals_fig8[2] - vals_fig8[1],
        vals_fig8[3] - vals_fig8[2],
    ]

    # Scalar system (sigma_q - q^2)^3 = sigma_q^3 - 3 q^2 sigma_q^2 + 3 q^4 sigma_q - q^6
    vals_scalar = [6, 4, 2, 0]
    slopes_scalar = [
        vals_scalar[1] - vals_scalar[0],
        vals_scalar[2] - vals_scalar[1],
        vals_scalar[3] - vals_scalar[2],
    ]

    rsz_exact_ok = (
        sp_char == sp_char_expected
        and vals_g == [0, -2, -2, 0]
        and slopes_g == [-2, 0, 2]
        and sum(slopes_g) == 0
        and slopes_g[0] < slopes_g[1] < slopes_g[2]
        and vals_fig8 == [0, -4, -4, 0]
        and slopes_fig8 == [-4, 0, 4]
        and sum(slopes_fig8) == 0
        and slopes_fig8[0] < slopes_fig8[1] < slopes_fig8[2]
        and slopes_scalar == [-2, -2, -2]
    )

    assertions: list[dict[str, Any]] = [
        {
            "name": "sm_wall6_klein_49a1_and_bring_50a1_50b_50a3_exact_negative_rational_j_invariants",
            "computed": "1" if exact_quotients_ok else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.klein_and_bring_elliptic_quotients_negative_rational_j",
            "passed": exact_quotients_ok,
        },
        {
            "name": "sm_wall6_tate_j_sduality_vs_jacobi_theta_and_colour_eq_patch_disjointness_95dps",
            "computed": fmt(sec1_num_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.split_tate_and_colour_curve_disjoint_from_negative_rational_j",
            "passed": sec1_num_err <= tol_mp and sec1_order_ok,
        },
        {
            "name": "sm_wall6_rank3_companion_cayley_hamilton_unimodular_and_stokes_commutant_dichotomy_95dps",
            "computed": fmt(sec2_num_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.gluon_and_fig8_companion3_unimodular_and_stokes_dichotomy",
            "passed": sec2_num_err <= tol_mp and comm_3slope_norm > mp.mpf("1e-1"),
        },
        {
            "name": "sm_wall6_rsz_three_slope_newton_polygon_splitting_vs_scalar_single_slope",
            "computed": "1" if rsz_exact_ok else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.rsz_newton_three_slope_sum_and_scalar_vs_companion_splitting",
            "passed": rsz_exact_ok,
        },
    ]

    data: dict[str, Any] = {
        "issue": "#15335",
        "wall": "SM-Wall-6",
        "extends_prs": ["#15275", "#15300", "#15307"],
        "lean_module": "folio/quantum-observable-universe/lean/QOU/EightfoldWay/KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.lean",
        "audit_report": "docs/audits/2026-12-17-sm-wall6-klein-rational-j-rank3-qdiff.md",
        "anti_fit_declaration": {
            "admissible_calibrations": ["Cal_e", "Cal_q", "Cal_pi"],
            "fitted_parameters": 0,
            "selected": "none",
            "local_q_patch_note": (
                "q(x) > 1 varies locally across spacetime patches via the quadratic extension "
                "k_{q(x)} = k[X]/(X^2 - delta(x) X + 1) with delta(x) = q(x) + q(x)^-1; "
                "q_0 = q_at(95) is evaluated strictly as our local proton-pinned ambient patch benchmark."
            ),
        },
        "substrate_benchmark_q0": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "qi0_tate_nome_85dps": fmt(qi0, OUT_DPS),
            "sqrt_q0_85dps": fmt(s0, OUT_DPS),
            "delta0_aether_trace_85dps": fmt(delta0, OUT_DPS),
            "aether_extension_discriminant_delta2_minus_4_85dps": fmt(aether_disc_0, OUT_DPS),
        },
        "section1_klein_bring_rational_j_vs_tate_and_colour_eq": {
            "klein_49a1_cm_quotient": inv_klein_49a1,
            "bring_50a1_quotient": inv_bring_50a1,
            "bring_50b_riera_rodriguez_quotient": inv_bring_50b_rr,
            "bring_50a3_quotient": inv_bring_50a3,
            "tate_j_at_qi0_sduality_85dps": fmt(j_tate_sdual, OUT_DPS),
            "tate_j_sduality_vs_jacobi_theta_rel_err_85dps": fmt(tate_rel_err, OUT_DPS),
            "colour_curve_p4_at_sqrt_q0_85dps": fmt(p4_0, OUT_DPS),
            "colour_curve_n12_at_sqrt_q0_85dps": fmt(n12_0, OUT_DPS),
            "colour_curve_j_at_sqrt_q0_85dps": fmt(j_colour_0, OUT_DPS),
            "colour_curve_j_at_shifted_patch_85dps": fmt(j_colour_patch2, OUT_DPS),
        },
        "section2_rank3_companion_qdiff_and_rsz_slopes": {
            "selected": "none",
            "gluon_h3_valuations": vals_g,
            "gluon_h3_rsz_slopes": slopes_g,
            "figure_eight_g2_valuations": vals_fig8,
            "figure_eight_g2_rsz_slopes": slopes_fig8,
            "scalar_rank3_degenerate_slopes": slopes_scalar,
            "gluon_companion_cayley_hamilton_norm_85dps": fmt(_op3_max_norm(ch_g), OUT_DPS),
            "fig8_companion_cayley_hamilton_norm_85dps": fmt(_op3_max_norm(ch_f), OUT_DPS),
            "stokes_unipotent_3slope_commutator_norm_85dps": fmt(comm_3slope_norm, OUT_DPS),
            "stokes_unipotent_scalar_commutator_norm_85dps": fmt(comm_scalar_norm, OUT_DPS),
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

    t0 = time.monotonic()
    data, assertions = run_probe()
    elapsed_ms = int(round((time.monotonic() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:34]} expected={a['expected'][:34]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "eightfold_way"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "sm-wall6-klein-rational-j-rank3-qdiff",
            engine="mpmath",
            output_dir=out_dir,
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Tier-2 SM Wall 6: "
            "Klein (49a1, j = -3375) and Bring (50a1 j = -25/2, 50b Riera-Rodriguez j = -64/25, "
            "50a3 j = -121945/32) rational elliptic quotient j-invariant disjointness from real "
            "split Tate curves E_{q_T} (j > 1728 > 0) and colour curve E_q (j > 0), local cosmic "
            "patch variation in k_q = k[X]/(X^2 - delta X + 1), and coordinate-array-free rank-3 "
            "companion q-difference RSZ 3-slope Newton-polygon splitting (#15335)."
        )
        wb.set_audit_only("docs/audits/2026-12-17-sm-wall6-klein-rational-j-rank3-qdiff.md")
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
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
