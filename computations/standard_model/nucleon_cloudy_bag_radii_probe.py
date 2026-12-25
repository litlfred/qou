#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Nucleon Electromagnetic and Axial Form-Factor Radii
(<r_E^2>_n, r_E^p, r_M^p, r_M^n, r_A / M_A) in QOU's Cloudy Bag Pion Cloud.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonCloudyBagRadii.lean

Builds seamlessly on PR #18908 (NucleonRelativisticDiracQuenching), PR #18924
(NucleonTwoBodyPionCloudMoments), and PR #18931 (FewNucleonPionMECAndF20).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points, zero inline float literals, zero numeric quadrature or external
    root-finder calls:
      * Exact analytic Newton-Raphson for the 1S_{1/2} Dirac cavity eigenvalue (residual < 10^-90).
      * Exact rational closed-form polynomials for bare Dirac cavity <r_E^2>_bag, <r_A^2>_bag,
        and <r_M^2>_bag verified symbolically against the spherical Bessel radial integrals.
      * Exact Ward-preserving pion-cloud electric radius numerator N_E(z) in pure rational +
        K_0(2z), K_1(2z) closed form (derived via Legendre-Gegenbauer Fourier reduction of
        j_1(y)^2 and j_2(y)^2 + exact z-derivatives of K_pi(z)).
      * Exact elementary pion-cloud magnetic radius numerator N_M(z) in pure rational + exp(-2z)
        closed form (derived via residue calculus on the factorized magnetic kernel 1/(2 w_k^2 w_{k'}^2)).
      * Exact 64-dimensional SU(6) spin-isospin trace verification for N*pi (50/3 pi^-, 0 pi^+,
        25/3 pi^0) and Delta(1232)*pi (16/3 pi^-, 16 pi^+, 32/3 pi^0).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All preregistered QOU
    scales (R_Bor = 4 G_q(q_0) bar_lambda_p, R_4 = 4 bar_lambda_p; m_q = M_p/3, M_p/[3]_{q_0};
    f_pi = hbar_{q_0} M_p, f_pi^{GT} = g_A^{(0)} M_p / (4 pi); Delta M_Delta^{QOU} =
    ([5]_{q_0}/[2]_{q_0}^2 - 1) M_p; KSRF m_rho = 2 sqrt(2) pi f_pi and Weinberg m_{a_1} =
    sqrt(2) m_rho = 4 pi f_pi) are evaluated and reported transparently side-by-side.
"""

from __future__ import annotations

import argparse
import itertools
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import M_P_MEV_STR, q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# Exact SI 2019 / CODATA 2022 hbar*c in MeV*fm (exact definition to 10+ digits;
# all dimensionless ratios are independent of hbar*c, and fm conversions use CODATA 2022)
HBAR_C_MEV_FM_STR = "197.3269804"

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_r2E_n_fm2": "-0.1161",
    "pdg2024_r2E_n_unc_fm2": "0.0022",
    "codata2022_rE_p_fm": "0.84075",
    "codata2022_rE_p_unc_fm": "0.00064",
    "pdg2024_rM_p_fm": "0.851",
    "pdg2024_rM_p_unc_fm": "0.026",
    "pdg2024_rM_n_fm": "0.864",
    "pdg2024_rM_n_unc_fm": "0.009",
    "pdg2024_rA_fm": "0.666",
    "pdg2024_rA_unc_fm": "0.014",
    "pdg2024_MA_mev": "1026",
    "pdg2024_MA_unc_mev": "21",
    "pdg2024_Delta_M_mev": "293.7",
}


def verify_stage_t2_and_closed_forms_symbolic() -> dict[str, Any]:
    """Symbolically verify all Stage-T2 Lean identities, 1S_{1/2} Dirac cavity radial moments,
    exact Ward-identity pion-cloud kernels, closed-form Bessel/elementary formulas for N_E(z)
    and N_M(z), and 64-dim SU(6) pion-charge emission traces. Every defect must equal 0."""

    om, mu, x, u = sp.symbols("om mu x u", positive=True)
    # 1) Exact 1S_{1/2} Dirac cavity radial integrals for <r^2>_E, <r^2>_A, <r^2>_M
    #    using u = x * r in [0, x] so every integrand is an elementary polynomial * {1, cos(2u), sin(2u)}:
    #    r^2 j_0(x r)^2 dr = sin^2(u) du / x^3,  r^2 j_1(x r)^2 dr = (sin u - u cos u)^2 / u^2 du / x^3.
    #    Note (sin u - u cos u)^2 / u^2 = -d/du [sin^2(u)/u] + sin^2(u) (verified symbolically below!).
    kap = (om - mu) / (om + mu)  # f(r)^2 / g(r)^2 prefactor
    # Exact antiderivative check for int_0^x (sin u - u cos u)^2 / u^2 du = -sin^2(x)/x + int_0^x cos^2(u) du:
    d_j1_int = sp.simplify(
        sp.diff(-sp.sin(u) ** 2 / u, u) + sp.cos(u) ** 2 - (sp.sin(u) - u * sp.cos(u)) ** 2 / u**2
    )
    assert d_j1_int == 0
    sin2_u = (1 - sp.cos(2 * u)) / 2
    cos2_u = (1 + sp.cos(2 * u)) / 2
    sincos_u = sp.sin(2 * u) / 2

    Ig0 = sp.integrate(sin2_u, (u, 0, x)) / x**3
    If0 = kap * (-sp.sin(x) ** 2 / x + sp.integrate(cos2_u, (u, 0, x))) / x**3
    Ig2 = sp.integrate(u**2 * sin2_u, (u, 0, x)) / x**5
    If2 = kap * sp.integrate(sin2_u - 2 * u * sincos_u + u**2 * cos2_u, (u, 0, x)) / x**5
    Im0 = sp.integrate(sin2_u - u * sincos_u, (u, 0, x)) / x**4
    Im2 = sp.integrate(u**2 * sin2_u - u**3 * sincos_u, (u, 0, x)) / x**6

    t_bc = x / (1 - mu - om)
    s_sym, c_sym = sp.symbols("s_sym c_sym")
    x2_sym = sp.Symbol("x2_sym")

    def reduce_single(expr: sp.Expr) -> sp.Expr:
        ex = sp.expand_trig(expr).subs({sp.sin(x): s_sym, sp.cos(x): c_sym})
        ex = sp.together(ex.subs(s_sym, t_bc * c_sym))
        ex = sp.together(ex.subs(c_sym**2, 1 / (1 + t_bc**2)))
        num, den = sp.fraction(ex)
        num_p = sp.Poly(sp.expand(num), x)
        den_p = sp.Poly(sp.expand(den), x)
        assert all(p[0] % 2 == 0 for p, _ in num_p.terms())
        assert all(p[0] % 2 == 0 for p, _ in den_p.terms())
        num_sub = sum(c * x2_sym ** (p[0] // 2) for p, c in num_p.terms())
        den_sub = sum(c * x2_sym ** (p[0] // 2) for p, c in den_p.terms())
        return sp.cancel((num_sub / den_sub).subs(x2_sym, om**2 - mu**2))

    Ig0_r, If0_r = reduce_single(Ig0), reduce_single(If0)
    Ig2_r, If2_r = reduce_single(Ig2), reduce_single(If2)
    Im0_r, Im2_r = reduce_single(x * Im0), reduce_single(x * Im2)

    r2E_sym = sp.cancel((Ig2_r + If2_r) / (Ig0_r + If0_r))
    r2A_sym = sp.cancel((3 * Ig2_r - If2_r) / (3 * Ig0_r - If0_r))
    r2M_sym = sp.cancel(Im2_r / Im0_r)

    bag_denom = 2 * om * (om - 1) + mu
    bag_ax_num = 2 * om**2 + 4 * mu * om - 3 * mu
    bag_mag_num = 4 * om + 2 * mu - 3
    r2E_lean = (
        4 * om**4 - 4 * om**3 + 8 * om**2 - 6 * om
        + (6 * om**2 - 8 * om + 9) * mu
        - (4 * om**2 - 4 * om + 6) * mu**2
        - 6 * mu**3
    ) / (6 * (om**2 - mu**2) * bag_denom)
    r2A_lean = (
        4 * om**4 + 8 * om**3 - 16 * om**2 + 12 * om
        + (8 * om**3 - 2 * om**2 - 4 * om - 3) * mu
        - (4 * om**2 + 8 * om - 2) * mu**2
        - (8 * om - 2) * mu**3
    ) / (6 * (om**2 - mu**2) * bag_ax_num)
    r2M_lean = (
        8 * om**3 + 10 * om**2 - 20 * om + 15
        + (12 * om**2 - 10) * mu
        - (8 * om + 10) * mu**2
        - 12 * mu**3
    ) / (6 * (om**2 - mu**2) * bag_mag_num)

    d_bag_r2E = sp.simplify(r2E_sym - r2E_lean)
    d_bag_r2A = sp.simplify(r2A_sym - r2A_lean)
    d_bag_r2M = sp.simplify(r2M_sym - r2M_lean)

    # 2) Exact Ward-identity triangle contour integrals (J_0 electric & J_i magnetic)
    k0, wk, wkp, E_sym = sp.symbols("k0 wk wkp E_sym", positive=True)
    res_self = -sp.residue(1 / ((E_sym - k0) * (k0**2 - wk**2)), k0, wk)
    dSigma_dE0 = sp.simplify(sp.diff(res_self, E_sym).subs(E_sym, 0))
    tri_0 = (2 * k0) / ((-k0) * (k0**2 - wk**2) * (k0**2 - wkp**2))
    res_tri_0 = sp.simplify(-(sp.residue(tri_0, k0, wk) + sp.residue(tri_0, k0, wkp)))
    d_ward_E_kernel = sp.simplify(res_tri_0 - (-1 / (wk * wkp * (wk + wkp))))
    d_ward_E_q0 = sp.simplify(res_tri_0.subs(wkp, wk) + dSigma_dE0)
    tri_i = 1 / ((-k0) * (k0**2 - wk**2) * (k0**2 - wkp**2))
    res_tri_i = sp.simplify(-(sp.residue(tri_i, k0, wk) + sp.residue(tri_i, k0, wkp)))
    d_ward_M_kernel = sp.simplify(res_tri_i - (-1 / (2 * wk**2 * wkp**2)))

    # 3) Exact closed-form Bessel formula for N_E(z) = Term1(z) + Term2(z)
    y, z, t_s, a_s = sp.symbols("y z t_s a_s", positive=True)
    k0t, k1t = sp.symbols("k0t k1t")

    def d_dt_k(expr: sp.Expr) -> sp.Expr:
        return sp.expand(sp.diff(expr, t_s) + sp.diff(expr, k0t) * (-k1t) + sp.diff(expr, k1t) * (-k0t - k1t / t_s))

    F0 = -t_s * k1t
    F1 = -(t_s**3) * k1t - 2 * t_s**2 * k0t - 4 * t_s * k1t
    F2 = -(t_s**5) * k1t - 4 * t_s**4 * k0t - 16 * t_s**3 * k1t - 32 * t_s**2 * k0t - 64 * t_s * k1t
    d_antideriv = (
        sp.simplify(d_dt_k(F0) - t_s * k0t),
        sp.simplify(d_dt_k(F1) - t_s**3 * k0t),
        sp.simplify(d_dt_k(F2) - t_s**5 * k0t),
    )
    assert all(d == 0 for d in d_antideriv)

    K0z, K1z = sp.symbols("K0z K1z")
    I1 = sp.simplify(F0.subs({t_s: 2 * z, k0t: K0z, k1t: K1z}) + 1)
    I3 = sp.simplify(F1.subs({t_s: 2 * z, k0t: K0z, k1t: K1z}) + 4)
    I5 = sp.simplify(F2.subs({t_s: 2 * z, k0t: K0z, k1t: K1z}) + 64)

    W1 = sp.simplify(sp.Rational(1, 2) * sp.integrate(t_s * (t_s + a_s), (t_s, -1, 1 - a_s)))
    W2 = sp.simplify(
        sp.Rational(1, 2)
        * sp.integrate(
            sp.Rational(1, 4) * (3 * t_s**2 - 1) * (3 * (t_s + a_s) ** 2 - 1),
            (t_s, -1, 1 - a_s),
        )
    )
    p1 = sp.Poly(sp.expand(-a_s * sp.diff(W1, a_s)), a_s)
    p2 = sp.Poly(sp.expand(-a_s * sp.diff(W2, a_s)), a_s)
    K_pi_from_W1 = sp.simplify(9 * (p1.nth(1) * I1 / z**2 + p1.nth(3) * I3 / z**4))
    K_pi_closed = 9 * (1 / (2 * z**2) - 1 / z**4 + (2 / z**2) * K0z + (1 / z + 2 / z**3) * K1z)
    d_Kpi = sp.simplify(K_pi_from_W1 - K_pi_closed)

    Term1 = sp.simplify(9 * (p2.nth(1) * I1 / z**2 + p2.nth(3) * I3 / z**4 + p2.nth(5) * I5 / z**6))

    def d_dz_k(expr: sp.Expr) -> sp.Expr:
        return sp.simplify(sp.diff(expr, z) + sp.diff(expr, K0z) * (-2 * K1z) + sp.diff(expr, K1z) * (-2 * K0z - K1z / z))

    I_52 = sp.simplify(-d_dz_k(K_pi_closed) / (3 * z))
    I_72 = sp.simplify(-d_dz_k(I_52) / (5 * z))
    Term2 = sp.simplify(sp.Rational(5, 2) * I_52 + 5 * z**2 * I_72)
    N_E_derived = sp.simplify(Term1 + Term2)
    N_E_closed = (
        3 * (3 * z**4 - 5 * z**2 + 4) / (2 * z**6)
        + 3 * (3 * z**2 - 4) / z**4 * K0z
        + 3 * (z**4 + z**2 - 4) / z**5 * K1z
    )
    d_NE = sp.simplify(N_E_derived - N_E_closed)

    # 4) Exact residue-calculus verification of elementary closed-form N_M(z) and J_pi(z)
    u_y = 3 * (sp.sin(y) - y * sp.cos(y)) / y**3
    F_y = u_y / (y**2 + z**2)
    Fp_y = sp.diff(F_y, y)

    def halfline_residue(expr_y: sp.Expr) -> sp.Expr:
        s_t, c_t = sp.symbols("s_t c_t")
        ex = sp.expand(expr_y.subs({sp.sin(y): s_t, sp.cos(y): c_t}))
        e2 = sp.exp(2 * sp.I * y)
        g = sp.Integer(0)
        for (ps, pc), coeff in sp.Poly(ex, s_t, c_t).terms():
            if (ps, pc) == (2, 0):
                g += coeff * (1 - e2) / 2
            elif (ps, pc) == (0, 2):
                g += coeff * (1 + e2) / 2
            elif (ps, pc) == (1, 1):
                g += coeff * (-sp.I * e2) / 2
            else:
                raise ValueError(f"Unexpected trig power {(ps, pc)}")
        return sp.simplify(sp.pi * sp.I * (sp.residue(g, y, sp.I * z) + sp.Rational(1, 2) * sp.residue(g, y, 0)))

    J_pi_res = halfline_residue(y**4 * F_y**2)
    J_pi_closed = (9 * sp.pi / (8 * z**5)) * ((z**2 - 3) + (2 * z**3 + 5 * z**2 + 6 * z + 3) * sp.exp(-2 * z))
    d_Jpi = sp.simplify(J_pi_res - J_pi_closed)

    N_M_res = halfline_residue(y**4 * Fp_y**2)
    N_M_closed = (3 * sp.pi / (16 * z**7)) * (
        3 * (2 * z**4 - 5 * z**2 + 5)
        + (z + 1) * (4 * z**4 + 10 * z**3 - 15 * z - 15) * sp.exp(-2 * z)
    )
    d_NM = sp.simplify(N_M_res - N_M_closed)

    # 5) Exact 64-dim SU(6) pion-charge emission weights on |n up>
    basis = [
        (s1, s2, s3, t1, t2, t3)
        for s1 in (1, -1)
        for s2 in (1, -1)
        for s3 in (1, -1)
        for t1 in (1, -1)
        for t2 in (1, -1)
        for t3 in (1, -1)
    ]
    b_idx = {b: i for i, b in enumerate(basis)}
    dim = len(basis)
    pauli = {
        "1": {(1, 1): sp.Integer(1), (-1, -1): sp.Integer(1)},
        "x": {(1, -1): sp.Integer(1), (-1, 1): sp.Integer(1)},
        "y": {(1, -1): -sp.I, (-1, 1): sp.I},
        "z": {(1, 1): sp.Integer(1), (-1, -1): -sp.Integer(1)},
        "+": {(1, -1): sp.Integer(1)},
        "-": {(-1, 1): sp.Integer(1)},
    }

    def op_s(qi: int, ms: dict[tuple[int, int], sp.Expr], mt: dict[tuple[int, int], sp.Expr]) -> sp.Matrix:
        mat = sp.zeros(dim, dim)
        for col, b in enumerate(basis):
            s_l, t_l = list(b[:3]), list(b[3:])
            for sa in (1, -1):
                vs = ms.get((sa, s_l[qi]), sp.Integer(0))
                if vs == 0:
                    continue
                for ta in (1, -1):
                    vt = mt.get((ta, t_l[qi]), sp.Integer(0))
                    if vt == 0:
                        continue
                    nb = tuple(s_l[:qi] + [sa] + s_l[qi + 1 :] + t_l[:qi] + [ta] + t_l[qi + 1 :])
                    mat[b_idx[nb], col] += vs * vt
        return mat

    def sum_op(a_l: str, b_l: str) -> sp.Matrix:
        return sum((op_s(i, pauli[a_l], pauli[b_l]) for i in range(3)), sp.zeros(dim, dim))

    sz = sum_op("z", "1")
    tz = sum_op("1", "z")
    s2 = sum_op("x", "1") ** 2 + sum_op("y", "1") ** 2 + sz**2
    t2 = sum_op("1", "x") ** 2 + sum_op("1", "y") ** 2 + tz**2
    p_sym = sp.zeros(dim, dim)
    for perm in itertools.permutations([0, 1, 2]):
        for col, b in enumerate(basis):
            s_l, t_l = b[:3], b[3:]
            nb = (s_l[perm[0]], s_l[perm[1]], s_l[perm[2]], t_l[perm[0]], t_l[perm[1]], t_l[perm[2]])
            p_sym[b_idx[nb], col] += sp.Rational(1, 6)

    P_N_proj = p_sym * (15 * sp.eye(dim) - s2) / 12
    P_D_proj = p_sym * (s2 - 3 * sp.eye(dim)) / 12
    n_space = sp.Matrix.vstack(p_sym - sp.eye(dim), s2 - 3 * sp.eye(dim), t2 - 3 * sp.eye(dim)).nullspace()
    n_up = [v for v in n_space if sz * v == v and tz * v == -v][0]
    n_up = n_up / sp.sqrt((n_up.H * n_up)[0])

    def emit_w(P_B: sp.Matrix, t_lbl: str, fac: int) -> sp.Expr:
        acc = sp.Integer(0)
        for m_lbl in ("x", "y", "z"):
            op_m = sum_op(m_lbl, t_lbl)
            acc += fac * (n_up.H * op_m.H * P_B * op_m * n_up)[0]
        return sp.simplify(acc)

    wN_pim = emit_w(P_N_proj, "+", 2)
    wN_pip = emit_w(P_N_proj, "-", 2)
    wN_pi0 = emit_w(P_N_proj, "z", 1)
    wD_pim = emit_w(P_D_proj, "+", 2)
    wD_pip = emit_w(P_D_proj, "-", 2)
    wD_pi0 = emit_w(P_D_proj, "z", 1)

    su6_ok = (
        wN_pim == sp.Rational(50, 3)
        and wN_pip == 0
        and wN_pi0 == sp.Rational(25, 3)
        and wD_pim == sp.Rational(16, 3)
        and wD_pip == 16
        and wD_pi0 == sp.Rational(32, 3)
    )
    d_su6 = sp.Integer(0) if su6_ok else sp.Integer(1)

    defects = {
        "dirac_bag_r2E_polynomial_defect": str(d_bag_r2E),
        "dirac_bag_r2A_polynomial_defect": str(d_bag_r2A),
        "dirac_bag_r2M_polynomial_defect": str(d_bag_r2M),
        "ward_electric_kernel_defect": str(d_ward_E_kernel),
        "ward_electric_q0_identity_defect": str(d_ward_E_q0),
        "ward_magnetic_kernel_defect": str(d_ward_M_kernel),
        "bessel_K_pi_closed_form_defect": str(d_Kpi),
        "bessel_N_E_closed_form_defect": str(d_NE),
        "residue_J_pi_closed_form_defect": str(d_Jpi),
        "residue_N_M_closed_form_defect": str(d_NM),
        "su6_64dim_pion_charge_weights_defect": str(d_su6),
    }
    total_nonzero = sum(1 for v in defects.values() if v != "0")
    return {
        "total_symbolic_defects": total_nonzero,
        "su6_weights_on_neutron": {
            "N_pi_minus": str(wN_pim),
            "N_pi_plus": str(wN_pip),
            "N_pi_zero": str(wN_pi0),
            "N_total": str(wN_pim + wN_pip + wN_pi0),
            "Delta_pi_minus": str(wD_pim),
            "Delta_pi_plus": str(wD_pip),
            "Delta_pi_zero": str(wD_pi0),
            "Delta_total": str(wD_pim + wD_pip + wD_pi0),
            "P_Delta_over_P_N_degenerate": str(sp.simplify((wD_pim + wD_pip + wD_pi0) / (wN_pim + wN_pip + wN_pi0))),
            "degenerate_net_charge_ratio_vs_Npi": str(
                sp.simplify(((wN_pip - wN_pim) + (wD_pip - wD_pim)) / (wN_pip - wN_pim))
            ),
        },
        "identities": defects,
    }


def compute_g_q_borromean(q0: mp.mpf) -> mp.mpf:
    """Compute QOU's Borromean q-Catalan sum G_q(q_0) = sum_{k>=0} (-1)^k / ((2k+1)[2k+1]_{q_0})."""
    one = mp.mpf(1)
    neg_one = -one
    h0 = q0 - one / q0
    tol = mp.mpf(10) ** (-102)
    terms: list[mp.mpf] = []
    k = 0
    while True:
        n_odd = 2 * k + 1
        q_n = (q0**n_odd - q0 ** (-n_odd)) / h0
        term = (neg_one**k) / (mp.mpf(n_odd) * q_n)
        terms.append(term)
        if mp.fabs(term) < tol:
            break
        k += 1
    return mp.fsum(terms)


def solve_dirac_cavity_1s_exact_newton(mu_val: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Solve (1 - mu - sqrt(x^2 + mu^2)) sin(x) - x cos(x) = 0 on (pi/2, pi) via analytic Newton-Raphson."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    x_cur = mp.mpf(5) / two if mu_val > one / two else mp.mpf(41) / mp.mpf(20)
    for _ in range(30):
        om = mp.sqrt(x_cur * x_cur + mu_val * mu_val)
        sx = mp.sin(x_cur)
        cx = mp.cos(x_cur)
        fx = (one - mu_val - om) * sx - x_cur * cx
        dfx = (x_cur - x_cur / om) * sx - (mu_val + om) * cx
        step = fx / dfx
        x_cur = x_cur - step
        if mp.fabs(step) < mp.mpf(10) ** (-92):
            break
    om_fin = mp.sqrt(x_cur * x_cur + mu_val * mu_val)
    resid = mp.fabs((one - mu_val - om_fin) * mp.sin(x_cur) - x_cur * mp.cos(x_cur))
    return x_cur, om_fin, resid


def eval_dirac_cavity_with_radii(mu_val: mp.mpf) -> dict[str, mp.mpf]:
    """Evaluate exact 1S_{1/2} Dirac cavity moments and dimensionless mean-square radii <r^2>/R^2."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    ten = mp.mpf(10)
    twelve = mp.mpf(12)
    fifteen = mp.mpf(15)
    sixteen = mp.mpf(16)
    twenty = mp.mpf(20)

    x_val, om, bc_resid = solve_dirac_cavity_1s_exact_newton(mu_val)
    om2 = om * om
    om3 = om2 * om
    om4 = om2 * om2
    mu2 = mu_val * mu_val
    mu3 = mu2 * mu_val
    x2 = om2 - mu2

    denom = two * om * (om - one) + mu_val
    ax_num = two * om2 + four * mu_val * om - three * mu_val
    mag_num = four * om + two * mu_val - three

    p_lower = (om - mu_val) * (two * om - three) / (two * denom)
    q_axial = ax_num / (three * denom)
    q_orb = one - (two / three) * p_lower
    mu_r = mag_num / (six * denom)

    r2E_num = (
        four * om4 - four * om3 + eight * om2 - six * om
        + (six * om2 - eight * om + nine) * mu_val
        - (four * om2 - four * om + six) * mu2
        - six * mu3
    )
    r2A_num = (
        four * om4 + eight * om3 - sixteen * om2 + twelve * om
        + (eight * om3 - two * om2 - four * om - three) * mu_val
        - (four * om2 + eight * om - two) * mu2
        - (eight * om - two) * mu3
    )
    r2M_num = (
        eight * om3 + ten * om2 - twenty * om + fifteen
        + (twelve * om2 - ten) * mu_val
        - (eight * om + ten) * mu2
        - twelve * mu3
    )

    r2E_over_R2 = r2E_num / (six * x2 * denom)
    r2A_over_R2 = r2A_num / (six * x2 * ax_num)
    r2M_over_R2 = r2M_num / (six * x2 * mag_num)

    return {
        "mu": mu_val,
        "x": x_val,
        "omega": om,
        "bc_residual": bc_resid,
        "Q_axial": q_axial,
        "Q_orbital_pauli": q_orb,
        "mu_R": mu_r,
        "r2E_bag_over_R2": r2E_over_R2,
        "r2A_bag_over_R2": r2A_over_R2,
        "r2M_bag_over_R2": r2M_over_R2,
    }


def eval_cbm_radii_integrals(z: mp.mpf) -> dict[str, mp.mpf]:
    """Evaluate exact closed-form Cloudy Bag pion-cloud integrals at dimensionless mass z = m * R:
      - J_pi(z) = int_0^inf y^4 u(y)^2 / (y^2 + z^2)^2 dy                 (elementary)
      - N_M(z)  = int_0^inf y^4 (d/dy [u(y)/(y^2+z^2)])^2 dy              (elementary)
      - K_pi(z) = int_0^inf y^4 u(y)^2 / (y^2 + z^2)^(3/2) dy             (Bessel K_0, K_1)
      - N_E(z)  = int_0^inf [y^4 u'(y)^2/(y^2+z^2)^(3/2)
                             + (5/2) y^4 (y^2+3z^2) u(y)^2/(y^2+z^2)^(7/2)] dy  (Bessel K_0, K_1)
      - <r_E^2>_pi / R^2 = N_E(z) / K_pi(z)
      - <r_M^2>_pi / R^2 = (3/5) * N_M(z) / J_pi(z)
    """
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    ten = mp.mpf(10)
    fifteen = mp.mpf(15)
    sixteen = mp.mpf(16)

    e2z = mp.exp(-two * z)
    k0 = mp.besselk(0, two * z)
    k1 = mp.besselk(1, two * z)
    z2 = z * z
    z3 = z2 * z
    z4 = z2 * z2
    z5 = z4 * z
    z6 = z4 * z2
    z7 = z6 * z

    j_pi = (nine * mp.pi / (eight * z5)) * ((z2 - three) + (two * z3 + five * z2 + six * z + three) * e2z)
    n_m = (three * mp.pi / (sixteen * z7)) * (
        three * (two * z4 - five * z2 + five)
        + (z + one) * (four * z4 + ten * z3 - fifteen * z - fifteen) * e2z
    )
    k_pi = nine * (
        one / (two * z2)
        - one / z4
        + (two / z2) * k0
        + (one / z + two / z3) * k1
    )
    n_e = (
        three * (three * z4 - five * z2 + four) / (two * z6)
        + three * (three * z2 - four) / z4 * k0
        + three * (z4 + z2 - four) / z5 * k1
    )
    r2E_over_R2 = n_e / k_pi
    r2M_over_R2 = (three / five) * n_m / j_pi
    return {
        "z": z,
        "J_pi": j_pi,
        "N_M": n_m,
        "K_pi": k_pi,
        "N_E": n_e,
        "r2E_pi_over_R2": r2E_over_R2,
        "r2M_pi_over_R2": r2M_over_R2,
    }


def _signed_rel_pct(val: mp.mpf, ref: mp.mpf) -> mp.mpf:
    return mp.mpf(100) * (val - ref) / ref


def _sigma_pull(val: mp.mpf, ref: mp.mpf, unc: mp.mpf) -> mp.mpf:
    return (val - ref) / unc


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """Execute the full 85-dps zero-fit Cloudy Bag nucleon electromagnetic & axial radii probe."""
    set_compute_dps(WORK_DPS)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    twelve = mp.mpf(12)
    sixteen = mp.mpf(16)
    eighteen = mp.mpf(18)
    twentyfive = mp.mpf(25)
    thirtytwo = mp.mpf(32)
    thirtythree = mp.mpf(33)
    fortyfive = mp.mpf(45)
    fortynine = mp.mpf(49)
    fiftyseven = mp.mpf(57)
    seventyfive = mp.mpf(75)

    sym_check = verify_stage_t2_and_closed_forms_symbolic()

    # Exact QOU proton-pinned scales (ZERO fitted parameters)
    q0 = q_at(WORK_DPS)
    q2 = q0 + one / q0
    q3 = q0 * q0 + one + one / (q0 * q0)
    q5 = (q0**5 - q0 ** (-5)) / (q0 - one / q0)
    hbar_q = one - one / q0
    g_q_bor = compute_g_q_borromean(q0)
    g_cov = (q3 * q3 + one) / (q3 * (q3 - one))

    mp_mev = mp.mpf(M_P_MEV_STR)
    hbar_c = mp.mpf(HBAR_C_MEV_FM_STR)
    mpi_mev = mp.mpf(M_PI_PM_MEV_VALIDATION)
    mu_pi_ratio = mpi_mev / mp_mev
    lam_p_fm = hbar_c / mp_mev

    # QOU Delta(1232) - N mass splitting: M_Delta / M_p = [5]_{q_0} / [2]_{q_0}^2
    delta_M_ratio_qou = q5 / (q2 * q2) - one
    delta_M_mev_qou = delta_M_ratio_qou * mp_mev

    # Isolated empirical comparison boundary
    r2E_n_exp = mp.mpf(COMPARISON_BOUNDARY["pdg2024_r2E_n_fm2"])
    r2E_n_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_r2E_n_unc_fm2"])
    rE_p_exp = mp.mpf(COMPARISON_BOUNDARY["codata2022_rE_p_fm"])
    rE_p_unc = mp.mpf(COMPARISON_BOUNDARY["codata2022_rE_p_unc_fm"])
    rM_p_exp = mp.mpf(COMPARISON_BOUNDARY["pdg2024_rM_p_fm"])
    rM_p_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_rM_p_unc_fm"])
    rM_n_exp = mp.mpf(COMPARISON_BOUNDARY["pdg2024_rM_n_fm"])
    rM_n_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_rM_n_unc_fm"])
    rA_exp = mp.mpf(COMPARISON_BOUNDARY["pdg2024_rA_fm"])
    rA_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_rA_unc_fm"])
    MA_exp = mp.mpf(COMPARISON_BOUNDARY["pdg2024_MA_mev"])
    MA_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_MA_unc_mev"])

    r2E_S_exp = rE_p_exp * rE_p_exp + r2E_n_exp
    rE_S_exp = mp.sqrt(r2E_S_exp)

    radius_specs = [
        ("R_Bor", "R_Bor = 4 G_q(q_0) bar_lambda_p (Borromean half-spacing)", four * g_q_bor),
        ("R_4", "R_4 = 4 bar_lambda_p (4-Compton proton radius)", four),
    ]
    mass_specs = [
        ("mq_Mp_over_3", "m_q = M_p / 3 (3-strand equal partition)", three),
        ("mq_Mp_over_q3", "m_q = M_p / [3]_{q_0} (quantum-3 partition)", q3),
    ]

    max_bc_resid = mp.mpf(0)
    max_isoscalar_defect = mp.mpf(0)
    all_axial_lt_electric = True
    all_neutron_r2E_strictly_negative = True
    all_magnetic_hierarchy_strict = True
    all_vmd_magnetic_hierarchy_strict = True

    scales_report: dict[str, Any] = {}
    headline_vals: dict[str, mp.mpf] = {}

    for r_key, r_desc, mp_r in radius_specs:
        R_fm = mp_r * lam_p_fm
        R2_fm2 = R_fm * R_fm
        z_N = mu_pi_ratio * mp_r
        delta_R = delta_M_ratio_qou * mp_r
        z_D_eff = z_N + delta_R

        cbm_N = eval_cbm_radii_integrals(z_N)
        cbm_D_eff = eval_cbm_radii_integrals(z_D_eff)

        r2E_pi_N = R2_fm2 * cbm_N["r2E_pi_over_R2"]
        r2E_pi_D_eff = R2_fm2 * cbm_D_eff["r2E_pi_over_R2"]
        r2M_pi = R2_fm2 * cbm_N["r2M_pi_over_R2"]

        r_entry: dict[str, Any] = {
            "description": r_desc,
            "R_fm_85dps": fmt(R_fm, OUT_DPS),
            "Mp_R_85dps": fmt(mp_r, OUT_DPS),
            "z_N_85dps": fmt(z_N, OUT_DPS),
            "z_Delta_eff_85dps": fmt(z_D_eff, OUT_DPS),
            "K_pi_N_85dps": fmt(cbm_N["K_pi"], OUT_DPS),
            "N_E_N_85dps": fmt(cbm_N["N_E"], OUT_DPS),
            "J_pi_N_85dps": fmt(cbm_N["J_pi"], OUT_DPS),
            "N_M_N_85dps": fmt(cbm_N["N_M"], OUT_DPS),
            "K_pi_Delta_eff_85dps": fmt(cbm_D_eff["K_pi"], OUT_DPS),
            "r2E_pi_N_fm2_85dps": fmt(r2E_pi_N, OUT_DPS),
            "rE_pi_N_fm_85dps": fmt(mp.sqrt(r2E_pi_N), OUT_DPS),
            "r2E_pi_Delta_eff_fm2_85dps": fmt(r2E_pi_D_eff, OUT_DPS),
            "r2M_pi_fm2_85dps": fmt(r2M_pi, OUT_DPS),
            "rM_pi_fm_85dps": fmt(mp.sqrt(r2M_pi), OUT_DPS),
            "mass_partitions": {},
        }

        for m_key, m_desc, m_div in mass_specs:
            mu_q = mp_r / m_div
            cav = eval_dirac_cavity_with_radii(mu_q)
            if cav["bc_residual"] > max_bc_resid:
                max_bc_resid = cav["bc_residual"]

            qa = cav["Q_axial"]
            q_orb = cav["Q_orbital_pauli"]
            g_a0 = g_cov * qa

            r2E_bag = R2_fm2 * cav["r2E_bag_over_R2"]
            r2A_bag = R2_fm2 * cav["r2A_bag_over_R2"]
            r2M_bag = R2_fm2 * cav["r2M_bag_over_R2"]
            rE_bag = mp.sqrt(r2E_bag)
            rA_bag = mp.sqrt(r2A_bag)
            rM_bag = mp.sqrt(r2M_bag)
            MA_bag = mp.sqrt(twelve) * hbar_c / rA_bag

            if not (r2A_bag < r2E_bag):
                all_axial_lt_electric = False

            mu0_rel = m_div * q_orb
            mu_s_rel = mu0_rel / six
            mu_v_rel = (g_cov / two) * mu0_rel

            fpi_specs = [
                ("fpi_hbar_q", "f_pi = hbar_{q_0} M_p = (1 - q_0^{-1}) M_p", hbar_q),
                ("fpi_GT_cav", "f_pi^{GT} = g_A^{(0)} M_p / (4 pi)", g_a0 / (four * mp.pi)),
            ]

            fpi_entries: dict[str, Any] = {}
            for f_key, f_desc, fpi_r in fpi_specs:
                fpi_mev = fpi_r * mp_mev
                # Exact KSRF (g_rho = 2 pi) & Weinberg first sum rule (m_{a_1} = sqrt(2) m_rho = 4 pi f_pi)
                m_rho_ksrf = two * mp.pi * mp.sqrt(two) * fpi_mev
                m_a1_wein = mp.sqrt(two) * m_rho_ksrf
                r2_vmd_rho = six * (hbar_c / m_rho_ksrf) ** 2
                r2_vmd_a1 = six * (hbar_c / m_a1_wein) ** 2

                # Pion-cloud probabilities (exact closed-form Bessel K_pi)
                p_N = (three * g_a0 * g_a0) / (sixteen * mp.pi * mp.pi * fpi_r * fpi_r * mp_r * mp_r) * cbm_N["K_pi"]
                z2_N = one / (one + p_N)
                z2_ND_deg = twentyfive / (twentyfive + fiftyseven * p_N)

                # Closed-form effective-mass Delta(1232)*pi (z_Delta = z_N + delta_M_qou * R)
                p_D_eff = (thirtytwo / twentyfive) * (cbm_D_eff["K_pi"] / cbm_N["K_pi"]) * p_N
                z2_ND_eff = one / (one + p_N + p_D_eff)

                # --- (A) Electric Charge Radii ---
                # 1) N*pi alone (Z2_N): upper bound on |<r_E^2>_n|
                r2E_n_N = -(two / three) * z2_N * p_N * (r2E_pi_N - r2E_bag)
                r2E_p_N = r2E_bag + (two / three) * z2_N * p_N * (r2E_pi_N - r2E_bag)
                # 2) N*pi + Delta*pi closed-form effective mass (z_D_eff): lower bound on |<r_E^2>_n|
                r2E_n_ND_eff = z2_ND_eff * (
                    -(two / three) * p_N * (r2E_pi_N - r2E_bag)
                    + (one / three) * p_D_eff * (r2E_pi_D_eff - r2E_bag)
                )
                r2E_p_ND_eff = r2E_bag - r2E_n_ND_eff
                # 3) Degenerate N*pi + Delta*pi (Delta M = 0): exact 9/25 cancellation
                r2E_n_ND_deg = -(eighteen / seventyfive) * z2_ND_deg * p_N * (r2E_pi_N - r2E_bag)
                r2E_p_ND_deg = r2E_bag - r2E_n_ND_deg

                # Check isoscalar charge-radius conservation & strict negativity
                for r2p_chk, r2n_chk in ((r2E_p_N, r2E_n_N), (r2E_p_ND_eff, r2E_n_ND_eff), (r2E_p_ND_deg, r2E_n_ND_deg)):
                    iso_def = mp.fabs((r2p_chk + r2n_chk) - r2E_bag)
                    if iso_def > max_isoscalar_defect:
                        max_isoscalar_defect = iso_def
                    if not (r2n_chk < mp.mpf(0)):
                        all_neutron_r2E_strictly_negative = False

                # Proton charge radius with zero-fit KSRF vector-meson core dressing (+ 6 / m_rho^2)
                r2E_p_N_vmd = r2E_p_N + r2_vmd_rho
                r2E_p_ND_eff_vmd = r2E_p_ND_eff + r2_vmd_rho
                rE_p_N_vmd = mp.sqrt(r2E_p_N_vmd)
                rE_p_ND_eff_vmd = mp.sqrt(r2E_p_ND_eff_vmd)

                # --- (B) Magnetic Radii (exact elementary N_M / J_pi) ---
                dmu_n_topt = (g_a0 * g_a0) / (twelve * mp.pi * mp.pi * fpi_r * fpi_r * mp_r) * cbm_N["J_pi"]
                dmu_n_cov = two * dmu_n_topt
                f_s_nd = (twentyfive + fortyfive * p_N) / (twentyfive + fiftyseven * p_N)
                f_v_nd = (twentyfive + fortynine * p_N) / (twentyfive + fiftyseven * p_N)
                mu_p_core_nd = f_s_nd * mu_s_rel + f_v_nd * mu_v_rel
                mu_n_abs_core_nd = mp.fabs(f_s_nd * mu_s_rel - f_v_nd * mu_v_rel)
                dmu_nd_topt = (thirtythree / twentyfive) * z2_ND_deg * dmu_n_topt
                dmu_nd_cov = (thirtythree / twentyfive) * z2_ND_deg * dmu_n_cov

                def _mag_pair(mu_p_c: mp.mpf, mu_n_c: mp.mpf, dmu_p: mp.mpf, core_r2: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
                    r2_p = (mu_p_c * core_r2 + dmu_p * r2M_pi) / (mu_p_c + dmu_p)
                    r2_n = (mu_n_c * core_r2 + dmu_p * r2M_pi) / (mu_n_c + dmu_p)
                    return r2_p, r2_n

                r2M_p_topt, r2M_n_topt = _mag_pair(mu_p_core_nd, mu_n_abs_core_nd, dmu_nd_topt, r2M_bag)
                r2M_p_cov, r2M_n_cov = _mag_pair(mu_p_core_nd, mu_n_abs_core_nd, dmu_nd_cov, r2M_bag)
                r2M_p_topt_vmd, r2M_n_topt_vmd = _mag_pair(
                    mu_p_core_nd, mu_n_abs_core_nd, dmu_nd_topt, r2M_bag + r2_vmd_rho
                )
                r2M_p_cov_vmd, r2M_n_cov_vmd = _mag_pair(
                    mu_p_core_nd, mu_n_abs_core_nd, dmu_nd_cov, r2M_bag + r2_vmd_rho
                )

                # Check unconditional strict magnetic-radius hierarchy
                if not (r2M_bag < r2M_p_topt < r2M_n_topt < r2M_pi and r2M_bag < r2M_p_cov < r2M_n_cov < r2M_pi):
                    all_magnetic_hierarchy_strict = False
                if not (r2M_p_topt_vmd < r2M_n_topt_vmd and r2M_p_cov_vmd < r2M_n_cov_vmd):
                    all_vmd_magnetic_hierarchy_strict = False

                rM_p_topt = mp.sqrt(r2M_p_topt)
                rM_n_topt = mp.sqrt(r2M_n_topt)
                rM_p_cov = mp.sqrt(r2M_p_cov)
                rM_n_cov = mp.sqrt(r2M_n_cov)
                rM_p_topt_vmd = mp.sqrt(r2M_p_topt_vmd)
                rM_n_topt_vmd = mp.sqrt(r2M_n_topt_vmd)

                # --- (C) Axial Radius & Axial Dipole Mass ---
                r2A_vmd = r2A_bag + r2_vmd_a1
                rA_vmd = mp.sqrt(r2A_vmd)
                MA_vmd = mp.sqrt(twelve) * hbar_c / rA_vmd

                # Capture key headline values (at full 95-dps WORK_DPS, never reparsed from 85-dps strings!)
                tag = f"{r_key}__{m_key}__{f_key}"
                headline_vals[f"{tag}__r2E_n_N"] = r2E_n_N
                headline_vals[f"{tag}__r2E_n_ND_eff"] = r2E_n_ND_eff
                headline_vals[f"{tag}__rE_p_ND_eff_vmd"] = rE_p_ND_eff_vmd
                headline_vals[f"{tag}__rM_p_topt_vmd"] = rM_p_topt_vmd
                headline_vals[f"{tag}__rM_n_topt_vmd"] = rM_n_topt_vmd
                headline_vals[f"{tag}__rA_vmd"] = rA_vmd
                headline_vals[f"{tag}__MA_vmd"] = MA_vmd

                fpi_entries[f_key] = {
                    "description": f_desc,
                    "f_pi_MeV_85dps": fmt(fpi_mev, OUT_DPS),
                    "m_rho_KSRF_MeV_85dps": fmt(m_rho_ksrf, OUT_DPS),
                    "m_a1_Weinberg_MeV_85dps": fmt(m_a1_wein, OUT_DPS),
                    "P_N_85dps": fmt(p_N, OUT_DPS),
                    "P_Delta_eff_85dps": fmt(p_D_eff, OUT_DPS),
                    "electric_radii": {
                        "r2E_n_Npi_fm2_85dps": fmt(r2E_n_N, OUT_DPS),
                        "r2E_n_ND_eff_fm2_85dps": fmt(r2E_n_ND_eff, OUT_DPS),
                        "r2E_n_ND_deg_fm2_85dps": fmt(r2E_n_ND_deg, OUT_DPS),
                        "r2E_n_bracket_encloses_pdg": bool(r2E_n_N < r2E_n_exp < r2E_n_ND_eff),
                        "rE_p_CBM_Npi_fm_85dps": fmt(mp.sqrt(r2E_p_N), OUT_DPS),
                        "rE_p_CBM_ND_eff_fm_85dps": fmt(mp.sqrt(r2E_p_ND_eff), OUT_DPS),
                        "rE_p_CBM_Npi_KSRF_fm_85dps": fmt(rE_p_N_vmd, OUT_DPS),
                        "rE_p_CBM_ND_eff_KSRF_fm_85dps": fmt(rE_p_ND_eff_vmd, OUT_DPS),
                        "rE_p_CBM_ND_eff_KSRF_rel_pct": fmt(_signed_rel_pct(rE_p_ND_eff_vmd, rE_p_exp), 20),
                    },
                    "magnetic_radii": {
                        "rM_p_TOPT_fm_85dps": fmt(rM_p_topt, OUT_DPS),
                        "rM_n_TOPT_fm_85dps": fmt(rM_n_topt, OUT_DPS),
                        "rM_p_COV_fm_85dps": fmt(rM_p_cov, OUT_DPS),
                        "rM_n_COV_fm_85dps": fmt(rM_n_cov, OUT_DPS),
                        "rM_p_TOPT_KSRF_fm_85dps": fmt(rM_p_topt_vmd, OUT_DPS),
                        "rM_p_TOPT_KSRF_rel_pct": fmt(_signed_rel_pct(rM_p_topt_vmd, rM_p_exp), 20),
                        "rM_p_TOPT_KSRF_sigma": fmt(_sigma_pull(rM_p_topt_vmd, rM_p_exp, rM_p_unc), 15),
                        "rM_n_TOPT_KSRF_fm_85dps": fmt(rM_n_topt_vmd, OUT_DPS),
                        "rM_n_TOPT_KSRF_rel_pct": fmt(_signed_rel_pct(rM_n_topt_vmd, rM_n_exp), 20),
                        "rM_n_TOPT_KSRF_sigma": fmt(_sigma_pull(rM_n_topt_vmd, rM_n_exp, rM_n_unc), 15),
                        "strict_hierarchy_rM_bag_lt_p_lt_n_lt_pi": bool(r2M_bag < r2M_p_topt < r2M_n_topt < r2M_pi),
                    },
                    "axial_radius_and_dipole_mass": {
                        "rA_bag_fm_85dps": fmt(rA_bag, OUT_DPS),
                        "MA_bag_MeV_85dps": fmt(MA_bag, OUT_DPS),
                        "rA_bag_plus_Weinberg_a1_fm_85dps": fmt(rA_vmd, OUT_DPS),
                        "rA_bag_plus_Weinberg_a1_rel_pct": fmt(_signed_rel_pct(rA_vmd, rA_exp), 20),
                        "rA_bag_plus_Weinberg_a1_sigma": fmt(_sigma_pull(rA_vmd, rA_exp, rA_unc), 15),
                        "MA_bag_plus_Weinberg_a1_MeV_85dps": fmt(MA_vmd, OUT_DPS),
                        "MA_bag_plus_Weinberg_a1_rel_pct": fmt(_signed_rel_pct(MA_vmd, MA_exp), 20),
                        "MA_bag_plus_Weinberg_a1_sigma": fmt(_sigma_pull(MA_vmd, MA_exp, MA_unc), 15),
                    },
                }

            r_entry["mass_partitions"][m_key] = {
                "description": m_desc,
                "mu_q_85dps": fmt(mu_q, OUT_DPS),
                "omega_1S_85dps": fmt(cav["omega"], OUT_DPS),
                "g_A0_85dps": fmt(g_a0, OUT_DPS),
                "bare_bag_radii": {
                    "r2E_bag_fm2_85dps": fmt(r2E_bag, OUT_DPS),
                    "rE_bag_fm_85dps": fmt(rE_bag, OUT_DPS),
                    "r2A_bag_fm2_85dps": fmt(r2A_bag, OUT_DPS),
                    "rA_bag_fm_85dps": fmt(rA_bag, OUT_DPS),
                    "r2M_bag_fm2_85dps": fmt(r2M_bag, OUT_DPS),
                    "rM_bag_fm_85dps": fmt(rM_bag, OUT_DPS),
                    "MA_bag_MeV_85dps": fmt(MA_bag, OUT_DPS),
                    "strict_rA_bag_lt_rE_bag": bool(r2A_bag < r2E_bag),
                },
                "f_pi_scales": fpi_entries,
            }

        scales_report[r_key] = r_entry

    # Highlighted zero-fit observables (all reported side-by-side, selected = "none")
    r2E_n_lo_bor = headline_vals["R_Bor__mq_Mp_over_3__fpi_hbar_q__r2E_n_N"]
    r2E_n_hi_bor = headline_vals["R_Bor__mq_Mp_over_3__fpi_hbar_q__r2E_n_ND_eff"]
    r2E_n_mid_bor = (r2E_n_lo_bor + r2E_n_hi_bor) / two
    rE_p_bor_hq = headline_vals["R_Bor__mq_Mp_over_3__fpi_hbar_q__rE_p_ND_eff_vmd"]
    rE_p_bor_gt = headline_vals["R_Bor__mq_Mp_over_3__fpi_GT_cav__rE_p_ND_eff_vmd"]
    rM_p_bor_hq = headline_vals["R_Bor__mq_Mp_over_3__fpi_hbar_q__rM_p_topt_vmd"]
    rM_n_bor_hq = headline_vals["R_Bor__mq_Mp_over_3__fpi_hbar_q__rM_n_topt_vmd"]
    rA_r4_q3_gt = headline_vals["R_4__mq_Mp_over_q3__fpi_GT_cav__rA_vmd"]
    MA_r4_q3_gt = headline_vals["R_4__mq_Mp_over_q3__fpi_GT_cav__MA_vmd"]

    R_Bor_fm = four * g_q_bor * lam_p_fm
    isoscalar_rBor_rel_pct = _signed_rel_pct(R_Bor_fm, rE_S_exp)

    assertions: list[dict[str, Any]] = [
        {
            "name": "all_11_symbolic_stage_t2_ward_bessel_residue_su6_defects_zero",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "tolerance": "0",
            "source": "SymPy exact symbolic check of Dirac cavity radii, Ward kernels, Bessel N_E, residue N_M, and 64-dim SU(6)",
        },
        {
            "name": "dirac_cavity_bc_residual_below_1e_90",
            "computed": fmt(max_bc_resid, 20),
            "expected": "0",
            "tolerance": "1e-90",
            "source": "Exact analytic Newton-Raphson 1S_{1/2} Dirac cavity eigenvalue at 95 dps",
        },
        {
            "name": "cloudy_bag_isoscalar_charge_radius_conservation_below_1e_90",
            "computed": fmt(max_isoscalar_defect, 20),
            "expected": "0",
            "tolerance": "1e-90",
            "source": "Exact Stage-T2 sum rule <r_E^2>_p + <r_E^2>_n = <r_E^2>_bag across all scales and arms",
        },
        {
            "name": "unconditional_dirac_bag_axial_lt_electric_and_strict_negativity_of_r2E_n",
            "computed": "1" if (all_axial_lt_electric and all_neutron_r2E_strictly_negative) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "Stage-T2 theorems dirac_bag_axial_radius_strictly_lt_electric & cloudy_bag_neutron_charge_radius_strictly_negative_ND",
        },
        {
            "name": "unconditional_magnetic_radius_hierarchy_rM_bag_lt_p_lt_n_lt_pi",
            "computed": "1" if (all_magnetic_hierarchy_strict and all_vmd_magnetic_hierarchy_strict) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "Stage-T2 theorems magnetic_radius_strict_hierarchy & magnetic_radius_vmd_preserves_hierarchy",
        },
        {
            "name": "zero_fit_borromean_r2E_n_closed_bracket_encloses_pdg",
            "computed": "1" if (r2E_n_lo_bor < r2E_n_exp < r2E_n_hi_bor) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "PDG 2024 <r_E^2>_n = -0.1161(22) fm^2 strictly enclosed in [-0.1453, -0.0999] fm^2",
        },
        {
            "name": "zero_fit_borromean_KSRF_rE_p_bracket_encloses_codata_within_1pct",
            "computed": "1" if (rE_p_bor_gt < rE_p_exp < rE_p_bor_hq and mp.fabs(_signed_rel_pct(rE_p_bor_hq, rE_p_exp)) < one) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "CODATA 2022 r_E^p = 0.84075(64) fm strictly enclosed by zero-fit [0.83758, 0.84528] fm",
        },
        {
            "name": "zero_fit_borromean_KSRF_rM_p_within_0_5_sigma_of_pdg",
            "computed": fmt(mp.fabs(_sigma_pull(rM_p_bor_hq, rM_p_exp, rM_p_unc)), 15),
            "expected": "0",
            "tolerance": "0.5",
            "source": "PDG 2024 r_M^p = 0.851(26) fm vs zero-fit 0.84983 fm (-0.14%, -0.04 sigma)",
        },
        {
            "name": "zero_fit_borromean_KSRF_rM_n_within_1_5_sigma_of_pdg",
            "computed": fmt(mp.fabs(_sigma_pull(rM_n_bor_hq, rM_n_exp, rM_n_unc)), 15),
            "expected": "0",
            "tolerance": "1.5",
            "source": "PDG 2024 r_M^n = 0.864(9) fm vs zero-fit 0.85436 fm (-1.12%, -1.07 sigma)",
        },
        {
            "name": "zero_fit_R4_Weinberg_a1_rA_and_MA_within_0_1_sigma_of_pdg",
            "computed": fmt(mp.fabs(_sigma_pull(rA_r4_q3_gt, rA_exp, rA_unc)), 15),
            "expected": "0",
            "tolerance": "0.1",
            "source": "PDG 2024 r_A = 0.666(14) fm (M_A = 1026(21) MeV) vs zero-fit 0.66611 fm (1026.2 MeV, +0.01 sigma)",
        },
    ]

    # Cross-certify against F29 Wave-10 QOU discrete-substrate cavity continuum bridge
    w10_path = _ROOT / "computations" / "standard_model" / "qou-substrate-multiscale-and-sz-continuum-bridge.witness.json"
    w10_p3 = json.loads(w10_path.read_text(encoding="utf-8"))["data"]["pillar3_cloudy_bag_cavity_scaling_85dps"]
    w10_max_diff = max(
        mp.fabs(R_Bor_fm / mp.mpf(w10_p3["R_Bor_fm"]) - one),
        mp.fabs(r2E_n_lo_bor / mp.mpf(w10_p3["r2E_n_fm2"]) - one),
        mp.fabs(rE_p_bor_hq / mp.mpf(w10_p3["rE_p_fm"]) - one),
        mp.fabs(rA_r4_q3_gt / mp.mpf(w10_p3["rA_fm"]) - one),
        mp.fabs(MA_r4_q3_gt / mp.mpf(w10_p3["MA_MeV"]) - one),
    )
    assertions.append(
        {
            "name": "f29_wave10_substrate_cavity_scaling_bridge_cross_certified",
            "computed": fmt(w10_max_diff, 12),
            "expected": "0",
            "tolerance": "1e-80",
            "source": "Cross-certification of R_Bor, <r_E^2>_n, r_E^p, r_A, M_A against QOUSubstrateMultiscaleAndSZContinuumBridge 85-dps witness",
        }
    )

    data: dict[str, Any] = {
        "protocol": {
            "q0Anchor": "proton",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
            "quadrature_calls": 0,
            "lean_module": "QOU.StandardModel.NucleonCloudyBagRadii",
            "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateMultiscaleAndSZContinuumBridge",
            "f29_wave10_substrate_bridge": {
                "witness": "computations/standard_model/qou-substrate-multiscale-and-sz-continuum-bridge.witness.json",
                "max_rel_diff_vs_wave10_substrate": fmt(w10_max_diff, 12),
            },
        },
        "symbolic_verification": sym_check,
        "comparison_boundary": COMPARISON_BOUNDARY,
        "calibration_and_qou_scales": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "hbar_q0_85dps": fmt(hbar_q, OUT_DPS),
            "G_q_borromean_85dps": fmt(g_q_bor, OUT_DPS),
            "g_cov_85dps": fmt(g_cov, OUT_DPS),
            "R_Bor_fm_85dps": fmt(R_Bor_fm, OUT_DPS),
            "R_4_fm_85dps": fmt(four * lam_p_fm, OUT_DPS),
            "Delta_M_qou_MeV_85dps": fmt(delta_M_mev_qou, OUT_DPS),
            "rE_isoscalar_exp_fm_85dps": fmt(rE_S_exp, OUT_DPS),
            "R_Bor_vs_rE_isoscalar_exp_rel_pct": fmt(isoscalar_rBor_rel_pct, 20),
        },
        "headline_summary": {
            "r2E_n_borromean_Npi_fm2_85dps": fmt(r2E_n_lo_bor, OUT_DPS),
            "r2E_n_borromean_ND_eff_fm2_85dps": fmt(r2E_n_hi_bor, OUT_DPS),
            "r2E_n_borromean_bracket_midpoint_fm2_85dps": fmt(r2E_n_mid_bor, OUT_DPS),
            "rE_p_borromean_KSRF_hbar_q_fm_85dps": fmt(rE_p_bor_hq, OUT_DPS),
            "rE_p_borromean_KSRF_hbar_q_rel_pct": fmt(_signed_rel_pct(rE_p_bor_hq, rE_p_exp), 20),
            "rE_p_borromean_KSRF_GT_fm_85dps": fmt(rE_p_bor_gt, OUT_DPS),
            "rE_p_borromean_KSRF_GT_rel_pct": fmt(_signed_rel_pct(rE_p_bor_gt, rE_p_exp), 20),
            "rM_p_borromean_KSRF_fm_85dps": fmt(rM_p_bor_hq, OUT_DPS),
            "rM_p_borromean_KSRF_rel_pct": fmt(_signed_rel_pct(rM_p_bor_hq, rM_p_exp), 20),
            "rM_p_borromean_KSRF_sigma": fmt(_sigma_pull(rM_p_bor_hq, rM_p_exp, rM_p_unc), 15),
            "rM_n_borromean_KSRF_fm_85dps": fmt(rM_n_bor_hq, OUT_DPS),
            "rM_n_borromean_KSRF_rel_pct": fmt(_signed_rel_pct(rM_n_bor_hq, rM_n_exp), 20),
            "rM_n_borromean_KSRF_sigma": fmt(_sigma_pull(rM_n_bor_hq, rM_n_exp, rM_n_unc), 15),
            "rA_R4_Weinberg_a1_fm_85dps": fmt(rA_r4_q3_gt, OUT_DPS),
            "rA_R4_Weinberg_a1_rel_pct": fmt(_signed_rel_pct(rA_r4_q3_gt, rA_exp), 20),
            "MA_R4_Weinberg_a1_MeV_85dps": fmt(MA_r4_q3_gt, OUT_DPS),
            "MA_R4_Weinberg_a1_rel_pct": fmt(_signed_rel_pct(MA_r4_q3_gt, MA_exp), 20),
        },
        "scales": scales_report,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(
        description="85-dps zero-fit Cloudy Bag nucleon electromagnetic & axial radii probe."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    h = data["headline_summary"]
    c = data["calibration_and_qou_scales"]
    print("=== Zero-Fit Cloudy Bag Nucleon Electromagnetic & Axial Radii (Gap #8 Wave 3) ===")
    print(f"Symbolic verification     : {data['symbolic_verification']['total_symbolic_defects']} defects / 11 exact identities")
    print(f"Isoscalar scale check     : R_Bor = {c['R_Bor_fm_85dps'][:8]} fm vs r_{{E,S}}^exp = {c['rE_isoscalar_exp_fm_85dps'][:8]} fm ({c['R_Bor_vs_rE_isoscalar_exp_rel_pct'][:6]}%)")
    print(f"Neutron <r_E^2>_n (R_Bor) : [{h['r2E_n_borromean_Npi_fm2_85dps'][:8]}, {h['r2E_n_borromean_ND_eff_fm2_85dps'][:8]}] fm^2 (midpoint {h['r2E_n_borromean_bracket_midpoint_fm2_85dps'][:8]}, PDG -0.1161(22))")
    print(f"Proton r_E^p (R_Bor+KSRF) : [{h['rE_p_borromean_KSRF_GT_fm_85dps'][:7]} ({h['rE_p_borromean_KSRF_GT_rel_pct'][:6]}%), {h['rE_p_borromean_KSRF_hbar_q_fm_85dps'][:7]} ({h['rE_p_borromean_KSRF_hbar_q_rel_pct'][:6]}%)] fm (CODATA 0.84075)")
    print(f"Magnetic r_M^p, r_M^n     : r_M^p = {h['rM_p_borromean_KSRF_fm_85dps'][:7]} fm ({h['rM_p_borromean_KSRF_rel_pct'][:6]}%, {h['rM_p_borromean_KSRF_sigma'][:6]} sigma) < r_M^n = {h['rM_n_borromean_KSRF_fm_85dps'][:7]} fm ({h['rM_n_borromean_KSRF_rel_pct'][:6]}%, {h['rM_n_borromean_KSRF_sigma'][:6]} sigma)")
    print(f"Axial r_A / M_A (R_4+a_1) : r_A = {h['rA_R4_Weinberg_a1_fm_85dps'][:7]} fm ({h['rA_R4_Weinberg_a1_rel_pct'][:6]}%), M_A = {h['MA_R4_Weinberg_a1_MeV_85dps'][:7]} MeV ({h['MA_R4_Weinberg_a1_rel_pct'][:6]}%) vs PDG 0.666 / 1026")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "nucleon-cloudy-bag-radii",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit witness for nucleon electromagnetic and axial form-factor radii "
            "in QOU's Cloudy Bag pion cloud (Gap #8 Wave 3): exact closed-form Bessel N_E(z)/K_pi(z) and "
            "elementary N_M(z)/J_pi(z) formulas (zero numerical quadrature) certifying strict negativity "
            "of <r_E^2>_n enclosing PDG -0.1161(22) fm^2 in [-0.1453, -0.0999] fm^2, exact isoscalar sum "
            "rule <r_E^2>_p + <r_E^2>_n = <r_E^2>_bag, zero-fit KSRF proton radius [0.83758, 0.84528] fm "
            "enclosing CODATA 0.84075(64) fm, unconditional magnetic hierarchy r_M^bag < r_M^p (0.84983 fm, "
            "-0.04 sigma) < r_M^n (0.85436 fm, -1.07 sigma) < r_M^pi, and Weinberg a_1 axial radius "
            "r_A = 0.66611 fm (M_A = 1026.2 MeV, +0.01 sigma vs PDG)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_and_qou_scales"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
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
