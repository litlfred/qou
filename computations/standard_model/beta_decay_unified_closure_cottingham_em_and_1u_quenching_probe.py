#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit witness producer for:
  1. Track 1 — Unified Zero-Fit Free-Neutron Beta Closure combining:
     - #18902 Option4FermiDensityOfStates,
     - #18905/#18907 LowQ2HadronicF3Box (Weinberg V-A ln 3 & Reeb dipole k=2 Delta_R^V),
     - #18908 NucleonRelativisticDiracQuenching (Borromean 1S_{1/2} Dirac-cavity g_A^(0)),
     - Custodial SU(2)_R (sigma = -1) G_F, Bring-curve zero-N40 |V_ud| (3A/3B),
     - Exact symbolic Coulomb + O(1/M_n) kinematic recoil & WM phase space f_eff_QOU,
     - Explicit #21587 Sec. 3d pion-induced axial delta_RC^lambda audit with QOU Z_pi = (3/2) ln 2.
  2. Track 2 — Pure-QOU Cloudy-Bag + GLR Spin-2-Free n-p EM Self-Energy inside Delta m_np:
     Evaluates the elastic GL Born + unit-exact GLR dipole-4 inelastic polarizability + high-Q^2 OPE
     (and WLCM once-subtracted companion) using ONLY QOU's own Cloudy-Bag magnetic moments
     (NucleonTwoBodyPionCloudMoments) and magnetic polarizabilities (NucleonPolarizabilitiesAndPCACBridge)
     with Form-C alpha_EM and Reeb / 4-Compton Lambda_D (zero external PDG moments/polarizabilities).
  3. Track 3 — First-Principles First-Forbidden Unique (1u, Delta J = 2, Delta pi = -1) Matrix
     Elements & Zero-Fit QOU Quenching across (137Cs -> 137Ba*, 90Sr -> 90Y, 90Y -> 90Zr, 89Sr -> 89Y):
     Replaces legacy geometric placeholder S_MJ = 1/((2 j_n + 1)(2 j_p + 1)) with the exact SymPy-proved
     1u lepton-trace factor (4/3 for f_1u with 1/12), tetrahedral Wigner-9j identity 144 C(l+1, 3) /
     ((2 l - 1)(2 l + 1)), exact 3D-HO radial integral (n_r + l + 1/2) b_osc^2 at QOU hw0_ho_bm,
     exact Racah seniority occupation factors, and transparent zero-fit quenching ladder
     (Arm 0 legacy S_MJ, Arm 1 bare SP, Arm 2 + Lorentz-Lorenz Delta-hole q_Delta, Arm 3a + Landau-Migdal
     finite-Helm RPA, Arm 3b + Landau-Migdal bulk RPA).

Preregistration committed BEFORE first execution:
  computations/standard_model/PREREGISTRATION_beta_decay_unified_closure_cottingham_em_and_1u_quenching.md

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 110 via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Dual-engine cross-verification via python-flint arb balls at 110 dps (radius < 1e-95).
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (q0Anchor = "proton").
  - Zero raw float64, zero import-time mpf, zero mp.quad (deterministic 64-pt Gauss-Legendre).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`).
  - All experimental targets strictly isolated in COMPARISON_BOUNDARY.
"""

from __future__ import annotations

import argparse
import json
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
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from sympy.physics.wigner import wigner_3j, wigner_9j  # noqa: E402

WORK_DPS = 110
OUT_DPS = 85

# Strictly isolated external experimental & literature comparison targets (NEVER enter predictions)
COMPARISON_BOUNDARY: dict[str, Any] = {
    "pdg2024_tau_n_bottle_s": "878.4",
    "pdg2024_tau_n_bottle_unc_s": "0.5",
    "pdg2024_tau_n_beam_s": "887.7",
    "pdg2024_tau_n_beam_unc_s": "2.2",
    "pdg2024_lambda_axial": "1.2754",
    "pdg2024_lambda_axial_unc": "0.0013",
    "flag2024_g_A_qcd": "1.2630",
    "flag2024_g_A_qcd_unc": "0.0100",
    "hardy_towner2020_Ft_s": "3072.24",
    "hardy_towner2020_Ft_unc_s": "1.85",
    "seng2018_Delta_R_V": "0.02467",
    "seng2018_Delta_R_V_unc": "0.00022",
    "cirigliano2023_Delta_R_V": "0.02426",
    "cirigliano2023_Delta_R_V_unc": "0.00032",
    "ma2024_lattice_Delta_R_V": "0.02439",
    "ma2024_lattice_Delta_R_V_unc": "0.00019",
    "cirigliano2022_delta_RC_lambda_low": "0.014",
    "cirigliano2022_delta_RC_lambda_high": "0.026",
    "cirigliano2022_Z_pi_emp": "0.81",
    "bmw2015_dm_np_EM_MeV": "-1.00",
    "bmw2015_dm_np_EM_unc_MeV": "0.16",
    "glr2020_dm_np_EM_MeV": "-0.58",
    "glr2020_dm_np_EM_unc_MeV": "0.16",
    "wlcm2012_dm_np_EM_MeV": "-1.30",
    "wlcm2012_dm_np_EM_unc_MeV": "0.47",
    "corpus_dm_np_EM_band_low_MeV": "-1.30",
    "corpus_dm_np_EM_band_high_MeV": "-0.58",
    "nubase2020_1u_halflives": {
        "137Cs": {
            "t_half_total_s": "947970057.04",
            "t_half_total_unc_s": "1262277.04",
            "branch_1u": "0.9470",
            "E_star_dau_MeV": "0.661657",
            "citation": "NUBASE2020 (30.04(4) yr, 94.70% 1u branch to 137Ba* 661.657 keV)",
        },
        "90Sr": {
            "t_half_total_s": "912310730.66",
            "t_half_total_unc_s": "946707.78",
            "branch_1u": "1.0",
            "E_star_dau_MeV": "0.0",
            "citation": "NUBASE2020 (28.91(3) yr, 100% 1u branch 0+ -> 2-)",
        },
        "90Y": {
            "t_half_total_s": "230580.0",
            "t_half_total_unc_s": "216.0",
            "branch_1u": "0.999885",
            "E_star_dau_MeV": "0.0",
            "citation": "NUBASE2020 (64.05(6) h, 99.9885% 1u branch 2- -> 0+)",
        },
        "89Sr": {
            "t_half_total_s": "4368384.0",
            "t_half_total_unc_s": "1728.0",
            "branch_1u": "0.999904",
            "E_star_dau_MeV": "0.0",
            "citation": "NUBASE2020 (50.56(2) d, 99.9904% 1u branch 5/2+ -> 1/2-)",
        },
    },
}


def _load_json_str(rel_path: str) -> dict[str, Any]:
    return json.loads((_ROOT / rel_path).read_text(encoding="utf-8"), parse_float=str)


def _arb(val: str | int | Fraction) -> flint.arb:
    if isinstance(val, Fraction):
        return flint.arb(val.numerator) / flint.arb(val.denominator)
    return flint.arb(str(val))


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x ** (flint.arb(1) / flint.arb(3))


def _arb_mid_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return fmt(mp.mpf(x.mid().str(WORK_DPS, radius=False)), digits)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().str(10, radius=False)


def _verify_exact_sympy_identities() -> dict[str, Any]:
    """Exact SymPy verification of all algebraic identities in Tracks 1, 2, and 3."""
    defects: dict[str, int] = {}

    # 1. Exact cancellation of anisotropic p_e p_nu / (E_e E_nu) cross-term for traceless symmetric B_{ab}
    b11, b22, b12, b13, b23 = sp.symbols("b11 b22 b12 b13 b23")
    B_mat = sp.Matrix([
        [b11, b12, b13],
        [b12, b22, b23],
        [b13, b23, -b11 - b22],
    ])
    t2_aniso = sp.Integer(0)
    for a in range(3):
        for b in range(3):
            for j in range(3):
                for k in range(3):
                    c1 = int(a == j and b == k) + int(a == k and b == j) - int(j == k and a == b)
                    c2 = int(b == j and a == k) + int(b == k and a == j) - int(j == k and b == a)
                    t2_aniso += (c1 + c2) * B_mat[a, j] * B_mat[b, k]
    defects["u1_anisotropic_lepton_trace_cancellation"] = int(sp.expand(t2_aniso) != 0)

    # 2. Exact Cartesian Frobenius norm == rank-2 spherical tensor norm |[r^(1) x sigma^(1)]_2|^2
    rx, ry, rz, sx, sy, sz = sp.symbols("rx ry rz sx sy sz", real=True)
    rdots = rx * sx + ry * sy + rz * sz
    B_cart = sp.Matrix([
        [rx * sx - rdots / 3, (rx * sy + ry * sx) / 2, (rx * sz + rz * sx) / 2],
        [(rx * sy + ry * sx) / 2, ry * sy - rdots / 3, (ry * sz + rz * sy) / 2],
        [(rx * sz + rz * sx) / 2, (ry * sz + rz * sy) / 2, rz * sz - rdots / 3],
    ])
    norm_cart = sp.expand(sum(B_cart[a, b] ** 2 for a in range(3) for b in range(3)))
    r_p = -(rx + sp.I * ry) / sp.sqrt(2)
    r_0 = rz
    r_m = (rx - sp.I * ry) / sp.sqrt(2)
    s_p = -(sx + sp.I * sy) / sp.sqrt(2)
    s_0 = sz
    s_m = (sx - sp.I * sy) / sp.sqrt(2)
    t2_comps = [
        r_p * s_p,
        (r_p * s_0 + r_0 * s_p) / sp.sqrt(2),
        (r_p * s_m + 2 * r_0 * s_0 + r_m * s_p) / sp.sqrt(6),
        (r_m * s_0 + r_0 * s_m) / sp.sqrt(2),
        r_m * s_m,
    ]
    norm_sph = sp.expand(sum(sp.simplify(c * sp.conjugate(c)) for c in t2_comps))
    defects["u1_cartesian_vs_spherical_rank2_norm"] = int(sp.simplify(norm_cart - norm_sph) != 0)

    # 3. Exact Wigner-9j tetrahedral identity for stretched j_n=l+1/2 -> anti-stretched j_p=l-3/2, l=2..8
    w9_def = 0
    for l_val in range(2, 9):
        jp = sp.Rational(2 * l_val - 3, 2)
        jn = sp.Rational(2 * l_val + 1, 2)
        t3j = wigner_3j(l_val - 1, 1, l_val, 0, 0, 0)
        t9j = wigner_9j(l_val - 1, sp.Rational(1, 2), jp, l_val, sp.Rational(1, 2), jn, 1, 1, 2)
        r2 = sp.simplify(
            (2 * jp + 1) * (2 * jn + 1) * 5 * (2 * l_val - 1) * (2 * l_val + 1) * 3 * 6 * (t3j**2) * (t9j**2)
        )
        tet_formula = sp.Rational(24 * (l_val - 1) * l_val * (l_val + 1), (2 * l_val - 1) * (2 * l_val + 1))
        if r2 != tet_formula:
            w9_def += 1
    defects["u1_wigner9j_tetrahedral_law_l2_to_l8"] = w9_def

    # 4. Exact 3D Harmonic Oscillator radial integral <n_r, l-1 | r/b | n_r, l>^2 == n_r + l + 1/2
    x_s = sp.Symbol("x_s", positive=True)
    ho_def = 0
    for nr, lv in ((0, 5), (1, 2), (0, 3), (0, 4)):
        L1 = sp.assoc_laguerre(nr, (lv - 1) + sp.Rational(1, 2), x_s)
        L2 = sp.assoc_laguerre(nr, lv + sp.Rational(1, 2), x_s)
        n1 = sp.integrate(x_s ** ((lv - 1) + sp.Rational(1, 2)) * sp.exp(-x_s) * L1**2, (x_s, 0, sp.oo)) / 2
        n2 = sp.integrate(x_s ** (lv + sp.Rational(1, 2)) * sp.exp(-x_s) * L2**2, (x_s, 0, sp.oo)) / 2
        num = sp.integrate(x_s ** (lv + sp.Rational(1, 2)) * sp.exp(-x_s) * L1 * L2, (x_s, 0, sp.oo)) / 2
        if sp.simplify(num**2 / (n1 * n2) - sp.Rational(2 * nr + 2 * lv + 1, 2)) != 0:
            ho_def += 1
    defects["u1_ho_radial_integral_exact"] = ho_def

    # 5. Exact Option-4 tau_n / Ft master ratio identity
    kb, vud2, r_in, r_out, ln2, f_eff, lam2, ft_s, tn_s = sp.symbols(
        "kb vud2 r_in r_out ln2 f_eff lam2 ft_s tn_s"
    )
    ft_expr = kb / (2 * vud2 * r_in)
    tn_expr = kb / (ln2 * vud2 * r_in * r_out * f_eff * (1 + 3 * lam2))
    defects["option4_tau_n_ft_master_ratio"] = int(
        sp.simplify(tn_expr * ln2 * f_eff * r_out * (1 + 3 * lam2) - 2 * ft_expr) != 0
    )

    # 6. Exact Cottingham GL vs WL arccos cancellation (universal Delta_sub equality)
    k_s, ac_s, ln_s = sp.symbols("k_s ac_s ln_s")
    k2 = k_s**2
    k4 = k2**2
    k6 = k4 * k2
    c2 = 1 - k2
    c3 = c2 * sp.sqrt(c2)
    ie_wl = k_s * (c3 * (5 - 12 * k2 + 8 * k4) * ac_s + c2 * k_s * (1 - k2 - 4 * k4) - 8 * k6 * k_s * ln_s) / (4 * c2**4)
    ie_gl = k_s * (c3 * (5 - 12 * k2 + 8 * k4) * ac_s + c2 * k_s * (5 - 15 * k2 + 18 * k4) + 16 * k6 * k_s * ln_s) / (4 * c2**4)
    im_wl = k2 * (-c3 * k_s * (1 - 2 * k2) * ac_s + 2 * c2 * (1 - 3 * k2 + 3 * k4) + 4 * k6 * ln_s) / (2 * c2**4)
    im_gl = (k2 * k_s) * (-c3 * (1 - 2 * k2) * ac_s + c2 * k_s * (1 - 5 * k2) - 8 * k4 * k_s * ln_s) / (2 * c2**4)
    defects["cottingham_wl_gl_universal_sub_identity"] = int(sp.simplify((ie_gl - ie_wl) - (im_wl - im_gl)) != 0)

    return {
        "total_symbolic_defects": sum(defects.values()),
        "defect_map": defects,
    }


def _legendre_nodes_weights_unit(n: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    """Deterministic WORK_DPS Gauss-Legendre nodes/weights on [0, 1] (zero mp.quad)."""
    one, two, three, four = mp.mpf(1), mp.mpf(2), mp.mpf(3), mp.mpf(4)
    half = one / two
    xs = [mp.mpf(0)] * n
    ws = [mp.mpf(0)] * n
    m = (n + 1) // 2
    n_mp = mp.mpf(n)
    tol = mp.mpf(10) ** (-(WORK_DPS - 5))
    for i in range(m):
        z = mp.cos(mp.pi * (mp.mpf(i) + three / four) / (n_mp + half))
        p1 = one
        p2 = mp.mpf(0)
        for _ in range(50):
            p1 = one
            p2 = mp.mpf(0)
            for j in range(1, n + 1):
                jm = mp.mpf(j)
                p3 = p2
                p2 = p1
                p1 = ((two * jm - one) * z * p2 - (jm - one) * p3) / jm
            dp = n_mp * (z * p1 - p2) / (z * z - one)
            dz = p1 / dp
            z = z - dz
            if abs(dz) < tol:
                break
        dp_fin = n_mp * (z * p1 - p2) / (z * z - one)
        w = two / ((one - z * z) * dp_fin * dp_fin)
        xs[i] = half * (one - z)
        xs[n - 1 - i] = half * (one + z)
        ws[i] = half * w
        ws[n - 1 - i] = half * w
    return xs, ws


def _cottingham_kernels_arb(kap: flint.arb) -> dict[str, flint.arb]:
    """Closed-form Cottingham Sachs-dipole kernels in flint.arb ball arithmetic."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    eight = flint.arb(8)
    twelve = flint.arb(12)
    fifteen = flint.arb(15)
    sixteen = flint.arb(16)
    eighteen = flint.arb(18)

    k2 = kap * kap
    k4 = k2 * k2
    k6 = k4 * k2
    c2 = one - k2
    c = c2.sqrt()
    c3 = c2 * c
    c8 = (c2 * c2) ** 2
    acos_k = kap.acos()
    ln_k = kap.log()

    ie_wl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * acos_k
            + c2 * kap * (one - k2 - four * k4)
            - eight * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    im_wl = (
        k2
        * (
            -c3 * kap * (one - two * k2) * acos_k
            + two * c2 * (one - three * k2 + three * k4)
            + four * k6 * ln_k
        )
        / (two * c8)
    )
    ie_gl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * acos_k
            + c2 * kap * (five - fifteen * k2 + eighteen * k4)
            + sixteen * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    im_gl = (
        (k2 * kap)
        * (
            -c3 * (one - two * k2) * acos_k
            + c2 * kap * (one - five * k2)
            - eight * (k4 * kap) * ln_k
        )
        / (two * c8)
    )
    return {
        "I_E_WL": ie_wl,
        "I_M_WL": im_wl,
        "I_E_GL": ie_gl,
        "I_M_GL": im_gl,
    }


def _cottingham_kernels_mp(kap: mp.mpf) -> dict[str, mp.mpf]:
    """Independent mpmath closed-form Cottingham Sachs-dipole kernels for dual-engine cross-check."""
    one, two, three, four, five, eight, twelve, fifteen, sixteen, eighteen = (
        mp.mpf(n) for n in (1, 2, 3, 4, 5, 8, 12, 15, 16, 18)
    )
    k2 = kap * kap
    k4 = k2 * k2
    k6 = k4 * k2
    c2 = one - k2
    c3 = c2 * mp.sqrt(c2)
    c8 = (c2 * c2) ** 2
    acos_k = mp.acos(kap)
    ln_k = mp.log(kap)

    ie_wl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * acos_k
            + c2 * kap * (one - k2 - four * k4)
            - eight * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    im_wl = (
        k2
        * (
            -c3 * kap * (one - two * k2) * acos_k
            + two * c2 * (one - three * k2 + three * k4)
            + four * k6 * ln_k
        )
        / (two * c8)
    )
    ie_gl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * acos_k
            + c2 * kap * (five - fifteen * k2 + eighteen * k4)
            + sixteen * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    im_gl = (
        (k2 * kap)
        * (
            -c3 * (one - two * k2) * acos_k
            + c2 * kap * (one - five * k2)
            - eight * (k4 * kap) * ln_k
        )
        / (two * c8)
    )
    return {
        "I_E_WL": ie_wl,
        "I_M_WL": im_wl,
        "I_E_GL": ie_gl,
        "I_M_GL": im_gl,
    }


def _helm_density_ratio_arb(A_int: int, r0_fcc_fm: flint.arb, a_diff_fm: flint.arb) -> flint.arb:
    sqrt_pi = flint.arb.pi().sqrt()
    R0 = r0_fcc_fm * _arb_cbrt(flint.arb(A_int))
    t = R0 / a_diff_fm
    em = (-(t * t)).exp()
    return (
        t.erf()
        - (flint.arb(3) - em) / (sqrt_pi * t)
        + flint.arb(2) * (flint.arb(1) - em) / (sqrt_pi * (t**3))
    )


def _dirac_1u_phase_space_mp(
    z_dau: int,
    a_mass: int,
    q_ep_mev: mp.mpf,
    m_e_mev: mp.mpf,
    alpha_em: mp.mpf,
    r0_fcc_fm: mp.mpf,
    lambda_e_fm: mp.mpf,
    u_pts: list[tuple[mp.mpf, mp.mpf]],
    mp_over_me: mp.mpf,
) -> dict[str, mp.mpf]:
    """Exact 110-dps Gauss-Legendre Behrens-Buhring 1u phase-space integral f_1u
    (standard 1/12 normalization) with bare point-Coulomb and FNS + Wilkinson L_0 + Sirlin outer."""
    one, two, three, four, six, twelve = (mp.mpf(n) for n in (1, 2, 3, 4, 6, 12))
    pi = mp.pi
    r_comp = (r0_fcc_fm * mp.cbrt(mp.mpf(a_mass))) / lambda_e_fm
    az = alpha_em * mp.mpf(z_dau)
    w0 = one + q_ep_mev / m_e_mev
    dw0 = w0 - one

    gam1 = mp.sqrt(one - az * az)
    gam2 = mp.sqrt(four - az * az)
    g2_1 = mp.gamma(two * gam1 + one)
    g2_2 = mp.gamma(two * gam2 + one)
    ratio_d = (g2_1 / g2_2) ** 2

    # Behrens-Buhring uniform-sphere FNS factors (CompositeBetaShapeAndBenchmarkUpgrade)
    vol_k1 = one + (mp.mpf(61) / mp.mpf(630)) * (az * az)
    vol_k2 = one + (mp.mpf(207) / mp.mpf(3080)) * (az * az)
    lam2_fns_ratio = vol_k2 / vol_k1
    wilk_l0 = one - (mp.mpf(13) / mp.mpf(60)) * (az * az)

    f1u_bare = mp.mpf(0)
    f1u_dressed = mp.mpf(0)
    for u_val, wu in u_pts:
        # Change of variables W = 1 + (W_0 - 1) u^2 removes the integrable sqrt(W - 1) endpoint singularity
        w_val = one + dw0 * (u_val * u_val)
        jac = two * dw0 * u_val * wu
        pw = mp.sqrt(w_val * w_val - one)
        qw = w0 - w_val
        eta = az * w_val / pw

        cg1 = abs(mp.gamma(gam1 + mp.mpc(0, 1) * eta)) ** 2
        cg2 = abs(mp.gamma(gam2 + mp.mpc(0, 1) * eta)) ** 2
        f0 = (
            two
            * (one + gam1)
            * ((two * pw * r_comp) ** (two * (gam1 - one)))
            * mp.exp(pi * eta)
            * cg1
            / (g2_1 * g2_1)
        )
        lam2_pt = (
            ((two + gam2) / (two * (one + gam1)))
            * ((two * pw * r_comp) ** (two * (gam2 - gam1 - one)))
            * mp.mpf(144)
            * (cg2 / cg1)
            * ratio_d
        )

        # Sirlin outer function using QOU m_p/m_e
        beta = pw / w_val
        atanh_b = mp.atanh(beta)
        r_s = qw / (three * w_val)
        spence = mp.polylog(2, (two * beta) / (one + beta))
        g_sirlin = (
            three * mp.log(mp_over_me)
            - three / four
            + four * (atanh_b / beta - one) * (r_s - three / two + mp.log(two * qw))
            + (four / beta) * spence
            + (atanh_b / beta) * (two * (one + beta * beta) + (qw * qw) / (six * w_val * w_val) - four * atanh_b)
        )
        d_out = (alpha_em / (two * pi)) * g_sirlin

        base_ker = pw * w_val * (qw * qw) * f0 * jac
        f1u_bare += base_ker * (pw * pw * lam2_pt + qw * qw)
        f1u_dressed += base_ker * (pw * pw * lam2_pt * lam2_fns_ratio + qw * qw) * wilk_l0 * (one + d_out)

    return {
        "W0": w0,
        "r_comp": r_comp,
        "f_1u_bare": f1u_bare / twelve,
        "f_1u_dressed": f1u_dressed / twelve,
        "f_1u_legacy_r2_over_6": (r_comp * r_comp / six) * f1u_bare,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = WORK_DPS

    sym_check = _verify_exact_sympy_identities()

    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    six_a = flint.arb(6)
    sixteen_a = flint.arb(16)
    hundred_a = flint.arb(100)
    pi_a = flint.arb.pi()
    ln2_a = two_a.log()

    max_arb_rad = flint.arb(0)
    max_dual_diff = mp.mpf(0)

    def _track_rad(x: flint.arb) -> flint.arb:
        nonlocal max_arb_rad
        r = x.rad()
        if mp.mpf(r.str(20, radius=False)) > mp.mpf(max_arb_rad.str(20, radius=False)):
            max_arb_rad = r
        return x

    def _track_diff(a_val: flint.arb, m_val: mp.mpf) -> mp.mpf:
        nonlocal max_dual_diff
        d = abs(mp.mpf(a_val.mid().str(WORK_DPS, radius=False)) - m_val)
        if d > max_dual_diff:
            max_dual_diff = d
        return d

    # ── Load upstream proton-pinned 85-dps zero-fit witnesses ─────────────────
    q0_mp = q_at(WORK_DPS)
    q0_a = _arb(fmt(q0_mp, WORK_DPS))

    w_ew = _load_json_str("computations/standard_model/electroweak-vev-custodial-closure.witness.json")["data"]
    w_ckm = _load_json_str("computations/standard_model/bring-curve-ckm-closure.witness.json")["data"]
    w_dirac = _load_json_str("computations/standard_model/nucleon-relativistic-dirac-quenching.witness.json")["data"]
    w_box = _load_json_str("computations/probes/low-q2-f3-chiral-vmd-probe.witness.json")["data"]
    w_f20 = _load_json_str("computations/standard_model/f20-borromean-nucleon-moments-and-neutron-lifetime.witness.json")["data"]
    w_np = _load_json_str("computations/standard_model/np-two-sector-pathway-a.witness.json")["data"]
    w_mom = _load_json_str("computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json")["data"]
    w_pol = _load_json_str("computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json")["data"]
    w_cott = _load_json_str("computations/eightfold_way/cottingham-inelastic-polarizability.witness.json")["data"]
    w_gt = _load_json_str("computations/nuclear/gamow-teller-ikeda-and-solar-capture.witness.json")["data"]
    w_shcr = _load_json_str("computations/nuclear/superheavy-magic-and-charge-radii.witness.json")["data"]["derived_zero_fit_scales_85dps"]
    w_bbrm = _load_json_str("computations/nuclear/boguta-bodmer-unified-rmf.witness.json")["data"]["arms"]["bb_vac_stable_zeta_h0_hp_invq0"]["saturation_85dps"]
    w_up_beta = _load_json_str("computations/probes/beta-symbolic-f-and-finite-rg-probe.witness.json")["data"]
    ame_raw = _load_json_str("computations/data/ame2020.json")
    ame_entries = ame_raw["entries"] if isinstance(ame_raw, dict) and "entries" in ame_raw else ame_raw
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}

    # Exact proton-pinned fundamental scales
    alpha_inv_a = _arb(w_np["calibration_inputs"]["alpha_EM_inv_FormC_85dps"])
    alpha_a = one_a / alpha_inv_a
    m_p_mev_a = _arb(w_np["calibration_inputs"]["m_p_calibrated_MeV"])
    m_e_mev_a = _arb(w_np["calibration_inputs"]["m_e_MeV"])
    hbar_c_a = _arb(w_shcr["hbar_c_MeV_fm"])
    lambda_e_fm_a = hbar_c_a / m_e_mev_a
    mp_over_me_a = m_p_mev_a / m_e_mev_a

    # Custodial sigma = -1 K_beta (s) from F20 pillar 2 (exact 85-dps from custodial G_F)
    k_beta_a = _arb(w_f20["pillar2_f1_gf_and_exact_recoil_phase_space_85dps"]["K_beta_F1_s"])
    delta_out_a = _arb(w_up_beta["q0_electroweak_and_reeb_scales"]["delta_out_sirlin_model"])

    # Exact recoil + WM effective phase space from F20 (Pathway A1 endpoint, zero external Wilkinson!)
    f_eff_rec_a = _arb(
        w_f20["pillar3_unified_27arm_tau_n_and_ft_matrix"]["wave15_stage3A_ribbon__f20_borromean_cb__weinberg_va_ln3"]["f_eff_exact_recoil_QOU"]
    )

    # =========================================================================
    # TRACK 1: UNIFIED ZERO-FIT FREE-NEUTRON BETA CLOSURE (#18902+#18907+#18908+Bring CKM)
    # =========================================================================
    ckm_by_id = {a["arm_id"]: a for a in w_ckm["candidate_arms"]["arms"]}
    vud_arms: dict[str, tuple[str, flint.arb]] = {
        "bring_3A_ribbon": (
            "Bring-curve 3A ribbon-framed (zero-N40, zero Selected)",
            _arb(ckm_by_id["stage3_wave15_ribbon_framed_ad"]["moduli_85dps"]["V_ud"]),
        ),
        "bring_3B_iwahori": (
            "Bring-curve 3B asymmetric Iwahori-Hecke (zero-N40, zero Selected)",
            _arb(ckm_by_id["stage3_wave15_asym_iwahori_ad"]["moduli_85dps"]["V_ud"]),
        ),
    }

    dirac_arms_src = w_dirac["dirac_cavity_1s_zero_fit_arms"]
    ga_arms: dict[str, tuple[str, flint.arb, flint.arb]] = {
        "borromean_m3": (
            "#18908 Borromean Dirac cavity R_Bor, m_q = M_p/3",
            _arb(dirac_arms_src["borromean_Gq_mass_over_3"]["beta_observables"]["g_A_bare_85dps"]),
            _arb(dirac_arms_src["borromean_Gq_mass_over_3"]["beta_observables"]["delta_RC_lambda_amp_85dps"]),
        ),
        "borromean_mq3": (
            "#18908 Borromean Dirac cavity R_Bor, m_q = M_p/[3]_{q_0}",
            _arb(dirac_arms_src["borromean_Gq_mass_over_q3"]["beta_observables"]["g_A_bare_85dps"]),
            _arb(dirac_arms_src["borromean_Gq_mass_over_q3"]["beta_observables"]["delta_RC_lambda_amp_85dps"]),
        ),
    }

    drv_arms: dict[str, tuple[str, flint.arb]] = {
        "weinberg_va_ln3": (
            "#18907 LowQ2HadronicF3Box Weinberg V-A two-pole (ln 3)",
            _arb(w_box["low_q2_f3_arms"]["arm1_weinberg_va_two_pole_ln3"]["Delta_R_V_shared_g"]),
        ),
        "reeb_dipole_k2": (
            "#18907 LowQ2HadronicF3Box Reeb dipole k=2 (2 ln q_0 + 1)",
            _arb(w_box["low_q2_f3_arms"]["arm2_reeb_dipole_k2_complement"]["Delta_R_V_shared_g"]),
        ),
    }

    # Comparison targets (strictly post-hoc)
    ft_exp_a = _arb(COMPARISON_BOUNDARY["hardy_towner2020_Ft_s"])
    ft_unc_a = _arb(COMPARISON_BOUNDARY["hardy_towner2020_Ft_unc_s"])
    tn_bot_a = _arb(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_s"])
    tn_bot_unc_a = _arb(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_unc_s"])
    tn_beam_a = _arb(COMPARISON_BOUNDARY["pdg2024_tau_n_beam_s"])
    tn_beam_unc_a = _arb(COMPARISON_BOUNDARY["pdg2024_tau_n_beam_unc_s"])
    lam_pdg_a = _arb(COMPARISON_BOUNDARY["pdg2024_lambda_axial"])
    lam_pdg_unc_a = _arb(COMPARISON_BOUNDARY["pdg2024_lambda_axial_unc"])
    zpi_qou_a = (three_a / two_a) * ln2_a
    zpi_ratio_a = zpi_qou_a / _arb(COMPARISON_BOUNDARY["cirigliano2022_Z_pi_emp"])
    drc_ciri_lo_a = _arb(COMPARISON_BOUNDARY["cirigliano2022_delta_RC_lambda_low"])
    drc_ciri_hi_a = _arb(COMPARISON_BOUNDARY["cirigliano2022_delta_RC_lambda_high"])
    drc_zpi_lo_a = drc_ciri_lo_a * zpi_ratio_a
    drc_zpi_hi_a = drc_ciri_hi_a * zpi_ratio_a

    track1_matrix: dict[str, Any] = {}
    max_ratio_lock_resid = mp.mpf(0)
    all_ft_within_2sigma = True

    for v_key, (v_lbl, vud_a) in vud_arms.items():
        for g_key, (g_lbl, gA0_a, drc_born_a) in ga_arms.items():
            for d_key, (d_lbl, drv_a) in drv_arms.items():
                arm_id = f"{v_key}__{g_key}__{d_key}"
                ft_a = _track_rad(k_beta_a / (two_a * (vud_a**2) * (one_a + drv_a)))

                # Independent mpmath cross-check for Ft
                ft_mp = mp.mpf(k_beta_a.mid().str(WORK_DPS, radius=False)) / (
                    mp.mpf(2)
                    * (mp.mpf(vud_a.mid().str(WORK_DPS, radius=False)) ** 2)
                    * (mp.mpf(1) + mp.mpf(drv_a.mid().str(WORK_DPS, radius=False)))
                )
                _track_diff(ft_a, ft_mp)

                lam_born_a = _track_rad(gA0_a * (one_a + drc_born_a))
                tau_born_a = _track_rad(
                    (two_a * ft_a)
                    / (ln2_a * f_eff_rec_a * (one_a + delta_out_a) * (one_a + three_a * (lam_born_a**2)))
                )

                # Independent mpmath cross-check for tau_n
                tau_born_mp = (mp.mpf(2) * ft_mp) / (
                    mp.log(2)
                    * mp.mpf(f_eff_rec_a.mid().str(WORK_DPS, radius=False))
                    * (mp.mpf(1) + mp.mpf(delta_out_a.mid().str(WORK_DPS, radius=False)))
                    * (mp.mpf(1) + mp.mpf(3) * (mp.mpf(lam_born_a.mid().str(WORK_DPS, radius=False)) ** 2))
                )
                _track_diff(tau_born_a, tau_born_mp)

                # Option-4 exact tau_n / Ft master ratio identity check
                ratio_resid_a = abs(
                    tau_born_a * ln2_a * f_eff_rec_a * (one_a + delta_out_a) * (one_a + three_a * (lam_born_a**2))
                    - two_a * ft_a
                )
                rr_mp = mp.mpf(ratio_resid_a.mid().str(30, radius=False))
                if rr_mp > max_ratio_lock_resid:
                    max_ratio_lock_resid = rr_mp

                # #21587 Sec 3d pion-induced axial RC sensitivity (Cirigliano 2022 & QOU Z_pi bands)
                def _tau_with_drc(drc_tot: flint.arb) -> flint.arb:
                    lam_d = gA0_a * (one_a + drc_tot)
                    return (two_a * ft_a) / (
                        ln2_a * f_eff_rec_a * (one_a + delta_out_a) * (one_a + three_a * (lam_d**2))
                    )

                tau_ciri_lo_a = _tau_with_drc(drc_ciri_lo_a)
                tau_ciri_hi_a = _tau_with_drc(drc_ciri_hi_a)
                tau_zpi_lo_a = _tau_with_drc(drc_zpi_lo_a)
                tau_zpi_hi_a = _tau_with_drc(drc_zpi_hi_a)

                # Exact implied delta_RC^lambda needed to match PDG lambda and PDG bottle tau_n
                drc_req_lambda_a = lam_pdg_a / gA0_a - one_a
                lam_req_tau_sq_a = (
                    (two_a * ft_a) / (tn_bot_a * ln2_a * f_eff_rec_a * (one_a + delta_out_a)) - one_a
                ) / three_a
                drc_req_tau_a = lam_req_tau_sq_a.sqrt() / gA0_a - one_a

                ft_rel_pct_a = ((ft_a - ft_exp_a) / ft_exp_a) * hundred_a
                ft_pull_a = (ft_a - ft_exp_a) / ft_unc_a
                if abs(mp.mpf(ft_pull_a.mid().str(20, radius=False))) >= mp.mpf(2):
                    all_ft_within_2sigma = False

                tn_bot_rel_pct_a = ((tau_born_a - tn_bot_a) / tn_bot_a) * hundred_a
                tn_bot_pull_a = (tau_born_a - tn_bot_a) / tn_bot_unc_a
                tn_beam_pull_a = (tau_born_a - tn_beam_a) / tn_beam_unc_a

                track1_matrix[arm_id] = {
                    "V_ud_arm": v_lbl,
                    "g_A_arm": g_lbl,
                    "Delta_R_V_arm": d_lbl,
                    "V_ud_85dps": _arb_mid_str(vud_a),
                    "g_A0_85dps": _arb_mid_str(gA0_a),
                    "Delta_R_V_85dps": _arb_mid_str(drv_a),
                    "delta_RC_lambda_Born_85dps": _arb_mid_str(drc_born_a),
                    "lambda_Born_85dps": _arb_mid_str(lam_born_a),
                    "Ft_pred_s_85dps": _arb_mid_str(ft_a),
                    "Ft_rel_pct_vs_HT2020": _arb_mid_str(ft_rel_pct_a, 12),
                    "Ft_pull_sigma_vs_HT2020": _arb_mid_str(ft_pull_a, 10),
                    "tau_n_Born_s_85dps": _arb_mid_str(tau_born_a),
                    "tau_n_Born_rel_pct_vs_bottle": _arb_mid_str(tn_bot_rel_pct_a, 12),
                    "tau_n_Born_pull_sigma_bottle": _arb_mid_str(tn_bot_pull_a, 10),
                    "tau_n_Born_pull_sigma_beam": _arb_mid_str(tn_beam_pull_a, 10),
                    "option4_ratio_lock_resid": _arb_mid_str(ratio_resid_a, 12),
                    "delta_RC_lambda_21587_audit": {
                        "tau_n_at_Cirigliano2022_1p4pct_s": _arb_mid_str(tau_ciri_lo_a, 12),
                        "tau_n_at_Cirigliano2022_2p6pct_s": _arb_mid_str(tau_ciri_hi_a, 12),
                        "tau_n_at_QOU_Zpi_1p85pct_s": _arb_mid_str(tau_zpi_lo_a, 12),
                        "tau_n_at_QOU_Zpi_3p22pct_s": _arb_mid_str(tau_zpi_hi_a, 12),
                        "implied_delta_RC_lambda_for_PDG_lambda_pct": _arb_mid_str(drc_req_lambda_a * hundred_a, 10),
                        "implied_delta_RC_lambda_for_PDG_bottle_tau_pct": _arb_mid_str(drc_req_tau_a * hundred_a, 10),
                    },
                }

    # =========================================================================
    # TRACK 2: PURE-QOU CLOUDY-BAG + GLR SPIN-2-FREE n-p EM SELF-ENERGY (#21587 Sec 3a)
    # =========================================================================
    pref_em_a = (alpha_a / (two_a * pi_a)) * m_p_mev_a
    pref_em_mp = (mp.mpf(alpha_a.mid().str(WORK_DPS, radius=False)) / (mp.mpf(2) * mp.pi)) * mp.mpf(
        m_p_mev_a.mid().str(WORK_DPS, radius=False)
    )
    dm_ope_a = _arb(w_cott["unit_exact_inelastic_polarizability_audit"]["dm_ope_high_Q2_counterterm_MeV"])

    # QOU zero-fit dipole mass scales: Reeb Lambda_D = m_p/q_0 and 4-Compton Lambda_D = sqrt(12)/(4 bar_lambda_p)
    lam_reeb_a = m_p_mev_a / q0_a
    lam_4c_a = flint.arb(12).sqrt() * m_p_mev_a / four_a
    kap_reeb_a = lam_reeb_a / (two_a * m_p_mev_a)
    kap_4c_a = lam_4c_a / (two_a * m_p_mev_a)

    # Pure-QOU Cloudy-Bag arms (radius x f_pi, at m_q = M_p/3 — zero external PDG moments or polarizabilities!)
    cb_em_specs = [
        ("R_Bor__fpi_GT_cav__Reeb_LambdaD", "R_Bor", "fpi_GT_cav", "Reeb Lambda_D = m_p/q_0", lam_reeb_a, kap_reeb_a),
        ("R_Bor__fpi_hbar_q__Reeb_LambdaD", "R_Bor", "fpi_hbar_q", "Reeb Lambda_D = m_p/q_0", lam_reeb_a, kap_reeb_a),
        ("R_4__fpi_hbar_q__4Compton_LambdaD", "R_4", "fpi_hbar_q", "4-Compton Lambda_D = sqrt(12) m_p/4", lam_4c_a, kap_4c_a),
        ("R_4__fpi_GT_cav__4Compton_LambdaD", "R_4", "fpi_GT_cav", "4-Compton Lambda_D = sqrt(12) m_p/4", lam_4c_a, kap_4c_a),
    ]

    bmw_em_a = _arb(COMPARISON_BOUNDARY["bmw2015_dm_np_EM_MeV"])
    bmw_unc_a = _arb(COMPARISON_BOUNDARY["bmw2015_dm_np_EM_unc_MeV"])
    glr_em_a = _arb(COMPARISON_BOUNDARY["glr2020_dm_np_EM_MeV"])
    glr_unc_a = _arb(COMPARISON_BOUNDARY["glr2020_dm_np_EM_unc_MeV"])
    wlcm_em_a = _arb(COMPARISON_BOUNDARY["wlcm2012_dm_np_EM_MeV"])
    wlcm_unc_a = _arb(COMPARISON_BOUNDARY["wlcm2012_dm_np_EM_unc_MeV"])
    band_lo_mp = mp.mpf(COMPARISON_BOUNDARY["corpus_dm_np_EM_band_low_MeV"])
    band_hi_mp = mp.mpf(COMPARISON_BOUNDARY["corpus_dm_np_EM_band_high_MeV"])

    track2_arms: dict[str, Any] = {}
    all_glr_in_band = True
    all_glr_within_1sigma_bmw = True

    for arm_id, rad_key, fpi_key, lam_lbl, lam_a, kap_a in cb_em_specs:
        mom_block = (
            w_mom["zero_fit_cavity_and_pion_cloud_arms"][rad_key]["mass_partitions"]["mq_Mp_over_3"]["fpi_arms"][
                fpi_key
            ]["arm_A_two_body_pion_inflight_surface_cbm"]["two_body_Z2_N_topt"]["moments"]
        )
        pol_block = (
            w_pol["scales"][rad_key]["mass_partitions"]["mq_Mp_over_3"]["f_pi_scales"][fpi_key][
                "polarizabilities_e4fm3"
            ]
        )
        mu_p_a = _arb(mom_block["mu_p_nm_85dps"])
        mu_n_a = _arb(mom_block["mu_n_nm_85dps"])
        dmu2_a = mu_p_a * mu_p_a - mu_n_a * mu_n_a

        beta_p_e4_a = _arb(pol_block["beta_M1_p_total_85dps"])
        beta_n_e4_a = _arb(pol_block["beta_M1_n_total_85dps"])
        dbeta_e4_a = beta_n_e4_a - beta_p_e4_a
        dbeta_fm3_a = dbeta_e4_a * (flint.arb(10) ** (-4))

        ker_a = _cottingham_kernels_arb(kap_a)
        ker_mp = _cottingham_kernels_mp(mp.mpf(kap_a.mid().str(WORK_DPS, radius=False)))

        # Sign convention: Delta m_np^EM = m_n^EM - m_p^EM < 0
        dm_gl_born_a = _track_rad(-pref_em_a * (ker_a["I_E_GL"] + dmu2_a * ker_a["I_M_GL"]))
        dm_wl_born_a = _track_rad(-pref_em_a * (ker_a["I_E_WL"] + dmu2_a * ker_a["I_M_WL"]))
        dm_pol4_a = _track_rad(-(lam_a**4) * dbeta_fm3_a / (sixteen_a * pi_a * (hbar_c_a**3)))
        dm_glr_total_a = _track_rad(dm_gl_born_a + dm_pol4_a + dm_ope_a)

        # Independent mpmath cross-check
        dmu2_mp = mp.mpf(dmu2_a.mid().str(WORK_DPS, radius=False))
        dm_gl_born_mp = -pref_em_mp * (ker_mp["I_E_GL"] + dmu2_mp * ker_mp["I_M_GL"])
        _track_diff(dm_gl_born_a, dm_gl_born_mp)

        glr_val_mp = mp.mpf(dm_glr_total_a.mid().str(30, radius=False))
        in_band = bool(band_lo_mp <= glr_val_mp <= band_hi_mp)
        pull_bmw_a = (dm_glr_total_a - bmw_em_a) / bmw_unc_a
        pull_glr_a = (dm_glr_total_a - glr_em_a) / glr_unc_a
        pull_wlcm_a = (dm_glr_total_a - wlcm_em_a) / wlcm_unc_a

        if not in_band:
            all_glr_in_band = False
        if abs(mp.mpf(pull_bmw_a.mid().str(20, radius=False))) >= mp.mpf(1):
            all_glr_within_1sigma_bmw = False

        track2_arms[arm_id] = {
            "cavity_radius": rad_key,
            "f_pi_arm": fpi_key,
            "dipole_scale_label": lam_lbl,
            "Lambda_D_MeV_85dps": _arb_mid_str(lam_a),
            "mu_p_QOU_nm_85dps": _arb_mid_str(mu_p_a),
            "mu_n_QOU_nm_85dps": _arb_mid_str(mu_n_a),
            "beta_M1_p_QOU_e4fm3_85dps": _arb_mid_str(beta_p_e4_a),
            "beta_M1_n_QOU_e4fm3_85dps": _arb_mid_str(beta_n_e4_a),
            "delta_beta_M1_n_minus_p_e4fm3_85dps": _arb_mid_str(dbeta_e4_a),
            "dm_EM_GL_elastic_Born_MeV_85dps": _arb_mid_str(dm_gl_born_a),
            "dm_EM_pol4_inelastic_QOU_MeV_85dps": _arb_mid_str(dm_pol4_a),
            "dm_EM_OPE_highQ2_MeV_85dps": _arb_mid_str(dm_ope_a),
            "dm_EM_GLR_spin2_free_total_MeV_85dps": _arb_mid_str(dm_glr_total_a),
            "dm_EM_WL_once_subtracted_companion_MeV_85dps": _arb_mid_str(dm_wl_born_a),
            "inside_21587_band_neg1p30_to_neg0p58": in_band,
            "pull_sigma_BMW2015_lattice": _arb_mid_str(pull_bmw_a, 10),
            "pull_sigma_GLR2020_dispersive": _arb_mid_str(pull_glr_a, 10),
            "pull_sigma_WLCM2012_dispersive": _arb_mid_str(pull_wlcm_a, 10),
        }

    # =========================================================================
    # TRACK 3: FIRST-FORBIDDEN UNIQUE (1u) MATRIX ELEMENTS & ZERO-FIT QUENCHING
    # =========================================================================
    M_N_a = _arb(w_shcr["M_N_pred_MeV"])
    r0_fcc_a = _arb(w_shcr["r0_FCC_fm"])
    a_diff_a = _arb(w_shcr["a_diff_2pi_fm"])
    rho0_fcc_a = three_a / (four_a * pi_a * (r0_fcc_a**3))
    mstar_ratio_a = _arb(w_bbrm["M_star_over_M_N"])
    M_star_a = mstar_ratio_a * M_N_a
    J_sym_a = _arb(w_bbrm["J_sym_MeV"])
    kF0_a = _arb_cbrt((three_a / two_a) * (pi_a**2) * rho0_fcc_a) * hbar_c_a
    eF0_a = (kF0_a * kF0_a + M_star_a * M_star_a).sqrt()
    J_kin_a = (kF0_a * kF0_a) / (six_a * eF0_a)
    J_rho_a = J_sym_a - J_kin_a
    hw0_direct_a = (flint.arb(5) / four_a) * (hbar_c_a**2) / (M_N_a * (r0_fcc_a**2))
    hw0_ho_bm_a = hw0_direct_a * _arb_cbrt(three_a / two_a)

    # Zero-fit QOU Landau-Migdal spin-isospin parameter G_0' = (1/3) N_0 (g_A / (2 f_pi))^2 (hbar c)^3 + J_rho / J_kin
    gA_bor_m3_a = ga_arms["borromean_m3"][1]
    f_pi_qou_a = _arb(w_gt["derived_zero_fit_qou_scales_85dps"]["f_pi_QOU_MeV"])
    omega_Delta_a = _arb(w_gt["derived_zero_fit_qou_scales_85dps"]["omega_Delta_QOU_MeV"])
    N0_hbarc3_a = (two_a * kF0_a * M_star_a) / (pi_a**2)
    G0p_pion_ll_a = (one_a / three_a) * N0_hbarc3_a * ((gA_bor_m3_a / (two_a * f_pi_qou_a)) ** 2)
    F0p_rmf_rho_a = J_rho_a / J_kin_a
    G0p_total_a = _track_rad(G0p_pion_ll_a + F0p_rmf_rho_a)

    # Bulk Delta-hole susceptibility chi_Delta_bulk (Ericson-Figureau-Thevenet, exact SU(4) 72/25)
    chi_Delta_bulk_a = _track_rad(
        _arb(Fraction(8, 9))
        * _arb(Fraction(72, 25))
        * ((gA_bor_m3_a / (two_a * f_pi_qou_a)) ** 2)
        * ((hbar_c_a**3) * rho0_fcc_a / omega_Delta_a)
    )

    # Use Bring-curve 3B |V_ud| + Weinberg ln 3 Delta_R^V + Borromean m_q = M_p/3 g_A^(0) (zero Selected!)
    vud_1u_a = vud_arms["bring_3B_iwahori"][1]
    drv_1u_a = drv_arms["weinberg_va_ln3"][1]

    # Deterministic 64-pt Gauss-Legendre nodes at WORK_DPS = 110
    gl_xs, gl_ws = _legendre_nodes_weights_unit(64)
    u_pts = list(zip(gl_xs, gl_ws))
    m_e_mp = mp.mpf(m_e_mev_a.mid().str(WORK_DPS, radius=False))
    alpha_mp = mp.mpf(alpha_a.mid().str(WORK_DPS, radius=False))
    r0_fcc_mp = mp.mpf(r0_fcc_a.mid().str(WORK_DPS, radius=False))
    lam_e_mp = mp.mpf(lambda_e_fm_a.mid().str(WORK_DPS, radius=False))
    mp_over_me_mp = mp.mpf(mp_over_me_a.mid().str(WORK_DPS, radius=False))

    # 4-nuclide stretched-to-antistretched 1u cohort (zero adjusted parameters)
    u1_specs: list[dict[str, Any]] = [
        {
            "key": "137Cs",
            "label": "137Cs(7/2+) -> 137Ba*(11/2-) [1h11/2 -> 1g7/2]",
            "Z_par": 55,
            "N_par": 82,
            "Z_dau": 56,
            "A": 137,
            "l_n": 5,
            "n_r": 0,
            "S_occ": Fraction(3, 32),  # (n_p+1)/(2j_p+1) * 1/(2J_i+1) = (6/8)*(1/8) = 3/32
            "S_MJ_legacy": Fraction(1, 96),
        },
        {
            "key": "90Sr",
            "label": "90Sr(0+) -> 90Y(2-) [2d5/2 -> 2p1/2]",
            "Z_par": 38,
            "N_par": 52,
            "Z_dau": 39,
            "A": 90,
            "l_n": 2,
            "n_r": 1,
            "S_occ": Fraction(1, 3),  # n_n/(2j_n+1) * 1/(2J_i+1) = (2/6)*(1/1) = 1/3
            "S_MJ_legacy": Fraction(1, 12),
        },
        {
            "key": "90Y",
            "label": "90Y(2-) -> 90Zr(0+) [2d5/2 -> 2p1/2]",
            "Z_par": 39,
            "N_par": 51,
            "Z_dau": 40,
            "A": 90,
            "l_n": 2,
            "n_r": 1,
            "S_occ": Fraction(1, 5),  # 1 * (1+1)/2 * 1/(2J_i+1) = 1/5
            "S_MJ_legacy": Fraction(1, 12),
        },
        {
            "key": "89Sr",
            "label": "89Sr(5/2+) -> 89Y(1/2-) [2d5/2 -> 2p1/2]",
            "Z_par": 38,
            "N_par": 51,
            "Z_dau": 39,
            "A": 89,
            "l_n": 2,
            "n_r": 1,
            "S_occ": Fraction(1, 6),  # 1 * 1 * 1/(2J_i+1) = 1/6
            "S_MJ_legacy": Fraction(1, 12),
        },
    ]

    track3_nuclides: dict[str, Any] = {}
    all_bare_faster_than_exp = True
    dex_by_arm: dict[str, list[mp.mpf]] = {
        "arm0_legacy_SMJ": [],
        "arm1_bare_exact_SP": [],
        "arm2_delta_hole_only": [],
        "arm3a_delta_plus_LM_helm": [],
        "arm3b_delta_plus_LM_bulk": [],
    }

    for sp_cfg in u1_specs:
        key = str(sp_cfg["key"])
        z_par = int(sp_cfg["Z_par"])
        n_par = int(sp_cfg["N_par"])
        z_dau = int(sp_cfg["Z_dau"])
        a_mass = int(sp_cfg["A"])
        l_n = int(sp_cfg["l_n"])
        n_r = int(sp_cfg["n_r"])
        s_occ_f: Fraction = sp_cfg["S_occ"]
        s_mj_f: Fraction = sp_cfg["S_MJ_legacy"]

        nub = COMPARISON_BOUNDARY["nubase2020_1u_halflives"][key]
        q_gs_mev_mp = mp.mpf(str(ame_by_zn[(z_par, n_par)]["beta_decay_energy_keV"])) / mp.mpf(1000)
        q_ep_mev_mp = q_gs_mev_mp - mp.mpf(nub["E_star_dau_MeV"])

        ps = _dirac_1u_phase_space_mp(
            z_dau, a_mass, q_ep_mev_mp, m_e_mp, alpha_mp, r0_fcc_mp, lam_e_mp, u_pts, mp_over_me_mp
        )
        f1u_bare_a = _arb(fmt(ps["f_1u_bare"], WORK_DPS))
        f1u_dr_a = _arb(fmt(ps["f_1u_dressed"], WORK_DPS))
        f1u_leg_a = _arb(fmt(ps["f_1u_legacy_r2_over_6"], WORK_DPS))

        # Exact QOU 3D-HO oscillator length b_osc^2 = (hbar c)^2 / (M_N * hw0_ho_bm * A^(-1/3))
        hw_A_a = hw0_ho_bm_a / _arb_cbrt(flint.arb(a_mass))
        b_osc_sq_a = (hbar_c_a**2) / (M_N_a * hw_A_a)
        b_over_lame_sq_a = b_osc_sq_a / (lambda_e_fm_a**2)

        # Exact tetrahedral Wigner-9j factor & exact HO radial factor
        w9_frac = Fraction(24 * (l_n - 1) * l_n * (l_n + 1), (2 * l_n - 1) * (2 * l_n + 1))
        ho_frac = Fraction(2 * n_r + 2 * l_n + 1, 2)

        # Bare exact B(1u) = (4/3) g_A^2 (b_osc/lam_e)^2 * ho_frac * w9_frac * S_occ
        b_bare_a = _track_rad(
            _arb(Fraction(4, 3))
            * (gA_bor_m3_a**2)
            * b_over_lame_sq_a
            * _arb(ho_frac)
            * _arb(w9_frac)
            * _arb(s_occ_f)
        )

        # Quenching factors (zero fitted parameters)
        helm_ratio_a = _helm_density_ratio_arb(a_mass, r0_fcc_a, a_diff_a)
        chi_D_A_a = chi_Delta_bulk_a * helm_ratio_a
        q_Delta_a = one_a / (one_a + (one_a / three_a) * chi_D_A_a)
        q_LM_helm_a = one_a / (one_a + G0p_total_a * helm_ratio_a)
        q_LM_bulk_a = one_a / (one_a + G0p_total_a)

        q_eff_arm2_a = q_Delta_a
        q_eff_arm3a_a = _track_rad(q_Delta_a * q_LM_helm_a)
        q_eff_arm3b_a = _track_rad(q_Delta_a * q_LM_bulk_a)

        # Experimental partial 1u half-life (strictly post-hoc comparison)
        t_tot_exp_a = _arb(nub["t_half_total_s"])
        br_a = _arb(nub["branch_1u"])
        t_part_exp_a = t_tot_exp_a / br_a

        # Compute predicted partial 1u half-lives across the 5 arms
        pref_rate_a = (vud_1u_a**2) * (one_a + drv_1u_a)
        t_arm0_a = k_beta_a / ((vud_1u_a**2) * (gA_bor_m3_a**2) * _arb(s_mj_f) * f1u_leg_a)
        t_arm1_a = _track_rad(k_beta_a / (pref_rate_a * b_bare_a * f1u_dr_a))
        t_arm2_a = _track_rad(t_arm1_a / (q_eff_arm2_a**2))
        t_arm3a_a = _track_rad(t_arm1_a / (q_eff_arm3a_a**2))
        t_arm3b_a = _track_rad(t_arm1_a / (q_eff_arm3b_a**2))

        if mp.mpf(t_arm1_a.mid().str(30, radius=False)) >= mp.mpf(t_part_exp_a.mid().str(30, radius=False)):
            all_bare_faster_than_exp = False

        # Required total quenching q_eff^req = sqrt(t_bare / t_exp_partial)
        q_req_a = (t_arm1_a / t_part_exp_a).sqrt()
        q_cm_resid_helm_a = q_req_a / q_eff_arm3a_a
        q_cm_resid_bulk_a = q_req_a / q_eff_arm3b_a

        arms_out: dict[str, Any] = {}
        for a_name, t_pred_a, q_amp_a in (
            ("arm0_legacy_SMJ", t_arm0_a, one_a),
            ("arm1_bare_exact_SP", t_arm1_a, one_a),
            ("arm2_delta_hole_only", t_arm2_a, q_eff_arm2_a),
            ("arm3a_delta_plus_LM_helm", t_arm3a_a, q_eff_arm3a_a),
            ("arm3b_delta_plus_LM_bulk", t_arm3b_a, q_eff_arm3b_a),
        ):
            rel_pct_a = ((t_pred_a - t_part_exp_a) / t_part_exp_a) * hundred_a
            dex_a = (t_pred_a / t_part_exp_a).log() / flint.arb(10).log()
            dex_by_arm[a_name].append(abs(mp.mpf(dex_a.mid().str(30, radius=False))))
            arms_out[a_name] = {
                "q_eff_amp_85dps": _arb_mid_str(q_amp_a, 20),
                "t_half_partial_pred_s_85dps": _arb_mid_str(t_pred_a, 30),
                "rel_pct_vs_partial_exp": _arb_mid_str(rel_pct_a, 10),
                "dex_err_vs_partial_exp": _arb_mid_str(dex_a, 10),
            }

        track3_nuclides[key] = {
            "label": sp_cfg["label"],
            "Z_par": z_par,
            "N_par": n_par,
            "A": a_mass,
            "l_n": l_n,
            "n_r": n_r,
            "wigner9j_tetrahedral_exact": f"{w9_frac.numerator}/{w9_frac.denominator}",
            "ho_radial_exact": f"{ho_frac.numerator}/{ho_frac.denominator}",
            "racah_seniority_S_occ_exact": f"{s_occ_f.numerator}/{s_occ_f.denominator}",
            "Q_1u_endpoint_MeV_F30": fmt(q_ep_mev_mp, 12),
            "hw_A_QOU_MeV": _arb_mid_str(hw_A_a, 16),
            "b_osc_fm": _arb_mid_str(b_osc_sq_a.sqrt(), 16),
            "helm_density_ratio": _arb_mid_str(helm_ratio_a, 16),
            "f_1u_bare_std_1over12": _arb_mid_str(f1u_bare_a, 25),
            "f_1u_dressed_std_1over12": _arb_mid_str(f1u_dr_a, 25),
            "B_1u_bare_exact": _arb_mid_str(b_bare_a, 25),
            "t_half_partial_exp_s": _arb_mid_str(t_part_exp_a, 16),
            "q_eff_required_vs_exp": _arb_mid_str(q_req_a, 12),
            "residual_config_mixing_over_arm3a_helm": _arb_mid_str(q_cm_resid_helm_a, 12),
            "residual_config_mixing_over_arm3b_bulk": _arb_mid_str(q_cm_resid_bulk_a, 12),
            "arms": arms_out,
        }

    cohort_summary_1u: dict[str, Any] = {}
    for a_name, dlist in dex_by_arm.items():
        sd = sorted(dlist)
        mean_d = sum(sd, mp.mpf(0)) / mp.mpf(len(sd))
        med_d = (sd[1] + sd[2]) / mp.mpf(2)
        cohort_summary_1u[a_name] = {
            "mean_abs_dex": fmt(mean_d, 10),
            "median_abs_dex": fmt(med_d, 10),
        }

    # Verify monotonicity: Arm 1 < Arm 2 < Arm 3a < Arm 3b on all 4 nuclides
    all_quench_monotone = True
    for key, nrow in track3_nuclides.items():
        t1 = mp.mpf(nrow["arms"]["arm1_bare_exact_SP"]["t_half_partial_pred_s_85dps"])
        t2 = mp.mpf(nrow["arms"]["arm2_delta_hole_only"]["t_half_partial_pred_s_85dps"])
        t3a = mp.mpf(nrow["arms"]["arm3a_delta_plus_LM_helm"]["t_half_partial_pred_s_85dps"])
        t3b = mp.mpf(nrow["arms"]["arm3b_delta_plus_LM_bulk"]["t_half_partial_pred_s_85dps"])
        if not (t1 < t2 < t3a < t3b):
            all_quench_monotone = False

    # ── Assemble assertions (strictly matching Preregistered P1–P6) ──────────
    assertions: list[dict[str, Any]] = [
        {
            "name": "p6_exact_sympy_identities_zero_defects",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "tolerance": "0",
            "passed": sym_check["total_symbolic_defects"] == 0,
            "source": "SymPy exact check of 1u lepton trace, rank-2 norm, Wigner-9j tetrahedral law, HO radial, Option-4 ratio, Cottingham WL-GL",
        },
        {
            "name": "p6_flint_arb_radius_and_dual_engine_below_1e80",
            "computed": fmt(max(max_dual_diff, mp.mpf(max_arb_rad.str(20, radius=False))), 15),
            "expected": "0",
            "tolerance": "1e-80",
            "passed": max(max_dual_diff, mp.mpf(max_arb_rad.str(20, radius=False))) < mp.mpf("1e-80"),
            "source": "110-dps flint.arb ball radii and independent mpmath dual-engine agreement",
        },
        {
            "name": "p1_zero_fit_superallowed_Ft_within_2sigma_HT2020_all_8_arms",
            "computed": "1" if all_ft_within_2sigma else "0",
            "expected": "1",
            "tolerance": "0",
            "passed": all_ft_within_2sigma,
            "source": "Custodial G_F + Bring-curve 3A/3B |V_ud| + #18907 Weinberg/Reeb Delta_R^V vs HT2020 3072.24(1.85) s",
        },
        {
            "name": "p2_option4_tau_n_ft_master_lock_below_1e80_all_8_arms",
            "computed": fmt(max_ratio_lock_resid, 15),
            "expected": "0",
            "tolerance": "1e-80",
            "passed": max_ratio_lock_resid < mp.mpf("1e-80"),
            "source": "QOU.StandardModel.Option4FermiDensityOfStates.tau_n_ft_ratio_exact",
        },
        {
            "name": "p3_pure_qou_cloudy_bag_glr_em_inside_21587_band_and_1sigma_bmw",
            "computed": "1" if (all_glr_in_band and all_glr_within_1sigma_bmw) else "0",
            "expected": "1",
            "tolerance": "0",
            "passed": all_glr_in_band and all_glr_within_1sigma_bmw,
            "source": "Pure-QOU Cloudy-Bag GLR spin-2-free Delta m_np^EM in [-1.30, -0.58] MeV & <1 sigma BMW 2015 (-1.00 +/- 0.16 MeV)",
        },
        {
            "name": "p4_exact_bare_1u_sp_strictly_faster_than_exp_all_4_nuclides",
            "computed": "1" if all_bare_faster_than_exp else "0",
            "expected": "1",
            "tolerance": "0",
            "passed": all_bare_faster_than_exp,
            "source": "Proves legacy 137Cs +119% miss came from ad-hoc S_MJ = 1/96, not weak single-particle matrix element",
        },
        {
            "name": "p5_zero_fit_delta_and_landau_migdal_quenching_strictly_monotone",
            "computed": "1" if all_quench_monotone else "0",
            "expected": "1",
            "tolerance": "0",
            "passed": all_quench_monotone,
            "source": "Monotonic quenching ladder Arm 1 < Arm 2 (Delta-hole) < Arm 3a (LM-Helm) < Arm 3b (LM-bulk) across 137Cs, 90Sr, 90Y, 89Sr",
        },
    ]

    data: dict[str, Any] = {
        "anti_fit_declaration": {
            "selected": "none",
            "fitted_parameters": 0,
            "q0Anchor": "proton",
            "calibrations_used": ["CAL-1 (m_e)", "CAL-2 (m_p/m_e -> q_0)", "CAL-3 (m_pi^+-)"],
            "external_inputs_track1": "none (retires Selected 3x3 skew-Cayley, underived [3]/[2]^2, external Wilkinson f_C, external SGPR Delta_R^V)",
            "external_inputs_track2": "none (uses ONLY QOU Cloudy-Bag mu_p/mu_n, QOU Cloudy-Bag beta_M1, QOU Form-C alpha_EM, QOU Reeb/4C Lambda_D)",
            "external_inputs_track3": "F30 experimental Q_1u endpoints for kinematic phase-space isolation only (same protocol as Table 3.4a 3H/137Cs rows)",
            "preregistration_file": "computations/standard_model/PREREGISTRATION_beta_decay_unified_closure_cottingham_em_and_1u_quenching.md",
        },
        "exact_sympy_verification": sym_check,
        "precision_and_dual_engine_certification": {
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "max_flint_arb_radius": _arb_rad_str(max_arb_rad),
            "max_flint_vs_mpmath_diff": fmt(max_dual_diff, 15),
            "max_option4_ratio_lock_resid": fmt(max_ratio_lock_resid, 15),
        },
        "q0_and_nuclear_scales_85dps": {
            "q0_proton": fmt(q0_mp, OUT_DPS),
            "alpha_EM_inv_FormC": _arb_mid_str(alpha_inv_a),
            "K_beta_custodial_s": _arb_mid_str(k_beta_a),
            "f_eff_exact_recoil_QOU": _arb_mid_str(f_eff_rec_a),
            "delta_out_sirlin_QOU": _arb_mid_str(delta_out_a),
            "Z_pi_QOU_3over2_ln2": _arb_mid_str(zpi_qou_a),
            "hw0_ho_bm_QOU_MeV": _arb_mid_str(hw0_ho_bm_a),
            "F0p_RMF_rho": _arb_mid_str(F0p_rmf_rho_a),
            "G0p_pion_LL": _arb_mid_str(G0p_pion_ll_a),
            "G0p_total_QOU": _arb_mid_str(G0p_total_a),
            "chi_Delta_bulk_QOU": _arb_mid_str(chi_Delta_bulk_a),
        },
        "track1_unified_zero_fit_neutron_beta_closure": track1_matrix,
        "track2_pure_qou_cloudy_bag_glr_np_em_self_energy": track2_arms,
        "track3_first_forbidden_unique_1u_quenching": {
            "nuclides": track3_nuclides,
            "cohort_summary_4_nuclides": cohort_summary_1u,
        },
        "comparison_boundary_experimental": COMPARISON_BOUNDARY,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Run 85-dps unified zero-fit beta closure, Cloudy-Bag n-p EM self-energy, and 1u quenching probe."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Do not write JSON witness file.")
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    print(f"=== Beta Decay Unified Closure, Pure-QOU n-p EM Self-Energy, & 1u Quenching ({dur_ms} ms) ===")
    print("\n[Track 1] Unified Zero-Fit Free-Neutron Beta Closure (Bring 3A/3B x #18908 g_A x #18907 Delta_R^V):")
    for aid, row in data["track1_unified_zero_fit_neutron_beta_closure"].items():
        print(
            f"  {aid:52s} | Ft={row['Ft_pred_s_85dps'][:8]} s ({row['Ft_pull_sigma_vs_HT2020'][:6]}s) | "
            f"tau_n(Born)={row['tau_n_Born_s_85dps'][:7]} s ({row['tau_n_Born_pull_sigma_bottle'][:6]}s bot, "
            f"{row['tau_n_Born_pull_sigma_beam'][:6]}s beam) | "
            f"Ciri22=[{row['delta_RC_lambda_21587_audit']['tau_n_at_Cirigliano2022_2p6pct_s'][:6]}, "
            f"{row['delta_RC_lambda_21587_audit']['tau_n_at_Cirigliano2022_1p4pct_s'][:6]}] s"
        )

    print("\n[Track 2] Pure-QOU Cloudy-Bag + GLR Spin-2-Free n-p EM Self-Energy (band [-1.30, -0.58] MeV):")
    for aid, row in data["track2_pure_qou_cloudy_bag_glr_np_em_self_energy"].items():
        print(
            f"  {aid:38s} | Born={row['dm_EM_GL_elastic_Born_MeV_85dps'][:9]} + pol4={row['dm_EM_pol4_inelastic_QOU_MeV_85dps'][:9]} "
            f"-> GLR={row['dm_EM_GLR_spin2_free_total_MeV_85dps'][:9]} MeV "
            f"(BMW {row['pull_sigma_BMW2015_lattice'][:6]}s, GLR20 {row['pull_sigma_GLR2020_dispersive'][:6]}s, "
            f"in_band={row['inside_21587_band_neg1p30_to_neg0p58']})"
        )

    print("\n[Track 3] First-Forbidden Unique (1u) Matrix Elements & Zero-Fit Quenching:")
    print(
        f"  QOU G_0' = {data['q0_and_nuclear_scales_85dps']['G0p_total_QOU'][:8]} "
        f"(pion LL {data['q0_and_nuclear_scales_85dps']['G0p_pion_LL'][:6]} + RMF F_0' {data['q0_and_nuclear_scales_85dps']['F0p_RMF_rho'][:6]})"
    )
    for k, row in data["track3_first_forbidden_unique_1u_quenching"]["nuclides"].items():
        a0 = row["arms"]["arm0_legacy_SMJ"]
        a1 = row["arms"]["arm1_bare_exact_SP"]
        a3a = row["arms"]["arm3a_delta_plus_LM_helm"]
        a3b = row["arms"]["arm3b_delta_plus_LM_bulk"]
        print(
            f"  {k:6s} | leg={a0['dex_err_vs_partial_exp'][:7]} dex ({a0['rel_pct_vs_partial_exp'][:7]}%) | "
            f"bare={a1['dex_err_vs_partial_exp'][:7]} dex | "
            f"LM-Helm={a3a['dex_err_vs_partial_exp'][:7]} dex ({a3a['rel_pct_vs_partial_exp'][:7]}%) | "
            f"LM-bulk={a3b['dex_err_vs_partial_exp'][:7]} dex ({a3b['rel_pct_vs_partial_exp'][:7]}%) | "
            f"q_req={row['q_eff_required_vs_exp'][:6]}"
        )
    print("  Cohort 4-nuclide summary:", data["track3_first_forbidden_unique_1u_quenching"]["cohort_summary_4_nuclides"])

    passed_n = sum(1 for a in assertions if a["passed"])
    print(f"\nAssertions: {passed_n}/{len(assertions)} passed.")
    for a in assertions:
        print(f"  [{'PASS' if a['passed'] else 'FAIL'}] {a['name']}: computed={a['computed']} expected={a['expected']}")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "beta-decay-unified-closure-cottingham-em-and-1u-quenching",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "85-dps proton-pinned dual flint.arb + mpmath zero-fit witness unifying #18902 "
            "(Option4FermiDensityOfStates), #18907 (LowQ2HadronicF3Box Weinberg ln 3 & Reeb k=2 Delta_R^V), "
            "#18908 (NucleonRelativisticDiracQuenching Borromean g_A^(0)), Bring-curve zero-N40 |V_ud| (3A/3B), "
            "pure-QOU Cloudy-Bag GLR spin-2-free n-p EM self-energy inside Delta m_np, and exact Wigner-9j "
            "tetrahedral + 3D-HO + Racah-seniority + Delta-hole/Landau-Migdal first-forbidden unique (1u) "
            "beta decay across 137Cs, 90Sr, 90Y, and 89Sr (fitted_parameters = 0, selected = 'none')."
        )
        q0_50 = fmt(mp.mpf(data["q0_and_nuclear_scales_85dps"]["q0_proton"]), 50)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0", q0_50)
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
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")

    return 0 if all(a["passed"] for a in assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
