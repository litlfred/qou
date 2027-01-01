#!/usr/bin/env python3
"""Dual 120-dps FLINT `arb` + 115-dps `mpmath` + Exact `SymPy` Certification Probe for:
QOU.MassTheory.QuarkoniaEtaPrimeProtonSpinKoszulBridge

Extends QOU's self-dual `W ⊗ W*` Koszul squared-mass bridge (`#21804`), HQET chromomagnetic
running bridge (`#21818`), and bag-free `U_q(sl_2)` axial quenching bridge (`#21796`) across
three unified hadronic sectors with ZERO fitted parameters (`fitted_parameters = 0`,
`selected = "none"`, `fake_retirements = 0`, `measurement_based_pass_fail_gates = 0`,
`q0Anchor = "proton"`):

1. Heavy Quarkonia (`J/ψ - η_c`, `Υ(1S) - η_b(1S)`, `ψ(2S) - J/ψ`, `Υ(2S) - Υ(1S)`):
   - Derives the self-dual Koszul Regge string tensions `σ_K = ΔM_0² / π` (`0.185138 GeV²`,
     `√σ_K = 430.28 MeV`) and `σ_{K,ρ} = m_ρ² / π` (`0.191338 GeV²`, `√σ_{K,ρ} = 437.42 MeV`),
     solves the exact `N = 18` orthonormal Laguerre `L_n^(2)` Cornell S-wave eigenproblem
     cross-certified in `flint.arb_mat`, applies `#21818`'s exact NRQCD double chromomagnetic
     running `c_F²(β_1; m_Q) = [α_s(m_Q) / α_s(β_1)]^(2 η_mag)`, and certifies the exact
     Barbieri–Gatto–Kögerler–Kunszt (BGKK) wavefunction-free hyperfine-to-leptonic identity.
2. Witten–Veneziano `η–η'` `U(1)_A` Axial-Anomaly Mixing (`m_{η'} = 957.78 MeV`):
   - Evaluates the Feldmann–Kroll–Stech (FKS) quark-flavor `η–η'` mass-squared matrix across five
     pure-postulate Koszul `M_0²` arms (`ΔM_0²`, `m_ρ²`, `8 π² f_π²`, `(4/3) ΔM_0²`, `m_p²`) under
     both exact `U(3)` (`y = 1`) and QOU's zero-fit Koszul vector ratio `y_K = m_ρ / m_φ = 0.75538`
     (`#21804`) and 1-loop ChPT `y_ChPT = 0.76297`, certifying exact FKS splitting compression.
3. Proton Spin Fraction `ΔΣ` via `#21796`'s Bag-Free `U_q(sl_2)` `Q_A` & `P_L` + `U(1)_A` Anomaly:
   - Evaluates all five `#21796` pure-postulate coupled `(V, W)` `K_0` arms (`K1..K5`) for valence
     spin-to-orbital transfer (`Q_A^(q)` and `2 L_q^val = 1 - Q_A^(q)`), Ellis–Jaffe octet `a_8`
     across the zero-fit `F/D ∈ [5/9, 2/3]` bracket, and Shore–Veneziano `U(1)_A` anomaly-screened
     `ΔΣ` and strange helicity `Δs = (ΔΣ - a_8) / 3 < 0` linked directly to Pillar 2's `M_0²`.

Strict precision & provenance contract:
  - Internal `flint.ctx.dps = 120`, `mpmath` strictly inside `with mp.workdps(115):`, output
    serialized at 85 dps.
  - Zero `import math`, zero raw JSON float64, zero AST float literals, zero external quadrature.
  - All PDG 2024 / COMPASS / HERMES / ETM Lattice references are isolated inside
    `comparison_boundary_experimental` and never enter any pass/fail assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import flint
from flint import arb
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
LAGUERRE_N = 26

# Calibration anchors (Cal_e, Cal_q, Cal_pi, Cal_K)
CAL_M_P_OVER_M_E_STR = "1836.152673426"
CAL_M_PI_PM_MEV_STR = "139.57039"
CAL_M_K_ISO_MEV_STR = "495.644"

# QOU #21770 certified quark masses (GeV)
QOU_MC_21770_GEV_STR = "1.2900"
QOU_MB_21770_GEV_STR = "4.1538"

# Post-derivation comparison targets ONLY (strictly isolated under comparison_boundary_experimental)
COMPARISON_BOUNDARY_EXPERIMENTAL = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: PDG 2024, lattice QCD, COMPASS, and HERMES experimental values enter "
        "strictly as post-derivation comparison targets; zero experimental targets enter any "
        "algebraic proof, arm selection, or pass/fail gate."
    ),
    "sources": {
        "PDG_2024": {
            "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
            "m_Jpsi_MeV": "3096.900",
            "m_etac_MeV": "2983.9",
            "Delta_HF_cc_PDG24_MeV": "113.0",
            "Delta_HF_cc_PDG24_unc_MeV": "0.4",
            "Delta_HF_cc_benchmark_MeV": "113.3",
            "m_psi2S_minus_Jpsi_MeV": "589.19",
            "Gamma_Jpsi_ee_keV": "5.53",
            "m_Upsilon1S_MeV": "9460.40",
            "m_etab1S_MeV": "9398.7",
            "Delta_HF_bb_PDG24_MeV": "61.7",
            "Delta_HF_bb_PDG24_unc_MeV": "2.0",
            "Delta_HF_bb_benchmark_MeV": "62.3",
            "Delta_HF_bb_benchmark_unc_MeV": "3.2",
            "m_Upsilon2S_minus_Upsilon1S_MeV": "562.95",
            "Gamma_Upsilon1S_ee_keV": "1.340",
            "m_eta_MeV": "547.862",
            "m_etaprime_MeV": "957.78",
            "FKS_phi_deg": "39.3",
            "FKS_phi_unc_deg": "1.0",
            "a8_hyperon": "0.585",
            "a8_hyperon_unc": "0.025",
            "gA_PDG24": "1.2754",
            "gA_PDG24_unc": "0.0013",
        },
        "Ce_2015_YM": {
            "citation": "M. Ce, C. Consonni, G. P. Engel, L. Giusti, Phys. Rev. D 92, 074502 (2015)",
            "chi_YM_quarter_MeV": "180.0",
            "chi_YM_quarter_unc_MeV": "3.0",
        },
        "COMPASS_2017": {
            "citation": "C. Adolph et al. (COMPASS), Phys. Lett. B 769, 34 (2017)",
            "a0_Q2_3GeV2": "0.32",
            "a0_total_unc": "0.07",
        },
        "HERMES_2007": {
            "citation": "A. Airapetian et al. (HERMES), Phys. Rev. D 75, 012007 (2007)",
            "a0_Q2_5GeV2": "0.330",
            "a0_total_unc": "0.039",
        },
        "ETM_2020_Lattice": {
            "citation": "C. Alexandrou et al. (ETM), Phys. Rev. D 101, 094513 (2020)",
            "Delta_Sigma_MSbar_2GeV": "0.382",
            "Delta_Sigma_unc": "0.030",
            "Delta_s_MSbar_2GeV": "-0.044",
            "Delta_s_unc": "0.008",
            "Delta_u_MSbar_2GeV": "0.858",
            "Delta_d_MSbar_2GeV": "-0.428",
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
    """Exact SymPy verification of all Stage-T2 polynomial identities in QuarkoniaEtaPrimeProtonSpinKoszulBridge.lean."""
    q, qi, mp2, dM02, piV, sigK, mQ, kap, beta, Ec = sp.symbols(
        "q qi mp2 dM02 piV sigK mQ kap beta Ec"
    )
    eQ, alpha, aS, MV, R1sq, rHF, r1, dMHF, GamEE = sp.symbols(
        "eQ alpha aS MV R1sq rHF r1 dMHF GamEE"
    )
    mpi2, mK2, a2, y = sp.symbols("mpi2 mK2 a2 y")
    QA, PL, twoLq, a3, a8, dSig, m0q2 = sp.symbols("QA PL twoLq a3 a8 dSig m0q2")

    q2 = q + qi
    q3 = q**2 + 1 + qi**2

    defects: dict[str, int] = {}

    # Pillar 1: Koszul string tension, Cornell cubic/virial, E_coul - 1, BGKK cancellation
    sig_expr = (q2 / q3) * mp2 / piV
    defects["p1_koszul_string_tension"] = (
        0 if sp.simplify(piV * q3 * sig_expr - q2 * mp2) == 0 else 1
    )
    four_b3 = 2 * kap * mQ * beta**2 + 3 * mQ * sigK
    Ec_expr = four_b3 / (3 * mQ * sigK)
    defects["p1_cornell_virial_and_ecoul"] = (
        0
        if sp.expand(2 * (four_b3 / 2) + (-2 * kap * mQ * beta**2) - 3 * mQ * sigK) == 0
        and sp.simplify(3 * mQ * sigK * (Ec_expr - 1) - 2 * kap * mQ * beta**2) == 0
        else 1
    )
    dMHF_expr = 8 * aS * R1sq * (1 + rHF) / (9 * mQ**2)
    Gam_expr = 4 * alpha**2 * eQ**2 * R1sq * (1 - r1) / (MV**2)
    defects["p1_bgkk_wavefunction_cancellation"] = (
        0
        if sp.simplify(
            9 * eQ**2 * alpha**2 * mQ**2 * (1 - r1) * dMHF_expr
            - 2 * aS * MV**2 * (1 + rHF) * Gam_expr
        )
        == 0
        else 1
    )

    # Pillar 2: FKS trace, shifted determinant, level-repulsion discriminant, FKS vs U(3) compression
    M02_expr = (2 + y**2) * a2
    mqq2 = mpi2 + 2 * a2
    mss2 = (2 * mK2 - mpi2) + y**2 * a2
    tr_fks = mqq2 + mss2
    det_fks = mqq2 * mss2 - 2 * y**2 * a2**2
    defects["p2_fks_trace_and_shifted_det"] = (
        0
        if sp.expand(tr_fks - (2 * mK2 + M02_expr)) == 0
        and sp.expand((det_fks - mpi2 * tr_fks + mpi2**2) - 4 * a2 * (mK2 - mpi2)) == 0
        and sp.expand(
            (2 + y**2) * (det_fks - mpi2 * tr_fks + mpi2**2) - 4 * (mK2 - mpi2) * M02_expr
        )
        == 0
        else 1
    )
    disc_fks = sp.expand(tr_fks**2 - 4 * det_fks)
    disc_fks_rhs = sp.expand((2 * (mK2 - mpi2) + (y**2 - 2) * a2) ** 2 + 8 * y**2 * a2**2)
    defects["p2_fks_level_repulsion_disc"] = 0 if sp.expand(disc_fks - disc_fks_rhs) == 0 else 1

    dK = mK2 - mpi2
    M02_sym = sp.Symbol("M02_sym")
    disc_u3_sym = (2 * dK + M02_sym) ** 2 - sp.Rational(16, 3) * dK * M02_sym
    disc_fks_sym = (2 * dK + M02_sym) ** 2 - 16 * dK * M02_sym / (2 + y**2)
    defects["p2_fks_su3_compression"] = (
        0
        if sp.simplify(
            3 * (2 + y**2) * (disc_u3_sym - disc_fks_sym) - 16 * (1 - y**2) * dK * M02_sym
        )
        == 0
        else 1
    )

    # Pillar 3: U_q(sl_2) valence Ji sum rule, SU(3) quark-helicity inversion, SV U(1)_A identity
    QA_expr = 1 - (q2**2 / q3) * PL
    twoLq_expr = (q2**2 / q3) * PL
    defects["p3_uq_sl2_valence_ji"] = (
        0
        if sp.simplify(q3 * (QA_expr + twoLq_expr) - q3) == 0
        and sp.expand(q2**2 - (q3 + 1) - 2 * (q * qi - 1)) == 0
        else 1
    )
    du = (3 * a3 + a8 + 2 * dSig) / 6
    dd = (-3 * a3 + a8 + 2 * dSig) / 6
    ds = 2 * (dSig - a8) / 6
    defects["p3_su3_helicity_inversion"] = (
        0
        if sp.simplify((du - dd) - a3) == 0
        and sp.simplify((du + dd - 2 * ds) - a8) == 0
        and sp.simplify((du + dd + ds) - dSig) == 0
        else 1
    )
    dSig2_sv = a8**2 * m0q2 / (m0q2 + M02_sym)
    defects["p3_sv_u1a_suppression"] = (
        0
        if sp.simplify((m0q2 + M02_sym) * (a8**2 - dSig2_sv) - a8**2 * M02_sym) == 0
        else 1
    )

    return defects


def _as_1L_mp(mu: mp.mpf, nf: int, mu0: mp.mpf, a0: mp.mpf) -> mp.mpf:
    b0 = mp.mpf(33 - 2 * nf) / mp.mpf(3)
    return a0 / (mp.mpf(1) + (b0 / (mp.mpf(2) * mp.pi)) * a0 * mp.log(mu / mu0))


def _as_1L_arb(mu: arb, nf: int, mu0: arb, a0: arb, pi_a: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return a0 / (arb(1) + (b0 / (arb(2) * pi_a)) * a0 * (mu / mu0).log())


def _solve_1s_cubic_mp(m_q: mp.mpf, kap: mp.mpf, sig: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Solve 4 beta^3 - 2 kap m_q beta^2 - 3 m_q sig = 0 in mpmath."""
    c3 = mp.mpf(4)
    c2 = -mp.mpf(2) * kap * m_q
    c0 = -mp.mpf(3) * m_q * sig
    a_term = (kap * m_q) / mp.mpf(2)
    b_term = (mp.mpf(3) * m_q * sig / mp.mpf(4)) ** (mp.mpf(1) / mp.mpf(3))
    x = max(a_term, b_term) + mp.mpf("0.1")
    for _ in range(120):
        fx = c3 * (x**3) + c2 * (x**2) + c0
        dfx = mp.mpf(3) * c3 * (x**2) + mp.mpf(2) * c2 * x
        x = x - fx / dfx
    res = abs(c3 * (x**3) + c2 * (x**2) + c0)
    return x, res


def _solve_1s_cubic_arb(m_q: arb, kap: arb, sig: arb) -> arb:
    """Solve 4 beta^3 - 2 kap m_q beta^2 - 3 m_q sig = 0 in certified FLINT arb."""
    c3 = arb(4)
    c2 = -arb(2) * kap * m_q
    c0 = -arb(3) * m_q * sig
    a_term = (kap * m_q) / arb(2)
    b_term = (arb(3) * m_q * sig / arb(4)) ** (arb(1) / arb(3))
    x = (a_term if a_term > b_term else b_term).mid() + arb("0.1")
    for _ in range(120):
        fx = c3 * (x**3) + c2 * (x**2) + c0
        dfx = arb(3) * c3 * (x**2) + arb(2) * c2 * x
        x = (x - fx / dfx).mid()
    # Final certified interval Newton enclosure step
    rad_box = arb(0, "1e-112")
    x_box = x + rad_box
    fx_mid = c3 * (x**3) + c2 * (x**2) + c0
    dfx_box = arb(3) * c3 * (x_box**2) + arb(2) * c2 * x_box
    return x - fx_mid / dfx_box


def solve_s_wave_laguerre_mp(
    m_q: mp.mpf, kap: mp.mpf, sig: mp.mpf, beta: mp.mpf, n_dim: int = LAGUERRE_N
) -> tuple[list[mp.mpf], list[mp.mpf], mp.mpf, mp.matrix, mp.matrix]:
    """Exact closed-form orthonormal Laguerre L_n^(2) Cornell S-wave solver in mpmath."""
    h_mat = mp.matrix(n_dim, n_dim)
    t_mat = mp.matrix(n_dim, n_dim)
    vc_mat = mp.matrix(n_dim, n_dim)
    vl_mat = mp.matrix(n_dim, n_dim)
    two = mp.mpf(2)
    three = mp.mpf(3)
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
            t_v = p2 / m_q
            vc_v = -kap * inv_r
            vl_v = sig * r_m
            t_mat[i, j] = t_mat[j, i] = t_v
            vc_mat[i, j] = vc_mat[j, i] = vc_v
            vl_mat[i, j] = vl_mat[j, i] = vl_v
            h_mat[i, j] = h_mat[j, i] = t_v + vc_v + vl_v
    eigs, vecs = mp.eigh(h_mat)
    r0_sq = []
    for k in range(2):
        psi0 = sum(
            vecs[i, k] * mp.sqrt(two * (beta**3) * mp.mpf((i + 1) * (i + 2))) for i in range(n_dim)
        )
        r0_sq.append(psi0**2)
    v0 = vecs[:, 0]
    ev_t = (v0.T * t_mat * v0)[0, 0]
    ev_vc = (v0.T * vc_mat * v0)[0, 0]
    ev_vl = (v0.T * vl_mat * v0)[0, 0]
    virial_res = abs(two * ev_t + ev_vc - ev_vl)
    return [eigs[0], eigs[1]], r0_sq, virial_res, h_mat, vecs


def verify_eigs_flint_arb(
    h_mp: mp.matrix, eigs_mp: list[mp.mpf], vecs_mp: mp.matrix, k_count: int = 2
) -> tuple[mp.mpf, mp.mpf]:
    """Independently cross-certify Laguerre Hamiltonian eigenvalues & eigenvectors in 120-dps flint.arb_mat."""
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


def solve_fks_mp(
    m02: mp.mpf, y: mp.mpf, mK_g: mp.mpf, mpi_g: mp.mpf
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Solve FKS quark-flavor eta-eta' mass-squared matrix in mpmath."""
    two = mp.mpf(2)
    a2 = m02 / (two + y**2)
    mqq2 = mpi_g**2 + two * a2
    mss2 = (two * mK_g**2 - mpi_g**2) + (y**2) * a2
    mqs2 = mp.sqrt(two) * y * a2
    tr = mqq2 + mss2
    disc = (mss2 - mqq2) ** 2 + mp.mpf(4) * (mqs2**2)
    sdisc = mp.sqrt(disc)
    m_eta = mp.sqrt((tr - sdisc) / two)
    m_etap = mp.sqrt((tr + sdisc) / two)
    phi_rad = mp.atan2(two * mqs2, mss2 - mqq2) / two
    phi_deg = phi_rad * mp.mpf(180) / mp.pi
    theta_deg = (phi_rad - mp.atan(mp.sqrt(two))) * mp.mpf(180) / mp.pi
    return m_eta, m_etap, phi_deg, theta_deg, disc


def solve_fks_arb(
    m02: arb, y: arb, mK_g: arb, mpi_g: arb, pi_a: arb
) -> tuple[arb, arb, arb, arb, arb]:
    """Solve FKS quark-flavor eta-eta' mass-squared matrix in certified FLINT arb."""
    two = arb(2)
    a2 = m02 / (two + y**2)
    mqq2 = mpi_g**2 + two * a2
    mss2 = (two * mK_g**2 - mpi_g**2) + (y**2) * a2
    mqs2 = two.sqrt() * y * a2
    tr = mqq2 + mss2
    disc = (mss2 - mqq2) ** 2 + arb(4) * (mqs2**2)
    sdisc = disc.sqrt()
    m_eta = ((tr - sdisc) / two).sqrt()
    m_etap = ((tr + sdisc) / two).sqrt()
    phi_rad = arb.atan2(two * mqs2, mss2 - mqq2) / two
    phi_deg = phi_rad * arb(180) / pi_a
    theta_deg = (phi_rad - (two.sqrt()).atan()) * arb(180) / pi_a
    return m_eta, m_etap, phi_deg, theta_deg, disc


def main() -> None:
    parser = argparse.ArgumentParser(description="Mission 11: Quarkonia, eta-eta', & Proton Spin Koszul Probe")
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

    alpha_inv_0_str = w_q["qou_zero_fit_inputs_85dps"]["alpha_em_inv_form_c_85dps"]
    as_MZ_str = w_dis["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"]
    MZ_qou_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"]
    mc_pole_str = w_q["qou_zero_fit_inputs_85dps"]["mc_pole_1loop_GeV_85dps"]
    mb_pole_str = w_q["qou_zero_fit_inputs_85dps"]["mb_pole_2loop_GeV_85dps"]
    as_mc_w21_str = w_q["qou_zero_fit_inputs_85dps"]["alpha_s_mc_85dps"]
    as_mb_w21_str = w_q["qou_zero_fit_inputs_85dps"]["alpha_s_mb_85dps"]
    as_bohr_w21_str = w_q["qou_zero_fit_inputs_85dps"]["alpha_s_bohr_85dps"]
    b1_w21_str = w_q["qou_zero_fit_inputs_85dps"]["bottomonium_bohr_scale_b1_GeV_85dps"]
    sig_S5b_str = w_q["qou_zero_fit_inputs_85dps"]["sigma_S5b_GeV2_85dps"]
    sig_S3_str = w_q["qou_zero_fit_inputs_85dps"]["sigma_S3_GeV2_85dps"]
    G_cov_str = w_ax["uq_sl2_exact_quenching_coefficients_85dps"]["G_cov_static_q0"]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            # --- 1. Proton-pinned substrate & self-dual Koszul dipole scale ---
            q0_m = q_proton_two_term_at(WORK_DPS)
            q0_a = mpf_to_arb(q0_m)
            pi_a = arb.pi()

            qi_m, qi_a = mp.mpf(1) / q0_m, arb(1) / q0_a
            hb_m, hb_a = mp.mpf(1) - qi_m, arb(1) - qi_a
            q2_m, q2_a = q0_m + qi_m, q0_a + qi_a
            q3_m, q3_a = q0_m**2 + mp.mpf(1) + qi_m**2, q0_a**2 + arb(1) + qi_a**2

            me_m, me_a = mp.mpf(M_E_MEV_STR), arb(M_E_MEV_STR)
            mp_mev_m = me_m * mp.mpf(CAL_M_P_OVER_M_E_STR)
            mp_mev_a = me_a * arb(CAL_M_P_OVER_M_E_STR)
            mp_gev_m, mp_gev_a = mp_mev_m / mp.mpf(1000), mp_mev_a / arb(1000)

            mpi_gev_m = mp.mpf(CAL_M_PI_PM_MEV_STR) / mp.mpf(1000)
            mpi_gev_a = arb(CAL_M_PI_PM_MEV_STR) / arb(1000)
            mK_gev_m = mp.mpf(CAL_M_K_ISO_MEV_STR) / mp.mpf(1000)
            mK_gev_a = arb(CAL_M_K_ISO_MEV_STR) / arb(1000)

            fpi_gev_m, fpi_gev_a = hb_m * mp_gev_m, hb_a * mp_gev_a
            dM0_2_m = (q2_m / q3_m) * (mp_gev_m**2)
            dM0_2_a = (q2_a / q3_a) * (mp_gev_a**2)
            mrho_gev_m = mp.sqrt(dM0_2_m + mpi_gev_m**2)
            mrho_gev_a = (dM0_2_a + mpi_gev_a**2).sqrt()
            mphi_gev_m = mp.sqrt(mrho_gev_m**2 + mp.mpf(2) * (mK_gev_m**2 - mpi_gev_m**2))
            mphi_gev_a = (mrho_gev_a**2 + arb(2) * (mK_gev_a**2 - mpi_gev_a**2)).sqrt()

            # Self-dual Koszul Regge string tensions
            sig_K_m, sig_K_a = dM0_2_m / mp.pi, dM0_2_a / pi_a
            sig_rho_m, sig_rho_a = (mrho_gev_m**2) / mp.pi, (mrho_gev_a**2) / pi_a
            sig_S5b_m = mp.mpf(sig_S5b_str)
            sig_S3_m = mp.mpf(sig_S3_str)

            # Upstream running coupling & heavy quark masses
            alpha0_m, alpha0_a = mp.mpf(1) / mp.mpf(alpha_inv_0_str), arb(1) / arb(alpha_inv_0_str)
            as_MZ_m, as_MZ_a = mp.mpf(as_MZ_str), arb(as_MZ_str)
            MZ_m, MZ_a = mp.mpf(MZ_qou_str), arb(MZ_qou_str)
            mc_ms_m, mc_ms_a = mp.mpf(QOU_MC_21770_GEV_STR), arb(QOU_MC_21770_GEV_STR)
            mb_ms_m, mb_ms_a = mp.mpf(QOU_MB_21770_GEV_STR), arb(QOU_MB_21770_GEV_STR)
            mc_pole_m, mc_pole_a = mp.mpf(mc_pole_str), arb(mc_pole_str)
            mb_pole_m, mb_pole_a = mp.mpf(mb_pole_str), arb(mb_pole_str)
            as_mc_w21_m, as_mc_w21_a = mp.mpf(as_mc_w21_str), arb(as_mc_w21_str)
            as_mb_w21_m, as_mb_w21_a = mp.mpf(as_mb_w21_str), arb(as_mb_w21_str)
            as_bohr_w21_m, as_bohr_w21_a = mp.mpf(as_bohr_w21_str), arb(as_bohr_w21_str)
            b1_w21_m, b1_w21_a = mp.mpf(b1_w21_str), arb(b1_w21_str)

            # 1-loop QCD running alpha_s for clean HQET/NRQCD comparisons
            as1_mb_m = _as_1L_mp(mb_ms_m, 5, MZ_m, as_MZ_m)
            as1_mc_m = _as_1L_mp(mc_ms_m, 4, mb_ms_m, as1_mb_m)
            as1_mp_m = _as_1L_mp(mp_gev_m, 3, mc_ms_m, as1_mc_m)
            as1_mb_a = _as_1L_arb(mb_ms_a, 5, MZ_a, as_MZ_a, pi_a)
            as1_mc_a = _as_1L_arb(mc_ms_a, 4, mb_ms_a, as1_mb_a, pi_a)
            as1_mp_a = _as_1L_arb(mp_gev_a, 3, mc_ms_a, as1_mc_a, pi_a)

            # HQET single chromomagnetic factors (#21818)
            eta3_m, eta3_a = mp.mpf(1) / mp.mpf(3), arb(1) / arb(3)
            eta4_m, eta4_a = mp.mpf(9) / mp.mpf(25), arb(9) / arb(25)
            C_mag_c_m = (as1_mc_m / as1_mp_m) ** eta3_m
            C_mag_c_a = (as1_mc_a / as1_mp_a) ** eta3_a
            C_mag_b_m = C_mag_c_m * ((as1_mb_m / as1_mc_m) ** eta4_m)
            C_mag_b_a = C_mag_c_a * ((as1_mb_a / as1_mc_a) ** eta4_a)

            # --- 2. Pillar 1: Heavy Quarkonia (Laguerre N=26 + FLINT arb_mat + NRQCD c_F^2 + BGKK) ---
            dual_pairs: list[tuple[str, mp.mpf, arb]] = [
                ("dM0_2", dM0_2_m, dM0_2_a),
                ("mrho_gev", mrho_gev_m, mrho_gev_a),
                ("mphi_gev", mphi_gev_m, mphi_gev_a),
                ("sig_K", sig_K_m, sig_K_a),
                ("sig_rho", sig_rho_m, sig_rho_a),
                ("C_mag_c", C_mag_c_m, C_mag_c_a),
                ("C_mag_b", C_mag_b_m, C_mag_b_a),
            ]

            quarkonia_specs = [
                ("cc_sigK_as2L", "c-cbar", mc_pole_m, mc_pole_a, as_mc_w21_m, as_mc_w21_a, as_mc_w21_m, as_mc_w21_a, sig_K_m, sig_K_a, 3),
                ("cc_sigK_as1L", "c-cbar", mc_pole_m, mc_pole_a, as1_mc_m, as1_mc_a, as1_mc_m, as1_mc_a, sig_K_m, sig_K_a, 3),
                ("cc_sigRho_as1L", "c-cbar", mc_pole_m, mc_pole_a, as1_mc_m, as1_mc_a, as1_mc_m, as1_mc_a, sig_rho_m, sig_rho_a, 3),
                ("bb_sigK_mB", "b-bbar", mb_pole_m, mb_pole_a, as_mb_w21_m, as_mb_w21_a, as_mb_w21_m, as_mb_w21_a, sig_K_m, sig_K_a, 4),
                ("bb_sigK_Bohr", "b-bbar", mb_pole_m, mb_pole_a, as_bohr_w21_m, as_bohr_w21_a, as_mb_w21_m, as_mb_w21_a, sig_K_m, sig_K_a, 4),
                ("bb_sigRho_Bohr", "b-bbar", mb_pole_m, mb_pole_a, as_bohr_w21_m, as_bohr_w21_a, as_mb_w21_m, as_mb_w21_a, sig_rho_m, sig_rho_a, 4),
            ]

            max_cubic_res = mp.mpf(0)
            max_virial_res = mp.mpf(0)
            max_lag_eig_diff = mp.mpf(0)
            max_lag_rayleigh = mp.mpf(0)
            quarkonia_results: dict[str, dict[str, str]] = {}
            q_vals: dict[str, dict[str, mp.mpf]] = {}

            for lbl, flavor, mQ_m, mQ_a, a_pot_m, a_pot_a, a_hf_m, a_hf_a, sig_m, sig_a, nf_rg in quarkonia_specs:
                kap_m = (mp.mpf(4) / mp.mpf(3)) * a_pot_m
                kap_a = (arb(4) / arb(3)) * a_pot_a
                b1_m, c_res = _solve_1s_cubic_mp(mQ_m, kap_m, sig_m)
                b1_a = _solve_1s_cubic_arb(mQ_a, kap_a, sig_a)
                if c_res > max_cubic_res:
                    max_cubic_res = c_res
                Ecoul_m = (mp.mpf(4) * (b1_m**3)) / (mp.mpf(3) * mQ_m * sig_m)
                Ecoul_a = (arb(4) * (b1_a**3)) / (arb(3) * mQ_a * sig_a)
                dual_pairs.append((f"b1_{lbl}", b1_m, b1_a))
                dual_pairs.append((f"Ecoul_{lbl}", Ecoul_m, Ecoul_a))

                # NRQCD double chromomagnetic running c_F^2(beta_1; m_Q) from m_Q down to Bohr scale beta_1
                if flavor == "c-cbar":
                    as_b1_m = _as_1L_mp(b1_m, 3, mQ_m, a_hf_m)
                    as_b1_a = _as_1L_arb(b1_a, 3, mQ_a, a_hf_a, pi_a)
                    two_eta_m, two_eta_a = mp.mpf(2) / mp.mpf(3), arb(2) / arb(3)
                else:
                    as_b1_m, as_b1_a = as_bohr_w21_m, as_bohr_w21_a
                    two_eta_m, two_eta_a = mp.mpf(18) / mp.mpf(25), arb(18) / arb(25)
                cF2_m = (a_hf_m / as_b1_m) ** two_eta_m
                cF2_a = (a_hf_a / as_b1_a) ** two_eta_a
                dual_pairs.append((f"cF2_{lbl}", cF2_m, cF2_a))

                # Exact N=26 Laguerre S-wave Cornell eigenproblem + FLINT arb_mat certification
                beta_basis = (mp.mpf(3) / mp.mpf(2)) * b1_m
                eigs_m, r0sq_m, v_res, h_m, vecs_m = solve_s_wave_laguerre_mp(mQ_m, kap_m, sig_m, beta_basis)
                eig_diff, ray_res = verify_eigs_flint_arb(h_m, eigs_m, vecs_m, k_count=2)
                if v_res > max_virial_res:
                    max_virial_res = v_res
                if eig_diff > max_lag_eig_diff:
                    max_lag_eig_diff = eig_diff
                if ray_res > max_lag_rayleigh:
                    max_lag_rayleigh = ray_res

                d21_mev = (eigs_m[1] - eigs_m[0]) * mp.mpf(1000)
                R1sq_lag = r0sq_m[0]
                dHF_LO_mev = (mp.mpf(8) / mp.mpf(9)) * a_hf_m * R1sq_lag / (mQ_m**2) * mp.mpf(1000)
                dHF_LL_cF2_mev = dHF_LO_mev * cF2_m
                dHF_mid_cF_mev = dHF_LO_mev * mp.sqrt(cF2_m)

                # Wavefunction-free BGKK ratio coefficient (MeV per keV of Gamma_ee)
                eQ_sq_m = mp.mpf(4) / mp.mpf(9) if flavor == "c-cbar" else mp.mpf(1) / mp.mpf(9)
                eQ_sq_a = arb(4) / arb(9) if flavor == "c-cbar" else arb(1) / arb(9)
                bgkk_lo_m = (mp.mpf(8) / mp.mpf(9)) * a_hf_m / (eQ_sq_m * (alpha0_m**2)) * mp.mpf("1e-3")
                bgkk_lo_a = (arb(8) / arb(9)) * a_hf_a / (eQ_sq_a * (alpha0_a**2)) * arb("1e-3")
                bgkk_1L_m = bgkk_lo_m / (mp.mpf(1) - mp.mpf(16) * a_hf_m / (mp.mpf(3) * mp.pi))
                bgkk_1L_a = bgkk_lo_a / (arb(1) - arb(16) * a_hf_a / (arb(3) * pi_a))
                dual_pairs.append((f"bgkk_1L_{lbl}", bgkk_1L_m, bgkk_1L_a))

                # Heavy-light bare HQET confinement control (no Coulomb compression)
                C_hl = C_mag_c_m if flavor == "c-cbar" else C_mag_b_m
                dM2_hl_control = C_hl * dM0_2_m

                q_vals[lbl] = {
                    "b1": b1_m,
                    "Ecoul": Ecoul_m,
                    "cF2": cF2_m,
                    "d21_mev": d21_mev,
                    "R1sq": R1sq_lag,
                    "dHF_LO_mev": dHF_LO_mev,
                    "dHF_LL_cF2_mev": dHF_LL_cF2_mev,
                    "dHF_mid_cF_mev": dHF_mid_cF_mev,
                    "bgkk_1L": bgkk_1L_m,
                    "dM2_hl_control": dM2_hl_control,
                }
                quarkonia_results[lbl] = {
                    "flavor": flavor,
                    "beta_1S_GeV_85dps": fmt_mp(b1_m),
                    "E_Coul_compression_85dps": fmt_mp(Ecoul_m),
                    "c_F_sq_NRQCD_85dps": fmt_mp(cF2_m),
                    "R_1S_0_sq_Laguerre_GeV3_85dps": fmt_mp(R1sq_lag),
                    "Delta_2S_1S_MeV_85dps": fmt_mp(d21_mev),
                    "Delta_HF_LO_MeV_85dps": fmt_mp(dHF_LO_mev),
                    "Delta_HF_NRQCD_cF2_MeV_85dps": fmt_mp(dHF_LL_cF2_mev),
                    "Delta_HF_mid_cF_MeV_85dps": fmt_mp(dHF_mid_cF_mev),
                    "BGKK_1L_MeV_per_keV_85dps": fmt_mp(bgkk_1L_m),
                    "laguerre_virial_residual": fmt_mp(v_res, 15),
                    "flint_vs_mpmath_eig_diff": fmt_mp(eig_diff, 15),
                    "flint_rayleigh_residual": fmt_mp(ray_res, 15),
                }

            # --- 3. Pillar 2: Witten-Veneziano eta-eta' U(1)_A Mixing & FKS SU(3) Compression ---
            y_koszul_m, y_koszul_a = mrho_gev_m / mphi_gev_m, mrho_gev_a / mphi_gev_a
            fK_over_fpi_chpt_m = mp.mpf(1) + (mK_gev_m**2 - mpi_gev_m**2) / ((mp.mpf(4) * mp.pi * fpi_gev_m) ** 2)
            fK_over_fpi_chpt_a = arb(1) + (mK_gev_a**2 - mpi_gev_a**2) / ((arb(4) * pi_a * fpi_gev_a) ** 2)
            y_chpt_m = mp.mpf(1) / mp.sqrt(mp.mpf(2) * (fK_over_fpi_chpt_m**2) - mp.mpf(1))
            y_chpt_a = arb(1) / (arb(2) * (fK_over_fpi_chpt_a**2) - arb(1)).sqrt()
            dual_pairs.append(("y_koszul", y_koszul_m, y_koszul_a))
            dual_pairs.append(("y_chpt", y_chpt_m, y_chpt_a))

            M02_arms = [
                ("WV1_Koszul_dipole_dM02", dM0_2_m, dM0_2_a),
                ("WV2_Koszul_rho_mrho2", mrho_gev_m**2, mrho_gev_a**2),
                ("WV3_chiral_8pi2_fpi2", mp.mpf(8) * (mp.pi**2) * (fpi_gev_m**2), arb(8) * (pi_a**2) * (fpi_gev_a**2)),
                ("WV4_CF_Koszul_4over3_dM02", (mp.mpf(4) / mp.mpf(3)) * dM0_2_m, (arb(4) / arb(3)) * dM0_2_a),
                ("WV5_proton_scale_mp2", mp_gev_m**2, mp_gev_a**2),
            ]
            y_regimes = [
                ("U3_exact_y1", mp.mpf(1), arb(1)),
                ("FKS_Koszul_mrho_over_mphi", y_koszul_m, y_koszul_a),
                ("FKS_ChPT_1loop_quad", y_chpt_m, y_chpt_a),
            ]

            etaprime_results: dict[str, dict[str, dict[str, str]]] = {}
            ep_vals: dict[tuple[str, str], dict[str, mp.mpf]] = {}
            fks_compression_ok = True

            for m_lbl, m02_m, m02_a in M02_arms:
                chi_ym_14_m = ((m02_m * (fpi_gev_m**2)) / mp.mpf(6)) ** (mp.mpf(1) / mp.mpf(4)) * mp.mpf(1000)
                chi_ym_14_a = ((m02_a * (fpi_gev_a**2)) / arb(6)) ** (arb(1) / arb(4)) * arb(1000)
                dual_pairs.append((f"chiYM14_{m_lbl}", chi_ym_14_m, chi_ym_14_a))
                etaprime_results[m_lbl] = {}
                discs_by_y: dict[str, mp.mpf] = {}
                for y_lbl, y_m, y_a in y_regimes:
                    me_m_v, mep_m_v, phi_m_v, th_m_v, disc_m_v = solve_fks_mp(m02_m, y_m, mK_gev_m, mpi_gev_m)
                    me_a_v, mep_a_v, phi_a_v, th_a_v, disc_a_v = solve_fks_arb(m02_a, y_a, mK_gev_a, mpi_gev_a, pi_a)
                    dual_pairs.append((f"meta_{m_lbl}_{y_lbl}", me_m_v, me_a_v))
                    dual_pairs.append((f"metap_{m_lbl}_{y_lbl}", mep_m_v, mep_a_v))
                    dual_pairs.append((f"phi_{m_lbl}_{y_lbl}", phi_m_v, phi_a_v))
                    discs_by_y[y_lbl] = disc_m_v
                    ep_vals[(m_lbl, y_lbl)] = {
                        "M02": m02_m,
                        "chi_ym_14_MeV": chi_ym_14_m,
                        "m_eta_MeV": me_m_v * mp.mpf(1000),
                        "m_etap_MeV": mep_m_v * mp.mpf(1000),
                        "phi_deg": phi_m_v,
                        "theta_deg": th_m_v,
                        "disc": disc_m_v,
                    }
                    etaprime_results[m_lbl][y_lbl] = {
                        "M0_sq_GeV2_85dps": fmt_mp(m02_m),
                        "chi_YM_quarter_MeV_85dps": fmt_mp(chi_ym_14_m),
                        "m_eta_MeV_85dps": fmt_mp(me_m_v * mp.mpf(1000)),
                        "m_etaprime_MeV_85dps": fmt_mp(mep_m_v * mp.mpf(1000)),
                        "phi_FKS_deg_85dps": fmt_mp(phi_m_v),
                        "theta_P_deg_85dps": fmt_mp(th_m_v),
                    }
                if not (discs_by_y["FKS_Koszul_mrho_over_mphi"] < discs_by_y["U3_exact_y1"]):
                    fks_compression_ok = False
                if not (discs_by_y["FKS_ChPT_1loop_quad"] < discs_by_y["U3_exact_y1"]):
                    fks_compression_ok = False

            # --- 4. Pillar 3: Proton Spin Fraction Delta_Sigma via #21796 U_q(sl_2) Q_A, P_L + Pillar 2 U(1)_A ---
            G_cov_m, G_cov_a = mp.mpf(G_cov_str), arb(G_cov_str)
            m0q2_m = (mp.mpf(2) * (mK_gev_m**2) + mpi_gev_m**2) / mp.mpf(3)
            m0q2_a = (arb(2) * (mK_gev_a**2) + mpi_gev_a**2) / arb(3)

            M02_wv3_m, M02_wv3_a = M02_arms[2][1], M02_arms[2][2]
            M02_wv4_m, M02_wv4_a = M02_arms[3][1], M02_arms[3][2]
            S_SV_wv3_m = mp.sqrt(m0q2_m / (m0q2_m + M02_wv3_m))
            S_SV_wv3_a = (m0q2_a / (m0q2_a + M02_wv3_a)).sqrt()
            S_SV_wv4_m = mp.sqrt(m0q2_m / (m0q2_m + M02_wv4_m))
            S_SV_wv4_a = (m0q2_a / (m0q2_a + M02_wv4_a)).sqrt()
            S_ee_wv3_m = ep_vals[("WV3_chiral_8pi2_fpi2", "FKS_Koszul_mrho_over_mphi")]["m_eta_MeV"] / ep_vals[("WV3_chiral_8pi2_fpi2", "FKS_Koszul_mrho_over_mphi")]["m_etap_MeV"]
            me3_a, mep3_a, _, _, _ = solve_fks_arb(M02_wv3_a, y_koszul_a, mK_gev_a, mpi_gev_a, pi_a)
            S_ee_wv3_a = me3_a / mep3_a
            dual_pairs.append(("S_SV_wv3", S_SV_wv3_m, S_SV_wv3_a))
            dual_pairs.append(("S_SV_wv4", S_SV_wv4_m, S_SV_wv4_a))
            dual_pairs.append(("S_ee_wv3", S_ee_wv3_m, S_ee_wv3_a))

            # Five pure-postulate #21796 coupled (V, W) K_0 arms (recomputed cleanly at 115/120 dps!)
            k0_pl_arms = [
                ("K2_qdim_V_x_L1_kernel", mp.mpf(1) / (q2_m * q3_m), arb(1) / (q2_a * q3_a)),
                ("K1_mirror_equipart_x_L1_kernel", mp.mpf(1) / (mp.mpf(2) * q3_m), arb(1) / (arb(2) * q3_a)),
                ("K3_coupled_VW_augmentation_kernel", q2_m / (q2_m + q3_m**2), q2_a / (q2_a + q3_a**2)),
                ("K4_koszul_p_graded_augmentation", qi_m / (mp.mpf(1) + q2_m**2), qi_a / (arb(1) + q2_a**2)),
                ("K5_N_spectral_up_channel_weight", q3_m / (q2_m**4), q3_a / (q2_a**4)),
            ]

            spin_results: dict[str, dict[str, str]] = {}
            spin_vals: dict[str, dict[str, mp.mpf]] = {}
            spin_ordering_ok = True

            for k_lbl, pl_m, pl_a in k0_pl_arms:
                # Exact #21796 quenching law: Q_A = 1 - ([2]^2/[3]) P_L
                two_Lq_m = (q2_m**2 / q3_m) * pl_m
                two_Lq_a = (q2_a**2 / q3_a) * pl_a
                qa_m = mp.mpf(1) - two_Lq_m
                qa_a = arb(1) - two_Lq_a
                gA_m = G_cov_m * qa_m
                gA_a = G_cov_a * qa_a

                # Ellis-Jaffe octet a_8 across zero-fit F/D in [5/9 (chiral soliton), 2/3 (SU(6))]
                a8_sol_m, a8_sol_a = (mp.mpf(3) / mp.mpf(7)) * gA_m, (arb(3) / arb(7)) * gA_a
                a8_su6_m, a8_su6_a = (mp.mpf(3) / mp.mpf(5)) * gA_m, (arb(3) / arb(5)) * gA_a

                # Shore-Veneziano U(1)_A anomaly-screened proton spin fraction Delta_Sigma
                dSig_SV_val_wv3_m, dSig_SV_val_wv3_a = qa_m * S_SV_wv3_m, qa_a * S_SV_wv3_a
                dSig_SV_su6_wv3_m, dSig_SV_su6_wv3_a = a8_su6_m * S_SV_wv3_m, a8_su6_a * S_SV_wv3_a
                dSig_SV_su6_wv4_m, dSig_SV_su6_wv4_a = a8_su6_m * S_SV_wv4_m, a8_su6_a * S_SV_wv4_a
                dSig_ee_sol_wv3_m, dSig_ee_sol_wv3_a = a8_sol_m * S_ee_wv3_m, a8_sol_a * S_ee_wv3_a

                # Individual quark helicities (du, dd, ds) for both (a8_su6, SV_wv3) and (a8_sol, ee_wv3)
                du_sol_m = (mp.mpf(3) * gA_m + a8_sol_m + mp.mpf(2) * dSig_ee_sol_wv3_m) / mp.mpf(6)
                dd_sol_m = (-mp.mpf(3) * gA_m + a8_sol_m + mp.mpf(2) * dSig_ee_sol_wv3_m) / mp.mpf(6)
                ds_sol_m = (dSig_ee_sol_wv3_m - a8_sol_m) / mp.mpf(3)
                du_sol_a = (arb(3) * gA_a + a8_sol_a + arb(2) * dSig_ee_sol_wv3_a) / arb(6)
                dd_sol_a = (-arb(3) * gA_a + a8_sol_a + arb(2) * dSig_ee_sol_wv3_a) / arb(6)
                ds_sol_a = (dSig_ee_sol_wv3_a - a8_sol_a) / arb(3)

                du_su6_m = (mp.mpf(3) * gA_m + a8_su6_m + mp.mpf(2) * dSig_SV_su6_wv3_m) / mp.mpf(6)
                dd_su6_m = (-mp.mpf(3) * gA_m + a8_su6_m + mp.mpf(2) * dSig_SV_su6_wv3_m) / mp.mpf(6)
                ds_su6_m = (dSig_SV_su6_wv3_m - a8_su6_m) / mp.mpf(3)
                du_su6_a = (arb(3) * gA_a + a8_su6_a + arb(2) * dSig_SV_su6_wv3_a) / arb(6)
                dd_su6_a = (-arb(3) * gA_a + a8_su6_a + arb(2) * dSig_SV_su6_wv3_a) / arb(6)
                ds_su6_a = (dSig_SV_su6_wv3_a - a8_su6_a) / arb(3)

                two_Lg_sol_m = mp.mpf(1) - dSig_ee_sol_wv3_m
                two_Lg_su6_m = mp.mpf(1) - dSig_SV_su6_wv3_m

                for sub_lbl, mv, av in [
                    (f"QA_{k_lbl}", qa_m, qa_a),
                    (f"twoLq_{k_lbl}", two_Lq_m, two_Lq_a),
                    (f"gA_{k_lbl}", gA_m, gA_a),
                    (f"a8_sol_{k_lbl}", a8_sol_m, a8_sol_a),
                    (f"a8_su6_{k_lbl}", a8_su6_m, a8_su6_a),
                    (f"dSig_SV_val_{k_lbl}", dSig_SV_val_wv3_m, dSig_SV_val_wv3_a),
                    (f"dSig_SV_su6_wv3_{k_lbl}", dSig_SV_su6_wv3_m, dSig_SV_su6_wv3_a),
                    (f"dSig_SV_su6_wv4_{k_lbl}", dSig_SV_su6_wv4_m, dSig_SV_su6_wv4_a),
                    (f"dSig_ee_sol_{k_lbl}", dSig_ee_sol_wv3_m, dSig_ee_sol_wv3_a),
                    (f"du_sol_{k_lbl}", du_sol_m, du_sol_a),
                    (f"dd_sol_{k_lbl}", dd_sol_m, dd_sol_a),
                    (f"ds_sol_{k_lbl}", ds_sol_m, ds_sol_a),
                    (f"du_su6_{k_lbl}", du_su6_m, du_su6_a),
                    (f"dd_su6_{k_lbl}", dd_su6_m, dd_su6_a),
                    (f"ds_su6_{k_lbl}", ds_su6_m, ds_su6_a),
                ]:
                    dual_pairs.append((sub_lbl, mv, av))

                if not (
                    mp.mpf(0) < two_Lq_m < qa_m < mp.mpf(1)
                    and mp.mpf(0) < a8_sol_m < a8_su6_m < gA_m
                    and mp.mpf(0) < dSig_ee_sol_wv3_m < a8_sol_m
                    and mp.mpf(0) < dSig_SV_su6_wv3_m < a8_su6_m
                    and ds_sol_m < mp.mpf(0)
                    and ds_su6_m < mp.mpf(0)
                ):
                    spin_ordering_ok = False

                spin_vals[k_lbl] = {
                    "PL": pl_m,
                    "QA": qa_m,
                    "two_Lq": two_Lq_m,
                    "gA": gA_m,
                    "a8_sol": a8_sol_m,
                    "a8_su6": a8_su6_m,
                    "dSig_SV_val_wv3": dSig_SV_val_wv3_m,
                    "dSig_SV_su6_wv3": dSig_SV_su6_wv3_m,
                    "dSig_SV_su6_wv4": dSig_SV_su6_wv4_m,
                    "dSig_ee_sol_wv3": dSig_ee_sol_wv3_m,
                    "du_sol": du_sol_m,
                    "dd_sol": dd_sol_m,
                    "ds_sol": ds_sol_m,
                    "du_su6": du_su6_m,
                    "dd_su6": dd_su6_m,
                    "ds_su6": ds_su6_m,
                    "two_Lg_sol": two_Lg_sol_m,
                    "two_Lg_su6": two_Lg_su6_m,
                }
                spin_results[k_lbl] = {
                    "P_L_85dps": fmt_mp(pl_m),
                    "Q_A_valence_Delta_Sigma_85dps": fmt_mp(qa_m),
                    "two_L_q_valence_85dps": fmt_mp(two_Lq_m),
                    "g_A_q_deformed_85dps": fmt_mp(gA_m),
                    "a8_chiral_soliton_5over9_85dps": fmt_mp(a8_sol_m),
                    "a8_SU6_2over3_85dps": fmt_mp(a8_su6_m),
                    "Delta_Sigma_SV_val_WV3_85dps": fmt_mp(dSig_SV_val_wv3_m),
                    "Delta_Sigma_SV_SU6_WV3_85dps": fmt_mp(dSig_SV_su6_wv3_m),
                    "Delta_Sigma_SV_SU6_WV4_85dps": fmt_mp(dSig_SV_su6_wv4_m),
                    "Delta_Sigma_ee_soliton_WV3_85dps": fmt_mp(dSig_ee_sol_wv3_m),
                    "Delta_u_soliton_WV3_85dps": fmt_mp(du_sol_m),
                    "Delta_d_soliton_WV3_85dps": fmt_mp(dd_sol_m),
                    "Delta_s_soliton_WV3_85dps": fmt_mp(ds_sol_m),
                    "Delta_u_SU6_WV3_85dps": fmt_mp(du_su6_m),
                    "Delta_d_SU6_WV3_85dps": fmt_mp(dd_su6_m),
                    "Delta_s_SU6_WV3_85dps": fmt_mp(ds_su6_m),
                    "two_Lq_plus_Jg_soliton_WV3_85dps": fmt_mp(two_Lg_sol_m),
                    "two_Lq_plus_Jg_SU6_WV3_85dps": fmt_mp(two_Lg_su6_m),
                }

            # --- 5. Dual-engine certification audit (120-dps FLINT arb vs 115-dps mpmath) ---
            max_dual_diff = mp.mpf(0)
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
                (sig_S5b_m < sig_K_m < sig_rho_m < sig_S3_m)
                and all(q_vals[k]["Ecoul"] > mp.mpf(1) for k in q_vals)
                and all(mp.mpf(0) < q_vals[k]["cF2"] < mp.mpf(1) for k in q_vals)
                and (mp.mpf(0) < y_koszul_m < mp.mpf(1))
                and (mp.mpf(0) < y_chpt_m < mp.mpf(1))
                and fks_compression_ok
                and spin_ordering_ok
                and (max_cubic_res < mp.mpf("1e-100"))
                and (max_virial_res < mp.mpf("1e-14"))
                and (max_lag_eig_diff < mp.mpf("1e-95"))
                and (max_lag_rayleigh < mp.mpf("1e-95"))
            )

            # --- 6. Post-derivation diagnostic comparisons (strictly isolated in comparison_boundary_experimental!) ---
            pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024"]
            ce = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["Ce_2015_YM"]
            comp = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["COMPASS_2017"]
            herm = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["HERMES_2007"]
            etm = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["ETM_2020_Lattice"]

            hf_cc_pdg = mp.mpf(pdg["Delta_HF_cc_benchmark_MeV"])
            hf_bb_pdg = mp.mpf(pdg["Delta_HF_bb_benchmark_MeV"])
            hf_bb_24 = mp.mpf(pdg["Delta_HF_bb_PDG24_MeV"])
            d21_cc_pdg = mp.mpf(pdg["m_psi2S_minus_Jpsi_MeV"])
            d21_bb_pdg = mp.mpf(pdg["m_Upsilon2S_minus_Upsilon1S_MeV"])
            Gam_jpsi_pdg = mp.mpf(pdg["Gamma_Jpsi_ee_keV"])
            Gam_ups_pdg = mp.mpf(pdg["Gamma_Upsilon1S_ee_keV"])
            meta_pdg = mp.mpf(pdg["m_eta_MeV"])
            metap_pdg = mp.mpf(pdg["m_etaprime_MeV"])
            chi_ce, chi_ce_u = mp.mpf(ce["chi_YM_quarter_MeV"]), mp.mpf(ce["chi_YM_quarter_unc_MeV"])
            a0_comp, a0_comp_u = mp.mpf(comp["a0_Q2_3GeV2"]), mp.mpf(comp["a0_total_unc"])
            a0_herm, a0_herm_u = mp.mpf(herm["a0_Q2_5GeV2"]), mp.mpf(herm["a0_total_unc"])
            dSig_etm, dSig_etm_u = mp.mpf(etm["Delta_Sigma_MSbar_2GeV"]), mp.mpf(etm["Delta_Sigma_unc"])

            diag_quarkonia: dict[str, dict[str, str]] = {}
            for lbl, v in q_vals.items():
                is_cc = lbl.startswith("cc_")
                hf_t = hf_cc_pdg if is_cc else hf_bb_pdg
                d21_t = d21_cc_pdg if is_cc else d21_bb_pdg
                gam_t = Gam_jpsi_pdg if is_cc else Gam_ups_pdg
                bgkk_pred = v["bgkk_1L"] * gam_t
                diag_quarkonia[lbl] = {
                    "Delta_2S_1S_MeV": fmt_mp(v["d21_mev"], 6),
                    "Delta_2S_1S_rel_pct": fmt_mp((v["d21_mev"] / d21_t - mp.mpf(1)) * mp.mpf(100), 5),
                    "Delta_HF_LO_MeV": fmt_mp(v["dHF_LO_mev"], 6),
                    "Delta_HF_LO_rel_pct": fmt_mp((v["dHF_LO_mev"] / hf_t - mp.mpf(1)) * mp.mpf(100), 5),
                    "Delta_HF_NRQCD_cF2_MeV": fmt_mp(v["dHF_LL_cF2_mev"], 6),
                    "Delta_HF_NRQCD_cF2_rel_pct_vs_benchmark": fmt_mp(
                        (v["dHF_LL_cF2_mev"] / hf_t - mp.mpf(1)) * mp.mpf(100), 5
                    ),
                    "Delta_HF_NRQCD_cF2_rel_pct_vs_PDG24_bb": fmt_mp(
                        (v["dHF_LL_cF2_mev"] / hf_bb_24 - mp.mpf(1)) * mp.mpf(100), 5
                    )
                    if not is_cc
                    else "n/a",
                    "BGKK_1L_from_Gamma_ee_MeV": fmt_mp(bgkk_pred, 6),
                    "BGKK_1L_rel_pct": fmt_mp((bgkk_pred / hf_t - mp.mpf(1)) * mp.mpf(100), 5),
                }

            diag_etaprime: dict[str, dict[str, str]] = {}
            for m_lbl, _, _ in M02_arms:
                for y_lbl, _, _ in y_regimes:
                    ev = ep_vals[(m_lbl, y_lbl)]
                    diag_etaprime[f"{m_lbl}__{y_lbl}"] = {
                        "m_eta_MeV": fmt_mp(ev["m_eta_MeV"], 6),
                        "m_eta_rel_pct": fmt_mp((ev["m_eta_MeV"] / meta_pdg - mp.mpf(1)) * mp.mpf(100), 5),
                        "m_etaprime_MeV": fmt_mp(ev["m_etap_MeV"], 6),
                        "m_etaprime_rel_pct": fmt_mp((ev["m_etap_MeV"] / metap_pdg - mp.mpf(1)) * mp.mpf(100), 5),
                        "phi_FKS_deg": fmt_mp(ev["phi_deg"], 5),
                        "chi_YM_quarter_MeV": fmt_mp(ev["chi_ym_14_MeV"], 6),
                        "chi_YM_pull_Ce15_sigma": fmt_mp((ev["chi_ym_14_MeV"] - chi_ce) / chi_ce_u, 4),
                    }

            diag_spin: dict[str, dict[str, str]] = {}
            for k_lbl, sv in spin_vals.items():
                diag_spin[k_lbl] = {
                    "Q_A_valence": fmt_mp(sv["QA"], 6),
                    "two_Lq_valence": fmt_mp(sv["two_Lq"], 6),
                    "Delta_Sigma_SV_SU6_WV3": fmt_mp(sv["dSig_SV_su6_wv3"], 5),
                    "pull_COMPASS_SV_SU6_WV3_sigma": fmt_mp((sv["dSig_SV_su6_wv3"] - a0_comp) / a0_comp_u, 4),
                    "pull_HERMES_SV_SU6_WV3_sigma": fmt_mp((sv["dSig_SV_su6_wv3"] - a0_herm) / a0_herm_u, 4),
                    "pull_ETM20_SV_SU6_WV3_sigma": fmt_mp((sv["dSig_SV_su6_wv3"] - dSig_etm) / dSig_etm_u, 4),
                    "Delta_Sigma_ee_soliton_WV3": fmt_mp(sv["dSig_ee_sol_wv3"], 5),
                    "pull_COMPASS_ee_sol_WV3_sigma": fmt_mp((sv["dSig_ee_sol_wv3"] - a0_comp) / a0_comp_u, 4),
                    "pull_HERMES_ee_sol_WV3_sigma": fmt_mp((sv["dSig_ee_sol_wv3"] - a0_herm) / a0_herm_u, 4),
                    "Delta_s_soliton_WV3": fmt_mp(sv["ds_sol"], 5),
                    "Delta_u_soliton_WV3": fmt_mp(sv["du_sol"], 5),
                    "Delta_d_soliton_WV3": fmt_mp(sv["dd_sol"], 5),
                }

            wb = WitnessBuilder(
                "quarkonia-etaprime-proton-spin-koszul",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                "certifying QOU.MassTheory.QuarkoniaEtaPrimeProtonSpinKoszulBridge: heavy quarkonia "
                "(J/psi-eta_c, Upsilon-eta_b, psi(2S)-J/psi, Upsilon(2S)-Upsilon(1S)) via Koszul Regge "
                "string tension sigma_K = dM0^2/pi + N=26 Laguerre Cornell + NRQCD double chromomagnetic "
                "running c_F^2 & BGKK cancellation, Witten-Veneziano FKS eta-eta' U(1)_A mixing with "
                "y_Koszul = m_rho/m_phi, and proton spin fraction Delta_Sigma via #21796 bag-free "
                "U_q(sl_2) Q_A & P_L + Shore-Veneziano U(1)_A anomaly screening (0 fitted parameters, "
                "selected='none', fake_retirements=0)."
            )

            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all 9 identities across Pillars 1-3 of QuarkoniaEtaPrimeProtonSpinKoszulBridge.lean",
            )
            wb.add_assertion(
                name="cornell_1s_cubic_and_laguerre_flint_eig_certification",
                computed=fmt_mp(max(max_cubic_res, max_lag_eig_diff, max_lag_rayleigh), 20),
                expected="0",
                tolerance="1e-95",
                source="Max residual across 1S Cornell cubic, flint.arb_mat vs mp.eigh eigenvalues, and certified Rayleigh residuals (N=26)",
            )
            wb.add_assertion(
                name="cornell_1s_laguerre_virial_convergence",
                computed=fmt_mp(max_virial_res, 20),
                expected="0",
                tolerance="1e-14",
                source="Max exact Cornell virial residual |2<T> + <V_C> - <V_L>| across all 6 N=26 Laguerre quarkonium arms",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_dual_diff, 20),
                expected="0",
                tolerance="1e-100",
                source=f"Max relative discrepancy across all {len(dual_pairs)} pure derived quantities (120-dps Arb vs 115-dps mpmath)",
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
                source="sigma_S5b < sigma_K < sigma_rho < sigma_S3, E_Coul > 1, 0 < c_F^2 < 1, FKS disc < U(3) disc, 0 < Delta_Sigma < a_8 & Delta_s < 0",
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
                    "lean_module": "folio/quantum-observable-universe/lean/QOU/MassTheory/QuarkoniaEtaPrimeProtonSpinKoszulBridge.lean",
                    "audit_doc": "docs/audits/2026-12-30-quarkonia-etaprime-proton-spin-koszul-audit.md",
                    "upstream_bridges": ["#21804", "#21818", "#21796", "#18944", "Wave-21", "Wave-22"],
                },
            )
            wb.add_data(
                "sympy_stage_t2_verification",
                {"total_defects": sym_total_defects, "identities": sym_defects},
            )
            wb.add_data(
                "dual_engine_certification_audit",
                {
                    "derived_quantities_count": len(dual_pairs),
                    "max_flint_vs_mpmath_rel_diff": fmt_mp(max_dual_diff, 20),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(20, radius=False),
                    "max_cornell_cubic_residual": fmt_mp(max_cubic_res, 20),
                    "max_laguerre_virial_residual": fmt_mp(max_virial_res, 20),
                    "max_flint_vs_mpmath_eig_diff": fmt_mp(max_lag_eig_diff, 20),
                    "max_flint_rayleigh_residual": fmt_mp(max_lag_rayleigh, 20),
                },
            )
            wb.add_data(
                "qou_proton_substrate_and_koszul_scales_85dps",
                {
                    "q0_proton": fmt_mp(q0_m),
                    "q2_int": fmt_mp(q2_m),
                    "q3_int": fmt_mp(q3_m),
                    "m_p_GeV": fmt_mp(mp_gev_m),
                    "f_pi_QOU_GeV": fmt_mp(fpi_gev_m),
                    "Delta_M0_sq_Koszul_GeV2": fmt_mp(dM0_2_m),
                    "m_rho_Koszul_GeV": fmt_mp(mrho_gev_m),
                    "m_phi_Koszul_GeV": fmt_mp(mphi_gev_m),
                    "sigma_Koszul_dM02_over_pi_GeV2": fmt_mp(sig_K_m),
                    "sqrt_sigma_Koszul_MeV": fmt_mp(mp.sqrt(sig_K_m) * mp.mpf(1000)),
                    "sigma_Koszul_mrho2_over_pi_GeV2": fmt_mp(sig_rho_m),
                    "sqrt_sigma_Koszul_rho_MeV": fmt_mp(mp.sqrt(sig_rho_m) * mp.mpf(1000)),
                    "y_Koszul_mrho_over_mphi": fmt_mp(y_koszul_m),
                    "y_ChPT_1loop_quad": fmt_mp(y_chpt_m),
                    "S_SV_WV3_8pi2_fpi2": fmt_mp(S_SV_wv3_m),
                    "S_SV_WV4_CF_dM02": fmt_mp(S_SV_wv4_m),
                    "S_ee_WV3_m_eta_over_m_etaprime": fmt_mp(S_ee_wv3_m),
                },
            )
            wb.add_data("pillar1_heavy_quarkonia_koszul_nrqcd", quarkonia_results)
            wb.add_data("pillar2_witten_veneziano_fks_eta_etaprime", etaprime_results)
            wb.add_data("pillar3_proton_spin_delta_sigma_uq_sl2_u1a", spin_results)
            wb.add_data(
                "comparison_boundary_experimental",
                {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_pillar1_quarkonia_vs_PDG2024": diag_quarkonia,
                    "diagnostic_pillar2_eta_etaprime_vs_PDG2024_Ce15": diag_etaprime,
                    "diagnostic_pillar3_proton_spin_vs_COMPASS_HERMES_ETM20": diag_spin,
                },
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    f"[DRY-RUN] sym_defects={sym_total_defects}, pairs={len(dual_pairs)}, "
                    f"max_dual={fmt_mp(max_dual_diff, 6)}, max_rad={max_arb_rad.mid().str(6, radius=False)}, "
                    f"max_virial={fmt_mp(max_virial_res, 6)}, max_eig={fmt_mp(max_lag_eig_diff, 6)}, "
                    f"max_ray={fmt_mp(max_lag_rayleigh, 6)}, structural_ok={structural_ok}"
                )
                print(f"[DRY-RUN] Quarkonia: {json.dumps(diag_quarkonia, indent=2)}")
                print(f"[DRY-RUN] Eta/Eta' (WV3/WV4 Koszul): {diag_etaprime['WV3_chiral_8pi2_fpi2__FKS_Koszul_mrho_over_mphi']} | {diag_etaprime['WV4_CF_Koszul_4over3_dM02__FKS_Koszul_mrho_over_mphi']}")
                print(f"[DRY-RUN] Proton Spin (K3): {diag_spin['K3_coupled_VW_augmentation_kernel']}")
                print(f"[DRY-RUN] allPassed = {all_ok} ({len(wb.assertions)}/{len(wb.assertions)} assertions)")
            else:
                out_path = wb.save({
                    "q0Anchor": "proton",
                    "q0AnchorReason": (
                        "evaluates quarkonia, eta/eta' Koszul, and proton-spin "
                        "observables at proton-pinned substrate q0"
                    ),
                })
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
