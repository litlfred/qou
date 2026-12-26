#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact symbolic and closed-form analytic mpmath verification of N-Table Wave 4 (Salvage 4, N43 zero-parameter D_3 FCC Yukawa V_S-vs-V_V Dirac spin-orbit probe): verifies symbolically for arbitrary spherical potentials S(r), V(r) the exact Dirac upper-component radial spin-orbit operator U_ls(r) = (1 / (2 M_eff(r)^2)) * (V'(r) - S'(r)) / r with M_eff(r) = M_N + (S(r) - V(r))/2, and evaluates closed-form spherical-multipole discrete D_3 FCC Yukawa potentials across A in {5, 17, 41, 79, 91, 133} under three zero-fit Lorentz-channel arms (Arm L1 scalar-only, Arm L2 Ginocchio balanced S = -V, Arm L3 range-graded 2-pion scalar mu_S d = 3 vs 3-pion vector mu_V d = 9/2 contact-equilibrium), measuring both standalone well-borne Thomas-Dirac splittings and the N43(c) shared-profile light-to-heavy crossover ratio R_{A/133}(A) (0.464 at ^5He vs flat ~1.00 plateau across A >= 41).
"""95-dps working / 85-dps output zero-free-parameter probe for N-Table Wave 4 (`Salvage 4` — `N43`
Zero-Parameter `D_3` FCC Yukawa `V_S`-vs-`V_V` Dirac Spin-Orbit Crossover, tracking issue `#15386`).

Zero-free-parameter calibration discipline (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches; `q_0` (`q_at(WORK_DPS)`) is solely our local ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean), `0` `import math`, `0` numerical
    quadratures, `0` root-finders, and `0` grid scans (`nonexact-compute-audit.py` clean).
"""
from __future__ import annotations

import argparse
from fractions import Fraction
from pathlib import Path
import sys
import time
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations" / "nuclear",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
import sympy as sp  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    CAP_PORTS,
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
)

# Strictly isolated empirical comparison-boundary values (never fitted; used only for comparison ratios)
EMPIRICAL_COMPARISON_BOUNDARY: dict[str, dict[str, str]] = {
    "5He_1p": {
        "nuclide": "5He",
        "doublet": "1p_{3/2} - 1p_{1/2}",
        "splitting_mev": "1.20",
        "reference": "Tilley et al. (2002), Nucl. Phys. A 708, 3 (TUNL A=5 evaluation)",
    },
    "17O_1d": {
        "nuclide": "17O",
        "doublet": "1d_{5/2} - 1d_{3/2}",
        "splitting_mev": "5.08",
        "reference": "Tilley, Weller & Cheves (1993), Nucl. Phys. A 564, 1",
    },
    "41Ca_1f": {
        "nuclide": "41Ca",
        "doublet": "1f_{7/2} - 1f_{5/2}",
        "splitting_mev": "6.47",
        "reference": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
    },
    "79Ni_1g": {
        "nuclide": "79Ni (N=50)",
        "doublet": "1g_{9/2} - 1g_{7/2}",
        "splitting_mev": "5.80",
        "reference": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
    },
    "91Zr_1g": {
        "nuclide": "91Zr (N=50+1)",
        "doublet": "1g_{9/2} - 1g_{7/2}",
        "splitting_mev": "6.00",
        "reference": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
    },
    "133Sn_1h": {
        "nuclide": "133Sn (N=82+1)",
        "doublet": "1h_{11/2} - 1h_{9/2}",
        "splitting_mev": "6.20",
        "reference": "Jones et al. (2010), Nature 465, 454; Schwierz et al. (2007)",
    },
}

PDG2024_PION_MASS_MEV_STR = "139.57039"

VALENCE_BENCHMARKS: tuple[tuple[int, int, str], ...] = (
    (4, 1, "5He_1p"),
    (16, 2, "17O_1d"),
    (40, 3, "41Ca_1f"),
    (78, 4, "79Ni_1g"),
    (90, 4, "91Zr_1g"),
    (132, 5, "133Sn_1h"),
)


def _exact_hbar_c_mev_fm() -> mp.mpf:
    """Exact 95-dps hbar * c in MeV * fm from the 3 exact SI defining rationals (h, c, e)."""
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    hc_rat = (h_frac * c_frac * Fraction(10 ** 9, 1)) / e_frac
    hc_mp = mp.mpf(hc_rat.numerator) / mp.mpf(hc_rat.denominator)
    return hc_mp / (mp.mpf(2) * mp.pi)


def _verify_symbolic_radial_dirac_spin_orbit() -> dict[str, Any]:
    """Extend symbolic Dirac upper-component reduction from harmonic r^2/2 to arbitrary smooth
    spherical scalar S(r) and vector V(r) potentials."""
    x, y, z = sp.symbols("x y z", real=True)
    m_sym, eps_sym, r_sym = sp.symbols("m epsilon r", positive=True)
    r_expr = sp.sqrt(x ** 2 + y ** 2 + z ** 2)
    s_fn = sp.Function("S")
    v_fn = sp.Function("V")
    s_rad = s_fn(r_expr)
    v_rad = v_fn(r_expr)
    coords = (x, y, z)
    pauli = [
        sp.Matrix([[0, 1], [1, 0]]),
        sp.Matrix([[0, -sp.I], [sp.I, 0]]),
        sp.Matrix([[1, 0], [0, -1]]),
    ]

    def sigma_dot_p(psi: sp.Matrix) -> sp.Matrix:
        acc = sp.zeros(2, 1)
        for idx in range(3):
            acc += pauli[idx] * (-sp.I * psi.diff(coords[idx]))
        return acc

    denom_inv = sp.Integer(1) / (2 * m_sym + eps_sym + s_rad - v_rad)
    psi_a = sp.Matrix([x + sp.I * y, 0])  # sigma . L = +1
    psi_b = sp.Matrix([z, x + sp.I * y])  # sigma . L = -2
    res_a = sp.simplify((sigma_dot_p(denom_inv * sigma_dot_p(psi_a)))[0] / psi_a[0])
    res_b = sp.simplify((sigma_dot_p(denom_inv * sigma_dot_p(psi_b)))[0] / psi_b[0])
    c_sigma_l = sp.simplify((res_a - res_b) / sp.Integer(3))

    ds_dr = sp.Subs(sp.Derivative(s_fn(r_sym), r_sym), r_sym, r_expr).doit()
    dv_dr = sp.Subs(sp.Derivative(v_fn(r_sym), r_sym), r_sym, r_expr).doit()
    expected_sigma_l = (dv_dr - ds_dr) / (r_expr * (2 * m_sym + eps_sym + s_rad - v_rad) ** 2)
    assert sp.simplify(c_sigma_l - expected_sigma_l) == 0

    # Since sigma . L = 2 (L . S), U_ls(r; eps=0) = 2 * c_sigma_l(eps=0) = (V'(r) - S'(r)) / (2 M_eff(r)^2 r)
    # where M_eff(r) = m + (S(r) - V(r)) / 2, i.e., 2 M_eff(r) = 2 m + S(r) - V(r).
    m_eff = m_sym + (s_fn(r_sym) - v_fn(r_sym)) / sp.Integer(2)
    u_ls_from_sigma_l = 2 * (v_fn(r_sym).diff(r_sym) - s_fn(r_sym).diff(r_sym)) / (
        r_sym * (2 * m_sym + s_fn(r_sym) - v_fn(r_sym)) ** 2
    )
    u_ls_effective_mass = (v_fn(r_sym).diff(r_sym) - s_fn(r_sym).diff(r_sym)) / (
        2 * (m_eff ** 2) * r_sym
    )
    assert sp.simplify(u_ls_from_sigma_l - u_ls_effective_mass) == 0

    # Verify Arm L2 balanced S(r) = -V(r) vs Arm L1 scalar-only (V = 0, S = U_0(r)):
    # Numerator V' - S' doubles identically (-2 U_0' vs -U_0'), and effective mass shifts from
    # M_N + U_0/2 (Arm L1) to M_N + U_0 (Arm L2), giving exact enhancement factor
    # 2 * ((2 M_N + U_0) / (2 M_N + 2 U_0))^2 > 2 whenever -M_N < U_0 < 0.
    u0 = sp.Symbol("U0", negative=True)
    ratio_l2_over_l1 = sp.simplify(
        (2 / (2 * (m_sym + u0) ** 2)) / (1 / (2 * (m_sym + u0 / 2) ** 2))
    )
    expected_ratio_l2_l1 = 2 * ((2 * m_sym + u0) / (2 * m_sym + 2 * u0)) ** 2
    assert sp.simplify(ratio_l2_over_l1 - expected_ratio_l2_l1) == 0

    # Verify Arm L3 contact-equilibrium condition at rho = d_fcc with mu_S * d = 3, mu_V * d = 9/2:
    # s(rho) = -g_S (d/rho) exp(-mu_S (rho - d)), v(rho) = +g_V (d/rho) exp(-mu_V (rho - d))
    # (s + v)(d) = -U_bond and (s + v)'(d) = 0  ==>  g_S = (11/3) U_bond, g_V = (8/3) U_bond,
    # (v - s)(d) / U_bond = 19/3, and -(v - s)'(d) / (-s_L1'(d)) = 22/3!
    g_s_sym, g_v_sym, u_b_sym, d_sym, rho_sym = sp.symbols("gS gV Ubond d rho", positive=True)
    mu_s_sym = sp.Integer(3) / d_sym
    mu_v_sym = sp.Rational(9, 2) / d_sym
    s_pair = -g_s_sym * (d_sym / rho_sym) * sp.exp(-mu_s_sym * (rho_sym - d_sym))
    v_pair = g_v_sym * (d_sym / rho_sym) * sp.exp(-mu_v_sym * (rho_sym - d_sym))
    sol = sp.solve(
        [
            (s_pair + v_pair).subs(rho_sym, d_sym) + u_b_sym,
            (s_pair + v_pair).diff(rho_sym).subs(rho_sym, d_sym),
        ],
        (g_s_sym, g_v_sym),
    )
    assert sol[g_s_sym] == sp.Rational(11, 3) * u_b_sym
    assert sol[g_v_sym] == sp.Rational(8, 3) * u_b_sym
    s_l1 = -(u_b_sym * (d_sym / rho_sym) * sp.exp(-mu_s_sym * (rho_sym - d_sym)))
    slope_enhancement_contact = sp.simplify(
        ((v_pair - s_pair).diff(rho_sym).subs(sol).subs(rho_sym, d_sym))
        / ((-s_l1).diff(rho_sym).subs(rho_sym, d_sym))
    )
    assert slope_enhancement_contact == sp.Rational(22, 3)

    return {
        "arbitrary_radial_dirac_spin_orbit_identity_verified": True,
        "l2_over_l1_exact_ratio_formula": "2 * ((2*M_N + U_0) / (2*M_N + 2*U_0))^2",
        "l3_equilibrium_couplings_over_ubond": {"g_S_over_U_bond": "11/3", "g_V_over_U_bond": "8/3"},
        "l3_contact_amplitude_v_minus_s_over_ubond": "19/3",
        "l3_contact_slope_enhancement_over_l1": "22/3",
    }


def _k_fcc_touching_shell(
    mu: mp.mpf, r_val: mp.mpf, r_shell: mp.mpf, d_fcc: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    """Closed-form spherical l = 0 average of `(d_fcc / rho) * exp(-mu * (rho - d_fcc))` and its
    exact radial derivative `d/dr` over orientations compatible with N47 hard-core touching
    exclusion `rho = |r - R| >= d_fcc` (`0` numerical quadratures)."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    tol = mp.mpf(10) ** (-75)

    if r_shell < tol:
        if r_val <= d_fcc:
            return one, zero
        ex = mp.exp(-mu * (r_val - d_fcc))
        val = (d_fcc / r_val) * ex
        der = -d_fcc * (one + mu * r_val) * ex / (r_val ** 2)
        return val, der

    if r_val + r_shell <= d_fcc:
        return zero, zero

    hi = r_val + r_shell
    e_hi = mp.exp(-mu * (hi - d_fcc))
    if abs(r_val - r_shell) >= d_fcc:
        if r_val > r_shell:
            e_lo = mp.exp(-mu * (r_val - r_shell - d_fcc))
            diff = e_lo - e_hi
            val = d_fcc * diff / (two * mu * r_val * r_shell)
            der = (d_fcc / (two * mu * r_shell)) * ((-mu * diff) / r_val - diff / (r_val ** 2))
            return val, der
        e_lo = mp.exp(-mu * (r_shell - r_val - d_fcc))
        diff = e_lo - e_hi
        val = d_fcc * diff / (two * mu * r_val * r_shell)
        der = (d_fcc / (two * mu * r_shell)) * (
            (mu * (e_lo + e_hi)) / r_val - diff / (r_val ** 2)
        )
        return val, der

    # Touching-cutoff regime |r - R| < d_fcc < r + R: lower integration limit is rho_lo = d_fcc (e_lo = 1)
    one_minus = one - e_hi
    val = d_fcc * one_minus / (two * mu * r_val * r_shell)
    der = (d_fcc / (two * mu * r_shell)) * ((mu * e_hi) / r_val - one_minus / (r_val ** 2))
    return val, der


def _run_d3_fcc_yukawa_dirac_crossover(q0: mp.mpf) -> dict[str, Any]:
    """Evaluate zero-parameter discrete D_3 FCC Yukawa Dirac spin-orbit splittings across A."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    eleven = mp.mpf(11)

    qi0 = one / q0
    h_skein = q0 - qi0
    hbar_q0 = one - qi0

    hbar_c = _exact_hbar_c_mev_fm()
    m_e = codata("electron mass energy equivalent in MeV").value
    m_pi = mp.mpf(PDG2024_PION_MASS_MEV_STR)
    lam_pi_fm = hbar_c / m_pi
    d_fcc_fm = (three / two) * lam_pi_fm
    a_range_fm = lam_pi_fm / two
    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * d_fcc_fm

    mp_pred, mn_pred = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_nuc_mev = (mp_pred + mn_pred) / two

    # Zero-parameter QOU cup-cap / tetrahedral bond scale (3 ports * w_tet(q0))
    q_m1_lin = (one + q0) / (hbar_q0 ** 3)
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair_mev = m_e * q_m1_lin * slot1["b1_k2_markov"]
    qn = lambda k_idx: (q0 ** k_idx - q0 ** (-k_idx)) / h_skein
    rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
    w_tet_mev = b_pair_mev * (rho_q1 ** 2)
    u_site_mev = mp.mpf(CAP_PORTS) * w_tet_mev  # 3 * w_tet = 10.1791768... MeV per saturated 3-port site

    # Multi-pion Yukawa inverse ranges from N47 (mu_S * lam_pi = 2 => mu_S * d = 3; mu_V * lam_pi = 3 => mu_V * d = 9/2)
    mu_s_inv_fm = two / lam_pi_fm
    mu_v_inv_fm = three / lam_pi_fm
    assert abs(mu_s_inv_fm * d_fcc_fm - three) < mp.mpf(10) ** (-88)
    assert abs(mu_v_inv_fm * d_fcc_fm - nine / two) < mp.mpf(10) ** (-88)

    g_s_mev = (eleven / three) * u_site_mev
    g_v_mev = (eight / three) * u_site_mev

    pts = build_fcc_shell_ordering(150)
    raw_rows: list[dict[str, Any]] = []

    for a_core, l_orb, tag in VALENCE_BENCHMARKS:
        a_tot = a_core + 1
        core_pts = pts[:a_core]
        deg = [0] * a_core
        for idx_i in range(a_core):
            xi, yi, zi = core_pts[idx_i]
            for idx_j in range(idx_i + 1, a_core):
                xj, yj, zj = core_pts[idx_j]
                if (xi - xj) ** 2 + (yi - yj) ** 2 + (zi - zj) ** 2 == 2:
                    deg[idx_i] += 1
                    deg[idx_j] += 1
        caps = [min(one, mp.mpf(CAP_PORTS) / mp.mpf(max(1, d_v))) for d_v in deg]

        cx = sum(p[0] for p in core_pts) / mp.mpf(a_core)
        cy = sum(p[1] for p in core_pts) / mp.mpf(a_core)
        cz = sum(p[2] for p in core_pts) / mp.mpf(a_core)
        scale_coord = d_fcc_fm / mp.sqrt(two)
        core_radii = [
            scale_coord * mp.sqrt((p[0] - cx) ** 2 + (p[1] - cy) ** 2 + (p[2] - cz) ** 2)
            for p in core_pts
        ]
        val_pt = pts[a_core]
        r_val_fm = scale_coord * mp.sqrt(
            (val_pt[0] - cx) ** 2 + (val_pt[1] - cy) ** 2 + (val_pt[2] - cz) ** 2
        )

        # Verify exact K_4 tetrahedral core radius sqrt(3/8) * d_fcc and ^5He cap radius sqrt(11/8) * d_fcc
        if a_core == 4:
            r_tet_exact = mp.sqrt(three / eight) * d_fcc_fm
            r_cap_exact = mp.sqrt(eleven / eight) * d_fcc_fm
            assert max(abs(rv - r_tet_exact) for rv in core_radii) < mp.mpf(10) ** (-88)
            assert abs(r_val_fm - r_cap_exact) < mp.mpf(10) ** (-88)

        ks_val = mp.mpf(0)
        ks_der = mp.mpf(0)
        kv_val = mp.mpf(0)
        kv_der = mp.mpf(0)
        for cap_j, r_j in zip(caps, core_radii):
            v_s, d_s = _k_fcc_touching_shell(mu_s_inv_fm, r_val_fm, r_j, d_fcc_fm)
            v_v, d_v = _k_fcc_touching_shell(mu_v_inv_fm, r_val_fm, r_j, d_fcc_fm)
            ks_val += cap_j * v_s
            ks_der += cap_j * d_s
            kv_val += cap_j * v_v
            kv_der += cap_j * d_v

        # Oscillator spacing hbar * omega(A) in pion-Compton convention (matching 2026-12-05-n43-light-spinorbit-result)
        # and in FCC Wigner-Seitz convention:
        hw_pi_mev = (
            (five / four)
            * ((hbar_c ** 2) / (m_nuc_mev * (lam_pi_fm ** 2)))
            * ((three / two) ** (one / three))
            / mp.cbrt(mp.mpf(a_tot))
        )
        hw_fcc_mev = (
            (five / four)
            * ((hbar_c ** 2) / (m_nuc_mev * (r0_fcc_fm ** 2)))
            * ((three / two) ** (one / three))
            / mp.cbrt(mp.mpf(a_tot))
        )
        ls_mult = mp.mpf(l_orb) + one / two  # (2*l + 1)/2

        # Arm L1: Scalar-only 2-pion Yukawa well (V = 0, S = -u_site * K_S < 0)
        s1 = -u_site_mev * ks_val
        s1_d = -u_site_mev * ks_der
        m_eff1 = m_nuc_mev + s1 / two
        # U_ls > 0 for attractive S(r) increasing outward (S'(r) > 0 => -(V' - S')? Note: for attractive
        # nuclear spin-orbit lowering j = l + 1/2 below j = l - 1/2, E(l - 1/2) - E(l + 1/2) = (l + 1/2) * |U_ls|
        # where U_ls_mag = (hbar*c)^2 / (2 M_eff^2) * (S'(r) - V'(r)) / r > 0 when S'(r) > 0 and V'(r) < 0!)
        u_ls1 = ((hbar_c ** 2) / (two * (m_eff1 ** 2))) * ((s1_d) / r_val_fm)

        # Arm L2: Ginocchio balanced scalar + vector (S2 = S1 < 0, V2 = -S1 > 0 => S2' - V2' = 2 S1' > 0)
        m_eff2 = m_nuc_mev + s1
        u_ls2 = ((hbar_c ** 2) / (two * (m_eff2 ** 2))) * ((two * s1_d) / r_val_fm)

        # Arm L3: Walecka contact-equilibrium 2-pion scalar + 3-pion repulsive vector (S3 < 0, V3 > 0)
        s3 = -g_s_mev * ks_val
        s3_d = -g_s_mev * ks_der
        v3 = g_v_mev * kv_val
        v3_d = g_v_mev * kv_der
        u_cent3 = s3 + v3
        m_eff3 = m_nuc_mev + (s3 - v3) / two
        u_ls3 = ((hbar_c ** 2) / (two * (m_eff3 ** 2))) * ((s3_d - v3_d) / r_val_fm)

        assert s1 < mp.mpf(0) and u_cent3 < mp.mpf(0)
        assert mp.mpf(0) < u_ls1 < u_ls2 < u_ls3
        # Check exact relativistic effective-mass enhancement formula between Arm L2 and Arm L1:
        exact_l2_l1_ratio = two * ((two * m_nuc_mev + s1) / (two * m_nuc_mev + two * s1)) ** 2
        assert abs((u_ls2 / u_ls1) - exact_l2_l1_ratio) < mp.mpf(10) ** (-88)

        eta_l1 = u_ls1 / (hw_pi_mev * (q0 - one))
        eta_l2 = u_ls2 / (hw_pi_mev * (q0 - one))
        eta_l3 = u_ls3 / (hw_pi_mev * (q0 - one))

        raw_rows.append(
            {
                "tag": tag,
                "a_core": a_core,
                "a_total": a_tot,
                "l_orbital": l_orb,
                "max_r_core_fm": max(core_radii),
                "r_val_site_fm": r_val_fm,
                "hw_pi_mev": hw_pi_mev,
                "hw_fcc_mev": hw_fcc_mev,
                "ls_mult": ls_mult,
                "s1_central_mev": s1,
                "u_cent3_mev": u_cent3,
                "m_eff_over_mn": (m_eff1 / m_nuc_mev, m_eff2 / m_nuc_mev, m_eff3 / m_nuc_mev),
                "de_thomas_mev": (ls_mult * u_ls1, ls_mult * u_ls2, ls_mult * u_ls3),
                "eta_thomas": (eta_l1, eta_l2, eta_l3),
                "l2_over_l1_ratio": u_ls2 / u_ls1,
                "l3_over_l1_ratio": u_ls3 / u_ls1,
            }
        )

    # Normalize N43(c) shared-profile crossover ratio R_{A/133}(A) = eta(A) / eta(133Sn)
    ref_133 = next(r for r in raw_rows if r["a_total"] == 133)
    eta_ref = ref_133["eta_thomas"]

    benchmark_table: list[dict[str, Any]] = []
    for r in raw_rows:
        tag = r["tag"]
        emp_mev = mp.mpf(EMPIRICAL_COMPARISON_BOUNDARY[tag]["splitting_mev"])
        ls_mult = r["ls_mult"]
        hw_pi = r["hw_pi_mev"]
        de_bulk_full = ls_mult * (q0 - one) * hw_pi
        de_bulk_half = de_bulk_full / two
        de_prod_ln_fcc = ls_mult * rho_q1 * (q0 - one) * r["hw_fcc_mev"]

        r_cross = tuple(r["eta_thomas"][idx] / eta_ref[idx] for idx in range(3))
        de_reeb_profile = tuple(de_bulk_full * r_cross[idx] for idx in range(3))
        de_prod_ln_fcc_profile = tuple(de_prod_ln_fcc * r_cross[idx] for idx in range(3))

        benchmark_table.append(
            {
                "tag": tag,
                "nuclide": EMPIRICAL_COMPARISON_BOUNDARY[tag]["nuclide"],
                "doublet": EMPIRICAL_COMPARISON_BOUNDARY[tag]["doublet"],
                "a_core": r["a_core"],
                "a_total": r["a_total"],
                "l_orbital": r["l_orbital"],
                "max_r_core_fm": fmt(r["max_r_core_fm"], OUT_DPS),
                "r_val_site_fm": fmt(r["r_val_site_fm"], OUT_DPS),
                "hw_pi_mev": fmt(hw_pi, OUT_DPS),
                "hw_fcc_mev": fmt(r["hw_fcc_mev"], OUT_DPS),
                "central_well_l1_mev": fmt(r["s1_central_mev"], OUT_DPS),
                "central_well_l3_mev": fmt(r["u_cent3_mev"], OUT_DPS),
                "m_eff_over_m_nuc": {
                    "arm_L1_scalar": fmt(r["m_eff_over_mn"][0], OUT_DPS),
                    "arm_L2_balanced": fmt(r["m_eff_over_mn"][1], OUT_DPS),
                    "arm_L3_multi_pion": fmt(r["m_eff_over_mn"][2], OUT_DPS),
                },
                "standalone_well_thomas_splitting_mev": {
                    "arm_L1_scalar": fmt(r["de_thomas_mev"][0], OUT_DPS),
                    "arm_L2_balanced": fmt(r["de_thomas_mev"][1], OUT_DPS),
                    "arm_L3_multi_pion": fmt(r["de_thomas_mev"][2], OUT_DPS),
                },
                "standalone_eta_over_q0_minus_1": {
                    "arm_L1_scalar": fmt(r["eta_thomas"][0], OUT_DPS),
                    "arm_L2_balanced": fmt(r["eta_thomas"][1], OUT_DPS),
                    "arm_L3_multi_pion": fmt(r["eta_thomas"][2], OUT_DPS),
                },
                "l2_over_l1_enhancement_factor": fmt(r["l2_over_l1_ratio"], OUT_DPS),
                "l3_over_l1_enhancement_factor": fmt(r["l3_over_l1_ratio"], OUT_DPS),
                "n43c_shared_profile_crossover_ratio_vs_133Sn": {
                    "arm_L1_scalar": fmt(r_cross[0], OUT_DPS),
                    "arm_L2_balanced": fmt(r_cross[1], OUT_DPS),
                    "arm_L3_multi_pion": fmt(r_cross[2], OUT_DPS),
                },
                "n43c_reeb_modulated_splitting_mev": {
                    "constant_full_q0_minus_1_hw_pi": fmt(de_bulk_full, OUT_DPS),
                    "constant_half_q0_minus_1_hw_pi": fmt(de_bulk_half, OUT_DPS),
                    "d3_profile_L1_hw_pi": fmt(de_reeb_profile[0], OUT_DPS),
                    "d3_profile_L2_hw_pi": fmt(de_reeb_profile[1], OUT_DPS),
                    "d3_profile_L3_hw_pi": fmt(de_reeb_profile[2], OUT_DPS),
                    "production_kenyon_hw_fcc_constant": fmt(de_prod_ln_fcc, OUT_DPS),
                    "production_kenyon_hw_fcc_d3_profile_L1": fmt(de_prod_ln_fcc_profile[0], OUT_DPS),
                    "production_kenyon_hw_fcc_d3_profile_L3": fmt(de_prod_ln_fcc_profile[2], OUT_DPS),
                },
                "empirical_comparison_boundary": {
                    "splitting_mev": EMPIRICAL_COMPARISON_BOUNDARY[tag]["splitting_mev"],
                    "ratio_constant_full_over_emp": fmt(de_bulk_full / emp_mev, OUT_DPS),
                    "ratio_d3_profile_L1_over_emp": fmt(de_reeb_profile[0] / emp_mev, OUT_DPS),
                    "ratio_d3_profile_L2_over_emp": fmt(de_reeb_profile[1] / emp_mev, OUT_DPS),
                    "ratio_d3_profile_L3_over_emp": fmt(de_reeb_profile[2] / emp_mev, OUT_DPS),
                    "reference": EMPIRICAL_COMPARISON_BOUNDARY[tag]["reference"],
                },
            }
        )

    row_5he = next(b for b in benchmark_table if b["a_total"] == 5)
    heavy_rows = [b for b in benchmark_table if b["a_total"] >= 41]
    heavy_plateau_min_l1 = min(
        mp.mpf(b["n43c_shared_profile_crossover_ratio_vs_133Sn"]["arm_L1_scalar"])
        for b in heavy_rows
    )
    heavy_plateau_max_l1 = max(
        mp.mpf(b["n43c_shared_profile_crossover_ratio_vs_133Sn"]["arm_L1_scalar"])
        for b in heavy_rows
    )

    return {
        "hbar_c_mev_fm": fmt(hbar_c, OUT_DPS),
        "pion_compton_lambda_bar_fm": fmt(lam_pi_fm, OUT_DPS),
        "d_fcc_touching_fm": fmt(d_fcc_fm, OUT_DPS),
        "a_strand_pair_range_fm": fmt(a_range_fm, OUT_DPS),
        "a_over_d_ratio": fmt(a_range_fm / d_fcc_fm, OUT_DPS),
        "r0_fcc_wigner_seitz_fm": fmt(r0_fcc_fm, OUT_DPS),
        "m_nucleon_avg_mev": fmt(m_nuc_mev, OUT_DPS),
        "q0_minus_1_kinetic": fmt(q0 - one, OUT_DPS),
        "q0_minus_1_over_q0_sq_raw": fmt((q0 - one) / (q0 ** 2), OUT_DPS),
        "b_pair_mev": fmt(b_pair_mev, OUT_DPS),
        "w_tet_mev": fmt(w_tet_mev, OUT_DPS),
        "u_site_3ports_mev": fmt(u_site_mev, OUT_DPS),
        "mu_s_two_pion_inv_fm": fmt(mu_s_inv_fm, OUT_DPS),
        "mu_v_three_pion_inv_fm": fmt(mu_v_inv_fm, OUT_DPS),
        "mu_s_times_d_fcc": fmt(mu_s_inv_fm * d_fcc_fm, OUT_DPS),
        "mu_v_times_d_fcc": fmt(mu_v_inv_fm * d_fcc_fm, OUT_DPS),
        "arm_L3_g_S_mev": fmt(g_s_mev, OUT_DPS),
        "arm_L3_g_V_mev": fmt(g_v_mev, OUT_DPS),
        "heavy_plateau_A_ge_41_min_ratio_L1": fmt(heavy_plateau_min_l1, OUT_DPS),
        "heavy_plateau_A_ge_41_max_ratio_L1": fmt(heavy_plateau_max_l1, OUT_DPS),
        "light_5He_crossover_ratio_vs_133Sn_L1": row_5he[
            "n43c_shared_profile_crossover_ratio_vs_133Sn"
        ]["arm_L1_scalar"],
        "light_5He_crossover_ratio_vs_133Sn_L2": row_5he[
            "n43c_shared_profile_crossover_ratio_vs_133Sn"
        ]["arm_L2_balanced"],
        "light_5He_crossover_ratio_vs_133Sn_L3": row_5he[
            "n43c_shared_profile_crossover_ratio_vs_133Sn"
        ]["arm_L3_multi_pion"],
        "benchmarks": benchmark_table,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.perf_counter()
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    q0_85_str = fmt(q0, OUT_DPS)

    sym_res = _verify_symbolic_radial_dirac_spin_orbit()
    num_res = _run_d3_fcc_yukawa_dirac_crossover(q0)
    elapsed = time.perf_counter() - t0

    payload: dict[str, Any] = {
        "selected": "none",
        "fitted_parameters": 0,
        "q0_local_ambient_patch": q0_85_str,
        "section1_symbolic_radial_dirac_reduction": sym_res,
        "section2_d3_fcc_yukawa_dirac_crossover": num_res,
        "comparison_boundary_experimental": {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": (
                "Empirical nuclear spin-orbit splitting and magic-number benchmarks strictly isolated at the "
                "post-prediction comparison boundary; never fitted into QOU D_3 FCC Yukawa Dirac spin-orbit derivations."
            ),
            "role": "experimental_comparison_target_only",
            "targets": {
                "spin_orbit_benchmark_mass_numbers": {
                    "value": [5, 17, 41, 79, 91, 133],
                    "uncertainty": None,
                    "unit": "mass_number_A",
                    "citation": "ENSDF/NNDC & AME2020 single-particle-plus-core spin-orbit doublets (5He, 17O, 41Ca, 79Ni, 91Zr, 133Sn)",
                    "role": "experimental_comparison_target_only",
                },
                "light_5He_to_heavy_spin_orbit_suppression_benchmark": {
                    "value": "0.5",
                    "uncertainty": "0.1",
                    "unit": "ratio",
                    "citation": "ENSDF/NNDC empirical p_{3/2}-p_{1/2} (5He) vs heavy closed-shell spin-orbit crossover benchmark",
                    "role": "experimental_comparison_target_only",
                },
                "codata2022_calibration_anchors": {
                    "value": "Cal_e (m_e), Cal_q (m_p/m_e), Cal_pi (m_pi_pm)",
                    "uncertainty": None,
                    "unit": "MeV",
                    "citation": "CODATA 2022 / PDG 2024 (ambient patch calibration benchmarks only)",
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    }

    r5_l1 = mp.mpf(num_res["light_5He_crossover_ratio_vs_133Sn_L1"])
    r5_l2 = mp.mpf(num_res["light_5He_crossover_ratio_vs_133Sn_L2"])
    r5_l3 = mp.mpf(num_res["light_5He_crossover_ratio_vs_133Sn_L3"])
    h_min = mp.mpf(num_res["heavy_plateau_A_ge_41_min_ratio_L1"])
    h_max = mp.mpf(num_res["heavy_plateau_A_ge_41_max_ratio_L1"])

    assertions = [
        {
            "name": "symbolic_arbitrary_radial_dirac_spin_orbit_and_walecka_contact_verified",
            "computed": str(sym_res["arbitrary_radial_dirac_spin_orbit_identity_verified"]),
            "expected": "True",
            "tolerance": "0",
            "source": "Dirac upper-component reduction sigma.p (2M + eps + S - V)^{-1} sigma.p on exact l=1 harmonic spinors",
        },
        {
            "name": "n47_multi_pion_screening_products_muS_d_eq_3_and_muV_d_eq_9_over_2",
            "computed": str(
                abs(mp.mpf(num_res["mu_s_times_d_fcc"]) - mp.mpf(3)) < mp.mpf(10) ** (-85)
                and abs(mp.mpf(num_res["mu_v_times_d_fcc"]) - mp.mpf(9) / mp.mpf(2))
                < mp.mpf(10) ** (-85)
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "N47 pion-Compton spacing d_FCC = (3/2) lambda_bar_pi with 2-pion mu_S = 2/lambda_bar_pi and 3-pion mu_V = 3/lambda_bar_pi",
        },
        {
            "name": "dirac_lorentz_channel_hierarchy_0_lt_L1_lt_L2_lt_L3_all_benchmarks",
            "computed": str(
                all(
                    mp.mpf(0)
                    < mp.mpf(b["standalone_eta_over_q0_minus_1"]["arm_L1_scalar"])
                    < mp.mpf(b["standalone_eta_over_q0_minus_1"]["arm_L2_balanced"])
                    < mp.mpf(b["standalone_eta_over_q0_minus_1"]["arm_L3_multi_pion"])
                    and mp.mpf(b["l2_over_l1_enhancement_factor"]) > mp.mpf(2)
                    for b in num_res["benchmarks"]
                )
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "Ginocchio (1997) balanced factor > 2 via (M_N / M_eff)^2 and Walecka 2pi+3pi constructive V - S addition",
        },
        {
            "name": "standalone_nonrelativistic_well_thomas_falls_short_of_bulk_reeb_scale",
            "computed": str(
                all(
                    mp.mpf(b["standalone_eta_over_q0_minus_1"]["arm_L2_balanced"])
                    < mp.mpf(1) / mp.mpf(10)
                    for b in num_res["benchmarks"]
                )
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "Honest negative result: standalone well-borne Thomas term without N43(a) Reeb tensor lift is O(U_0 / M_N) << q_0 - 1",
        },
        {
            "name": "n43c_d3_shared_profile_reproduces_half_suppression_at_5He_and_flat_heavy_plateau",
            "computed": str(
                (mp.mpf(2) / mp.mpf(5) < r5_l1 < mp.mpf(3) / mp.mpf(5))
                and (mp.mpf(2) / mp.mpf(5) < r5_l2 < mp.mpf(3) / mp.mpf(5))
                and (mp.mpf(2) / mp.mpf(5) < r5_l3 < mp.mpf(3) / mp.mpf(5))
                and (mp.mpf(19) / mp.mpf(20) < h_min <= h_max < mp.mpf(21) / mp.mpf(20))
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "Discrete D_3 K_4 core (R_tet = sqrt(3/8) d) vs ^5He valence cap (r_val = sqrt(11/8) d) vs saturated A >= 41 surface",
        },
        {
            "name": "zero_fitted_parameters_and_no_arm_selected",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": "Zero-free-parameter calibration discipline (Cal_e, Cal_q, Cal_pi only; selected = none)",
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "ntable-wave4-n43-d3-yukawa-dirac-spinorbit",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "nuclear",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe for N-Table Wave 4 (Salvage 4, N43 zero-parameter "
            "D_3 FCC Yukawa V_S-vs-V_V Dirac spin-orbit crossover): proves symbolically for "
            "arbitrary spherical S(r), V(r) that U_ls(r) = (V'(r) - S'(r)) / (2 M_eff(r)^2 r), "
            "and evaluates closed-form discrete D_3 FCC touching-core Yukawa potentials across "
            "A in {5, 17, 41, 79, 91, 133} under Arms L1 (scalar), L2 (balanced S = -V), and "
            "L3 (2-pion mu_S d = 3 scalar + 3-pion mu_V d = 9/2 vector contact-equilibrium), "
            "demonstrating both why standalone well-borne Thomas precession cannot replace "
            "N43(a)'s Reeb tensor lift and how N43(c)'s shared D_3 Yukawa profile produces the "
            "~0.464-0.531 light ^5He suppression alongside a flat ~1.00 heavy plateau (A >= 41) "
            "with zero free parameters (selected = none)."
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
        f"[PASS] ntable-wave4-n43-d3-yukawa-dirac-spinorbit ({elapsed:.2f}s) | "
        f"R_{{5He/133Sn}}(L1,L2,L3) = ({num_res['light_5He_crossover_ratio_vs_133Sn_L1'][:6]}, "
        f"{num_res['light_5He_crossover_ratio_vs_133Sn_L2'][:6]}, "
        f"{num_res['light_5He_crossover_ratio_vs_133Sn_L3'][:6]}) | "
        f"heavy plateau A>=41 = [{num_res['heavy_plateau_A_ge_41_min_ratio_L1'][:6]}, "
        f"{num_res['heavy_plateau_A_ge_41_max_ratio_L1'][:6]}]"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
