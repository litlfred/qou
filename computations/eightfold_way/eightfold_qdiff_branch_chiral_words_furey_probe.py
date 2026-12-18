#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of Stage-T2 fibrewise cubic branch-locus invariance, cleared palindromic involution lift, reciprocal quotient cubic & DVRSZ twisted-gauge rigidity (qou-d8de), framed chiral lepton vs Borromean baryon braid words, writhe-sign hypercharge non-factorisation & shared-quark-word det-square obstruction (qou-h0zz / htw2), and division-free 16-component GaussOctonion16 Furey Cl(6) CAR, su(3) singlet & G-parity flavour obstructions (qou-s4xb).
"""85-dps proton-pinned zero-fit verification probe for the Wave-13B Eightfold Way
derivation-gap drain (`qou-d8de`, `qou-h0zz` / `htw2`, `qou-s4xb` under Epic `qou-8lxd`,
tracking `#15293`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` unproved goals, `0` custom axioms, `0` coordinate-array or post-transcription linear-map types,
`0 Classical`, `0` division-ring hypotheses, `0` empirical literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.lean`

Audit report:
  - `docs/audits/2026-12-16-eightfold-qdiff-branch-chiral-words-furey.md`

Strict precision & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95` (`>= 85` dps) via `set_compute_dps(WORK_DPS)`, serialized at
    `OUT_DPS = 85`.
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across cosmic patches while `q_0` enters
    only as our local ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`.
  - Zero `float64` entry points (`0` `float(...)`, `0` `math.*`, runs cleanly under
    `QOU_WITNESS_STRICT_FLOAT64=1`).
"""

from __future__ import annotations

import argparse
import sys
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
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


# ---------------------------------------------------------------------------
# Section 1 helpers: General cubic discriminant & colour spectral curve
# ---------------------------------------------------------------------------


def _eval_cubic(p: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf], x: mp.mpf) -> mp.mpf:
    a3, a2, a1, a0 = p
    return a3 * (x**3) + a2 * (x**2) + a1 * x + a0


def _cubic_disc(p: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]) -> mp.mpf:
    a3, a2, a1, a0 = p
    return (
        (a2**2) * (a1**2)
        - mp.mpf(4) * a3 * (a1**3)
        - mp.mpf(4) * (a2**3) * a0
        + mp.mpf(18) * a3 * a2 * a1 * a0
        - mp.mpf(27) * (a3**2) * (a0**2)
    )


def _pullback_affine_scale(
    mu: mp.mpf,
    alpha: mp.mpf,
    beta: mp.mpf,
    p: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf],
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    a3, a2, a1, a0 = p
    return (
        mu * (a3 * (alpha**3)),
        mu * (mp.mpf(3) * a3 * (alpha**2) * beta + a2 * (alpha**2)),
        mu * (mp.mpf(3) * a3 * alpha * (beta**2) + mp.mpf(2) * a2 * alpha * beta + a1 * alpha),
        mu * (a3 * (beta**3) + a2 * (beta**2) + a1 * beta + a0),
    )


def _color_cubic(z: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    one = mp.mpf(1)
    return (one, z + one, z**2 + z + one, z**3 + z**2 + z + one)


def _branch_sextic(z: mp.mpf) -> mp.mpf:
    return (
        mp.mpf(16) * (z**6)
        + mp.mpf(24) * (z**5)
        + mp.mpf(35) * (z**4)
        + mp.mpf(50) * (z**3)
        + mp.mpf(35) * (z**2)
        + mp.mpf(24) * z
        + mp.mpf(16)
    )


def _reciprocal_cubic(w: mp.mpf) -> mp.mpf:
    return mp.mpf(16) * (w**3) + mp.mpf(24) * (w**2) - mp.mpf(13) * w + mp.mpf(2)


# ---------------------------------------------------------------------------
# Section 2 helpers: B_3 braid words, framing multisets, and 3x3 determinant
# ---------------------------------------------------------------------------


def _b3_writhe(word: list[str]) -> int:
    return sum(1 if g.endswith("+") else -1 for g in word)


def _b3_mirror(word: list[str]) -> list[str]:
    return [g[:-1] + ("-" if g.endswith("+") else "+") for g in word]


def _b3_perm(word: list[str]) -> tuple[int, int, int]:
    perm = [0, 1, 2]
    for g in reversed(word):
        if g.startswith("s0"):
            perm = [1 if x == 0 else (0 if x == 1 else 2) for x in perm]
        else:
            perm = [0 if x == 0 else (2 if x == 1 else 1) for x in perm]
    return (perm[0], perm[1], perm[2])


def _det3(m: list[list[mp.mpf]]) -> mp.mpf:
    return (
        m[0][0] * (m[1][1] * m[2][2] - m[1][2] * m[2][1])
        - m[0][1] * (m[1][0] * m[2][2] - m[1][2] * m[2][0])
        + m[0][2] * (m[1][0] * m[2][1] - m[1][1] * m[2][0])
    )


# ---------------------------------------------------------------------------
# Section 3 helpers: 16-component GaussOctonion16 = R[i] x O_R
# ---------------------------------------------------------------------------

GaussPair = tuple[mp.mpf, mp.mpf]
GaussOct16 = tuple[GaussPair, ...]


def _g_add(a: GaussPair, b: GaussPair) -> GaussPair:
    return (a[0] + b[0], a[1] + b[1])


def _g_sub(a: GaussPair, b: GaussPair) -> GaussPair:
    return (a[0] - b[0], a[1] - b[1])


def _g_neg(a: GaussPair) -> GaussPair:
    return (-a[0], -a[1])


def _g_mul(a: GaussPair, b: GaussPair) -> GaussPair:
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def _g_smul_r(c: mp.mpf, a: GaussPair) -> GaussPair:
    return (c * a[0], c * a[1])


def _go_zero() -> GaussOct16:
    z = (mp.mpf(0), mp.mpf(0))
    return (z, z, z, z, z, z, z, z)


def _go_add(x: GaussOct16, y: GaussOct16) -> GaussOct16:
    return tuple(_g_add(x[k], y[k]) for k in range(8))


def _go_neg(x: GaussOct16) -> GaussOct16:
    return tuple(_g_neg(x[k]) for k in range(8))


def _go_smul_r(c: mp.mpf, x: GaussOct16) -> GaussOct16:
    return tuple(_g_smul_r(c, x[k]) for k in range(8))


def _go_smul_g(s: GaussPair, x: GaussOct16) -> GaussOct16:
    return tuple(_g_mul(s, x[k]) for k in range(8))


def _go_norm(x: GaussOct16, y: GaussOct16) -> mp.mpf:
    return max(max(abs(x[k][0] - y[k][0]), abs(x[k][1] - y[k][1])) for k in range(8))


def _go_mul(u: GaussOct16, v: GaussOct16) -> GaussOct16:
    m, a, s = _g_mul, _g_add, _g_sub
    c0 = s(s(s(s(s(s(s(m(u[0], v[0]), m(u[1], v[1])), m(u[2], v[2])), m(u[3], v[3])), m(u[4], v[4])), m(u[5], v[5])), m(u[6], v[6])), m(u[7], v[7]))
    c1 = s(s(a(s(a(a(a(m(u[0], v[1]), m(u[1], v[0])), m(u[2], v[4])), m(u[3], v[7])), m(u[4], v[2])), m(u[5], v[6])), m(u[6], v[5])), m(u[7], v[3]))
    c2 = s(a(s(a(a(a(s(m(u[0], v[2]), m(u[1], v[4])), m(u[2], v[0])), m(u[3], v[5])), m(u[4], v[1])), m(u[5], v[3])), m(u[6], v[7])), m(u[7], v[6]))
    c3 = a(s(a(a(a(s(s(m(u[0], v[3]), m(u[1], v[7])), m(u[2], v[5])), m(u[3], v[0])), m(u[4], v[6])), m(u[5], v[2])), m(u[6], v[4])), m(u[7], v[1]))
    c4 = s(a(a(a(s(s(a(m(u[0], v[4]), m(u[1], v[2])), m(u[2], v[1])), m(u[3], v[6])), m(u[4], v[0])), m(u[5], v[7])), m(u[6], v[3])), m(u[7], v[5]))
    c5 = a(a(a(s(s(a(s(m(u[0], v[5]), m(u[1], v[6])), m(u[2], v[3])), m(u[3], v[2])), m(u[4], v[7])), m(u[5], v[0])), m(u[6], v[1])), m(u[7], v[4]))
    c6 = a(a(s(s(a(s(a(m(u[0], v[6]), m(u[1], v[5])), m(u[2], v[7])), m(u[3], v[4])), m(u[4], v[3])), m(u[5], v[1])), m(u[6], v[0])), m(u[7], v[2]))
    c7 = a(s(s(a(s(a(a(m(u[0], v[7]), m(u[1], v[3])), m(u[2], v[6])), m(u[3], v[1])), m(u[4], v[5])), m(u[5], v[4])), m(u[6], v[2])), m(u[7], v[0]))
    return (c0, c1, c2, c3, c4, c5, c6, c7)


def _beta_elem(j: int) -> GaussOct16:
    z = (mp.mpf(0), mp.mpf(0))
    ui = (mp.mpf(0), mp.mpf(1))
    m1 = (mp.mpf(-1), mp.mpf(0))
    if j == 0:
        return (z, z, z, z, z, ui, m1, z)
    if j == 1:
        return (z, z, ui, z, m1, z, z, z)
    return (z, z, z, ui, z, z, z, m1)


def _beta_d_elem(j: int) -> GaussOct16:
    z = (mp.mpf(0), mp.mpf(0))
    ui = (mp.mpf(0), mp.mpf(1))
    p1 = (mp.mpf(1), mp.mpf(0))
    if j == 0:
        return (z, z, z, z, z, ui, p1, z)
    if j == 1:
        return (z, z, ui, z, p1, z, z, z)
    return (z, z, z, ui, z, z, z, p1)


def _su3_cartan_a(x: GaussOct16) -> GaussOct16:
    z = (mp.mpf(0), mp.mpf(0))
    return (z, z, x[4], z, _g_neg(x[2]), _g_neg(x[6]), x[5], z)


def _su3_cartan_b(x: GaussOct16) -> GaussOct16:
    z = (mp.mpf(0), mp.mpf(0))
    return (z, z, _g_neg(x[4]), x[7], x[2], z, z, _g_neg(x[3]))


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    tol_85 = mp.mpf(10) ** (-85)

    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    sq_q0 = mp.sqrt(q0)
    z0 = sq_q0 - (one / sq_q0)
    zi0 = one / z0
    w0 = z0 + zi0

    assertions: list[dict[str, Any]] = []

    def add_check(
        name: str,
        computed: mp.mpf,
        expected: mp.mpf,
        tol: mp.mpf,
        source: str,
    ) -> None:
        err = abs(computed - expected)
        passed = bool(err <= tol)
        assertions.append(
            {
                "name": name,
                "computed": fmt(computed, OUT_DPS),
                "expected": fmt(expected, OUT_DPS),
                "tolerance": fmt(tol, 10),
                "passed": passed,
                "source": source,
            }
        )

    # =========================================================================
    # Section 1A (qou-d8de): Fibrewise cubic affine discriminant scaling
    # =========================================================================
    cz0 = _color_cubic(z0)
    mu_test = q0
    alpha_test = one + z0
    beta_test = -qi0
    pulled = _pullback_affine_scale(mu_test, alpha_test, beta_test, cz0)
    x_sample = sq_q0
    eval_pull_err = abs(
        _eval_cubic(pulled, x_sample)
        - mu_test * _eval_cubic(cz0, alpha_test * x_sample + beta_test)
    )
    disc_pull_err = abs(
        _cubic_disc(pulled) - (mu_test**4) * (alpha_test**6) * _cubic_disc(cz0)
    )
    add_check(
        "qou_d8de_cubic_disc_affine_pullback_branch_invariance_85dps_check",
        max(eval_pull_err, disc_pull_err),
        zero,
        tol_85,
        "cubicDisc_pullbackAffineScale_and_branch_locus_invariance",
    )

    # =========================================================================
    # Section 1B (qou-d8de): Palindromic lift, reciprocal cubic & DVRSZ gauge
    # =========================================================================
    czi0 = _color_cubic(zi0)
    lifted_inv = _pullback_affine_scale(z0**3, zi0, zero, czi0)
    lift_coeff_err = max(abs(lifted_inv[idx] - cz0[idx]) for idx in range(4))
    disc_sextic_err = abs(_cubic_disc(cz0) + _branch_sextic(z0))
    pal_sextic_err = abs((z0**6) * _branch_sextic(zi0) - _branch_sextic(z0))
    rec_cleared_lhs = (
        mp.mpf(16) * ((z0**2 + one) ** 3)
        + mp.mpf(24) * z0 * ((z0**2 + one) ** 2)
        - mp.mpf(13) * (z0**2) * (z0**2 + one)
        + mp.mpf(2) * (z0**3)
    )
    rec_cleared_err = abs(rec_cleared_lhs - _branch_sextic(z0))
    rec_w_err = abs(_branch_sextic(z0) - (z0**3) * _reciprocal_cubic(w0))
    d_at_1 = _branch_sextic(one)
    d_at_m1 = _branch_sextic(-one)
    dvrsz_shift_gap = abs(q0 * cz0[1] - cz0[1])

    sec1b_err = max(
        lift_coeff_err,
        disc_sextic_err,
        pal_sextic_err,
        rec_cleared_err,
        rec_w_err,
        abs(d_at_1 - mp.mpf(200)),
        abs(d_at_m1 - mp.mpf(4)),
        mp.mpf(0 if dvrsz_shift_gap > mp.mpf(1) / mp.mpf(10) else 1),
    )
    add_check(
        "qou_d8de_palindromic_lift_reciprocal_cubic_and_dvrsz_nonstability_85dps_check",
        sec1b_err,
        zero,
        tol_85,
        "colorCubic_cleared_palindromic_lift_and_reciprocal_quotient, dvrsz_twisted_gauge_cubic_nonstability, QDifferenceJetBundleProlongationPremise",
    )

    # =========================================================================
    # Section 2A (qou-h0zz / htw2): B_3 words, framing multisets & Y = B - L
    # =========================================================================
    beta_nu = ["s0+", "s1+"]
    beta_nubar = _b3_mirror(beta_nu)
    beta_gluon = ["s0+", "s1-"]
    beta_borr = beta_gluon * 3

    perm_nu = _b3_perm(beta_nu)
    perm_borr = _b3_perm(beta_borr)

    # Exhaustive 10-multiset check over {-1, 0, 1}^3
    multisets = sorted(
        {
            tuple(sorted((a, b, c)))
            for a in (-1, 0, 1)
            for b in (-1, 0, 1)
            for c in (-1, 0, 1)
        }
    )
    counts_by_sum = {
        s: sum(1 for m in multisets if sum(m) == s) for s in (2, -1, 0, -3)
    }
    coherent_counts = {
        s: sum(
            1
            for m in multisets
            if sum(m) == s and (all(v >= 0 for v in m) or all(v <= 0 for v in m))
        )
        for s in (2, -1, 0, -3)
    }

    def three_y_lh(three_b: int, w: int) -> int:
        sgn_w = 1 if w > 0 else (-1 if w < 0 else 0)
        return three_b - 3 * sgn_w

    sec2a_err = mp.mpf(
        (0 if _b3_writhe(beta_nu) == 2 and _b3_writhe(beta_nubar) == -2 else 1)
        + (0 if perm_nu == (1, 2, 0) or perm_nu == (2, 0, 1) else 1)
        + (0 if _b3_writhe(beta_gluon) == 0 and _b3_writhe(beta_borr) == 0 else 1)
        + (0 if perm_borr == (0, 1, 2) else 1)
        + (0 if len(multisets) == 10 else 1)
        + (
            0
            if (
                counts_by_sum[2],
                counts_by_sum[-1],
                counts_by_sum[0],
                counts_by_sum[-3],
            )
            == (1, 2, 2, 1)
            else 1
        )
        + (0 if all(coherent_counts[s] == 1 for s in (2, -1, 0, -3)) else 1)
        + (
            0
            if (
                three_y_lh(0, 2) == -3
                and three_y_lh(0, -2) == 3
                and three_y_lh(0, 0) == 0
                and three_y_lh(1, 0) == 1
            )
            else 1
        )
    )
    add_check(
        "qou_h0zz_framed_b3_words_multiset_normal_form_and_hypercharge_check",
        sec2a_err,
        zero,
        zero,
        "framed_lepton_vs_borromean_braid_word_properties, writheSignLepton_and_hypercharge_nonfactorisation",
    )

    # =========================================================================
    # Section 2B (qou-h0zz): Shared u/d strand-word det(M_u)*det(M_d) square
    # =========================================================================
    m0 = [
        [one, z0, zero],
        [z0, q0, h_off := q0 - qi0],
        [zero, h_off, q0**2],
    ]
    mu_mat = [[q0 * m0[r][c] for c in range(3)] for r in range(3)]
    md_mat = [[qi0 * m0[r][c] for c in range(3)] for r in range(3)]
    det_m0 = _det3(m0)
    det_prod = _det3(mu_mat) * _det3(md_mat)
    ribbon_cancel_err = abs((qi0 * qi0 * q0) - qi0)

    sec2b_err = max(
        abs(det_prod - (det_m0**2)),
        ribbon_cancel_err,
        mp.mpf(0 if det_prod > zero else 1),
    )
    add_check(
        "qou_h0zz_shared_quark_word_det_product_square_and_ribbon_cancel_85dps_check",
        sec2b_err,
        zero,
        tol_85,
        "shared_quark_word_det_product_is_nonneg_square, ChiralQuarkFockSlotBraidPremise",
    )

    # =========================================================================
    # Section 3A (qou-s4xb): GaussOctonion16 Witt Cl(6) CAR at 85-dps
    # =========================================================================
    sample_x: GaussOct16 = tuple(
        (q0 ** (k + 1), ((-one) ** k) * (qi0 ** (k + 1))) for k in range(8)
    )
    go_z = _go_zero()
    car_max_err = zero
    for a in range(3):
        ba = _beta_elem(a)
        bda = _beta_d_elem(a)
        for b in range(3):
            bb = _beta_elem(b)
            bdb = _beta_d_elem(b)
            anti_mm = _go_add(_go_mul(ba, _go_mul(bb, sample_x)), _go_mul(bb, _go_mul(ba, sample_x)))
            anti_dd = _go_add(_go_mul(bda, _go_mul(bdb, sample_x)), _go_mul(bdb, _go_mul(bda, sample_x)))
            anti_md = _go_add(_go_mul(ba, _go_mul(bdb, sample_x)), _go_mul(bdb, _go_mul(ba, sample_x)))
            target_md = _go_smul_r(mp.mpf(4), sample_x) if a == b else go_z
            car_max_err = max(
                car_max_err,
                _go_norm(anti_mm, go_z),
                _go_norm(anti_dd, go_z),
                _go_norm(anti_md, target_md),
            )

    add_check(
        "qou_s4xb_gauss_octonion16_witt_cl6_car_85dps_check",
        car_max_err,
        zero,
        tol_85,
        "gaussOctonion_witt_clifford_car, no_sqrt_neg_one_in_strictOrderedRing",
    )

    # =========================================================================
    # Section 3B (qou-s4xb): 64*omega*omega^dagger, 1+3+3+1=8 Fock, G-grading
    # =========================================================================
    ui = (zero, one)
    p1 = (one, zero)
    vac_u: GaussOct16 = (p1, ui, (zero, zero), (zero, zero), (zero, zero), (zero, zero), (zero, zero), (zero, zero))
    vac_d: GaussOct16 = (p1, (zero, -one), (zero, zero), (zero, zero), (zero, zero), (zero, zero), (zero, zero), (zero, zero))
    e_one: GaussOct16 = ((zero, zero), p1, (zero, zero), (zero, zero), (zero, zero), (zero, zero), (zero, zero), (zero, zero))

    def proj64_su(v: GaussOct16) -> GaussOct16:
        cur = v
        for j in (0, 1, 2):
            cur = _go_mul(_beta_d_elem(j), cur)
        for j in (2, 1, 0):
            cur = _go_mul(_beta_elem(j), cur)
        return cur

    def proj64_sd(v: GaussOct16) -> GaussOct16:
        cur = v
        for j in (0, 1, 2):
            cur = _go_mul(_beta_elem(j), cur)
        for j in (2, 1, 0):
            cur = _go_mul(_beta_d_elem(j), cur)
        return cur

    def num4(v: GaussOct16) -> GaussOct16:
        acc = go_z
        for j in range(3):
            acc = _go_add(acc, _go_mul(_beta_d_elem(j), _go_mul(_beta_elem(j), v)))
        return acc

    def grad_g(v: GaussOct16) -> GaussOct16:
        return _go_smul_g(ui, _go_mul(e_one, v))

    fock_states = [
        vac_u,
        _go_mul(_beta_d_elem(0), vac_u),
        _go_mul(_beta_d_elem(1), vac_u),
        _go_mul(_beta_d_elem(2), vac_u),
        _go_mul(_beta_d_elem(2), _go_mul(_beta_d_elem(1), vac_u)),
        _go_mul(_beta_d_elem(0), _go_mul(_beta_d_elem(2), vac_u)),
        _go_mul(_beta_d_elem(1), _go_mul(_beta_d_elem(0), vac_u)),
        _go_mul(_beta_d_elem(2), _go_mul(_beta_d_elem(1), _go_mul(_beta_d_elem(0), vac_u))),
    ]
    levels = [0, 1, 1, 1, 2, 2, 2, 3]

    psu_x = proj64_su(sample_x)
    scalar_su = _g_smul_r(mp.mpf(32), _g_sub(sample_x[0], _g_mul(ui, sample_x[1])))
    proj_rank1_err = _go_norm(psu_x, _go_smul_g(scalar_su, vac_u))
    proj_idem_err = _go_norm(proj64_su(psu_x), _go_smul_r(mp.mpf(64), psu_x))
    proj_orth_err = _go_norm(proj64_su(proj64_sd(sample_x)), go_z)

    fock_err = zero
    for idx, st in enumerate(fock_states):
        lv = levels[idx]
        fock_err = max(
            fock_err,
            _go_norm(num4(st), _go_smul_r(mp.mpf(4 * lv), st)),
            _go_norm(grad_g(st), _go_smul_r(mp.mpf((-1) ** lv), st)),
        )
    g_inv_err = max(
        _go_norm(grad_g(grad_g(sample_x)), sample_x),
        _go_norm(grad_g(vac_u), vac_u),
        _go_norm(grad_g(vac_d), _go_neg(vac_d)),
    )
    add_check(
        "qou_s4xb_vacuum_projectors_fock_ladder_and_chirality_grading_85dps_check",
        max(proj_rank1_err, proj_idem_err, proj_orth_err, fock_err, g_inv_err),
        zero,
        tol_85,
        "gaussOctonion_vacuum_projectors_and_fock_ladder",
    )

    # =========================================================================
    # Section 3C (qou-s4xb): su(3) Leibniz derivations & singlet/G-parity checks
    # =========================================================================
    sample_y: GaussOct16 = tuple(
        (qi0 ** (k + 1), (q0 - one) * mp.mpf(k + 1)) for k in range(8)
    )
    xy = _go_mul(sample_x, sample_y)
    leib_a_err = _go_norm(
        _su3_cartan_a(xy),
        _go_add(_go_mul(_su3_cartan_a(sample_x), sample_y), _go_mul(sample_x, _su3_cartan_a(sample_y))),
    )
    leib_b_err = _go_norm(
        _su3_cartan_b(xy),
        _go_add(_go_mul(_su3_cartan_b(sample_x), sample_y), _go_mul(sample_x, _su3_cartan_b(sample_y))),
    )
    # Verify singlets (0, 7) are killed by su3CartanA & su3CartanB while triplets (1..6) are non-zero
    singlet_kill_err = max(
        _go_norm(_su3_cartan_a(fock_states[0]), go_z),
        _go_norm(_su3_cartan_b(fock_states[0]), go_z),
        _go_norm(_su3_cartan_a(fock_states[7]), go_z),
        _go_norm(_su3_cartan_b(fock_states[7]), go_z),
    )
    triplet_nonvanish_ok = all(
        max(_go_norm(_su3_cartan_a(fock_states[idx]), go_z), _go_norm(_su3_cartan_b(fock_states[idx]), go_z))
        > one
        for idx in (1, 2, 3, 4, 5, 6)
    )
    add_check(
        "qou_s4xb_su3_cartan_derivations_and_singlet_gparity_obstruction_85dps_check",
        max(leib_a_err, leib_b_err, singlet_kill_err, mp.mpf(0 if triplet_nonvanish_ok else 1)),
        zero,
        tol_85,
        "gaussOctonion_su3_singlets_and_gparity_flavour_obstruction, FureyTowerFlavourBridgePremise",
    )

    data: dict[str, Any] = {
        "lean_module": "folio/quantum-observable-universe/lean/QOU/EightfoldWay/QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.lean",
        "audit_doc": "docs/audits/2026-12-16-eightfold-qdiff-branch-chiral-words-furey.md",
        "beans_drained": ["qou-d8de", "qou-h0zz", "qou-s4xb"],
        "epic": "qou-8lxd",
        "tracking_issue": 15293,
        "selected": "none",
        "fitted_parameters": 0,
        "substrate_benchmark_q0": {
            "q0Anchor": "proton",
            "patch_locality_note": "q(x) > 1 varies locally across cosmic patches; q_0 is our local proton-pinned patch benchmark",
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "q0_inv_85dps": fmt(qi0, OUT_DPS),
            "spacetime_ratio_z0_sqrt_q0_minus_inv_sqrt_q0_85dps": fmt(z0, OUT_DPS),
            "reciprocal_coordinate_w0_z0_plus_inv_z0_85dps": fmt(w0, OUT_DPS),
        },
        "section1_qdiff_prolongation_wall_qou_d8de": {
            "selected": "none",
            "prose_link_closed": "disc_X(mu * P(alpha * X + beta)) = mu^4 * alpha^6 * disc_X(P) over [CommRing R]",
            "affine_disc_pullback_residual_85dps": fmt(max(eval_pull_err, disc_pull_err), OUT_DPS),
            "branch_sextic_at_z0_85dps": fmt(_branch_sextic(z0), OUT_DPS),
            "reciprocal_quotient_cubic_formula": "16 w^3 + 24 w^2 - 13 w + 2",
            "reciprocal_quotient_cubic_at_w0_85dps": fmt(_reciprocal_cubic(w0), OUT_DPS),
            "branch_sextic_at_plus_1": 200,
            "branch_sextic_at_minus_1": 4,
            "elliptic_involution_fixed_points_on_sigma": 4,
            "spectral_curve_genus": 1,
            "dvrsz_twisted_gauge_a2_shift_gap_at_q0_z0_85dps": fmt(dvrsz_shift_gap, OUT_DPS),
            "prolongation_premise_class": "QDifferenceJetBundleProlongationPremise",
            "prolongation_premise_instances": 0,
        },
        "section2_chiral_fermion_braid_words_qou_h0zz": {
            "selected": "none",
            "nu_b3_word": beta_nu,
            "nu_b3_writhe": _b3_writhe(beta_nu),
            "nubar_b3_writhe": _b3_writhe(beta_nubar),
            "nu_b3_cyclic_permutation": list(perm_nu),
            "borromean_b3_writhe": _b3_writhe(beta_borr),
            "borromean_b3_permutation": list(perm_borr),
            "multiset_survivors_without_coherence_u_d_nu_e": [
                counts_by_sum[2],
                counts_by_sum[-1],
                counts_by_sum[0],
                counts_by_sum[-3],
            ],
            "multiset_survivors_with_ribbon_normal_form_u_d_nu_e": [
                coherent_counts[2],
                coherent_counts[-1],
                coherent_counts[0],
                coherent_counts[-3],
            ],
            "shared_quark_word_det_m0_sq_at_q0_85dps": fmt(det_m0**2, OUT_DPS),
            "shared_quark_word_det_mu_times_det_md_residual_85dps": fmt(
                abs(det_prod - (det_m0**2)), OUT_DPS
            ),
            "chiral_quark_premise_class": "ChiralQuarkFockSlotBraidPremise",
            "chiral_quark_premise_instances": 0,
        },
        "section3_furey_gauss_octonion16_ideals_qou_s4xb": {
            "selected": "none",
            "verdict": "verdict_c_three_extra_nonforced_bridges_required",
            "cl6_car_max_residual_85dps": fmt(car_max_err, OUT_DPS),
            "vacuum_projector_and_fock_max_residual_85dps": fmt(
                max(proj_rank1_err, proj_idem_err, proj_orth_err, fock_err, g_inv_err), OUT_DPS
            ),
            "su3_cartan_leibniz_max_residual_85dps": fmt(max(leib_a_err, leib_b_err), OUT_DPS),
            "fock_level_grading_multiplicities": [1, 3, 3, 1],
            "vac_u_g_parity": 1,
            "vac_d_g_parity": -1,
            "furey_bridge_premise_class": "FureyTowerFlavourBridgePremise",
            "furey_bridge_premise_instances": 0,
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

    out_dir = _ROOT / "computations" / "eightfold_way"
    out_dir.mkdir(parents=True, exist_ok=True)
    wb = WitnessBuilder(
        "eightfold-qdiff-branch-chiral-words-furey",
        engine="mpmath",
        output_dir=out_dir,
    )

    data, assertions = run_probe()
    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:32]} expected={a['expected'][:32]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Stage-T2 fibrewise cubic "
            "branch-locus automorphism invariance, cleared palindromic involution lift, reciprocal "
            "quotient cubic & DVRSZ twisted-gauge rigidity (qou-d8de), framed chiral lepton vs "
            "Borromean baryon braid words, writhe-sign hypercharge non-factorisation & shared-quark-word "
            "det-square obstruction (qou-h0zz / htw2), and division-free 16-component GaussOctonion16 "
            "Furey Cl(6) CAR, su(3) singlet & G-parity flavour obstructions (qou-s4xb)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-eightfold-qdiff-branch-chiral-words-furey.md")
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
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
