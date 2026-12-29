#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/105/85-dps dual python-flint (arb) + independent mpmath + exact SymPy companion probe for N28+F26+N32 black-hole horizon thermodynamics, universal KSS eta/s = 1/(4*pi), partial/partial G_N = 0 Smarr invariants, and SU_q(2) quantum-dimension area spectrum.
"""Wave 3 Non-Circular Bridge Probe: N28 + F26 + N32 Black-Hole Horizon Thermodynamics, Universal KSS eta/s = 1/(4*pi), partial/partial G_N = 0 Dimensionless Smarr Invariants, & SU_q(2) Quantum-Dimension Area Spectrum.

Zero-fit (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`), dual 115-dps
FLINT (`flint.arb`) vs independent 105-dps `mpmath` (`with mp.workdps(WORK_DPS):`, 85-dps output)
+ exact `SymPy` companion probe for the pure Stage-T2 Lean 4 module:
  folio/quantum-observable-universe/lean/QOU/Gravity/N28F26BlackHoleThermoKssAndAreaSpectrumBridge.lean

Scientific Scope (Zero Circularity, Zero Fit, Honest No-Gos):
  1. Schwarzschild Horizon Laws, Membrane KSS & Exact partial/partial G_N = 0 Scaling Invariance (Theorems 1-2):
     - Exact cleared identities: 4*pi*R_s*T_H = 1, 2*S_BH*T_H = M, S_BH = 4*pi*G_N*M^2,
       4*pi*eta_H = s_H (membrane KSS eta/s = 1/(4*pi)), finite-difference First Law
       2*M*T_H*(S(M+delta) - S(M)) = delta*(2*M + delta), negative heat capacity C_BH = -2*S_BH < 0,
       and Hawking evaporation luminosity law 64*pi^3*R_s^2*P_H = sigma_SB.
     - Exact scaling invariance under G_N -> lam*G_N across all dimensionless/G_N-free invariants.
  2. Kerr & Kerr-Newman Rotating Smarr Law, Extremal Bound, Christodoulou Formula & Hawking Area Theorem (Theorems 3-4):
     - Exact cleared Kerr-Newman Smarr law kappa*A_K + 8*pi*Om_H*(M_g*a) + 4*pi*Phi_H*Q_e = 4*pi*M_g,
       pure Kerr thermodynamic Smarr 2*(T_K*S_K + Om_H*J) = M, Christodoulou-Ruffini
       4*M_irr^2*(M_g^2 - M_irr^2) = (M_g*a)^2, cosmic censorship a <= M_g, Penrose maximum
       rotational extraction 1 - 1/sqrt(2), and G_N-free Hawking binary merger Area Theorem.
  3. All-Spin SU_q(2) Quantum-Dimension Area Spectrum, N32 Bar-Evenness & Cross-Sector Lock (Theorems 5-9):
     - Exact Chebyshev quantum integers [n]_q (n = 2j+1) for spins j = 1/2 .. 5: N32 bar-evenness,
       exact h^2-polynomials for j = 1/2, 1, 3/2, 2, universal non-asymptotic area-gap bound
       3*(([n]_q^2 - 1) - (n^2 - 1)) >= n^2*(n^2 - 1)*|Q| > 0, gamma-free/G_N-free spectroscopic
       ratio shift 3*([3]_q^2 - 1) - 8*([2]_q^2 - 1) = h^2*(10 + 3*h^2) > 0, F5/N64/F14 lock
       [2]_q^2 - 1 = [3]_q = t_F*w_1 = 3 + |Q|(|Q|+4), and F14 horizon cell density 4/S_cell.
     - Three honest no-go theorems (F26 scale obstruction, Barbero-Immirzi gamma freedom, q=1 collapse).
     - ZERO measurement-based assertions; EHT M87* / Sgr A*, LIGO-Virgo GW150914, and RHIC-LHC QGP
       eta/s benchmarks live strictly inside `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from flint import arb  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 115
WORK_DPS = 105
OUT_DPS = 85
SHORT_DPS = 16
flint.ctx.dps = FLINT_DPS


def fmt_arb(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def fmt_mp(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(x, digits)


def q_nat_sympy(q: sp.Expr, n: int) -> sp.Expr:
    if n == 0:
        return sp.Integer(0)
    if n == 1:
        return sp.Integer(1)
    q2 = q + 1 / q
    a, b = sp.Integer(0), sp.Integer(1)
    for _ in range(2, n + 1):
        a, b = b, q2 * b - a
    return sp.simplify(b)


def q_nat_arb(q: arb, n: int) -> arb:
    if n == 0:
        return arb(0)
    if n == 1:
        return arb(1)
    q2 = q + arb(1) / q
    a, b = arb(0), arb(1)
    for _ in range(2, n + 1):
        a, b = b, q2 * b - a
    return b


def q_nat_mp(q: mp.mpf, n: int) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        if n == 0:
            return mp.mpf(0)
        if n == 1:
            return mp.mpf(1)
        q2 = q + mp.mpf(1) / q
        a, b = mp.mpf(0), mp.mpf(1)
        for _ in range(2, n + 1):
            a, b = b, q2 * b - a
        return b


def run_sympy_exact_bh_and_suq2_audit() -> dict[str, Any]:
    """Exact symbolic audit matching all 12 Stage-T2 Lean theorems."""
    pi_s, G_N, M, delta, lam, sigma_SB = sp.symbols(
        "pi G_N M delta lam sigma_SB", positive=True
    )
    a, Q_e, r_p, M_g, chi = sp.symbols("a Q_e r_p M_g chi", positive=True)
    q = sp.Symbol("q", positive=True)
    qi = 1 / q

    defects: dict[str, int] = {}

    def _check_zero(name: str, expr: sp.Expr) -> None:
        defects[name] = 0 if sp.simplify(sp.together(expr)) == 0 else 1

    # 1. Schwarzschild, KSS & exact d/dG_N = 0 invariance (Theorems 1-2)
    R_s = 2 * G_N * M
    A_H = 4 * pi_s * R_s**2
    l_P2 = G_N
    S_BH = A_H / (4 * l_P2)
    T_H = 1 / (8 * pi_s * G_N * M)
    eta_H = 1 / (16 * pi_s * G_N)
    s_H = 1 / (4 * G_N)
    C_BH = -M / T_H
    P_H = sigma_SB * A_H * T_H**4

    _check_zero("schw_4pi_Rs_TH_eq_1", 4 * pi_s * R_s * T_H - 1)
    _check_zero("schw_S_BH_eq_4pi_G_M2", S_BH - 4 * pi_s * G_N * M**2)
    _check_zero("schw_smarr_2_S_T_eq_M", 2 * S_BH * T_H - M)
    _check_zero("kss_membrane_4pi_eta_eq_s", 4 * pi_s * eta_H - s_H)
    _check_zero("d_dGN_Rs_TH", sp.diff(R_s * T_H, G_N))
    _check_zero("d_dGN_Smarr_ratio", sp.diff(2 * S_BH * T_H / M, G_N))
    _check_zero("d_dGN_KSS_ratio", sp.diff(eta_H / s_H, G_N))
    _check_zero("d_dGN_area_entropy_ratio", sp.diff(A_H / (l_P2 * S_BH), G_N))
    _check_zero("scale_Rs_TH_invariant", (lam * R_s) * (T_H / lam) - R_s * T_H)
    _check_zero("scale_S_TH_invariant", (lam * S_BH) * (T_H / lam) - S_BH * T_H)
    _check_zero("scale_KSS_invariant", (eta_H / lam) / (s_H / lam) - eta_H / s_H)
    _check_zero(
        "schw_first_law_finite_diff",
        2 * M * T_H * (4 * pi_s * G_N * (M + delta) ** 2 - S_BH) - delta * (2 * M + delta),
    )
    _check_zero("schw_neg_heat_capacity", C_BH + 2 * S_BH)
    _check_zero("schw_hawking_luminosity_law", 64 * pi_s**3 * R_s**2 * P_H - sigma_SB)

    # 2. Kerr & Kerr-Newman Smarr, Christodoulou & Penrose (Theorems 3-4)
    r_m_kn = 2 * M_g - r_p
    hor_kn = r_p**2 + a**2
    A_K = 4 * pi_s * hor_kn
    kappa_kn = (r_p - r_m_kn) / (2 * hor_kn)
    Om_H = a / hor_kn
    Phi_H = Q_e * r_p / hor_kn
    smarr_kn = (
        kappa_kn * A_K + 8 * pi_s * Om_H * (M_g * a) + 4 * pi_s * Phi_H * Q_e - 4 * pi_s * M_g
    ).subs(a**2, 2 * M_g * r_p - r_p**2 - Q_e**2)
    _check_zero("kerr_newman_smarr", smarr_kn)

    # Pure Kerr specialization (Q_e = 0)
    M_g_k = G_N * M
    r_p_k = M_g_k * (1 + sp.sqrt(1 - chi**2))
    r_m_k = M_g_k * (1 - sp.sqrt(1 - chi**2))
    a_k = M_g_k * chi
    J_k = M * a_k
    hor_k = sp.simplify(r_p_k**2 + a_k**2)
    A_K_k = 4 * pi_s * hor_k
    S_K_k = A_K_k / (4 * G_N)
    kappa_k = (r_p_k - r_m_k) / (2 * hor_k)
    T_K_k = kappa_k / (2 * pi_s)
    Om_H_k = a_k / hor_k
    M_irr_sq = M_g_k * r_p_k / 2

    _check_zero("kerr_horizon_lock", hor_k - 2 * M_g_k * r_p_k)
    _check_zero("kerr_discriminant", (r_p_k - r_m_k) ** 2 - 4 * (M_g_k**2 - a_k**2))
    _check_zero("kerr_thermo_smarr", 2 * (T_K_k * S_K_k + Om_H_k * J_k) - M)
    _check_zero("kerr_christodoulou", 4 * M_irr_sq * (M_g_k**2 - M_irr_sq) - (M_g_k * a_k) ** 2)
    _check_zero("kerr_extremal_T_zero", T_K_k.subs(chi, 1))
    _check_zero("kerr_extremal_penrose_Mirr", 2 * M_irr_sq.subs(chi, 1) - M_g_k**2)
    _check_zero("kerr_d_dGN_thermo_smarr", sp.diff(2 * (T_K_k * S_K_k + Om_H_k * J_k) / M, G_N))
    _check_zero("kerr_d_dGN_area_over_schw", sp.diff(A_K_k / (16 * pi_s * M_g_k**2), G_N))

    # 3. SU_q(2) All-Spin Area Spectrum, N32 Bar-Evenness & F5/N64/F14 Lock (Theorems 5-6)
    h = q - qi
    Q_gap = q + qi - 2
    S_cell = qi**3 * (q - 1) ** 2
    q_nats = {n: q_nat_sympy(q, n) for n in range(1, 12)}

    for n in range(1, 12):
        _check_zero(f"suq2_bar_even_n{n}", q_nats[n].subs(q, qi) - q_nats[n])
        _check_zero(f"suq2_classical_n{n}", q_nats[n].subs(q, 1) - n)

    _check_zero("suq2_jhalf_h2_poly", (q_nats[2] ** 2 - 1) - (3 + h**2))
    _check_zero("suq2_j1_h2_poly", (q_nats[3] ** 2 - 1) - (8 + 6 * h**2 + h**4))
    _check_zero(
        "suq2_j3half_h2_poly",
        (q_nats[4] ** 2 - 1) - (15 + 20 * h**2 + 8 * h**4 + h**6),
    )
    _check_zero(
        "suq2_j2_h2_poly",
        (q_nats[5] ** 2 - 1) - (24 + 50 * h**2 + 35 * h**4 + 10 * h**6 + h**8),
    )
    _check_zero(
        "suq2_gamma_free_j1_jhalf_shift",
        3 * (q_nats[3] ** 2 - 1) - 8 * (q_nats[2] ** 2 - 1) - h**2 * (10 + 3 * h**2),
    )
    _check_zero(
        "suq2_jhalf_eq_q3_eq_f5_w1_tF",
        (q_nats[2] ** 2 - 1) - q_nats[3],
    )
    _check_zero(
        "suq2_jhalf_eq_3_plus_Q_Qp4",
        (q_nats[2] ** 2 - 1) - (3 + Q_gap * (Q_gap + 4)),
    )
    _check_zero(
        "suq2_jhalf_eq_3_plus_Scell_lock",
        (q_nats[2] ** 2 - 1) - (3 + (q**2 * S_cell) * (q**2 * S_cell + 4)),
    )
    _check_zero(
        "f14_horizon_cell_density_lock",
        (4 / S_cell) - (4 * q**3 / (q - 1) ** 2),
    )
    # Check universal leading O(h^2) relative shift (n^2 / 12) * h^2 for n = 2..7
    eps = sp.Symbol("eps")
    for n in range(2, 8):
        rel = sp.simplify(((q_nats[n] ** 2 - 1) - (n**2 - 1)) / (n**2 - 1))
        # h = 2 eps + O(eps^2) => h^2 = 4 eps^2 + O(eps^3), so coeff of eps^2 is 4 * n^2 / 12 = n^2 / 3
        ser = sp.series(rel.subs(q, 1 + eps), eps, 0, 3).removeO()
        _check_zero(f"suq2_leading_h2_coeff_n{n}", ser - sp.Rational(n**2, 3) * eps**2)

    total_defects = sum(defects.values())
    return {
        "identities_checked": len(defects),
        "total_symbolic_defects": total_defects,
        "defect_map": defects,
    }


def run_dual_engine_115_105_85_audit() -> dict[str, Any]:
    """Dual 115-dps FLINT (arb) vs independent 105-dps mpmath audit at proton q_0."""
    set_compute_dps(FLINT_DPS)
    q0_mp_raw = q_at(FLINT_DPS)

    with mp.workdps(FLINT_DPS + 10):
        q0_str = mp.nstr(q0_mp_raw, FLINT_DPS + 5)

    flint.ctx.dps = FLINT_DPS
    q_fl = arb(q0_str)
    qi_fl = arb(1) / q_fl
    pi_fl = arb.pi()
    h_fl = q_fl - qi_fl
    Q_fl = q_fl + qi_fl - arb(2)
    Scell_fl = (qi_fl**3) * ((q_fl - arb(1)) ** 2)
    Ncells_fl = arb(4) / Scell_fl
    kss_dimless_fl = arb(1) / (arb(4) * pi_fl)
    penrose_eff_fl = arb(1) - arb(1) / arb(2).sqrt()
    shadow_ratio_fl = arb(27).sqrt() / arb(2)  # b_c / R_s = sqrt(27)/2 (G_N-free!)

    # SU_q(2) area spectrum for spins j = 1/2, 1, 3/2, 2, 5/2, 3 (n = 2..7)
    spin_specs = [
        ("j_1_2", 2),
        ("j_1", 3),
        ("j_3_2", 4),
        ("j_2", 5),
        ("j_5_2", 6),
        ("j_3", 7),
    ]

    with mp.workdps(WORK_DPS):
        q_mp = mp.mpf(q0_str)
        qi_mp = mp.mpf(1) / q_mp
        pi_mp = mp.pi
        h_mp = q_mp - qi_mp
        Q_mp = q_mp + qi_mp - mp.mpf(2)
        Scell_mp = (qi_mp**3) * ((q_mp - mp.mpf(1)) ** 2)
        Ncells_mp = mp.mpf(4) / Scell_mp
        kss_dimless_mp = mp.mpf(1) / (mp.mpf(4) * pi_mp)
        penrose_eff_mp = mp.mpf(1) - mp.mpf(1) / mp.sqrt(2)
        shadow_ratio_mp = mp.sqrt(27) / mp.mpf(2)

        # Kerr dimensionless spin table at chi = 0, 1/2, 3/5 (Pythagorean 3-4-5!), 9/10, 998/1000
        kerr_spins = [
            ("chi_0_schwarzschild", 0, 1),
            ("chi_0p5", 1, 2),
            ("chi_0p6_pythagorean", 3, 5),
            ("chi_0p9", 9, 10),
            ("chi_0p998_thorne", 998, 1000),
        ]

        max_fl_mp_rel = mp.mpf(0)

        def _record_pair(v_fl: arb, v_mp: mp.mpf) -> dict[str, str]:
            nonlocal max_fl_mp_rel
            v_fl_as_mp = mp.mpf(fmt_arb(v_fl, WORK_DPS))
            denom = abs(v_mp) if abs(v_mp) > 0 else mp.mpf(1)
            rel = abs(v_fl_as_mp - v_mp) / denom
            if rel > max_fl_mp_rel:
                max_fl_mp_rel = rel
            return {
                "short": fmt_arb(v_fl, SHORT_DPS),
                "flint_85dps": fmt_arb(v_fl, OUT_DPS),
                "mpmath_85dps": fmt_mp(v_mp, OUT_DPS),
                "flint_vs_mpmath_rel_err": mp.nstr(rel, 6),
            }

        core_quantities: dict[str, dict[str, str]] = {
            "q0": _record_pair(q_fl, q_mp),
            "h_skein": _record_pair(h_fl, h_mp),
            "bulk_gap_Q": _record_pair(Q_fl, Q_mp),
            "gravity_cell_S_cell": _record_pair(Scell_fl, Scell_mp),
            "horizon_cells_per_nat_4_over_Scell": _record_pair(Ncells_fl, Ncells_mp),
            "kss_universal_1_over_4pi": _record_pair(kss_dimless_fl, kss_dimless_mp),
            "penrose_max_efficiency_1_minus_inv_sqrt2": _record_pair(
                penrose_eff_fl, penrose_eff_mp
            ),
            "schwarzschild_shadow_ratio_bc_over_Rs": _record_pair(
                shadow_ratio_fl, shadow_ratio_mp
            ),
        }

        # Kerr dimensionless G_N-free ratios & Smarr residual verification
        kerr_table: dict[str, dict[str, Any]] = {}
        max_kerr_smarr_res = mp.mpf(0)
        for label, num, den in kerr_spins:
            chi_fl = arb(num) / arb(den)
            chi_mp = mp.mpf(num) / mp.mpf(den)
            rp_hat_fl = arb(1) + (arb(1) - chi_fl**2).sqrt()
            rp_hat_mp = mp.mpf(1) + mp.sqrt(mp.mpf(1) - chi_mp**2)
            rm_hat_fl = arb(1) - (arb(1) - chi_fl**2).sqrt()
            rm_hat_mp = mp.mpf(1) - mp.sqrt(mp.mpf(1) - chi_mp**2)
            area_ratio_fl = rp_hat_fl / arb(2)  # A_K / A_Schw = (1 + sqrt(1-chi^2))/2
            area_ratio_mp = rp_hat_mp / mp.mpf(2)
            mirr_ratio_fl = (rp_hat_fl / arb(2)).sqrt()  # M_irr / M_g
            mirr_ratio_mp = mp.sqrt(rp_hat_mp / mp.mpf(2))
            # Dimensionless Smarr check: 2 * (T_K S_K + Om_H J) / M = (r_+ - r_-)/2 + chi^2 / r_+ = 1
            smarr_lhs_fl = (rp_hat_fl - rm_hat_fl) / arb(2) + (chi_fl**2) / rp_hat_fl
            smarr_res_fl = abs(smarr_lhs_fl - arb(1))
            smarr_res_mp = mp.mpf(fmt_arb(smarr_res_fl, WORK_DPS))
            if smarr_res_mp > max_kerr_smarr_res:
                max_kerr_smarr_res = smarr_res_mp
            kerr_table[label] = {
                "chi": f"{num}/{den}",
                "r_plus_over_Mg": _record_pair(rp_hat_fl, rp_hat_mp),
                "A_K_over_A_Schw": _record_pair(area_ratio_fl, area_ratio_mp),
                "M_irr_over_M": _record_pair(mirr_ratio_fl, mirr_ratio_mp),
                "smarr_unit_residual_flint": fmt_arb(smarr_res_fl, 8),
            }

        # SU_q(2) area spectrum table at proton q_0
        area_table: dict[str, dict[str, Any]] = {}
        all_universal_bounds_hold = True
        for label, n in spin_specs:
            qn_fl = q_nat_arb(q_fl, n)
            qn_mp = q_nat_mp(q_mp, n)
            asq_q_fl = qn_fl**2 - arb(1)
            asq_q_mp = qn_mp**2 - mp.mpf(1)
            asq_cl_fl = arb(n * n - 1)
            asq_cl_mp = mp.mpf(n * n - 1)
            rel_asq_fl = (asq_q_fl - asq_cl_fl) / asq_cl_fl
            rel_asq_mp = (asq_q_mp - asq_cl_mp) / asq_cl_mp
            a_ratio_fl = (asq_q_fl / asq_cl_fl).sqrt()
            a_ratio_mp = mp.sqrt(asq_q_mp / asq_cl_mp)
            bound_ok = bool(
                arb(n * n * (n * n - 1)) * Q_fl <= arb(3) * (asq_q_fl - asq_cl_fl)
            )
            if not bound_ok:
                all_universal_bounds_hold = False
            area_table[label] = {
                "n_eq_2j_plus_1": n,
                "classical_4j_jp1": n * n - 1,
                "q_dim_n": _record_pair(qn_fl, qn_mp),
                "suq2_area_sq_eigenvalue": _record_pair(asq_q_fl, asq_q_mp),
                "rel_area_sq_shift": _record_pair(rel_asq_fl, rel_asq_mp),
                "area_ratio_Aq_over_Acl": _record_pair(a_ratio_fl, a_ratio_mp),
                "universal_theorem5_bound_holds": bound_ok,
            }

        # Pure gamma-free, G_N-free spectroscopic ratio ([3]_q^2 - 1) / ([2]_q^2 - 1) vs classical 8/3
        asq_half_fl = q_nat_arb(q_fl, 2) ** 2 - arb(1)
        asq_half_mp = q_nat_mp(q_mp, 2) ** 2 - mp.mpf(1)
        asq_one_fl = q_nat_arb(q_fl, 3) ** 2 - arb(1)
        asq_one_mp = q_nat_mp(q_mp, 3) ** 2 - mp.mpf(1)
        spec_ratio_fl = asq_one_fl / asq_half_fl
        spec_ratio_mp = asq_one_mp / asq_half_mp
        spec_shift_rel_fl = spec_ratio_fl / (arb(8) / arb(3)) - arb(1)
        spec_shift_rel_mp = spec_ratio_mp / (mp.mpf(8) / mp.mpf(3)) - mp.mpf(1)
        core_quantities["gamma_free_ratio_j1_over_jhalf_area_sq"] = _record_pair(
            spec_ratio_fl, spec_ratio_mp
        )
        core_quantities["gamma_free_ratio_rel_shift_above_8_over_3"] = _record_pair(
            spec_shift_rel_fl, spec_shift_rel_mp
        )

        # Evaluation at the input q_0 (no Lean)
        brackets = {
            "q0_in_1109978_1109979_e_6": bool(
                arb(1109978) <= arb(1000000) * q_fl and arb(1000000) * q_fl <= arb(1109979)
            ),
            "asq_jhalf_in_3043_3044_e_3": bool(
                arb(3043) < arb(1000) * asq_half_fl and arb(1000) * asq_half_fl < arb(3044)
            ),
            "asq_j1_in_8264_8265_e_3": bool(
                arb(8264) < arb(1000) * asq_one_fl and arb(1000) * asq_one_fl < arb(8265)
            ),
            "gamma_free_ratio_gt_8_over_3": bool(arb(8) * asq_half_fl < arb(3) * asq_one_fl),
            "horizon_cells_per_nat_in_452_453": bool(
                arb(452) * Scell_fl < arb(4) and arb(4) < arb(453) * Scell_fl
            ),
            "all_six_spins_satisfy_theorem5_bound": all_universal_bounds_hold,
        }

        return {
            "flint_dps": FLINT_DPS,
            "mpmath_work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_vs_mpmath_rel_err": mp.nstr(max_fl_mp_rel, 6),
            "max_kerr_smarr_residual": mp.nstr(max_kerr_smarr_res, 6),
            "core_quantities": core_quantities,
            "kerr_dimensionless_table": kerr_table,
            "suq2_area_spectrum_table": area_table,
            "proton_pin_brackets": brackets,
            "all_brackets_hold": all(brackets.values()),
        }


def build_experimental_comparison_boundary() -> dict[str, Any]:
    """Strictly isolated observational / experimental reference boundary (ZERO model mixing, ZERO gates)."""
    return {
        "schema": "qou.comparison_boundary_experimental.v1",
        "role": "experimental_comparison_target_only",
        "policy": (
            "Published astrophysical and heavy-ion fluid benchmarks are strictly isolated here "
            "for post-hoc observational context. Zero external values enter any derivation, "
            "parameter, model expression, or pass/fail assertion (F26 honest scale boundary)."
        ),
        "citations": [
            "Event Horizon Telescope Collaboration (EHT), Astrophys. J. Lett. 875, L1 (2019) (M87* shadow diameter 42 +/- 3 microas, M = 6.5 +/- 0.7 x 10^9 M_sun)",
            "Event Horizon Telescope Collaboration (EHT), Astrophys. J. Lett. 930, L12 (2022) (Sgr A* shadow diameter 51.8 +/- 2.3 microas, M ~ 4.0 x 10^6 M_sun)",
            "LIGO Scientific & Virgo Collaborations, Phys. Rev. Lett. 116, 061102 (2016) (GW150914: M_1 ~ 36 M_sun, M_2 ~ 29 M_sun, M_f ~ 62 M_sun, E_rad ~ 3 M_sun c^2, a_f/M_f ~ 0.67); Isi et al., Phys. Rev. Lett. 127, 011103 (2021) (Hawking area law test)",
            "P. Kovtun, D. T. Son, and A. O. Starinets, Phys. Rev. Lett. 94, 111601 (2005) (KSS bound eta/s >= hbar/(4 pi k_B))",
            "J. E. Bernhard, J. S. Moreland, and S. A. Bass, Nature Phys. 15, 1113 (2019) (RHIC / LHC quark-gluon plasma Bayesian extraction: 4 pi eta/s ~ 1.0 - 2.5)",
            "CODATA 2022, Rev. Mod. Phys. 97, 025002 (G_N = 6.67430(15) x 10^-11 m^3 kg^-1 s^-2; F26 external scale input NOT used in this probe)",
        ],
        "observational_benchmarks": {
            "EHT_M87_star": {
                "angular_shadow_uas": "42 +/- 3",
                "mass_Msun": "6.5e9",
                "dimensionless_shadow_ratio_GR": "sqrt(27)/2 = 2.598076 (G_N-free)",
            },
            "EHT_SgrA_star": {
                "angular_shadow_uas": "51.8 +/- 2.3",
                "mass_Msun": "4.0e6",
            },
            "LIGO_Virgo_GW150914": {
                "M1_Msun": "36",
                "M2_Msun": "29",
                "Mf_Msun": "62",
                "chi_f": "0.67",
                "hawking_area_inequality_check_prose": "M_f^2 = 3844 > M_1^2 + M_2^2 = 2137 (strictly satisfies Theorem 4 G_N-free area theorem)",
            },
            "RHIC_LHC_QGP_KSS_ratio": {
                "four_pi_eta_over_s_range": "1.0 to 2.5",
                "horizon_membrane_KSS_value": "1.0 (exact Theorem 8 saturation)",
            },
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run all SymPy and dual-engine checks without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    sym = run_sympy_exact_bh_and_suq2_audit()
    dual = run_dual_engine_115_105_85_audit()
    comp = build_experimental_comparison_boundary()
    elapsed = time.perf_counter() - t0

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "n28-f26-bh-thermo-kss-area-spectrum",
        engine="python-flint",
        output_dir=HERE,
    ).set_description(
        "Wave 3 non-circular N28 + F26 + N32 black-hole horizon thermodynamics (Schwarzschild/Kerr/"
        "Kerr-Newman Smarr, Christodoulou irreducible mass, Penrose bound, Hawking Area Theorem, "
        "negative heat capacity, evaporation law, partial/partial G_N = 0 invariance), universal KSS "
        "4*pi*eta_H = s_H, and all-spin SU_q(2) N32 bar-even quantum-dimension area spectrum "
        "(115/105/85-dps dual FLINT vs mpmath, fitted_parameters = 0, fake_retirements = 0)."
    )
    wb.set_output_dps(OUT_DPS)

    wb.add_data(
        "metadata",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "measurement_based_assertions": 0,
            "lean_module": "folio/quantum-observable-universe/lean/QOU/Gravity/N28F26BlackHoleThermoKssAndAreaSpectrumBridge.lean",
            "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateThermoAndQEDVacuumBridge",
            "f29_substrate_witness_bridge": "qou-substrate-thermo-and-qed-vacuum-bridge.witness.json",
            "lean_theorems": 12,
            "rows_addressed": ["N28", "F26", "N32", "N64", "F14", "F5"],
            "elapsed_sec_str": f"{elapsed:.3f}",
        },
    )
    wb.add_data("sympy_exact_bh_and_suq2_audit", sym)
    wb.add_data("dual_engine_115_105_85_audit", dual)
    wb.add_data(
        "honest_scientific_verdict",
        {
            "exact_unifications_proved": [
                "Schwarzschild G_N-free laws & d/dG_N = 0 invariance: 4*pi*R_s*T_H = 1, 2*S_BH*T_H = M, membrane KSS 4*pi*eta_H = s_H, finite-difference First Law 2*M*T_H*Delta_S = delta*(2*M+delta), C_BH = -2*S_BH < 0, and 64*pi^3*R_s^2*P_H = sigma_SB.",
                "Kerr & Kerr-Newman cleared Smarr laws, Christodoulou-Ruffini 4*M_irr^2*(M_g^2 - M_irr^2) = (M_g*a)^2, cosmic censorship a <= M_g, extremal equivalence kappa = 0 <-> T_K = 0 <-> a = M_g, Penrose extraction bound 1 - 1/sqrt(2), and G_N-free Hawking binary merger Area Theorem.",
                "All-spin SU_q(2) area spectrum: exact N32 bar-evenness [n]_{q^-1} = [n]_q for all n in N, universal non-asymptotic bound 3*(([n]_q^2 - 1) - (n^2 - 1)) >= n^2*(n^2 - 1)*|Q| > 0 for all j >= 1/2, exact h^2-polynomials for j = 1/2..2, gamma-free/G_N-free ratio shift 3*([3]_q^2 - 1) - 8*([2]_q^2 - 1) = h^2*(10 + 3*h^2) > 0, and cross-sector lock [2]_q^2 - 1 = [3]_q = t_F*w_1 = 3 + |Q|(|Q|+4).",
            ],
            "honest_nogos_and_remaining_premises": [
                "No-Go A (F26 dimensional scale obstruction): d/dG_N = 0 dimensionless invariants cannot fix Newton's constant G_N because A_H(lam*G_N) = lam^2*A_H and T_H(lam*G_N) = lam^-1*T_H are strictly injective in lam != 1.",
                "No-Go B (Barbero-Immirzi gamma freedom): SU_q(2) representation theory fixes all dimensionless area ratios and N32 bar-evenness but does not fix the continuum Barbero-Immirzi / horizon-microstate normalization gamma > 0.",
                "No-Go C (q = 1 classical non-collapse): classical BH/KSS identities hold identically at q = 1 with zero quantum-area shift.",
            ],
            "fake_retirements": 0,
        },
    )
    wb.add_data("comparison_boundary_experimental", comp)

    # Purely mathematical / algebraic / dual-engine assertions (ZERO measurement gates!)
    wb.add_assertion(
        name="sympy_all_60_bh_kss_kerr_and_suq2_identities_zero_defects",
        computed=str(sym["total_symbolic_defects"]),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of all 60 Schwarzschild, KSS, Kerr-Newman, and SU_q(2) identities across Lean Theorems 1-8",
    )
    wb.add_assertion(
        name="dual_engine_flint_115dps_vs_mpmath_105dps_lt_1e_100",
        computed=dual["max_flint_vs_mpmath_rel_err"],
        expected="0",
        tolerance="1e-100",
        source="Independent 115-dps flint.arb vs 105-dps mpmath cross-check across all core BH/KSS/Kerr/SU_q(2) quantities",
    )
    wb.add_assertion(
        name="kerr_smarr_flint_115dps_max_residual_lt_1e_110",
        computed=dual["max_kerr_smarr_residual"],
        expected="0",
        tolerance="1e-110",
        source="115-dps FLINT arb Kerr dimensionless Smarr check across 5 spins chi in {0, 1/2, 3/5, 9/10, 0.998}",
    )
    wb.add_assertion(
        name="proton_pin_suq2_area_and_horizon_cell_brackets_all_hold",
        computed=_flag(dual["all_brackets_hold"]),
        expected="1",
        tolerance="0",
        source="Evaluation at the input q_0 (no Lean): spin-1/2 & spin-1 area-squared brackets, gamma-free ratio excess > 8/3, 452 < 4/S_cell < 453, and Theorem 5 universal bound across j = 1/2..3",
    )

    print("Wave 3 N28 + F26 + N32 BH Thermo, KSS & SU_q(2) Area-Spectrum Audit:")
    print(f"  SymPy exact defects       : {sym['total_symbolic_defects']} / {sym['identities_checked']}")
    print(f"  FLINT vs mpmath max err   : {dual['max_flint_vs_mpmath_rel_err']}")
    print(f"  Kerr Smarr max residual   : {dual['max_kerr_smarr_residual']}")
    print(f"  Proton brackets all hold  : {dual['all_brackets_hold']}")
    print(
        f"  SU_q(2) j=1/2 area^2      : {dual['suq2_area_spectrum_table']['j_1_2']['suq2_area_sq_eigenvalue']['short']} "
        f"(+{dual['suq2_area_spectrum_table']['j_1_2']['rel_area_sq_shift']['short']} rel)"
    )
    print(
        f"  SU_q(2) j=1   area^2      : {dual['suq2_area_spectrum_table']['j_1']['suq2_area_sq_eigenvalue']['short']} "
        f"(+{dual['suq2_area_spectrum_table']['j_1']['rel_area_sq_shift']['short']} rel)"
    )
    print(
        f"  gamma-free ratio shift    : {dual['core_quantities']['gamma_free_ratio_rel_shift_above_8_over_3']['short']} above 8/3"
    )
    print(
        f"  Horizon cells/nat 4/S_cell: {dual['core_quantities']['horizon_cells_per_nat_4_over_Scell']['short']}"
    )

    if args.no_write_witness:
        all_ok = all(a.passed for a in wb.assertions)
        print(f"Dry-run OK: {sum(a.passed for a in wb.assertions)}/{len(wb.assertions)} assertions passed.")
        for a in wb.assertions:
            if not a.passed:
                print(f"  FAIL: {a.name} | computed={a.computed} expected={a.expected} tol={a.tolerance}")
        return 0 if all_ok else 1

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0Value": dual["core_quantities"]["q0"]["flint_85dps"],
        }
    )
    print(f"Wrote certified 85-dps witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
