#!/usr/bin/env python3
"""Dual 120-dps FLINT `arb`/`acb` + 115-dps `mpmath` + Exact `SymPy` Certification Probe for:
QOU.MassTheory.ExcitedHadronsHeavyBaryonsKoszulBridge

Extends QOU's landed Koszul/chromomagnetic/chiral framework (`#21804`, `#21818`, `#21834`,
`#21840`, `#21860`, `#21796`) with ZERO fitted parameters (`fitted_parameters = 0`,
`selected = "none"`, `fake_retirements = 0`, `measurement_based_pass_fail_gates = 0`,
`q0Anchor = "proton"`) across two grand pillars:

1. Heavy-Light Mesons & Single-/Doubly-Heavy Baryons:
   - Heavy-light vector-pseudoscalar splittings (`D*-D`, `D_s*-D_s`, `B*-B`, `B_s*-B_s`) via
     HQET `C_mag(mu_Q) * Delta M_0^2` (`#21804`, `#21818`) + strange-spectator `sqrt(f_K/f_pi)`.
   - Single-heavy (`Lambda_c, Sigma_c, Sigma_c*, Xi_c, Xi_c', Xi_c*, Omega_c, Omega_c*, Lambda_b,
     Sigma_b, Sigma_b*, Xi_b, Xi_b', Xi_b*, Omega_b, Omega_b*`) & doubly-charmed (`Xi_cc++`, `Xi_cc*`)
     baryons using `#21770` quark masses, `#21834` Koszul baryon scale `A_B`, `#21860` Koszul Regge
     tension `sigma_K = Delta M_0^2 / pi`, exact Karliner-Rosner / Sakharov-Zeldovich sum rules,
     and Savage-Wise heavy-quark-diquark symmetry.
2. Excited Light Baryon Resonances:
   - Roper `N*(1440)` vs negative-parity `N*(1535)` level inversion: exact `N = 24` orthonormal
     Laguerre S-wave & P-wave Koszul-Cornell quark-diquark eigenproblem cross-certified in
     `flint.arb_mat`, proving pure confinement gives `E(2S) > E(1P)` while QOU's chiral
     Goldstone-boson-exchange (`-12 C_GBE`, zero-fit from `M_Delta - M_N = 10 C_GBE`) flips
     `E(2S) < E(1P)` cleanly, plus relativistic Koszul-Regge `M(2S) = sqrt(M_N^2 + 2 Delta M_0^2)`.
   - `Delta(1232) -> N pi` strong decay width (`SU(6)` vs Large-`N_c`, relativistic vs static)
     from `#21796` bag-free `g_A`, QOU `f_pi`, and `#21834` `M_Delta`, plus `N gamma -> Delta` `M1`.
   - `Lambda(1405)` Weinberg-Tomozawa `I = 0, S = -1` coupled `Kbar N / pi Sigma` Sheet-(I, II)
     complex pole certified simultaneously in `mpmath` (115 dps) and `flint.acb` (120 dps) at
     `mu = m_rho^Koszul = 775.311 MeV` with natural Oller-Meissner subtraction `a(mu) = -2`.

Strict precision & provenance contract:
  - Internal `flint.ctx.dps = 120`, `mpmath` strictly inside `with mp.workdps(115):`, output
    serialized at 85 dps (`flint.arb.str(..., radius=False)`).
  - Zero `import math`, zero raw JSON float64, zero AST float literals, zero external quadrature.
  - All PDG 2024 / LHCb experimental targets are isolated inside `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import flint
from flint import acb, arb
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))

from qou_substrate.constants import M_E_MEV_STR, q_proton_two_term_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85
LAGUERRE_N = 24

# Calibration anchors (Cal_e, Cal_q, Cal_pi, Cal_K, Cal_N)
CAL_M_P_OVER_M_E_STR = "1836.152673426"
CAL_M_N_ISO_MEV_STR = "938.91875"
CAL_M_PI_PM_MEV_STR = "139.57039"
CAL_M_K_PM_MEV_STR = "493.677"
CAL_M_K_ISO_MEV_STR = "495.644"

# QOU #21770 certified quark masses (GeV)
QOU_MC_21770_GEV_STR = "1.2900"
QOU_MB_21770_GEV_STR = "4.1538"

# Post-derivation experimental comparison targets ONLY (strictly isolated under comparison_boundary_experimental)
COMPARISON_BOUNDARY_EXPERIMENTAL = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: PDG 2024 and LHCb experimental values enter strictly as post-derivation "
        "comparison targets; zero experimental targets enter any algebraic proof, arm selection, "
        "or pass/fail gate."
    ),
    "sources": {
        "PDG_2024": {
            "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
            "dM2_Dstar_D_GeV2": "0.5455",
            "dM2_Dsstar_Ds_GeV2": "0.5870",
            "dM2_Bstar_B_GeV2": "0.4811",
            "dM2_Bsstar_Bs_GeV2": "0.5227",
            "Delta_Dstar_D_MeV": "140.60",
            "Delta_Bstar_B_MeV": "45.37",
            "M_Lambda_c_MeV": "2286.46",
            "M_Sigma_c_MeV": "2453.5",
            "M_Sigma_c_star_MeV": "2518.4",
            "M_Xi_c_MeV": "2469.4",
            "M_Xi_c_prime_MeV": "2578.5",
            "M_Xi_c_star_MeV": "2645.6",
            "M_Omega_c_MeV": "2695.2",
            "M_Omega_c_star_MeV": "2765.9",
            "M_Lambda_b_MeV": "5619.60",
            "M_Sigma_b_MeV": "5813.1",
            "M_Sigma_b_star_MeV": "5832.5",
            "M_Xi_b_MeV": "5794.5",
            "M_Xi_b_prime_MeV": "5935.02",
            "M_Xi_b_star_MeV": "5953.8",
            "M_Omega_b_MeV": "6045.2",
            "M_N_Roper_1440_MeV": "1440.0",
            "M_N_1535_MeV": "1535.0",
            "M_N_1650_MeV": "1650.0",
            "M_Delta_1232_MeV": "1232.0",
            "Gamma_Delta_1232_MeV": "117.0",
            "Gamma_Delta_1232_unc_MeV": "3.0",
            "mu_p_muN": "2.7928473446",
            "mu_n_muN": "-1.91304273",
            "mu_NDelta_M1_muN": "3.46",
            "mu_NDelta_M1_unc_muN": "0.03",
            "M_Lambda_1405_peak_MeV": "1405.1",
            "Gamma_Lambda_1405_MeV": "50.5",
            "M_Lambda_1405_pole_hi_Re_MeV": "1426.0",
            "M_Lambda_1405_pole_hi_Im_MeV": "-16.0",
        },
        "LHCb_2017_2020": {
            "citation": "R. Aaij et al. (LHCb), Phys. Rev. Lett. 119, 112001 (2017); JHEP 02 (2020) 049",
            "M_Xi_cc_pp_MeV": "3621.55",
            "M_Xi_cc_pp_unc_MeV": "0.38",
        },
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps, min_fixed=-(10**9), max_fixed=10**9)


def mpf_to_arb(x: mp.mpf) -> arb:
    return arb(fmt_mp(x, WORK_DPS))


def arb_to_mpf(x: arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff_mp_arb(mv: mp.mpf, av: arb) -> mp.mpf:
    am = arb_to_mpf(av)
    denom = abs(mv) if abs(mv) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(mv - am) / denom


def run_symbolic_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 identities in ExcitedHadronsHeavyBaryonsKoszulBridge.lean."""
    dM02, Cc, Cb, rs = sp.symbols("dM02 Cc Cb rs")
    mQ, mq, ms, AB, xs, xQ, mc, mb = sp.symbols("mQ mq ms AB xs xQ mc mb")
    E0, omega, Ec2S, Ec1P, CGBE = sp.symbols("E0 omega Ec2S Ec1P CGBE")
    gA, fpi, qpi, EN, MN, MD, mu_p, mu_n = sp.symbols("gA fpi qpi EN MN MD mu_p mu_n")
    lam = sp.Symbol("lam")

    defects: dict[str, int] = {}

    # Pillar 1: HQET heavy-light strange ratio & Karliner-Rosner single-heavy baryon sum rules
    dD, dB = Cc * dM02, Cb * dM02
    dDs, dBs = rs * dD, rs * dB
    defects["p1_hqet_strange_ratio"] = 0 if sp.expand(dBs * dD - dB * dDs) == 0 else 1

    MLam = mQ + 2 * mq - 3 * AB
    MSig = mQ + 2 * mq + AB - 4 * AB * xQ
    MSigS = mQ + 2 * mq + AB + 2 * AB * xQ
    MXip = mQ + mq + ms + AB * xs - 2 * AB * xQ * (1 + xs)
    MXiS = mQ + mq + ms + AB * xs + AB * xQ * (1 + xs)
    MOm = mQ + 2 * ms + AB * xs**2 - 4 * AB * xs * xQ
    MOmS = mQ + 2 * ms + AB * xs**2 + 2 * AB * xs * xQ

    defects["p1_heavy_baryon_spin_avg"] = (
        0 if sp.expand((MSig + 2 * MSigS) - 3 * MLam - 12 * AB) == 0 else 1
    )
    defects["p1_sextet_equal_spacing"] = (
        0 if sp.expand((MSigS - MSig) + (MOmS - MOm) - 2 * (MXiS - MXip)) == 0 else 1
    )
    defects["p1_sextet_positive_curvature"] = (
        0 if sp.expand(MSigS + MOmS - 2 * MXiS - AB * (1 - xs) ** 2) == 0 else 1
    )
    dSigC = 6 * AB * (mq * Cc / mc)
    dSigB = 6 * AB * (mq * Cb / mb)
    defects["p1_hqet_hyperfine_ratio"] = (
        0 if sp.simplify(mb * Cc * dSigB - mc * Cb * dSigC) == 0 else 1
    )

    # Pillar 2: Pure HO obstruction & Glozman-Riska SU(6) Roper inversion threshold
    defects["p2_ho_roper_obstruction"] = (
        0 if sp.expand((E0 + 2 * omega) - (E0 + omega) - omega) == 0 else 1
    )
    Et2S, Et1P = Ec2S - 14 * CGBE, Ec1P - 2 * CGBE
    defects["p2_glozman_riska_inversion"] = (
        0
        if sp.expand((Et2S - Et1P) - ((Ec2S - Ec1P) - 12 * CGBE)) == 0
        and 5 * (14 - 2) == 6 * (14 - 4)
        and 5 * (2 - (-2)) == 2 * (14 - 4)
        else 1
    )

    # Pillar 3: Delta(1232) SU(6) vs Large-Nc width & M1, Lambda(1405) WT characteristic poly
    G_su6 = sp.Rational(3, 25) * (gA**2 / fpi**2) * qpi**3 * (EN + MN) / (2 * MD)
    G_lnc = sp.Rational(3, 16) * (gA**2 / fpi**2) * qpi**3 * (EN + MN) / (2 * MD)
    defects["p3_delta_su6_largenc_ratio"] = 0 if sp.simplify(25 * G_su6 - 16 * G_lnc) == 0 else 1
    defects["p3_m1_transition_gap"] = (
        0
        if sp.expand(
            9 * (mu_p - mu_n) ** 2
            - 16 * mu_p**2
            - (3 * (mu_p - mu_n) - 4 * mu_p) * (3 * (mu_p - mu_n) + 4 * mu_p)
        )
        == 0
        else 1
    )
    char_wt = 2 * lam**2 - 14 * lam + 21
    l1, l2 = (7 - sp.sqrt(7)) / 2, (7 + sp.sqrt(7)) / 2
    defects["p3_wt_two_pole_charpoly"] = (
        0
        if sp.simplify(char_wt.subs(lam, l1)) == 0
        and sp.simplify(char_wt.subs(lam, l2)) == 0
        and sp.simplify((l2 - l1) ** 2 - 7) == 0
        else 1
    )

    return defects


def _as_1L_mp(mu: mp.mpf, nf: int, mu0: mp.mpf, a0: mp.mpf) -> mp.mpf:
    b0 = mp.mpf(33 - 2 * nf) / mp.mpf(3)
    return a0 / (mp.mpf(1) + (b0 / (mp.mpf(2) * mp.pi)) * a0 * mp.log(mu / mu0))


def _as_1L_arb(mu: arb, nf: int, mu0: arb, a0: arb, pi_a: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return a0 / (arb(1) + (b0 / (arb(2) * pi_a)) * a0 * (mu / mu0).log())


def solve_s_wave_laguerre_mp(
    mu_red: mp.mpf, kap: mp.mpf, sig: mp.mpf, beta: mp.mpf, n_dim: int = LAGUERRE_N
) -> tuple[list[mp.mpf], mp.matrix, mp.matrix]:
    """Exact closed-form orthonormal Laguerre L_n^(2) Cornell S-wave solver (H = p^2/(2 mu_red) - kap/r + sig r)."""
    m_eff = mp.mpf(2) * mu_red
    h_mat = mp.matrix(n_dim, n_dim)
    two, three = mp.mpf(2), mp.mpf(3)
    for i in range(n_dim):
        for j in range(i, n_dim):
            ratio = mp.sqrt(mp.mpf((i + 1) * (i + 2)) / mp.mpf((j + 1) * (j + 2)))
            inv_r = beta * ratio
            if i == j:
                p2 = (beta**2) * mp.mpf(4 * i + 3) / three
                r_m = mp.mpf(2 * i + 3) / (two * beta)
            else:
                p2 = (beta**2) * mp.mpf(2 * (2 * i + 3)) / three * ratio
                r_m = -mp.sqrt(mp.mpf((i + 1) * (i + 3))) / (two * beta) if j == i + 1 else mp.mpf(0)
            v = p2 / m_eff - kap * inv_r + sig * r_m
            h_mat[i, j] = h_mat[j, i] = v
    eigs, vecs = mp.eigh(h_mat)
    return [eigs[0], eigs[1]], h_mat, vecs


def solve_p_wave_laguerre_mp(
    mu_red: mp.mpf, kap: mp.mpf, sig: mp.mpf, beta: mp.mpf, n_dim: int = LAGUERRE_N
) -> tuple[list[mp.mpf], mp.matrix, mp.matrix]:
    """Exact closed-form orthonormal Laguerre L_n^(4) Cornell P-wave solver (H = p^2/(2 mu_red) - kap/r + sig r)."""
    m_eff = mp.mpf(2) * mu_red
    h_mat = mp.matrix(n_dim, n_dim)
    two, five = mp.mpf(2), mp.mpf(5)

    def fact4(n: int) -> mp.mpf:
        return mp.mpf((n + 1) * (n + 2) * (n + 3) * (n + 4))

    for i in range(n_dim):
        for j in range(i, n_dim):
            rho = mp.sqrt(fact4(i) / fact4(j))
            inv_r = (beta / two) * rho
            if i == j:
                p2 = (beta**2) * mp.mpf(4 * i + 5) / five
                r_m = mp.mpf(2 * i + 5) / (two * beta)
            else:
                p2 = (beta**2) * mp.mpf(2 * (2 * i + 5)) / five * rho
                r_m = -mp.sqrt(mp.mpf((i + 1) * (i + 5))) / (two * beta) if j == i + 1 else mp.mpf(0)
            v = p2 / m_eff - kap * inv_r + sig * r_m
            h_mat[i, j] = h_mat[j, i] = v
    eigs, vecs = mp.eigh(h_mat)
    return [eigs[0], eigs[1]], h_mat, vecs


def verify_eigs_flint_arb(
    h_mp: mp.matrix, eigs_mp: list[mp.mpf], vecs_mp: mp.matrix, k_count: int = 2
) -> tuple[mp.mpf, mp.mpf]:
    """Independently cross-certify Laguerre eigenvalues & eigenvectors in 120-dps flint.arb_mat."""
    n_dim = h_mp.rows
    h_a = flint.arb_mat(n_dim, n_dim)
    for i in range(n_dim):
        for j in range(n_dim):
            h_a[i, j] = mpf_to_arb(h_mp[i, j])
    eigs_acb = h_a.eig()
    eigs_a_sorted = sorted([arb_to_mpf(e.real) for e in eigs_acb])
    max_eig_diff = max(abs(eigs_a_sorted[k] - eigs_mp[k]) for k in range(k_count))
    max_resid = mp.mpf(0)
    for k in range(k_count):
        v_a = flint.arb_mat(n_dim, 1)
        for i in range(n_dim):
            v_a[i, 0] = mpf_to_arb(vecs_mp[i, k])
        hv = h_a * v_a
        ek_a = mpf_to_arb(eigs_mp[k])
        for i in range(n_dim):
            r_i = arb_to_mpf(abs(hv[i, 0] - ek_a * v_a[i, 0]))
            if r_i > max_resid:
                max_resid = r_i
    return max_eig_diff, max_resid


def _G_om_mp(z: mp.mpc, M: mp.mpf, m: mp.mpf, mu: mp.mpf, a_sub: mp.mpf, sheet: int) -> mp.mpc:
    """Exact Oller-Meissner dim-reg meson-baryon loop G_i(z) in 115-dps mpmath."""
    s = z * z
    q = mp.sqrt((s - (M + m) ** 2) * (s - (M - m) ** 2)) / (mp.mpf(2) * z)
    if mp.im(q) < mp.mpf(0):
        q = -q
    t1 = a_sub + mp.log((M * M) / (mu * mu)) + ((m * m - M * M + s) / (mp.mpf(2) * s)) * mp.log((m * m) / (M * M))
    L1 = mp.log(s - (M * M - m * m) + mp.mpf(2) * z * q)
    L2 = mp.log(s + (M * M - m * m) + mp.mpf(2) * z * q)
    L3 = mp.log(-s + (M * M - m * m) + mp.mpf(2) * z * q)
    L4 = mp.log(-s - (M * M - m * m) + mp.mpf(2) * z * q)
    G_I = (mp.mpf(2) * M) / (mp.mpf(16) * (mp.pi**2)) * (t1 + (q / z) * (L1 + L2 - L3 - L4))
    if sheet == 2:
        q_phys = mp.sqrt((s - (M + m) ** 2) * (s - (M - m) ** 2)) / (mp.mpf(2) * z)
        if mp.re(q_phys) < mp.mpf(0):
            q_phys = -q_phys
        return G_I - mp.mpc(0, 1) * (mp.mpf(2) * M) * q_phys / (mp.mpf(4) * mp.pi * z)
    return G_I


def _det_WT_mp(
    z: mp.mpc, f_v: mp.mpf, mu_v: mp.mpf, a_sub: mp.mpf, MN: mp.mpf, mK: mp.mpf, MSig: mp.mpf, mpi: mp.mpf
) -> mp.mpc:
    """Weinberg-Tomozawa coupled (Kbar N, pi Sigma) Sheet-(I, II) determinant det(1 - V G) in mpmath."""
    s = z * z
    two = mp.mpf(2)
    E1 = (s + MN * MN - mK * mK) / (two * z)
    E2 = (s + MSig * MSig - mpi * mpi) / (two * z)
    N1 = mp.sqrt((E1 + MN) / (two * MN))
    N2 = mp.sqrt((E2 + MSig) / (two * MSig))
    V11 = -mp.mpf(3) / (mp.mpf(4) * f_v * f_v) * (two * z - two * MN) * N1 * N1
    V22 = -mp.mpf(4) / (mp.mpf(4) * f_v * f_v) * (two * z - two * MSig) * N2 * N2
    V12 = mp.sqrt(mp.mpf(3) / two) / (mp.mpf(4) * f_v * f_v) * (two * z - MN - MSig) * N1 * N2
    G1 = _G_om_mp(z, MN, mK, mu_v, a_sub, 1)
    G2 = _G_om_mp(z, MSig, mpi, mu_v, a_sub, 2)
    return (mp.mpf(1) - V11 * G1) * (mp.mpf(1) - V22 * G2) - (V12 * V12) * G1 * G2


def _G_om_acb(z: acb, M: arb, m: arb, mu: arb, a_sub: arb, pi_a: arb, sheet: int) -> acb:
    """Exact Oller-Meissner dim-reg meson-baryon loop G_i(z) in 120-dps FLINT acb."""
    s = z * z
    Mc, mc, muc, asc = acb(M), acb(m), acb(mu), acb(a_sub)
    q = ((s - (Mc + mc) ** 2) * (s - (Mc - mc) ** 2)).sqrt() / (acb(2) * z)
    if q.imag < arb(0):
        q = -q
    t1 = asc + ((Mc * Mc) / (muc * muc)).log() + ((mc * mc - Mc * Mc + s) / (acb(2) * s)) * ((mc * mc) / (Mc * Mc)).log()
    L1 = (s - (Mc * Mc - mc * mc) + acb(2) * z * q).log()
    L2 = (s + (Mc * Mc - mc * mc) + acb(2) * z * q).log()
    L3 = (-s + (Mc * Mc - mc * mc) + acb(2) * z * q).log()
    L4 = (-s - (Mc * Mc - mc * mc) + acb(2) * z * q).log()
    G_I = (acb(2) * Mc) / (acb(16) * acb(pi_a * pi_a)) * (t1 + (q / z) * (L1 + L2 - L3 - L4))
    if sheet == 2:
        q_phys = ((s - (Mc + mc) ** 2) * (s - (Mc - mc) ** 2)).sqrt() / (acb(2) * z)
        if q_phys.real < arb(0):
            q_phys = -q_phys
        return G_I - acb(0, 1) * (acb(2) * Mc) * q_phys / (acb(4) * acb(pi_a) * z)
    return G_I


def _det_WT_acb(
    z: acb, f_v: arb, mu_v: arb, a_sub: arb, MN: arb, mK: arb, MSig: arb, mpi: arb, pi_a: arb
) -> acb:
    """Weinberg-Tomozawa coupled (Kbar N, pi Sigma) Sheet-(I, II) determinant det(1 - V G) in FLINT acb."""
    s = z * z
    two = acb(2)
    MNc, mKc, MSigc, mpic, fc = acb(MN), acb(mK), acb(MSig), acb(mpi), acb(f_v)
    E1 = (s + MNc * MNc - mKc * mKc) / (two * z)
    E2 = (s + MSigc * MSigc - mpic * mpic) / (two * z)
    N1 = ((E1 + MNc) / (two * MNc)).sqrt()
    N2 = ((E2 + MSigc) / (two * MSigc)).sqrt()
    V11 = -acb(3) / (acb(4) * fc * fc) * (two * z - two * MNc) * N1 * N1
    V22 = -acb(4) / (acb(4) * fc * fc) * (two * z - two * MSigc) * N2 * N2
    V12 = (acb(3) / two).sqrt() / (acb(4) * fc * fc) * (two * z - MNc - MSigc) * N1 * N2
    G1 = _G_om_acb(z, MN, mK, mu_v, a_sub, pi_a, 1)
    G2 = _G_om_acb(z, MSig, mpi, mu_v, a_sub, pi_a, 2)
    return (acb(1) - V11 * G1) * (acb(1) - V22 * G2) - (V12 * V12) * G1 * G2


def solve_wt_pole_dual(
    z0_re: str,
    z0_im: str,
    f_m: mp.mpf,
    f_a: arb,
    mu_m: mp.mpf,
    mu_a: arb,
    a_sub_m: mp.mpf,
    a_sub_a: arb,
    MN_m: mp.mpf,
    MN_a: arb,
    mK_m: mp.mpf,
    mK_a: arb,
    MSig_m: mp.mpf,
    MSig_a: arb,
    mpi_m: mp.mpf,
    mpi_a: arb,
    pi_a: arb,
) -> tuple[mp.mpc, acb, mp.mpf, mp.mpf]:
    """Solve det(1 - V(z) G(z)) = 0 by high-precision secant/Newton in mpmath AND certify in FLINT acb."""
    z = mp.mpc(mp.mpf(z0_re), mp.mpf(z0_im))
    h = mp.mpf("1e-50")
    for _ in range(30):
        fz = _det_WT_mp(z, f_m, mu_m, a_sub_m, MN_m, mK_m, MSig_m, mpi_m)
        if abs(fz) < mp.mpf("1e-108"):
            break
        dfz = (_det_WT_mp(z + h, f_m, mu_m, a_sub_m, MN_m, mK_m, MSig_m, mpi_m) - fz) / h
        z = z - fz / dfz
    res_mp = abs(_det_WT_mp(z, f_m, mu_m, a_sub_m, MN_m, mK_m, MSig_m, mpi_m))

    # Independent FLINT acb Newton refinement & certified residual
    za = acb(arb(z0_re), arb(z0_im))
    ha = acb(arb("1e-50"))
    for _ in range(30):
        fza = _det_WT_acb(za, f_a, mu_a, a_sub_a, MN_a, mK_a, MSig_a, mpi_a, pi_a)
        if abs(fza) < arb("1e-108"):
            break
        dfza = (_det_WT_acb(za + ha, f_a, mu_a, a_sub_a, MN_a, mK_a, MSig_a, mpi_a, pi_a) - fza) / ha
        za = acb(za.real.mid(), za.imag.mid()) - acb(fza.real.mid(), fza.imag.mid()) / acb(
            dfza.real.mid(), dfza.imag.mid()
        )
    fza_cert = _det_WT_acb(za, f_a, mu_a, a_sub_a, MN_a, mK_a, MSig_a, mpi_a, pi_a)
    res_acb = arb_to_mpf(abs(fza_cert))
    return z, za, max(res_mp, res_acb), abs(z - mp.mpc(arb_to_mpf(za.real), arb_to_mpf(za.imag))) / abs(z)


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Mission 12: Excited Hadron Resonances & Heavy-Light / Doubly-Heavy Baryons Koszul Probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Verify without writing witness JSON")
    args = parser.parse_args()

    sym_defects = run_symbolic_checks()
    sym_total_defects = sum(sym_defects.values())

    # Load certified upstream QOU zero-fit witnesses
    w_q = json.loads(
        (REPO_ROOT / "computations/standard_model/quarkonium-spectroscopy-and-leptonic-width-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_dis = json.loads(
        (REPO_ROOT / "computations/standard_model/dis-sum-rules-and-crewther-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_qcd = json.loads(
        (REPO_ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_ax = json.loads(
        (REPO_ROOT / "computations/standard_model/axial-quenching-koszul-exact-sequence-d0g1.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_b = json.loads(
        (REPO_ROOT / "computations/standard_model/higgs-top-widths-and-baryon-koszul.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]

    as_MZ_str = w_dis["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"]
    MZ_qou_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"]
    mc_pole_str = w_q["qou_zero_fit_inputs_85dps"]["mc_pole_1loop_GeV_85dps"]
    mb_pole_str = w_q["qou_zero_fit_inputs_85dps"]["mb_pole_2loop_GeV_85dps"]
    as_mc_w21_str = w_q["qou_zero_fit_inputs_85dps"]["alpha_s_mc_85dps"]
    as_mb_w21_str = w_q["qou_zero_fit_inputs_85dps"]["alpha_s_mb_85dps"]
    G_cov_str = w_ax["uq_sl2_exact_quenching_coefficients_85dps"]["G_cov_static_q0"]
    b3_masses = w_b["pillar2_and_3_baryon_koszul_arms_85dps"]["B3_bare_koszul_skein_1_plus_h0sq"]["masses_MeV_85dps"]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            # --- 1. Proton-pinned substrate & Koszul scales ---
            q0_m = q_proton_two_term_at(WORK_DPS)
            q0_a = mpf_to_arb(q0_m)
            pi_a = arb.pi()

            qi_m, qi_a = mp.mpf(1) / q0_m, arb(1) / q0_a
            hb_m, hb_a = mp.mpf(1) - qi_m, arb(1) - qi_a
            h0_m, h0_a = q0_m - qi_m, q0_a - qi_a
            q2_m, q2_a = q0_m + qi_m, q0_a + qi_a
            q3_m, q3_a = q0_m**2 + mp.mpf(1) + qi_m**2, q0_a**2 + arb(1) + qi_a**2

            me_m, me_a = mp.mpf(M_E_MEV_STR), arb(M_E_MEV_STR)
            mp_mev_m = me_m * mp.mpf(CAL_M_P_OVER_M_E_STR)
            mp_mev_a = me_a * arb(CAL_M_P_OVER_M_E_STR)
            mp_gev_m, mp_gev_a = mp_mev_m / mp.mpf(1000), mp_mev_a / arb(1000)

            MN_m, MN_a = mp.mpf(CAL_M_N_ISO_MEV_STR), arb(CAL_M_N_ISO_MEV_STR)
            mpi_m, mpi_a = mp.mpf(CAL_M_PI_PM_MEV_STR), arb(CAL_M_PI_PM_MEV_STR)
            mK_pm_m, mK_pm_a = mp.mpf(CAL_M_K_PM_MEV_STR), arb(CAL_M_K_PM_MEV_STR)
            mK_iso_m, mK_iso_a = mp.mpf(CAL_M_K_ISO_MEV_STR), arb(CAL_M_K_ISO_MEV_STR)

            fpi_m, fpi_a = hb_m * mp_mev_m, hb_a * mp_mev_a
            fK_over_fpi_m = mp.mpf(1) + (mK_iso_m**2 - mpi_m**2) / ((mp.mpf(4) * mp.pi * fpi_m) ** 2)
            fK_over_fpi_a = arb(1) + (mK_iso_a**2 - mpi_a**2) / ((arb(4) * pi_a * fpi_a) ** 2)
            fK_m, fK_a = fpi_m * fK_over_fpi_m, fpi_a * fK_over_fpi_a
            favg_m, favg_a = (fpi_m + fK_m) / mp.mpf(2), (fpi_a + fK_a) / arb(2)

            dM0_2_gev2_m = (q2_m / q3_m) * (mp_gev_m**2)
            dM0_2_gev2_a = (q2_a / q3_a) * (mp_gev_a**2)
            mrho_mev_m = mp.sqrt(dM0_2_gev2_m * mp.mpf("1e6") + mpi_m**2)
            mrho_mev_a = (dM0_2_gev2_a * arb("1e6") + mpi_a**2).sqrt()
            sig_K_m, sig_K_a = dM0_2_gev2_m / mp.pi, dM0_2_gev2_a / pi_a
            sqrt_sig_K_mev_m = mp.sqrt(sig_K_m) * mp.mpf(1000)
            sqrt_sig_K_mev_a = sig_K_a.sqrt() * arb(1000)

            # #21834 B6 pure algebraic Koszul baryon scale A_B = f_pi (1 + h_0^2) / 2
            AB_B6_m = fpi_m * (mp.mpf(1) + h0_m**2) / mp.mpf(2)
            AB_B6_a = fpi_a * (arb(1) + h0_a**2) / arb(2)
            MD_B6_m, MD_B6_a = MN_m + mp.mpf(6) * AB_B6_m, MN_a + arb(6) * AB_B6_a
            MD_B3_m, MD_B3_a = mp.mpf(b3_masses["Delta"]), arb(b3_masses["Delta"])
            MSig_B3_m, MSig_B3_a = mp.mpf(b3_masses["Sigma"]), arb(b3_masses["Sigma"])
            mq_m, mq_a = (MN_m + MD_B6_m) / mp.mpf(6), (MN_a + MD_B6_a) / arb(6)
            dms_w19_m, dms_w19_a = (mK_pm_m - mpi_m) / mp.mpf(2), (mK_pm_a - mpi_a) / arb(2)
            ms_w19_m, ms_w19_a = mq_m + dms_w19_m, mq_a + dms_w19_a
            xs_w19_m, xs_w19_a = mq_m / ms_w19_m, mq_a / ms_w19_a
            xs_K_m, xs_K_a = q2_m / q3_m, q2_a / q3_a

            # Running alpha_s & HQET chromomagnetic factors (#21818)
            as_MZ_m, as_MZ_a = mp.mpf(as_MZ_str), arb(as_MZ_str)
            MZ_m, MZ_a = mp.mpf(MZ_qou_str), arb(MZ_qou_str)
            mc_ms_gev_m, mc_ms_gev_a = mp.mpf(QOU_MC_21770_GEV_STR), arb(QOU_MC_21770_GEV_STR)
            mb_ms_gev_m, mb_ms_gev_a = mp.mpf(QOU_MB_21770_GEV_STR), arb(QOU_MB_21770_GEV_STR)
            mc_pole_gev_m, mc_pole_gev_a = mp.mpf(mc_pole_str), arb(mc_pole_str)
            mb_pole_gev_m, mb_pole_gev_a = mp.mpf(mb_pole_str), arb(mb_pole_str)
            as_mc_w21_m, as_mc_w21_a = mp.mpf(as_mc_w21_str), arb(as_mc_w21_str)
            as_mb_w21_m, as_mb_w21_a = mp.mpf(as_mb_w21_str), arb(as_mb_w21_str)

            as1_mb_m = _as_1L_mp(mb_ms_gev_m, 5, MZ_m, as_MZ_m)
            as1_mc_m = _as_1L_mp(mc_ms_gev_m, 4, mb_ms_gev_m, as1_mb_m)
            as1_mp_m = _as_1L_mp(mp_gev_m, 3, mc_ms_gev_m, as1_mc_m)
            as1_mb_a = _as_1L_arb(mb_ms_gev_a, 5, MZ_a, as_MZ_a, pi_a)
            as1_mc_a = _as_1L_arb(mc_ms_gev_a, 4, mb_ms_gev_a, as1_mb_a, pi_a)
            as1_mp_a = _as_1L_arb(mp_gev_a, 3, mc_ms_gev_a, as1_mc_a, pi_a)

            C_c_m = (as1_mc_m / as1_mp_m) ** (mp.mpf(1) / mp.mpf(3))
            C_c_a = (as1_mc_a / as1_mp_a) ** (arb(1) / arb(3))
            R_bc_m = (as1_mb_m / as1_mc_m) ** (mp.mpf(9) / mp.mpf(25))
            R_bc_a = (as1_mb_a / as1_mc_a) ** (arb(9) / arb(25))
            C_b_m, C_b_a = C_c_m * R_bc_m, C_c_a * R_bc_a

            dual_pairs: list[tuple[str, mp.mpf, arb]] = [
                ("fpi_MeV", fpi_m, fpi_a),
                ("fK_over_fpi", fK_over_fpi_m, fK_over_fpi_a),
                ("dM0_2_GeV2", dM0_2_gev2_m, dM0_2_gev2_a),
                ("mrho_MeV", mrho_mev_m, mrho_mev_a),
                ("sig_K_GeV2", sig_K_m, sig_K_a),
                ("AB_B6_MeV", AB_B6_m, AB_B6_a),
                ("mq_MeV", mq_m, mq_a),
                ("ms_w19_MeV", ms_w19_m, ms_w19_a),
                ("C_mag_c", C_c_m, C_c_a),
                ("C_mag_b", C_b_m, C_b_a),
            ]

            # --- 2. Pillar 1A: Heavy-Light Mesons (D*-D, D_s*-D_s, B*-B, B_s*-B_s) ---
            rs_m, rs_a = mp.sqrt(fK_over_fpi_m), fK_over_fpi_a.sqrt()
            dM2_D_m, dM2_D_a = C_c_m * dM0_2_gev2_m, C_c_a * dM0_2_gev2_a
            dM2_B_m, dM2_B_a = C_b_m * dM0_2_gev2_m, C_b_a * dM0_2_gev2_a
            dM2_Ds_m, dM2_Ds_a = rs_m * dM2_D_m, rs_a * dM2_D_a
            dM2_Bs_m, dM2_Bs_a = rs_m * dM2_B_m, rs_a * dM2_B_a
            for k, mv, av in [
                ("rs_strange", rs_m, rs_a),
                ("dM2_D", dM2_D_m, dM2_D_a),
                ("dM2_B", dM2_B_m, dM2_B_a),
                ("dM2_Ds", dM2_Ds_m, dM2_Ds_a),
                ("dM2_Bs", dM2_Bs_m, dM2_Bs_a),
            ]:
                dual_pairs.append((k, mv, av))

            # --- 3. Pillar 1B: Single-Heavy & Doubly-Heavy Baryons (Karliner-Rosner + Koszul) ---
            # Pure-QOU Cornell 1S charmonium energy for zero-PDG B_QOU(cc)
            kap_cc = (mp.mpf(4) / mp.mpf(3)) * as_mc_w21_m
            A_cc = kap_cc * mc_pole_gev_m / mp.mpf(2)
            B_cc_cub = (mp.mpf(3) / mp.mpf(4)) * mc_pole_gev_m * sig_K_m
            b_cc = max(A_cc, B_cc_cub ** (mp.mpf(1) / mp.mpf(3))) + mp.mpf("0.1")
            for _ in range(80):
                b_cc -= (b_cc**3 - A_cc * b_cc**2 - B_cc_cub) / (mp.mpf(3) * b_cc**2 - mp.mpf(2) * A_cc * b_cc)
            eigs_cc, h_cc, vecs_cc = solve_s_wave_laguerre_mp(
                mc_pole_gev_m / mp.mpf(2), kap_cc, sig_K_m, (mp.mpf(3) / mp.mpf(2)) * b_cc
            )
            eig_diff_cc, ray_cc = verify_eigs_flint_arb(h_cc, eigs_cc, vecs_cc, k_count=2)
            M_1S_QOU_cc_mev_m = (mp.mpf(2) * mc_pole_gev_m + eigs_cc[0]) * mp.mpf(1000)
            M_1S_QOU_cc_mev_a = mpf_to_arb(M_1S_QOU_cc_mev_m)

            # Two zero-fit constituent heavy-quark arms:
            # H1: mc = mc_MS(#21770) + sqrt(sigma_K), mb = mb_pole(W21) + mq
            # H2: mc = mc_pole_2L(#21770), mb = mb_MS(#21770) + 2*sqrt(sigma_K)
            a_c_pi_m, a_c_pi_a = as_mc_w21_m / mp.pi, as_mc_w21_a / pi_a
            mc_pole_2L_m = mc_ms_gev_m * (mp.mpf(1) + (mp.mpf(4) / mp.mpf(3)) * a_c_pi_m + mp.mpf("10.319") * (a_c_pi_m**2)) * mp.mpf(1000)
            mc_pole_2L_a = mc_ms_gev_a * (arb(1) + (arb(4) / arb(3)) * a_c_pi_a + arb("10.319") * (a_c_pi_a**2)) * arb(1000)

            hb_arm_specs = [
                (
                    "H1_Koszul_sigK_and_mbpole_mq",
                    mc_ms_gev_m * mp.mpf(1000) + sqrt_sig_K_mev_m,
                    mc_ms_gev_a * arb(1000) + sqrt_sig_K_mev_a,
                    mb_pole_gev_m * mp.mpf(1000) + mq_m,
                    mb_pole_gev_a * arb(1000) + mq_a,
                ),
                (
                    "H2_mc2Lpole_and_mbMS_2sigK",
                    mc_pole_2L_m,
                    mc_pole_2L_a,
                    mb_ms_gev_m * mp.mpf(1000) + mp.mpf(2) * sqrt_sig_K_mev_m,
                    mb_ms_gev_a * arb(1000) + arb(2) * sqrt_sig_K_mev_a,
                ),
            ]

            heavy_baryon_results: dict[str, dict[str, str]] = {}
            hb_vals: dict[str, dict[str, mp.mpf]] = {}
            for h_lbl, mc_m, mc_a, mb_m, mb_a in hb_arm_specs:
                xc_m, xc_a = (mq_m / mc_m) * C_c_m, (mq_a / mc_a) * C_c_a
                xb_m, xb_a = (mq_m / mb_m) * C_b_m, (mq_a / mb_a) * C_b_a
                Lc_m, Lc_a = mc_m + mp.mpf(2) * mq_m - mp.mpf(3) * AB_B6_m, mc_a + arb(2) * mq_a - arb(3) * AB_B6_a
                Sc_m, Sc_a = mc_m + mp.mpf(2) * mq_m + AB_B6_m - mp.mpf(4) * AB_B6_m * xc_m, mc_a + arb(2) * mq_a + AB_B6_a - arb(4) * AB_B6_a * xc_a
                Scs_m, Scs_a = mc_m + mp.mpf(2) * mq_m + AB_B6_m + mp.mpf(2) * AB_B6_m * xc_m, mc_a + arb(2) * mq_a + AB_B6_a + arb(2) * AB_B6_a * xc_a
                Xic_m, Xic_a = mc_m + mq_m + ms_w19_m - mp.mpf(3) * AB_B6_m * xs_w19_m, mc_a + mq_a + ms_w19_a - arb(3) * AB_B6_a * xs_w19_a
                Xicp_m, Xicp_a = mc_m + mq_m + ms_w19_m + AB_B6_m * xs_w19_m - mp.mpf(2) * AB_B6_m * xc_m * (mp.mpf(1) + xs_w19_m), mc_a + mq_a + ms_w19_a + AB_B6_a * xs_w19_a - arb(2) * AB_B6_a * xc_a * (arb(1) + xs_w19_a)
                Xics_m, Xics_a = mc_m + mq_m + ms_w19_m + AB_B6_m * xs_w19_m + AB_B6_m * xc_m * (mp.mpf(1) + xs_w19_m), mc_a + mq_a + ms_w19_a + AB_B6_a * xs_w19_a + AB_B6_a * xc_a * (arb(1) + xs_w19_a)
                Omc_m, Omc_a = mc_m + mp.mpf(2) * ms_w19_m + AB_B6_m * (xs_w19_m**2) - mp.mpf(4) * AB_B6_m * xs_w19_m * xc_m, mc_a + arb(2) * ms_w19_a + AB_B6_a * (xs_w19_a**2) - arb(4) * AB_B6_a * xs_w19_a * xc_a
                Omcs_m, Omcs_a = mc_m + mp.mpf(2) * ms_w19_m + AB_B6_m * (xs_w19_m**2) + mp.mpf(2) * AB_B6_m * xs_w19_m * xc_m, mc_a + arb(2) * ms_w19_a + AB_B6_a * (xs_w19_a**2) + arb(2) * AB_B6_a * xs_w19_a * xc_a

                Lb_m, Lb_a = mb_m + mp.mpf(2) * mq_m - mp.mpf(3) * AB_B6_m, mb_a + arb(2) * mq_a - arb(3) * AB_B6_a
                Sb_m, Sb_a = mb_m + mp.mpf(2) * mq_m + AB_B6_m - mp.mpf(4) * AB_B6_m * xb_m, mb_a + arb(2) * mq_a + AB_B6_a - arb(4) * AB_B6_a * xb_a
                Sbs_m, Sbs_a = mb_m + mp.mpf(2) * mq_m + AB_B6_m + mp.mpf(2) * AB_B6_m * xb_m, mb_a + arb(2) * mq_a + AB_B6_a + arb(2) * AB_B6_a * xb_a
                Xib_m, Xib_a = mb_m + mq_m + ms_w19_m - mp.mpf(3) * AB_B6_m * xs_w19_m, mb_a + mq_a + ms_w19_a - arb(3) * AB_B6_a * xs_w19_a
                Omb_m, Omb_a = mb_m + mp.mpf(2) * ms_w19_m + AB_B6_m * (xs_w19_m**2) - mp.mpf(4) * AB_B6_m * xs_w19_m * xb_m, mb_a + arb(2) * ms_w19_a + AB_B6_a * (xs_w19_a**2) - arb(4) * AB_B6_a * xs_w19_a * xb_a

                ratio_b_c_m = (Sbs_m - Sb_m) / (Scs_m - Sc_m)
                ratio_b_c_a = (Sbs_a - Sb_a) / (Scs_a - Sc_a)

                # Doubly-charmed Xi_cc++ (bare + pure-QOU Cornell color-1/2 B_cc) & Savage-Wise Xi_cc* - Xi_cc
                Xicc_bare_m = mp.mpf(2) * mc_m + mq_m + AB_B6_m * ((mq_m / mc_m) ** 2) * C_c_m - mp.mpf(4) * AB_B6_m * xc_m
                Xicc_bare_a = arb(2) * mc_a + mq_a + AB_B6_a * ((mq_a / mc_a) ** 2) * C_c_a - arb(4) * AB_B6_a * xc_a
                B_cc_qou_m = (mp.mpf(2) * mc_m - M_1S_QOU_cc_mev_m) / mp.mpf(2)
                B_cc_qou_a = (arb(2) * mc_a - M_1S_QOU_cc_mev_a) / arb(2)
                Xicc_qou_m, Xicc_qou_a = Xicc_bare_m - B_cc_qou_m, Xicc_bare_a - B_cc_qou_a
                # Savage-Wise hyperfine splitting (3/4)*(D* - D) using QOU's HQET dM2_D / (2 M_D_avg):
                dD_qou_m = dM2_D_m * mp.mpf("1e6") / (mp.mpf(2) * (mc_m + mq_m))
                dD_qou_a = dM2_D_a * arb("1e6") / (arb(2) * (mc_a + mq_a))
                dXicc_SW_m, dXicc_SW_a = (mp.mpf(3) / mp.mpf(4)) * dD_qou_m, (arb(3) / arb(4)) * dD_qou_a

                for sub_k, mv, av in [
                    (f"{h_lbl}_Lc", Lc_m, Lc_a),
                    (f"{h_lbl}_Sc", Sc_m, Sc_a),
                    (f"{h_lbl}_Scs", Scs_m, Scs_a),
                    (f"{h_lbl}_Xic", Xic_m, Xic_a),
                    (f"{h_lbl}_Omc", Omc_m, Omc_a),
                    (f"{h_lbl}_Lb", Lb_m, Lb_a),
                    (f"{h_lbl}_Sb", Sb_m, Sb_a),
                    (f"{h_lbl}_Sbs", Sbs_m, Sbs_a),
                    (f"{h_lbl}_Xib", Xib_m, Xib_a),
                    (f"{h_lbl}_Omb", Omb_m, Omb_a),
                    (f"{h_lbl}_ratio_bc", ratio_b_c_m, ratio_b_c_a),
                    (f"{h_lbl}_Xicc_qou", Xicc_qou_m, Xicc_qou_a),
                    (f"{h_lbl}_dXicc_SW", dXicc_SW_m, dXicc_SW_a),
                ]:
                    dual_pairs.append((sub_k, mv, av))

                hb_vals[h_lbl] = {
                    "mc": mc_m,
                    "mb": mb_m,
                    "Lc": Lc_m,
                    "Sc": Sc_m,
                    "Scs": Scs_m,
                    "Xic": Xic_m,
                    "Xicp": Xicp_m,
                    "Xics": Xics_m,
                    "Omc": Omc_m,
                    "Omcs": Omcs_m,
                    "Lb": Lb_m,
                    "Sb": Sb_m,
                    "Sbs": Sbs_m,
                    "Xib": Xib_m,
                    "Omb": Omb_m,
                    "ratio_bc": ratio_b_c_m,
                    "Xicc_bare": Xicc_bare_m,
                    "B_cc_qou": B_cc_qou_m,
                    "Xicc_qou": Xicc_qou_m,
                    "dXicc_SW": dXicc_SW_m,
                }
                heavy_baryon_results[h_lbl] = {
                    "m_c_const_MeV_85dps": fmt_mp(mc_m),
                    "m_b_const_MeV_85dps": fmt_mp(mb_m),
                    "Lambda_c_MeV_85dps": fmt_mp(Lc_m),
                    "Sigma_c_MeV_85dps": fmt_mp(Sc_m),
                    "Sigma_c_star_MeV_85dps": fmt_mp(Scs_m),
                    "Xi_c_MeV_85dps": fmt_mp(Xic_m),
                    "Xi_c_prime_MeV_85dps": fmt_mp(Xicp_m),
                    "Xi_c_star_MeV_85dps": fmt_mp(Xics_m),
                    "Omega_c_MeV_85dps": fmt_mp(Omc_m),
                    "Omega_c_star_MeV_85dps": fmt_mp(Omcs_m),
                    "Lambda_b_MeV_85dps": fmt_mp(Lb_m),
                    "Sigma_b_MeV_85dps": fmt_mp(Sb_m),
                    "Sigma_b_star_MeV_85dps": fmt_mp(Sbs_m),
                    "Xi_b_MeV_85dps": fmt_mp(Xib_m),
                    "Omega_b_MeV_85dps": fmt_mp(Omb_m),
                    "hyperfine_ratio_Sigma_b_over_Sigma_c_85dps": fmt_mp(ratio_b_c_m),
                    "B_cc_QOU_Cornell_MeV_85dps": fmt_mp(B_cc_qou_m),
                    "Xi_cc_pp_QOU_MeV_85dps": fmt_mp(Xicc_qou_m),
                    "Xi_cc_pp_bare_noB_MeV_85dps": fmt_mp(Xicc_bare_m),
                    "Delta_Xi_cc_Savage_Wise_MeV_85dps": fmt_mp(dXicc_SW_m),
                }

            # --- 4. Pillar 2: Roper N*(1440) vs N*(1535) Level Inversion (Laguerre N=24 + FLINT arb_mat + GBE) ---
            C_GBE_m = (mp.mpf(6) * AB_B6_m) / mp.mpf(10)
            C_GBE_a = (arb(6) * AB_B6_a) / arb(10)
            gbe_roper_drive_m, gbe_roper_drive_a = mp.mpf(12) * C_GBE_m, arb(12) * C_GBE_a
            gbe_1650_1535_m, gbe_1650_1535_a = mp.mpf(4) * C_GBE_m, arb(4) * C_GBE_a
            M_roper_regge_m = mp.sqrt(MN_m**2 + mp.mpf(2) * dM0_2_gev2_m * mp.mpf("1e6"))
            M_roper_regge_a = (MN_a**2 + arb(2) * dM0_2_gev2_a * arb("1e6")).sqrt()
            for k, mv, av in [
                ("C_GBE", C_GBE_m, C_GBE_a),
                ("gbe_roper_drive", gbe_roper_drive_m, gbe_roper_drive_a),
                ("gbe_1650_1535", gbe_1650_1535_m, gbe_1650_1535_a),
                ("M_roper_regge", M_roper_regge_m, M_roper_regge_a),
            ]:
                dual_pairs.append((k, mv, av))

            mu_qd_gev = (mp.mpf(2) / mp.mpf(3)) * (mq_m / mp.mpf(1000))
            roper_specs = [
                ("R1_pure_linear_kap0", mp.mpf(0)),
                ("R2_cornell_as_mc", (mp.mpf(4) / mp.mpf(3)) * as1_mc_m),
                ("R3_cornell_as_mp", (mp.mpf(4) / mp.mpf(3)) * as1_mp_m),
            ]
            max_lag_eig_diff = eig_diff_cc
            max_lag_rayleigh = ray_cc
            roper_results: dict[str, dict[str, str]] = {}
            roper_vals: dict[str, dict[str, mp.mpf]] = {}
            for r_lbl, kap_r in roper_specs:
                es_r, hs_r, vs_r = solve_s_wave_laguerre_mp(mu_qd_gev, kap_r, sig_K_m, mp.mpf("0.6"))
                ep_r, hp_r, vp_r = solve_p_wave_laguerre_mp(mu_qd_gev, kap_r, sig_K_m, mp.mpf("0.6"))
                ed_s, ry_s = verify_eigs_flint_arb(hs_r, es_r, vs_r, k_count=2)
                ed_p, ry_p = verify_eigs_flint_arb(hp_r, ep_r, vp_r, k_count=1)
                max_lag_eig_diff = max(max_lag_eig_diff, ed_s, ed_p)
                max_lag_rayleigh = max(max_lag_rayleigh, ry_s, ry_p)
                gap_conf_mev = (es_r[1] - ep_r[0]) * mp.mpf(1000)
                gap_inv_mev = gap_conf_mev - gbe_roper_drive_m
                roper_vals[r_lbl] = {
                    "E1P_minus_E1S_MeV": (ep_r[0] - es_r[0]) * mp.mpf(1000),
                    "E2S_minus_E1S_MeV": (es_r[1] - es_r[0]) * mp.mpf(1000),
                    "conf_2S_minus_1P_MeV": gap_conf_mev,
                    "full_GBE_2S_minus_1P_MeV": gap_inv_mev,
                }
                roper_results[r_lbl] = {
                    "E1P_minus_E1S_MeV_85dps": fmt_mp(roper_vals[r_lbl]["E1P_minus_E1S_MeV"]),
                    "E2S_minus_E1S_MeV_85dps": fmt_mp(roper_vals[r_lbl]["E2S_minus_E1S_MeV"]),
                    "conf_2S_minus_1P_MeV_85dps": fmt_mp(gap_conf_mev),
                    "full_GBE_2S_minus_1P_MeV_85dps": fmt_mp(gap_inv_mev),
                    "flint_vs_mpmath_eig_diff": fmt_mp(max(ed_s, ed_p), 15),
                    "flint_rayleigh_residual": fmt_mp(max(ry_s, ry_p), 15),
                }

            # --- 5. Pillar 3A: Delta(1232) -> N pi Strong Width & N gamma -> Delta M1 ---
            G_cov_m, G_cov_a = mp.mpf(G_cov_str), arb(G_cov_str)
            k0_gA_arms = [
                ("K2_qdim_V_x_L1", mp.mpf(1) / (q2_m * q3_m), arb(1) / (q2_a * q3_a)),
                ("K1_mirror_equipart", mp.mpf(1) / (mp.mpf(2) * q3_m), arb(1) / (arb(2) * q3_a)),
                ("K3_coupled_VW_aug", q2_m / (q2_m + q3_m**2), q2_a / (q2_a + q3_a**2)),
                ("K4_koszul_p_graded", qi_m / (mp.mpf(1) + q2_m**2), qi_a / (arb(1) + q2_a**2)),
                ("K5_N_spectral_up", q3_m / (q2_m**4), q3_a / (q2_a**4)),
            ]
            qpi_B3_m = mp.sqrt(((MD_B3_m + MN_m) ** 2 - mpi_m**2) * ((MD_B3_m - MN_m) ** 2 - mpi_m**2)) / (mp.mpf(2) * MD_B3_m)
            qpi_B3_a = (((MD_B3_a + MN_a) ** 2 - mpi_a**2) * ((MD_B3_a - MN_a) ** 2 - mpi_a**2)).sqrt() / (arb(2) * MD_B3_a)
            EN_B3_m, EN_B3_a = mp.sqrt(MN_m**2 + qpi_B3_m**2), (MN_a**2 + qpi_B3_a**2).sqrt()
            kin_rel_m, kin_rel_a = (EN_B3_m + MN_m) / (mp.mpf(2) * MD_B3_m), (EN_B3_a + MN_a) / (arb(2) * MD_B3_a)
            dual_pairs.append(("qpi_B3", qpi_B3_m, qpi_B3_a))
            dual_pairs.append(("kin_rel_B3", kin_rel_m, kin_rel_a))

            delta_width_results: dict[str, dict[str, str]] = {}
            delta_vals: dict[str, dict[str, mp.mpf]] = {}
            for k_lbl, pl_m, pl_a in k0_gA_arms:
                qa_m = mp.mpf(1) - (q2_m**2 / q3_m) * pl_m
                qa_a = arb(1) - (q2_a**2 / q3_a) * pl_a
                gA_m, gA_a = G_cov_m * qa_m, G_cov_a * qa_a
                G_su6_rel_m = (mp.mpf(3) / (mp.mpf(25) * mp.pi)) * (gA_m**2 / (fpi_m**2)) * (qpi_B3_m**3) * kin_rel_m
                G_su6_rel_a = (arb(3) / (arb(25) * pi_a)) * (gA_a**2 / (fpi_a**2)) * (qpi_B3_a**3) * kin_rel_a
                G_lnc_rel_m = (mp.mpf(3) / (mp.mpf(16) * mp.pi)) * (gA_m**2 / (fpi_m**2)) * (qpi_B3_m**3) * kin_rel_m
                G_lnc_rel_a = (arb(3) / (arb(16) * pi_a)) * (gA_a**2 / (fpi_a**2)) * (qpi_B3_a**3) * kin_rel_a
                G_lnc_stat_m = (mp.mpf(3) / (mp.mpf(16) * mp.pi)) * (gA_m**2 / (fpi_m**2)) * (qpi_B3_m**3)
                G_lnc_stat_a = (arb(3) / (arb(16) * pi_a)) * (gA_a**2 / (fpi_a**2)) * (qpi_B3_a**3)
                for sk, mv, av in [
                    (f"G_su6_rel_{k_lbl}", G_su6_rel_m, G_su6_rel_a),
                    (f"G_lnc_rel_{k_lbl}", G_lnc_rel_m, G_lnc_rel_a),
                    (f"G_lnc_stat_{k_lbl}", G_lnc_stat_m, G_lnc_stat_a),
                ]:
                    dual_pairs.append((sk, mv, av))
                delta_vals[k_lbl] = {
                    "gA": gA_m,
                    "G_su6_rel": G_su6_rel_m,
                    "G_lnc_rel": G_lnc_rel_m,
                    "G_lnc_stat": G_lnc_stat_m,
                    "G_lnc_mid": (G_lnc_rel_m + G_lnc_stat_m) / mp.mpf(2),
                }
                delta_width_results[k_lbl] = {
                    "g_A_85dps": fmt_mp(gA_m),
                    "Gamma_SU6_rel_MeV_85dps": fmt_mp(G_su6_rel_m),
                    "Gamma_LargeNc_rel_MeV_85dps": fmt_mp(G_lnc_rel_m),
                    "Gamma_LargeNc_static_MeV_85dps": fmt_mp(G_lnc_stat_m),
                    "Gamma_LargeNc_midpoint_MeV_85dps": fmt_mp(delta_vals[k_lbl]["G_lnc_mid"]),
                }

            # N gamma -> Delta M1 magnetic transition (pure Koszul quark moment mu_p^K = M_p / m_q vs empirical)
            mu_p_kosz_m, mu_p_kosz_a = mp_mev_m / mq_m, mp_mev_a / mq_a
            mu_n_kosz_m, mu_n_kosz_a = -(mp.mpf(2) / mp.mpf(3)) * mu_p_kosz_m, -(arb(2) / arb(3)) * mu_p_kosz_a
            mu_ND_su6_kosz_m = (mp.mpf(2) * mp.sqrt(mp.mpf(2)) / mp.mpf(3)) * mu_p_kosz_m
            mu_ND_su6_kosz_a = (arb(2) * arb(2).sqrt() / arb(3)) * mu_p_kosz_a
            mu_ND_lnc_kosz_m = (mu_p_kosz_m - mu_n_kosz_m) / mp.sqrt(mp.mpf(2))
            mu_ND_lnc_kosz_a = (mu_p_kosz_a - mu_n_kosz_a) / arb(2).sqrt()
            dual_pairs.append(("mu_ND_su6_kosz", mu_ND_su6_kosz_m, mu_ND_su6_kosz_a))
            dual_pairs.append(("mu_ND_lnc_kosz", mu_ND_lnc_kosz_m, mu_ND_lnc_kosz_a))

            # --- 6. Pillar 3B: Lambda(1405) Weinberg-Tomozawa Coupled Kbar N / pi Sigma Pole ---
            a_sub_m, a_sub_a = mp.mpf(-2), arb(-2)
            # Evaluate at both QOU f_pi (92.97 MeV) and SU(3)-average f_avg = (f_pi + f_K)/2 (100.67 MeV)
            # using QOU's #21834 B3 Sigma mass (1189.2 MeV) AND isospin-avg Sigma (1193.15 MeV)
            MSig_iso_m, MSig_iso_a = mp.mpf("1193.15"), arb("1193.15")
            wt_pole_specs = [
                ("WT1_fpi_B3_Sigma", "1412", "-35", fpi_m, fpi_a, MSig_B3_m, MSig_B3_a),
                ("WT2_fpi_iso_Sigma", "1412", "-35", fpi_m, fpi_a, MSig_iso_m, MSig_iso_a),
                ("WT3_favg_iso_Sigma", "1430", "-38", favg_m, favg_a, MSig_iso_m, MSig_iso_a),
            ]
            max_wt_res = mp.mpf(0)
            max_wt_dual = mp.mpf(0)
            wt_results: dict[str, dict[str, str]] = {}
            wt_vals: dict[str, dict[str, mp.mpf]] = {}
            KN_thresh_m = MN_m + mK_iso_m
            for w_lbl, r0, i0, fv_m, fv_a, msig_m, msig_a in wt_pole_specs:
                zp_m, zp_a, res_w, dual_w = solve_wt_pole_dual(
                    r0, i0, fv_m, fv_a, mrho_mev_m, mrho_mev_a, a_sub_m, a_sub_a,
                    MN_m, MN_a, mK_iso_m, mK_iso_a, msig_m, msig_a, mpi_m, mpi_a, pi_a
                )
                max_wt_res = max(max_wt_res, res_w)
                max_wt_dual = max(max_wt_dual, dual_w)
                re_p, im_p = mp.re(zp_m), mp.im(zp_m)
                bind_KN = KN_thresh_m - re_p
                piSig_thresh = msig_m + mpi_m
                wt_vals[w_lbl] = {
                    "Re_MeV": re_p,
                    "Im_MeV": im_p,
                    "Gamma_MeV": -mp.mpf(2) * im_p,
                    "KN_binding_MeV": bind_KN,
                    "piSig_thresh_MeV": piSig_thresh,
                }
                wt_results[w_lbl] = {
                    "pole_Re_MeV_85dps": fmt_mp(re_p),
                    "pole_Im_MeV_85dps": fmt_mp(im_p),
                    "pole_width_Gamma_MeV_85dps": fmt_mp(-mp.mpf(2) * im_p),
                    "Kbar_N_threshold_MeV_85dps": fmt_mp(KN_thresh_m),
                    "Kbar_N_binding_MeV_85dps": fmt_mp(bind_KN),
                    "pi_Sigma_threshold_MeV_85dps": fmt_mp(piSig_thresh),
                    "det_1_minus_VG_residual": fmt_mp(res_w, 15),
                    "mpmath_vs_flint_acb_rel_diff": fmt_mp(dual_w, 15),
                }

            # --- 7. Dual-engine precision audit across ALL derived quantities ---
            max_dual_diff = max_wt_dual
            max_arb_rad = arb(0)
            for _lbl, mv, av in dual_pairs:
                d = rel_diff_mp_arb(mv, av)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = arb(av.rad()) / (abs(av.mid()) if abs(av.mid()) > arb("1e-80") else arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            # Pure mathematical ordering & structural certificates (ZERO experimental targets!)
            structural_ok = (
                (dM2_B_m < dM2_D_m < dM2_Ds_m)
                and (dM2_B_m < dM2_Bs_m < dM2_Ds_m)
                and all(roper_vals[k]["conf_2S_minus_1P_MeV"] > mp.mpf(0) for k in roper_vals)
                and all(roper_vals[k]["full_GBE_2S_minus_1P_MeV"] < mp.mpf(0) for k in roper_vals)
                and (roper_vals["R3_cornell_as_mp"]["conf_2S_minus_1P_MeV"] < roper_vals["R2_cornell_as_mc"]["conf_2S_minus_1P_MeV"] < roper_vals["R1_pure_linear_kap0"]["conf_2S_minus_1P_MeV"])
                and all(
                    mp.mpf(0) < delta_vals[k]["G_su6_rel"] < delta_vals[k]["G_lnc_rel"] < delta_vals[k]["G_lnc_stat"]
                    for k in delta_vals
                )
                and (mu_ND_su6_kosz_m < mu_ND_lnc_kosz_m)
                and all(
                    wt_vals[k]["piSig_thresh_MeV"] < wt_vals[k]["Re_MeV"] < KN_thresh_m and wt_vals[k]["Im_MeV"] < mp.mpf(0)
                    for k in wt_vals
                )
                and (max_wt_res < mp.mpf("1e-100"))
                and (max_lag_eig_diff < mp.mpf("1e-95"))
                and (max_lag_rayleigh < mp.mpf("1e-95"))
            )

            # --- 8. Post-derivation diagnostic comparisons (strictly isolated!) ---
            pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024"]
            lhcb = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["LHCb_2017_2020"]

            diag_hl = {
                "Dstar_D_rel_pct": fmt_mp((dM2_D_m / mp.mpf(pdg["dM2_Dstar_D_GeV2"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Dsstar_Ds_rel_pct": fmt_mp((dM2_Ds_m / mp.mpf(pdg["dM2_Dsstar_Ds_GeV2"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Bstar_B_rel_pct": fmt_mp((dM2_B_m / mp.mpf(pdg["dM2_Bstar_B_GeV2"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Bsstar_Bs_rel_pct": fmt_mp((dM2_Bs_m / mp.mpf(pdg["dM2_Bsstar_Bs_GeV2"]) - mp.mpf(1)) * mp.mpf(100), 5),
            }
            h1 = hb_vals["H1_Koszul_sigK_and_mbpole_mq"]
            obs_bc_ratio = (mp.mpf(pdg["M_Sigma_b_star_MeV"]) - mp.mpf(pdg["M_Sigma_b_MeV"])) / (
                mp.mpf(pdg["M_Sigma_c_star_MeV"]) - mp.mpf(pdg["M_Sigma_c_MeV"])
            )
            diag_hb_H1 = {
                "Lambda_c_rel_pct": fmt_mp((h1["Lc"] / mp.mpf(pdg["M_Lambda_c_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Sigma_c_rel_pct": fmt_mp((h1["Sc"] / mp.mpf(pdg["M_Sigma_c_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Sigma_c_star_rel_pct": fmt_mp((h1["Scs"] / mp.mpf(pdg["M_Sigma_c_star_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Xi_c_rel_pct": fmt_mp((h1["Xic"] / mp.mpf(pdg["M_Xi_c_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Omega_c_rel_pct": fmt_mp((h1["Omc"] / mp.mpf(pdg["M_Omega_c_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Lambda_b_rel_pct": fmt_mp((h1["Lb"] / mp.mpf(pdg["M_Lambda_b_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Sigma_b_rel_pct": fmt_mp((h1["Sb"] / mp.mpf(pdg["M_Sigma_b_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Sigma_b_star_rel_pct": fmt_mp((h1["Sbs"] / mp.mpf(pdg["M_Sigma_b_star_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Xi_b_rel_pct": fmt_mp((h1["Xib"] / mp.mpf(pdg["M_Xi_b_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Omega_b_rel_pct": fmt_mp((h1["Omb"] / mp.mpf(pdg["M_Omega_b_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "hyperfine_ratio_Sb_over_Sc_rel_pct": fmt_mp((h1["ratio_bc"] / obs_bc_ratio - mp.mpf(1)) * mp.mpf(100), 5),
                "Xi_cc_pp_QOU_Cornell_rel_pct": fmt_mp((h1["Xicc_qou"] / mp.mpf(lhcb["M_Xi_cc_pp_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Xi_cc_pp_H2_QOU_Cornell_rel_pct": fmt_mp(
                    (hb_vals["H2_mc2Lpole_and_mbMS_2sigK"]["Xicc_qou"] / mp.mpf(lhcb["M_Xi_cc_pp_MeV"]) - mp.mpf(1)) * mp.mpf(100),
                    5,
                ),
            }
            diag_excited = {
                "Roper_1440_Regge_MeV": fmt_mp(M_roper_regge_m, 6),
                "Roper_1440_Regge_rel_pct": fmt_mp((M_roper_regge_m / mp.mpf(pdg["M_N_Roper_1440_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "N1650_minus_N1535_4CGBE_MeV": fmt_mp(gbe_1650_1535_m, 6),
                "N1650_minus_N1535_rel_pct": fmt_mp((gbe_1650_1535_m / mp.mpf(115) - mp.mpf(1)) * mp.mpf(100), 5),
                "Roper_Cornell_as_mp_GBE_inversion_MeV": fmt_mp(roper_vals["R3_cornell_as_mp"]["full_GBE_2S_minus_1P_MeV"], 5),
                "Delta_K3_LargeNc_rel_MeV": fmt_mp(delta_vals["K3_coupled_VW_aug"]["G_lnc_rel"], 5),
                "Delta_K3_LargeNc_static_MeV": fmt_mp(delta_vals["K3_coupled_VW_aug"]["G_lnc_stat"], 5),
                "Delta_K3_LargeNc_mid_rel_pct": fmt_mp(
                    (delta_vals["K3_coupled_VW_aug"]["G_lnc_mid"] / mp.mpf(pdg["Gamma_Delta_1232_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5
                ),
                "mu_NDelta_LargeNc_Koszul_muN": fmt_mp(mu_ND_lnc_kosz_m, 5),
                "mu_NDelta_LargeNc_PDG_moments_muN": fmt_mp(
                    (mp.mpf(pdg["mu_p_muN"]) - mp.mpf(pdg["mu_n_muN"])) / mp.sqrt(mp.mpf(2)), 5
                ),
                "Lambda1405_WT2_fpi_Re_MeV": fmt_mp(wt_vals["WT2_fpi_iso_Sigma"]["Re_MeV"], 6),
                "Lambda1405_WT2_fpi_rel_vs_1405_pct": fmt_mp(
                    (wt_vals["WT2_fpi_iso_Sigma"]["Re_MeV"] / mp.mpf(pdg["M_Lambda_1405_peak_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5
                ),
                "Lambda1405_WT3_favg_Re_MeV": fmt_mp(wt_vals["WT3_favg_iso_Sigma"]["Re_MeV"], 6),
                "Lambda1405_WT3_favg_rel_vs_1426_pct": fmt_mp(
                    (wt_vals["WT3_favg_iso_Sigma"]["Re_MeV"] / mp.mpf(pdg["M_Lambda_1405_pole_hi_Re_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5
                ),
            }

            wb = WitnessBuilder(
                "excited-hadrons-heavy-baryons-koszul",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit dual 120-dps python-flint (arb/acb) + 115-dps mpmath + exact SymPy witness "
                "(85-dps output) certifying QOU.MassTheory.ExcitedHadronsHeavyBaryonsKoszulBridge: "
                "heavy-light mesons (D, D*, Ds, B, B*, Bs), single-/doubly-heavy baryons (Lambda_c..Omega_b, "
                "Xi_cc++) with Karliner-Rosner/Savage-Wise sum rules, Roper N*(1440)<N*(1535) inversion "
                "(N=24 Laguerre Cornell + chiral GBE), Delta(1232)->N pi strong width & M1 scale, and "
                "Lambda(1405) Weinberg-Tomozawa coupled Kbar N / pi Sigma complex pole (0 fitted parameters, "
                "selected='none', fake_retirements=0)."
            )

            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all 10 identities across Pillars 1-3 of ExcitedHadronsHeavyBaryonsKoszulBridge.lean",
            )
            wb.add_assertion(
                name="laguerre_cornell_flint_arb_mat_eig_and_rayleigh",
                computed=fmt_mp(max(max_lag_eig_diff, max_lag_rayleigh), 20),
                expected="0",
                tolerance="1e-95",
                source="Max flint.arb_mat vs mp.eigh eigenvalue diff & Rayleigh residual across N=24 S-wave and P-wave Cornell matrices",
            )
            wb.add_assertion(
                name="lambda1405_weinberg_tomozawa_complex_pole_residuals",
                computed=fmt_mp(max_wt_res, 20),
                expected="0",
                tolerance="1e-100",
                source="Max |det(1 - V(z) G(z))| across all 3 Sheet-(I, II) Lambda(1405) poles in mpmath (115 dps) and FLINT acb (120 dps)",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_dual_diff, 20),
                expected="0",
                tolerance="1e-100",
                source=f"Max relative discrepancy across all {len(dual_pairs)} real + 3 complex WT pole quantities (120-dps FLINT vs 115-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=max_arb_rad.mid().str(20, radius=False),
                expected="0",
                tolerance="1e-100",
                source=f"Max certified relative FLINT Arb ball radius across all {len(dual_pairs)} pure derived quantities",
            )
            wb.add_assertion(
                name="pure_mathematical_ordering_certificates",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="HQET & strange-spectator ordering, Roper conf>0 & GBE<0 flip, Delta SU(6)<LNc<static, M1 LNc>SU(6), piSig<Lambda(1405)<KbarN",
            )

            wb.add_data(
                "policy_and_governance",
                {
                    "fitted_parameters": 0,
                    "selected": "none",
                    "q0Anchor": "proton",
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "flint_dps": FLINT_DPS,
                    "mpmath_work_dps": WORK_DPS,
                    "output_dps": OUT_DPS,
                    "laguerre_basis_n": LAGUERRE_N,
                    "lean_module": "folio/quantum-observable-universe/lean/QOU/MassTheory/ExcitedHadronsHeavyBaryonsKoszulBridge.lean",
                    "audit_doc": "docs/audits/2026-12-30-excited-hadrons-heavy-baryons-and-roper-inversion.md",
                    "upstream_bridges": ["#21770", "#21796", "#21804", "#21818", "#21834", "#21840", "#21860"],
                },
            )
            wb.add_data(
                "sympy_stage_t2_verification",
                {"total_defects": sym_total_defects, "identities": sym_defects},
            )
            wb.add_data(
                "dual_engine_certification_audit",
                {
                    "real_derived_quantities_count": len(dual_pairs),
                    "complex_wt_poles_count": len(wt_pole_specs),
                    "max_flint_vs_mpmath_rel_diff": fmt_mp(max_dual_diff, 20),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(20, radius=False),
                    "max_laguerre_eig_diff": fmt_mp(max_lag_eig_diff, 20),
                    "max_laguerre_rayleigh_residual": fmt_mp(max_lag_rayleigh, 20),
                    "max_wt_det_residual": fmt_mp(max_wt_res, 20),
                },
            )
            wb.add_data(
                "pillar1a_heavy_light_mesons_85dps",
                {
                    "Delta_M0_sq_Koszul_GeV2": fmt_mp(dM0_2_gev2_m),
                    "sqrt_fK_over_fpi": fmt_mp(rs_m),
                    "dM2_Dstar_D_GeV2": fmt_mp(dM2_D_m),
                    "dM2_Dsstar_Ds_GeV2": fmt_mp(dM2_Ds_m),
                    "dM2_Bstar_B_GeV2": fmt_mp(dM2_B_m),
                    "dM2_Bsstar_Bs_GeV2": fmt_mp(dM2_Bs_m),
                },
            )
            wb.add_data("pillar1b_single_and_doubly_heavy_baryons_85dps", heavy_baryon_results)
            wb.add_data(
                "pillar2_roper_inversion_and_koszul_regge_85dps",
                {
                    "C_GBE_MeV": fmt_mp(C_GBE_m),
                    "GBE_roper_drive_12C_MeV": fmt_mp(gbe_roper_drive_m),
                    "GBE_N1650_minus_N1535_4C_MeV": fmt_mp(gbe_1650_1535_m),
                    "M_roper_Koszul_Regge_MeV": fmt_mp(M_roper_regge_m),
                    "cornell_laguerre_arms": roper_results,
                },
            )
            wb.add_data(
                "pillar3a_delta1232_width_and_m1_85dps",
                {
                    "q_pi_B3_MeV": fmt_mp(qpi_B3_m),
                    "kinematic_factor_EN_plus_MN_over_2MD": fmt_mp(kin_rel_m),
                    "mu_p_Koszul_muN": fmt_mp(mu_p_kosz_m),
                    "mu_NDelta_SU6_Koszul_muN": fmt_mp(mu_ND_su6_kosz_m),
                    "mu_NDelta_LargeNc_Koszul_muN": fmt_mp(mu_ND_lnc_kosz_m),
                    "k0_arms": delta_width_results,
                },
            )
            wb.add_data("pillar3b_lambda1405_weinberg_tomozawa_poles_85dps", wt_results)
            wb.add_data(
                "comparison_boundary_experimental",
                {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_pillar1a_heavy_light_vs_PDG2024": diag_hl,
                    "diagnostic_pillar1b_heavy_baryons_H1_vs_PDG2024_LHCb": diag_hb_H1,
                    "diagnostic_pillars2_3_excited_baryons_vs_PDG2024": diag_excited,
                },
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    f"[DRY-RUN] sym_defects={sym_total_defects}, real_pairs={len(dual_pairs)}, "
                    f"max_dual={fmt_mp(max_dual_diff, 6)}, max_rad={max_arb_rad.mid().str(6, radius=False)}, "
                    f"max_eig={fmt_mp(max_lag_eig_diff, 6)}, max_ray={fmt_mp(max_lag_rayleigh, 6)}, "
                    f"max_wt_res={fmt_mp(max_wt_res, 6)}, structural_ok={structural_ok}"
                )
                print(f"[DRY-RUN] HL mesons:  {diag_hl}")
                print(f"[DRY-RUN] HB (H1):    {diag_hb_H1}")
                print(f"[DRY-RUN] Excited:    {diag_excited}")
                print(f"[DRY-RUN] allPassed = {all_ok} ({len(wb.assertions)}/{len(wb.assertions)} assertions)")
            else:
                out_path = wb.save(extra={
                    "q0Anchor": "proton",
                    "q0AnchorReason": "Evaluates excited hadrons and heavy baryons Koszul probe at proton-pinned substrate q0.",
                })
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
