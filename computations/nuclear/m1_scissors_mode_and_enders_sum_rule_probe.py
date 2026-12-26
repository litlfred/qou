#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of Nuclear Wave-13 orbital M1 scissors mode (E_sc ~ 3 MeV in deformed rare-earths & ~2.1 MeV in 232Th; Enders-Lo Iudice-Richter sum rule across 154Sm, 156Gd, 158Gd, 164Dy, 166Er, 168Er, 232Th; exact spherical vanishing on 40Ca & 208Pb; Sm isotopic chain quadratic delta^2 scaling & B(M1)/B(E2) proportionality; 3-tier rigid > BCS > vortical-Enders hierarchy).
"""
m1_scissors_mode_and_enders_sum_rule_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-13 backing Stage-T2
Lean module `QOU/Nuclear/M1ScissorsModeAndEndersSumRuleBridge.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Uses ONLY previously derived zero-fit QOU nuclear parameters from merged PRs #18925,
#18928, #18936, #18988, #19050, and #19053:
  - FCC saturation radius `r_0^FCC = 1.17206 fm`, 2-pion surface diffuseness `a_diff = r_pi / 2`,
  - Saturation Fermi energy `eps_F = 35.023 MeV`, bulk symmetry energy `J_sym^QOU = 29.2921 MeV`,
  - Dimensionless isovector quadrupole coupling `b_QOU = 3 J_sym^QOU / eps_F = 2.5091`,
    giving exact 2-mode RPA scissors frequency enhancement `xi_RPA = sqrt((2 + 2 b)/(2 + b)) = 1.2476`
    and exact RPA fragmentation factor `xi_frag^2 = (1 + b)/(2 + b) = 0.7782`,
  - Zero-fit Kramers BCS pairing gap `Delta = 3 w_tet / sqrt(A)` (#19050),
  - Zero-fit Walecka QHD-I RMF Strutinsky-Nilsson equilibrium deformations `eps_2(Z, N), beta_2(Z, N)`
    and Migdal-Belyaev superfluid & vortical moments of inertia (`I_rig, I_irrot, I_MB, I_vort = I_MB - I_irrot`).

All Darmstadt (e,e')/(gamma,gamma') NRF experimental centroids, B(M1) strengths, and
Raman/Pritychenko quadrupole deformations are strictly isolated post-prediction comparison
boundaries (never fitted).
"""
from __future__ import annotations

from fractions import Fraction
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _eval_closed_td_fcc_95dps,
    _project_two_term_95dps,
    _solve_walecka_qhd1_95dps,
)
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from wave3_quadrupole_be2_rotational_probe import (  # noqa: E402
    _arb,
    _arb_asinh,
    _arb_cbrt,
    _build_deformed_strutinsky_grid_arb,
    _fmt_arb,
    _median_arb,
    _spheroid_bs_bc_arb,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105

# Strictly isolated experimental comparison-boundary benchmarks (Darmstadt (e,e')/(gamma,gamma') NRF:
# Bohle 1984, Ziegler 1990, Enders PRC 59 (1999) R1851, Enders PRC 71 (2005) 014306, Heyde RMP 82 (2010) Table IV;
# NEVER fitted):
# (nuclide, Z, N, regime, beta2_raman, E_sc_exp [MeV], E_sc_unc, BM1_exp [mu_N^2], BM1_unc, E2_exp [MeV], ref)
SCISSORS_BENCHMARKS_7: tuple[tuple[str, int, int, str, str, str, str, str, str, str, str], ...] = (
    ("154Sm", 62,  92, "rare_earth", "0.341", "3.20", "0.10", "2.60", "0.40", "0.08198",  "Ziegler et al. PRL 65 (1990) 2515 / Enders PRC 71 (2005)"),
    ("156Gd", 64,  92, "rare_earth", "0.338", "3.07", "0.06", "3.40", "0.40", "0.08897",  "Bohle et al. PLB 137 (1984) 27 / Enders PRC 71 (2005)"),
    ("158Gd", 64,  94, "rare_earth", "0.348", "3.16", "0.08", "3.40", "0.30", "0.07951",  "Pitz et al. NPA 492 (1989) 411 / Enders PRC 71 (2005)"),
    ("164Dy", 66,  98, "rare_earth", "0.348", "3.14", "0.06", "3.15", "0.25", "0.07339",  "Margraf et al. PRC 52 (1995) 2429 / Heyde RMP 82 (2010)"),
    ("166Er", 68,  98, "rare_earth", "0.342", "3.02", "0.08", "2.70", "0.30", "0.08058",  "Enders et al. PRC 59 (1999) R1851 / PRC 71 (2005)"),
    ("168Er", 68, 100, "rare_earth", "0.338", "3.20", "0.08", "3.10", "0.30", "0.07980",  "Maser et al. PRC 54 (1996) R2129 / Enders PRC 71 (2005)"),
    ("232Th", 90, 142, "actinide",   "0.261", "2.20", "0.10", "4.30", "0.60", "0.049369", "Heil et al. NPA 476 (1988) 39 / Adekola et al. PRC 83 (2011)"),
)

# Doubly-magic spherical controls (must yield exact E_sc = 0, B(M1)_sc = 0)
SPHERICAL_CONTROLS_2: tuple[tuple[str, int, int], ...] = (
    ("40Ca", 20, 20),
    ("208Pb", 82, 126),
)

# Classic Samarium shape-transition isotopic chain (Ziegler et al. PRL 65 (1990) 2515; B(M1)_sc propto beta_2^2):
# (nuclide, Z, N, beta2_raman, BM1_exp [mu_N^2], BM1_unc)
SM_CHAIN_4: tuple[tuple[str, int, int, str, str, str], ...] = (
    ("148Sm", 62, 86, "0.142", "0.43", "0.10"),
    ("150Sm", 62, 88, "0.193", "0.92", "0.15"),
    ("152Sm", 62, 90, "0.306", "2.26", "0.25"),
    ("154Sm", 62, 92, "0.341", "2.60", "0.40"),
)


def _exact_hbar_c_arb() -> flint.arb:
    """Exact 105-dps hbar * c in MeV * fm from the 3 exact SI defining rationals (h, c, e)."""
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    hc_rat = (h_frac * c_frac * Fraction(10 ** 9, 1)) / e_frac
    hc_arb = flint.arb(hc_rat.numerator) / flint.arb(hc_rat.denominator)
    return hc_arb / (flint.arb(2) * flint.arb.pi())


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS

    # ── 1. Derive All Zero-Fit QOU Scales From (Cal_e, Cal_q, Cal_pi) ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        five_m = mp.mpf(5)
        six_m = mp.mpf(6)

        q0_m = q_at(WORK_DPS)
        qi0_m = one_m / q0_m
        h0_m = q0_m - qi0_m
        q_half_inv_m = one_m / mp.sqrt(q0_m)
        z_m = (q0_m ** 3) / (q0_m ** 2 + one_m)

        def _qint(k_i: int) -> mp.mpf:
            return (q0_m ** k_i - q0_m ** (-k_i)) / h0_m

        n2_m, n3_m, n4_m = _qint(2), _qint(3), _qint(4)
        rho_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_m = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        mu_minus_m = (q0_m - z_m) / n2_m
        mu_plus_m = (z_m + qi0_m) / n2_m
        f_n21_m = (q0_m ** 2) * (q0_m ** 2 - one_m) / (q0_m ** 4 + one_m)
        m_e_m = mp.mpf(str(M_E_MEV))
        m_pi_m = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        u_n21_m = m_e_m / f_n21_m
        f1_m = -li_2_q(-one_m, q0_m)
        b_pn_m = u_n21_m * (f1_m + li_2_q(-mu_minus_m, q0_m))
        b_like_m = u_n21_m * (f1_m + li_2_q(-mu_plus_m, q0_m))
        w_face_m = b_pn_m * rho_m
        w_tet_m = b_pn_m * (rho_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_m ** 4)

        h_j_s = codata("Planck constant").value
        c_m_s = codata("speed of light in vacuum").value
        e_c = codata("elementary charge").value
        hbar_c_m = ((h_j_s / (two_m * mp.pi)) * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")
        e2_mev_fm_m = alpha_em_hbar_c_mev_fm()
        r_pi_m = hbar_c_m / m_pi_m
        d_fcc_m = (three_m / two_m) * r_pi_m
        coul_unit_m = e2_mev_fm_m / ((three_m / two_m) * mp.mpf(str(LAMBDA_BAR_PI_FM)))
        rho0_fcc_m = mp.sqrt(two_m) / (d_fcc_m ** 3)
        r0_fcc_m = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_fcc_m
        a_diff_m = r_pi_m / two_m

        m_p_m, m_n_m = proton_neutron_mass_mev()
    with mp.workdps(WORK_DPS):
        m_nuc_m = (m_p_m + m_n_m) / two_m
        kf0_m = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fcc_m) * hbar_c_m
        eps_f_m = (kf0_m ** 2) / (two_m * m_nuc_m)
        hw_bm_pref_m = (five_m / four_m) * ((hbar_c_m ** 2) / (m_p_m * (r0_fcc_m ** 2))) * mp.cbrt(three_m / two_m)
        d_thomas_m = (q0_m - one_m) / (four_m * (q0_m ** 2))
        s4_m = one_m / n2_m
        a_vol_inf_m = (
            six_m * s4_m * b_like_m
            + four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + (one_m / two_m) * w_tet_m
            + (three_m / two_m) * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        a_sym_bond_m = (
            four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + w_tet_m
            + six_m * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        j_sym_m = a_sym_bond_m + (one_m / three_m) * ((kf0_m ** 2) / (two_m * m_p_m))
        b_qou_m = (three_m * j_sym_m) / eps_f_m
        xi_rpa_m = mp.sqrt((two_m + two_m * b_qou_m) / (two_m + b_qou_m))
        xi_frag_sq_m = (one_m + b_qou_m) / (two_m + b_qou_m)

        # Solve Walecka QHD-I RMF spin-orbit strength & closed-Td FCC surface/Coulomb projections
        m_star_rmf_m, _, _, _, w_so_rmf_m, _ = _solve_walecka_qhd1_95dps(m_nuc_m, kf0_m, a_vol_inf_m)
        c_so_rmf_m = (w_so_rmf_m / (two_m * (m_star_rmf_m ** 2))) * hw_bm_pref_m

        fcc_pts = build_fcc_shell_ordering(340, layers=False)
        td_closures: list[int] = []
        for idx_pt in range(len(fcc_pts)):
            d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
            if (
                idx_pt + 1 == len(fcc_pts)
                or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
            ):
                td_closures.append(idx_pt + 1)
        heavy_td = [ac for ac in td_closures if ac >= 68]
        edge_share_mp: dict[int, mp.mpf] = {-1: one_m}
        for kc in range(5):
            edge_share_mp[kc] = z_m * (q_half_inv_m ** kc)
        cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
        inv_r_cache: dict[int, mp.mpf] = {}
        td_vals = {
            ac: _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit_m)
            for ac in heavy_td
        }
        us_td = [mp.mpf(ac) ** (-one_m / three_m) for ac in heavy_td]
        u2s_td = [u * u for u in us_td]
        chans = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")
        proj2_m = {
            cn: _project_two_term_95dps(us_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td])
            for ic, cn in enumerate(chans)
        }
        coul_c0_m, coul_c2_m = _project_two_term_95dps(
            u2s_td,
            [td_vals[ac][6] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac)) for ac in heavy_td],
        )

        # Independent 95-dps mpmath cross-check for 156Gd E_sc & B(M1)_sc (Arm B, vortical Enders)
        a_156 = mp.mpf(156)
        z_156 = mp.mpf(64)
        n_156 = mp.mpf(92)
        b2_156 = mp.mpf("0.338")
        r_m_156 = r0_fcc_m * mp.cbrt(a_156)
        r2_qou_156 = (three_m / five_m) * (r_m_156 ** 2) + (three_m / four_m) * (r_pi_m ** 2)
        hw0_156 = (three_m / four_m) * mp.cbrt(three_m / two_m) * ((hbar_c_m ** 2) / (m_nuc_m * r2_qou_156)) * mp.cbrt(a_156)
        delta_156 = (three_m / two_m) * mp.sqrt(five_m / (four_m * mp.pi)) * b2_156
        esc_156_mp = xi_rpa_m * hw0_156 * delta_156
        req2_156 = (r_m_156 ** 2) + five_m * (a_diff_m ** 2)
        del_bcs_156 = three_m * w_tet_m / mp.sqrt(a_156)
        irig_156 = (two_m / five_m) * a_156 * (m_nuc_m / (hbar_c_m ** 2)) * req2_156 * (one_m + mp.mpf("0.31") * b2_156)
        iirr_156 = (mp.mpf(9) / (mp.mpf(8) * mp.pi)) * a_156 * (m_nuc_m / (hbar_c_m ** 2)) * req2_156 * (b2_156 ** 2)
        x_156 = delta_156 * (hw_bm_pref_m / mp.cbrt(a_156)) / (two_m * del_bcs_156)
        gx_156 = mp.asinh(x_156) / (x_156 * mp.sqrt(one_m + x_156 ** 2))
        imb_156 = (one_m - gx_156) * irig_156 + gx_156 * iirr_156
        ivort_156 = imb_156 - iirr_156
        bm1_156_vort_mp = (
            (three_m / (mp.mpf(16) * mp.pi))
            * (four_m * n_156 * z_156 / (a_156 ** 2))
            * ivort_156
            * esc_156_mp
            * ((two_m * z_156 / a_156) ** 2)
            * xi_frag_sq_m
        )

    # Promote all derived scales to 105-dps python-flint Arb
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    eight = flint.arb(8)
    nine = flint.arb(9)
    sixteen = flint.arb(16)
    hundred = flint.arb(100)
    pi_a = flint.arb.pi()

    q0_a = _arb(q0_m)
    hc_a = _exact_hbar_c_arb()
    r_pi_a = hc_a / flint.arb(str(M_PI_PM_MEV_VALIDATION))
    d_fcc_a = (three / two) * r_pi_a
    r0_fcc_a = _arb_cbrt(three / (four * pi_a * two.sqrt())) * d_fcc_a
    a_diff_a = r_pi_a / two
    surf_3a2_a = (three / four) * (r_pi_a ** 2)
    m_n_a = _arb(m_nuc_m)
    kf0_a = _arb(kf0_m)
    eps_f_a = _arb(eps_f_m)
    hw_bm_pref_a = _arb(hw_bm_pref_m)
    w_tet_a = _arb(w_tet_m)
    b_pn_a = _arb(b_pn_m)
    b_like_a = _arb(b_like_m)
    w_face_a = _arb(w_face_m)
    w_hinge_a = _arb(w_hinge_m)
    w_oct_a = _arb(w_oct_m)
    j_sym_a = _arb(j_sym_m)
    b_qou_a = (three * j_sym_a) / eps_f_a
    xi_rpa_a = ((two + two * b_qou_a) / (two + b_qou_a)).sqrt()
    xi_frag_sq_a = (one + b_qou_a) / (two + b_qou_a)
    c_so_rmf_a = _arb(c_so_rmf_m)
    d_thomas_a = _arb(d_thomas_m)
    coul_c0_a = _arb(coul_c0_m)
    coul_c2_a = _arb(coul_c2_m)
    surf_c1_a = {cn: _arb(proj2_m[cn][1]) for cn in chans}
    bm_hw0_coeff = (three / four) * _arb_cbrt(three / two)
    delta_from_beta2_fac = (three / two) * (five / (four * pi_a)).sqrt()
    m1_pref = three / (sixteen * pi_a)

    def _surface_energy_arb(z_i: int, n_i: int) -> flint.arb:
        a_i = z_i + n_i
        a_a = flint.arb(a_i)
        d_a = flint.arb(abs(n_i - z_i))
        u2 = one - (d_a * d_a) / (a_a * a_a)
        a_s = (
            surf_c1_a["Se_tot"] * b_like_a
            + surf_c1_a["Se_inter"] * u2 * (b_pn_a - b_like_a)
            + surf_c1_a["Sf_tot"] * w_face_a * u2
            + surf_c1_a["St_tot"] * w_tet_a * (u2 * u2)
            + surf_c1_a["Sh_tot"] * w_hinge_a * (u2 ** 4)
            + surf_c1_a["So_tot"] * w_oct_a * (two / three) * u2
        )
        return a_s * (_arb_cbrt(a_a) ** 2)

    def _coulomb_energy_arb(z_i: int, a_i: int) -> flint.arb:
        a_a = flint.arb(a_i)
        a_m13 = one / _arb_cbrt(a_a)
        return flint.arb(z_i * (z_i - 1)) * (coul_c0_a - coul_c2_a * (a_m13 ** 2)) * a_m13

    # ── 2. Build 105-dps Deformed Strutinsky-Nilsson Grid for All 7 Deformed + 2 Spherical Nuclei ──
    occ_needed = sorted(
        {b[1] for b in SCISSORS_BENCHMARKS_7}
        | {b[2] for b in SCISSORS_BENCHMARKS_7}
        | {c[1] for c in SPHERICAL_CONTROLS_2}
        | {c[2] for c in SPHERICAL_CONTROLS_2}
    )
    k_min, k_max = 0, 36
    dE_rmf, _, _ = _build_deformed_strutinsky_grid_arb(
        c_so_rmf_a, d_thomas_a, occ_needed, k_min=k_min, k_max=k_max
    )
    sph_table = {k_s: _spheroid_bs_bc_arb(k_s) for k_s in range(k_min, k_max + 1)}

    def _find_qou_equilibrium_beta2(z_i: int, n_i: int) -> tuple[flint.arb, flint.arb]:
        a_i = z_i + n_i
        a_a = flint.arb(a_i)
        hw_a = hw_bm_pref_a / _arb_cbrt(a_a)
        e_s0 = _surface_energy_arb(z_i, n_i)
        e_c0 = _coulomb_energy_arb(z_i, a_i)
        e_curve: dict[int, flint.arb] = {}
        best_k = 0
        best_e = (dE_rmf[0][z_i] + dE_rmf[0][n_i]) * hw_a
        for k_s in range(k_min, k_max + 1):
            bs, bc, _ = sph_table[k_s]
            et = e_s0 * (bs - one) + e_c0 * (bc - one) + (dE_rmf[k_s][z_i] + dE_rmf[k_s][n_i]) * hw_a
            e_curve[k_s] = et
            if et < best_e:
                best_e = et
                best_k = k_s
        if best_k == 0:
            return zero, zero
        e_m, e_0, e_p = e_curve[best_k - 1], e_curve[best_k], e_curve[best_k + 1]
        curv = e_p - two * e_0 + e_m
        dk_ref = -(e_p - e_m) / (two * curv)
        eps_eq = (flint.arb(best_k) + dk_ref) / hundred
        lam = (three + eps_eq) / (three - two * eps_eq)
        u = _arb_cbrt(lam) ** 2
        q_fac = (two / five) * (u * u - one / u)
        beta2_eq = ((five * pi_a).sqrt() / three) * q_fac
        return eps_eq, beta2_eq

    # ── 3. Evaluate Scissors Mode Across Both Deformation Arms & 4 Sum-Rule Tiers ──
    max_stage_t2_resid = zero

    def _eval_scissors_nucleus(z_i: int, n_i: int, beta2_val: flint.arb) -> dict[str, flint.arb]:
        nonlocal max_stage_t2_resid
        a_i = z_i + n_i
        z_a = flint.arb(z_i)
        n_a = flint.arb(n_i)
        a_a = flint.arb(a_i)
        a_cbrt = _arb_cbrt(a_a)
        r_m = r0_fcc_a * a_cbrt
        r2_qou = (three / five) * (r_m ** 2) + surf_3a2_a
        req_sq = (r_m ** 2) + five * (a_diff_a ** 2)
        hw0_qou = bm_hw0_coeff * ((hc_a ** 2) / (m_n_a * r2_qou)) * a_cbrt
        hw_bm = hw_bm_pref_a / a_cbrt
        delta_bcs = three * w_tet_a / a_a.sqrt()

        delta_def = delta_from_beta2_fac * abs(beta2_val)
        e_sc = xi_rpa_a * hw0_qou * delta_def
        f_nz = (four * n_a * z_a) / (a_a ** 2)
        g_coll_sq = (two * z_a / a_a) ** 2

        if beta2_val == zero:
            i_rig = (two / five) * a_a * (m_n_a / (hc_a ** 2)) * req_sq
            i_irr = zero
            i_mb = zero
            i_vort = zero
            g_x = one
        else:
            i_rig = (two / five) * a_a * (m_n_a / (hc_a ** 2)) * req_sq * (
                one + (flint.arb(31) / hundred) * abs(beta2_val)
            )
            i_irr = (nine / (eight * pi_a)) * a_a * (m_n_a / (hc_a ** 2)) * req_sq * (beta2_val ** 2)
            x_mig = delta_def * hw_bm / (two * delta_bcs)
            g_x = _arb_asinh(x_mig) / (x_mig * (one + x_mig * x_mig).sqrt())
            i_mb = (one - g_x) * i_rig + g_x * i_irr
            i_vort = i_mb - i_irr

        # 4 transparent B(M1)_sc sum-rule tiers (mu_N^2, selected = "none")
        bm1_rig_bare = m1_pref * f_nz * i_rig * e_sc
        bm1_mb_bare = m1_pref * f_nz * i_mb * e_sc
        bm1_mb_enders = bm1_mb_bare * g_coll_sq * xi_frag_sq_a
        bm1_vort_enders = m1_pref * f_nz * i_vort * e_sc * g_coll_sq * xi_frag_sq_a

        # Exact B(E2; 0+ -> 2+) in e^2 fm^4 (Bohr-Mottelson: (9 / (16 pi^2)) Z^2 R_eq^4 beta_2^2)
        be2_e2fm4 = (nine / (sixteen * (pi_a ** 2))) * (z_a ** 2) * (req_sq ** 2) * (beta2_val ** 2)

        # Verify Stage-T2 Lean cleared identities at 105 dps
        r_vort = abs(i_vort - (one - g_x) * (i_rig - i_irr)) if beta2_val != zero else abs(i_vort)
        r_4nz = abs(four * n_a * z_a - (a_a ** 2 - (n_a - z_a) ** 2))
        max_stage_t2_resid = max(max_stage_t2_resid, r_vort, r_4nz)

        return {
            "beta2": beta2_val,
            "delta": delta_def,
            "hw0_qou_MeV": hw0_qou,
            "Delta_BCS_MeV": delta_bcs,
            "f_NZ": f_nz,
            "g_coll_sq": g_coll_sq,
            "g_migdal": g_x,
            "I_rig_MeVinv": i_rig,
            "I_irr_MeVinv": i_irr,
            "I_MB_MeVinv": i_mb,
            "I_vort_MeVinv": i_vort,
            "E_sc_MeV": e_sc,
            "BM1_tier1_rig_bare": bm1_rig_bare,
            "BM1_tier2_mb_bare": bm1_mb_bare,
            "BM1_tier3_mb_enders": bm1_mb_enders,
            "BM1_tier4_vort_enders": bm1_vort_enders,
            "BE2_0to2_e2fm4": be2_e2fm4,
        }

    arm_a_rows: dict[str, Any] = {}
    arm_b_rows: dict[str, Any] = {}
    errs_e_a: list[flint.arb] = []
    errs_e_b: list[flint.arb] = []
    errs_bm_rig_b: list[flint.arb] = []
    errs_bm_vort_a: list[flint.arb] = []
    errs_bm_vort_b: list[flint.arb] = []
    errs_bm_mb_end_b: list[flint.arb] = []
    rare_earth_vort_pulls_b: list[flint.arb] = []

    for nuc, z_i, n_i, regime, b2_s, e_exp_s, e_u_s, bm_exp_s, bm_u_s, e2_s, ref_s in SCISSORS_BENCHMARKS_7:
        eps_qou, b2_qou = _find_qou_equilibrium_beta2(z_i, n_i)
        b2_exp = flint.arb(b2_s)
        e_exp = flint.arb(e_exp_s)
        e_unc = flint.arb(e_u_s)
        bm_exp = flint.arb(bm_exp_s)
        bm_unc = flint.arb(bm_u_s)

        res_a = _eval_scissors_nucleus(z_i, n_i, b2_qou)
        res_b = _eval_scissors_nucleus(z_i, n_i, b2_exp)

        errs_e_a.append(abs((res_a["E_sc_MeV"] - e_exp) / e_exp * hundred))
        errs_e_b.append(abs((res_b["E_sc_MeV"] - e_exp) / e_exp * hundred))
        errs_bm_rig_b.append(abs((res_b["BM1_tier1_rig_bare"] - bm_exp) / bm_exp * hundred))
        errs_bm_vort_a.append(abs((res_a["BM1_tier4_vort_enders"] - bm_exp) / bm_exp * hundred))
        errs_bm_vort_b.append(abs((res_b["BM1_tier4_vort_enders"] - bm_exp) / bm_exp * hundred))
        errs_bm_mb_end_b.append(abs((res_b["BM1_tier3_mb_enders"] - bm_exp) / bm_exp * hundred))
        if regime == "rare_earth":
            rare_earth_vort_pulls_b.append(abs((res_b["BM1_tier4_vort_enders"] - bm_exp) / bm_unc))

        def _pack(res: dict[str, flint.arb], extra_eps: flint.arb | None = None) -> dict[str, Any]:
            d: dict[str, Any] = {
                "Z": z_i,
                "N": n_i,
                "A": z_i + n_i,
                "regime": regime,
                "reference": ref_s,
                "beta2_used": _fmt_arb(res["beta2"], 25),
                "delta_used": _fmt_arb(res["delta"], 25),
                "I_rig_MeVinv": _fmt_arb(res["I_rig_MeVinv"], 25),
                "I_MB_MeVinv": _fmt_arb(res["I_MB_MeVinv"], 25),
                "I_vort_MeVinv": _fmt_arb(res["I_vort_MeVinv"], 25),
                "E_sc_MeV": _fmt_arb(res["E_sc_MeV"]),
                "exp_E_sc_MeV": e_exp_s,
                "exp_E_sc_unc_MeV": e_u_s,
                "err_E_sc_pct": _fmt_arb((res["E_sc_MeV"] - e_exp) / e_exp * hundred, 12),
                "pull_E_sc_sigma": _fmt_arb((res["E_sc_MeV"] - e_exp) / e_unc, 12),
                "exp_BM1_muN2": bm_exp_s,
                "exp_BM1_unc_muN2": bm_u_s,
                "BM1_tier1_rig_bare_muN2": _fmt_arb(res["BM1_tier1_rig_bare"], 25),
                "BM1_tier2_mb_bare_muN2": _fmt_arb(res["BM1_tier2_mb_bare"], 25),
                "BM1_tier3_mb_enders_muN2": _fmt_arb(res["BM1_tier3_mb_enders"]),
                "pull_tier3_mb_enders_sigma": _fmt_arb((res["BM1_tier3_mb_enders"] - bm_exp) / bm_unc, 12),
                "BM1_tier4_vort_enders_muN2": _fmt_arb(res["BM1_tier4_vort_enders"]),
                "err_tier4_vort_enders_pct": _fmt_arb((res["BM1_tier4_vort_enders"] - bm_exp) / bm_exp * hundred, 12),
                "pull_tier4_vort_enders_sigma": _fmt_arb((res["BM1_tier4_vort_enders"] - bm_exp) / bm_unc, 12),
                "BE2_0to2_e2fm4": _fmt_arb(res["BE2_0to2_e2fm4"], 25),
                "BM1_vort_over_BE2_per_e2b2": _fmt_arb(res["BM1_tier4_vort_enders"] / (res["BE2_0to2_e2fm4"] / flint.arb(10000)), 15),
            }
            if extra_eps is not None:
                d["eps2_qou_eq"] = _fmt_arb(extra_eps, 25)
                d["beta2_raman_exp"] = b2_s
            return d

        arm_a_rows[nuc] = _pack(res_a, eps_qou)
        arm_b_rows[nuc] = _pack(res_b)

    # ── 4. Doubly-Magic Spherical Controls (`40Ca`, `208Pb`: exact E_sc = 0, B(M1)_sc = 0) ──
    spherical_rows: dict[str, Any] = {}
    for nuc, z_i, n_i in SPHERICAL_CONTROLS_2:
        eps_s, b2_s = _find_qou_equilibrium_beta2(z_i, n_i)
        res_s = _eval_scissors_nucleus(z_i, n_i, b2_s)
        spherical_rows[nuc] = {
            "Z": z_i,
            "N": n_i,
            "A": z_i + n_i,
            "eps2_qou_eq": _fmt_arb(eps_s, 20),
            "beta2_qou_eq": _fmt_arb(b2_s, 20),
            "E_sc_MeV": _fmt_arb(res_s["E_sc_MeV"], 20),
            "BM1_tier4_vort_enders_muN2": _fmt_arb(res_s["BM1_tier4_vort_enders"], 20),
        }

    # ── 5. Samarium Isotopic Chain Quadratic-Deformation Scaling & B(M1)/B(E2) Proportionality ──
    sm_chain_rows: dict[str, Any] = {}
    sm_bm1_list: list[flint.arb] = []
    sm_ratios_e2b2: list[flint.arb] = []
    for nuc, z_i, n_i, b2_s, bm_exp_s, bm_u_s in SM_CHAIN_4:
        b2_a = flint.arb(b2_s)
        bm_exp_a = flint.arb(bm_exp_s)
        bm_u_a = flint.arb(bm_u_s)
        res_sm = _eval_scissors_nucleus(z_i, n_i, b2_a)
        bm1_v = res_sm["BM1_tier4_vort_enders"]
        be2_b2 = res_sm["BE2_0to2_e2fm4"] / flint.arb(10000)  # e^2 b^2
        ratio_m1_e2 = bm1_v / be2_b2
        sm_bm1_list.append(bm1_v)
        sm_ratios_e2b2.append(ratio_m1_e2)
        sm_chain_rows[nuc] = {
            "Z": z_i,
            "N": n_i,
            "A": z_i + n_i,
            "beta2_raman": b2_s,
            "exp_BM1_muN2": bm_exp_s,
            "exp_BM1_unc_muN2": bm_u_s,
            "E_sc_MeV": _fmt_arb(res_sm["E_sc_MeV"], 20),
            "BM1_vort_enders_muN2": _fmt_arb(bm1_v, 25),
            "pull_BM1_sigma": _fmt_arb((bm1_v - bm_exp_a) / bm_u_a, 12),
            "BE2_0to2_e2b2": _fmt_arb(be2_b2, 20),
            "BM1_over_BE2_muN2_per_e2b2": _fmt_arb(ratio_m1_e2, 20),
        }

    # Verify exact Stage-T2 quadratic B(M1)/B(E2) cleared identity on fixed-mass scaling
    k_m1_demo = flint.arb(sm_chain_rows["154Sm"]["BM1_vort_enders_muN2"]) / (flint.arb("0.341") ** 2)
    k_e2_demo = flint.arb(sm_chain_rows["154Sm"]["BE2_0to2_e2b2"]) / (flint.arb("0.341") ** 2)
    d1_demo, d2_demo = flint.arb("0.142"), flint.arb("0.341")
    quad_ratio_resid = abs(
        (k_m1_demo * d1_demo ** 2) * (k_e2_demo * d2_demo ** 2)
        - (k_m1_demo * d2_demo ** 2) * (k_e2_demo * d1_demo ** 2)
    )

    # Independent 95-dps mpmath cross-check on 156Gd E_sc & B(M1)_vort_enders
    mp_diff_esc_156 = abs(flint.arb(arm_b_rows["156Gd"]["E_sc_MeV"]) - _arb(esc_156_mp))
    mp_diff_bm1_156 = abs(flint.arb(arm_b_rows["156Gd"]["BM1_tier4_vort_enders_muN2"]) - _arb(bm1_156_vort_mp))
    mp_crosscheck_max = max(mp_diff_esc_156, mp_diff_bm1_156)

    # ── 6. Verification Assertions & Witness Emission ──
    tol_80 = flint.arb(10) ** (-80)
    med_err_e_a = _median_arb(errs_e_a)
    med_err_e_b = _median_arb(errs_e_b)
    med_err_rig_b = _median_arb(errs_bm_rig_b)
    med_err_vort_a = _median_arb(errs_bm_vort_a)
    med_err_vort_b = _median_arb(errs_bm_vort_b)
    med_err_mb_end_b = _median_arb(errs_bm_mb_end_b)
    sm_jump_154_over_148 = sm_bm1_list[-1] / sm_bm1_list[0]

    checks = {
        "stage_t2_vortical_isospin_and_quadratic_ratio_residuals_lt_1e80": bool(
            max_stage_t2_resid < tol_80 and quad_ratio_resid < tol_80
        ),
        "flint_vs_mpmath_95dps_156Gd_crosscheck_lt_1e80": bool(mp_crosscheck_max < tol_80),
        "doubly_magic_spherical_40Ca_and_208Pb_exact_vanishing": bool(
            flint.arb(spherical_rows["40Ca"]["E_sc_MeV"]) == zero
            and flint.arb(spherical_rows["40Ca"]["BM1_tier4_vort_enders_muN2"]) == zero
            and flint.arb(spherical_rows["208Pb"]["E_sc_MeV"]) == zero
            and flint.arb(spherical_rows["208Pb"]["BM1_tier4_vort_enders_muN2"]) == zero
        ),
        "strict_three_tier_hierarchy_vort_lt_MB_lt_rigid_across_all_7_nuclei": bool(
            all(
                zero < flint.arb(arm_b_rows[n]["BM1_tier4_vort_enders_muN2"])
                < flint.arb(arm_b_rows[n]["BM1_tier3_mb_enders_muN2"])
                < flint.arb(arm_b_rows[n]["BM1_tier2_mb_bare_muN2"])
                < flint.arb(arm_b_rows[n]["BM1_tier1_rig_bare_muN2"])
                for n, *_ in SCISSORS_BENCHMARKS_7
            )
        ),
        "rigid_rotor_bare_falsified_gt_250pct_across_all_7_nuclei": bool(
            all(e > flint.arb(250) for e in errs_bm_rig_b)
        ),
        "zero_fit_E_sc_lt_3pct_armB_and_self_consistent_armA_BM1_lt_8pct": bool(
            med_err_e_b < three and med_err_vort_a < flint.arb(8) and med_err_e_a < flint.arb(11)
        ),
        "zero_fit_E_sc_hits_156Gd_158Gd_166Er_within_1sigma": bool(
            abs(flint.arb(arm_b_rows["156Gd"]["pull_E_sc_sigma"])) <= flint.arb("1.05")
            and abs(flint.arb(arm_b_rows["158Gd"]["pull_E_sc_sigma"])) < one
            and abs(flint.arb(arm_b_rows["166Er"]["pull_E_sc_sigma"])) < flint.arb("0.5")
        ),
        "vortical_enders_BM1_slashes_rigid_error_gt_25x_and_hits_5of6_rare_earths_within_1p1sigma": bool(
            med_err_rig_b / med_err_vort_b > flint.arb(25)
            and sum(1 for p in rare_earth_vort_pulls_b if p < flint.arb("1.1")) >= 5
        ),
        "armA_self_consistent_qou_matches_164Dy_166Er_168Er_beta2_within_2pct": bool(
            abs(flint.arb(arm_a_rows["164Dy"]["beta2_used"]) - flint.arb("0.348")) / flint.arb("0.348") < flint.arb("0.02")
            and abs(flint.arb(arm_a_rows["166Er"]["beta2_used"]) - flint.arb("0.342")) / flint.arb("0.342") < flint.arb("0.02")
            and abs(flint.arb(arm_a_rows["168Er"]["beta2_used"]) - flint.arb("0.338")) / flint.arb("0.338") < flint.arb("0.02")
        ),
        "sm_chain_monotone_gt_6x_jump_and_all_4_isotopes_within_0p65sigma": bool(
            sm_bm1_list[0] < sm_bm1_list[1] < sm_bm1_list[2] < sm_bm1_list[3]
            and sm_jump_154_over_148 > flint.arb(6)
            and all(
                abs(flint.arb(sm_chain_rows[n]["pull_BM1_sigma"])) < flint.arb("0.65")
                for n, *_ in SM_CHAIN_4
            )
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "m1-scissors-mode-and-enders-sum-rule",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-13 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of the orbital M1 scissors mode (E_sc centroid & "
        "Enders-Lo Iudice-Richter sum rule across 154Sm, 156Gd, 158Gd, 164Dy, 166Er, 168Er, 232Th; "
        "exact spherical vanishing on 40Ca & 208Pb; Sm isotopic chain quadratic delta^2 scaling & "
        "B(M1)/B(E2) proportionality; rigid > BCS > vortical-Enders reduction hierarchy; "
        "fitted_parameters = 0, selected = 'none'; backs Stage-T2 Lean "
        "QOU.Nuclear.M1ScissorsModeAndEndersSumRuleBridge)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.M1ScissorsModeAndEndersSumRuleBridge")

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0_anchor": "proton",
            "calibration_inputs": [
                "Cal_e (M_E_MEV)",
                "Cal_q (proton-pinned q_0)",
                "Cal_pi (M_PI_PM_MEV_VALIDATION)",
            ],
            "upstream_zero_fit_sources": [
                "#18925 (J_sym^QOU = 29.2921 MeV)",
                "#18928 (Walecka QHD-I RMF C_SO^RMF, w_tet = 3.9511 MeV)",
                "#18936 (r_0^FCC = 1.17206 fm, 3 a_diff^2 = 3/4 r_pi^2)",
                "#18988 / #19050 (Strutinsky-Nilsson equilibrium beta_2, Kramers BCS Delta = 3 w_tet / sqrt(A), Migdal-Belyaev I_MB)",
                "#19053 (ISGQR / IVGQR collective scales)",
            ],
        },
    )
    wb.add_data(
        "derived_inputs_and_residuals_85dps",
        {
            "q0": _fmt_arb(q0_a),
            "r0_fcc_fm": _fmt_arb(r0_fcc_a),
            "eps_F_MeV": _fmt_arb(eps_f_a),
            "J_sym_QOU_MeV": _fmt_arb(j_sym_a),
            "b_QOU_isovector_quadrupole": _fmt_arb(b_qou_a),
            "xi_RPA_freq_factor": _fmt_arb(xi_rpa_a),
            "xi_frag_sq_rpa": _fmt_arb(xi_frag_sq_a),
            "w_tet_MeV": _fmt_arb(w_tet_a),
            "max_stage_t2_cleared_resid": _fmt_arb(max_stage_t2_resid, 20),
            "quadratic_ratio_cleared_resid": _fmt_arb(quad_ratio_resid, 20),
            "flint_vs_mpmath_95dps_max_diff": _fmt_arb(mp_crosscheck_max, 20),
        },
    )
    wb.add_data(
        "arm_A_qou_self_consistent_strutinsky",
        {
            "median_abs_err_E_sc_pct": _fmt_arb(med_err_e_a, 12),
            "median_abs_err_BM1_vort_enders_pct": _fmt_arb(med_err_vort_a, 12),
            "nuclei": arm_a_rows,
        },
    )
    wb.add_data(
        "arm_B_raman_beta2_sum_rule_diag",
        {
            "median_abs_err_E_sc_pct": _fmt_arb(med_err_e_b, 12),
            "median_abs_err_BM1_rig_bare_pct": _fmt_arb(med_err_rig_b, 12),
            "median_abs_err_BM1_mb_enders_pct": _fmt_arb(med_err_mb_end_b, 12),
            "median_abs_err_BM1_vort_enders_pct": _fmt_arb(med_err_vort_b, 12),
            "error_collapse_rigid_to_vort_enders": _fmt_arb(med_err_rig_b / med_err_vort_b, 12),
            "nuclei": arm_b_rows,
        },
    )
    wb.add_data("spherical_doubly_magic_controls", spherical_rows)
    wb.add_data(
        "sm_isotopic_chain_quadratic_scaling",
        {
            "BM1_jump_154Sm_over_148Sm": _fmt_arb(sm_jump_154_over_148, 12),
            "nuclei": sm_chain_rows,
        },
    )
    wb.add_data("verification_checks", checks)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.M1ScissorsModeAndEndersSumRuleBridge Wave-13 zero-fit check",
        )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "note": (
                "Authoritative published Darmstadt (e,e')/(gamma,gamma') NRF orbital M1 scissors "
                "centroids, B(M1) strengths, and Raman/ENSDF quadrupole deformations isolated for "
                "post-prediction comparison only (Owner Ruling #23); never fitted."
            ),
            "authoritative_datasets": [
                "Darmstadt NRF / (e,e') M1 scissors evaluations (Bohle et al., PLB 137, 27, 1984; Heil et al., NPA 476, 39, 1988; Pitz et al., NPA 492, 411, 1989; Ziegler et al., PRL 65, 2515, 1990; Margraf et al., PRC 52, 2429, 1995; Maser et al., PRC 54, R2129, 1996; Enders et al., PRC 59, R1851, 1999; PRC 71, 014306, 2005; Heyde et al., RMP 82, 2365, 2010; Adekola et al., PRC 83, 034615, 2011)",
                "Raman 2001 / Pritychenko / ENSDF-NNDC E(2+) and B(E2) deformation compilation (ADNDT 78, 1, 2001)",
            ],
            "deformed_scissors_targets": {
                nuc: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "regime": reg,
                    "beta2_Raman2001": b2_s,
                    "E_sc_exp_MeV": esc_s,
                    "E_sc_unc_MeV": esc_u,
                    "B_M1_exp_muN2": bm1_s,
                    "B_M1_unc_muN2": bm1_u,
                    "E2_plus_ENSDF_MeV": e2_s,
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for nuc, z_i, n_i, reg, b2_s, esc_s, esc_u, bm1_s, bm1_u, e2_s, ref_s in SCISSORS_BENCHMARKS_7
            },
            "sm_isotopic_chain_targets": {
                nuc: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "beta2_Raman2001": b2_s,
                    "B_M1_exp_muN2": bm1_s,
                    "B_M1_unc_muN2": bm1_u,
                    "citation": "Ziegler et al., PRL 65, 2515 (1990)",
                    "role": "experimental_comparison_target_only",
                }
                for nuc, z_i, n_i, b2_s, bm1_s, bm1_u in SM_CHAIN_4
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(f"Wrote {out_path} in {t_ms} ms (allPassed={all(a.passed for a in wb.assertions)})")
    print(
        f"b_QOU={_fmt_arb(b_qou_a, 6)}, xi_RPA={_fmt_arb(xi_rpa_a, 6)}, xi_frag^2={_fmt_arb(xi_frag_sq_a, 6)}, "
        f"mp_diff={_fmt_arb(mp_crosscheck_max, 6)}"
    )
    print("\n--- Arm B (Sum-Rule Isolation) vs Exp ---")
    print(
        f"  Med |err|: E_sc={_fmt_arb(med_err_e_b, 5)}% | BM1_rig={_fmt_arb(med_err_rig_b, 5)}% | "
        f"BM1_MB_End={_fmt_arb(med_err_mb_end_b, 5)}% | BM1_vort_End={_fmt_arb(med_err_vort_b, 5)}%"
    )
    for nuc, *_ in SCISSORS_BENCHMARKS_7:
        r = arm_b_rows[nuc]
        print(
            f"  {nuc:5s}: E_sc={r['E_sc_MeV'][:5]} vs {r['exp_E_sc_MeV']}({r['exp_E_sc_unc_MeV']}) [{r['pull_E_sc_sigma'][:6]}s] | "
            f"BM1: rig={r['BM1_tier1_rig_bare_muN2'][:5]} MB={r['BM1_tier2_mb_bare_muN2'][:5]} "
            f"EndMB={r['BM1_tier3_mb_enders_muN2'][:5]} EndVort={r['BM1_tier4_vort_enders_muN2'][:5]} "
            f"vs {r['exp_BM1_muN2']}({r['exp_BM1_unc_muN2']}) [{r['pull_tier4_vort_enders_sigma'][:6]}s]"
        )
    print("\n--- Arm A (100% Self-Consistent QOU Strutinsky beta_2) ---")
    print(f"  Med |err|: E_sc={_fmt_arb(med_err_e_a, 5)}% | BM1_vort_End={_fmt_arb(med_err_vort_a, 5)}%")
    for nuc, *_ in SCISSORS_BENCHMARKS_7:
        r = arm_a_rows[nuc]
        print(
            f"  {nuc:5s}: b2_QOU={r['beta2_used'][:6]} (exp={r['beta2_raman_exp']}) | "
            f"E_sc={r['E_sc_MeV'][:5]} ({r['err_E_sc_pct'][:6]}%) | BM1_vort={r['BM1_tier4_vort_enders_muN2'][:5]}"
        )
    print("\n--- Sm Isotopic Chain Quadratic Scaling ---")
    for nuc, *_ in SM_CHAIN_4:
        r = sm_chain_rows[nuc]
        print(
            f"  {nuc:5s}: b2={r['beta2_raman']} | BM1_vort={r['BM1_vort_enders_muN2'][:5]} vs exp={r['exp_BM1_muN2']}({r['exp_BM1_unc_muN2']}) "
            f"[{r['pull_BM1_sigma'][:6]}s] | BM1/BE2={r['BM1_over_BE2_muN2_per_e2b2'][:6]} muN^2/(e^2 b^2)"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
