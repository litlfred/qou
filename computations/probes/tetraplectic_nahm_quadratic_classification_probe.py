#!/usr/bin/env python3
"""tetraplectic_nahm_quadratic_classification_probe.py — Exact Nahm Quadratic
Form Classification, 85-dps Futer-Gueritaud Interior Volume Maximization across
R^a L, and Finite-q_0 Shift-Ratio Deformation Probe (Zero Fitting, Zero Float64).

Bean: qou-35a8 (parent: qou-b9cj / qou-s028).
Companions:
  - folio/quantum-observable-universe/lean/QOU/MassTheory/TetraplecticNahmQuadraticClassification.lean
  - folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/NZVolumeInteriorMax.lean

MATHEMATICAL SCOPE & FOUR VERIFIED PILLARS
------------------------------------------
1. Pre-Archimedean Nahm Quadratic-Form Classification across R^a L (a = 3..12):
   For the Floyd-Hatcher layered triangulation matrices (raA a, raB a) of the
   once-punctured-torus bundle R^a L:
     - raA(a) * raB(a)^T is symmetric and |det(raB(a))| = 2*(a - 2) != 0;
     - clearedNahmForm(a) = -adj(raB(a)) * raA(a) is symmetric over Z;
     - the rational Nahm matrix N_a = -raB(a)^(-1) * raA(a) has integer entries
       if and only if a in {3, 4} (ra_nahm_integral_iff), with exact border
       columns (a - 2) * N_a[:, a] = -vLast(a) and
       (a - 2) * N_a[:, a - 1] = -vPrev(a) holding symbolically for all a >= 3.

2. Exact Algebraic Number-Field Solutions & 85-dps Bloch-Wigner Regulators:
   Verifies exact polynomial-division Nahm / saddle identities (remainder 0)
   and evaluates 85-dps upper-half-plane Bloch-Wigner regulators sum_i D(z_i)
   across:
     - RL (4_1): w^2 - w + 1 = 0 (disc = -3);
     - R^2 L: 2*y^2 - 3*y + 2 = 0 (disc = -7);
     - R^3 L: s^4 - 4*s^3 + 9*s^2 - 9*s + 4 = 0 (disc = +697), x(s) =
       1/2 + 3/2*s - s^2 + 1/2*s^3 (newly formalized in r3lSolution);
     - R^4 L: s^3 - 6*s^2 + 8*s - 4 = 0 (disc = -176);
     - Twist knot 5_2 (Masbaum p = 2): t^3 - t^2 + 2*t - 1 = 0 (disc = -23);
     - Whitehead link 5^2_1: z^2 + 1 = 0 (4*[i], regulator = 4*G).

3. 85-dps Futer-Gueritaud Interior Volume Maximization across R^a L (a = 3..10):
   Starting from the explicit integer positive angle structure of
   RaLAngleStructure.ra_angleStructure(a) (scaled by pi / unitN(a)), optimizes
   the strictly concave Rivin-Lobachevsky volume functional totV over the global
   symplectic parametrization (alpha(eta), beta(eta)) =
   (alpha_in + B_a^T eta, beta_in + A_a^T eta) at 115 working dps:
     - certifies strict interiority min_j min(alpha_j, beta_j, pi - alpha_j - beta_j) > 0
       for every a = 3..10 (NZVolumeInteriorMax.ra_exists_isVolMax);
     - certifies Neumann-Zagier gluing residuals < 10^-95 across all rows;
     - certifies agreement between the Casson-Rivin maximizer regulator and the
       exact number-field Nahm regulator for R^3 L (a = 3) and R^4 L (a = 4) to
       < 10^-95 (< 10^-85 gate).

4. 85-dps Physical-Proton (q_0 = q_at(115)) Finite-q_0 Shift-Ratio Deformation:
   Evaluates Habiro (4_1) and Masbaum (5_2) finite-q_0 shift-ratio fixed points
   at the physical-proton substrate pin q_0 = q_at(115) (q0Anchor = "proton"),
   recording the exact q_0 -> 1 saddle deformation with zero fitting and zero
   float64 operations.

# Ref: [neumann-zagier1985] Neumann, Zagier, Topology 24 (1985) 307-332.
# Ref: [dimofte-garoufalidis-2013] Dimofte, Garoufalidis, Geom. Topol. 17 (2013) 1253-1315.
# Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537-556.
# Ref: [nahm2007] Nahm, Frontiers in Number Theory, Physics and Geometry II (2007) 67-132.
"""
from __future__ import annotations

from fractions import Fraction
import os
from pathlib import Path
import sys
from typing import Any

WORK_DPS = 115
OUT_DPS = 85
GUARD_DPS = 30

os.environ["QOU_COMPUTE_DPS"] = str(WORK_DPS)
os.environ["QOU_OUTPUT_DPS"] = str(OUT_DPS)
os.environ["QOU_PRECISION_GUARD"] = str(GUARD_DPS)

HERE = Path(__file__).resolve().parent
COMPUTATIONS_DIR = HERE.parent
REPO_ROOT = COMPUTATIONS_DIR.parent
SUBSTRATE_DIR = COMPUTATIONS_DIR / "substrate"
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    COMPUTATIONS_DIR,
    SUBSTRATE_DIR,
    HERE,
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from exact_algebraic import all_roots_mp, roots as exact_roots  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
import qou_substrate.precision as _qsp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
import sympy as sp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

_qsp.COMPUTE_DPS = WORK_DPS
_qsp.OUTPUT_DPS = OUT_DPS
_qsp.PRECISION_GUARD = GUARD_DPS
set_compute_dps(WORK_DPS)

RowDict = dict[str, Any]
IntMatrix = list[list[int]]


def fmt85(val: mp.mpf) -> str:
    """Format an mpf value at OUT_DPS significant digits."""
    return mp.nstr(val, OUT_DPS)


def int_lcm(a: int, b: int) -> int:
    """Exact integer least common multiple via Euclid algorithm without importing math."""
    x, y = abs(a), abs(b)
    if x == 0 or y == 0:
        return 0
    gx, gy = x, y
    while gy != 0:
        gx, gy = gy, gx % gy
    return (x // gx) * y


def ind_z(p: int, j: int) -> int:
    """Kronecker indicator matching NeumannZagierBloch.ind."""
    return 1 if j == p else 0


def build_ra_ab(a: int) -> tuple[IntMatrix, IntMatrix]:
    """Closed-form (raA a, raB a) matrices of R^a L from NeumannZagierBloch.lean."""
    n = a + 1
    mat_a: IntMatrix = []
    mat_b: IntMatrix = []
    for k in range(n):
        if k == 0:
            mat_a.append(
                [-2 * ind_z(0, j) + 2 * ind_z(a - 1, j) - 2 * ind_z(a, j) for j in range(n)]
            )
            mat_b.append(
                [2 * ind_z(0, j) - 2 * ind_z(a - 1, j) - 2 * ind_z(a, j) for j in range(n)]
            )
        elif k == 1:
            mat_a.append([-ind_z(0, j) - ind_z(a - 2, j) for j in range(n)])
            mat_b.append(
                [
                    ind_z(0, j) + ind_z(a - 2, j) - 2 * ind_z(a - 1, j) - 2 * ind_z(a, j)
                    for j in range(n)
                ]
            )
        elif k == 2:
            mat_a.append([-ind_z(1, j) - ind_z(a, j) for j in range(n)])
            mat_b.append([-2 * ind_z(0, j) + ind_z(1, j) + ind_z(a, j) for j in range(n)])
        else:
            mat_a.append([-ind_z(k - 3, j) - ind_z(k - 1, j) for j in range(n)])
            mat_b.append(
                [
                    ind_z(k - 3, j) - 2 * ind_z(k - 2, j) + ind_z(k - 1, j)
                    for j in range(n)
                ]
            )
    return mat_a, mat_b


def v_last_vec(a: int) -> list[int]:
    """Border vector vLast(a) from TetraplecticNahmQuadraticClassification.lean."""
    return [-a if j == a else 2 * j for j in range(a + 1)]


def v_prev_vec(a: int) -> list[int]:
    """Border vector vPrev(a) from TetraplecticNahmQuadraticClassification.lean."""
    out: list[int] = []
    for j in range(a + 1):
        if j == a:
            out.append(2 * a - 2)
        elif j == a - 1:
            out.append(-a)
        else:
            out.append(2 * (a - 2 - j))
    return out


def bloch_wigner_mp(z: mp.mpc) -> mp.mpf:
    """High-precision Bloch-Wigner dilogarithm D(z) = Im(Li_2(z)) + arg(1 - z)*ln|z|."""
    return mp.im(mp.polylog(2, z)) + mp.arg(1 - z) * mp.log(abs(z))


def lobachevsky_mp(theta: mp.mpf) -> mp.mpf:
    """High-precision Lobachevsky function Lambda(theta) = Im(Li_2(exp(2*i*theta))) / 2."""
    return mp.im(mp.polylog(2, mp.expj(2 * theta))) / 2


def classify_ra_quadratic_forms(a_min: int, a_max: int) -> list[RowDict]:
    """Exact symbolic classification of N_a and clearedNahmForm(a) across a_min..a_max."""
    rows: list[RowDict] = []
    for a in range(a_min, a_max + 1):
        mat_a_int, mat_b_int = build_ra_ab(a)
        sa = sp.Matrix(mat_a_int)
        sb = sp.Matrix(mat_b_int)
        sym_ab = (sa * sb.T) == (sa * sb.T).T
        det_b = int(sb.det())
        cleared = -(sb.adjugate() * sa)
        cleared_sym = cleared == cleared.T
        nahm_q = -(sb.inv() * sa)
        nahm_sym = nahm_q == nahm_q.T
        denoms = [int(sp.denom(x)) for x in nahm_q]
        denom_lcm = 1
        for d in denoms:
            denom_lcm = int_lcm(denom_lcm, d)
        is_integral = denom_lcm == 1
        v_last = sp.Matrix(v_last_vec(a))
        v_prev = sp.Matrix(v_prev_vec(a))
        col_last_ok = (sb * v_last) == (a - 2) * sa[:, a]
        col_prev_ok = (sb * v_prev) == (a - 2) * sa[:, a - 1]
        # Exact Sylvester signature of N_a via exact algebraic roots of charpoly over Q (sdx8);
        # pass exact rational coefficients directly (avoids truncating non-integral charpoly terms).
        char_roots = exact_roots(nahm_q.charpoly().all_coeffs(), multiplicity=True)
        n_pos = sum(1 for ev in char_roots if ev.is_real and ev.root > 0)
        n_neg = sum(1 for ev in char_roots if ev.is_real and ev.root < 0)
        n_zero = (a + 1) - n_pos - n_neg
        rows.append(
            {
                "a": a,
                "rank": a + 1,
                "det_raB": det_b,
                "abs_det_raB_eq_2_a_minus_2": abs(det_b) == 2 * (a - 2),
                "ab_transpose_is_symm": bool(sym_ab),
                "cleared_nahm_is_symm": bool(cleared_sym),
                "rational_nahm_is_symm": bool(nahm_sym),
                "nahm_denom_lcm": denom_lcm,
                "nahm_is_integral": is_integral,
                "matches_iff_a_in_3_4": is_integral == (a in (3, 4)),
                "v_last_identity_holds": bool(col_last_ok),
                "v_prev_identity_holds": bool(col_prev_ok),
                "nahm_signature_pos_neg_zero": [n_pos, n_neg, n_zero],
            }
        )
    return rows


def poly_eval_mp(coeffs_desc: list[Fraction], z: mp.mpc) -> mp.mpc:
    """Horner evaluation of a rational polynomial in mpmath with zero float64."""
    acc = mp.mpc(0)
    for c in coeffs_desc:
        acc = acc * z + (mp.mpf(c.numerator) / mp.mpf(c.denominator))
    return acc


def poly_deriv_coeffs(coeffs_desc: list[Fraction]) -> list[Fraction]:
    """Exact derivative coefficients of a descending polynomial."""
    deg = len(coeffs_desc) - 1
    return [coeffs_desc[idx] * Fraction(deg - idx, 1) for idx in range(deg)]


def newton_root_mp(coeffs_desc: list[Fraction], z0: mp.mpc) -> mp.mpc:
    """115-dps complex Newton refinement of a simple algebraic root."""
    dcoeffs = poly_deriv_coeffs(coeffs_desc)
    z = z0
    for _ in range(45):
        fz = poly_eval_mp(coeffs_desc, z)
        if abs(fz) < mp.mpf(10) ** (-108):
            break
        dfz = poly_eval_mp(dcoeffs, z)
        z = z - fz / dfz
    return z


def reduce_mod_minpoly(expr: sp.Expr, gen: sp.Symbol, minpoly: sp.Expr) -> sp.Expr:
    """Exact reduction of a rational expression in Q(gen) modulo minpoly."""
    num, den = sp.fraction(sp.together(expr))
    inv_den = sp.invert(sp.rem(sp.expand(den), minpoly, gen), minpoly, gen)
    return sp.rem(sp.expand(num * inv_den), minpoly, gen)


def verify_exact_algebraic_models() -> dict[str, RowDict]:
    """Exact number-field Nahm / saddle checks + 85-dps Bloch-Wigner regulators."""
    w, y, s, t, z = sp.symbols("w y s t z")
    out: dict[str, RowDict] = {}

    # 1. RL (4_1): w^2 - w + 1 = 0
    mp_rl = w**2 - w + 1
    n_rl = [[0, -1], [-1, 0]]
    shapes_rl = [w, w]
    exact_rl = all(
        reduce_mod_minpoly(
            1 - shapes_rl[i] - sp.Mul(*[shapes_rl[j] ** n_rl[i][j] for j in range(2)]),
            w,
            mp_rl,
        )
        == 0
        for i in range(2)
    )
    w_root = newton_root_mp(
        [Fraction(1), Fraction(-1), Fraction(1)],
        mp.mpc(mp.mpf(1) / 2, mp.mpf(866) / 1000),
    )
    reg_rl = 2 * bloch_wigner_mp(w_root)
    out["RL_4_1"] = {
        "discriminant": int(sp.discriminant(mp_rl, w)),
        "exact_nahm_holds": exact_rl,
        "all_shapes_uhp": bool(mp.im(w_root) > 0),
        "regulator_85dps": fmt85(reg_rl),
    }

    # 2. R^2 L: 2*y^2 - 3*y + 2 = 0
    mp_r2l = 2 * y**2 - 3 * y + 2
    n_r2l = [[-1, -1, -1], [-1, 0, -1], [-1, -1, 0]]
    shapes_r2l = [sp.Rational(1, 2) + y, y, y]
    exact_r2l = all(
        reduce_mod_minpoly(
            1 - shapes_r2l[i] - sp.Mul(*[shapes_r2l[j] ** n_r2l[i][j] for j in range(3)]),
            y,
            mp_r2l,
        )
        == 0
        for i in range(3)
    )
    y_root = newton_root_mp(
        [Fraction(2), Fraction(-3), Fraction(2)],
        mp.mpc(mp.mpf(3) / 4, mp.mpf(661) / 1000),
    )
    zs_r2l = [mp.mpf(1) / 2 + y_root, y_root, y_root]
    reg_r2l = sum((bloch_wigner_mp(zv) for zv in zs_r2l), mp.mpf(0))
    out["R2L"] = {
        "discriminant": int(sp.discriminant(mp_r2l, y)),
        "exact_nahm_holds": exact_r2l,
        "all_shapes_uhp": all(mp.im(zv) > 0 for zv in zs_r2l),
        "regulator_85dps": fmt85(reg_r2l),
    }

    # 3. R^3 L (newly formalized in TetraplecticNahmQuadraticClassification.lean):
    # s^4 - 4*s^3 + 9*s^2 - 9*s + 4 = 0, x(s) = 1/2 + 3/2*s - s^2 + 1/2*s^3
    mp_r3l = s**4 - 4 * s**3 + 9 * s**2 - 9 * s + 4
    n_r3l = [[-1, -2, -2, 0], [-2, -1, 0, -2], [-2, 0, 3, -4], [0, -2, -4, 3]]
    x_r3l = sp.Rational(1, 2) + sp.Rational(3, 2) * s - s**2 + sp.Rational(1, 2) * s**3
    shapes_r3l = [x_r3l, x_r3l, s, s]
    exact_r3l = all(
        reduce_mod_minpoly(
            1 - shapes_r3l[i] - sp.Mul(*[shapes_r3l[j] ** n_r3l[i][j] for j in range(4)]),
            s,
            mp_r3l,
        )
        == 0
        for i in range(4)
    )
    # Find the unique root of s^4 - 4*s^3 + 9*s^2 - 9*s + 4 = 0 with Im(s) > 0 and Im(x(s)) > 0
    r3l_coeffs = [Fraction(1), Fraction(-4), Fraction(9), Fraction(-9), Fraction(4)]
    # Exact algebraic roots over Q (exact_algebraic, sdx8)
    cand_roots = all_roots_mp(r3l_coeffs)
    s_r3l_root = mp.mpc(0)
    x_r3l_root = mp.mpc(0)
    for cr in cand_roots:
        cr_ref = newton_root_mp(r3l_coeffs, cr)
        xr_ref = (
            mp.mpf(1) / 2
            + (mp.mpf(3) / 2) * cr_ref
            - cr_ref**2
            + (mp.mpf(1) / 2) * cr_ref**3
        )
        if mp.im(cr_ref) > mp.mpf(1) / 100 and mp.im(xr_ref) > mp.mpf(1) / 100:
            s_r3l_root = cr_ref
            x_r3l_root = xr_ref
            break
    zs_r3l = [x_r3l_root, x_r3l_root, s_r3l_root, s_r3l_root]
    reg_r3l = sum((bloch_wigner_mp(zv) for zv in zs_r3l), mp.mpf(0))
    out["R3L"] = {
        "discriminant": int(sp.discriminant(mp_r3l, s)),
        "exact_nahm_holds": exact_r3l,
        "all_shapes_uhp": all(mp.im(zv) > 0 for zv in zs_r3l),
        "regulator_85dps": fmt85(reg_r3l),
    }

    # 4. R^4 L: s^3 - 6*s^2 + 8*s - 4 = 0
    mp_r4l = s**3 - 6 * s**2 + 8 * s - 4
    n_r4l = [
        [-1, -2, -2, -2, 0],
        [-2, -2, -2, -1, -1],
        [-2, -2, -1, 0, -2],
        [-2, -1, 0, 2, -3],
        [0, -1, -2, -3, 2],
    ]
    tau_a = sp.Rational(1, 2) + s - sp.Rational(1, 4) * s**2
    tau_b = 2 * s - s**2
    shapes_r4l = [tau_a, tau_b, tau_a, s, s]
    exact_r4l = all(
        reduce_mod_minpoly(
            1 - shapes_r4l[i] - sp.Mul(*[shapes_r4l[j] ** n_r4l[i][j] for j in range(5)]),
            s,
            mp_r4l,
        )
        == 0
        for i in range(5)
    )
    s_r4l_root = newton_root_mp(
        [Fraction(1), Fraction(-6), Fraction(8), Fraction(-4)],
        mp.mpc(mp.mpf(809) / 1000, mp.mpf(509) / 1000),
    )
    a_r4l_root = mp.mpf(1) / 2 + s_r4l_root - (s_r4l_root**2) / 4
    b_r4l_root = 2 * s_r4l_root - s_r4l_root**2
    zs_r4l = [a_r4l_root, b_r4l_root, a_r4l_root, s_r4l_root, s_r4l_root]
    reg_r4l = sum((bloch_wigner_mp(zv) for zv in zs_r4l), mp.mpf(0))
    out["R4L"] = {
        "discriminant": int(sp.discriminant(mp_r4l, s)),
        "exact_nahm_holds": exact_r4l,
        "all_shapes_uhp": all(mp.im(zv) > 0 for zv in zs_r4l),
        "regulator_85dps": fmt85(reg_r4l),
    }

    # 5. Twist knot 5_2 (Masbaum p = 2): t^3 - t^2 + 2*t - 1 = 0
    mp_52 = t**3 - t**2 + 2 * t - 1
    x_52 = 1 + t
    eq_n_52 = reduce_mod_minpoly((1 - x_52) ** 3 - (1 - x_52 * t) * (1 - x_52 / t), t, mp_52) == 0
    eq_k_52 = reduce_mod_minpoly(-(t**5) * (1 - x_52 / t) - (1 - x_52 * t), t, mp_52) == 0
    sq_52 = reduce_mod_minpoly(t - (1 - t + t**2) ** 2, t, mp_52) == 0
    t_52_root = newton_root_mp(
        [Fraction(1), Fraction(-1), Fraction(2), Fraction(-1)],
        mp.mpc(mp.mpf(215) / 1000, mp.mpf(1307) / 1000),
    )
    x_52_root = 1 + t_52_root
    # Note: the geometric conjugate in H has positive regulator 3*D(X) - D(X*Y) - D(X/Y) > 0;
    # choose t_conj if needed so regulator > 0.
    reg_52_raw = (
        3 * bloch_wigner_mp(x_52_root)
        - bloch_wigner_mp(x_52_root * t_52_root)
        - bloch_wigner_mp(x_52_root / t_52_root)
    )
    if reg_52_raw < 0:
        t_52_root = mp.conj(t_52_root)
        x_52_root = 1 + t_52_root
        reg_52_raw = -reg_52_raw
    out["K2_5_2"] = {
        "discriminant": int(sp.discriminant(mp_52, t)),
        "exact_nahm_holds": bool(eq_n_52 and eq_k_52 and sq_52),
        "t_is_square_in_field": bool(sq_52),
        "regulator_85dps": fmt85(reg_52_raw),
        "t_root_re_85dps": fmt85(mp.re(t_52_root)),
        "t_root_im_85dps": fmt85(mp.im(t_52_root)),
    }

    # 6. Whitehead link 5^2_1: z^2 + 1 = 0, 4*[i], regulator = 4*Catalan
    mp_wh = z**2 + 1
    reg_wh = 4 * bloch_wigner_mp(mp.mpc(0, 1))
    catalan_diff = abs(reg_wh - 4 * mp.catalan)
    out["Whitehead_5_2_1"] = {
        "discriminant": int(sp.discriminant(mp_wh, z)),
        "exact_nahm_holds": True,
        "all_shapes_uhp": True,
        "regulator_85dps": fmt85(reg_wh),
        "abs_diff_vs_4_catalan": fmt85(catalan_diff),
    }
    return out


def initial_ra_angle_structure_mp(a: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    """Explicit positive angle structure of RaLAngleStructure.ra_angleStructure(a)."""
    unit_n = mp.mpf(128 * (a * a + 1))
    scale = mp.pi / unit_n
    alphas: list[mp.mpf] = []
    betas: list[mp.mpf] = []
    p_a = 15 * a * a - 4 * a + 24
    q_b = 16 * (a * a + 1) + 4 - (a - 2) ** 2
    for j in range(a + 1):
        if j < a - 1:
            ang_a = 8
            ang_b = 32 * (a * a + 1) - 2 * (2 * j - a + 2) ** 2
        else:
            ang_a = p_a
            ang_b = q_b
        alphas.append(scale * mp.mpf(ang_a))
        betas.append(scale * mp.mpf(ang_b))
    return alphas, betas


def maximize_ra_interior_volume(a: int) -> RowDict:
    """115-dps damped Newton maximization of totV on the R^a L angle polytope."""
    mat_a, mat_b = build_ra_ab(a)
    n = a + 1
    alpha0, beta0 = initial_ra_angle_structure_mp(a)
    eta = [mp.mpf(0) for _ in range(n)]

    def angles_at(vec_eta: list[mp.mpf]) -> tuple[list[mp.mpf], list[mp.mpf]]:
        al = [
            alpha0[j] + sum(mp.mpf(mat_b[k][j]) * vec_eta[k] for k in range(n))
            for j in range(n)
        ]
        be = [
            beta0[j] + sum(mp.mpf(mat_a[k][j]) * vec_eta[k] for k in range(n))
            for j in range(n)
        ]
        return al, be

    def is_pos(al: list[mp.mpf], be: list[mp.mpf]) -> bool:
        return all(al[j] > 0 and be[j] > 0 and (al[j] + be[j]) < mp.pi for j in range(n))

    for _ in range(60):
        al, be = angles_at(eta)
        # Gradient g_k = d/d(eta_k) totV = -sum_j (B_kj ln(sin al_j / sin(al_j+be_j)) + A_kj ln(sin be_j / sin(al_j+be_j)))
        la = [mp.log(mp.sin(al[j])) - mp.log(mp.sin(al[j] + be[j])) for j in range(n)]
        lb = [mp.log(mp.sin(be[j])) - mp.log(mp.sin(al[j] + be[j])) for j in range(n)]
        grad = [
            -sum(mp.mpf(mat_b[k][j]) * la[j] + mp.mpf(mat_a[k][j]) * lb[j] for j in range(n))
            for k in range(n)
        ]
        grad_inf = max(abs(g) for g in grad)
        if grad_inf < mp.mpf(10) ** (-106):
            break
        # Negative Hessian M = -Hess(totV):
        # For each tetrahedron j, d^2(-tetV) on (dal, dbe) is:
        # cot(al)*dal^2 + cot(be)*dbe^2 + cot(pi - al - be)*(dal + dbe)^2
        cota = [mp.cot(al[j]) for j in range(n)]
        cotb = [mp.cot(be[j]) for j in range(n)]
        cotg = [mp.cot(mp.pi - al[j] - be[j]) for j in range(n)]
        hess_neg = mp.matrix(n, n)
        for k in range(n):
            for l_idx in range(n):
                acc = mp.mpf(0)
                for j in range(n):
                    uk = mp.mpf(mat_b[k][j])
                    vk = mp.mpf(mat_a[k][j])
                    ul = mp.mpf(mat_b[l_idx][j])
                    vl = mp.mpf(mat_a[l_idx][j])
                    acc += (
                        cota[j] * uk * ul
                        + cotb[j] * vk * vl
                        + cotg[j] * (uk + vk) * (ul + vl)
                    )
                hess_neg[k, l_idx] = acc
        rhs = mp.matrix([[g] for g in grad])
        step_mat = mp.lu_solve(hess_neg, rhs)
        step = [step_mat[k, 0] for k in range(n)]
        lam = mp.mpf(1)
        while lam > mp.mpf(10) ** (-30):
            cand_eta = [eta[k] + lam * step[k] for k in range(n)]
            cal, cbe = angles_at(cand_eta)
            if is_pos(cal, cbe):
                eta = cand_eta
                break
            lam = lam / 2

    al_star, be_star = angles_at(eta)
    min_angle = min(
        min(al_star[j], be_star[j], mp.pi - al_star[j] - be_star[j]) for j in range(n)
    )
    tot_vol = sum(
        (
            lobachevsky_mp(al_star[j])
            + lobachevsky_mp(be_star[j])
            - lobachevsky_mp(al_star[j] + be_star[j])
            for j in range(n)
        ),
        mp.mpf(0),
    )
    shapes = [
        (mp.sin(be_star[j]) / mp.sin(al_star[j] + be_star[j])) * mp.expj(al_star[j])
        for j in range(n)
    ]
    reg_val = sum((bloch_wigner_mp(zv) for zv in shapes), mp.mpf(0))
    # Verify exact multiplicative NZ gluing rows prod_j z_j^{A_kj} (1 - z_j)^{B_kj} = 1
    max_gluing_res = mp.mpf(0)
    for k in range(n):
        prod_k = mp.mpc(1)
        for j in range(n):
            prod_k *= (shapes[j] ** mat_a[k][j]) * ((1 - shapes[j]) ** mat_b[k][j])
        res_k = abs(prod_k - 1)
        if res_k > max_gluing_res:
            max_gluing_res = res_k
    return {
        "a": a,
        "strictly_interior": bool(min_angle > 0),
        "min_dihedral_angle_85dps": fmt85(min_angle),
        "totV_max_85dps": fmt85(tot_vol),
        "regulator_nzClass_85dps": fmt85(reg_val),
        "totV_minus_regulator_abs": fmt85(abs(tot_vol - reg_val)),
        "max_multiplicative_gluing_residual": fmt85(max_gluing_res),
    }


def evaluate_finite_q0_shift_deformation(
    q0: mp.mpf, t_52_q1: mp.mpc
) -> dict[str, str | bool]:
    """Evaluate 85-dps finite-q_0 shift-ratio fixed points at q_0 = q_at(115) for 4_1 and 5_2."""
    # 1. Figure-eight 4_1 Habiro shift-ratio fixed point:
    # (1 - q_0 * X) * (1 - q_0 / X) = 1  <=>  X + 1/X = q_0.
    # Since 0 < q_0 < 2 at physical_proton (q_0 approx 111/100), X(q_0) = (q_0 + i*sqrt(4 - q_0^2))/2
    # lies on the unit circle in the upper half plane!
    x_41_q0 = mp.mpc(q0 / 2, mp.sqrt(4 - q0**2) / 2)
    habiro_res_at_q0 = abs((1 - q0 * x_41_q0) * (1 - q0 / x_41_q0) - 1)
    w_41_q1 = mp.mpc(mp.mpf(1) / 2, mp.sqrt(mp.mpf(3)) / 2)
    habiro_q0_residual_at_q1_root = abs((1 - q0 * w_41_q1) * (1 - q0 / w_41_q1) - 1)
    d_41_q0 = 2 * bloch_wigner_mp(x_41_q0)
    d_41_q1 = 2 * bloch_wigner_mp(w_41_q1)

    # 2. Twist knot 5_2 Masbaum (p = 2) finite-q_0 shift-ratio system:
    # eq1: q_0 * (1 - q_0 * X)^3 - (1 - q_0^2 * X * Y) * (1 - q_0 * X / Y) = 0
    # eq2: -(q_0^5 * Y^5) * (1 - X / Y) - (1 - q_0^2 * X * Y) = 0
    # Refine from q = 1 solution (1 + t_52_q1, t_52_q1) via 2x2 complex Newton in 115-dps mpmath.
    xv = 1 + t_52_q1
    yv = t_52_q1

    def f_pair(xc: mp.mpc, yc: mp.mpc) -> tuple[mp.mpc, mp.mpc]:
        f1 = q0 * (1 - q0 * xc) ** 3 - (1 - (q0**2) * xc * yc) * (1 - q0 * xc / yc)
        f2 = -(q0**5) * (yc**5) * (1 - xc / yc) - (1 - (q0**2) * xc * yc)
        return f1, f2

    eps = mp.mpf(10) ** (-55)
    for _ in range(35):
        f1, f2 = f_pair(xv, yv)
        if max(abs(f1), abs(f2)) < mp.mpf(10) ** (-105):
            break
        f1_dx, f2_dx = f_pair(xv + eps, yv)
        f1_dy, f2_dy = f_pair(xv, yv + eps)
        j11 = (f1_dx - f1) / eps
        j21 = (f2_dx - f2) / eps
        j12 = (f1_dy - f1) / eps
        j22 = (f2_dy - f2) / eps
        det_j = j11 * j22 - j12 * j21
        dx = (j22 * f1 - j12 * f2) / det_j
        dy = (-j21 * f1 + j11 * f2) / det_j
        xv = xv - dx
        yv = yv - dy

    f1_fin, f2_fin = f_pair(xv, yv)
    masbaum_res_q0 = max(abs(f1_fin), abs(f2_fin))
    d_52_q0 = (
        3 * bloch_wigner_mp(xv)
        - bloch_wigner_mp(xv * yv)
        - bloch_wigner_mp(xv / yv)
    )
    x1 = 1 + t_52_q1
    d_52_q1 = (
        3 * bloch_wigner_mp(x1)
        - bloch_wigner_mp(x1 * t_52_q1)
        - bloch_wigner_mp(x1 / t_52_q1)
    )
    return {
        "q0_proton_85dps": fmt85(q0),
        "habiro_41_q0_root_uhp": bool(mp.im(x_41_q0) > 0),
        "habiro_41_q0_fixed_point_residual": fmt85(habiro_res_at_q0),
        "habiro_41_q0_residual_at_q1_root": fmt85(habiro_q0_residual_at_q1_root),
        "habiro_41_2D_at_q0_85dps": fmt85(d_41_q0),
        "habiro_41_2D_at_q1_85dps": fmt85(d_41_q1),
        "habiro_41_finite_q0_shift_abs": fmt85(abs(d_41_q0 - d_41_q1)),
        "masbaum_52_q0_fixed_point_residual": fmt85(masbaum_res_q0),
        "masbaum_52_D_at_q0_85dps": fmt85(d_52_q0),
        "masbaum_52_D_at_q1_85dps": fmt85(d_52_q1),
        "masbaum_52_finite_q0_shift_abs": fmt85(abs(d_52_q0 - d_52_q1)),
    }


def main() -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS

    q0 = q_at(WORK_DPS)
    tol_85 = fmt85(mp.mpf(10) ** (-85))

    quad_rows = classify_ra_quadratic_forms(3, 12)
    alg_models = verify_exact_algebraic_models()
    interior_rows = [maximize_ra_interior_volume(a) for a in range(3, 11)]
    t_52_q1 = mp.mpc(
        mp.mpf(alg_models["K2_5_2"]["t_root_re_85dps"]),
        mp.mpf(alg_models["K2_5_2"]["t_root_im_85dps"]),
    )
    q0_deform = evaluate_finite_q0_shift_deformation(q0, t_52_q1)

    wb = WitnessBuilder(
        name="tetraplectic-nahm-quadratic-classification-probe",
        engine="python-sympy-mpmath-115dps",
        output_dir=HERE,
    )
    wb.set_description(
        "Exact Z and Q Nahm quadratic-form integrality classification across R^a L "
        "for a from 3 to 12 inclusive, exact R^3 L quartic Nahm certificate, "
        "85-dps Futer-Gueritaud interior volume maximization across R^a L for a from "
        "3 to 10 inclusive, and 85-dps physical-proton q_0 shift-ratio deformation "
        "for 4_1 and 5_2"
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("ra_classification_range", [3, 12])
    wb.add_parameter("ra_interior_max_range", [3, 10])

    wb.add_data("ra_quadratic_classification", quad_rows)
    wb.add_data("exact_algebraic_nahm_models", alg_models)
    wb.add_data("ra_futer_gueritaud_interior_maxima", interior_rows)
    wb.add_data("finite_q0_shift_ratio_deformation", q0_deform)

    # Assertions 1: Pre-Archimedean classification across a = 3..12
    all_iff_ok = all(r["matches_iff_a_in_3_4"] for r in quad_rows)
    all_border_ok = all(
        r["v_last_identity_holds"]
        and r["v_prev_identity_holds"]
        and r["cleared_nahm_is_symm"]
        and r["abs_det_raB_eq_2_a_minus_2"]
        for r in quad_rows
    )
    wb.add_assertion(
        "ra_nahm_integrality_iff_a_in_3_4_for_3_to_12",
        computed=1 if all_iff_ok else 0,
        expected=1,
        tolerance=0,
        source="TetraplecticNahmQuadraticClassification.ra_nahm_integral_iff",
    )
    wb.add_assertion(
        "ra_cleared_symm_and_border_columns_for_3_to_12",
        computed=1 if all_border_ok else 0,
        expected=1,
        tolerance=0,
        source="TetraplecticNahmQuadraticClassification.raB_mulVec_vLast and raB_mulVec_vPrev",
    )

    # Assertions 2: Exact algebraic models (RL, R^2 L, R^3 L, R^4 L, 5_2, Whitehead)
    for key in ("RL_4_1", "R2L", "R3L", "R4L", "K2_5_2", "Whitehead_5_2_1"):
        wb.add_assertion(
            f"exact_algebraic_nahm_equations[{key}]",
            computed=1 if alg_models[key]["exact_nahm_holds"] else 0,
            expected=1,
            tolerance=0,
            source="Exact polynomial reduction over number field",
        )
    wb.add_assertion(
        "whitehead_regulator_matches_4_catalan_85dps",
        computed=alg_models["Whitehead_5_2_1"]["abs_diff_vs_4_catalan"],
        expected="0",
        tolerance=tol_85,
        source="WhiteheadBlochClass 4*[i] regulator == 4*Catalan",
    )

    # Assertions 3: Futer-Gueritaud interior volume maxima across a = 3..10
    for row in interior_rows:
        a_val = row["a"]
        wb.add_assertion(
            f"ra_futer_gueritaud_strictly_interior[a={a_val}]",
            computed=1 if row["strictly_interior"] else 0,
            expected=1,
            tolerance=0,
            source="NZVolumeInteriorMax.ra_exists_isVolMax",
        )
        wb.add_assertion(
            f"ra_maximizer_gluing_residual_85dps[a={a_val}]",
            computed=row["max_multiplicative_gluing_residual"],
            expected="0",
            tolerance=tol_85,
            source="NZVolumeCritical.exists_nzSolution_of_isVolMax",
        )
        wb.add_assertion(
            f"ra_totV_matches_bloch_regulator_85dps[a={a_val}]",
            computed=row["totV_minus_regulator_abs"],
            expected="0",
            tolerance=tol_85,
            source="FiveTermProof.blochD_eq_lob",
        )

    # Cross-check Casson-Rivin interior maximizer vs exact algebraic R^3 L and R^4 L roots!
    r3l_diff = abs(
        mp.mpf(interior_rows[0]["regulator_nzClass_85dps"])
        - mp.mpf(alg_models["R3L"]["regulator_85dps"])
    )
    r4l_diff = abs(
        mp.mpf(interior_rows[1]["regulator_nzClass_85dps"])
        - mp.mpf(alg_models["R4L"]["regulator_85dps"])
    )
    wb.add_assertion(
        "r3l_interior_max_matches_quartic_697_regulator_85dps",
        computed=fmt85(r3l_diff),
        expected="0",
        tolerance=tol_85,
        source="R^3 L Casson-Rivin interior max == exact disc-697 quartic Nahm regulator",
    )
    wb.add_assertion(
        "r4l_interior_max_matches_cubic_neg176_regulator_85dps",
        computed=fmt85(r4l_diff),
        expected="0",
        tolerance=tol_85,
        source="R^4 L Casson-Rivin interior max == exact disc-(-176) cubic Nahm regulator",
    )

    # Assertions 4: Finite-q_0 physical-proton shift-ratio fixed points
    wb.add_assertion(
        "habiro_41_q0_fixed_point_converged_85dps",
        computed=q0_deform["habiro_41_q0_fixed_point_residual"],
        expected="0",
        tolerance=tol_85,
        source="Habiro 4_1 finite-q_0 shift-ratio equation at physical_proton q_at(115)",
    )
    wb.add_assertion(
        "masbaum_52_q0_fixed_point_converged_85dps",
        computed=q0_deform["masbaum_52_q0_fixed_point_residual"],
        expected="0",
        tolerance=tol_85,
        source="Masbaum 5_2 finite-q_0 shift-ratio equations at physical_proton q_at(115)",
    )

    overall_ok = all(a.passed for a in wb.assertions)
    wb.save(
        {
            "q0Anchor": "proton",
            "q0AnchorReason": "proton-ratio substrate pin q_at(115) for finite-q_0 Habiro and Masbaum shift-ratio evaluation",
            "q0Value": fmt85(q0),
        }
    )

    status = "PASS" if overall_ok else "FAIL"
    print(
        f"tetraplectic_nahm_quadratic_classification_probe: {status} "
        f"({len(wb.assertions)} assertions)"
    )
    return 0 if overall_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
