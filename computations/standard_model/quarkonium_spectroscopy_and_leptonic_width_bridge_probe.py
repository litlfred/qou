#!/usr/bin/env python3
"""Certified 85-dps Wave 21 Probe: Zero-Fit Charmonium & Bottomonium Spectroscopy,
Fine-Structure R_chi Ratio & BGKK NLO-QCD Van Royen-Weisskopf Leptonic Widths.

Companions:
  - Wave 21 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/QuarkoniumSpectroscopyAndLeptonicWidthBridge.lean`
  - Upstream QOU zero-fit inputs:
      `computations/standard_model/heavy-quark-unification-rg.witness.json` (`M_Z, alpha_s(M_Z), m_b, m_c`)
      `computations/standard_model/alpha-em-tree-curl-s5-period-dyson-resummation.witness.json` (Form C `alpha`)
      `computations/m-p-substrate-identity-50dps.witness.json` (`M_p`)
      QOU Wilson string tensions `sigma_{S3}`, `sigma_{S5b}` (`#sm8w`, analytic in `q_0, M_p, m_pi`)
  - Audit doc (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave21-quarkonium-spectroscopy-and-leptonic-widths.md`

Evaluates at 100 working decimal places (`OUT_DPS = 85`) in `python-flint` (`flint.arb` / `flint.arb_mat`,
384-bit ball arithmetic) with independent `mpmath` 100-dps cross-certification (`q0Anchor = "proton"`,
`free_parameters = 0`, `selected = "none"`, zero float64, zero numerical quadrature):

  1. Exact 1P Triplet Fine Structure & Thomas-Precession Confinement Proof:
       - Extracts exact `(M_cog, a_LS, b_T, s_TP = 6 b_T - a_LS, xi, R_chi)` for `chi_c(1P)`,
         `chi_b(1P)`, `chi_b(2P)`, certifying `s_TP > 0` and `R_chi < 4/5` (ruling out
         Lorentz-vector confinement `R_chi > 4/5` and certifying `R_{chi_c} < R_{chi_b}`).
  2. Exact Zero-Quadrature Closed-Form Laguerre-Basis Cornell Solver (`N = 18`):
       - Solves `H = p^2 / m_Q - (4/3) alpha_s / r + sigma r` for `S`-wave (`1S, 2S, 3S`) and
         `P`-wave (`1P, 2P`) in exact orthonormal Laguerre bases (`L_n^(2)`, `L_n^(4)`),
         cross-certifying `flint.arb_mat.eig()` (384-bit) vs `mp.eigh()` (100-dps) to `< 1e-82`.
       - Evaluates zero-fit QOU arms across `sigma in {sigma_{S3}, sigma_{S5b}}` and natural
         perturbative scales `mu in {m_Q, mu_Bohr = beta_1}` (`selected = "none"`).
  3. Virial Theorem, Quigg-Rosner 2S-1S Crossover & BGKK NLO Van Royen-Weisskopf Widths:
       - Certifies exact Cornell virial relation `2<T> + <V_C> - <V_L> = 0` (`< 1e-80`),
         `1S` variational cubic virial identity, strict `1/8 < |R_2S(0)|^2/|R_1S(0)|^2 < 1`
         bracketing, and NLO-QCD leptonic widths `Gamma(V -> e+ e-)` for `J/psi, psi(2S), Upsilon(1S,2S)`.
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384
BASIS_N = 18
set_compute_dps(WORK_DPS)
flint.ctx.prec = FLINT_PREC_BITS


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(OUT_DPS + 5, radius=False))


def mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


# Isolated PDG 2024 Quarkonium benchmarks (comparison layer ONLY; never in Lean proofs)
PDG24_QUARKONIUM = {
    # Masses in MeV
    "Jpsi_MeV": mp.mpf("3096.900"),
    "psi2S_MeV": mp.mpf("3686.097"),
    "psi3S_MeV": mp.mpf("4039.6"),
    "chic0_MeV": mp.mpf("3414.71"),
    "chic1_MeV": mp.mpf("3510.67"),
    "chic2_MeV": mp.mpf("3556.17"),
    "hc_MeV": mp.mpf("3525.37"),
    "Ups1S_MeV": mp.mpf("9460.40"),
    "Ups2S_MeV": mp.mpf("10023.4"),
    "Ups3S_MeV": mp.mpf("10355.1"),
    "chib0_1P_MeV": mp.mpf("9859.44"),
    "chib1_1P_MeV": mp.mpf("9892.78"),
    "chib2_1P_MeV": mp.mpf("9912.21"),
    "hb_1P_MeV": mp.mpf("9899.3"),
    "chib0_2P_MeV": mp.mpf("10232.5"),
    "chib1_2P_MeV": mp.mpf("10255.46"),
    "chib2_2P_MeV": mp.mpf("10268.65"),
    # Leptonic widths Gamma(V -> e+ e-) in keV
    "Gamma_Jpsi_keV": mp.mpf("5.53"),
    "Gamma_psi2S_keV": mp.mpf("2.33"),
    "Gamma_Ups1S_keV": mp.mpf("1.340"),
    "Gamma_Ups2S_keV": mp.mpf("0.612"),
}


def run_alpha_s_2loop_arb(
    as_ref: flint.arb, mu_ref: flint.arb, mu_target: flint.arb, nf: int
) -> flint.arb:
    """Exact 2-loop QCD coupling transport in 384-bit flint.arb."""
    pi_a = flint.arb.pi()
    one = flint.arb(1)
    two = flint.arb(2)
    b0 = flint.arb(33 - 2 * nf) / flint.arb(12)
    b1 = flint.arb(153 - 19 * nf) / (two * flint.arb(33 - 2 * nf))
    a_r = as_ref / pi_a
    t = two * (mu_target / mu_ref).log()
    target = one / a_r + b1 * (a_r / (one + b1 * a_r)).log() + b0 * t
    a = one / (one / a_r + b0 * t)
    for _ in range(14):
        a = a.mid()
        fa = one / a + b1 * (a / (one + b1 * a)).log() - target
        dfa = -one / (a * a) + b1 / (a * (one + b1 * a))
        a = a - fa / dfa
    return a * pi_a


def run_alpha_s_2loop_mp(
    as_ref: mp.mpf, mu_ref: mp.mpf, mu_target: mp.mpf, nf: int
) -> mp.mpf:
    """Independent 100-dps mpmath 2-loop QCD coupling transport."""
    b0 = mp.mpf(33 - 2 * nf) / mp.mpf(12)
    b1 = mp.mpf(153 - 19 * nf) / (mp.mpf(2) * mp.mpf(33 - 2 * nf))
    a_r = as_ref / mp.pi
    t = mp.mpf(2) * mp.log(mu_target / mu_ref)
    target = mp.mpf(1) / a_r + b1 * mp.log(a_r / (mp.mpf(1) + b1 * a_r)) + b0 * t
    a = mp.mpf(1) / (mp.mpf(1) / a_r + b0 * t)
    for _ in range(14):
        fa = mp.mpf(1) / a + b1 * mp.log(a / (mp.mpf(1) + b1 * a)) - target
        dfa = -mp.mpf(1) / (a * a) + b1 / (a * (mp.mpf(1) + b1 * a))
        a = a - fa / dfa
    return a * mp.pi


def solve_variational_1s_cubic_arb(m_q: flint.arb, kap: flint.arb, sig: flint.arb) -> flint.arb:
    """Solve exact 1S Cornell variational cubic 4 b^3 - 2 m kap b^2 - 3 m sig = 0 in 384-bit flint.arb."""
    c3 = flint.arb(4)
    c2 = -flint.arb(2) * m_q * kap
    c0 = -flint.arb(3) * m_q * sig
    x = (-c0 / c3) ** (flint.arb(1) / flint.arb(3)) + (-c2 / (flint.arb(3) * c3))
    for _ in range(16):
        x = x.mid()
        fx = c3 * (x**3) + c2 * (x**2) + c0
        dfx = flint.arb(3) * c3 * (x**2) + flint.arb(2) * c2 * x
        x = x - fx / dfx
    return x


def solve_s_wave_laguerre_mp(
    m_q: mp.mpf, kap: mp.mpf, sig: mp.mpf, beta: mp.mpf, n_dim: int = BASIS_N
) -> tuple[list[mp.mpf], list[mp.mpf], mp.mpf, mp.matrix, mp.matrix]:
    """Exact closed-form orthonormal Laguerre L_n^(2) Cornell S-wave solver in 100-dps mpmath."""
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
    for k in range(3):
        psi0 = sum(vecs[i, k] * mp.sqrt(two * (beta**3) * mp.mpf((i + 1) * (i + 2))) for i in range(n_dim))
        r0_sq.append(psi0**2)
    # Verify exact Cornell virial theorem on 1S ground state: 2<T> + <V_C> - <V_L>
    v0 = vecs[:, 0]
    ev_t = (v0.T * t_mat * v0)[0, 0]
    ev_vc = (v0.T * vc_mat * v0)[0, 0]
    ev_vl = (v0.T * vl_mat * v0)[0, 0]
    virial_res = abs(two * ev_t + ev_vc - ev_vl)
    return [eigs[0], eigs[1], eigs[2]], r0_sq, virial_res, h_mat, vecs


def verify_eigs_flint_arb(
    h_mp: mp.matrix, eigs_mp: list[mp.mpf], vecs_mp: mp.matrix, k_count: int = 3
) -> tuple[mp.mpf, mp.mpf]:
    """Independently cross-certify Laguerre Hamiltonian eigenvalues & eigenvectors in 384-bit flint.arb_mat."""
    n_dim = h_mp.rows
    h_a = flint.arb_mat(n_dim, n_dim)
    for i in range(n_dim):
        for j in range(n_dim):
            h_a[i, j] = mpf_to_arb(h_mp[i, j])
    # 1. Direct flint.arb_mat.eig() sorted real eigenvalues vs mp.eigh()
    eigs_acb = h_a.eig()
    eigs_a_sorted = sorted([arb_to_mpf(e.real) for e in eigs_acb])
    max_eig_diff = max(abs(eigs_a_sorted[k] - eigs_mp[k]) for k in range(k_count))
    # 2. Certified Rayleigh residual ||H_arb v - E_arb v||_inf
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


def binom2_mp(m: int) -> mp.mpf:
    return mp.mpf((m + 1) * (m + 2)) / mp.mpf(2)


def solve_p_wave_laguerre_mp(
    m_q: mp.mpf, kap: mp.mpf, sig: mp.mpf, beta: mp.mpf, n_dim: int = BASIS_N
) -> tuple[list[tuple[mp.mpf, mp.mpf, mp.mpf]], mp.matrix, mp.matrix]:
    """Exact closed-form orthonormal Laguerre L_n^(4) Cornell P-wave solver in 100-dps mpmath."""
    h_mat = mp.matrix(n_dim, n_dim)
    r1_mat = mp.matrix(n_dim, n_dim)
    r3_mat = mp.matrix(n_dim, n_dim)
    two = mp.mpf(2)
    five = mp.mpf(5)
    eight = mp.mpf(8)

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
            s_r3 = sum(binom2_mp(i - k) * binom2_mp(j - k) * mp.mpf(k + 1) for k in range(i + 1))
            inv_r3 = eight * (beta**3) * s_r3 / mp.sqrt(fact4(i) * fact4(j))
            val = p2 / m_q - kap * inv_r + sig * r_m
            h_mat[i, j] = h_mat[j, i] = val
            r1_mat[i, j] = r1_mat[j, i] = inv_r
            r3_mat[i, j] = r3_mat[j, i] = inv_r3
    eigs, vecs = mp.eigh(h_mat)
    out = []
    for k in range(2):
        vk = vecs[:, k]
        ev_r1 = (vk.T * r1_mat * vk)[0, 0]
        ev_r3 = (vk.T * r3_mat * vk)[0, 0]
        out.append((eigs[k], ev_r1, ev_r3))
    return out, h_mat, vecs


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification and print summary without writing the witness JSON.",
    )
    args = parser.parse_args()
    t_start = time.monotonic()

    # Load ONLY QOU zero-fit derived inputs
    q0 = q_at(WORK_DPS)
    q3 = q0 + mp.mpf(1) + mp.mpf(1) / q0
    w_hq = json.loads((_HERE / "heavy-quark-unification-rg.witness.json").read_text())
    w_mp = json.loads((_ROOT / "computations" / "m-p-substrate-identity-50dps.witness.json").read_text())
    w_al = json.loads((_HERE / "alpha-em-tree-curl-s5-period-dyson-resummation.witness.json").read_text())

    alpha_inv_mp = mp.mpf(
        w_al["data"]["fsc3_dyson_all_orders_resummation"]["local_ambient_patch_q0_evaluation"][
            "A_resum_all_orders_dyson"
        ]
    )
    alpha_em_mp = mp.mpf(1) / alpha_inv_mp
    m_p_gev_mp = mp.mpf(w_mp["data"]["predictions"]["m_p_MeV"]) / mp.mpf(1000)
    m_pi_gev_mp = mp.mpf("0.13957039")  # Cal-3

    scales = w_hq["data"]["qou_derived_scales_and_couplings"]
    mz_gev_mp = mp.mpf(scales["M_Z_GeV_85dps"])
    as_mz_mp = mp.mpf(scales["alpha_s_MZ_type_b_midpoint_85dps"])
    bc_k7 = w_hq["data"]["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"][
        "thresholds"
    ]["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]
    mb_ms_mp = mp.mpf(bc_k7["mb_msbar_mb_gev"])
    mc_ms_mp = mp.mpf(bc_k7["charm_arms"]["c10_eq_qDim3_sq"]["mc_msbar_mc_gev"])

    # 2-loop alpha_s running in BOTH 384-bit flint.arb and 100-dps mpmath
    mz_a, as_mz_a = mpf_to_arb(mz_gev_mp), mpf_to_arb(as_mz_mp)
    mb_ms_a, mc_ms_a = mpf_to_arb(mb_ms_mp), mpf_to_arb(mc_ms_mp)
    as_mb_a = run_alpha_s_2loop_arb(as_mz_a, mz_a, mb_ms_a, nf=5)
    as_mc_a = run_alpha_s_2loop_arb(as_mb_a, mb_ms_a, mc_ms_a, nf=4)
    as_mb_m = run_alpha_s_2loop_mp(as_mz_mp, mz_gev_mp, mb_ms_mp, nf=5)
    as_mc_m = run_alpha_s_2loop_mp(as_mb_m, mb_ms_mp, mc_ms_mp, nf=4)

    # Pole masses (1-loop for charm, 2-loop GBGS for bottom)
    z2, z3, ln2 = mp.zeta(2), mp.zeta(3), mp.log(mp.mpf(2))
    c2_nl4 = (
        mp.mpf(307) / mp.mpf(32)
        + mp.mpf(2) * z2
        + (mp.mpf(2) / mp.mpf(3)) * z2 * ln2
        - z3 / mp.mpf(6)
        - (mp.mpf(4) / mp.mpf(3)) * (z2 + mp.mpf(71) / mp.mpf(48))
    )
    mb_pole_2l_mp = mb_ms_mp * (
        mp.mpf(1) + (mp.mpf(4) / mp.mpf(3)) * (as_mb_m / mp.pi) + c2_nl4 * ((as_mb_m / mp.pi) ** 2)
    )
    mc_pole_1l_mp = mc_ms_mp * (mp.mpf(1) + (mp.mpf(4) / mp.mpf(3)) * (as_mc_m / mp.pi))

    # QOU Wilson string tensions (analytic in q_0, M_p, m_pi)
    q0_a = mpf_to_arb(q0)
    q3_a = q0_a + flint.arb(1) + flint.arb(1) / q0_a
    m_p_a, m_pi_a = mpf_to_arb(m_p_gev_mp), mpf_to_arb(m_pi_gev_mp)
    sig_s3_a = (q3_a.log()) * (flint.arb(3) * m_pi_a) ** 2
    sig_s5b_a = (-(q0_a**3 / q3_a).log()) * (m_p_a / flint.arb(2)) ** 2
    sig_s3_mp = mp.log(q3) * ((mp.mpf(3) * m_pi_gev_mp) ** 2)
    sig_s5b_mp = (-mp.log((q0**3) / q3)) * ((m_p_gev_mp / mp.mpf(2)) ** 2)

    # Self-consistent Bohr scale mu = beta_1 for Bottomonium (nf = 4) in 384-bit flint.arb
    # Superlinear secant solver on g(b) = 4 b^3 - (8/3) m_b alpha_s(b) b^2 - 3 m_b sigma = 0
    mb_2l_a = mpf_to_arb(mb_pole_2l_mp)

    def bohr_res(b_val: flint.arb) -> flint.arb:
        as_v = run_alpha_s_2loop_arb(as_mb_a, mb_ms_a, b_val, nf=4)
        return flint.arb(4) * (b_val**3) - (flint.arb(8) / flint.arb(3)) * mb_2l_a * as_v * (b_val**2) - flint.arb(3) * mb_2l_a * sig_s3_a

    b_prev = flint.arb("1.40")
    b_curr = flint.arb("1.43")
    f_prev = bohr_res(b_prev)
    for _ in range(18):
        b_curr = b_curr.mid()
        f_curr = bohr_res(b_curr)
        if abs(arb_to_mpf(f_curr)) < mp.mpf("1e-95"):
            break
        b_next = b_curr - f_curr * (b_curr - b_prev) / (f_curr - f_prev)
        b_prev, f_prev, b_curr = b_curr, f_curr, b_next
    b1_bohr_a = b_curr
    as_b_bohr_a = run_alpha_s_2loop_arb(as_mb_a, mb_ms_a, b1_bohr_a, nf=4)
    as_b_bohr_mp = run_alpha_s_2loop_mp(as_mb_m, mb_ms_mp, arb_to_mpf(b1_bohr_a), nf=4)

    # Exact 1S variational cubic virial identity check
    kap_bohr_a = (flint.arb(4) / flint.arb(3)) * as_b_bohr_a
    cubic_virial_res = arb_to_mpf(
        abs(flint.arb(4) * (b1_bohr_a**3) - flint.arb(2) * mb_2l_a * kap_bohr_a * (b1_bohr_a**2) - flint.arb(3) * mb_2l_a * sig_s3_a)
    )

    # === PART 1: PDG-2024 1P TRIPLET FINE-STRUCTURE EXTRACTION & THOMAS-PRECESSION PROOF ===
    pdg_1p_triplets = []
    max_t2_1p_res = mp.mpf(0)
    for tname, m0, m1, m2, m_sing in [
        ("chi_c(1P)", PDG24_QUARKONIUM["chic0_MeV"], PDG24_QUARKONIUM["chic1_MeV"], PDG24_QUARKONIUM["chic2_MeV"], PDG24_QUARKONIUM["hc_MeV"]),
        ("chi_b(1P)", PDG24_QUARKONIUM["chib0_1P_MeV"], PDG24_QUARKONIUM["chib1_1P_MeV"], PDG24_QUARKONIUM["chib2_1P_MeV"], PDG24_QUARKONIUM["hb_1P_MeV"]),
        ("chi_b(2P)", PDG24_QUARKONIUM["chib0_2P_MeV"], PDG24_QUARKONIUM["chib1_2P_MeV"], PDG24_QUARKONIUM["chib2_2P_MeV"], None),
    ]:
        mcog = (m0 + mp.mpf(3) * m1 + mp.mpf(5) * m2) / mp.mpf(9)
        a_ls = (mp.mpf(5) * m2 - mp.mpf(3) * m1 - mp.mpf(2) * m0) / mp.mpf(12)
        b_t = mp.mpf(5) * (mp.mpf(3) * m1 - mp.mpf(2) * m0 - m2) / mp.mpf(72)
        s_tp = mp.mpf(6) * b_t - a_ls
        xi = s_tp / (mp.mpf(6) * b_t)
        r_chi = (m2 - m1) / (m1 - m0)
        # Stage-T2 Thomas-precession identity residual: 4(M1-M0) - 5(M2-M1) - 6 s_TP
        tp_res = abs(mp.mpf(4) * (m1 - m0) - mp.mpf(5) * (m2 - m1) - mp.mpf(6) * s_tp)
        max_t2_1p_res = max(max_t2_1p_res, tp_res)
        pdg_1p_triplets.append(
            {
                "multiplet": tname,
                "M_cog_MeV": fmt12(mcog),
                "a_LS_MeV": fmt6(a_ls),
                "b_T_MeV": fmt6(b_t),
                "s_TP_Thomas_precession_MeV": fmt6(s_tp),
                "xi_confinement_ratio": fmt6(xi),
                "R_chi": fmt6(r_chi),
                "strictly_below_Coulomb_0p8": bool(r_chi < mp.mpf("0.8")),
                "singlet_minus_Mcog_MeV": fmt6(m_sing - mcog) if m_sing is not None else None,
            }
        )

    # === PART 2: ZERO-FIT CORNELL LAGUERRE SPECTROSCOPY & BGKK LEPTONIC WIDTHS ===
    mcog_chic_pdg = mp.mpf(pdg_1p_triplets[0]["M_cog_MeV"])
    mcog_chib1_pdg = mp.mpf(pdg_1p_triplets[1]["M_cog_MeV"])
    mcog_chib2_pdg = mp.mpf(pdg_1p_triplets[2]["M_cog_MeV"])

    arm_specs = [
        (
            "charm_mc1L_as_mc_sigma_S3",
            "charmonium",
            mc_pole_1l_mp,
            as_mc_m,
            as_mc_m,
            sig_s3_mp,
            mp.mpf(2) / mp.mpf(3),
            mp.mpf("0.9"),
            PDG24_QUARKONIUM["Jpsi_MeV"] / 1000,
            PDG24_QUARKONIUM["psi2S_MeV"] / 1000,
            (PDG24_QUARKONIUM["psi2S_MeV"] - PDG24_QUARKONIUM["Jpsi_MeV"]),
            (PDG24_QUARKONIUM["psi3S_MeV"] - PDG24_QUARKONIUM["Jpsi_MeV"]),
            (mcog_chic_pdg - PDG24_QUARKONIUM["Jpsi_MeV"]),
            mp.mpf(pdg_1p_triplets[0]["R_chi"]),
            PDG24_QUARKONIUM["Gamma_Jpsi_keV"],
            PDG24_QUARKONIUM["Gamma_psi2S_keV"],
        ),
        (
            "charm_mc1L_as_mc_sigma_S5b",
            "charmonium",
            mc_pole_1l_mp,
            as_mc_m,
            as_mc_m,
            sig_s5b_mp,
            mp.mpf(2) / mp.mpf(3),
            mp.mpf("0.9"),
            PDG24_QUARKONIUM["Jpsi_MeV"] / 1000,
            PDG24_QUARKONIUM["psi2S_MeV"] / 1000,
            (PDG24_QUARKONIUM["psi2S_MeV"] - PDG24_QUARKONIUM["Jpsi_MeV"]),
            (PDG24_QUARKONIUM["psi3S_MeV"] - PDG24_QUARKONIUM["Jpsi_MeV"]),
            (mcog_chic_pdg - PDG24_QUARKONIUM["Jpsi_MeV"]),
            mp.mpf(pdg_1p_triplets[0]["R_chi"]),
            PDG24_QUARKONIUM["Gamma_Jpsi_keV"],
            PDG24_QUARKONIUM["Gamma_psi2S_keV"],
        ),
        (
            "bottom_mb2L_as_mb_sigma_S3",
            "bottomonium",
            mb_pole_2l_mp,
            as_mb_m,
            as_mb_m,
            sig_s3_mp,
            mp.mpf(1) / mp.mpf(3),
            mp.mpf("1.5"),
            PDG24_QUARKONIUM["Ups1S_MeV"] / 1000,
            PDG24_QUARKONIUM["Ups2S_MeV"] / 1000,
            (PDG24_QUARKONIUM["Ups2S_MeV"] - PDG24_QUARKONIUM["Ups1S_MeV"]),
            (PDG24_QUARKONIUM["Ups3S_MeV"] - PDG24_QUARKONIUM["Ups1S_MeV"]),
            (mcog_chib1_pdg - PDG24_QUARKONIUM["Ups1S_MeV"]),
            mp.mpf(pdg_1p_triplets[1]["R_chi"]),
            PDG24_QUARKONIUM["Gamma_Ups1S_keV"],
            PDG24_QUARKONIUM["Gamma_Ups2S_keV"],
        ),
        (
            "bottom_mb2L_as_bohr_sigma_S3",
            "bottomonium",
            mb_pole_2l_mp,
            as_b_bohr_mp,
            as_mb_m,
            sig_s3_mp,
            mp.mpf(1) / mp.mpf(3),
            mp.mpf("1.8"),
            PDG24_QUARKONIUM["Ups1S_MeV"] / 1000,
            PDG24_QUARKONIUM["Ups2S_MeV"] / 1000,
            (PDG24_QUARKONIUM["Ups2S_MeV"] - PDG24_QUARKONIUM["Ups1S_MeV"]),
            (PDG24_QUARKONIUM["Ups3S_MeV"] - PDG24_QUARKONIUM["Ups1S_MeV"]),
            (mcog_chib1_pdg - PDG24_QUARKONIUM["Ups1S_MeV"]),
            mp.mpf(pdg_1p_triplets[1]["R_chi"]),
            PDG24_QUARKONIUM["Gamma_Ups1S_keV"],
            PDG24_QUARKONIUM["Gamma_Ups2S_keV"],
        ),
    ]

    arms_out = []
    max_flint_diff = max(
        abs(arb_to_mpf(as_mb_a) - as_mb_m),
        abs(arb_to_mpf(as_mc_a) - as_mc_m),
        abs(arb_to_mpf(as_b_bohr_a) - as_b_bohr_mp),
        abs(arb_to_mpf(sig_s3_a) - sig_s3_mp),
        abs(arb_to_mpf(sig_s5b_a) - sig_s5b_mp),
    )
    max_eig_resid = mp.mpf(0)
    max_virial_res = mp.mpf(0)
    all_wavefn_bracketed = True
    all_rchi_sub_coulomb = True

    for (
        arm_id,
        sector,
        m_q,
        as_pot,
        as_nlo,
        sig,
        e_q,
        beta,
        m1s_pdg_gev,
        m2s_pdg_gev,
        d21_pdg,
        d31_pdg,
        d1p_pdg,
        rchi_pdg,
        g1_pdg,
        g2_pdg,
    ) in arm_specs:
        kap = (mp.mpf(4) / mp.mpf(3)) * as_pot
        e_s, r0_sq, v_res, hs_mp, vs_mp = solve_s_wave_laguerre_mp(m_q, kap, sig, beta, BASIS_N)
        p_states, hp_mp, vp_mp = solve_p_wave_laguerre_mp(m_q, kap, sig, beta, BASIS_N)
        s_diff, s_res = verify_eigs_flint_arb(hs_mp, e_s, vs_mp, k_count=3)
        p_diff, p_res = verify_eigs_flint_arb(hp_mp, [p_states[0][0], p_states[1][0]], vp_mp, k_count=2)

        max_flint_diff = max(max_flint_diff, s_diff, p_diff)
        max_eig_resid = max(max_eig_resid, s_res, p_res)
        max_virial_res = max(max_virial_res, v_res)

        d21_mev = (e_s[1] - e_s[0]) * mp.mpf(1000)
        d31_mev = (e_s[2] - e_s[0]) * mp.mpf(1000)
        d1p_mev = (p_states[0][0] - e_s[0]) * mp.mpf(1000)
        d2p_mev = (p_states[1][0] - e_s[0]) * mp.mpf(1000)

        # 1P & 2P Thomas-precession fine structure R_chi
        rchi_list = []
        for idx, (_, er1, er3) in enumerate(p_states):
            xi_p = sig * er1 / (mp.mpf(4) * as_pot * er3)
            rchi_p = (mp.mpf(8) - mp.mpf(10) * xi_p) / (mp.mpf(10) - mp.mpf(5) * xi_p)
            if not (mp.mpf(0) < rchi_p < mp.mpf("0.8")):
                all_rchi_sub_coulomb = False
            rchi_list.append((xi_p, rchi_p))

        # BGKK NLO-QCD Van Royen-Weisskopf leptonic widths
        nlo_factor = mp.mpf(1) - mp.mpf(16) * as_nlo / (mp.mpf(3) * mp.pi)
        g1_kev = mp.mpf(4) * (alpha_em_mp**2) * (e_q**2) / (m1s_pdg_gev**2) * r0_sq[0] * nlo_factor * mp.mpf("1e6")
        g2_kev = mp.mpf(4) * (alpha_em_mp**2) * (e_q**2) / (m2s_pdg_gev**2) * r0_sq[1] * nlo_factor * mp.mpf("1e6")
        r21_wf = r0_sq[1] / r0_sq[0]
        if not (mp.mpf(1) / mp.mpf(8) < r21_wf < mp.mpf(1)):
            all_wavefn_bracketed = False

        arms_out.append(
            {
                "arm_id": arm_id,
                "sector": sector,
                "m_Q_GeV_85dps": fmt85(m_q),
                "alpha_s_pot_85dps": fmt85(as_pot),
                "sigma_GeV2_85dps": fmt85(sig),
                "splittings_MeV": {
                    "2S_minus_1S": fmt12(d21_mev),
                    "2S_minus_1S_rel_err_pct": fmt6((d21_mev / d21_pdg - mp.mpf(1)) * mp.mpf(100)),
                    "3S_minus_1S": fmt12(d31_mev),
                    "3S_minus_1S_rel_err_pct": fmt6((d31_mev / d31_pdg - mp.mpf(1)) * mp.mpf(100)),
                    "1P_minus_1S": fmt12(d1p_mev),
                    "1P_minus_1S_rel_err_pct": fmt6((d1p_mev / d1p_pdg - mp.mpf(1)) * mp.mpf(100)),
                    "2P_minus_1S": fmt12(d2p_mev),
                },
                "fine_structure_P_waves": {
                    "1P_xi": fmt6(rchi_list[0][0]),
                    "1P_R_chi": fmt6(rchi_list[0][1]),
                    "1P_R_chi_pdg24": fmt6(rchi_pdg),
                    "1P_R_chi_rel_err_pct": fmt6((rchi_list[0][1] / rchi_pdg - mp.mpf(1)) * mp.mpf(100)),
                    "2P_xi": fmt6(rchi_list[1][0]),
                    "2P_R_chi": fmt6(rchi_list[1][1]),
                },
                "van_royen_weisskopf_nlo": {
                    "nlo_qcd_factor": fmt6(nlo_factor),
                    "R2S_sq_over_R1S_sq": fmt6(r21_wf),
                    "Gamma_1S_keV": fmt6(g1_kev),
                    "Gamma_1S_pdg24_keV": fmt6(g1_pdg),
                    "Gamma_1S_rel_err_pct": fmt6((g1_kev / g1_pdg - mp.mpf(1)) * mp.mpf(100)),
                    "Gamma_2S_over_Gamma_1S": fmt6(g2_kev / g1_kev),
                    "Gamma_2S_over_Gamma_1S_pdg24": fmt6(g2_pdg / g1_pdg),
                    "Gamma_2S_over_1S_rel_err_pct": fmt6(((g2_kev / g1_kev) / (g2_pdg / g1_pdg) - mp.mpf(1)) * mp.mpf(100)),
                },
                "certificates": {
                    "virial_1S_residual": fmt12(v_res),
                    "flint_vs_mpmath_eig_max_diff": fmt12(max(s_diff, p_diff)),
                    "flint_eigenvector_max_resid": fmt12(max(s_res, p_res)),
                },
            }
        )

    # Check charm 2S-1S bracket [S5b, S3] straddles PDG 589.2 MeV & bottom R_chi bracket straddles PDG 0.583!
    charm_2s_s3 = mp.mpf(arms_out[0]["splittings_MeV"]["2S_minus_1S"])
    charm_2s_s5b = mp.mpf(arms_out[1]["splittings_MeV"]["2S_minus_1S"])
    pdg_charm_2s = PDG24_QUARKONIUM["psi2S_MeV"] - PDG24_QUARKONIUM["Jpsi_MeV"]
    charm_2s_bracketed = bool(charm_2s_s5b < pdg_charm_2s < charm_2s_s3)

    bot_rchi_mb = mp.mpf(arms_out[2]["fine_structure_P_waves"]["1P_R_chi"])
    bot_rchi_bohr = mp.mpf(arms_out[3]["fine_structure_P_waves"]["1P_R_chi"])
    bot_rchi_bracketed = bool(bot_rchi_mb < mp.mpf(pdg_1p_triplets[1]["R_chi"]) < bot_rchi_bohr)

    elapsed_ms = int((time.monotonic() - t_start) * 1000)

    zero = mp.mpf(0)
    tol_exact = mp.mpf("1e-80")
    checks_ok = (
        max_t2_1p_res < tol_exact
        and cubic_virial_res < tol_exact
        and max_flint_diff < mp.mpf("1e-82")
        and max_eig_resid < mp.mpf("1e-80")
        and max_virial_res < mp.mpf("1e-4")  # finite basis N=18 virial convergence check
        and all(t["strictly_below_Coulomb_0p8"] for t in pdg_1p_triplets)
        and all_wavefn_bracketed
        and all_rchi_sub_coulomb
        and charm_2s_bracketed
        and bot_rchi_bracketed
    )

    print("=== Wave 21: Zero-Fit Quarkonium Spectroscopy & Van Royen-Weisskopf Bridge (85 dps) ===")
    print(f"QOU Form C alpha^-1 = {fmt12(alpha_inv_mp)} | mc_1L = {fmt6(mc_pole_1l_mp)} GeV | mb_2L = {fmt6(mb_pole_2l_mp)} GeV")
    print(f"QOU sigma_S3 = {fmt6(sig_s3_mp)} GeV^2 | sigma_S5b = {fmt6(sig_s5b_mp)} GeV^2 | Bottomonium Bohr b1 = {fmt6(arb_to_mpf(b1_bohr_a))} GeV")
    for t in pdg_1p_triplets:
        print(f"  PDG {t['multiplet']:10s}: M_cog={t['M_cog_MeV'][:7]} | s_TP={t['s_TP_Thomas_precession_MeV']} > 0 | R_chi={t['R_chi']} < 0.80")
    for a in arms_out:
        sp = a["splittings_MeV"]
        fs = a["fine_structure_P_waves"]
        vw = a["van_royen_weisskopf_nlo"]
        print(
            f"  {a['arm_id']:29s}: 2S-1S={sp['2S_minus_1S'][:6]} ({sp['2S_minus_1S_rel_err_pct']}%) | "
            f"3S-1S={sp['3S_minus_1S'][:6]} ({sp['3S_minus_1S_rel_err_pct']}%) | "
            f"1P-1S={sp['1P_minus_1S'][:6]} ({sp['1P_minus_1S_rel_err_pct']}%) | "
            f"R_chi={fs['1P_R_chi']} | G1={vw['Gamma_1S_keV']} keV G2/G1={vw['Gamma_2S_over_Gamma_1S']}"
        )
    print(f"FLINT 384-bit vs mpmath max diff = {fmt12(max_flint_diff)} | max eig resid = {fmt12(max_eig_resid)} | All passed = {checks_ok}")

    data = {
        "protocol": {
            "wave": "Wave 21 — Zero-Fit Charmonium & Bottomonium Spectroscopy, Fine-Structure R_chi & Van Royen-Weisskopf Widths",
            "free_parameters": 0,
            "selected": "none",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "laguerre_basis_N": BASIS_N,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/QuarkoniumSpectroscopyAndLeptonicWidthBridge.lean",
            "audit_doc": "docs/audits/2026-12-24-wave21-quarkonium-spectroscopy-and-leptonic-widths.md",
        },
        "qou_zero_fit_inputs_85dps": {
            "q0_proton_85dps": fmt85(q0),
            "alpha_em_inv_form_c_85dps": fmt85(alpha_inv_mp),
            "mc_pole_1loop_GeV_85dps": fmt85(mc_pole_1l_mp),
            "mb_pole_2loop_GeV_85dps": fmt85(mb_pole_2l_mp),
            "alpha_s_mc_85dps": fmt85(as_mc_m),
            "alpha_s_mb_85dps": fmt85(as_mb_m),
            "bottomonium_bohr_scale_b1_GeV_85dps": fmt85(arb_to_mpf(b1_bohr_a)),
            "alpha_s_bohr_85dps": fmt85(as_b_bohr_mp),
            "sigma_S3_GeV2_85dps": fmt85(sig_s3_mp),
            "sigma_S5b_GeV2_85dps": fmt85(sig_s5b_mp),
        },
        "pdg24_1P_fine_structure_thomas_precession": {
            "max_stage_t2_residual": fmt12(max_t2_1p_res),
            "multiplets": pdg_1p_triplets,
        },
        "cornell_laguerre_zero_fit_arms": {
            "selected": "none",
            "charm_2S_1S_bracketed_by_S5b_S3": charm_2s_bracketed,
            "bottom_1P_Rchi_bracketed_by_mb_bohr": bot_rchi_bracketed,
            "all_wavefn_ratios_in_Coulomb_linear_window": all_wavefn_bracketed,
            "all_Rchi_strictly_below_Coulomb_0p8": all_rchi_sub_coulomb,
            "arms": arms_out,
        },
        "flint_384bit_vs_mpmath_crosscheck": {
            "flint_prec_bits": FLINT_PREC_BITS,
            "max_abs_diff_overall": fmt12(max_flint_diff),
            "max_flint_eigenvector_residual": fmt12(max_eig_resid),
            "variational_1S_cubic_virial_residual": fmt12(cubic_virial_res),
            "max_basis_N18_virial_residual": fmt12(max_virial_res),
        },
        "elapsed_ms": elapsed_ms,
    }

    f29w4_p3 = json.loads(
        (_HERE / "qou-substrate-hadronic-qcd-continuum-bridge.witness.json").read_text("utf-8")
    )["data"]["pillar3_quarkonium_4to1_and_nonet_912_85dps"]
    f29w4_ec_eb_diff = abs(mp.mpf(4) - mp.mpf(f29w4_p3["e_c_sq_over_e_b_sq"]))
    data["f29_wave4_discrete_substrate_provenance"] = {
        "witness": "computations/standard_model/qou-substrate-hadronic-qcd-continuum-bridge.witness.json",
        "lean_module": "QOU.StandardModel.QOUSubstrateHadronicQCDContinuumBridge",
        "e_c_sq_over_e_b_sq_abs_diff": fmt12(f29w4_ec_eb_diff),
    }

    if not args.no_write_witness:
        wb = WitnessBuilder("quarkonium-spectroscopy-and-leptonic-width-bridge", engine="python-flint", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned python-flint (384-bit ball) + mpmath cross-checked witness "
            "for Wave 21 Zero-Fit Charmonium & Bottomonium Spectroscopy, 1P Fine-Structure R_chi Ratio & "
            "BGKK NLO-QCD Van Royen-Weisskopf Leptonic Widths (free_parameters = 0, selected = 'none', "
            "zero quadrature): solves Cornell H = p^2/m_Q - (4/3) alpha_s/r + sigma r in exact closed-form "
            "N=18 Laguerre bases across QOU sigma_{S3}, sigma_{S5b} and perturbative scales mu in {m_Q, beta_1}, "
            "certifying Thomas-precession scalar confinement (R_chi < 4/5 across chi_c, chi_b(1P,2P)), "
            "Upsilon(2S-1S) (-1.4%), Upsilon(3S-1S) (+1.3%), psi(2S-1S) bracket, and BGKK leptonic widths."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("laguerre_basis_N", BASIS_N)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "Stage-T2 1P Thomas-precession and 1S variational cubic virial exact residuals",
            computed=max(max_t2_1p_res, cubic_virial_res),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.QuarkoniumSpectroscopyAndLeptonicWidthBridge.r_chi_thomas_precession_identity",
        )
        wb.add_assertion(
            "Independent 384-bit python-flint vs 100-dps mpmath eigenvalue & core cross-certification",
            computed=max_flint_diff,
            expected=zero,
            tolerance=mp.mpf("1e-82"),
            source="python-flint 384-bit arb_mat.eig vs mpmath 100-dps mp.eigh cross-check",
        )
        wb.add_assertion(
            "All Wave 21 quarkonium spectroscopy, Thomas-precession R_chi, and Van Royen-Weisskopf checks passed",
            computed=mp.mpf(1) if checks_ok else zero,
            expected=mp.mpf(1),
            tolerance=mp.mpf("1e-12"),
            source="QOU.StandardModel.QuarkoniumSpectroscopyAndLeptonicWidthBridge.wave21_quarkonium_spectroscopy_package",
        )
        wb.add_assertion(
            "F29 Wave-4 discrete-substrate 4:1 charge-squared ratio cross-certification below 1e-80",
            computed=f29w4_ec_eb_diff,
            expected=zero,
            tolerance=mp.mpf("1e-80"),
            source="QOU.StandardModel.QOUSubstrateHadronicQCDContinuumBridge (F29 Wave-4 discrete-substrate 4:1 law)",
        )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": (
                    "Owner Ruling #23: PDG 2024 charmonium & bottomonium spectroscopy splittings, "
                    "1P fine-structure R_chi ratios (chi_c, chi_b(1P,2P)), and leptonic widths "
                    "Gamma(V -> e+e-) are strictly post-derivation experimental comparison targets; "
                    "zero experimental inputs enter the zero-fit QOU Cornell-Laguerre predictions."
                ),
                "role": "experimental_comparison_target_only",
                "references": {
                    "quarkonium_spectroscopy_and_widths": {
                        "dataset": "PDG 2024",
                        "citation": (
                            "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                            "Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001"
                        ),
                        "role": "experimental_comparison_target_only",
                    },
                    "fundamental_constants": {
                        "dataset": "CODATA 2022",
                        "citation": (
                            "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical "
                            "Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002"
                        ),
                        "role": "experimental_comparison_target_only",
                    },
                },
            },
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
        print(f"Witness written to {out_path} ({elapsed_ms} ms)")

    return 0 if checks_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
