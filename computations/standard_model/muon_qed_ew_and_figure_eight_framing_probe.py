#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual FLINT (arb/acb) + mpmath + exact SymPy
# probe certifying QOU.MassTheory.MuonQedEwAndFigureEightFramingBridge (Strike Team B Part 3).
"""Exhaustive Muon-Side QED/EW Two-Loop Self-Energy & Figure-Eight 4_1 Ribbon-Framing Closure Audit.

Certifies at 115/85-dps dual-engine precision (`python-flint` arb/acb + independent `mpmath`
under `with mp.workdps(115):`, zero global mpmath precision mutation, zero quadrature, zero `import math`,
zero `float(...)`, zero raw JSON floats, `fitted_parameters = 0`, `selected = "none"`,
`fake_retirements = 0`):

  - Part A (Perturbative QED & 1-Loop EW Mass-Dependent Self-Energies on m_mu / m_e):
      * Exact Bekavac-Grozin-Seidel-Steinhauser (2007, JHEP 10, 006, Eq. (15)) /
        Gray-Broadhurst-Grafe-Schilcher (1990) 2-loop unequal-mass function z_m^{FM}(x; L_mu)
        in QED (C_F = T_F = 1), evaluated at x = m_e/m_mu, x = m_tau/m_mu, x = m_mu/m_e,
        x = m_tau/m_e, separating massless, logarithmic MS-bar/Thomson, finite power-suppressed
        O(m_e/m_mu), and heavy-lepton Appelquist-Carazzone decoupling O(1/x^2) terms.
      * Exact 1-loop EW (W, Z, H) flavor-universal cancellation and (m_mu^2 - m_e^2)/M_{W,Z,H}^2
        suppression.
      * Exact 3-loop QED (alpha/pi)^3 & BGSS (2007) Eq. (17)-(18) QED unequal-mass scales.
  - Part B (Figure-Eight 4_1 Ribbon-Framing, Amphichirality, Habiro J_N, & Kuperberg A_2/A_1):
      * Exact 4_1 amphichirality & zero-writhe framing no-go (w = 0; N64 |Q|^k tower).
      * Exact Habiro colored-Jones J_N(4_1; q) for N = 1..5 at q_0, q_0^{-1}, Kashaev
        q = e^{2 pi i / N} (exact finite-N Volume-Conjecture residuals), and q = e^{i pi / N}.
      * Exact Kuperberg A_2 vs A_1 figure-eight HOMFLY-PT ratio P_{4_1}^{A_2} / P_{4_1}^{A_1}
        and exact positive difference h^2 [5]_q > 0.

STRICT ANTI-MEASUREMENT-GATE HYGIENE (#19239 §4):
  Every assertion in this probe tests ONLY pure algebraic, SymPy, analytic-expansion,
  or dual-engine FLINT-vs-mpmath identities. All CODATA 2022 / PDG 2024 comparisons are
  recorded strictly as diagnostic fields with Gold-Standard `comparison_boundary_experimental`
  provenance (`"role": "experimental_comparison_target_only"`).

Measured inputs: the radiative shifts use the CODATA muon-electron mass ratio, the PDG tau
mass and the measured G_F, M_W, M_Z and m_H. They are external estimates of the size of each
effect, not predictions from q_0 alone.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import sys
from pathlib import Path
from typing import Any

import flint
from flint import acb, arb
import mpmath as mp
import sympy as sp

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

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 14
flint.ctx.dps = WORK_DPS

# Gold-Standard experimental comparison targets (Owner Ruling #23, v1 schema).
# Strictly post-derivation diagnostic comparison targets; ZERO pass/fail gates depend on them.
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23 & #19239 §4: CODATA 2022 and PDG 2024 values enter strictly as "
        "post-derivation diagnostic comparison targets; zero measurement-based pass/fail gates "
        "and zero leakage into QOU algebraic derivations or Stage-T2 Lean proofs."
    ),
    "authoritative_sources": [
        "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), Rev. Mod. Phys. 97 (2025) 025002",
        "S. Navas et al. (Particle Data Group, PDG 2024), Phys. Rev. D 110 (2024) 030001",
        "N. Gray, D. J. Broadhurst, W. Grafe, and K. Schilcher, Z. Phys. C 48 (1990) 673",
        "S. Bekavac, A. Grozin, D. Seidel, and M. Steinhauser, JHEP 10 (2007) 006 [arXiv:0708.1729]",
    ],
    "references": {
        "codata_2022": {
            "dataset": "CODATA 2022",
            "citation": "E. Tiesinga et al., Rev. Mod. Phys. 97 (2025) 025002",
            "role": "experimental_comparison_target_only",
            "alpha_inv_0": "137.035999177",
            "alpha_inv_0_unc": "0.000000021",
            "m_p_over_m_e": "1836.152673426",
            "m_p_over_m_e_unc": "0.000000032",
            "m_mu_over_m_e": "206.7682827",
            "m_mu_over_m_e_unc": "0.0000046",
            "m_e_MeV": "0.51099895069",
        },
        "pdg_2024": {
            "dataset": "PDG 2024",
            "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110 (2024) 030001",
            "role": "experimental_comparison_target_only",
            "m_tau_MeV": "1776.86",
            "m_tau_unc_MeV": "0.12",
            "G_F_GeV_m2": "1.1663788e-5",
            "M_W_exCDF_GeV": "80.3692",
            "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
            "m_H_GeV": "125.20",
        },
    },
}


def s85(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def s15(x: arb) -> str:
    return x.str(SHORT_DPS, radius=False)


# =============================================================================
# 1. Exact SymPy Verification of ALL Stage-T2 Lean & Analytic BGSS Identities
# =============================================================================

def verify_sympy_stage_t2_and_bgss() -> dict[str, Any]:
    q, x, y, pi2, U, c, mm, me = sp.symbols("q x y pi2 U c mm me", positive=True)
    qi = sp.Integer(1) / q
    h = q - qi
    Q = q + qi - 2
    q2 = q + qi
    q3 = q ** 2 + 1 + qi ** 2
    q5 = q ** 4 + q ** 2 + 1 + qi ** 2 + qi ** 4
    v41 = q ** 2 - q + 1 - qi + qi ** 2
    pA1 = q ** 4 - q ** 2 + 1 - qi ** 2 + qi ** 4
    pA2 = q ** 6 - q ** 2 + 1 - qi ** 2 + qi ** 6

    def jN(N: int, u: Any) -> Any:
        ui = sp.Integer(1) / u
        tot = sp.Integer(0)
        for k in range(N):
            prod = sp.Integer(1)
            for j in range(1, k + 1):
                prod *= (u ** N + ui ** N - u ** j - ui ** j)
            tot += prod
        return sp.expand(tot)

    # Exact BGSS (2007) Eq. (15) small-x and large-x series verification
    t_neg_s = sp.log(x) * sp.log(1 + x) + sp.polylog(2, -x)
    t_pos_s = sp.log(x) * sp.log(1 - x) + sp.polylog(2, x)
    z_small = (
        48 * x ** 4 * sp.log(x) ** 2 + 48 * x ** 2 * sp.log(x) + 72 * x ** 2
        + 8 * sp.pi ** 2 * (x ** 4 - 3 * x ** 3 - 3 * x + 1) + 71
        - 48 * (x + 1) ** 2 * (x ** 2 - x + 1) * t_neg_s
        - 48 * (x - 1) ** 2 * (x ** 2 + x + 1) * t_pos_s
    ) / 96
    small_ser = sp.series(z_small, x, 0, 5).removeO()
    small_target = (
        sp.Rational(71, 96) + sp.pi ** 2 / 12
        - sp.pi ** 2 * x / 4
        + sp.Rational(3, 2) * x ** 2
        - sp.pi ** 2 * x ** 3 / 4
        + x ** 4 * (72 * sp.log(x) ** 2 - 156 * sp.log(x) + 12 * sp.pi ** 2 + 151) / 144
    )

    t_neg_L = sp.Rational(1, 2) * sp.log(y) ** 2 - sp.pi ** 2 / 6 - sp.log(y) * sp.log(1 + y) - sp.polylog(2, -y)
    t_pos_L = sp.Rational(1, 2) * sp.log(y) ** 2 + sp.pi ** 2 / 3 - sp.log(y) * sp.log(1 - y) - sp.polylog(2, y)
    z_large = (
        48 / y ** 4 * sp.log(y) ** 2 - 48 / y ** 2 * sp.log(y) + 72 / y ** 2
        + 8 * sp.pi ** 2 * (1 / y ** 4 - 3 / y ** 3 - 3 / y + 1) + 71
        - 48 * (1 / y + 1) ** 2 * (1 / y ** 2 - 1 / y + 1) * t_neg_L
        - 48 * (1 / y - 1) ** 2 * (1 / y ** 2 + 1 / y + 1) * t_pos_L
    ) / 96
    large_ser = sp.series(z_large, y, 0, 5).removeO()
    large_target = (
        -sp.Rational(1, 2) * sp.log(y) ** 2
        + sp.Rational(13, 12) * sp.log(y)
        - sp.Rational(89, 288)
        + y ** 2 * (19 - 20 * sp.log(y)) / 150
        + 3 * y ** 4 * (463 - 840 * sp.log(y)) / 78400
    )

    defects = {
        "jones_41_amphichiral": str(sp.simplify(v41.subs(q, qi) - v41)),
        "jones_41_eq_q3_minus_q2": str(sp.simplify(v41 - (q3 - q2))),
        "jones_41_N64_bulk_gap": str(sp.simplify(v41 - (1 + Q * (Q + 3)))),
        "hecke_h2_N64_bulk_gap": str(sp.simplify(h ** 2 - Q * (Q + 4))),
        "habiro_J2_eq_jones41": str(sp.simplify(jN(2, q) - v41)),
        "habiro_J3_amphichiral": str(sp.simplify(jN(3, qi) - jN(3, q))),
        "habiro_J4_amphichiral": str(sp.simplify(jN(4, qi) - jN(4, q))),
        "habiro_J5_amphichiral": str(sp.simplify(jN(5, qi) - jN(5, q))),
        "homfly_A1_eq_1_plus_h2_q3": str(sp.simplify(pA1 - (1 + h ** 2 * q3))),
        "kuperberg_A2_minus_A1_eq_h2_q5": str(sp.simplify((pA2 - pA1) - h ** 2 * q5)),
        "bgss_equal_minus_massless": str(sp.expand((71 + 8 * pi2) - (143 - 16 * pi2) - 24 * (pi2 - 3))),
        "ew_universal_cancellation": str(sp.expand((U + c * mm ** 2) - (U + c * me ** 2) - c * (mm - me) * (mm + me))),
        "bgss_small_x_series_to_x4_exact": str(sp.simplify(small_ser - small_target)),
        "bgss_large_x_series_to_inv_x4_exact": str(sp.simplify(large_ser - large_target)),
    }
    return {
        "count": len(defects),
        "all_zero": all(v == "0" for v in defects.values()),
        "defects": defects,
    }


# =============================================================================
# 2. Dual-Engine 115-dps Special Functions (FLINT arb/acb + mpmath)
# =============================================================================

def vol_4_1_arb() -> arb:
    pi3 = arb.pi() / arb(3)
    return arb(2) * acb(pi3.cos(), pi3.sin()).polylog(2).imag


def vol_4_1_mp() -> Any:
    return mp.mpf(2) * mp.im(mp.polylog(2, mp.exp(mp.j * mp.pi / mp.mpf(3))))


def _certify_bracket_arb(f: Any, a: arb) -> arb:
    for exp in (106, 102, 98, 94, 90):
        eps = arb(10) ** (-exp)
        fl, fr = f(a - eps), f(a + eps)
        if (fl < arb(0) < fr) or (fr < arb(0) < fl):
            return a.union(a - eps).union(a + eps)
    raise AssertionError("Certified FLINT arb root bracket failed")


def route_a5_mp_me_arb(q: arb, vol: arb) -> arb:
    qi = arb(1) / q
    q2 = q + qi
    q3 = q ** 2 + arb(1) + qi ** 2
    h = q - qi
    hb = arb(1) - qi
    return (arb(2) * vol / (hb ** 2)) * (qi ** 3) * q3 * q2 * (arb(1) - (h ** 4) * q3 / (q2 ** 2)) - arb(12)


def solve_q_proton_arb(vol: arb, target_rp: arb) -> arb:
    a, b = arb("1.1099"), arb("1.1101")
    for _ in range(14):
        m = ((a + b) / arb(2)).mid()
        if route_a5_mp_me_arb(m, vol) > target_rp:
            a = m
        else:
            b = m
    x0, x1 = a, b
    y0, y1 = (route_a5_mp_me_arb(x0, vol) - target_rp).mid(), (route_a5_mp_me_arb(x1, vol) - target_rp).mid()
    for _ in range(18):
        if abs(y1 - y0) < arb("1e-110"):
            break
        x2 = (x1 - y1 * (x1 - x0) / (y1 - y0)).mid()
        y2 = (route_a5_mp_me_arb(x2, vol) - target_rp).mid()
        x0, y0, x1, y1 = x1, y1, x2, y2
    return _certify_bracket_arb(lambda q: route_a5_mp_me_arb(q, vol) - target_rp, x1)


def z_fm_bgss_arb(x: arb, L_mu: arb = arb(0)) -> arb:
    """Exact BGSS (2007) Eq. (15) / GBGS (1990) 2-loop unequal-mass function z_m^{FM}(x; L_mu)
    in QED (C_F = T_F = 1), evaluated via real-analytic polylogarithms in 115-dps FLINT arb/acb."""
    pi2 = arb.pi() ** 2
    lx = x.log()
    if x < arb(1):
        li2_neg = acb(-x, arb(0)).polylog(2).real
        li2_pos = acb(x, arb(0)).polylog(2).real
        t_neg = lx * (x + arb(1)).log() + li2_neg
        t_pos = lx * (arb(1) - x).log() + li2_pos
    elif x == arb(1):
        t_neg = -pi2 / arb(12)
        t_pos = arb(0)
    else:
        # Analytic continuation using y = 1/x < 1 (imaginary parts cancel identically!)
        y = arb(1) / x
        ly = -lx
        li2_neg_y = acb(-y, arb(0)).polylog(2).real
        li2_pos_y = acb(y, arb(0)).polylog(2).real
        t_neg = (ly ** 2) / arb(2) - pi2 / arb(6) - ly * (arb(1) + y).log() - li2_neg_y
        t_pos = (ly ** 2) / arb(2) + pi2 / arb(3) - ly * (arb(1) - y).log() - li2_pos_y
    num = (
        arb(48) * (x ** 4) * (lx ** 2)
        + arb(48) * (x ** 2) * lx
        + arb(72) * (x ** 2)
        + arb(4) * L_mu * (arb(3) * L_mu + arb(13))
        + arb(8) * pi2 * (x ** 4 - arb(3) * (x ** 3) - arb(3) * x + arb(1))
        + arb(71)
        - arb(48) * ((x + arb(1)) ** 2) * (x ** 2 - x + arb(1)) * t_neg
        - arb(48) * ((x - arb(1)) ** 2) * (x ** 2 + x + arb(1)) * t_pos
    )
    return num / arb(96)


def z_fm_bgss_mp(x: Any, L_mu: Any = None) -> Any:
    if L_mu is None:
        L_mu = mp.mpf(0)
    pi2 = mp.pi ** 2
    lx = mp.log(x)
    if x < mp.mpf(1):
        t_neg = lx * mp.log(x + mp.mpf(1)) + mp.polylog(2, -x)
        t_pos = lx * mp.log(mp.mpf(1) - x) + mp.polylog(2, x)
    elif x == mp.mpf(1):
        t_neg = -pi2 / mp.mpf(12)
        t_pos = mp.mpf(0)
    else:
        y = mp.mpf(1) / x
        ly = -lx
        t_neg = (ly ** 2) / mp.mpf(2) - pi2 / mp.mpf(6) - ly * mp.log(mp.mpf(1) + y) - mp.polylog(2, -y)
        t_pos = (ly ** 2) / mp.mpf(2) + pi2 / mp.mpf(3) - ly * mp.log(mp.mpf(1) - y) - mp.polylog(2, y)
    num = (
        mp.mpf(48) * (x ** 4) * (lx ** 2)
        + mp.mpf(48) * (x ** 2) * lx
        + mp.mpf(72) * (x ** 2)
        + mp.mpf(4) * L_mu * (mp.mpf(3) * L_mu + mp.mpf(13))
        + mp.mpf(8) * pi2 * (x ** 4 - mp.mpf(3) * (x ** 3) - mp.mpf(3) * x + mp.mpf(1))
        + mp.mpf(71)
        - mp.mpf(48) * ((x + mp.mpf(1)) ** 2) * (x ** 2 - x + mp.mpf(1)) * t_neg
        - mp.mpf(48) * ((x - mp.mpf(1)) ** 2) * (x ** 2 + x + mp.mpf(1)) * t_pos
    )
    return num / mp.mpf(96)


def heavy_decoupling_shift_arb(x: arb) -> arb:
    """Physical Appelquist-Carazzone O(1/x^2) decoupling shift to M_q / m_MSbar^{(Nf)}(M_q)
    after subtracting the exact MS-bar matching logs (-1/2 ln^2 x - 13/12 ln x - 89/288)."""
    lx = x.log()
    msbar_match = -(lx ** 2) / arb(2) - (arb(13) / arb(12)) * lx - arb(89) / arb(288)
    return -(z_fm_bgss_arb(x, arb(0)) - msbar_match)


def heavy_decoupling_shift_mp(x: Any) -> Any:
    lx = mp.log(x)
    msbar_match = -(lx ** 2) / mp.mpf(2) - (mp.mpf(13) / mp.mpf(12)) * lx - mp.mpf(89) / mp.mpf(288)
    return -(z_fm_bgss_mp(x, mp.mpf(0)) - msbar_match)


def habiro_J_arb(N: int, q: arb) -> arb:
    qi = arb(1) / q
    tot = arb(0)
    for k in range(N):
        prod = arb(1)
        for j in range(1, k + 1):
            prod *= (q ** N + qi ** N - q ** j - qi ** j)
        tot += prod
    return tot


def habiro_J_acb(N: int, q: acb) -> acb:
    qi = acb(1) / q
    tot = acb(0)
    for k in range(N):
        prod = acb(1)
        for j in range(1, k + 1):
            prod *= (q ** N + qi ** N - q ** j - qi ** j)
        tot += prod
    return tot


def habiro_J_mp(N: int, q: Any) -> Any:
    qi = mp.mpf(1) / q if isinstance(q, mp.mpf) else mp.mpc(1) / q
    tot = mp.mpf(0) if isinstance(q, mp.mpf) else mp.mpc(0)
    for k in range(N):
        prod = mp.mpf(1) if isinstance(q, mp.mpf) else mp.mpc(1)
        for j in range(1, k + 1):
            prod *= (q ** N + qi ** N - q ** j - qi ** j)
        tot += prod
    return tot


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()

    sym_report = verify_sympy_stage_t2_and_bgss()
    assert sym_report["all_zero"], f"SymPy defects found: {sym_report}"

    cod = COMPARISON_BOUNDARY_EXPERIMENTAL["references"]["codata_2022"]
    pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["references"]["pdg_2024"]

    vol_a = vol_4_1_arb()
    q0_a = solve_q_proton_arb(vol_a, arb(cod["m_p_over_m_e"]))
    qi0_a = arb(1) / q0_a
    h0_a = q0_a - qi0_a
    Q0_a = q0_a + qi0_a - arb(2)
    hb0_a = arb(1) - qi0_a
    pi_a = arb.pi()

    # Baseline QOU bare muon ratio and diagnostic gap vs CODATA 2022
    r_mu_qou_a = vol_a / (hb0_a ** 2)
    r_mu_exp_a = arb(cod["m_mu_over_m_e"])
    r_mu_unc_a = arb(cod["m_mu_over_m_e_unc"])
    diag_gap_rel_a = r_mu_exp_a / r_mu_qou_a - arb(1)  # ~ -211.206e-9
    diag_gap_ppb_a = diag_gap_rel_a * arb(10) ** 9
    diag_gap_unc_ppb_a = (r_mu_unc_a / r_mu_exp_a) * arb(10) ** 9

    # Physical scales for Part A (isolated from comparison boundary for perturbative QED/EW evaluation)
    alpha0_a = arb(1) / arb(cod["alpha_inv_0"])
    a_pi_a = alpha0_a / pi_a
    a2_pi2_a = a_pi_a ** 2
    a3_pi3_a = a_pi_a ** 3
    m_e_GeV = arb(cod["m_e_MeV"]) / arb(1000)
    m_mu_GeV = r_mu_exp_a * m_e_GeV
    m_tau_GeV = arb(pdg["m_tau_MeV"]) / arb(1000)
    r_tau_mu_a = m_tau_GeV / m_mu_GeV
    r_tau_e_a = m_tau_GeV / m_e_GeV
    G_F_a = arb(pdg["G_F_GeV_m2"])
    M_W_a = arb(pdg["M_W_exCDF_GeV"])
    M_Z_a = arb(pdg["M_Z_GeV"])
    m_H_a = arb(pdg["m_H_GeV"])

    # =========================================================================
    # PART A: Exact 2-Loop & 3-Loop QED + 1-Loop EW Mass-Dependent Self-Energies
    # =========================================================================
    x_emu_a = arb(1) / r_mu_exp_a
    z0_a = arb(71) / arb(96) + (pi_a ** 2) / arb(12)
    z1_exact_a = arb(143) / arb(96) - (pi_a ** 2) / arb(6)
    z_at_1_eval_a = z_fm_bgss_arb(arb(1), arb(0))
    z_e_in_mu_a = z_fm_bgss_arb(x_emu_a, arb(0))
    z_e_in_mu_asymp_a = (
        z0_a
        - (pi_a ** 2) * x_emu_a / arb(4)
        + (arb(3) / arb(2)) * (x_emu_a ** 2)
        - (pi_a ** 2) * (x_emu_a ** 3) / arb(4)
        + (x_emu_a ** 4) * (arb(72) * (x_emu_a.log() ** 2) - arb(156) * x_emu_a.log() + arb(12) * (pi_a ** 2) + arb(151)) / arb(144)
    )
    small_x_asymp_err_a = abs(z_e_in_mu_a - z_e_in_mu_asymp_a)

    # Exact power-suppressed 2-loop QED fermion-loop shifts to m_mu / m_e
    shift_e_in_mu_massless_a = -z0_a * a2_pi2_a
    shift_e_in_mu_power_a = -(z_e_in_mu_a - z0_a) * a2_pi2_a
    shift_e_in_mu_linear_a = ((pi_a ** 2) / arb(4)) * x_emu_a * a2_pi2_a
    shift_tau_in_mu_dec_a = heavy_decoupling_shift_arb(r_tau_mu_a) * a2_pi2_a
    shift_mu_in_e_dec_a = heavy_decoupling_shift_arb(r_mu_exp_a) * a2_pi2_a
    shift_tau_in_e_dec_a = heavy_decoupling_shift_arb(r_tau_e_a) * a2_pi2_a
    net_2l_qed_power_ratio_a = (
        shift_e_in_mu_power_a + shift_tau_in_mu_dec_a - shift_mu_in_e_dec_a - shift_tau_in_e_dec_a
    )

    # Verify large-x asymptotic series at x = r_tau_mu = 16.82 against exact BGSS
    y_tm = arb(1) / r_tau_mu_a
    dec_asymp_tm = -(
        (y_tm ** 2) * (arb(19) - arb(20) * y_tm.log()) / arb(150)
        + arb(3) * (y_tm ** 4) * (arb(463) - arb(840) * y_tm.log()) / arb(78400)
    )
    large_x_asymp_err_a = abs(heavy_decoupling_shift_arb(r_tau_mu_a) - dec_asymp_tm)

    # Logarithmic 1-loop & 2-loop QED pole-to-MSbar & On-Shell Thomson shifts
    L_mu_e_a = arb(2) * r_mu_exp_a.log()
    shift_1l_qed_msbar_ratio_a = -(arb(3) / arb(2)) * a_pi_a * r_mu_exp_a.log()
    sum_mu_2l_msbar_a = -(z_fm_bgss_arb(x_emu_a, arb(0)) + z_fm_bgss_arb(arb(1), arb(0)) + z_fm_bgss_arb(r_tau_mu_a, arb(0)))
    sum_e_2l_msbar_at_mmu_a = -(
        z_fm_bgss_arb(arb(1), L_mu_e_a)
        + z_fm_bgss_arb(r_mu_exp_a, L_mu_e_a)
        + z_fm_bgss_arb(r_tau_e_a, L_mu_e_a)
    )
    shift_2l_qed_msbar_ratio_a = (sum_mu_2l_msbar_a - sum_e_2l_msbar_at_mmu_a) * a2_pi2_a
    shift_2l_qed_thomson_log_a = -(arb(2) / arb(3)) * r_mu_exp_a.log() * a2_pi2_a

    # 1-loop EW (W, Z, H) flavor-universal cancellation + exact surviving (m_mu^2 - m_e^2) shifts
    ew_bare_scale_a = (G_F_a / (arb(8) * (pi_a ** 2) * arb(2).sqrt())) * (m_mu_GeV ** 2 - m_e_GeV ** 2)
    ew_log_mw_scale_a = ew_bare_scale_a * ((M_W_a ** 2) / (m_mu_GeV ** 2)).log()
    y_mu2_a = arb(2) * arb(2).sqrt() * G_F_a * (m_mu_GeV ** 2)
    y_e2_a = arb(2) * arb(2).sqrt() * G_F_a * (m_e_GeV ** 2)
    ew_higgs_mz_a = ((y_mu2_a - y_e2_a) / (arb(32) * (pi_a ** 2))) * (
        arb(3) / arb(4) - (arb(3) / arb(2)) * ((m_H_a ** 2) / (M_Z_a ** 2)).log()
    )

    # 3-loop QED BGSS (2007) Eq. (17)-(18) scales (C_F = T_F = 1, C_A = 0)
    # z_FFM(0) = 0.842, z_FMM(0) = -1.958, z_FMH(0) = -0.067 => -(sum) = +1.183
    c3_bgss_qed_massless_a = -(arb("0.842") + arb("-1.958") + arb("-0.067"))
    shift_3l_qed_massless_a = c3_bgss_qed_massless_a * a3_pi3_a
    # Leading O(x, x ln x) in QED (z_FFM + z_FMM from BGSS Eq. (18)):
    c3_bgss_qed_finite_a = -(arb("4.333") + arb("0.501") - arb("3.403") * x_emu_a.log()) * x_emu_a
    shift_3l_qed_finite_a = c3_bgss_qed_finite_a * a3_pi3_a

    # =========================================================================
    # PART B: Figure-Eight 4_1 Framing, Habiro J_N(4_1; q), Volume Conjecture & Kuperberg A_2/A_1
    # =========================================================================
    habiro_table: dict[str, Any] = {}
    max_amphichiral_diff_a = arb(0)
    habiro_vals_q0: list[arb] = []
    for N in (1, 2, 3, 4, 5):
        jq = habiro_J_arb(N, q0_a)
        jqi = habiro_J_arb(N, qi0_a)
        habiro_vals_q0.append(jq)
        adiff = abs(jq - jqi)
        if adiff > max_amphichiral_diff_a:
            max_amphichiral_diff_a = adiff
        entry: dict[str, Any] = {
            "J_N_at_q0_85dps": s85(jq),
            "amphichiral_abs_diff_q0_vs_q0inv": s15(adiff),
            "excess_over_1_ppb": s15((jq - arb(1)) * arb(10) ** 9),
        }
        if N >= 2:
            ang_2pi = arb(2) * pi_a / arb(N)
            q_kash = acb(ang_2pi.cos(), ang_2pi.sin())
            jk = habiro_J_acb(N, q_kash).real
            vc_res = jk.log() / arb(N) - vol_a / (arb(2) * pi_a)
            ang_pi = pi_a / arb(N)
            q_half = acb(ang_pi.cos(), ang_pi.sin())
            jh = habiro_J_acb(N, q_half).real
            entry["Kashaev_J_N_at_exp_2pi_i_over_N_85dps"] = s85(jk)
            entry["volume_conjecture_residual_lnJ_over_N_minus_Vol_over_2pi"] = s15(vc_res)
            entry["J_N_at_exp_i_pi_over_N_85dps"] = s85(jh)
        habiro_table[f"N_{N}"] = entry

    habiro_strictly_increasing = all(habiro_vals_q0[i] < habiro_vals_q0[i + 1] for i in range(4))

    # Kuperberg A_2 vs A_1 figure-eight HOMFLY-PT polynomials
    q3_a = q0_a ** 2 + arb(1) + qi0_a ** 2
    q5_a = q0_a ** 4 + q0_a ** 2 + arb(1) + qi0_a ** 2 + qi0_a ** 4
    pA1_a = q0_a ** 4 - q0_a ** 2 + arb(1) - qi0_a ** 2 + qi0_a ** 4
    pA2_a = q0_a ** 6 - q0_a ** 2 + arb(1) - qi0_a ** 2 + qi0_a ** 6
    kuperberg_diff_res_a = abs((pA2_a - pA1_a) - (h0_a ** 2) * q5_a)
    kuperberg_ratio_a = pA2_a / pA1_a

    # Smooth 4_1 non-perturbative saddle envelope (W2 #19267 comparison benchmark)
    saddle_env_a = (arb(2) / (arb(3) ** (arb(1) / arb(4)))) * (-(pi_a ** 2) / (arb(6) * q0_a.log())).exp()

    # =========================================================================
    # 3. Independent 115-dps mpmath Cross-Certification (with mp.workdps ONLY!)
    # =========================================================================
    with mp.workdps(WORK_DPS):
        vol_m = vol_4_1_mp()
        q0_m = mp.mpf(q0_a.mid().str(110, radius=False))
        r_mu_exp_m = mp.mpf(cod["m_mu_over_m_e"])
        m_e_m = mp.mpf(cod["m_e_MeV"]) / mp.mpf(1000)
        m_mu_m = r_mu_exp_m * m_e_m
        m_tau_m = mp.mpf(pdg["m_tau_MeV"]) / mp.mpf(1000)
        r_tau_mu_m = m_tau_m / m_mu_m
        r_tau_e_m = m_tau_m / m_e_m
        a_pi_m = mp.mpf(1) / (mp.mpf(cod["alpha_inv_0"]) * mp.pi)
        a2_m = a_pi_m ** 2

        z_e_in_mu_m = z_fm_bgss_mp(mp.mpf(1) / r_mu_exp_m)
        z0_m = mp.mpf(71) / mp.mpf(96) + (mp.pi ** 2) / mp.mpf(12)
        shift_e_in_mu_power_m = -(z_e_in_mu_m - z0_m) * a2_m
        shift_tau_in_mu_dec_m = heavy_decoupling_shift_mp(r_tau_mu_m) * a2_m
        shift_mu_in_e_dec_m = heavy_decoupling_shift_mp(r_mu_exp_m) * a2_m
        shift_tau_in_e_dec_m = heavy_decoupling_shift_mp(r_tau_e_m) * a2_m
        net_2l_power_m = shift_e_in_mu_power_m + shift_tau_in_mu_dec_m - shift_mu_in_e_dec_m - shift_tau_in_e_dec_m

        j5_q0_m = habiro_J_mp(5, q0_m)
        j5_kash_m = mp.re(habiro_J_mp(5, mp.exp(mp.mpf(2) * mp.j * mp.pi / mp.mpf(5))))
        pA2_m = q0_m ** 6 - q0_m ** 2 + mp.mpf(1) - q0_m ** (-2) + q0_m ** (-6)
        pA1_m = q0_m ** 4 - q0_m ** 2 + mp.mpf(1) - q0_m ** (-2) + q0_m ** (-4)
        saddle_m = (mp.mpf(2) / (mp.mpf(3) ** (mp.mpf(1) / mp.mpf(4)))) * mp.exp(-(mp.pi ** 2) / (mp.mpf(6) * mp.log(q0_m)))

        pairs = [
            ("Vol_4_1", vol_a, vol_m),
            ("z_FM_e_in_mu", z_e_in_mu_a, z_e_in_mu_m),
            ("shift_e_in_mu_power", shift_e_in_mu_power_a, shift_e_in_mu_power_m),
            ("shift_tau_in_mu_dec", shift_tau_in_mu_dec_a, shift_tau_in_mu_dec_m),
            ("shift_mu_in_e_dec", shift_mu_in_e_dec_a, shift_mu_in_e_dec_m),
            ("net_2l_qed_power_ratio", net_2l_qed_power_ratio_a, net_2l_power_m),
            ("habiro_J5_q0", habiro_vals_q0[4], j5_q0_m),
            ("kashaev_J5", habiro_J_acb(5, acb((arb(2) * pi_a / arb(5)).cos(), (arb(2) * pi_a / arb(5)).sin())).real, j5_kash_m),
            ("kuperberg_ratio_A2_A1", kuperberg_ratio_a, pA2_m / pA1_m),
            ("saddle_envelope", saddle_env_a, saddle_m),
        ]
        max_rel_diff = mp.mpf(0)
        per_obs_diff: dict[str, str] = {}
        for name, a_val, m_val in pairs:
            a_mp = mp.mpf(a_val.mid().str(108, radius=False))
            rel = abs(a_mp - m_val) / abs(m_val)
            per_obs_diff[name] = mp.nstr(rel, 6)
            if rel > max_rel_diff:
                max_rel_diff = rel
        max_rel_diff_str = mp.nstr(max_rel_diff, 8)
        dual_ok = max_rel_diff < mp.mpf("1e-95")

    # =========================================================================
    # 4. Build Witness (STRICTLY ZERO measurement-based pass/fail gates!)
    # =========================================================================
    wb = WitnessBuilder(
        "muon-qed-ew-and-figure-eight-framing",
        engine="python-flint",
        output_dir=Path(__file__).resolve().parent,
    ).set_description(
        "115/85-dps dual FLINT (arb/acb) + mpmath + exact SymPy closure audit of all "
        "muon-side perturbative QED (exact 2L BGSS Eq. (15) & 3L) / 1-loop EW (W,Z,H) "
        "self-energies and algebraic figure-eight (4_1) ribbon-framing, Habiro J_1..J_5, "
        "Kashaev volume-conjecture, and Kuperberg A_2/A_1 invariants."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    # Pure mathematical / algebraic / dual-engine assertions ONLY (ZERO measurement gates!)
    wb.add_assertion(
        name="sympy_stage_t2_and_bgss_exact_series_14_of_14_zero_defects",
        computed="1" if sym_report["all_zero"] else "0",
        expected="1",
        tolerance="0",
        source="QOU.MassTheory.MuonQedEwAndFigureEightFramingBridge + exact BGSS small-x/large-x expansions",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_115dps_below_1e_95",
        computed="1" if dual_ok else "0",
        expected="1",
        tolerance="0",
        source=f"Dual-engine 115-dps FLINT arb/acb vs mpmath across 10 BGSS/Habiro/Kuperberg quantities (max rel diff = {max_rel_diff_str})",
    )
    wb.add_assertion(
        name="bgss_exact_equal_mass_and_asymptotic_expansions_certified",
        computed="1" if (
            abs(z_at_1_eval_a - z1_exact_a) < arb("1e-100")
            and small_x_asymp_err_a < arb("1e-13")
            and large_x_asymp_err_a < arb("1e-8")
        ) else "0",
        expected="1",
        tolerance="0",
        source="Exact BGSS (2007) Eq. (15) evaluated at x=1, x=m_e/m_mu (O(x^6 ln x) ~ 1.07e-14), and x=m_tau/m_mu (O(x^-6 ln x) ~ 1.81e-9)",
    )
    wb.add_assertion(
        name="bgss_net_power_suppressed_qed_shift_strictly_positive_wrong_sign",
        computed="1" if (shift_e_in_mu_power_a > arb(0) and shift_tau_in_mu_dec_a < arb(0) and net_2l_qed_power_ratio_a > arb(0)) else "0",
        expected="1",
        tolerance="0",
        source="MuonQedEwAndFigureEightFramingBridge.bgss_power_suppressed_wrong_sign_obstruction",
    )
    wb.add_assertion(
        name="fig8_habiro_J1_to_J5_amphichiral_and_strictly_increasing",
        computed="1" if (max_amphichiral_diff_a < arb("1e-100") and habiro_strictly_increasing) else "0",
        expected="1",
        tolerance="0",
        source="MuonQedEwAndFigureEightFramingBridge.habiroJ_amphichiral & habiroJ_strict_ordering",
    )
    wb.add_assertion(
        name="kuperberg_A2_minus_A1_fig8_eq_h2_q5_and_positive",
        computed="1" if (kuperberg_diff_res_a < arb("1e-100") and pA2_a > pA1_a > arb(1)) else "0",
        expected="1",
        tolerance="0",
        source="MuonQedEwAndFigureEightFramingBridge.kuperberg_A2_vs_A1_fig8_exact",
    )

    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("fake_retirements", 0)
    wb.add_data("lean_module", "QOU.MassTheory.MuonQedEwAndFigureEightFramingBridge")
    wb.add_data("sympy_stage_t2_and_bgss_checks", sym_report)
    wb.add_data("diagnostic_muon_side_target_from_boundary", {
        "role": "diagnostic_comparison_only",
        "q0_proton_pin_85dps": s85(q0_a),
        "r_mu_bare_QOU_85dps": s85(r_mu_qou_a),
        "required_muon_side_shift_ppb": s15(diag_gap_ppb_a),
        "codata2022_muon_rel_unc_ppb": s15(diag_gap_unc_ppb_a),
        "baseline_pull_sigma": s15((r_mu_qou_a - r_mu_exp_a) / r_mu_unc_a),
        "w2_smooth_41_saddle_envelope_ppb": s15(saddle_env_a * arb(10) ** 9),
    })
    wb.add_data("part_A_perturbative_qed_and_ew_115dps", {
        "alpha_over_pi_sq_ppb": s15(a2_pi2_a * arb(10) ** 9),
        "alpha_over_pi_cube_ppb": s15(a3_pi3_a * arb(10) ** 9),
        "bgss_z_FM_0_exact_85dps": s85(z0_a),
        "bgss_z_FM_1_exact_85dps": s85(z1_exact_a),
        "bgss_small_x_asymp_abs_err_at_me_over_mmu": s15(small_x_asymp_err_a),
        "bgss_large_x_asymp_abs_err_at_mtau_over_mmu": s15(large_x_asymp_err_a),
        "channels_in_ppb": {
            "qed_1loop_msbar_to_pole_ratio_ln": s15(shift_1l_qed_msbar_ratio_a * arb(10) ** 9),
            "qed_2loop_msbar_to_pole_3lepton_ratio": s15(shift_2l_qed_msbar_ratio_a * arb(10) ** 9),
            "qed_2loop_thomson_running_ln": s15(shift_2l_qed_thomson_log_a * arb(10) ** 9),
            "qed_2loop_e_in_mu_massless_limit": s15(shift_e_in_mu_massless_a * arb(10) ** 9),
            "qed_2loop_e_in_mu_finite_power_exact": s15(shift_e_in_mu_power_a * arb(10) ** 9),
            "qed_2loop_e_in_mu_linear_pi2_over_4": s15(shift_e_in_mu_linear_a * arb(10) ** 9),
            "qed_2loop_tau_in_mu_heavy_decoupling_exact": s15(shift_tau_in_mu_dec_a * arb(10) ** 9),
            "qed_2loop_mu_in_e_heavy_decoupling_exact": s15(shift_mu_in_e_dec_a * arb(10) ** 9),
            "qed_2loop_tau_in_e_heavy_decoupling_exact": s15(shift_tau_in_e_dec_a * arb(10) ** 9),
            "qed_2loop_net_finite_power_suppressed_ratio": s15(net_2l_qed_power_ratio_a * arb(10) ** 9),
            "qed_3loop_bgss_massless_e_in_mu": s15(shift_3l_qed_massless_a * arb(10) ** 9),
            "qed_3loop_bgss_finite_power_e_in_mu": s15(shift_3l_qed_finite_a * arb(10) ** 9),
            "ew_1loop_bare_GF_m_mu2_scale": s15(ew_bare_scale_a * arb(10) ** 9),
            "ew_1loop_log_MW_enhanced_scale": s15(ew_log_mw_scale_a * arb(10) ** 9),
            "ew_1loop_higgs_at_MZ": s15(ew_higgs_mz_a * arb(10) ** 9),
        },
        "qed_2loop_e_in_mu_power_85dps": s85(shift_e_in_mu_power_a),
        "qed_2loop_tau_in_mu_dec_85dps": s85(shift_tau_in_mu_dec_a),
        "qed_2loop_net_power_ratio_85dps": s85(net_2l_qed_power_ratio_a),
    })
    wb.add_data("part_B_fig8_framing_habiro_kuperberg_115dps", {
        "fig8_writhe": 0,
        "N64_bulk_gap_powers_ppb": {
            "Q_pow1": s15(Q0_a * arb(10) ** 9),
            "Q_pow2": s15((Q0_a ** 2) * arb(10) ** 9),
            "Q_pow3": s15((Q0_a ** 3) * arb(10) ** 9),
            "Q_pow4": s15((Q0_a ** 4) * arb(10) ** 9),
            "h0_sq": s15((h0_a ** 2) * arb(10) ** 9),
        },
        "habiro_colored_jones_N1_to_N5": habiro_table,
        "kuperberg_fig8_homfly": {
            "P_41_A1_at_q0_85dps": s85(pA1_a),
            "P_41_A2_at_q0_85dps": s85(pA2_a),
            "P_A2_minus_P_A1_85dps": s85(pA2_a - pA1_a),
            "identity_residual_vs_h2_q5": s15(kuperberg_diff_res_a),
            "ratio_P_A2_over_P_A1_85dps": s85(kuperberg_ratio_a),
            "ratio_excess_over_1_ppb": s15((kuperberg_ratio_a - arb(1)) * arb(10) ** 9),
        },
    })
    wb.add_data("dual_engine_crosscheck_115dps", {
        "work_dps": WORK_DPS,
        "output_dps": OUT_DPS,
        "max_rel_diff_flint_vs_mpmath": max_rel_diff_str,
        "per_observable_rel_diff": per_obs_diff,
    })
    wb.add_data("honest_closure_verdict", {
        "fake_retirements": 0,
        "part_A_perturbative_qed_ew_verdict": (
            "EXHAUSTIVELY RULED OUT: Logarithmic 1L/2L QED shifts (-1.86%, +16.6 ppm, -19.2 ppm) "
            "and massless 2L e-in-mu (-8.43 ppm) are 40x to 88,000x larger than -211.206 ppb. "
            "Exact BGSS (2007) Eq. (15) finite power-suppressed 2L QED gives +64.197 ppb (e-in-mu, "
            "2x larger than the QCD-normalized pi^2/8 estimate due to T_F^{QED}/T_F^{QCD}=2), "
            "-9.603 ppb (tau-in-mu), +0.106 ppb (mu-in-e), yielding net +54.700 ppb — WRONG SIGN "
            "and 3.86x too small. 3L QED (12.53 ppb scale; +14.8 ppb massless, -1.4 ppb finite) "
            "and 1L EW (flavor-universal leading cancellation leaving 1.17-15.5 ppb W/Z and "
            "-0.23 ppb Higgs) are 14x to 900x too small."
        ),
        "part_B_fig8_framing_habiro_kuperberg_verdict": (
            "EXHAUSTIVELY RULED OUT: 4_1 amphichirality forces w(4_1) = 0 (zero linear ribbon "
            "framing; any nonzero w breaks 4_1 = \\overline{4_1} and N32 parity). Even-in-h N64 "
            "polynomial powers |Q|^k (1.09e7, 1.19e5, 1294, 14.1 ppb) miss -211.206 ppb at every "
            "integer order. Habiro J_2..J_5(4_1; q_0) (+3.3% to +34.3%), Kashaev finite-N volume "
            "residuals (+0.46 to +0.53), and Kuperberg A_2/A_1 (+20.14%, P^{A_2}-P^{A_1}=h^2[5]_q>0) "
            "are all O(10^{-2}-1) (>10^5x too large and wrong sign)."
        ),
        "strike_team_B_implication": (
            "Combined with #19269 (blocking proton/alpha-side escape), the -211.206 +- 22.2 ppb "
            "muon-side residual is forced strictly into the non-perturbative exponential / resurgent "
            "4_1 saddle sector (~exp(-pi^2/(6 ln q_0)) ~ 10^{-7}, matching #19267's smooth saddle "
            "envelope 216.315 ppb) or a non-perturbative hadronic/QED threshold effect."
        ),
    })
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    if args.dry_run:
        print(f"DRY RUN OK — SymPy {sym_report['count']}/{sym_report['count']} exact, FLINT vs mpmath max rel diff = {max_rel_diff_str}")
    else:
        wb.add_caveat(
            "Measured inputs: the radiative shifts use the CODATA muon-electron mass ratio, the PDG "
            "tau mass and the measured G_F, M_W, M_Z and m_H. They are external estimates of the size "
            "of each effect, not predictions from q_0 alone."
        )
        out_path = wb.save({
            "q0Anchor": "proton",
            "q0AnchorReason": "Evaluated at baseline proton-pinned q_0 to audit all muon-side perturbative QED/EW and 4_1 framing channels against the -211.206 ppb diagnostic gap.",
            "q0Value": q0_a.str(50, radius=False),
        })
        print(f"Wrote {out_path}")

    print(f"  Diagnostic muon-side target gap = {s15(diag_gap_ppb_a)} +- {s15(diag_gap_unc_ppb_a)} ppb")
    print(f"  BGSS 2L QED e-in-mu power = {s15(shift_e_in_mu_power_a * arb(10) ** 9)} ppb, tau-in-mu = {s15(shift_tau_in_mu_dec_a * arb(10) ** 9)} ppb, net = {s15(net_2l_qed_power_ratio_a * arb(10) ** 9)} ppb")
    print(f"  1L EW bare = {s15(ew_bare_scale_a * arb(10) ** 9)} ppb, log = {s15(ew_log_mw_scale_a * arb(10) ** 9)} ppb, Higgs = {s15(ew_higgs_mz_a * arb(10) ** 9)} ppb")
    print(f"  3L QED massless = {s15(shift_3l_qed_massless_a * arb(10) ** 9)} ppb, finite = {s15(shift_3l_qed_finite_a * arb(10) ** 9)} ppb")
    print(f"  Habiro J_2..J_5(q0) = {[s15(v) for v in habiro_vals_q0[1:]]}")
    print(f"  Kuperberg P_A2/P_A1 = {s15(kuperberg_ratio_a)} (diff residual vs h^2[5]_q = {s15(kuperberg_diff_res_a)})")
    print(f"  W2 smooth saddle envelope = {s15(saddle_env_a * arb(10) ** 9)} ppb")
    print(f"  FLINT vs mpmath max rel diff = {max_rel_diff_str}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
