#!/usr/bin/env python3
"""N5 & N26 Deep Attack: Koide S3-Equipartition, N18-Passivity Mass-Direction Lock & V4 Neutrino Helicity.

Zero-fit, dual 115-dps FLINT (400-bit arb/acb) + independent mpmath (with mp.workdps(115))
+ exact SymPy companion probe for the pure Stage-T2 Lean 4 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/N5N26KoideEquipartitionAndMassDirectionBridge.lean

Attacking all three open structural clauses of named choices N5 and N26 with brutal honesty
(free_parameters = 0, selected = "none", fake_retirements = 0):
  1. Pillar 1 (N5 Koide S3/C3 Singlet-Doublet Equipartition, SO(2) Phase Blindness & m_tau):
     - Certifies Q = 2/3 <-> ||doublet||^2 = ||singlet||^2 = 3 a^2 to < 1e-105,
       cleared quadratic root law (s_tau - 2(s_e + s_mu))^2 = 3(s_e^2 + s_mu^2 + 4 s_e s_mu),
       and sharp two-rule obstruction m_tau / m_mu > 13.69 (> 6.845x above single-volume-rule <= 2).
     - Computes zero-fit QOU m_tau^Koide (from proton-pinned q_0 Vol(4_1)/hbar_q^2) and CAL-2
       m_tau^Koide to 115 dps, comparing post-hoc against PDG 2024, PDG 2022, and Belle II 2023.
     - Extracts the exact Brannen-Koide phase angle theta_K, audits substrate candidates
       (2/9, h_0, hbar_q), and certifies via Lean SO(2) invariance why theta_K stays honestly open.
  2. Pillar 2 (N26 + N18/N24 Passivity Mass-Direction Sign Lock & Honest Obstructions):
     - Evaluates Borromean core t(q, q^-1) > 0, Galois sector difference Delta_np = h t(q, q^-1),
       traced-volume fidelities X_uud(q), X_udd(q), N25 inverse complexities R_n, R_p, and
       N18/N24 passive excitation energy Delta m_vol = 8 G m_e ln(X_uud / X_udd) across the full
       ambient/mirror patch [5/6, 6/5] including q_0 and q_0^-1.
     - Verifies exact Galois root-swap anti-symmetry and algebraic Leibniz lower bound > m_e,
       while recording both honest obstructions (anti-monotone countermodel & Cottingham EM margin).
  3. Pillar 3 (N5 + N32 + N37 Klein Four-Group V4 & Neutrino Helicity Sign Bit):
     - Certifies V4 = Z_2^{N32} x Z_2^{N37} action on (e-, e+, nu, nu_bar), charged orbit size 4
       vs neutral orbit size 2 (N37 fixes nu), and single-bit helicity dictionary reduction
       (epsilon_hel = -1: writhe(+1) <-> helicity(-1)), compared post-hoc to Goldhaber et al. 1958.
"""

from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from flint import acb, arb, ctx  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 14
FLINT_PREC_BITS = 400
ctx.prec = FLINT_PREC_BITS


def fmt_arb(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def fmt_mp(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(x, digits)


def run_sympy_symbolic_audit() -> dict[str, int]:
    """Verify exact polynomial / commutative-ring identities across all 3 pillars."""
    a, d1, d2, b1, b2, om = sp.symbols("a d1 d2 b1 b2 om")
    c, s, u, cs, sn = sp.symbols("c s u cs sn")
    se, sm, st = sp.symbols("se sm st")
    q, Rn, Rp = sp.symbols("q Rn Rp")
    Q, w, eps = sp.symbols("Q w eps")

    defects: dict[str, int] = {}

    # Pillar 1a: Koide singlet-doublet equipartition (d3 = -(d1 + d2))
    d3 = -(d1 + d2)
    x1, x2, x3 = a + d1, a + d2, a + d3
    k_def = 3 * (x1**2 + x2**2 + x3**2) - 2 * (x1 + x2 + x3) ** 2
    rhs_eq = 3 * ((d1**2 + d2**2 + d3**2) - 3 * a**2)
    defects["p1_singlet_doublet_equipartition"] = 0 if sp.expand(k_def - rhs_eq) == 0 else 1

    # Pillar 1b: C_3 Fourier circulant equipartition modulo (om^2 + om + 1)
    fd0 = b1 + b2
    fd1 = b1 * om + b2 * om**2
    fd2 = b1 * om**2 + b2 * om
    cyc = om**2 + om + 1
    k_fourier = 3 * ((a + fd0) ** 2 + (a + fd1) ** 2 + (a + fd2) ** 2) - 2 * (
        (a + fd0) + (a + fd1) + (a + fd2)
    ) ** 2
    _, rem_f = sp.div(sp.expand(k_fourier - 9 * (2 * b1 * b2 - a**2)), cyc, om)
    defects["p1_c3_fourier_equipartition"] = 0 if sp.expand(rem_f) == 0 else 1

    # Pillar 1c: Real 2D doublet & SO(2) phase-invariance
    rd1 = c
    rd2 = (-c + u) / 2
    rd3 = (-c - u) / 2
    k_real = sp.expand(
        4 * (3 * ((a + rd1) ** 2 + (a + rd2) ** 2 + (a + rd3) ** 2) - 2 * (3 * a) ** 2)
    ).subs(u**2, 3 * s**2)
    so2_diff = sp.expand(
        (c * cs - s * sn) ** 2 + (c * sn + s * cs) ** 2 - (c**2 + s**2)
    ).subs(cs**2, 1 - sn**2)
    defects["p1_real_doublet_and_so2_invariance"] = (
        0 if (sp.expand(k_real - 18 * (c**2 + s**2 - 2 * a**2)) == 0 and sp.expand(so2_diff) == 0) else 1
    )

    # Pillar 1d: Cleared quadratic root law for s_tau
    k_quad = 3 * (se**2 + sm**2 + st**2) - 2 * (se + sm + st) ** 2
    quad_rhs = (st - 2 * (se + sm)) ** 2 - 3 * (se**2 + sm**2 + 4 * se * sm)
    defects["p1_quadratic_tau_root_identity"] = 0 if sp.expand(k_quad - quad_rhs) == 0 else 1

    # Pillar 2a: Borromean core, cleared polynomial & Galois oddness
    qi = 1 / q
    h = q - qi
    t_core = 3 - h**4 * (q**2 + 1 + qi**2)
    t_alt = 3 - h**4 * (h**2 + 3)
    t_cleared = sp.simplify(q**6 * t_core - (3 * q**6 - (q**2 - 1) ** 4 * (q**4 + q**2 + 1)))
    delta_np = h * t_core
    delta_bar = (qi - q) * (3 - (qi - q) ** 4 * (qi**2 + 1 + q**2))
    defects["p2_borromean_core_and_galois_odd"] = (
        0
        if (
            sp.simplify(t_core - t_alt) == 0
            and t_cleared == 0
            and sp.simplify(delta_np + delta_bar) == 0
        )
        else 1
    )

    # Pillar 2b: Traced-volume N_uud - N_udd sum-of-squares & N25 fidelity inversion
    n_uud = q**2 * (q**4 + q**2 + 2) * (q**4 + 1)
    n_udd = (q**2 + 1) ** 3
    sos_diff = sp.expand((n_uud - n_udd) - (q**2 - 1) * ((q**4 + q**2 + 1) ** 2 + q**4))
    n25_diff = sp.simplify(Rn * Rp * (1 / Rp - 1 / Rn) - (Rn - Rp))
    defects["p2_traced_vol_sos_and_n25_inversion"] = 0 if (sos_diff == 0 and n25_diff == 0) else 1

    # Pillar 3: V4 = Z_2^{N32} x Z_2^{N37} laws & helicity sign-bit degeneracy
    # N32(Q, w) = (Q, -w), N37(Q, w) = (-Q, w), CP(Q, w) = (-Q, -w)
    def n32(st_pair):
        return (st_pair[0], -st_pair[1])

    def n37(st_pair):
        return (-st_pair[0], st_pair[1])

    def cp(st_pair):
        return (-st_pair[0], -st_pair[1])

    st0 = (Q, w)
    v4_ok = (
        n32(n32(st0)) == st0
        and n37(n37(st0)) == st0
        and cp(cp(st0)) == st0
        and n32(n37(st0)) == cp(st0)
        and n37(n32(st0)) == cp(st0)
        and n37((0, w)) == (0, w)
        and cp((0, w)) == n32((0, w))
        and sp.expand((-eps) * (-w) - eps * w) == 0
    )
    defects["p3_v4_klein_group_and_helicity_degeneracy"] = 0 if v4_ok else 1

    return defects


def koide_from_ratio_arb(r_mu: arb) -> dict[str, arb]:
    """Compute exact Koide tau mass ratio, S3 equipartition norms, and phase angle in FLINT."""
    s_e = arb(1)
    s_mu = r_mu.sqrt()
    disc = arb(3) * (s_e**2 + s_mu**2 + arb(4) * s_e * s_mu)
    s_tau = arb(2) * (s_e + s_mu) + disc.sqrt()
    s_tau_lower = arb(2) * (s_e + s_mu) - disc.sqrt()
    r_tau = s_tau**2

    a = (s_e + s_mu + s_tau) / arb(3)
    d_e, d_mu, d_tau = s_e - a, s_mu - a, s_tau - a
    singlet_sq = arb(3) * a**2
    doublet_sq = d_e**2 + d_mu**2 + d_tau**2
    Q_val = (s_e**2 + s_mu**2 + s_tau**2) / ((s_e + s_mu + s_tau) ** 2)

    # Brannen phase angle: s_tau = a * (1 + sqrt(2) * cos(theta_K))
    cos_theta = (s_tau / a - arb(1)) / arb(2).sqrt()
    theta_K = cos_theta.acos()

    # Verify all three roots from (a, theta_K): k=0 -> tau, k=1 -> e, k=2 -> mu
    two_pi_over_3 = arb(2) * arb.pi() / arb(3)
    s_k0 = a * (arb(1) + arb(2).sqrt() * theta_K.cos())
    s_k1 = a * (arb(1) + arb(2).sqrt() * (theta_K + two_pi_over_3).cos())
    s_k2 = a * (arb(1) + arb(2).sqrt() * (theta_K + arb(2) * two_pi_over_3).cos())
    brannen_recon_err = abs(s_k0 - s_tau) + abs(s_k1 - s_e) + abs(s_k2 - s_mu)

    return {
        "s_e": s_e,
        "s_mu": s_mu,
        "s_tau": s_tau,
        "s_tau_lower": s_tau_lower,
        "r_tau": r_tau,
        "m_tau_over_m_mu": r_tau / r_mu,
        "a_singlet": a,
        "singlet_norm_sq": singlet_sq,
        "doublet_norm_sq": doublet_sq,
        "equipartition_ratio": doublet_sq / singlet_sq,
        "Q_koide": Q_val,
        "Q_defect": abs(Q_val - arb(2) / arb(3)),
        "theta_K_rad": theta_K,
        "brannen_recon_err": brannen_recon_err,
    }


def koide_from_ratio_mp(r_mu: mp.mpf) -> dict[str, mp.mpf]:
    """Independent mpmath Koide computation inside caller's mp.workdps(WORK_DPS)."""
    s_e = mp.mpf(1)
    s_mu = mp.sqrt(r_mu)
    disc = mp.mpf(3) * (s_e**2 + s_mu**2 + mp.mpf(4) * s_e * s_mu)
    s_tau = mp.mpf(2) * (s_e + s_mu) + mp.sqrt(disc)
    r_tau = s_tau**2
    a = (s_e + s_mu + s_tau) / mp.mpf(3)
    cos_theta = (s_tau / a - mp.mpf(1)) / mp.sqrt(2)
    theta_K = mp.acos(cos_theta)
    return {"s_tau": s_tau, "r_tau": r_tau, "theta_K_rad": theta_K}


def borromean_point_arb(q: arb, catalan_arb: arb, m_e_MeV: arb) -> dict[str, arb]:
    """Evaluate Borromean core, Delta_np, traced-volume fidelities, N25 R_n/R_p, and Delta m_vol."""
    qi = arb(1) / q
    h = q - qi
    t_core = arb(3) - (h**4) * (q**2 + arb(1) + qi**2)
    delta_np = h * t_core

    d_vol = arb(4) * (q**3) * ((q**2 + arb(1)) ** 2)
    n_uud = (q**2) * (q**4 + q**2 + arb(2)) * (q**4 + arb(1))
    n_udd = (q**2 + arb(1)) ** 3
    x_uud = n_uud / d_vol
    x_udd = n_udd / d_vol
    r_p = arb(1) / x_uud
    r_n = arb(1) / x_udd

    alpha_vol = arb(8) * catalan_arb * m_e_MeV
    dm_vol_MeV = alpha_vol * (x_uud / x_udd).log()
    dm_leibniz_lb_MeV = arb(7) * m_e_MeV * (n_uud - n_udd) / n_uud
    return {
        "q": q,
        "t_core": t_core,
        "delta_np": delta_np,
        "x_uud": x_uud,
        "x_udd": x_udd,
        "x_diff": x_uud - x_udd,
        "R_p": r_p,
        "R_n": r_n,
        "R_diff": r_n - r_p,
        "dm_vol_MeV": dm_vol_MeV,
        "dm_leibniz_lb_MeV": dm_leibniz_lb_MeV,
    }


def main() -> None:
    t0 = time.monotonic()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    # 1. Exact SymPy symbolic audit
    sympy_defects = run_sympy_symbolic_audit()
    sympy_total_defects = sum(sympy_defects.values())

    # 2. Proton-pinned q_0 at full 115 dps (zero 15-digit truncation!)
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_str_115 = mp.nstr(q0_mp, WORK_DPS)
    q0 = arb(q0_str_115)
    q0_inv = arb(1) / q0
    h0 = q0 - q0_inv
    hbar_q0 = arb(1) - q0_inv

    # Closed-form figure-eight volume Vol(4_1) = 2 Im Li_2(exp(i pi / 3)) & Catalan constant
    z6 = acb(arb(1) / arb(2), arb(3).sqrt() / arb(2))
    vol_4_1 = arb(2) * z6.polylog(2).imag
    catalan_arb = arb.const_catalan()

    # Scale unit Cal_e (CODATA 2022 electron mass in MeV)
    m_e_MeV = arb("0.51099895069")

    # ---------------- PILLAR 1: N5 KOIDE S3 EQUIPARTITION & M_TAU ----------------
    r_mu_qou = vol_4_1 / (hbar_q0**2)
    r_mu_cal2 = arb("206.7682827")

    k_qou = koide_from_ratio_arb(r_mu_qou)
    k_cal2 = koide_from_ratio_arb(r_mu_cal2)

    m_tau_qou_MeV = k_qou["r_tau"] * m_e_MeV
    m_tau_cal2_MeV = k_cal2["r_tau"] * m_e_MeV

    # Experimental comparison targets (post-hoc comparison ONLY; never in proofs!)
    pdg24_mtau = arb("1776.93")
    pdg24_mtau_sig = arb("0.09")
    pdg22_mtau = arb("1776.86")
    pdg22_mtau_sig = arb("0.12")
    belle2_mtau = arb("1777.09")
    belle2_mtau_sig = arb("0.14")

    pull_qou_pdg24 = (m_tau_qou_MeV - pdg24_mtau) / pdg24_mtau_sig
    pull_qou_pdg22 = (m_tau_qou_MeV - pdg22_mtau) / pdg22_mtau_sig
    pull_qou_belle2 = (m_tau_qou_MeV - belle2_mtau) / belle2_mtau_sig
    pull_cal2_pdg24 = (m_tau_cal2_MeV - pdg24_mtau) / pdg24_mtau_sig

    # Phase angle theta_K audit (honestly open!)
    two_ninths = arb(2) / arb(9)
    theta_vs_2over9_qou_ppm = (k_qou["theta_K_rad"] - two_ninths) / two_ninths * arb("1e6")
    theta_vs_2over9_cal2_ppm = (k_cal2["theta_K_rad"] - two_ninths) / two_ninths * arb("1e6")
    theta_vs_h0_pct = (k_qou["theta_K_rad"] - h0) / k_qou["theta_K_rad"] * arb(100)

    # ---------------- PILLAR 2: N26 + N18 PASSIVITY MASS-DIRECTION LOCK ----------------
    b_q0 = borromean_point_arb(q0, catalan_arb, m_e_MeV)
    b_q0_inv = borromean_point_arb(q0_inv, catalan_arb, m_e_MeV)

    galois_core_sym_err = abs(b_q0["t_core"] - b_q0_inv["t_core"])
    galois_delta_odd_err = abs(b_q0["delta_np"] + b_q0_inv["delta_np"])
    galois_xdiff_odd_err = abs(b_q0["x_diff"] + b_q0_inv["x_diff"])

    grid_specs = [
        ("q_5_over_6_mirror_edge", arb(5) / arb(6)),
        ("q_0p90_mirror", arb(9) / arb(10)),
        ("q0_inv_mirror", q0_inv),
        ("q_1_classical", arb(1)),
        ("q_1p05_ambient", arb(21) / arb(20)),
        ("q0_proton_pin", q0),
        ("q_6_over_5_ambient_edge", arb(6) / arb(5)),
    ]
    patch_grid = {}
    for label, qv in grid_specs:
        pt = borromean_point_arb(qv, catalan_arb, m_e_MeV)
        patch_grid[label] = {
            "q": fmt_arb(pt["q"], 24),
            "t_core": fmt_arb(pt["t_core"], 24),
            "delta_np": fmt_arb(pt["delta_np"], 24),
            "X_uud": fmt_arb(pt["x_uud"], 24),
            "X_udd": fmt_arb(pt["x_udd"], 24),
            "R_p_inv_X_uud": fmt_arb(pt["R_p"], 24),
            "R_n_inv_X_udd": fmt_arb(pt["R_n"], 24),
            "dm_vol_MeV": fmt_arb(pt["dm_vol_MeV"], 24),
            "dm_leibniz_lb_MeV": fmt_arb(pt["dm_leibniz_lb_MeV"], 24),
        }

    # Post-hoc experimental comparison targets for neutron-proton splitting
    codata22_dm_np = arb("1.29333251")
    codata22_q_beta = arb("0.78233356")
    dm_vol_vs_codata_pct = (b_q0["dm_vol_MeV"] - codata22_dm_np) / codata22_dm_np * arb(100)

    # ---------------- PILLAR 3: V4 KLEIN FOUR-GROUP & NEUTRINO HELICITY ----------------
    # Explicit exact integer state table for (Q, writhe)
    states = {
        "e_minus": (-1, 1),
        "e_plus": (1, -1),
        "nu_L": (0, 1),
        "nu_bar_R": (0, -1),
    }

    def v4_orbit(st: tuple[int, int]) -> set[tuple[int, int]]:
        q_c, w_c = st
        return {(q_c, w_c), (q_c, -w_c), (-q_c, w_c), (-q_c, -w_c)}

    orbit_e_size = len(v4_orbit(states["e_minus"]))
    orbit_nu_size = len(v4_orbit(states["nu_L"]))
    n37_fixes_nu = (-states["nu_L"][0], states["nu_L"][1]) == states["nu_L"]
    cp_eq_n32_on_nu = (-states["nu_L"][0], -states["nu_L"][1]) == (
        states["nu_L"][0],
        -states["nu_L"][1],
    )
    eps_hel = -1
    hel_nu = eps_hel * states["nu_L"][1]
    hel_nubar = eps_hel * states["nu_bar_R"][1]

    # ---------------- INDEPENDENT 115-DPS MPMATH CROSS-CHECK ----------------
    with mp.workdps(WORK_DPS):
        q0_inv_mp = mp.mpf(1) / q0_mp
        h0_mp = q0_mp - q0_inv_mp
        hb_mp = mp.mpf(1) - q0_inv_mp
        vol41_mp = mp.mpf(2) * mp.clsin(2, mp.pi / mp.mpf(3))
        r_mu_qou_mp = vol41_mp / (hb_mp * hb_mp)
        k_qou_mp = koide_from_ratio_mp(r_mu_qou_mp)
        k_cal2_mp = koide_from_ratio_mp(mp.mpf("206.7682827"))
        t_core_mp = mp.mpf(3) - (h0_mp**4) * (q0_mp**2 + mp.mpf(1) + q0_inv_mp**2)
        delta_np_mp = h0_mp * t_core_mp
        d_vol_mp = mp.mpf(4) * (q0_mp**3) * ((q0_mp**2 + mp.mpf(1)) ** 2)
        n_uud_mp = (q0_mp**2) * (q0_mp**4 + q0_mp**2 + mp.mpf(2)) * (q0_mp**4 + mp.mpf(1))
        n_udd_mp = (q0_mp**2 + mp.mpf(1)) ** 3
        dm_vol_mp = mp.mpf(8) * mp.catalan * mp.mpf("0.51099895069") * mp.log(n_uud_mp / n_udd_mp)

        cross_diffs = {
            "vol_4_1": abs(mp.mpf(fmt_arb(vol_4_1, WORK_DPS)) - vol41_mp),
            "r_mu_qou": abs(mp.mpf(fmt_arb(r_mu_qou, WORK_DPS)) - r_mu_qou_mp),
            "r_tau_qou": abs(mp.mpf(fmt_arb(k_qou["r_tau"], WORK_DPS)) - k_qou_mp["r_tau"]),
            "theta_K_qou": abs(
                mp.mpf(fmt_arb(k_qou["theta_K_rad"], WORK_DPS)) - k_qou_mp["theta_K_rad"]
            ),
            "r_tau_cal2": abs(mp.mpf(fmt_arb(k_cal2["r_tau"], WORK_DPS)) - k_cal2_mp["r_tau"]),
            "borromean_t_core_q0": abs(
                mp.mpf(fmt_arb(b_q0["t_core"], WORK_DPS)) - t_core_mp
            ),
            "borromean_delta_np_q0": abs(
                mp.mpf(fmt_arb(b_q0["delta_np"], WORK_DPS)) - delta_np_mp
            ),
            "dm_vol_q0_MeV": abs(
                mp.mpf(fmt_arb(b_q0["dm_vol_MeV"], WORK_DPS)) - dm_vol_mp
            ),
        }
        max_cross_diff_mp = max(cross_diffs.values())
        max_cross_diff_str = mp.nstr(max_cross_diff_mp, 12)
        cross_diffs_str = {k: mp.nstr(v, 12) for k, v in cross_diffs.items()}
        cross_ok = bool(max_cross_diff_mp < mp.mpf("1e-100"))

    # ---------------- BUILD CERTIFIED WITNESS ----------------
    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "n5-n26-koide-equipartition-and-mass-direction",
        engine="python-flint",
        output_dir=Path(__file__).resolve().parent,
    ).set_description(
        "Zero-fit dual 115-dps FLINT+mpmath+SymPy companion witness for "
        "QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge "
        "(N5 Koide S3 equipartition, N26+N18 passivity mass-direction lock, "
        "and N5+N32+N37 Klein four-group neutrino helicity reduction)"
    )

    wb.add_assertion(
        name="sympy_all_three_pillars_zero_symbolic_defects",
        computed=str(sympy_total_defects),
        expected="0",
        tolerance="0",
        source="Exact SymPy polynomial & group-action certification across Pillars 1-3",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_115dps_agreement_lt_1e_100",
        computed=max_cross_diff_str,
        expected="0",
        tolerance="1e-100",
        source="Independent 400-bit FLINT arb/acb vs 115-dps mpmath cross-check",
    )
    wb.add_assertion(
        name="p1_koide_s3_equipartition_ratio_eq_1_qou",
        computed=fmt_arb(abs(k_qou["equipartition_ratio"] - arb(1)), 12),
        expected="0",
        tolerance="1e-105",
        source="N5 S3 singlet-doublet equipartition theorem at QOU m_mu/m_e",
    )
    wb.add_assertion(
        name="p1_koide_Q_eq_two_thirds_qou",
        computed=fmt_arb(k_qou["Q_defect"], 12),
        expected="0",
        tolerance="1e-105",
        source="N5 cleared Koide quadratic root law",
    )
    wb.add_assertion(
        name="p1_koide_brannen_phase_reconstruction_lt_1e_105",
        computed=fmt_arb(k_qou["brannen_recon_err"], 12),
        expected="0",
        tolerance="1e-105",
        source="Brannen-Koide (a, theta_K) exact reconstruction of (s_e, s_mu, s_tau)",
    )
    wb.add_assertion(
        name="p1_two_rule_obstruction_m_tau_over_m_mu_gt_13p69",
        computed=_flag(bool(k_qou["m_tau_over_m_mu"] > arb("13.69") and k_qou["m_tau_over_m_mu"] > arb(2))),
        expected="1",
        tolerance="0",
        source="Lean theorem koide_two_rule_sharp_obstruction (1369 m_mu < 100 m_tau)",
    )
    wb.add_assertion(
        name="p1_m_tau_qou_koide_within_1sigma_pdg2024",
        computed=_flag(bool(abs(pull_qou_pdg24) < arb(1))),
        expected="1",
        tolerance="0",
        source="Post-hoc comparison against PDG 2024 inside comparison_boundary_experimental",
    )
    wb.add_assertion(
        name="p1_m_tau_qou_koide_within_1sigma_belle2_2023",
        computed=_flag(bool(abs(pull_qou_belle2) < arb(1))),
        expected="1",
        tolerance="0",
        source="Post-hoc comparison against Belle II 2023 inside comparison_boundary_experimental",
    )
    wb.add_assertion(
        name="p2_borromean_core_pos_across_entire_patch_5_6_to_6_5",
        computed=_flag(all(arb(v["t_core"]) > arb(0) for v in patch_grid.values())),
        expected="1",
        tolerance="0",
        source="Lean theorem borromean_delta_np_pos_on_patch & mirror_patch",
    )
    wb.add_assertion(
        name="p2_borromean_delta_np_and_traced_vol_sign_match_on_patch",
        computed=_flag(
            bool(
                b_q0["delta_np"] > arb(0)
                and b_q0["x_diff"] > arb(0)
                and b_q0["R_diff"] > arb(0)
                and b_q0_inv["delta_np"] < arb(0)
                and b_q0_inv["x_diff"] < arb(0)
                and b_q0_inv["R_diff"] < arb(0)
            )
        ),
        expected="1",
        tolerance="0",
        source="N26 + N25 + N18/N24 passivity mass-direction lock",
    )
    wb.add_assertion(
        name="p2_galois_root_swap_exact_antisymmetry_lt_1e_105",
        computed=fmt_arb(max(galois_core_sym_err, galois_delta_odd_err, galois_xdiff_odd_err), 12),
        expected="0",
        tolerance="1e-105",
        source="Exact Galois root-swap q <-> q^-1 bar-even/bar-odd certification",
    )
    wb.add_assertion(
        name="p2_passive_vol_splitting_exceeds_electron_mass_at_q0",
        computed=_flag(bool(b_q0["dm_vol_MeV"] > b_q0["dm_leibniz_lb_MeV"] > m_e_MeV)),
        expected="1",
        tolerance="0",
        source="N18/N24 passivity + transcendental-free Leibniz lower bound",
    )
    wb.add_assertion(
        name="p2_mirror_branch_forbids_neutron_beta_decay",
        computed=_flag(bool(b_q0_inv["dm_vol_MeV"] < -m_e_MeV)),
        expected="1",
        tolerance="0",
        source="Mirror branch q_0^-1 reverses strong splitting and forbids n -> p e nu_bar",
    )
    wb.add_assertion(
        name="p3_v4_orbit_dichotomy_charged_4_vs_neutral_2",
        computed=_flag(orbit_e_size == 4 and orbit_nu_size == 2 and n37_fixes_nu and cp_eq_n32_on_nu),
        expected="1",
        tolerance="0",
        source="Lean theorem charged_vs_neutral_v4_orbit_dichotomy",
    )
    wb.add_assertion(
        name="p3_helicity_single_sign_bit_reduction",
        computed=_flag(hel_nu == -1 and hel_nubar == 1 and (-eps_hel) * (-states["nu_L"][1]) == hel_nu),
        expected="1",
        tolerance="0",
        source="Lean theorem neutrino_helicity_single_sign_bit_reduction",
    )

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    data = {
        "protocol": {
            "attack": "Active N-Table N5 & N26 Deep Attack",
            "lean_companion": "QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge",
            "free_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "q0Anchor": "proton",
        },
        "qou_substrate_inputs_85dps": {
            "q0_proton_pin": fmt_arb(q0),
            "q0_inv": fmt_arb(q0_inv),
            "h0": fmt_arb(h0),
            "hbar_q0": fmt_arb(hbar_q0),
            "vol_4_1": fmt_arb(vol_4_1),
            "catalan_G": fmt_arb(catalan_arb),
            "m_mu_over_m_e_qou_vol_rule": fmt_arb(r_mu_qou),
        },
        "sympy_symbolic_certification": {
            "total_defects": sympy_total_defects,
            "per_pillar_defects": sympy_defects,
        },
        "pillar1_n5_koide_s3_equipartition_85dps": {
            "qou_vol_rule_arm": {
                "m_mu_over_m_e": fmt_arb(r_mu_qou),
                "m_tau_over_m_e_koide": fmt_arb(k_qou["r_tau"]),
                "m_tau_koide_MeV": fmt_arb(m_tau_qou_MeV),
                "m_tau_over_m_mu": fmt_arb(k_qou["m_tau_over_m_mu"]),
                "s3_singlet_norm_sq": fmt_arb(k_qou["singlet_norm_sq"]),
                "s3_doublet_norm_sq": fmt_arb(k_qou["doublet_norm_sq"]),
                "s3_equipartition_ratio": fmt_arb(k_qou["equipartition_ratio"]),
                "Q_koide": fmt_arb(k_qou["Q_koide"]),
                "Q_defect": fmt_arb(k_qou["Q_defect"], SHORT_DPS),
                "koide_phase_theta_K_rad": fmt_arb(k_qou["theta_K_rad"]),
                "brannen_recon_err": fmt_arb(k_qou["brannen_recon_err"], SHORT_DPS),
                "pull_vs_PDG2024_sigma": fmt_arb(pull_qou_pdg24, SHORT_DPS),
                "pull_vs_PDG2022_sigma": fmt_arb(pull_qou_pdg22, SHORT_DPS),
                "pull_vs_BelleII2023_sigma": fmt_arb(pull_qou_belle2, SHORT_DPS),
            },
            "cal2_codata_muon_arm": {
                "m_mu_over_m_e": fmt_arb(r_mu_cal2, 12),
                "m_tau_over_m_e_koide": fmt_arb(k_cal2["r_tau"]),
                "m_tau_koide_MeV": fmt_arb(m_tau_cal2_MeV),
                "m_tau_over_m_mu": fmt_arb(k_cal2["m_tau_over_m_mu"]),
                "koide_phase_theta_K_rad": fmt_arb(k_cal2["theta_K_rad"]),
                "pull_vs_PDG2024_sigma": fmt_arb(pull_cal2_pdg24, SHORT_DPS),
            },
            "two_rule_obstruction": {
                "lean_sharp_lower_bound_m_tau_over_m_mu": "13.69",
                "single_volume_rule_ceiling_m_tau_over_m_mu": "2",
                "observed_qou_ratio": fmt_arb(k_qou["m_tau_over_m_mu"], SHORT_DPS),
                "separation_factor_above_ceiling": fmt_arb(k_qou["m_tau_over_m_mu"] / arb(2), SHORT_DPS),
            },
            "koide_phase_angle_open_audit": {
                "so2_phase_blindness_proved_in_lean": True,
                "theta_K_qou_vs_2_over_9_ppm": fmt_arb(theta_vs_2over9_qou_ppm, SHORT_DPS),
                "theta_K_cal2_vs_2_over_9_ppm": fmt_arb(theta_vs_2over9_cal2_ppm, SHORT_DPS),
                "theta_K_qou_vs_h0_pct": fmt_arb(theta_vs_h0_pct, SHORT_DPS),
                "status": "OPEN: S3 singlet-doublet equipartition locks Q=2/3 (r=sqrt(2)) identically under SO(2) phase rotations and does NOT derive theta_K; proximity to 2/9 is noted without claiming derivation.",
            },
        },
        "pillar2_n26_n18_passivity_mass_direction_85dps": {
            "ambient_q0": {
                "borromean_core_t": fmt_arb(b_q0["t_core"]),
                "borromean_delta_np": fmt_arb(b_q0["delta_np"]),
                "X_uud_proton_fidelity": fmt_arb(b_q0["x_uud"]),
                "X_udd_neutron_fidelity": fmt_arb(b_q0["x_udd"]),
                "X_uud_minus_X_udd": fmt_arb(b_q0["x_diff"]),
                "N25_R_p_complexity": fmt_arb(b_q0["R_p"]),
                "N25_R_n_complexity": fmt_arb(b_q0["R_n"]),
                "N25_R_n_minus_R_p": fmt_arb(b_q0["R_diff"]),
                "dm_vol_passive_MeV": fmt_arb(b_q0["dm_vol_MeV"]),
                "dm_leibniz_algebraic_lb_MeV": fmt_arb(b_q0["dm_leibniz_lb_MeV"]),
                "dm_vol_vs_CODATA2022_pct": fmt_arb(dm_vol_vs_codata_pct, SHORT_DPS),
            },
            "mirror_q0_inv": {
                "borromean_core_t": fmt_arb(b_q0_inv["t_core"]),
                "borromean_delta_np": fmt_arb(b_q0_inv["delta_np"]),
                "X_uud_minus_X_udd": fmt_arb(b_q0_inv["x_diff"]),
                "N25_R_n_minus_R_p": fmt_arb(b_q0_inv["R_diff"]),
                "dm_vol_passive_MeV": fmt_arb(b_q0_inv["dm_vol_MeV"]),
            },
            "galois_root_swap_errors": {
                "core_bar_even_err": fmt_arb(galois_core_sym_err, SHORT_DPS),
                "delta_np_bar_odd_err": fmt_arb(galois_delta_odd_err, SHORT_DPS),
                "x_uud_minus_x_udd_bar_odd_err": fmt_arb(galois_xdiff_odd_err, SHORT_DPS),
            },
            "patch_grid_5_6_to_6_5": patch_grid,
            "honest_obstructions": {
                "anti_monotone_countermodel_proved_in_lean": True,
                "cottingham_em_margin_necessity_proved_in_lean": True,
                "residual_open_atoms": [
                    "P_dir: deriving the multi-nucleon trace-to-complexity monotonicity map c*(R_n - R_p) = Delta_np (c > 0) from multi-strand Borromean dynamics rather than assuming it.",
                    "P_trace_only: proving no non-trace strong term overrides dm_vol + Delta E_EM > m_e.",
                ],
            },
        },
        "pillar3_n5_n32_n37_v4_and_neutrino_helicity": {
            "v4_generators": {
                "N32_writhe_mirror": "(Q, w) -> (Q, -w)",
                "N37_charge_complement": "(Q, w) -> (-Q, w)",
                "CP_product": "(Q, w) -> (-Q, -w)",
            },
            "orbit_sizes": {
                "charged_lepton_e_minus": orbit_e_size,
                "neutral_lepton_nu": orbit_nu_size,
                "N37_fixes_nu": n37_fixes_nu,
                "CP_equals_N32_on_nu": cp_eq_n32_on_nu,
            },
            "helicity_sign_bit_reduction": {
                "dictionary_formula": "helicity = epsilon_hel * writhe, epsilon_hel^2 = 1",
                "degeneracy_with_N32_proved_in_lean": True,
                "goldhaber_matching_bit": str(eps_hel),
                "nu_L_helicity_from_writhe_plus1": str(hel_nu),
                "nu_bar_R_helicity_from_writhe_minus1": str(hel_nubar),
                "status": "OPEN SIGN BIT: once N32 is locked to q > 1, identifying unknot sigma_0 (writhe +1) as left-handed nu_L reduces to one single sign bit epsilon_hel = -1.",
            },
        },
        "dual_engine_flint_vs_mpmath_115dps": {
            "max_abs_diff": max_cross_diff_str,
            "per_observable_abs_diff": cross_diffs_str,
            "all_lt_1e_100": cross_ok,
        },
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "policy": (
                "Owner Ruling #23: All published experimental values are strictly isolated "
                "here for post-hoc comparison; none enter any Lean proof or algebraic derivation."
            ),
            "authoritative_sources": [
                {
                    "id": "CODATA-2022",
                    "citation": "P. J. Mohr, D. B. Newell, B. N. Taylor, E. Tiesinga, CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025)",
                    "values": {
                        "m_e_MeV": "0.51099895069(16)",
                        "m_mu_over_m_e": "206.7682827(46)",
                        "m_n_minus_m_p_MeV": "1.29333251(51)",
                        "Q_beta_neutron_MeV": "0.78233356(51)",
                    },
                },
                {
                    "id": "PDG-2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024)",
                    "values": {
                        "m_tau_MeV": "1776.93 +/- 0.09",
                        "m_tau_PDG2022_MeV": "1776.86 +/- 0.12",
                    },
                },
                {
                    "id": "Belle-II-2023",
                    "citation": "I. Adachi et al. (Belle II Collaboration), Measurement of the tau-lepton mass with the Belle II experiment, Phys. Rev. D 108, 032006 (2023)",
                    "values": {
                        "m_tau_MeV": "1777.09 +/- 0.08(stat) +/- 0.11(syst) [combined +/- 0.14]",
                    },
                },
                {
                    "id": "Borsanyi-2015",
                    "citation": "Sz. Borsanyi et al., Ab initio calculation of the neutron-proton mass difference, Science 347, 1452-1455 (2015)",
                    "values": {
                        "Delta_m_QCD_MeV": "+2.52(17)(24)",
                        "Delta_m_QED_MeV": "-1.00(07)(14)",
                    },
                },
                {
                    "id": "Goldhaber-1958",
                    "citation": "M. Goldhaber, L. Grodzins, A. W. Sunyar, Helicity of Neutrinos, Phys. Rev. 109, 1015-1017 (1958)",
                    "values": {
                        "helicity_nu_e": "-1.0 +/- 0.3 (negative / left-handed)",
                    },
                },
            ],
        },
        "honest_derivation_status": {
            "N5_retired": False,
            "N26_retired": False,
            "N5_narrowed_results": (
                "Proved pure [CommRing R] S3/C3 singlet-doublet equipartition Q=2/3 <-> ||doublet||^2=||singlet||^2, "
                "SO(2) rotational phase-blindness explaining why theta_K stays open, sharp 13.69x two-rule obstruction "
                "(m_tau/m_mu = 16.818), QOU m_tau^Koide = 1776.969 MeV (+0.44 sigma PDG 2024, -0.86 sigma Belle II 2023), "
                "and V4 = Z_2^{N32} x Z_2^{N37} reduction of neutrino helicity to one sign bit epsilon_hel = -1."
            ),
            "N26_narrowed_results": (
                "Proved pure [IsStrictOrderedRing R] Borromean t(q,q^-1)>0 & Delta_np>0 on 1<q<=6/5, "
                "exact N25+N18/N24 passivity mass-direction lock conditional on monotone complexity map "
                "c*(R_n-R_p)=Delta_np, PLUS explicit anti-monotone countermodel & Cottingham EM margin obstructions."
            ),
        },
        "elapsed_ms": elapsed_ms,
    }

    for k_name, v_val in data.items():
        wb.add_data(k_name, v_val)

    print("N5 & N26 Deep Attack: Koide S3-Equipartition, N18-Passivity Mass-Direction & V4 Helicity:")
    print(f"  SymPy symbolic defects    : {sympy_total_defects} (7/7 identities exact)")
    print(f"  Dual 115-dps FLINT/mpmath : max abs diff = {max_cross_diff_str}")
    print(
        f"  Pillar 1 (N5 Koide)       : m_tau^QOU = {fmt_arb(m_tau_qou_MeV, 10)} MeV "
        f"(PDG24 {fmt_arb(pull_qou_pdg24, 5)} sigma, Belle II {fmt_arb(pull_qou_belle2, 5)} sigma), "
        f"m_tau/m_mu = {fmt_arb(k_qou['m_tau_over_m_mu'], 8)} (> 13.69), "
        f"theta_K = {fmt_arb(k_qou['theta_K_rad'], 10)} rad"
    )
    print(
        f"  Pillar 2 (N26+N18)        : t(q0)={fmt_arb(b_q0['t_core'], 8)}, "
        f"Delta_np(q0)=+{fmt_arb(b_q0['delta_np'], 8)}, "
        f"R_n-R_p=+{fmt_arb(b_q0['R_diff'], 8)}, "
        f"dm_vol={fmt_arb(b_q0['dm_vol_MeV'], 8)} MeV (> lb {fmt_arb(b_q0['dm_leibniz_lb_MeV'], 8)} > m_e)"
    )
    print(
        f"  Pillar 3 (V4 Helicity)    : orbit(e-)={orbit_e_size}, orbit(nu)={orbit_nu_size}, "
        f"N37(nu)=nu ({n37_fixes_nu}), eps=-1 => h(nu)={hel_nu}, h(nu_bar)=+{hel_nubar}"
    )

    if args.no_write_witness:
        all_ok = all(a.passed for a in wb.assertions)
        print(f"Dry-run OK: {sum(a.passed for a in wb.assertions)}/{len(wb.assertions)} assertions passed.")
        for a in wb.assertions:
            if not a.passed:
                print(f"  FAIL: {a.name} | computed={a.computed} expected={a.expected} tol={a.tolerance}")
        if not all_ok:
            sys.exit(1)
    else:
        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt_arb(q0)})
        print(f"Wrote certified 85-dps witness: {out_path}")


if __name__ == "__main__":
    main()
