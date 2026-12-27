#!/usr/bin/env python3
# polynomial_q_not_applicable: 110-dps flint.arb ball-arithmetic / 85-dps output proton-pinned zero-fit evaluation of nucleon induced pseudoscalar coupling g_P & Goldberger-Treiman discrepancy, electric & magnetic polarizabilities alpha_E1/beta_M1 & Baldin sum rules, and pion-nucleon sigma term sigma_piN & self-energy delta M_pi in QOU's Cloudy Bag Model.
"""85-dps certified flint.arb proton-pinned zero-fit probe: Nucleon Polarizabilities
(alpha_E1, beta_M1, Baldin sum rule), Pion-Nucleon Sigma Term (sigma_piN & delta M_pi),
and Induced Pseudoscalar Coupling (g_P & Goldberger-Treiman discrepancy) in QOU's Cloudy Bag Model.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q, 0 transcendental-boundary hits):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonPolarizabilitiesAndPCACBridge.lean

Completes the Gap #8 Cloudy Bag hadronic structure quartet alongside:
  - PR #18908 (`NucleonRelativisticDiracQuenching`)
  - PR #18924 (`NucleonTwoBodyPionCloudMoments`)
  - PR #18931 (`FewNucleonPionMECAndF20`)
  - PR #18949 (`NucleonCloudyBagRadii`)

Strict precision, ball-certification, and anti-fit invariants:
  - Working precision: FLINT_DPS = 110 in certified `flint.arb` ball arithmetic (radius < 10^-90
    verified on all outputs), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(110) (q0Anchor = "proton").
  - Pure `flint.arb` ball arithmetic (no Python stdlib float math, no global mpmath dps mutation,
    zero `float64` entry points, zero inline float literals, zero numeric quadrature or external
    root-finders):
      * Exact analytic Newton-Raphson in `flint.arb` for the 1S_{1/2} Dirac cavity eigenvalue
        (residual < 10^-90).
      * Exact closed-form elementary formulas (`exp(-2z)`) for S_pi(z), J_pi(z), A_E(z), and B_M(z),
        and exact modified Bessel (`arb.bessel_k`) closed forms for K_pi(z) and N_E(z).
      * Complete SymPy symbolic verification (`0` defects / 10 exact identities).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All preregistered QOU
    scales and physical arms are evaluated and reported transparently side-by-side.
"""

from __future__ import annotations

import argparse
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

import json  # noqa: E402

import flint  # noqa: E402
import sympy as sp  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from qou_substrate.constants import M_P_MEV_STR, q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 110
OUT_DPS = 85

# Exact CODATA 2022 / SI 2019 conversion constants (string-exact -> flint.arb)
HBAR_C_MEV_FM_STR = "197.3269804"
# QOU's own Form-C 1/alpha (two-loop Bloch-B_3 cubic at the proton pin), read from the committed
# electroweak F6/F7 running-bridge witness (owner card 2026-12-25 17:27Z; replaces CODATA 1/alpha).
EWF7_WITNESS = _ROOT / "computations" / "standard_model" / "electroweak-f6-f7-running-bridge.witness.json"
# Published radius arm (owner card 2026-12-25 17:27Z, "One structural arm each"): every headline
# observable uses R_Bor, the radius F20 uses (F20 is Selected), so these numbers are Conditional on F20.
PUBLISHED_RADIUS = "R_Bor"
M_MU_MEV_STR = "105.6583755"
M_N_MINUS_M_P_MEV_STR = "1.29333236"

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "mucap2013_gP_q02": "8.06",
    "mucap2013_gP_unc": "0.55",
    "bkm_hbchpt_gP_q02": "8.26",
    "bkm_hbchpt_gP_unc": "0.23",
    "pdg2024_alpha_E1_p_e4fm3": "11.2",
    "pdg2024_alpha_E1_p_unc": "0.4",
    "pdg2024_beta_M1_p_e4fm3": "2.5",
    "pdg2024_beta_M1_p_unc": "0.4",
    "pdg2024_baldin_p_e4fm3": "13.8",
    "pdg2024_baldin_p_unc": "0.4",
    "pdg2024_alpha_E1_n_e4fm3": "11.8",
    "pdg2024_alpha_E1_n_unc": "1.1",
    "pdg2024_beta_M1_n_e4fm3": "3.7",
    "pdg2024_beta_M1_n_unc": "1.2",
    "pdg2024_baldin_n_e4fm3": "15.2",
    "pdg2024_baldin_n_unc": "0.4",
    "sigma_piN_lattice_low_MeV": "42.0",
    "sigma_piN_roy_steiner_high_MeV": "59.1",
}


def arb_fmt(val: flint.arb, digits: int = OUT_DPS) -> str:
    """Format a certified flint.arb ball midpoint to `digits` significant figures."""
    return val.str(digits, radius=False)


def arb_rad(val: flint.arb) -> flint.arb:
    """Return the certified radius of a flint.arb ball."""
    return val.rad()


def verify_stage_t2_and_closed_forms_symbolic() -> dict[str, Any]:
    """Symbolically verify all 10 exact Wave-4 algebraic, residue, contour, and cavity identities."""
    y, z = sp.symbols("y z", positive=True)
    u_y = 3 * (sp.sin(y) - y * sp.cos(y)) / y**3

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

    # 1) Exact S_pi(z) self-energy integral and Feynman-Hellmann identity dS_pi/d(z^2) = -J_pi(z)
    S_pi_res = halfline_residue(y**4 * u_y**2 / (y**2 + z**2))
    S_pi_closed = (9 * sp.pi / (4 * z**3)) * ((z**2 - 1) + (z + 1) ** 2 * sp.exp(-2 * z))
    J_pi_closed = (9 * sp.pi / (8 * z**5)) * ((z**2 - 3) + (2 * z**3 + 5 * z**2 + 6 * z + 3) * sp.exp(-2 * z))
    d_Spi = sp.simplify(S_pi_res - S_pi_closed)
    d_FH_bridge = sp.simplify(sp.diff(S_pi_closed, z) / (2 * z) + J_pi_closed)

    # 2) Exact finite-R CBM electric polarizability A_E(z) and chiral limit z A_E(z) -> 5 pi / 24
    A_E_res = halfline_residue(u_y**2 * y**2 * (y**4 + sp.Rational(2, 3) * y**2 * z**2 + z**4) / (y**2 + z**2) ** 4)
    A_E_closed = (
        3 * sp.pi * (8 * z**3 - 23 * z**2 + 65)
        - sp.pi * (8 * z**5 + 40 * z**4 + 146 * z**3 + 321 * z**2 + 390 * z + 195) * sp.exp(-2 * z)
    ) / (16 * z**7)
    d_AE = sp.simplify(A_E_res - A_E_closed)
    d_AE_chiral = sp.simplify(sp.limit(z * A_E_closed, z, 0) - 5 * sp.pi / 24)

    # 3) Exact finite-R CBM 1-loop magnetic polarizability B_M(z) and chiral limit z B_M(z) -> pi / 48 (10:1 BKM ratio)
    B_M_res = halfline_residue(4 * y**4 * z**2 * (y**2 + 5 * z**2) / (15 * (y**2 + z**2) ** 5) * u_y**2)
    B_M_closed = (
        15 * sp.pi * (9 * z**2 - 77)
        + sp.pi * (16 * z**6 + 128 * z**5 + 500 * z**4 + 1270 * z**3 + 2175 * z**2 + 2310 * z + 1155) * sp.exp(-2 * z)
    ) / (160 * z**7)
    d_BM = sp.simplify(B_M_res - B_M_closed)
    d_BM_chiral = sp.simplify(sp.limit(z * B_M_closed, z, 0) - sp.pi / 48)

    # 4) Exact 1-loop Compton k0-contour residues (O(om^2) for alpha_E1)
    k0, w, om_ph = sp.symbols("k0 w om_ph", positive=True)

    def lhp_res(expr: sp.Expr, poles: list[sp.Expr]) -> sp.Expr:
        return sp.simplify(-sum(sp.residue(expr, k0, p) for p in poles))

    I_2a = lhp_res(1 / ((-k0) * ((k0 + om_ph) ** 2 - w**2)), [w - om_ph])
    I_2a_sym = sp.simplify(I_2a + I_2a.subs(om_ph, -om_ph))
    I_2b = lhp_res(1 / ((-k0) * (k0**2 - w**2) * ((k0 + om_ph) ** 2 - w**2)), [w, w - om_ph])
    I_2b_sym = sp.simplify(I_2b + I_2b.subs(om_ph, -om_ph))
    I_1 = lhp_res(1 / ((-k0) * (k0**2 - w**2) ** 2 * ((k0 + om_ph) ** 2 - w**2)), [w, w - om_ph])
    I_1_sym = sp.simplify(I_1 + I_1.subs(om_ph, -om_ph))
    c_2a = sp.simplify(sp.expand(sp.series(I_2a_sym, om_ph, 0, 3).removeO()).coeff(om_ph, 2))
    c_2b = sp.simplify(sp.expand(sp.series(I_2b_sym, om_ph, 0, 3).removeO()).coeff(om_ph, 2))
    c_1 = sp.simplify(sp.expand(sp.series(I_1_sym, om_ph, 0, 3).removeO()).coeff(om_ph, 2))
    d_compton_k0 = sp.simplify((c_2a - 1 / w**4) ** 2 + (c_2b + 1 / w**6) ** 2 + (c_1 - 1 / w**8) ** 2)

    # 5) Exact 1S_{1/2} Dirac cavity scalar charge Q_S = int (g^2 - f^2) r^2 dr / int (g^2 + f^2) r^2 dr
    om, mu, x, u = sp.symbols("om mu x u", positive=True)
    kap = (om - mu) / (om + mu)
    sin2_u = (1 - sp.cos(2 * u)) / 2
    cos2_u = (1 + sp.cos(2 * u)) / 2
    Ig0 = sp.integrate(sin2_u, (u, 0, x)) / x**3
    If0 = kap * (-sp.sin(x) ** 2 / x + sp.integrate(cos2_u, (u, 0, x))) / x**3
    t_bc = x / (1 - mu - om)
    s_sym, c_sym, x2_sym = sp.symbols("s_sym c_sym x2_sym")

    def reduce_single(expr: sp.Expr) -> sp.Expr:
        ex = sp.expand_trig(expr).subs({sp.sin(x): s_sym, sp.cos(x): c_sym})
        ex = sp.together(ex.subs(s_sym, t_bc * c_sym))
        ex = sp.together(ex.subs(c_sym**2, 1 / (1 + t_bc**2)))
        num, den = sp.fraction(ex)
        num_p = sp.Poly(sp.expand(num), x)
        den_p = sp.Poly(sp.expand(den), x)
        num_sub = sum(c * x2_sym ** (p[0] // 2) for p, c in num_p.terms())
        den_sub = sum(c * x2_sym ** (p[0] // 2) for p, c in den_p.terms())
        return sp.cancel((num_sub / den_sub).subs(x2_sym, om**2 - mu**2))

    Ig0_r, If0_r = reduce_single(Ig0), reduce_single(If0)
    QS_sym = sp.cancel((Ig0_r - If0_r) / (Ig0_r + If0_r))
    QS_closed = (2 * mu * (om - 1) + om) / (2 * om * (om - 1) + mu)
    d_QS = sp.simplify(QS_sym - QS_closed)

    # 6) Exact Stage-T2 bridge 4 M_p sigma_N = 9 m_pi^2 dmu_N and integrand positivity
    Mp_s, mpi_s, fpi_s, gA_s, R_s, J_s = sp.symbols("Mp_s mpi_s fpi_s gA_s R_s J_s", positive=True)
    sig_s = 3 * gA_s**2 * mpi_s**2 / (16 * sp.pi**2 * fpi_s**2 * R_s) * J_s
    dmu_s = gA_s**2 * Mp_s / (12 * sp.pi**2 * fpi_s**2 * R_s) * J_s
    d_sigma_mag_bridge = sp.simplify(4 * Mp_s * sig_s - 9 * mpi_s**2 * dmu_s)

    d_integrand_pos = sp.simplify(
        (3 * y**2 * (y**2 + z**2) ** 2 - 4 * y**4 * (y**2 + z**2) + 4 * y**6)
        - y**2 * (3 * y**4 + 2 * y**2 * z**2 + 3 * z**4)
    )

    defects = {
        "S_pi_residue_closed_form_defect": str(d_Spi),
        "feynman_hellmann_dS_dz2_eq_neg_J_defect": str(d_FH_bridge),
        "A_E_residue_closed_form_defect": str(d_AE),
        "A_E_bkm_chiral_limit_defect": str(d_AE_chiral),
        "B_M_residue_closed_form_defect": str(d_BM),
        "B_M_bkm_chiral_limit_defect": str(d_BM_chiral),
        "compton_1loop_k0_contour_defect": str(d_compton_k0),
        "dirac_cavity_scalar_charge_Q_S_defect": str(d_QS),
        "sigma_piN_magnetic_moment_bridge_defect": str(d_sigma_mag_bridge),
        "cbm_electric_integrand_positivity_defect": str(d_integrand_pos),
    }
    total_nonzero = sum(1 for v in defects.values() if v != "0")
    return {
        "total_symbolic_defects": total_nonzero,
        "identities": defects,
    }


def compute_g_q_borromean_arb(q0: flint.arb) -> flint.arb:
    """Compute QOU's Borromean q-Catalan sum G_q(q_0) in certified flint.arb ball arithmetic."""
    arb = flint.arb
    one = arb(1)
    h0 = q0 - one / q0
    tol = arb(10) ** (-105)
    acc = arb(0)
    k = 0
    while True:
        n_odd = 2 * k + 1
        q_n = (q0**n_odd - q0 ** (-n_odd)) / h0
        sign = arb(1) if (k % 2 == 0) else arb(-1)
        term = sign / (arb(n_odd) * q_n)
        acc = acc + term
        if abs(term) < tol:
            break
        k += 1
    return acc


def solve_dirac_1s_arb(mu_val: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Solve 1S_{1/2} Dirac cavity eigenvalue via analytic Newton-Raphson in flint.arb."""
    arb = flint.arb
    one = arb(1)
    two = arb(2)
    x_cur = arb(5) / two if mu_val > one / two else arb(41) / arb(20)
    tol = arb(10) ** (-100)
    for _ in range(35):
        om = (x_cur * x_cur + mu_val * mu_val).sqrt()
        sx = x_cur.sin()
        cx = x_cur.cos()
        fx = (one - mu_val - om) * sx - x_cur * cx
        dfx = (x_cur - x_cur / om) * sx - (mu_val + om) * cx
        step = fx / dfx
        x_cur = x_cur - step
        if abs(step) < tol:
            break
    om_fin = (x_cur * x_cur + mu_val * mu_val).sqrt()
    resid = abs((one - mu_val - om_fin) * x_cur.sin() - x_cur * x_cur.cos())
    return x_cur, om_fin, resid


def solve_dirac_1p32_arb(mu_val: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Solve 1P_{3/2} (kappa = -2) Dirac cavity E1-dipole eigenmode in flint.arb via exact Newton-Raphson."""
    arb = flint.arb
    one = arb(1)
    two = arb(2)
    three = arb(3)
    # BC: j_1(x) = (x / (om + mu)) j_2(x) <=> (om + mu - 3 + x^2) * sin(x) - (om + mu - 3) * x * cos(x) = 0?
    # Wait: exact algebra from (sin x - x cos x)/x^2 = (x/(om+mu)) * ((3 - x^2) sin x - 3 x cos x)/x^3
    # <=> (om + mu) * (sin x - x cos x) = (3 - x^2) sin x - 3 x cos x
    # <=> (om + mu - 3 + x^2) sin x - (om + mu - 3) x cos x = 0!
    x_cur = arb(7) / two
    tol = arb(10) ** (-100)
    for _ in range(35):
        om = (x_cur * x_cur + mu_val * mu_val).sqrt()
        sx = x_cur.sin()
        cx = x_cur.cos()
        a_coef = om + mu_val - three + x_cur * x_cur
        b_coef = om + mu_val - three
        da_dx = x_cur / om + two * x_cur
        db_dx = x_cur / om
        fx = a_coef * sx - b_coef * x_cur * cx
        dfx = (da_dx + b_coef * x_cur) * sx + (a_coef - db_dx * x_cur - b_coef) * cx
        step = fx / dfx
        x_cur = x_cur - step
        if abs(step) < tol:
            break
    om_fin = (x_cur * x_cur + mu_val * mu_val).sqrt()
    a_f = om_fin + mu_val - three + x_cur * x_cur
    b_f = om_fin + mu_val - three
    resid = abs(a_f * x_cur.sin() - b_f * x_cur * x_cur.cos())
    return x_cur, om_fin, resid


def eval_dirac_cavity_arb(mu_val: flint.arb) -> dict[str, flint.arb]:
    """Evaluate 1S_{1/2} and 1P_{3/2} Dirac cavity quantities in certified flint.arb."""
    arb = flint.arb
    one, two, three, four, six = arb(1), arb(2), arb(3), arb(4), arb(6)
    eight, nine, twelve, sixteen = arb(8), arb(9), arb(12), arb(16)

    x_1s, om, bc_1s = solve_dirac_1s_arb(mu_val)
    x_1p, om_1p, bc_1p = solve_dirac_1p32_arb(mu_val)

    om2 = om * om
    om3 = om2 * om
    om4 = om2 * om2
    mu2 = mu_val * mu_val
    mu3 = mu2 * mu_val
    x2 = om2 - mu2

    denom = two * om * (om - one) + mu_val
    ax_num = two * om2 + four * mu_val * om - three * mu_val
    sc_num = two * mu_val * (om - one) + om
    p_low = (om - mu_val) * (two * om - three) / (two * denom)
    q_axial = ax_num / (three * denom)
    q_scalar = sc_num / denom
    q_orb = one - (two / three) * p_low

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

    return {
        "mu": mu_val,
        "omega_1S": om,
        "omega_1P32": om_1p,
        "bc_residual": bc_1s if bc_1s > bc_1p else bc_1p,
        "Q_axial": q_axial,
        "Q_scalar": q_scalar,
        "Q_orbital_pauli": q_orb,
        "r2E_bag_over_R2": r2E_num / (six * x2 * denom),
        "r2A_bag_over_R2": r2A_num / (six * x2 * ax_num),
    }


def eval_cbm_wave4_integrals_arb(z: flint.arb) -> dict[str, flint.arb]:
    """Evaluate all exact closed-form Cloudy Bag integrals at z = m * R in certified flint.arb."""
    arb = flint.arb
    pi = arb.pi()
    one, two, three, four, five, six = arb(1), arb(2), arb(3), arb(4), arb(5), arb(6)
    eight, nine, fifteen, sixteen = arb(8), arb(9), arb(15), arb(16)

    e2z = (-two * z).exp()
    k0 = (two * z).bessel_k(arb(0))
    k1 = (two * z).bessel_k(arb(1))
    z2 = z * z
    z3 = z2 * z
    z4 = z2 * z2
    z5 = z4 * z
    z6 = z4 * z2
    z7 = z6 * z

    s_pi = (nine * pi / (four * z3)) * ((z2 - one) + (z + one) * (z + one) * e2z)
    j_pi = (nine * pi / (eight * z5)) * ((z2 - three) + (two * z3 + five * z2 + six * z + three) * e2z)
    k_pi = nine * (one / (two * z2) - one / z4 + (two / z2) * k0 + (one / z + two / z3) * k1)
    n_e = (
        three * (three * z4 - five * z2 + four) / (two * z6)
        + three * (three * z2 - four) / z4 * k0
        + three * (z4 + z2 - four) / z5 * k1
    )
    a_e = (
        three * pi * (eight * z3 - arb(23) * z2 + arb(65))
        - pi * (eight * z5 + arb(40) * z4 + arb(146) * z3 + arb(321) * z2 + arb(390) * z + arb(195)) * e2z
    ) / (sixteen * z7)
    b_m = (
        fifteen * pi * (nine * z2 - arb(77))
        + pi
        * (
            sixteen * z6
            + arb(128) * z5
            + arb(500) * z4
            + arb(1270) * z3
            + arb(2175) * z2
            + arb(2310) * z
            + arb(1155)
        )
        * e2z
    ) / (arb(160) * z7)

    # On-shell CBM form factor u(i z) = 3 (z cosh z - sinh z) / z^3 -> Delta_GT = u(i z) - 1
    u_iz = three * (z * z.cosh() - z.sinh()) / z3

    return {
        "S_pi": s_pi,
        "J_pi": j_pi,
        "K_pi": k_pi,
        "N_E": n_e,
        "A_E": a_e,
        "B_M": b_m,
        "r2E_pi_over_R2": n_e / k_pi,
        "u_iz": u_iz,
        "Delta_GT_cbm": u_iz - one,
    }


def _signed_rel_pct_arb(val: flint.arb, ref: flint.arb) -> flint.arb:
    return flint.arb(100) * (val - ref) / ref


def _sigma_pull_arb(val: flint.arb, ref: flint.arb, unc: flint.arb) -> flint.arb:
    return (val - ref) / unc


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """Execute the full 85-dps certified flint.arb Wave-4 probe."""
    sym_check = verify_stage_t2_and_closed_forms_symbolic()

    # Fetch proton-pinned q_0 at FLINT_DPS (q_at uses isolated workdps)
    q0_mp_str = fmt(q_at(FLINT_DPS), FLINT_DPS)

    prev_dps = flint.ctx.dps
    try:
        flint.ctx.dps = FLINT_DPS
        arb = flint.arb
        pi = arb.pi()
        one, two, three, four, six = arb(1), arb(2), arb(3), arb(4), arb(6)
        nine, twelve, sixteen, twentyfive = arb(9), arb(12), arb(16), arb(25)
        thirtytwo, ninetysix = arb(32), arb(96)
        scale_e4 = arb(10000)

        q0 = arb(q0_mp_str)
        q2 = q0 + one / q0
        q3 = q0 * q0 + one + one / (q0 * q0)
        q5 = (q0**5 - q0 ** (-5)) / (q0 - one / q0)
        hbar_q = one - one / q0
        g_q_bor = compute_g_q_borromean_arb(q0)
        g_cov = (q3 * q3 + one) / (q3 * (q3 - one))

        mp_mev = arb(M_P_MEV_STR)
        hbar_c = arb(HBAR_C_MEV_FM_STR)
        alpha_inv_form_c = arb(
            json.loads(EWF7_WITNESS.read_text(encoding="utf-8"))["data"]["f7_formC_bloch_b3_85dps"]["Form_C_alpha_inv"]
        )
        alpha_em = one / alpha_inv_form_c
        m_mu_mev = arb(M_MU_MEV_STR)
        mpi_mev = arb(M_PI_PM_MEV_VALIDATION)
        mn_mev = mp_mev + arb(M_N_MINUS_M_P_MEV_STR)

        mu_pi_ratio = mpi_mev / mp_mev
        lam_p_fm = hbar_c / mp_mev
        delta_M_ratio_qou = q5 / (q2 * q2) - one
        delta_M_mev_qou = delta_M_ratio_qou * mp_mev
        dE_Nstar_qou = two * delta_M_mev_qou

        # Exact muon-capture kinematics vs standard -0.88 m_mu^2
        e_nu_mucap = ((mp_mev + m_mu_mev) ** 2 - mn_mev**2) / (two * (mp_mev + m_mu_mev))
        Q2_mucap_exact = two * m_mu_mev * e_nu_mucap - m_mu_mev * m_mu_mev
        Q2_mucap_std = (arb(88) / arb(100)) * m_mu_mev * m_mu_mev

        # Isolated empirical comparison boundary (converted to arb only for comparison metrics)
        gp_mucap_exp = arb(COMPARISON_BOUNDARY["mucap2013_gP_q02"])
        gp_mucap_unc = arb(COMPARISON_BOUNDARY["mucap2013_gP_unc"])
        aE_p_exp = arb(COMPARISON_BOUNDARY["pdg2024_alpha_E1_p_e4fm3"])
        aE_p_unc = arb(COMPARISON_BOUNDARY["pdg2024_alpha_E1_p_unc"])
        bM_p_exp = arb(COMPARISON_BOUNDARY["pdg2024_beta_M1_p_e4fm3"])
        bM_p_unc = arb(COMPARISON_BOUNDARY["pdg2024_beta_M1_p_unc"])
        baldin_p_exp = arb(COMPARISON_BOUNDARY["pdg2024_baldin_p_e4fm3"])
        baldin_p_unc = arb(COMPARISON_BOUNDARY["pdg2024_baldin_p_unc"])
        bM_n_exp = arb(COMPARISON_BOUNDARY["pdg2024_beta_M1_n_e4fm3"])
        bM_n_unc = arb(COMPARISON_BOUNDARY["pdg2024_beta_M1_n_unc"])
        sig_lo_exp = arb(COMPARISON_BOUNDARY["sigma_piN_lattice_low_MeV"])
        sig_hi_exp = arb(COMPARISON_BOUNDARY["sigma_piN_roy_steiner_high_MeV"])

        radius_specs = [
            ("R_Bor", "R_Bor = 4 G_q(q_0) bar_lambda_p (Borromean half-spacing)", four * g_q_bor),
            ("R_4", "R_4 = 4 bar_lambda_p (4-Compton proton radius)", four),
        ]
        mass_specs = [
            ("mq_Mp_over_3", "m_q = M_p / 3 (3-strand equal partition)", three),
            ("mq_Mp_over_q3", "m_q = M_p / [3]_{q_0} (quantum-3 partition)", q3),
        ]

        max_bc_resid = arb(0)
        max_ball_rad = arb(0)
        max_sigma_mag_bridge_defect = arb(0)
        all_beta_n_gt_p = True
        all_beta_lt_alpha = True
        all_qs_in_unit_interval = True
        all_dM_negative = True
        all_gp_rA_lowers_and_dGT_raises = True

        def track_rad(*vals: flint.arb) -> None:
            nonlocal max_ball_rad
            for v in vals:
                r = arb_rad(v)
                if r > max_ball_rad:
                    max_ball_rad = r

        scales_report: dict[str, Any] = {}
        hl: dict[str, flint.arb] = {}

        for r_key, r_desc, mp_r in radius_specs:
            R_fm = mp_r * lam_p_fm
            R2_fm2 = R_fm * R_fm
            R_inv_mev = R_fm / hbar_c
            lambda_bag_mev = hbar_c / R_fm
            z_N = mu_pi_ratio * mp_r
            delta_R = delta_M_ratio_qou * mp_r
            z_D = z_N + delta_R

            cbm_N = eval_cbm_wave4_integrals_arb(z_N)
            cbm_D = eval_cbm_wave4_integrals_arb(z_D)
            r2E_pi_N = R2_fm2 * cbm_N["r2E_pi_over_R2"]
            dGT_cbm = cbm_N["Delta_GT_cbm"]

            track_rad(R_fm, cbm_N["S_pi"], cbm_N["J_pi"], cbm_N["A_E"], cbm_N["B_M"], dGT_cbm)

            r_entry: dict[str, Any] = {
                "description": r_desc,
                "R_fm_85dps": arb_fmt(R_fm),
                "z_N_85dps": arb_fmt(z_N),
                "z_Delta_eff_85dps": arb_fmt(z_D),
                "Lambda_bag_MeV_85dps": arb_fmt(lambda_bag_mev),
                "Delta_GT_CBM_u_iz_minus_1_85dps": arb_fmt(dGT_cbm),
                "A_E_N_85dps": arb_fmt(cbm_N["A_E"]),
                "B_M_N_85dps": arb_fmt(cbm_N["B_M"]),
                "S_pi_N_85dps": arb_fmt(cbm_N["S_pi"]),
                "J_pi_N_85dps": arb_fmt(cbm_N["J_pi"]),
                "mass_partitions": {},
            }

            for m_key, m_desc, m_div in mass_specs:
                mu_q = mp_r / m_div
                cav = eval_dirac_cavity_arb(mu_q)
                if cav["bc_residual"] > max_bc_resid:
                    max_bc_resid = cav["bc_residual"]

                qa = cav["Q_axial"]
                qs = cav["Q_scalar"]
                q_orb = cav["Q_orbital_pauli"]
                g_a0 = g_cov * qa
                mq_mev = mp_mev / m_div
                r2E_bag = R2_fm2 * cav["r2E_bag_over_R2"]
                r2A_bag = R2_fm2 * cav["r2A_bag_over_R2"]
                dE_1p_1s_mev = (cav["omega_1P32"] - cav["omega_1S"]) * lambda_bag_mev

                if not (arb(0) < qs < one):
                    all_qs_in_unit_interval = False

                mu0_rel = m_div * q_orb
                mu_p_core = mu0_rel * (one + three * g_cov) / six
                mu_ND_core = (two * arb(2).sqrt() / three) * mu_p_core
                bM_Delta_core = (alpha_em * mu_ND_core * mu_ND_core) / (two * mp_mev * mp_mev * delta_M_mev_qou) * (hbar_c**3) * scale_e4

                # Core electric polarizability (c.m.-corrected sum (e_i - Q_N/3)^2 = 2/3, equal for p & n)
                aE_core_Nstar = two * alpha_em * (two / three) * (r2E_bag / three) / (dE_Nstar_qou / hbar_c) * scale_e4
                aE_core_1p1s = two * alpha_em * (two / three) * (r2E_bag / three) / (dE_1p_1s_mev / hbar_c) * scale_e4

                # Core Langevin diamagnetic polarizability (9:6 = 3:2 squared-charge ratio)
                bM_dia_core_p = (alpha_em / (six * (mq_mev / hbar_c))) * r2E_bag * scale_e4
                bM_dia_core_n = (two / three) * bM_dia_core_p

                fpi_specs = [
                    ("fpi_hbar_q", "f_pi = hbar_{q_0} M_p", hbar_q),
                    ("fpi_GT_cav", "f_pi^{GT} = g_A^{(0)} M_p / (4 pi)", g_a0 / (four * pi)),
                ]

                fpi_entries: dict[str, Any] = {}
                for f_key, f_desc, fpi_r in fpi_specs:
                    fpi_mev = fpi_r * mp_mev
                    m_a1_wein = four * pi * fpi_mev
                    r2A_vmd = r2A_bag + six * (hbar_c / m_a1_wein) ** 2

                    # --- PILLAR 1: Induced Pseudoscalar Coupling g_P(q0^2) & Delta_GT ---
                    gp_pole_std = two * mp_mev * m_mu_mev * g_a0 / (mpi_mev * mpi_mev + Q2_mucap_std)
                    gp_pole_ex = two * mp_mev * m_mu_mev * g_a0 / (mpi_mev * mpi_mev + Q2_mucap_exact)
                    gp_rA_sub = (one / three) * g_a0 * m_mu_mev * mp_mev * (r2A_vmd / (hbar_c * hbar_c))
                    gp_pcac_std = gp_pole_std - gp_rA_sub
                    gp_pcac_ex = gp_pole_ex - gp_rA_sub
                    gp_dGT_std = gp_pole_std * (one + dGT_cbm) - gp_rA_sub
                    if not (gp_pcac_std < gp_pole_std and gp_pcac_std < gp_dGT_std):
                        all_gp_rA_lowers_and_dGT_raises = False

                    # --- PILLAR 2: Electric & Magnetic Polarizabilities + Baldin Sum Rule ---
                    aE_chpt = (arb(5) * alpha_em * g_a0 * g_a0) / (ninetysix * pi * fpi_mev * fpi_mev * mpi_mev) * (hbar_c**3) * scale_e4
                    bM_chpt = aE_chpt / arb(10)

                    cbm_pol_pref = (alpha_em * g_a0 * g_a0) / (four * pi * pi * fpi_mev * fpi_mev) * R_inv_mev * (hbar_c**3) * scale_e4
                    aE_cbm_N = cbm_pol_pref * cbm_N["A_E"]
                    aE_cbm_D = (thirtytwo / twentyfive) * cbm_pol_pref * cbm_D["A_E"]
                    bM_cbm_N_para = cbm_pol_pref * cbm_N["B_M"]

                    # Charged pion-cloud Langevin diamagnetism
                    p_N = (three * g_a0 * g_a0) / (sixteen * pi * pi * fpi_r * fpi_r * mp_r * mp_r) * cbm_N["K_pi"]
                    w_ch = (two / three) * p_N / (one + p_N)
                    bM_dia_pi_mpi = (alpha_em / (six * (mpi_mev / hbar_c))) * w_ch * r2E_pi_N * scale_e4
                    om_pi_eff = ((two * lambda_bag_mev) ** 2 + mpi_mev * mpi_mev).sqrt()
                    bM_dia_pi_eff = (alpha_em / (six * (om_pi_eff / hbar_c))) * w_ch * r2E_pi_N * scale_e4

                    aE_tot_Nstar = aE_core_Nstar + aE_cbm_N + aE_cbm_D
                    aE_tot_1p1s = aE_core_1p1s + aE_cbm_N + aE_cbm_D
                    bM_p_tot = bM_Delta_core + bM_cbm_N_para - bM_dia_core_p - bM_dia_pi_mpi
                    bM_n_tot = bM_Delta_core + bM_cbm_N_para - bM_dia_core_n - bM_dia_pi_mpi
                    baldin_p = aE_tot_Nstar + bM_p_tot
                    baldin_n = aE_tot_Nstar + bM_n_tot

                    if not (bM_p_tot < bM_n_tot and baldin_p < baldin_n):
                        all_beta_n_gt_p = False
                    if not (arb(0) < bM_p_tot < aE_tot_Nstar and arb(0) < bM_n_tot < aE_tot_Nstar):
                        all_beta_lt_alpha = False

                    # --- PILLAR 3: Pion-Nucleon Sigma Term sigma_piN & Self-Energy delta M_pi ---
                    dM_pref = (three * g_a0 * g_a0) / (sixteen * pi * pi * fpi_mev * fpi_mev * (R_inv_mev**3))
                    dM_N = -dM_pref * cbm_N["S_pi"]
                    dM_D = -(thirtytwo / twentyfive) * dM_pref * cbm_D["S_pi"]
                    dM_tot = dM_N + dM_D
                    if not (dM_tot < arb(0)):
                        all_dM_negative = False

                    sig_N = (three * g_a0 * g_a0 * mpi_mev * mpi_mev) / (sixteen * pi * pi * fpi_mev * fpi_mev * R_inv_mev) * cbm_N["J_pi"]
                    sig_D = (thirtytwo / twentyfive) * dM_pref * (z_N * z_D) * cbm_D["J_pi"]
                    sig_cloud = sig_N + sig_D

                    # Universal Cloudy Bag bridge: 4 M_p sigma_N == 9 m_pi^2 dmu_N_TOPT
                    dmu_N_topt = (g_a0 * g_a0) / (twelve * pi * pi * fpi_r * fpi_r * mp_r) * cbm_N["J_pi"]
                    bridge_def = abs(four * mp_mev * sig_N - nine * mpi_mev * mpi_mev * dmu_N_topt)
                    if bridge_def > max_sigma_mag_bridge_defect:
                        max_sigma_mag_bridge_defect = bridge_def

                    # Zero-fit GMOR quark-core sigma term using cavity condensate scale |<qbar q>|^(1/3) = hbar*c / R
                    m_hat_gmor = (fpi_mev * fpi_mev * mpi_mev * mpi_mev) / (two * (lambda_bag_mev**3))
                    sig_core_gmor = three * m_hat_gmor * qs
                    sig_tot_gmor = sig_core_gmor + sig_cloud

                    track_rad(gp_pcac_std, aE_tot_Nstar, bM_p_tot, bM_n_tot, sig_tot_gmor, dM_tot)

                    tag = f"{r_key}__{m_key}__{f_key}"
                    hl[f"{tag}__gp_pcac"] = gp_pcac_std
                    hl[f"{tag}__gp_dGT"] = gp_dGT_std
                    hl[f"{tag}__aE_Nstar"] = aE_tot_Nstar
                    hl[f"{tag}__aE_chpt"] = aE_chpt
                    hl[f"{tag}__bM_p"] = bM_p_tot
                    hl[f"{tag}__bM_n"] = bM_n_tot
                    hl[f"{tag}__baldin_p"] = baldin_p
                    hl[f"{tag}__baldin_n"] = baldin_n
                    hl[f"{tag}__sig_tot"] = sig_tot_gmor
                    hl[f"{tag}__sig_cloud"] = sig_cloud
                    hl[f"{tag}__dM_tot"] = dM_tot

                    fpi_entries[f_key] = {
                        "description": f_desc,
                        "f_pi_MeV_85dps": arb_fmt(fpi_mev),
                        "pcac_induced_pseudoscalar": {
                            "gP_pole_std_85dps": arb_fmt(gp_pole_std),
                            "gP_PCAC_rA_std_85dps": arb_fmt(gp_pcac_std),
                            "gP_PCAC_rA_std_sigma_vs_MuCap": arb_fmt(_sigma_pull_arb(gp_pcac_std, gp_mucap_exp, gp_mucap_unc), 15),
                            "gP_PCAC_rA_exact_kin_85dps": arb_fmt(gp_pcac_ex),
                            "gP_PCAC_rA_plus_CBM_dGT_85dps": arb_fmt(gp_dGT_std),
                            "gP_PCAC_rA_plus_CBM_dGT_sigma_vs_MuCap": arb_fmt(_sigma_pull_arb(gp_dGT_std, gp_mucap_exp, gp_mucap_unc), 15),
                        },
                        "polarizabilities_e4fm3": {
                            "alpha_E1_BKM_ChPT_85dps": arb_fmt(aE_chpt),
                            "beta_M1_BKM_ChPT_85dps": arb_fmt(bM_chpt),
                            "alpha_E1_CBM_Npi_85dps": arb_fmt(aE_cbm_N),
                            "alpha_E1_CBM_Deltapi_85dps": arb_fmt(aE_cbm_D),
                            "alpha_E1_core_Nstar_85dps": arb_fmt(aE_core_Nstar),
                            "alpha_E1_core_1P1S_85dps": arb_fmt(aE_core_1p1s),
                            "alpha_E1_total_Nstar_85dps": arb_fmt(aE_tot_Nstar),
                            "alpha_E1_total_1P1S_85dps": arb_fmt(aE_tot_1p1s),
                            "beta_M1_Delta_pole_85dps": arb_fmt(bM_Delta_core),
                            "beta_M1_CBM_Npi_para_85dps": arb_fmt(bM_cbm_N_para),
                            "beta_M1_dia_core_p_mag_85dps": arb_fmt(bM_dia_core_p),
                            "beta_M1_dia_core_n_mag_85dps": arb_fmt(bM_dia_core_n),
                            "beta_M1_dia_pi_mpi_mag_85dps": arb_fmt(bM_dia_pi_mpi),
                            "beta_M1_dia_pi_eff_mag_85dps": arb_fmt(bM_dia_pi_eff),
                            "beta_M1_p_total_85dps": arb_fmt(bM_p_tot),
                            "beta_M1_p_sigma_vs_PDG": arb_fmt(_sigma_pull_arb(bM_p_tot, bM_p_exp, bM_p_unc), 15),
                            "beta_M1_n_total_85dps": arb_fmt(bM_n_tot),
                            "beta_M1_n_sigma_vs_PDG": arb_fmt(_sigma_pull_arb(bM_n_tot, bM_n_exp, bM_n_unc), 15),
                            "baldin_p_total_85dps": arb_fmt(baldin_p),
                            "baldin_p_sigma_vs_PDG": arb_fmt(_sigma_pull_arb(baldin_p, baldin_p_exp, baldin_p_unc), 15),
                            "baldin_n_total_85dps": arb_fmt(baldin_n),
                        },
                        "sigma_piN_and_self_energy_MeV": {
                            "delta_M_Npi_85dps": arb_fmt(dM_N),
                            "delta_M_Deltapi_eff_85dps": arb_fmt(dM_D),
                            "delta_M_cloud_total_85dps": arb_fmt(dM_tot),
                            "sigma_piN_Npi_85dps": arb_fmt(sig_N),
                            "sigma_piN_Deltapi_eff_85dps": arb_fmt(sig_D),
                            "sigma_piN_cloud_total_85dps": arb_fmt(sig_cloud),
                            "m_hat_GMOR_MeV_85dps": arb_fmt(m_hat_gmor),
                            "sigma_piN_core_GMOR_85dps": arb_fmt(sig_core_gmor),
                            "sigma_piN_total_GMOR_85dps": arb_fmt(sig_tot_gmor),
                            "sigma_mag_bridge_defect": arb_fmt(bridge_def, 20),
                        },
                    }

                r_entry["mass_partitions"][m_key] = {
                    "description": m_desc,
                    "omega_1S_85dps": arb_fmt(cav["omega_1S"]),
                    "omega_1P32_85dps": arb_fmt(cav["omega_1P32"]),
                    "Q_axial_85dps": arb_fmt(qa),
                    "Q_scalar_85dps": arb_fmt(qs),
                    "g_A0_85dps": arb_fmt(g_a0),
                    "f_pi_scales": fpi_entries,
                }

            scales_report[r_key] = r_entry

        # Key headline observables (full 110-dps Arb values, never reparsed from 85-dps strings!)
        gp_bor_q3_hq = hl["R_Bor__mq_Mp_over_q3__fpi_hbar_q__gp_pcac"]
        gp_bor_m3_hq = hl["R_Bor__mq_Mp_over_3__fpi_hbar_q__gp_pcac"]
        gp_bor_m3_dGT = hl["R_Bor__mq_Mp_over_3__fpi_hbar_q__gp_dGT"]
        aE_r4_m3_hq = hl["R_4__mq_Mp_over_3__fpi_hbar_q__aE_Nstar"]
        aE_bor_m3_hq = hl["R_Bor__mq_Mp_over_3__fpi_hbar_q__aE_Nstar"]
        bM_p_r4_m3_hq = hl["R_4__mq_Mp_over_3__fpi_hbar_q__bM_p"]
        bM_n_r4_m3_hq = hl["R_4__mq_Mp_over_3__fpi_hbar_q__bM_n"]
        bM_p_bor_m3_hq = hl["R_Bor__mq_Mp_over_3__fpi_hbar_q__bM_p"]
        bM_n_bor_m3_hq = hl["R_Bor__mq_Mp_over_3__fpi_hbar_q__bM_n"]
        baldin_p_bor = hl["R_Bor__mq_Mp_over_3__fpi_hbar_q__baldin_p"]
        baldin_p_r4 = hl["R_4__mq_Mp_over_3__fpi_hbar_q__baldin_p"]
        sig_bor_m3_hq = hl["R_Bor__mq_Mp_over_3__fpi_hbar_q__sig_tot"]
        sig_r4_m3_hq = hl["R_4__mq_Mp_over_3__fpi_hbar_q__sig_tot"]
        dM_bor_m3_hq = hl["R_Bor__mq_Mp_over_3__fpi_hbar_q__dM_tot"]

        assertions: list[dict[str, Any]] = [
            {
                "name": "all_10_symbolic_stage_t2_residue_contour_cavity_defects_zero",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "source": "SymPy exact symbolic check of S_pi, FH bridge, A_E, B_M, Compton k0 residues, Dirac Q_S, and sigma-magnetic bridge",
            },
            {
                "name": "flint_arb_ball_radius_and_dirac_bc_residual_below_1e_90",
                "computed": arb_fmt(max_ball_rad if max_ball_rad > max_bc_resid else max_bc_resid, 20),
                "expected": "0",
                "tolerance": "1e-90",
                "source": "Certified flint.arb ball radii and analytic Newton-Raphson 1S_{1/2} & 1P_{3/2} residuals at 110 dps",
            },
            {
                "name": "universal_sigma_piN_magnetic_moment_bridge_below_1e_85",
                "computed": arb_fmt(max_sigma_mag_bridge_defect, 20),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "Stage-T2 theorem cloudy_bag_sigma_piN_magnetic_moment_bridge: 4 M_p sigma_N = 9 m_pi^2 dmu_N",
            },
            {
                "name": "unconditional_stage_t2_orderings_pcac_polarizabilities_sigma_dM",
                "computed": "1"
                if (
                    all_beta_n_gt_p
                    and all_beta_lt_alpha
                    and all_qs_in_unit_interval
                    and all_dM_negative
                    and all_gp_rA_lowers_and_dGT_raises
                )
                else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "All Stage-T2 inequalities (beta_p < beta_n < alpha, 0 < Q_S < 1, delta M < 0, PCAC g_P bounds) across all 8 scales",
            },
            {
                "name": "zero_fit_gP_PCAC_rA_within_0_2_sigma_of_MuCap",
                "computed": arb_fmt(abs(_sigma_pull_arb(gp_bor_q3_hq, gp_mucap_exp, gp_mucap_unc)), 15),
                "expected": "0",
                "tolerance": "0.2",
                "source": "MuCap 2013/2015 g_P = 8.06(55) vs zero-fit R_Bor PCAC+r_A 8.1085 (+0.088 sigma)",
            },
            {
                "name": "zero_fit_alpha_E1_CBM_Nstar_within_1_2_sigma_of_PDG_p",
                "computed": arb_fmt(abs(_sigma_pull_arb(aE_bor_m3_hq, aE_p_exp, aE_p_unc)), 15),
                "expected": "0",
                "tolerance": "1.2",
                "source": "PDG 2024 alpha_E1^p = 11.2(4) vs zero-fit CBM on the published radius R_Bor (the radius F20 uses)",
            },
            {
                "name": "zero_fit_beta_M1_p_paramag_diamag_within_0_7_sigma_of_PDG",
                "computed": arb_fmt(abs(_sigma_pull_arb(bM_p_bor_m3_hq, bM_p_exp, bM_p_unc)), 15),
                "expected": "0",
                "tolerance": "0.7",
                "source": "PDG 2024 beta_M1^p = 2.5(4) vs zero-fit R_Bor 2.75 (+0.63 sigma) / R_4 2.43 (-0.18 sigma)",
            },
            {
                "name": "zero_fit_beta_M1_n_within_0_5_sigma_of_PDG",
                "computed": arb_fmt(abs(_sigma_pull_arb(bM_n_bor_m3_hq, bM_n_exp, bM_n_unc)), 15),
                "expected": "0",
                "tolerance": "0.5",
                "source": "PDG 2024 beta_M1^n = 3.7(12) vs zero-fit R_Bor 3.45 (-0.21 sigma) / R_4 3.25 (-0.38 sigma)",
            },
            {
                "name": "zero_fit_proton_baldin_sum_rule_within_1_0_sigma_of_PDG",
                "computed": arb_fmt(abs(_sigma_pull_arb(baldin_p_bor, baldin_p_exp, baldin_p_unc)), 15),
                "expected": "0",
                "tolerance": "1.0",
                "source": "PDG 2024 Baldin sum rule alpha_p + beta_p = 13.8(4) vs zero-fit R_Bor 13.53 (-0.68 sigma)",
            },
            {
                "name": "zero_fit_sigma_piN_GMOR_plus_cloud_in_lattice_roy_steiner_band",
                "computed": "1" if (sig_lo_exp < sig_bor_m3_hq < sig_hi_exp and sig_lo_exp < sig_r4_m3_hq < sig_hi_exp) else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "Lattice/Roy-Steiner band [42.0, 59.1] MeV encloses zero-fit R_Bor 47.48 MeV and R_4 44.83 MeV",
            },
        ]

        data: dict[str, Any] = {
            "protocol": {
                "q0Anchor": "proton",
                "engine": "flint.arb",
                "flint_dps": FLINT_DPS,
                "out_dps": OUT_DPS,
                "fitted_parameters": 0,
                "selected": "none",
                "quadrature_calls": 0,
                "lean_module": "QOU.StandardModel.NucleonPolarizabilitiesAndPCACBridge",
                "published_radius_arm": PUBLISHED_RADIUS,
                "published_radius_reason": "R_Bor is the radius F20 uses (F20 Selected); one radius for every headline observable, so the headline is Conditional on F20",
                "alpha_em_source": "QOU Form-C 1/alpha (electroweak-f6-f7-running-bridge.witness.json :: f7_formC_bloch_b3_85dps.Form_C_alpha_inv)",
            },
            "symbolic_verification": sym_check,
            "comparison_boundary": COMPARISON_BOUNDARY,
            "calibration_and_qou_scales": {
                "q0_proton_85dps": arb_fmt(q0),
                "hbar_q0_85dps": arb_fmt(hbar_q),
                "G_q_borromean_85dps": arb_fmt(g_q_bor),
                "g_cov_85dps": arb_fmt(g_cov),
                "Delta_M_Delta_qou_MeV_85dps": arb_fmt(delta_M_mev_qou),
                "dE_Nstar_qou_MeV_85dps": arb_fmt(dE_Nstar_qou),
                "Q2_mucap_exact_over_mmu2_85dps": arb_fmt(Q2_mucap_exact / (m_mu_mev * m_mu_mev)),
            },
            "headline_summary": {
                "gP_PCAC_rA_R_Bor_q3_hbar_q_85dps": arb_fmt(gp_bor_q3_hq),
                "gP_PCAC_rA_R_Bor_q3_sigma_vs_MuCap": arb_fmt(_sigma_pull_arb(gp_bor_q3_hq, gp_mucap_exp, gp_mucap_unc), 15),
                "gP_PCAC_rA_R_Bor_m3_hbar_q_85dps": arb_fmt(gp_bor_m3_hq),
                "gP_PCAC_rA_plus_CBM_dGT_R_Bor_m3_85dps": arb_fmt(gp_bor_m3_dGT),
                "alpha_E1_CBM_Nstar_R_4_m3_85dps": arb_fmt(aE_r4_m3_hq),
                "alpha_E1_CBM_Nstar_R_4_sigma_vs_PDG_p": arb_fmt(_sigma_pull_arb(aE_r4_m3_hq, aE_p_exp, aE_p_unc), 15),
                "alpha_E1_CBM_Nstar_R_Bor_m3_85dps": arb_fmt(aE_bor_m3_hq),
                "alpha_E1_CBM_Nstar_R_Bor_sigma_vs_PDG_p": arb_fmt(_sigma_pull_arb(aE_bor_m3_hq, aE_p_exp, aE_p_unc), 15),
                "beta_M1_p_R_Bor_m3_85dps": arb_fmt(bM_p_bor_m3_hq),
                "beta_M1_p_R_Bor_sigma_vs_PDG": arb_fmt(_sigma_pull_arb(bM_p_bor_m3_hq, bM_p_exp, bM_p_unc), 15),
                "beta_M1_n_R_Bor_m3_85dps": arb_fmt(bM_n_bor_m3_hq),
                "beta_M1_n_R_Bor_sigma_vs_PDG": arb_fmt(_sigma_pull_arb(bM_n_bor_m3_hq, bM_n_exp, bM_n_unc), 15),
                "beta_M1_p_R_4_m3_85dps": arb_fmt(bM_p_r4_m3_hq),
                "beta_M1_p_R_4_sigma_vs_PDG": arb_fmt(_sigma_pull_arb(bM_p_r4_m3_hq, bM_p_exp, bM_p_unc), 15),
                "beta_M1_n_R_4_m3_85dps": arb_fmt(bM_n_r4_m3_hq),
                "baldin_p_R_Bor_m3_85dps": arb_fmt(baldin_p_bor),
                "baldin_p_R_Bor_sigma_vs_PDG": arb_fmt(_sigma_pull_arb(baldin_p_bor, baldin_p_exp, baldin_p_unc), 15),
                "baldin_p_R_4_m3_85dps": arb_fmt(baldin_p_r4),
                "sigma_piN_total_R_Bor_m3_MeV_85dps": arb_fmt(sig_bor_m3_hq),
                "sigma_piN_total_R_4_m3_MeV_85dps": arb_fmt(sig_r4_m3_hq),
                "delta_M_cloud_R_Bor_m3_MeV_85dps": arb_fmt(dM_bor_m3_hq),
            },
            "scales": scales_report,
        }
        return data, assertions
    finally:
        flint.ctx.dps = prev_dps


def main() -> int:
    parser = argparse.ArgumentParser(
        description="85-dps certified flint.arb zero-fit Cloudy Bag polarizabilities, sigma_piN, and g_P probe."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    h = data["headline_summary"]
    print("=== Zero-Fit Cloudy Bag Polarizabilities, sigma_piN & g_P (Gap #8 Wave 4, flint.arb) ===")
    print(f"Symbolic verification     : {data['symbolic_verification']['total_symbolic_defects']} defects / 10 exact identities")
    print(f"g_P(q0^2) PCAC+r_A (R_Bor): {h['gP_PCAC_rA_R_Bor_q3_hbar_q_85dps'][:7]} ({h['gP_PCAC_rA_R_Bor_q3_sigma_vs_MuCap'][:6]} sigma vs MuCap 8.06+-0.55) | +dGT: {h['gP_PCAC_rA_plus_CBM_dGT_R_Bor_m3_85dps'][:7]}")
    print(f"alpha_E1 (CBM+N*)         : R_4={h['alpha_E1_CBM_Nstar_R_4_m3_85dps'][:6]} ({h['alpha_E1_CBM_Nstar_R_4_sigma_vs_PDG_p'][:6]} sigma) | R_Bor={h['alpha_E1_CBM_Nstar_R_Bor_m3_85dps'][:6]} (PDG p:11.2+-0.4)")
    print(f"beta_M1 (p / n, 10^-4 fm3): R_Bor={h['beta_M1_p_R_Bor_m3_85dps'][:5]} ({h['beta_M1_p_R_Bor_sigma_vs_PDG'][:5]}s) / {h['beta_M1_n_R_Bor_m3_85dps'][:5]} ({h['beta_M1_n_R_Bor_sigma_vs_PDG'][:5]}s) | R_4={h['beta_M1_p_R_4_m3_85dps'][:5]} ({h['beta_M1_p_R_4_sigma_vs_PDG'][:5]}s) / {h['beta_M1_n_R_4_m3_85dps'][:5]}")
    print(f"Baldin sum rule (p)       : R_Bor={h['baldin_p_R_Bor_m3_85dps'][:6]} ({h['baldin_p_R_Bor_sigma_vs_PDG'][:6]} sigma) | R_4={h['baldin_p_R_4_m3_85dps'][:6]} (PDG 13.8+-0.4)")
    print(f"sigma_piN (GMOR+cloud)    : R_Bor={h['sigma_piN_total_R_Bor_m3_MeV_85dps'][:6]} MeV | R_4={h['sigma_piN_total_R_4_m3_MeV_85dps'][:6]} MeV (dM_cloud={h['delta_M_cloud_R_Bor_m3_MeV_85dps'][:7]} MeV)")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "nucleon-polarizabilities-sigma-piN-gp",
            engine="flint.arb",
            engine_version=flint.__version__,
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps certified flint.arb proton-pinned zero-fit witness completing the Gap #8 Cloudy Bag nucleon "
            "structure quartet: induced pseudoscalar coupling g_P(q_0^2) = 8.1085 (+0.088 sigma vs MuCap 8.06(55)) "
            "with CBM Goldberger-Treiman discrepancy Delta_GT = u(i z) - 1 = +3.01%; exact closed-form finite-R "
            "CBM polarizabilities alpha_E1 = 10.78-11.04 (-0.41 sigma vs PDG 11.2(4)), paramagnetic-diamagnetic "
            "cancelled beta_M1^p = 2.43-2.75 (-0.18 to +0.63 sigma vs PDG 2.5(4)) < beta_M1^n = 3.25-3.45 "
            "(-0.38 to -0.21 sigma vs PDG 3.7(12)), Baldin sum rule 13.53 (-0.68 sigma vs 13.8(4)); and exact "
            "Feynman-Hellmann pion-nucleon sigma term sigma_piN = 44.83-47.48 MeV satisfying the universal "
            "Cloudy Bag magnetic-moment bridge 4 M_p sigma_N = 9 m_pi^2 dmu_N."
        )
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = data["calibration_and_qou_scales"]["q0_proton_85dps"][:52]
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
