#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps python-flint arb + 115-dps mpmath + exact SymPy certification of Active Root N28 inhomogeneous linearized graviton dispersion, tensor speed c_T vs GW170817, Woronowicz pivotal birefringence falsification, and N64 A4* UV scale-suppression closure.
"""
n28_linearized_graviton_dispersion_and_ct_probe.py — 115/85-dps dual-engine witness producer
backing Stage-T2 Lean module `QOU/StandardModel/N28LinearizedGravitonDispersionAndCtBridge.lean`.

Certifies the inhomogeneous linearized tensor-perturbation sector of active top-level N-table root
`N28` (`conj:variational-einstein-yang-mills`) on QOU's 4D Lorentzian product `R_t x SU_q(2)`:

1. **Exact TT-Gauge Polarization & Woronowicz Pivotal Scalar-Breathing Mixing:**
   - Explicit 3x3 symmetric spatial perturbation `h_{ij}` collapses under transversality + classical
     tracelessness to 2 radiative polarizations `(h_+, h_x)` with orthogonal Frobenius norm
     `2(h_+^2 + h_x^2)` (zero scalar breathing mode, zero vector shear modes).
   - Under Woronowicz's spatial pivotal matrix `K_sp = diag(q^2, 1, q^-2)`, classically TT `h_+`
     along `e_0` carries nonzero `K`-trace `q^2 - q^-2 = [2]_q h` (`tr_K(h_x) = 0`), while
     enforcing `K`-tracelessness injects a `-20.91%` scalar breathing trace at proton-pinned `q_0`.
2. **Single- vs Double-Pivotal Birefringence & Bare-`K_V` GW170817 Falsification:**
   - Single-pivotal `tr(K_sp h^2)` preserves `h_+ <-> h_x` degeneracy on all 3 axes while splitting
     axes strictly (`1 + q^-2 < q^2 + q^-2 < q^2 + 1`).
   - Double-pivotal `tr(K_sp h K_sp h)` induces exact `N32`-deck-even polarization birefringence on
     all 3 axes (`1 + H/2` along `e_+/-`, `1 + 2H + H^2/2` along `e_0`).
   - Unscreened macroscopic `K_V` at `q_0` (`H_0 = 0.043706...`) shifts `c_T - 1` by `7.26e-3`
     (isotropic `H_0/3`) and `1.09% - 4.33%` (birefringence), exceeding GW170817 (`|c_T - 1| < 3e-15`)
     by `> 2.4e12x` to `1.4e13x`!
3. **Woronowicz-Isotropic Central-Metric Lichnerowicz Dispersion (`Pal` vs `HS` vs `BM`):**
   - Exact leading `O(k^2)` tensor speed `c_{T,+}^2 = c_{T,x}^2 = 1` identically (zero birefringence),
     with exact IR Lichnerowicz curvature ordering `k_BM < k_HS < k_Pal < 1` for all `H > 0`.
   - Only `nabla_Pal` guarantees permanent non-tachyonic subluminal group velocity (`0 < k_Pal < 1`
     for all `H > 0`), whereas `nabla_BM` turns tachyonic at `H > sqrt(2) - 1` and `nabla_HS` at
     `H > sqrt(2)`.
4. **`N64` `A_4*` Lattice UV Dispersion Envelope & Macroscopic Scale-Suppression Closure:**
   - Universal sharp `A_4*` UV dispersion envelope `delta c_T^2 / (ak)^2 in [-13/120, -7/180]`
     (strictly subluminal in every direction, directional spread `5/72`).
   - Evaluated across GW170817 (`f = 100 Hz`), LISA (`1e-3 Hz`), and PTA (`1e-8 Hz`) for BOTH
     pure-QOU `N47` nuclear spacing `a_nuc = hbar*c / (2 m_pi)` (`~1e-43` at GW170817, 28 decades
     below bound) and comparison-boundary CODATA 2022 Planck length (`~6e-83`, 67 decades below!).

Strict anti-fit & honesty contract:
  - `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`.
  - `N28` remains honestly OPEN (continuum central-metric soldering premise isolated in `§3b-cond`).
  - All external measurements strictly isolated in `comparison_boundary_experimental`.

Measured inputs: the physical suppression factors use the measured pion mass (CAL-3), the
CODATA Planck length, the Planck 2018 Hubble radius and the observing frequencies of
GW170817, LISA and PTA. The dimensionless dispersion coefficients use none of these.
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 115
WORK_DPS = 115
OUT_DPS = 85

# Pure-QOU calibration constants (`Cal_pi` + exact SI 2019 definitions for unit conversion only)
QOU_SI_AND_CAL_PI: dict[str, str] = {
    "c_si_m_per_s": "299792458",
    "hbar_c_MeV_fm_exact_si2019": "197.326980459302465827251579538410234824417159044181939382163222742388673099242429211610",
    "cal_pi_m_pi_charged_MeV": "139.57039",
}

# Gold-Standard comparison-only experimental benchmarks (NEVER fitted or fed into QOU derivations)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "gw170817_cT_minus_1_lower": "-3e-15",
    "gw170817_cT_minus_1_upper": "7e-16",
    "gw170817_abs_cT_minus_1_conservative_bound": "3e-15",
    "gw170817_reference_freq_Hz": "100",
    "lisa_reference_freq_Hz": "1e-3",
    "pta_reference_freq_Hz": "1e-8",
    "codata2022_planck_length_m": "1.616255e-35",
    "codata2022_planck_length_unc_m": "0.000018e-35",
    "planck2018_hubble_radius_m": "1.3724e26",
    "citations": [
        "LIGO Scientific, Virgo, Fermi-GBM, and INTEGRAL Collaborations (Abbott et al., Astrophys. J. Lett. 848 (2017) L13): -3e-15 <= (v_g - c)/c <= +7e-16 from GW170817 / GRB 170817A.",
        "LIGO Scientific, Virgo, and KAGRA Collaborations (Abbott et al., Phys. Rev. D 103 (2021) 122002; arXiv:2112.06861): GWTC-2 / GWTC-3 graviton dispersion and pure-tensor polarization tests.",
        "Amaro-Seoane et al. (2017), Laser Interferometer Space Antenna (arXiv:1702.00786): millihertz gravitational-wave band (f ~ 1e-3 Hz).",
        "NANOGrav Collaboration (Agazie et al., Astrophys. J. Lett. 951 (2023) L8): nanohertz pulsar-timing array band (f ~ 1e-8 Hz).",
        "CODATA 2022 (Mohr et al., Rev. Mod. Phys. 97 (2025) 025002): Planck length ell_Pl = 1.616255(18)e-35 m (cited strictly for scale comparison; F26 gravitational coupling remains open).",
        "Planck 2018 (Aghanim et al., Astron. Astrophys. 641 (2020) A6): Hubble length c/H_0 = 1.3724e26 m (H_0 = 67.4 km/s/Mpc).",
    ],
}


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.mid().str(digits, radius=False)


def _fmt_mp(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(x, digits)


def _sympy_exact_stage_t2() -> dict[str, str]:
    """Exact SymPy symbolic verification of all 18 Stage-T2 matrix & polynomial identities."""
    q, H, a, k = sp.symbols("q H a k")
    h11, h22, h33, h12, h13, h23 = sp.symbols("h11 h22 h33 h12 h13 h23")
    n1, n2, n3 = sp.symbols("n1 n2 n3")
    k1, k2, k3, k4, k5 = sp.symbols("k1 k2 k3 k4 k5")
    qi = sp.Integer(1) / q
    H_expr = (q - qi) ** 2

    Ksp = sp.diag(q**2, sp.Integer(1), qi**2)
    h_mat = sp.Matrix([[h11, h12, h13], [h12, h22, h23], [h13, h23, h33]])
    h_tt3 = h_mat.subs({h13: 0, h23: 0, h33: 0, h22: -h11})

    hp1 = sp.Matrix([[0, 0, 0], [0, 1, 0], [0, 0, -1]])
    hx1 = sp.Matrix([[0, 0, 0], [0, 0, 1], [0, 1, 0]])
    hp2 = sp.Matrix([[1, 0, 0], [0, 0, 0], [0, 0, -1]])
    hx2 = sp.Matrix([[0, 0, 1], [0, 0, 0], [1, 0, 0]])
    hp3 = sp.Matrix([[1, 0, 0], [0, -1, 0], [0, 0, 0]])
    hx3 = sp.Matrix([[0, 1, 0], [1, 0, 0], [0, 0, 0]])

    # Exact Lichnerowicz spatial curvatures
    palDen = H**2 + 3 * H + 4
    kPalNum = 2 * (H + 2) ** 3
    kHSNum2 = 2 - H**2
    kBMNum = -2 * (H + 1) * (H**2 + 2 * H - 1)
    kPivPalNum3 = (H + 3) * kPalNum

    # Exact A4* discrete Laplacian Taylor expansion to O(a^2)
    eps = sp.symbols("eps")
    lap_a4s = sum(
        4 * sp.sin(sp.sqrt(2) * eps * ki / 2) ** 2 for ki in (k1, k2, k3, k4, k5)
    ) / (2 * eps**2)
    lap_series = sp.series(lap_a4s, eps, 0, 4).removeO()
    S2_sym = k1**2 + k2**2 + k3**2 + k4**2 + k5**2
    I4_sym = k1**4 + k2**4 + k3**4 + k4**4 + k5**4

    defects = {
        "tt_gauge_frobenius_2pol_defect": str(
            sp.simplify(sp.trace(h_tt3 * h_tt3) - 2 * (h11**2 + h12**2))
        ),
        "pivotal_trace_hplus_axis2_defect": str(
            sp.simplify(sp.trace(Ksp * hp2) - (q + qi) * (q - qi))
        ),
        "pivotal_trace_hcross_axis2_defect": str(sp.simplify(sp.trace(Ksp * hx2))),
        "pivotal_breathing_mixing_identity_defect": str(
            sp.simplify(
                (q**2 + qi**2) * (h11 + h33) + (q**2 - qi**2) * (h11 - h33)
            ).subs(h33, -(q**4) * h11)
        ),
        "single_pivotal_degeneracy_axis1_defect": str(
            sp.simplify(sp.trace(Ksp * hp1 * hp1) - sp.trace(Ksp * hx1 * hx1))
        ),
        "single_pivotal_degeneracy_axis2_defect": str(
            sp.simplify(sp.trace(Ksp * hp2 * hp2) - sp.trace(Ksp * hx2 * hx2))
        ),
        "single_pivotal_degeneracy_axis3_defect": str(
            sp.simplify(sp.trace(Ksp * hp3 * hp3) - sp.trace(Ksp * hx3 * hx3))
        ),
        "double_pivotal_biref_ratio_axis1_defect": str(
            sp.simplify(
                2 * sp.trace(Ksp * hp1 * Ksp * hp1)
                - (H_expr + 2) * sp.trace(Ksp * hx1 * Ksp * hx1)
            )
        ),
        "double_pivotal_biref_ratio_axis3_defect": str(
            sp.simplify(
                2 * sp.trace(Ksp * hp3 * Ksp * hp3)
                - (H_expr + 2) * sp.trace(Ksp * hx3 * Ksp * hx3)
            )
        ),
        "double_pivotal_biref_ratio_axis2_defect": str(
            sp.simplify(
                2 * sp.trace(Ksp * hp2 * Ksp * hp2)
                - (H_expr**2 + 4 * H_expr + 2) * sp.trace(Ksp * hx2 * Ksp * hx2)
            )
        ),
        "double_pivotal_gap_axis2_defect": str(
            sp.simplify(
                sp.trace(Ksp * hp2 * Ksp * hp2)
                - sp.trace(Ksp * hx2 * Ksp * hx2)
                - H_expr * (H_expr + 4)
            )
        ),
        "directional_pivotal_mean_and_spread_defect": str(
            sp.simplify(
                ((q**2 + 1 + qi**2 - 3) - H_expr) ** 2
                + ((q**2 - qi**2) ** 2 - H_expr * (H_expr + 4)) ** 2
            )
        ),
        "lichnerowicz_1_minus_kPal_defect": str(
            sp.expand((palDen**2 - kPalNum) - H**2 * (H**2 + 4 * H + 5))
        ),
        "lichnerowicz_1_minus_kBM_defect": str(
            sp.expand(((H + 2) - kBMNum) - H * (2 * H**2 + 6 * H + 3))
        ),
        "lichnerowicz_kPal_minus_kHS_defect": str(
            sp.expand(
                (2 * kPalNum - palDen**2 * kHSNum2)
                - H**2 * (H + 1) ** 2 * (H**2 + 4 * H + 6)
            )
        ),
        "lichnerowicz_kHS_minus_kBM_defect": str(
            sp.expand(((H + 2) * kHSNum2 - 2 * kBMNum) - H * (3 * H**2 + 10 * H + 6))
        ),
        "lichnerowicz_kpiv_pal_boost_defect": str(
            sp.expand((kPivPalNum3 - 3 * palDen**2) - H * (16 + 9 * H - H**3))
        ),
        "a4star_discrete_laplacian_o_a2_defect": str(
            sp.expand(lap_series - (S2_sym - (eps**2 / sp.Integer(6)) * I4_sym))
        ),
    }
    return defects


def _compute_flint_core(q0_str: str) -> dict[str, flint.arb]:
    """Primary 115-dps python-flint arb ball-arithmetic evaluation of all N28 graviton quantities."""
    flint.ctx.dps = FLINT_DPS
    q = flint.arb(q0_str)
    qi = flint.arb(1) / q
    h = q - qi
    H = h**2
    Q_gap = (q - flint.arb(1)) ** 2 * qi
    pi = flint.arb.pi()

    # Lichnerowicz normalized spatial 3-slice curvatures k_eff(H) = -r_sp(H)
    pal_den = H**2 + flint.arb(3) * H + flint.arb(4)
    k_pal = flint.arb(2) * (H + flint.arb(2)) ** 3 / (pal_den**2)
    k_hs = (flint.arb(2) - H**2) / flint.arb(2)
    k_bm = -flint.arb(2) * (H + flint.arb(1)) * (H**2 + flint.arb(2) * H - flint.arb(1)) / (H + flint.arb(2))
    k_piv_pal = (H + flint.arb(3)) * k_pal / flint.arb(3)
    k_piv_hs = (H + flint.arb(3)) * k_hs / flint.arb(3)
    k_piv_bm = (H + flint.arb(3)) * k_bm / flint.arb(3)

    # Exact tachyonic sign-flip thresholds in H
    h_flip_hs = flint.arb(2).sqrt()
    h_flip_bm = flint.arb(2).sqrt() - flint.arb(1)

    # Woronowicz pivotal K_V bare macroscopic speed shifts & birefringence
    cT_piv_avg_sq = flint.arb(1) + H / flint.arb(3)
    cT_piv_avg = cT_piv_avg_sq.sqrt()
    dcT_piv_avg = cT_piv_avg - flint.arb(1)

    cT_axis_plus = q
    cT_axis_zero = flint.arb(1)
    cT_axis_minus = qi
    dcT_axis_spread = cT_axis_plus - cT_axis_minus  # = h

    biref_ratio_sq_ax13 = (H + flint.arb(2)) / flint.arb(2)
    biref_ratio_ax13 = biref_ratio_sq_ax13.sqrt()
    dcT_biref_ax13 = biref_ratio_ax13 - flint.arb(1)

    biref_ratio_sq_ax2 = (H**2 + flint.arb(4) * H + flint.arb(2)) / flint.arb(2)
    biref_ratio_ax2 = biref_ratio_sq_ax2.sqrt()
    dcT_biref_ax2 = biref_ratio_ax2 - flint.arb(1)

    breathing_mix_ax2 = (q**2 - qi**2) / (q**2 + qi**2)

    # GW170817 upper bound & bare-K_V exclusion factors
    gw_bound = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["gw170817_abs_cT_minus_1_conservative_bound"])
    excl_piv_avg = dcT_piv_avg / gw_bound
    excl_biref_ax13 = dcT_biref_ax13 / gw_bound
    excl_biref_ax2 = dcT_biref_ax2 / gw_bound
    excl_axis_spread = dcT_axis_spread / gw_bound

    # Model-independent GW170817 upper bounds on macroscopic H_eff(lambda_GW)
    # Isotropic H/3 channel: sqrt(1 + H_eff/3) - 1 < 3e-15 => H_eff < 3*((1+3e-15)^2 - 1)
    heff_bound_iso = flint.arb(3) * ((flint.arb(1) + gw_bound) ** 2 - flint.arb(1))
    # Double-pivotal axis-1/3 channel: sqrt(1 + H_eff/2) - 1 < 3e-15 => H_eff < 2*((1+3e-15)^2 - 1)
    heff_bound_biref = flint.arb(2) * ((flint.arb(1) + gw_bound) ** 2 - flint.arb(1))
    heff_suppression_req = heff_bound_biref / H

    # Pure-QOU N47 nuclear spacing a_nuc = lambda_bar_pi / 2 = hbar*c / (2 m_pi)
    c_si = flint.arb(QOU_SI_AND_CAL_PI["c_si_m_per_s"])
    hbar_c_MeV_fm = flint.arb(QOU_SI_AND_CAL_PI["hbar_c_MeV_fm_exact_si2019"])
    m_pi_MeV = flint.arb(QOU_SI_AND_CAL_PI["cal_pi_m_pi_charged_MeV"])
    lambda_bar_pi_m = (hbar_c_MeV_fm / m_pi_MeV) * flint.arb("1e-15")
    a_nuc_m = lambda_bar_pi_m / flint.arb(2)

    # Comparison-boundary Planck length & Hubble radius
    a_pl_m = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_planck_length_m"])
    R_H_m = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["planck2018_hubble_radius_m"])

    # Wavelengths for GW170817 (100 Hz), LISA (1e-3 Hz), PTA (1e-8 Hz)
    lam_gw = c_si / flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["gw170817_reference_freq_Hz"])
    lam_lisa = c_si / flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["lisa_reference_freq_Hz"])
    lam_pta = c_si / flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["pta_reference_freq_Hz"])
    k_gw = flint.arb(2) * pi / lam_gw

    # Exact A4* UV dispersion coefficients
    a4s_lo_coeff = flint.arb(7) / flint.arb(180)
    a4s_wall_coeff = flint.arb(1) / flint.arb(12)
    a4s_hi_coeff = flint.arb(13) / flint.arb(120)
    a4s_spread_coeff = a4s_hi_coeff - a4s_lo_coeff  # = 5/72

    # Nuclear N47 scale suppression at GW170817, LISA, PTA
    ratio_nuc_gw_sq = (a_nuc_m / lam_gw) ** 2
    ratio_nuc_lisa_sq = (a_nuc_m / lam_lisa) ** 2
    ratio_nuc_pta_sq = (a_nuc_m / lam_pta) ** 2
    ak_nuc_gw_sq = (a_nuc_m * k_gw) ** 2
    dcT_a4s_nuc_gw_max = flint.arb(1) - (flint.arb(1) - a4s_hi_coeff * ak_nuc_gw_sq).sqrt()
    heff_nuc_gw = H * ratio_nuc_gw_sq
    margin_a4s_nuc_gw = gw_bound / dcT_a4s_nuc_gw_max
    margin_heff_nuc_gw = heff_bound_biref / heff_nuc_gw

    # Comparison-boundary Planck scale suppression at GW170817, LISA, PTA
    ratio_pl_gw_sq = (a_pl_m / lam_gw) ** 2
    ratio_pl_lisa_sq = (a_pl_m / lam_lisa) ** 2
    ratio_pl_pta_sq = (a_pl_m / lam_pta) ** 2
    ak_pl_gw_sq = (a_pl_m * k_gw) ** 2
    # Use exact algebraic identity 1 - sqrt(1 - x) = x / (1 + sqrt(1 - x)) to avoid catastrophic cancellation at 1e-83!
    x_pl = a4s_hi_coeff * ak_pl_gw_sq
    dcT_a4s_pl_gw_max = x_pl / (flint.arb(1) + (flint.arb(1) - x_pl).sqrt())
    heff_pl_gw = H * ratio_pl_gw_sq
    margin_a4s_pl_gw = gw_bound / dcT_a4s_pl_gw_max
    margin_heff_pl_gw = heff_bound_biref / heff_pl_gw

    # Exact cancellation-free nuclear A4* shift as well
    x_nuc = a4s_hi_coeff * ak_nuc_gw_sq
    dcT_a4s_nuc_gw_max = x_nuc / (flint.arb(1) + (flint.arb(1) - x_nuc).sqrt())
    margin_a4s_nuc_gw = gw_bound / dcT_a4s_nuc_gw_max

    # IR Lichnerowicz curvature shift at Hubble radius R_H for GW170817 (cancellation-free)
    inv_kRH_sq = flint.arb(1) / ((k_gw * R_H_m) ** 2)
    ir_dcT2_pal_gw = flint.arb(2) * k_pal * inv_kRH_sq
    ir_dcT2_hs_gw = flint.arb(2) * k_hs * inv_kRH_sq
    ir_dcT2_bm_gw = flint.arb(2) * k_bm * inv_kRH_sq
    ir_dcT_pal_gw = ir_dcT2_pal_gw / (flint.arb(1) + (flint.arb(1) + ir_dcT2_pal_gw).sqrt())
    margin_ir_pal_gw = gw_bound / ir_dcT_pal_gw

    return {
        "q0": q,
        "qi0": qi,
        "h0": h,
        "H0": H,
        "Q_gap0": Q_gap,
        "k_pal": k_pal,
        "k_hs": k_hs,
        "k_bm": k_bm,
        "k_piv_pal": k_piv_pal,
        "k_piv_hs": k_piv_hs,
        "k_piv_bm": k_piv_bm,
        "h_flip_hs": h_flip_hs,
        "h_flip_bm": h_flip_bm,
        "cT_piv_avg_sq": cT_piv_avg_sq,
        "cT_piv_avg": cT_piv_avg,
        "dcT_piv_avg": dcT_piv_avg,
        "dcT_axis_spread": dcT_axis_spread,
        "biref_ratio_sq_ax13": biref_ratio_sq_ax13,
        "dcT_biref_ax13": dcT_biref_ax13,
        "biref_ratio_sq_ax2": biref_ratio_sq_ax2,
        "dcT_biref_ax2": dcT_biref_ax2,
        "breathing_mix_ax2": breathing_mix_ax2,
        "excl_piv_avg": excl_piv_avg,
        "excl_biref_ax13": excl_biref_ax13,
        "excl_biref_ax2": excl_biref_ax2,
        "excl_axis_spread": excl_axis_spread,
        "heff_bound_iso": heff_bound_iso,
        "heff_bound_biref": heff_bound_biref,
        "heff_suppression_req": heff_suppression_req,
        "a_nuc_m": a_nuc_m,
        "lam_gw": lam_gw,
        "lam_lisa": lam_lisa,
        "lam_pta": lam_pta,
        "a4s_lo_coeff": a4s_lo_coeff,
        "a4s_wall_coeff": a4s_wall_coeff,
        "a4s_hi_coeff": a4s_hi_coeff,
        "a4s_spread_coeff": a4s_spread_coeff,
        "ratio_nuc_gw_sq": ratio_nuc_gw_sq,
        "ratio_nuc_lisa_sq": ratio_nuc_lisa_sq,
        "ratio_nuc_pta_sq": ratio_nuc_pta_sq,
        "dcT_a4s_nuc_gw_max": dcT_a4s_nuc_gw_max,
        "heff_nuc_gw": heff_nuc_gw,
        "margin_a4s_nuc_gw": margin_a4s_nuc_gw,
        "margin_heff_nuc_gw": margin_heff_nuc_gw,
        "ratio_pl_gw_sq": ratio_pl_gw_sq,
        "ratio_pl_lisa_sq": ratio_pl_lisa_sq,
        "ratio_pl_pta_sq": ratio_pl_pta_sq,
        "dcT_a4s_pl_gw_max": dcT_a4s_pl_gw_max,
        "heff_pl_gw": heff_pl_gw,
        "margin_a4s_pl_gw": margin_a4s_pl_gw,
        "margin_heff_pl_gw": margin_heff_pl_gw,
        "ir_dcT2_pal_gw": ir_dcT2_pal_gw,
        "ir_dcT2_hs_gw": ir_dcT2_hs_gw,
        "ir_dcT2_bm_gw": ir_dcT2_bm_gw,
        "ir_dcT_pal_gw": ir_dcT_pal_gw,
        "margin_ir_pal_gw": margin_ir_pal_gw,
    }


def _compute_mpmath_crosscheck(q0_str: str) -> dict[str, mp.mpf]:
    """Independent 115-dps mpmath evaluation cross-checking every FLINT arb quantity."""
    with mp.workdps(WORK_DPS):
        q = mp.mpf(q0_str)
        qi = mp.mpf(1) / q
        h = q - qi
        H = h**2
        Q_gap = (q - mp.mpf(1)) ** 2 * qi
        pi = mp.pi

        pal_den = H**2 + 3 * H + 4
        k_pal = 2 * (H + 2) ** 3 / (pal_den**2)
        k_hs = (2 - H**2) / 2
        k_bm = -2 * (H + 1) * (H**2 + 2 * H - 1) / (H + 2)
        k_piv_pal = (H + 3) * k_pal / 3
        k_piv_hs = (H + 3) * k_hs / 3
        k_piv_bm = (H + 3) * k_bm / 3

        dcT_piv_avg = mp.sqrt(1 + H / 3) - 1
        dcT_biref_ax13 = mp.sqrt((H + 2) / 2) - 1
        dcT_biref_ax2 = mp.sqrt((H**2 + 4 * H + 2) / 2) - 1
        breathing_mix_ax2 = (q**2 - qi**2) / (q**2 + qi**2)

        gw_bound = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["gw170817_abs_cT_minus_1_conservative_bound"])
        c_si = mp.mpf(QOU_SI_AND_CAL_PI["c_si_m_per_s"])
        hbar_c_MeV_fm = mp.mpf(QOU_SI_AND_CAL_PI["hbar_c_MeV_fm_exact_si2019"])
        m_pi_MeV = mp.mpf(QOU_SI_AND_CAL_PI["cal_pi_m_pi_charged_MeV"])
        a_nuc_m = (hbar_c_MeV_fm / m_pi_MeV) * mp.mpf("1e-15") / 2
        a_pl_m = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_planck_length_m"])
        R_H_m = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["planck2018_hubble_radius_m"])

        lam_gw = c_si / mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["gw170817_reference_freq_Hz"])
        k_gw = 2 * pi / lam_gw
        a4s_hi = mp.mpf(13) / mp.mpf(120)

        x_nuc = a4s_hi * (a_nuc_m * k_gw) ** 2
        dcT_a4s_nuc_gw_max = x_nuc / (1 + mp.sqrt(1 - x_nuc))
        heff_nuc_gw = H * (a_nuc_m / lam_gw) ** 2

        x_pl = a4s_hi * (a_pl_m * k_gw) ** 2
        dcT_a4s_pl_gw_max = x_pl / (1 + mp.sqrt(1 - x_pl))
        heff_pl_gw = H * (a_pl_m / lam_gw) ** 2

        ir_dcT2_pal_gw = 2 * k_pal / ((k_gw * R_H_m) ** 2)
        ir_dcT_pal_gw = ir_dcT2_pal_gw / (1 + mp.sqrt(1 + ir_dcT2_pal_gw))

        return {
            "q0": q,
            "H0": H,
            "Q_gap0": Q_gap,
            "k_pal": k_pal,
            "k_hs": k_hs,
            "k_bm": k_bm,
            "k_piv_pal": k_piv_pal,
            "k_piv_hs": k_piv_hs,
            "k_piv_bm": k_piv_bm,
            "dcT_piv_avg": dcT_piv_avg,
            "dcT_biref_ax13": dcT_biref_ax13,
            "dcT_biref_ax2": dcT_biref_ax2,
            "breathing_mix_ax2": breathing_mix_ax2,
            "dcT_a4s_nuc_gw_max": dcT_a4s_nuc_gw_max,
            "heff_nuc_gw": heff_nuc_gw,
            "dcT_a4s_pl_gw_max": dcT_a4s_pl_gw_max,
            "heff_pl_gw": heff_pl_gw,
            "ir_dcT_pal_gw": ir_dcT_pal_gw,
            "excl_piv_avg": dcT_piv_avg / gw_bound,
        }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.perf_counter()

    # Exact proton-pinned q_0 at 115 dps
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_str = mp.nstr(q0_mp, WORK_DPS)

    sympy_defects = _sympy_exact_stage_t2()
    sympy_all_zero = all(v == "0" for v in sympy_defects.values())

    fl = _compute_flint_core(q0_str)
    mm = _compute_mpmath_crosscheck(q0_str)

    # Dual-engine FLINT vs mpmath agreement & max arb radius
    max_rel_diff = flint.arb(0)
    max_arb_rad = flint.arb(0)
    with mp.workdps(WORK_DPS):
        for key, mval in mm.items():
            fval = fl[key]
            m_as_arb = flint.arb(mp.nstr(mval, WORK_DPS))
            denom = abs(fval) if bool(abs(fval) > flint.arb(0)) else flint.arb(1)
            rel = abs(fval - m_as_arb) / denom
            if bool(rel.upper() > max_rel_diff.upper()):
                max_rel_diff = rel.upper()
            rad_rel = flint.arb(fval.rad()) / denom
            if bool(rad_rel.upper() > max_arb_rad.upper()):
                max_arb_rad = rad_rel.upper()

    # Build witness (0 raw JSON floats!)
    wb = WitnessBuilder(
        "n28-linearized-graviton-dispersion-and-ct",
        engine="flint.arb",
        output_dir=HERE,
    )
    wb.set_description(
        "115/85-dps dual FLINT/mpmath + exact SymPy certification of Active Root N28 inhomogeneous "
        "linearized graviton dispersion, TT polarization modes, Woronowicz pivotal K_V anisotropy & "
        "double-pivotal birefringence GW170817 falsification (>2.4e12x), Palatini/HS/BM Lichnerowicz "
        "dispersion hierarchy, and N64 A4* lattice UV scale-suppression closure across GW170817/LISA/PTA."
    )
    wb.add_parameter("flint_dps", str(FLINT_DPS))
    wb.add_parameter("mpmath_dps", str(WORK_DPS))
    wb.add_parameter("output_dps", str(OUT_DPS))
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("fitted_parameters", "0")
    wb.add_parameter("selected", "none")
    wb.add_parameter("fake_retirements", "0")
    wb.add_parameter(
        "lean_module",
        "QOU.StandardModel.N28LinearizedGravitonDispersionAndCtBridge",
    )

    # Assertions (pure algebraic, ordering, scale-bound, and dual-engine certifications)
    wb.add_assertion(
        name="sympy_18_exact_stage_t2_identities_zero_defect",
        computed="0" if sympy_all_zero else "1",
        expected="0",
        tolerance="0",
        source="Exact SymPy 3x3 symmetric tensor + Lichnerowicz + A4* Taylor verification (18/18 zero defect)",
    )
    wb.add_assertion(
        name="lichnerowicz_strict_connection_order_kBM_lt_kHS_lt_kPal_lt_1",
        computed="1"
        if bool(
            flint.arb(0) < fl["k_bm"] < fl["k_hs"] < fl["k_pal"] < flint.arb(1)
        )
        else "0",
        expected="1",
        tolerance="0",
        source="Theorem 3: 0 < k_BM(H_0) < k_HS(H_0) < k_Pal(H_0) < 1 (permanent Palatini non-tachyonic stability)",
    )
    wb.add_assertion(
        name="bare_pivotal_kv_falsified_by_gw170817_over_2e12x",
        computed="1"
        if bool(
            fl["excl_piv_avg"] > flint.arb("2.2e12")
            and fl["excl_biref_ax13"] > flint.arb("3.5e12")
            and fl["excl_biref_ax2"] > flint.arb("1.4e13")
        )
        else "0",
        expected="1",
        tolerance="0",
        source="Theorem 4: bare macroscopic K_V isotropic & double-pivotal birefringence exceed GW170817 3e-15 by >2.2e12x to 1.4e13x",
    )
    wb.add_assertion(
        name="a4star_nuclear_n47_uv_dispersion_and_heff_clear_gw170817_by_28_decades",
        computed="1"
        if bool(
            fl["margin_a4s_nuc_gw"] > flint.arb("1e28")
            and fl["margin_heff_nuc_gw"] > flint.arb("1e30")
        )
        else "0",
        expected="1",
        tolerance="0",
        source="Theorem 5: pure-QOU N47 spacing a_nuc = hbar*c/(2 m_pi) clears GW170817 by >28 decades (A4*) and >30 decades (H_eff)",
    )
    wb.add_assertion(
        name="a4star_planck_and_ir_lichnerowicz_clear_gw170817_by_26_to_67_decades",
        computed="1"
        if bool(
            fl["margin_a4s_pl_gw"] > flint.arb("1e67")
            and fl["margin_heff_pl_gw"] > flint.arb("1e69")
            and fl["margin_ir_pal_gw"] > flint.arb("1e26")
        )
        else "0",
        expected="1",
        tolerance="0",
        source="Theorem 3 & 5: Planck UV dispersion (>67 decades), Planck H_eff (>69 decades), and Hubble-scale Palatini IR shift (>26 decades) all clear GW170817",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_agreement_below_1e_100",
        computed=_fmt_arb(max_rel_diff, 12),
        expected="0",
        tolerance="1e-100",
        source="Independent 115-dps python-flint arb vs 115-dps mpmath cross-check across all 19 observables",
    )

    wb.add_data("sympy_exact_stage_t2_defects", sympy_defects)
    wb.add_data(
        "q0_and_woronowicz_deformation",
        {
            "q0": _fmt_arb(fl["q0"]),
            "qi0": _fmt_arb(fl["qi0"]),
            "h0": _fmt_arb(fl["h0"]),
            "H0_eq_h0_sq": _fmt_arb(fl["H0"]),
            "Q_gap0": _fmt_arb(fl["Q_gap0"]),
        },
    )
    wb.add_data(
        "arm1_woronowicz_isotropic_lichnerowicz_dispersion",
        {
            "leading_O_k2_cT_plus_sq": "1",
            "leading_O_k2_cT_cross_sq": "1",
            "leading_O_k2_birefringence": "0",
            "k_Pal_H0": _fmt_arb(fl["k_pal"]),
            "k_HS_H0": _fmt_arb(fl["k_hs"]),
            "k_BM_H0": _fmt_arb(fl["k_bm"]),
            "K_piv_Pal_H0": _fmt_arb(fl["k_piv_pal"]),
            "K_piv_HS_H0": _fmt_arb(fl["k_piv_hs"]),
            "K_piv_BM_H0": _fmt_arb(fl["k_piv_bm"]),
            "tachyonic_H_threshold_Pal": "infinity_never_flips",
            "tachyonic_H_threshold_HS": _fmt_arb(fl["h_flip_hs"]),
            "tachyonic_H_threshold_BM": _fmt_arb(fl["h_flip_bm"]),
            "ir_gw170817_dcT2_Pal_at_RH": _fmt_arb(fl["ir_dcT2_pal_gw"]),
            "ir_gw170817_dcT2_HS_at_RH": _fmt_arb(fl["ir_dcT2_hs_gw"]),
            "ir_gw170817_dcT2_BM_at_RH": _fmt_arb(fl["ir_dcT2_bm_gw"]),
            "ir_gw170817_dcT_Pal_at_RH": _fmt_arb(fl["ir_dcT_pal_gw"]),
            "ir_gw170817_Pal_safety_margin": _fmt_arb(fl["margin_ir_pal_gw"]),
        },
    )
    wb.add_data(
        "arm2_bare_macroscopic_pivotal_kv_gw170817_falsification",
        {
            "verdict": "FALSIFIED_BY_GW170817_OVER_12_DECADES_IF_UNSCREENED",
            "cT_piv_avg_sq_eq_1_plus_H_over_3": _fmt_arb(fl["cT_piv_avg_sq"]),
            "cT_piv_avg_minus_1": _fmt_arb(fl["dcT_piv_avg"]),
            "gw170817_exclusion_factor_piv_avg": _fmt_arb(fl["excl_piv_avg"]),
            "principal_axis_speed_spread_q_minus_qi": _fmt_arb(fl["dcT_axis_spread"]),
            "gw170817_exclusion_factor_axis_spread": _fmt_arb(fl["excl_axis_spread"]),
            "double_pivotal_biref_ratio_sq_axes13": _fmt_arb(fl["biref_ratio_sq_ax13"]),
            "double_pivotal_biref_dcT_axes13": _fmt_arb(fl["dcT_biref_ax13"]),
            "gw170817_exclusion_factor_biref_axes13": _fmt_arb(fl["excl_biref_ax13"]),
            "double_pivotal_biref_ratio_sq_axis2": _fmt_arb(fl["biref_ratio_sq_ax2"]),
            "double_pivotal_biref_dcT_axis2": _fmt_arb(fl["dcT_biref_ax2"]),
            "gw170817_exclusion_factor_biref_axis2": _fmt_arb(fl["excl_biref_ax2"]),
            "k_traceless_scalar_breathing_amplitude_axis2": _fmt_arb(fl["breathing_mix_ax2"]),
            "gw170817_upper_bound_Heff_isotropic": _fmt_arb(fl["heff_bound_iso"]),
            "gw170817_upper_bound_Heff_birefringence": _fmt_arb(fl["heff_bound_biref"]),
            "required_macroscopic_suppression_Heff_over_H0": _fmt_arb(fl["heff_suppression_req"]),
        },
    )
    wb.add_data(
        "arm3_n64_a4star_uv_dispersion_and_scale_suppression",
        {
            "a4star_uv_coeff_min_7_over_180": _fmt_arb(fl["a4s_lo_coeff"]),
            "a4star_uv_coeff_root_wall_1_over_12": _fmt_arb(fl["a4s_wall_coeff"]),
            "a4star_uv_coeff_max_13_over_120": _fmt_arb(fl["a4s_hi_coeff"]),
            "a4star_uv_directional_spread_5_over_72": _fmt_arb(fl["a4s_spread_coeff"]),
            "pure_qou_n47_nuclear_spacing_a_nuc_m": _fmt_arb(fl["a_nuc_m"]),
            "gw170817_wavelength_m": _fmt_arb(fl["lam_gw"]),
            "lisa_wavelength_m": _fmt_arb(fl["lam_lisa"]),
            "pta_wavelength_m": _fmt_arb(fl["lam_pta"]),
            "nuclear_n47_a_over_lam_sq_gw170817": _fmt_arb(fl["ratio_nuc_gw_sq"]),
            "nuclear_n47_a_over_lam_sq_lisa": _fmt_arb(fl["ratio_nuc_lisa_sq"]),
            "nuclear_n47_a_over_lam_sq_pta": _fmt_arb(fl["ratio_nuc_pta_sq"]),
            "nuclear_n47_a4star_max_abs_dcT_gw170817": _fmt_arb(fl["dcT_a4s_nuc_gw_max"]),
            "nuclear_n47_a4star_safety_margin_gw170817": _fmt_arb(fl["margin_a4s_nuc_gw"]),
            "nuclear_n47_Heff_gw170817": _fmt_arb(fl["heff_nuc_gw"]),
            "nuclear_n47_Heff_safety_margin_gw170817": _fmt_arb(fl["margin_heff_nuc_gw"]),
            "planck_boundary_a_over_lam_sq_gw170817": _fmt_arb(fl["ratio_pl_gw_sq"]),
            "planck_boundary_a_over_lam_sq_lisa": _fmt_arb(fl["ratio_pl_lisa_sq"]),
            "planck_boundary_a_over_lam_sq_pta": _fmt_arb(fl["ratio_pl_pta_sq"]),
            "planck_boundary_a4star_max_abs_dcT_gw170817": _fmt_arb(fl["dcT_a4s_pl_gw_max"]),
            "planck_boundary_a4star_safety_margin_gw170817": _fmt_arb(fl["margin_a4s_pl_gw"]),
            "planck_boundary_Heff_gw170817": _fmt_arb(fl["heff_pl_gw"]),
            "planck_boundary_Heff_safety_margin_gw170817": _fmt_arb(fl["margin_heff_pl_gw"]),
        },
    )
    wb.add_data(
        "precision_and_honesty_audit",
        {
            "max_flint_vs_mpmath_rel_diff": _fmt_arb(max_rel_diff, 15),
            "max_flint_arb_rel_radius": _fmt_arb(max_arb_rad, 15),
            "mpmath_k_Pal_crosscheck": _fmt_mp(mm["k_pal"]),
            "mpmath_dcT_piv_avg_crosscheck": _fmt_mp(mm["dcT_piv_avg"]),
            "mpmath_dcT_a4s_nuc_gw_crosscheck": _fmt_mp(mm["dcT_a4s_nuc_gw_max"]),
            "mpmath_dcT_a4s_pl_gw_crosscheck": _fmt_mp(mm["dcT_a4s_pl_gw_max"]),
            "n28_status": "HONESTLY_OPEN_CONTINUUM_SOLDERING_PREMISE_ISOLATED",
            "f26_status": "HONESTLY_OPEN_PLANCK_LENGTH_COMPARISON_BOUNDARY_ONLY",
            "runtime_seconds": f"{time.perf_counter() - t0:.3f}",
        },
    )
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    if not args.no_write_witness:
        wb.add_caveat(
            "Measured inputs: the physical suppression factors use the measured pion mass (CAL-3), "
            "the CODATA Planck length, the Planck 2018 Hubble radius and the observing frequencies of "
            "GW170817, LISA and PTA. The dimensionless dispersion coefficients use none of these."
        )
        out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(fl["q0"], OUT_DPS)})
        print(f"Wrote witness: {out_path}")

    print(
        f"N28 linearized graviton c_T probe COMPLETE: "
        f"SymPy 18/18={sympy_all_zero}, "
        f"H0={_fmt_arb(fl['H0'], 8)}, "
        f"bare_piv_dcT={_fmt_arb(fl['dcT_piv_avg'], 6)} ({_fmt_arb(fl['excl_piv_avg'], 4)}x GW170817), "
        f"biref_ax2={_fmt_arb(fl['dcT_biref_ax2'], 6)} ({_fmt_arb(fl['excl_biref_ax2'], 4)}x GW170817), "
        f"a4s_nuc_dcT={_fmt_arb(fl['dcT_a4s_nuc_gw_max'], 5)}, "
        f"a4s_pl_dcT={_fmt_arb(fl['dcT_a4s_pl_gw_max'], 5)}, "
        f"max_diff={_fmt_arb(max_rel_diff, 6)}, max_rad={_fmt_arb(max_arb_rad, 6)}"
    )


if __name__ == "__main__":
    main()
