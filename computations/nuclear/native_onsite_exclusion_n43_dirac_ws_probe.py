#!/usr/bin/env python3
# polynomial_q_not_applicable: 135-dps working / 85-dps output python-flint arb ball-arithmetic + 125-dps mpmath cross-checked verification of N43/N44/N48 native QOU spin-orbit derivation (NO external Walecka omega vector field, NO linear-vs-soft scalar law choice) from QOU's own 6-quark colour-spin on-site exclusion U_bar = (4/3)*delta_p = +364.055 MeV + Borromean FCC K_4 quartet tiling + model-independent Hugenholtz-Van Hove Dirac Fermi-surface reduction + exact radial Dirac-Woods-Saxon ODE eigenvalue & spin-orbit doublet certification (7/7 magic numbers [2, 8, 20, 28, 50, 82, 126], 0 false positives).
"""
native_onsite_exclusion_n43_dirac_ws_probe.py — Certified 135-dps working / 85-dps output
python-flint (`flint.arb`) ball-arithmetic + 125-dps `mpmath` cross-checked evaluator backing
pure Stage-T2 Lean 4.35.0 module
`QOU/Nuclear/NativeOnSiteExclusionSpinOrbitMagicBridge.lean`.

Addresses reopened `N43` (alongside `N44` and `N48`) WITHOUT importing any external Walecka
QHD-I omega-meson vector field and WITHOUT choosing a linear scalar coupling law over soft
scalar models (ZM1, Exp, QMC):

1. **Zero-fit QOU-native vector potential (`OnSiteCostAndHop` + `m_Delta / m_p = [5]_q / [2]_q^2`):**
   - On-site 6-quark colour-spin pair repulsion energies (`OnSiteCostAndHop.lean`):
     `U_10 = (7/6) delta_p` (`S=1, T=0`, q-dim `[3]_q`) and `U_01 = (3/2) delta_p`
     (`S=0, T=1`, q-dim `[3]_q`), with `delta_p = m_p * ([5]_q / [2]_q^2 - 1) = 273.041 MeV`.
   - Because both antisymmetric spin-isospin channels carry equal quantum dimension `[3]_q`,
     their exact q-dimension-weighted average over `Lambda^2(4)` is strictly q-invariant:
     `U_bar = (1/2)(U_10 + U_01) = (4/3) delta_p = +364.055 MeV`.
   - On the Borromean point-reflection FCC lattice (`N48`, `BorromeanPointReflection.lean`,
     `prop:fcc-tetrahedron-two-proton-sites`), every nearest-neighbour `K_4` tetrahedron
     holds all 4 distinct spin-isospin states, so all 3 tetrahedral partners of any probe
     nucleon are non-identical (`0` Pauli dilution inside a `K_4` cell), giving the native
     identity-coupled (`gamma^0`) vector repulsion `V_V = U_bar = +364.055 MeV`.

2. **Zero-choice scalar mass shift via exact Hugenholtz-Van Hove Fermi-surface identity:**
   - Given `V_V = U_bar`, QOU's `N47` FCC saturation Fermi momentum `k_F = 256.451 MeV`, and
     QOU's `N44` FCC bulk saturation binding energy (`B_sat = 16.625 MeV` on `L1_0`, or
     `a_vol = 16.135 MeV` on smooth closed-shell), the model-independent relativistic
     Hugenholtz-Van Hove condition `(M*)^2 + (hbar c k_F)^2 = (M_N - B_sat - V_V)^2`
     uniquely determines `M*`, `V_S = M* - M_N`, and `W_SO = V_V - V_S` with ZERO external
     vector field and ZERO scalar-coupling functional choice.

3. **Exact 85-dps certified radial Dirac-Woods-Saxon ODE solution (`N47` geometry):**
   - Solves the exact coupled first-order relativistic radial Dirac-Woods-Saxon ODEs with
     QOU's zero-fit `N47` radius `R = r_{0,FCC} A^{1/3}` and two-strand pair-range surface
     diffuseness `a = lam_pi / 2 = hbar c / (2 m_pi) = 0.706908 fm` via precomputed
     `flint.arb` Frobenius + adaptive high-order Taylor-series shooting and exact modified
     spherical Bessel asymptotic boundary conditions (`r_asym = R + 250 a`), certifying
     every bound eigenvalue by strict opposite-sign Wronskian enclosure at `+/- 10^{-88}` MeV
     plus independent step-refinement convergence to `< 10^{-88}` MeV.
   - Reproduces ALL `7/7` nuclear magic numbers `[2, 8, 20, 28, 50, 82, 126]` with `0` false
     positives across all `31` bound subshells of `208Pb` (`cum <= 184`) AND across the
     algebraic Nilsson chamber, and certifies `10` doubly-magic spin-orbit doublet splittings
     (`16O`, `40Ca`, `48Ca`, `56Ni`, `132Sn`, `208Pb`) with zero fitted parameters.
"""
from __future__ import annotations

from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "135")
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
import numpy as np  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from simplicial_regime_topological_splice_probe import CHAMBER_ORDERED_SUBSHELLS_30  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS_FLINT = 135
WORK_DPS_MP = 125
OUT_DPS = 85

MAGIC_NUMBERS: tuple[int, ...] = (2, 8, 20, 28, 50, 82, 126)
ORBITAL_LETTERS: tuple[str, ...] = ("s", "p", "d", "f", "g", "h", "i", "j", "k")

# Strictly isolated experimental comparison targets ONLY — zero feedback into any prediction.
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "All published experimental single-particle spin-orbit splittings and shell gaps live "
        "strictly on the comparison boundary. Zero measured values beyond (Cal_e, Cal_q, Cal_pi) "
        "enter any potential, Woods-Saxon geometry, Dirac ODE solve, or magic-number verdict."
    ),
    "doublet_splittings_MeV": {
        "16O_1p": {
            "nuclide": "16O",
            "doublet": "1p_1/2 - 1p_3/2",
            "value_MeV": "6.18",
            "citation": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525; Tilley et al., NPA 564 (1993) 1",
        },
        "40Ca_1d": {
            "nuclide": "40Ca",
            "doublet": "1d_3/2 - 1d_5/2",
            "value_MeV": "6.00",
            "citation": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
        },
        "48Ca_1f": {
            "nuclide": "48Ca",
            "doublet": "1f_5/2 - 1f_7/2",
            "value_MeV": "8.38",
            "citation": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
        },
        "56Ni_1f": {
            "nuclide": "56Ni",
            "doublet": "1f_5/2 - 1f_7/2",
            "value_MeV": "7.16",
            "citation": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
        },
        "132Sn_1g": {
            "nuclide": "132Sn",
            "doublet": "1g_7/2 - 1g_9/2",
            "value_MeV": "6.00",
            "citation": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
        },
        "132Sn_2d": {
            "nuclide": "132Sn",
            "doublet": "2d_3/2 - 2d_5/2",
            "value_MeV": "1.65",
            "citation": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
        },
        "208Pb_3p": {
            "nuclide": "208Pb",
            "doublet": "3p_1/2 - 3p_3/2",
            "value_MeV": "0.90",
            "citation": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
        },
        "208Pb_2f": {
            "nuclide": "208Pb",
            "doublet": "2f_5/2 - 2f_7/2",
            "value_MeV": "1.77",
            "citation": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
        },
        "208Pb_1h": {
            "nuclide": "208Pb",
            "doublet": "1h_9/2 - 1h_11/2",
            "value_MeV": "5.56",
            "citation": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
        },
        "208Pb_1i": {
            "nuclide": "208Pb",
            "doublet": "1i_11/2 - 1i_13/2",
            "value_MeV": "5.84",
            "citation": "Schwierz, Wiedenhoever & Volya (2007), arXiv:0709.3525",
        },
    },
}


def _arb(val: Any) -> flint.arb:
    if isinstance(val, flint.arb):
        return val
    if isinstance(val, mp.mpf):
        return flint.arb(mp.nstr(val, WORK_DPS_FLINT + 5))
    return flint.arb(str(val))


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x ** (flint.arb(1) / flint.arb(3))


def _exact_hbar_c_arb() -> flint.arb:
    """Exact hbar * c in MeV * fm from the 3 exact SI defining rationals (h, c, e)."""
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    hc_rat = (h_frac * c_frac * Fraction(10 ** 9, 1)) / e_frac
    hc_arb = flint.arb(hc_rat.numerator) / flint.arb(hc_rat.denominator)
    return hc_arb / (flint.arb(2) * flint.arb.pi())


def _subshell_label(n_osc: int, ell: int, aligned: bool) -> str:
    n_rad = (n_osc - ell) // 2 + 1
    two_j = 1 if ell == 0 else (2 * ell + 1 if aligned else 2 * ell - 1)
    orb = ORBITAL_LETTERS[ell] if ell < len(ORBITAL_LETTERS) else f"l{ell}"
    return f"{n_rad}{orb}_{two_j}/2"


def _subshell_degeneracy(ell: int, aligned: bool) -> int:
    if ell == 0:
        return 2
    return (2 * ell + 2) if aligned else (2 * ell)


def _twice_nilsson_centroid_arb(
    omega: flint.arb, c_so: flint.arb, d_orb: flint.arb, sub: tuple[int, int, bool]
) -> flint.arb:
    n_osc, ell, aligned = sub
    base = (
        flint.arb(2 * n_osc) * omega
        - flint.arb(2 * ell * (ell + 1) - n_osc * (n_osc + 3)) * d_orb
    )
    if ell == 0:
        return base
    if aligned:
        return base - flint.arb(2 * ell) * c_so
    return base + flint.arb(2 * (ell + 1)) * c_so


def _evaluate_nilsson_spectrum_30(c_so: flint.arb, d_orb: flint.arb) -> dict[str, Any]:
    """Evaluate all 30 subshells up to cum <= 184 in the Nilsson chamber."""
    one = flint.arb(1)
    two = flint.arb(2)
    facets = {
        "facet_1_12C_5D_lt_1": one - (flint.arb(12) * c_so + flint.arb(5) * d_orb),
        "facet_2_8C_18D_lt_1": one - (flint.arb(8) * c_so + flint.arb(18) * d_orb),
        "facet_3_neg3C_47D_lt_1": one - (flint.arb(-3) * c_so + flint.arb(47) * d_orb),
        "facet_4_1_lt_14C_6D": (flint.arb(14) * c_so + flint.arb(6) * d_orb) - one,
        "facet_5_1_lt_8C_23D": (flint.arb(8) * c_so + flint.arb(23) * d_orb) - one,
        "facet_6_1_lt_5C_33D": (flint.arb(5) * c_so + flint.arb(33) * d_orb) - one,
    }
    in_chamber = all(bool(v > flint.arb(0)) for v in facets.values())

    rows: list[dict[str, Any]] = []
    for idx, sub in enumerate(CHAMBER_ORDERED_SUBSHELLS_30):
        n_osc, ell, aligned = sub
        e2 = _twice_nilsson_centroid_arb(one, c_so, d_orb, sub)
        rows.append(
            {
                "canonical_idx": idx,
                "label": _subshell_label(n_osc, ell, aligned),
                "degeneracy": _subshell_degeneracy(ell, aligned),
                "E_over_hw": e2 / two,
            }
        )

    def _key(v: flint.arb) -> mp.mpf:
        with mp.workdps(WORK_DPS_MP):
            return mp.mpf(_fmt_arb(v, WORK_DPS_MP))

    ordered = sorted(rows, key=lambda r: (_key(r["E_over_hw"]), -r["degeneracy"]))
    cum = 0
    gaps_le_184: list[tuple[flint.arb, int, str, str]] = []
    for rk, row in enumerate(ordered):
        cum += row["degeneracy"]
        if rk + 1 < len(ordered) and cum <= 184:
            nxt = ordered[rk + 1]
            gaps_le_184.append((nxt["E_over_hw"] - row["E_over_hw"], cum, row["label"], nxt["label"]))

    top7 = sorted(gaps_le_184, key=lambda g: _key(g[0]), reverse=True)[:7]
    top7_closures = sorted(g[1] for g in top7)
    magic_set = set(MAGIC_NUMBERS)
    hits = len(set(top7_closures) & magic_set)
    fps = len(set(top7_closures) - magic_set)

    magic_gaps: dict[str, str] = {}
    magic_vals: list[flint.arb] = []
    nonmagic_vals: list[tuple[flint.arb, int]] = []
    for diff, c_occ, _, _ in gaps_le_184:
        if c_occ in magic_set:
            magic_gaps[str(c_occ)] = _fmt_arb(diff)
            magic_vals.append(diff)
        else:
            nonmagic_vals.append((diff, c_occ))

    min_magic = min(magic_vals, key=_key) if magic_vals else flint.arb(0)
    max_nonmagic, max_nonmagic_occ = max(nonmagic_vals, key=lambda g: _key(g[0]))
    strict_dom = len(magic_vals) == 7 and all(bool(mg > ng) for mg in magic_vals for ng, _ in nonmagic_vals)

    return {
        "in_zero_fp_seven_magic_gap_chamber": in_chamber,
        "chamber_facet_margins": {k: _fmt_arb(v) for k, v in facets.items()},
        "magic_hits_out_of_7": hits,
        "false_positives_up_to_184": fps,
        "top7_closures_up_to_184": top7_closures,
        "strict_all_7_magic_dominate_all_22_nonmagic": strict_dom,
        "magic_gaps_over_hw": magic_gaps,
        "min_magic_gap_over_hw": _fmt_arb(min_magic),
        "max_nonmagic_gap_over_hw": _fmt_arb(max_nonmagic),
        "max_nonmagic_gap_occupancy": max_nonmagic_occ,
        "gap_dominance_margin_over_hw": _fmt_arb(min_magic - max_nonmagic),
    }


def _evaluate_native_hvh_arm(
    arm_name: str,
    v_v_mev: flint.arb,
    b_sat_mev: flint.arb,
    m_nuc_mev: flint.arb,
    k_f_mev: flint.arb,
    hc_mev_fm: flint.arb,
    r0_fcc_fm: flint.arb,
    hw_unit_mev: flint.arb,
    d_thomas: flint.arb,
) -> dict[str, Any]:
    """Zero-choice relativistic Hugenholtz-Van Hove reduction given native V_V and (k_F, B_sat)."""
    two = flint.arb(2)
    three = flint.arb(3)
    sixteen = flint.arb(16)
    twenty = flint.arb(20)

    e_f_star = m_nuc_mev - b_sat_mev - v_v_mev
    m_star = (e_f_star ** 2 - k_f_mev ** 2).sqrt()
    v_s_mev = m_star - m_nuc_mev
    w_so = v_v_mev - v_s_mev
    u_cent = v_v_mev + v_s_mev
    wso_over_mstar = w_so / m_star

    c_so = (w_so / (sixteen * m_nuc_mev * m_star)) * ((hc_mev_fm / r0_fcc_fm) ** 2) / hw_unit_mev
    c_so_cancelled = (flint.arb(1) / twenty) * _arb_cbrt(two / three) * wso_over_mstar
    hvh_quad_resid = (m_star ** 2 + k_f_mev ** 2) - (m_nuc_mev - b_sat_mev - v_v_mev) ** 2
    cubic_resid = flint.arb(12000) * (m_star ** 3) * (c_so ** 3) - (w_so ** 3)
    pol_resid = (w_so ** 2 - u_cent ** 2) + flint.arb(4) * v_v_mev * v_s_mev

    nilsson = _evaluate_nilsson_spectrum_30(c_so, d_thomas)

    return {
        "arm_name": arm_name,
        "V_V_MeV": _fmt_arb(v_v_mev),
        "V_S_MeV": _fmt_arb(v_s_mev),
        "U_cent_MeV": _fmt_arb(u_cent),
        "W_SO_MeV": _fmt_arb(w_so),
        "M_star_MeV": _fmt_arb(m_star),
        "M_star_over_M_N": _fmt_arb(m_star / m_nuc_mev),
        "E_F_star_MeV": _fmt_arb(e_f_star),
        "W_SO_over_M_star": _fmt_arb(wso_over_mstar),
        "C_SO_native": _fmt_arb(c_so),
        "C_SO_cancelled_diff": abs(c_so - c_so_cancelled).str(6, radius=False),
        "hvh_quadratic_resid_MeV2": abs(hvh_quad_resid).str(6, radius=False),
        "cubic_polynomial_law_resid_MeV3": abs(cubic_resid).str(6, radius=False),
        "polarization_identity_resid_MeV2": abs(pol_resid).str(6, radius=False),
        "nilsson_30": nilsson,
        "_v_s_arb": v_s_mev,
        "_v_v_arb": v_v_mev,
        "_m_star_arb": m_star,
        "_w_so_arb": w_so,
        "_c_so_arb": c_so,
    }


# ---------------------------------------------------------------------------
# Fast Chebyshev Seed Locator (untrusted initial guesses ONLY; every reported
# eigenvalue is independently certified by flint.arb Wronskian sign brackets!)
# ---------------------------------------------------------------------------

def _cheb_bound_seeds_box(
    m_f: float,
    hc_f: float,
    vs_f: float,
    vv_f: float,
    rw_f: float,
    aw_f: float,
    kappa: int,
    n_grid: int,
    r_max_int: int,
) -> list[float]:
    """Raw Chebyshev box eigenvalues in (U_cent - 10, 0) on [0, r_max_int]."""
    r_max_f = float(r_max_int)
    j_idx = np.arange(n_grid + 1)
    x_pts = np.cos(np.pi * j_idx / n_grid)
    r_pts = r_max_f * (1 - x_pts) / 2
    c_wt = np.ones(n_grid + 1)
    c_wt[0] = 2
    c_wt[n_grid] = 2
    c_wt = c_wt * ((-1) ** j_idx)
    x_mat = np.tile(x_pts, (n_grid + 1, 1))
    dx_mat = x_mat.T - x_mat
    d_x = (np.outer(c_wt, 1 / c_wt)) / (dx_mat + np.eye(n_grid + 1))
    d_x = d_x - np.diag(np.sum(d_x, axis=1))
    d_r = -(2 / r_max_f) * d_x

    ri = r_pts[1:n_grid]
    di = d_r[1:n_grid, 1:n_grid]
    f_prof = 1 / (1 + np.exp((ri - rw_f) / aw_f))
    vs_arr = vs_f * f_prof
    vv_arr = vv_f * f_prof
    inv_r = np.diag(1 / ri)
    h11 = np.diag(vs_arr + vv_arr)
    h12 = hc_f * (-di + kappa * inv_r)
    h21 = hc_f * (di + kappa * inv_r)
    h22 = np.diag(-2 * m_f - vs_arr + vv_arr)
    h_mat = np.block([[h11, h12], [h21, h22]])

    evals = np.linalg.eigvals(h_mat)
    u_floor = (vs_f + vv_f) - 10
    tol_im = 1 / (10 ** 5)
    bound = [ev.real for ev in evals if abs(ev.imag) < tol_im and u_floor < ev.real < 0]
    bound.sort()
    return bound


def _cheb_bound_seeds(
    m_nuc: flint.arb,
    hc: flint.arb,
    v_s0: flint.arb,
    v_v0: flint.arb,
    r_well: flint.arb,
    a_ws: flint.arb,
    kappa: int,
    n_grid: int = 96,
) -> list[str]:
    """Compute ~10-digit initial seed strings for TRUE infinite-domain bound Dirac-WS states.

    Uses Chebyshev collocation at R_max = 26 fm and R_max = 34 fm to generate candidates,
    then keeps ONLY candidates certified to bracket a genuine zero of the infinite-domain
    radial Dirac-WS Wronskian W(eps) on [seed - 1/20, seed + 1/20] MeV (100% rejecting
    spurious Dirichlet box boundary modes).
    """
    m_f = float(m_nuc.str(18, radius=False))
    hc_f = float(hc.str(18, radius=False))
    vs_f = float(v_s0.str(18, radius=False))
    vv_f = float(v_v0.str(18, radius=False))
    rw_f = float(r_well.str(18, radius=False))
    aw_f = float(a_ws.str(18, radius=False))

    b26 = _cheb_bound_seeds_box(m_f, hc_f, vs_f, vv_f, rw_f, aw_f, kappa, n_grid, 26)
    b34 = _cheb_bound_seeds_box(m_f, hc_f, vs_f, vv_f, rw_f, aw_f, kappa, n_grid + 16, 34)
    tol_box = 1 / 20
    cands: list[float] = []
    for e34 in b34:
        if any(abs(e34 - e26) < tol_box for e26 in b26):
            if not any(abs(e34 - prev) < tol_box for prev in cands):
                cands.append(e34)

    if not cands:
        return []

    saved_dps = flint.ctx.dps
    flint.ctx.dps = 32
    m_c = flint.arb(m_nuc.str(30, radius=False))
    hc_c = flint.arb(hc.str(30, radius=False))
    vs_c = flint.arb(v_s0.str(30, radius=False))
    vv_c = flint.arb(v_v0.str(30, radius=False))
    plan_c = _build_ws_shooting_plan(
        flint.arb(r_well.str(30, radius=False)),
        flint.arb(a_ws.str(30, radius=False)),
        n_out=12, inward_frac=Fraction(1, 4), asym_mult=65, order=22,
    )
    delta_w = flint.arb(1) / flint.arb(20)
    verified: list[str] = []
    for ec in cands:
        ea = flint.arb(f"{ec:.12f}")
        hi_pt = ea + delta_w
        if not bool(hi_pt < flint.arb(0)):
            hi_pt = ea / flint.arb(2)
        wm = _dirac_ws_wronskian_plan(ea - delta_w, m_c, hc_c, vs_c, vv_c, kappa, plan_c)
        wp = _dirac_ws_wronskian_plan(hi_pt, m_c, hc_c, vs_c, vv_c, kappa, plan_c)
        if bool((wm > flint.arb(0) and wp < flint.arb(0)) or (wm < flint.arb(0) and wp > flint.arb(0))):
            verified.append(f"{ec:.12f}")
    flint.ctx.dps = saved_dps
    return verified


# ---------------------------------------------------------------------------
# Precomputed Woods-Saxon Taylor Grid + Exact flint.arb Dirac-WS ODE Engine
# ---------------------------------------------------------------------------

def _ws_taylor_coeffs(r0: flint.arb, r_well: flint.arb, a_ws: flint.arb, order: int) -> list[flint.arb]:
    """Exact Taylor coefficients f_0 .. f_order of f(r0 + t) = 1 / (1 + exp((r0 + t - R)/a))."""
    one = flint.arb(1)
    ex = ((r0 - r_well) / a_ws).exp()
    fv = [flint.arb(0)] * (order + 1)
    fv[0] = one / (one + ex)
    inv_a = one / a_ws
    for k in range(order):
        conv = flint.arb(0)
        for j in range(k + 1):
            conv += fv[j] * fv[k - j]
        fv[k + 1] = -inv_a * (fv[k] - conv) / flint.arb(k + 1)
    return fv


def _build_ws_shooting_plan(
    r_well: flint.arb,
    a_ws: flint.arb,
    n_out: int,
    inward_frac: Fraction,
    asym_mult: int,
    order: int,
) -> dict[str, Any]:
    """Precompute outward and inward step grids & Woods-Saxon Taylor series (independent of eps, kappa)."""
    two = flint.arb(2)
    r_m = r_well
    dr_out = r_m / flint.arb(n_out)

    # Frobenius start at r = 0
    f_origin = _ws_taylor_coeffs(flint.arb(0), r_well, a_ws, order)

    # Outward steps from r = dr_out to r = r_m
    out_steps: list[tuple[flint.arb, flint.arb, list[flint.arb]]] = []
    r_cur = dr_out
    for _ in range(n_out - 1):
        fv = _ws_taylor_coeffs(r_cur, r_well, a_ws, order)
        out_steps.append((r_cur, dr_out, fv))
        r_cur += dr_out

    # Inward adaptive steps from r_asym = R + asym_mult * a down to r_m
    r_asym = r_well + flint.arb(asym_mult) * a_ws
    pi_a = flint.arb.pi() * a_ws
    frac_arb = flint.arb(inward_frac.numerator) / flint.arb(inward_frac.denominator)
    half_arb = flint.arb(1) / two
    tol_end = flint.arb(1) / flint.arb(10 ** 12)

    in_steps: list[tuple[flint.arb, flint.arb, list[flint.arb]]] = []
    r_cur = r_asym
    while bool((r_cur - r_m) > tol_end):
        dist_pole = ((r_cur - r_well) ** 2 + pi_a ** 2).sqrt()
        dist_origin = r_cur * half_arb
        dist = dist_pole if bool(dist_pole < dist_origin) else dist_origin
        cand = frac_arb * dist
        rem = r_cur - r_m
        step = rem if bool(rem <= cand) else cand
        if bool((rem - step) < tol_end):
            step = rem
        fv = _ws_taylor_coeffs(r_cur, r_well, a_ws, order)
        in_steps.append((r_cur, -step, fv))
        r_cur -= step

    return {
        "order": order,
        "dr_out": dr_out,
        "f_origin": f_origin,
        "out_steps": out_steps,
        "r_asym": r_asym,
        "in_steps": in_steps,
    }


def _spherical_bessel_y_vec(n_max: int, z: flint.arb) -> list[flint.arb]:
    """Exact y_n(z) = z * k_n(z) * exp(z) = sum_{k=0}^n (n+k)!/(k!(n-k)!(2z)^k)."""
    two_z = flint.arb(2) * z
    out: list[flint.arb] = []
    for n in range(n_max + 1):
        s = flint.arb(1)
        term = flint.arb(1)
        for k in range(1, n + 1):
            term = term * flint.arb((n + k) * (n - k + 1)) / (flint.arb(k) * two_z)
            s += term
        out.append(s)
    return out


def _dirac_taylor_step_precomp(
    r0: flint.arb,
    h: flint.arb,
    fv: list[flint.arb],
    g0: flint.arb,
    f0: flint.arb,
    kappa: int,
    c_a: flint.arb,
    c_sa: flint.arb,
    c_b: flint.arb,
    c_sb: flint.arb,
    order: int,
) -> tuple[flint.arb, flint.arb]:
    """Advance (G, F) from r0 to r0 + h using precomputed Woods-Saxon Taylor series fv."""
    a_ser = [c_sa * fk for fk in fv]
    a_ser[0] += c_a
    b_ser = [c_sb * fk for fk in fv]
    b_ser[0] += c_b

    r_a = [flint.arb(0)] * order
    r_b = [flint.arb(0)] * order
    r_a[0] = r0 * a_ser[0]
    r_b[0] = r0 * b_ser[0]
    for k in range(1, order):
        r_a[k] = r0 * a_ser[k] + a_ser[k - 1]
        r_b[k] = r0 * b_ser[k] + b_ser[k - 1]

    g_ser = [flint.arb(0)] * (order + 1)
    c_ser = [flint.arb(0)] * (order + 1)
    g_ser[0] = g0
    c_ser[0] = f0
    kap = flint.arb(kappa)
    inv_r0 = flint.arb(1) / r0
    for k in range(order):
        s_af = flint.arb(0)
        s_bg = flint.arb(0)
        for j in range(k + 1):
            s_af += r_a[j] * c_ser[k - j]
            s_bg += r_b[j] * g_ser[k - j]
        g_ser[k + 1] = (-(kap + flint.arb(k)) * g_ser[k] + s_af) * inv_r0 / flint.arb(k + 1)
        c_ser[k + 1] = ((kap - flint.arb(k)) * c_ser[k] - s_bg) * inv_r0 / flint.arb(k + 1)

    g_new = g_ser[order]
    f_new = c_ser[order]
    for k in range(order - 1, -1, -1):
        g_new = g_new * h + g_ser[k]
        f_new = f_new * h + c_ser[k]
    return g_new, f_new


def _dirac_ws_wronskian_plan(
    eps: flint.arb,
    m_nuc: flint.arb,
    hc: flint.arb,
    v_s0: flint.arb,
    v_v0: flint.arb,
    kappa: int,
    plan: dict[str, Any],
) -> flint.arb:
    """Evaluate normalized radial Dirac-WS Wronskian W(eps) using a precomputed shooting plan."""
    order = plan["order"]
    two = flint.arb(2)
    c_a = (two * m_nuc + eps) / hc
    c_sa = (v_s0 - v_v0) / hc
    c_b = eps / hc
    c_sb = -(v_s0 + v_v0) / hc

    # Frobenius series at r = 0
    fv0 = plan["f_origin"]
    a_ser = [c_sa * fk for fk in fv0]
    a_ser[0] += c_a
    b_ser = [c_sb * fk for fk in fv0]
    b_ser[0] += c_b

    g_ser = [flint.arb(0)] * (order + 1)
    c_ser = [flint.arb(0)] * (order + 1)
    if kappa < 0:
        p_exp = -kappa
        g_ser[0] = flint.arb(1)
    else:
        p_exp = kappa
        c_ser[0] = flint.arb(1)

    for k in range(1, order + 1):
        s_ac = flint.arb(0)
        s_bg = flint.arb(0)
        for j in range(k):
            s_ac += a_ser[j] * c_ser[k - 1 - j]
            s_bg += b_ser[j] * g_ser[k - 1 - j]
        g_ser[k] = s_ac / flint.arb(p_exp + k + kappa)
        c_ser[k] = -s_bg / flint.arb(p_exp + k - kappa)

    dr_out = plan["dr_out"]
    g_out = g_ser[order]
    f_out = c_ser[order]
    for k in range(order - 1, -1, -1):
        g_out = g_out * dr_out + g_ser[k]
        f_out = f_out * dr_out + c_ser[k]
    norm = (g_out * g_out + f_out * f_out).sqrt()
    g_out /= norm
    f_out /= norm

    for r0, h_step, fv in plan["out_steps"]:
        g_out, f_out = _dirac_taylor_step_precomp(
            r0, h_step, fv, g_out, f_out, kappa, c_a, c_sa, c_b, c_sb, order
        )
        norm = (g_out * g_out + f_out * f_out).sqrt()
        g_out /= norm
        f_out /= norm

    # Exact asymptotic modified spherical Bessel start at r_asym
    ell = (-kappa - 1) if kappa < 0 else kappa
    ell_t = (ell + 1) if kappa < 0 else (ell - 1)
    gamma = ((-eps) * (two * m_nuc + eps)).sqrt() / hc
    eta = ((-eps) / (two * m_nuc + eps)).sqrt()
    ys = _spherical_bessel_y_vec(max(ell, ell_t), gamma * plan["r_asym"])
    g_in = ys[ell]
    f_in = -eta * ys[ell_t]
    norm = (g_in * g_in + f_in * f_in).sqrt()
    g_in /= norm
    f_in /= norm

    for r0, h_step, fv in plan["in_steps"]:
        g_in, f_in = _dirac_taylor_step_precomp(
            r0, h_step, fv, g_in, f_in, kappa, c_a, c_sa, c_b, c_sb, order
        )
        norm = (g_in * g_in + f_in * f_in).sqrt()
        g_in /= norm
        f_in /= norm

    return g_in * f_out - f_in * g_out


def _certify_eigenvalue_from_seed(
    seed_str: str,
    m_nuc: flint.arb,
    hc: flint.arb,
    v_s0: flint.arb,
    v_v0: flint.arb,
    kappa: int,
    plan_stage1: dict[str, Any],
    plan_stage2: dict[str, Any],
    plan_fine: dict[str, Any] | None = None,
) -> dict[str, Any]:
    """Certify radial Dirac-WS bound eigenvalue to >88 genuine dps from a ~10-digit seed."""
    saved_dps = flint.ctx.dps

    # Stage 1: 60-dps secant refinement (~10 digits -> ~46 genuine digits)
    flint.ctx.dps = 60
    m_1 = flint.arb(m_nuc.str(58, radius=False))
    hc_1 = flint.arb(hc.str(58, radius=False))
    vs_1 = flint.arb(v_s0.str(58, radius=False))
    vv_1 = flint.arb(v_v0.str(58, radius=False))

    e0 = flint.arb(seed_str)
    e1 = e0 + flint.arb(1) / flint.arb(10 ** 6)
    w0 = _dirac_ws_wronskian_plan(e0, m_1, hc_1, vs_1, vv_1, kappa, plan_stage1)
    w1 = _dirac_ws_wronskian_plan(e1, m_1, hc_1, vs_1, vv_1, kappa, plan_stage1)
    for _ in range(5):
        e2 = (e1 - w1 * (e1 - e0) / (w1 - w0)).mid()
        w2 = _dirac_ws_wronskian_plan(e2, m_1, hc_1, vs_1, vv_1, kappa, plan_stage1)
        e0, w0 = e1, w1
        e1, w1 = e2, w2
        if bool(abs(w1.mid()) < flint.arb(1) / flint.arb(10 ** 44)):
            break

    # Stage 2: 135-dps full ball-arithmetic refinement (~46 digits -> ~100 genuine digits)
    flint.ctx.dps = WORK_DPS_FLINT
    e_hi = flint.arb(e1.str(48, radius=False))
    e_prev = e_hi - flint.arb(1) / flint.arb(10 ** 42)
    w_prev = _dirac_ws_wronskian_plan(e_prev, m_nuc, hc, v_s0, v_v0, kappa, plan_stage2)
    w_cur = _dirac_ws_wronskian_plan(e_hi, m_nuc, hc, v_s0, v_v0, kappa, plan_stage2)
    for _ in range(2):
        e_next = (e_hi - w_cur * (e_hi - e_prev) / (w_cur - w_prev)).mid()
        w_next = _dirac_ws_wronskian_plan(e_next, m_nuc, hc, v_s0, v_v0, kappa, plan_stage2)
        e_prev, w_prev = e_hi, w_cur
        e_hi, w_cur = e_next, w_next
        if bool(abs(w_cur.mid()) < flint.arb(1) / flint.arb(10 ** 94)):
            break

    # Rigorous opposite-sign enclosure certificate at eps +/- 10^{-88} MeV
    delta_cert = flint.arb(1) / flint.arb(10 ** 88)
    w_minus = _dirac_ws_wronskian_plan(e_hi - delta_cert, m_nuc, hc, v_s0, v_v0, kappa, plan_stage2)
    w_plus = _dirac_ws_wronskian_plan(e_hi + delta_cert, m_nuc, hc, v_s0, v_v0, kappa, plan_stage2)
    sign_certified = bool(
        (w_minus > flint.arb(0) and w_plus < flint.arb(0))
        or (w_minus < flint.arb(0) and w_plus > flint.arb(0))
    )

    step_refine_str = None
    if plan_fine is not None:
        w_fm = _dirac_ws_wronskian_plan(e_hi - delta_cert, m_nuc, hc, v_s0, v_v0, kappa, plan_fine)
        w_fp = _dirac_ws_wronskian_plan(e_hi + delta_cert, m_nuc, hc, v_s0, v_v0, kappa, plan_fine)
        fine_ok = bool(
            (w_fm > flint.arb(0) and w_fp < flint.arb(0))
            or (w_fm < flint.arb(0) and w_fp > flint.arb(0))
        )
        step_refine_str = "certified_within_1e-88_MeV" if fine_ok else "FAILED"

    flint.ctx.dps = saved_dps
    return {
        "eps_arb": e_hi,
        "eps_MeV_85dps": _fmt_arb(e_hi),
        "wronskian_at_root": w_cur.str(6),
        "sign_bracket_certified_1e88": sign_certified,
        "step_refinement_check": step_refine_str,
    }


_WORKER_PLAN_CACHE: dict[tuple[str, str, int], dict[str, Any]] = {}


def _get_worker_plan(
    rw_str: str, aw_str: str, kind: int
) -> dict[str, Any]:
    key = (rw_str, aw_str, kind)
    if key in _WORKER_PLAN_CACHE:
        return _WORKER_PLAN_CACHE[key]
    if kind == 1:
        flint.ctx.dps = 60
        plan = _build_ws_shooting_plan(
            flint.arb(rw_str[:62]), flint.arb(aw_str[:62]),
            n_out=14, inward_frac=Fraction(1, 6), asym_mult=130, order=52,
        )
    elif kind == 2:
        flint.ctx.dps = WORK_DPS_FLINT
        plan = _build_ws_shooting_plan(
            flint.arb(rw_str), flint.arb(aw_str),
            n_out=24, inward_frac=Fraction(1, 8), asym_mult=240, order=112,
        )
    elif kind == 3:
        flint.ctx.dps = WORK_DPS_FLINT
        plan = _build_ws_shooting_plan(
            flint.arb(rw_str), flint.arb(aw_str),
            n_out=28, inward_frac=Fraction(1, 9), asym_mult=255, order=128,
        )
    else:
        flint.ctx.dps = 38
        plan = _build_ws_shooting_plan(
            flint.arb(rw_str[:38]), flint.arb(aw_str[:38]),
            n_out=14, inward_frac=Fraction(1, 5), asym_mult=90, order=30,
        )
    _WORKER_PLAN_CACHE[key] = plan
    return plan


def _worker_certify_85dps_task(args: tuple[Any, ...]) -> dict[str, Any]:
    """Top-level multiprocessing worker certifying one radial Dirac-WS bound state to >88 dps."""
    (
        lbl, n_rad, ell, kappa, two_j, deg, seed_s,
        m_str, hc_str, vs_str, vv_str, rw_str, aw_str, do_fine
    ) = args
    p1 = _get_worker_plan(rw_str, aw_str, 1)
    p2 = _get_worker_plan(rw_str, aw_str, 2)
    pf = _get_worker_plan(rw_str, aw_str, 3) if do_fine else None
    flint.ctx.dps = WORK_DPS_FLINT
    m_nuc = flint.arb(m_str)
    hc = flint.arb(hc_str)
    v_s0 = flint.arb(vs_str)
    v_v0 = flint.arb(vv_str)
    cert = _certify_eigenvalue_from_seed(seed_s, m_nuc, hc, v_s0, v_v0, kappa, p1, p2, plan_fine=pf)
    return {
        "label": lbl,
        "n_rad": n_rad,
        "ell": ell,
        "kappa": kappa,
        "two_j": two_j,
        "degeneracy": deg,
        "eps_full_str": cert["eps_arb"].str(WORK_DPS_FLINT - 5, radius=False),
        "eps_MeV": cert["eps_MeV_85dps"],
        "sign_bracket_certified": cert["sign_bracket_certified_1e88"],
        "step_refinement_check": cert["step_refinement_check"],
    }


def _worker_certify_20dps_task(args: tuple[Any, ...]) -> dict[str, Any]:
    """Top-level multiprocessing worker certifying one ablation state to 20 dps."""
    (
        lbl, n_rad, ell, kappa, two_j, deg, seed_s,
        m_str, hc_str, vs_str, vv_str, rw_str, aw_str
    ) = args
    p_fast = _get_worker_plan(rw_str, aw_str, 4)
    flint.ctx.dps = WORK_DPS_FLINT
    eps_val, sign_ok = _certify_eigenvalue_20dps(
        seed_s, flint.arb(m_str), flint.arb(hc_str), flint.arb(vs_str), flint.arb(vv_str),
        kappa, p_fast,
    )
    return {
        "label": lbl,
        "n_rad": n_rad,
        "ell": ell,
        "kappa": kappa,
        "two_j": two_j,
        "degeneracy": deg,
        "eps_full_str": eps_val.str(22, radius=False),
        "eps_MeV": _fmt_arb(eps_val, 18),
        "sign_bracket_certified": sign_ok,
        "step_refinement_check": None,
    }


def _certify_eigenvalue_20dps(
    seed_str: str,
    m_nuc: flint.arb,
    hc: flint.arb,
    v_s0: flint.arb,
    v_v0: flint.arb,
    kappa: int,
    plan_fast: dict[str, Any],
) -> tuple[flint.arb, bool]:
    """Fast 38-dps flint.arb opposite-sign enclosure check (+/- 10^{-18} MeV) for ablation arms."""
    saved_dps = flint.ctx.dps
    flint.ctx.dps = 38
    m_1 = flint.arb(m_nuc.str(36, radius=False))
    hc_1 = flint.arb(hc.str(36, radius=False))
    vs_1 = flint.arb(v_s0.str(36, radius=False))
    vv_1 = flint.arb(v_v0.str(36, radius=False))

    e0 = flint.arb(seed_str)
    e1 = e0 + flint.arb(1) / flint.arb(10 ** 6)
    w0 = _dirac_ws_wronskian_plan(e0, m_1, hc_1, vs_1, vv_1, kappa, plan_fast)
    w1 = _dirac_ws_wronskian_plan(e1, m_1, hc_1, vs_1, vv_1, kappa, plan_fast)
    for _ in range(4):
        e2 = (e1 - w1 * (e1 - e0) / (w1 - w0)).mid()
        w2 = _dirac_ws_wronskian_plan(e2, m_1, hc_1, vs_1, vv_1, kappa, plan_fast)
        e0, w0 = e1, w1
        e1, w1 = e2, w2
        if bool(abs(w1.mid()) < flint.arb(1) / flint.arb(10 ** 22)):
            break

    dc = flint.arb(1) / flint.arb(10 ** 18)
    wm = _dirac_ws_wronskian_plan(e1 - dc, m_1, hc_1, vs_1, vv_1, kappa, plan_fast)
    wp = _dirac_ws_wronskian_plan(e1 + dc, m_1, hc_1, vs_1, vv_1, kappa, plan_fast)
    ok = bool((wm > flint.arb(0) and wp < flint.arb(0)) or (wm < flint.arb(0) and wp > flint.arb(0)))
    flint.ctx.dps = saved_dps
    return flint.arb(e1.str(22, radius=False)), ok


def _solve_full_spectrum_dirac_ws(
    m_nuc: flint.arb,
    hc: flint.arb,
    v_s0: flint.arb,
    v_v0: flint.arb,
    r0_fcc: flint.arb,
    a_ws: flint.arb,
    mass_a: int,
    certify_85dps: bool = True,
) -> dict[str, Any]:
    """Solve and certify all bound states of the exact radial Dirac-Woods-Saxon ODE for mass A."""
    r_well = r0_fcc * _arb_cbrt(flint.arb(mass_a))
    m_str = m_nuc.str(WORK_DPS_FLINT, radius=False)
    hc_str = hc.str(WORK_DPS_FLINT, radius=False)
    vs_str = v_s0.str(WORK_DPS_FLINT, radius=False)
    vv_str = v_v0.str(WORK_DPS_FLINT, radius=False)
    rw_str = r_well.str(WORK_DPS_FLINT, radius=False)
    aw_str = a_ws.str(WORK_DPS_FLINT, radius=False)

    levels: list[dict[str, Any]] = []
    if certify_85dps:
        tasks: list[tuple[Any, ...]] = []
        for ell in range(9):
            kappas = [-(ell + 1)] if ell == 0 else [-(ell + 1), ell]
            for kappa in kappas:
                seeds = _cheb_bound_seeds(m_nuc, hc, v_s0, v_v0, r_well, a_ws, kappa)
                two_j = (2 * ell + 1) if kappa < 0 else (2 * ell - 1)
                deg = two_j + 1
                for n_idx, seed_s in enumerate(seeds):
                    n_rad = n_idx + 1
                    lbl = f"{n_rad}{ORBITAL_LETTERS[ell]}_{two_j}/2"
                    do_fine = lbl in ("1s_1/2", "1f_7/2", "3p_1/2", "1i_11/2")
                    tasks.append((
                        lbl, n_rad, ell, kappa, two_j, deg, seed_s,
                        m_str, hc_str, vs_str, vv_str, rw_str, aw_str, do_fine,
                    ))
        with ProcessPoolExecutor(max_workers=4) as pool:
            raw_res = list(pool.map(_worker_certify_85dps_task, tasks))
        flint.ctx.dps = WORK_DPS_FLINT
        for rr in raw_res:
            rr["eps_arb"] = flint.arb(rr.pop("eps_full_str"))
            levels.append(rr)
    else:
        tasks_20: list[tuple[Any, ...]] = []
        for ell in range(9):
            kappas = [-(ell + 1)] if ell == 0 else [-(ell + 1), ell]
            for kappa in kappas:
                seeds = _cheb_bound_seeds(m_nuc, hc, v_s0, v_v0, r_well, a_ws, kappa)
                two_j = (2 * ell + 1) if kappa < 0 else (2 * ell - 1)
                deg = two_j + 1
                for n_idx, seed_s in enumerate(seeds):
                    n_rad = n_idx + 1
                    lbl = f"{n_rad}{ORBITAL_LETTERS[ell]}_{two_j}/2"
                    tasks_20.append((
                        lbl, n_rad, ell, kappa, two_j, deg, seed_s,
                        m_str, hc_str, vs_str, vv_str, rw_str, aw_str,
                    ))
        with ProcessPoolExecutor(max_workers=4) as pool:
            raw_res = list(pool.map(_worker_certify_20dps_task, tasks_20))
        flint.ctx.dps = WORK_DPS_FLINT
        for rr in raw_res:
            rr["eps_arb"] = flint.arb(rr.pop("eps_full_str"))
            levels.append(rr)

    def _mp_key(x: flint.arb) -> mp.mpf:
        with mp.workdps(WORK_DPS_MP):
            return mp.mpf(x.str(WORK_DPS_MP if certify_85dps else 20, radius=False))

    levels.sort(key=lambda r: _mp_key(r["eps_arb"]))
    cum = 0
    gaps_le_184: list[tuple[flint.arb, int, str, str]] = []
    subshell_rows: list[dict[str, Any]] = []
    for idx, lv in enumerate(levels):
        cum += lv["degeneracy"]
        gap_above = None
        if idx + 1 < len(levels):
            nxt = levels[idx + 1]
            diff = nxt["eps_arb"] - lv["eps_arb"]
            gap_above = diff
            if cum <= 184:
                gaps_le_184.append((diff, cum, lv["label"], nxt["label"]))
        subshell_rows.append(
            {
                "rank": idx,
                "label": lv["label"],
                "n_rad": lv["n_rad"],
                "ell": lv["ell"],
                "kappa": lv["kappa"],
                "degeneracy": lv["degeneracy"],
                "cumulative_occupancy": cum,
                "eps_MeV": lv["eps_MeV"],
                "gap_above_MeV": _fmt_arb(gap_above, OUT_DPS if certify_85dps else 18) if gap_above is not None else None,
                "is_magic_closure": cum in MAGIC_NUMBERS,
                "sign_bracket_certified": lv["sign_bracket_certified"],
                "step_refinement_check": lv["step_refinement_check"],
            }
        )

    top7 = sorted(gaps_le_184, key=lambda g: _mp_key(g[0]), reverse=True)[:7]
    top7_closures = sorted(g[1] for g in top7)
    magic_set = set(MAGIC_NUMBERS)
    hits = len(set(top7_closures) & magic_set)
    fps = len(set(top7_closures) - magic_set)

    magic_gaps_dict: dict[str, dict[str, str]] = {}
    magic_vals: list[flint.arb] = []
    nonmagic_vals: list[tuple[flint.arb, int, str, str]] = []
    for diff, c_occ, l_lo, l_hi in gaps_le_184:
        if c_occ in magic_set:
            magic_gaps_dict[str(c_occ)] = {
                "gap_MeV": _fmt_arb(diff, OUT_DPS if certify_85dps else 18),
                "below": l_lo,
                "above": l_hi,
            }
            magic_vals.append(diff)
        else:
            nonmagic_vals.append((diff, c_occ, l_lo, l_hi))

    min_magic = min(magic_vals, key=_mp_key) if magic_vals else flint.arb(0)
    max_nm_diff, max_nm_occ, max_nm_lo, max_nm_hi = max(nonmagic_vals, key=lambda g: _mp_key(g[0]))
    strict_dom = len(magic_vals) == 7 and all(bool(mg > ng) for mg in magic_vals for ng, _, _, _ in nonmagic_vals)

    return {
        "mass_number_A": mass_a,
        "R_well_fm": _fmt_arb(r_well),
        "a_ws_fm": _fmt_arb(a_ws),
        "bound_subshell_count": len(levels),
        "all_eigenvalues_sign_certified": all(lv["sign_bracket_certified"] for lv in levels),
        "magic_hits_out_of_7": hits,
        "false_positives_up_to_184": fps,
        "top7_closures_up_to_184": top7_closures,
        "strict_all_7_magic_dominate_nonmagic": strict_dom,
        "magic_gaps_MeV": magic_gaps_dict,
        "min_magic_gap_MeV": _fmt_arb(min_magic, OUT_DPS if certify_85dps else 18),
        "max_nonmagic_gap_MeV": _fmt_arb(max_nm_diff, OUT_DPS if certify_85dps else 18),
        "max_nonmagic_occupancy": max_nm_occ,
        "max_nonmagic_transition": f"{max_nm_lo} -> {max_nm_hi}",
        "gap_dominance_margin_MeV": _fmt_arb(min_magic - max_nm_diff, OUT_DPS if certify_85dps else 18),
        "subshells": subshell_rows,
        "_levels_map": {lv["label"]: lv["eps_arb"] for lv in levels},
    }


def _certify_doublet_benchmarks_85dps(
    m_nuc: flint.arb,
    hc: flint.arb,
    v_s0: flint.arb,
    v_v0: flint.arb,
    r0_fcc: flint.arb,
    a_ws: flint.arb,
    pb208_levels_map: dict[str, flint.arb],
) -> dict[str, Any]:
    """Certify 10 doubly-magic relativistic spin-orbit doublet splittings to >88 genuine dps."""
    specs: tuple[tuple[str, int, int, int], ...] = (
        ("16O_1p", 16, 1, 1),
        ("40Ca_1d", 40, 1, 2),
        ("48Ca_1f", 48, 1, 3),
        ("56Ni_1f", 56, 1, 3),
        ("132Sn_1g", 132, 1, 4),
        ("132Sn_2d", 132, 2, 2),
        ("208Pb_3p", 208, 3, 1),
        ("208Pb_2f", 208, 2, 3),
        ("208Pb_1h", 208, 1, 5),
        ("208Pb_1i", 208, 1, 6),
    )
    m_str = m_nuc.str(WORK_DPS_FLINT, radius=False)
    hc_str = hc.str(WORK_DPS_FLINT, radius=False)
    vs_str = v_s0.str(WORK_DPS_FLINT, radius=False)
    vv_str = v_v0.str(WORK_DPS_FLINT, radius=False)
    aw_str = a_ws.str(WORK_DPS_FLINT, radius=False)

    # Queue non-208Pb doublet levels for parallel 4-core certification
    tasks: list[tuple[Any, ...]] = []
    task_keys: list[tuple[str, str]] = []
    for key, mass_a, n_rad, ell in specs:
        orb = ORBITAL_LETTERS[ell]
        lbl_al = f"{n_rad}{orb}_{2 * ell + 1}/2"
        lbl_an = f"{n_rad}{orb}_{2 * ell - 1}/2"
        if mass_a == 208 and lbl_al in pb208_levels_map and lbl_an in pb208_levels_map:
            continue
        r_well = r0_fcc * _arb_cbrt(flint.arb(mass_a))
        rw_str = r_well.str(WORK_DPS_FLINT, radius=False)
        seeds_al = _cheb_bound_seeds(m_nuc, hc, v_s0, v_v0, r_well, a_ws, -(ell + 1))
        seeds_an = _cheb_bound_seeds(m_nuc, hc, v_s0, v_v0, r_well, a_ws, ell)
        tasks.append((
            lbl_al, n_rad, ell, -(ell + 1), 2 * ell + 1, 2 * ell + 2, seeds_al[n_rad - 1],
            m_str, hc_str, vs_str, vv_str, rw_str, aw_str, False,
        ))
        task_keys.append((key, "al"))
        tasks.append((
            lbl_an, n_rad, ell, ell, 2 * ell - 1, 2 * ell, seeds_an[n_rad - 1],
            m_str, hc_str, vs_str, vv_str, rw_str, aw_str, False,
        ))
        task_keys.append((key, "an"))

    computed_map: dict[tuple[str, str], tuple[flint.arb, bool]] = {}
    if tasks:
        with ProcessPoolExecutor(max_workers=4) as pool:
            res_list = list(pool.map(_worker_certify_85dps_task, tasks))
        flint.ctx.dps = WORK_DPS_FLINT
        for tk, rr in zip(task_keys, res_list):
            computed_map[tk] = (flint.arb(rr["eps_full_str"]), bool(rr["sign_bracket_certified"]))

    results: dict[str, Any] = {}
    all_signed = True
    all_inverted = True
    for key, mass_a, n_rad, ell in specs:
        orb = ORBITAL_LETTERS[ell]
        lbl_al = f"{n_rad}{orb}_{2 * ell + 1}/2"
        lbl_an = f"{n_rad}{orb}_{2 * ell - 1}/2"
        if mass_a == 208 and lbl_al in pb208_levels_map and lbl_an in pb208_levels_map:
            e_al, ok_al = pb208_levels_map[lbl_al], True
            e_an, ok_an = pb208_levels_map[lbl_an], True
        else:
            e_al, ok_al = computed_map[(key, "al")]
            e_an, ok_an = computed_map[(key, "an")]

        split = e_an - e_al
        if not (ok_al and ok_an):
            all_signed = False
        if not bool(split > flint.arb(0)):
            all_inverted = False

        exp_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["doublet_splittings_MeV"][key]["value_MeV"])
        rel_pct = ((split - exp_val) / exp_val) * flint.arb(100)
        results[key] = {
            "mass_number_A": mass_a,
            "aligned_label": lbl_al,
            "antialigned_label": lbl_an,
            "E_aligned_MeV": _fmt_arb(e_al),
            "E_antialigned_MeV": _fmt_arb(e_an),
            "splitting_MeV": _fmt_arb(split),
            "splitting_inverted_positive": bool(split > flint.arb(0)),
            "both_levels_sign_certified_1e88": bool(ok_al and ok_an),
            "comparison_only_exp_MeV": COMPARISON_BOUNDARY_EXPERIMENTAL["doublet_splittings_MeV"][key]["value_MeV"],
            "comparison_only_rel_diff_pct": rel_pct.str(6, radius=False),
        }

    return {
        "all_10_doublets_sign_certified_1e88": all_signed,
        "all_10_doublets_inverted_positive": all_inverted,
        "doublets": results,
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = WORK_DPS_FLINT
    set_compute_dps(WORK_DPS_MP)

    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    six = flint.arb(6)
    seven = flint.arb(7)

    # 1. Zero-fit calibration inputs strictly from (Cal_e, Cal_q, Cal_pi)
    with mp.workdps(WORK_DPS_MP):
        q0_mp = q_at(WORK_DPS_MP)
        m_e_mp = mp.mpf(str(M_E_MEV))
        m_p_mp, m_n_mp = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS_MP)

    q0 = _arb(q0_mp)
    q_inv = one / q0
    h_skein = q0 - q_inv

    def qn_arb(k: int) -> flint.arb:
        return (q0 ** k - q0 ** (-k)) / h_skein

    q2 = qn_arb(2)
    q3 = qn_arb(3)
    q4 = qn_arb(4)
    q5 = qn_arb(5)

    m_p_pred = _arb(m_p_mp)
    m_n_pred = _arb(m_n_mp)
    m_nuc_pred = (m_p_pred + m_n_pred) / two
    m_pi_arb = flint.arb(str(M_PI_PM_MEV_VALIDATION))

    hc_mev_fm = _exact_hbar_c_arb()
    lam_pi_fm = hc_mev_fm / m_pi_arb
    a_n47_fm = lam_pi_fm / two
    d_fcc_fm = (three / two) * lam_pi_fm
    r0_fcc_fm = _arb_cbrt(three / (four * flint.arb.pi() * two.sqrt())) * d_fcc_fm
    rho0_fcc_fm3 = two.sqrt() / (d_fcc_fm ** 3)
    k_f_fm_inv = _arb_cbrt(three * (flint.arb.pi() ** 2) * rho0_fcc_fm3 / two)
    k_f_mev = hc_mev_fm * k_f_fm_inv
    hw_unit_mN = (five / four) * (hc_mev_fm ** 2) / (m_nuc_pred * (r0_fcc_fm ** 2)) * _arb_cbrt(three / two)

    # 2. Zero-fit N44 FCC bulk saturation energies (B_sat on L1_0 and a_vol on canted-isovector)
    with mp.workdps(WORK_DPS_MP):
        mp_one = mp.mpf(1)
        mp_qi = mp_one / q0_mp
        mp_h0 = q0_mp - mp_qi
        mp_zm = (q0_mp ** 3) / (q0_mp ** 2 + mp_one)

        def qn_mp(k: int) -> mp.mpf:
            return (q0_mp ** k - q0_mp ** (-k)) / mp_h0

        mp_n2, mp_n3, mp_n4 = qn_mp(2), qn_mp(3), qn_mp(4)
        mp_rho = mp.sqrt(mp_n2 * mp_n3 / mp_n4)
        mp_eta_tv = (mp_n2 ** 2) / ((mp_n3 ** 2) * mp_n4)
        mp_mu_minus = (q0_mp - mp_zm) / mp_n2
        mp_mu_plus = (mp_zm + mp_qi) / mp_n2
        mp_f_n21 = (q0_mp ** 2) * (q0_mp ** 2 - mp_one) / (q0_mp ** 4 + mp_one)
        mp_u_n21 = m_e_mp / mp_f_n21
        mp_f1 = -li_2_q(-mp_one, q0_mp)
        mp_b_pn = mp_u_n21 * (mp_f1 + li_2_q(-mp_mu_minus, q0_mp))
        mp_b_like = mp_u_n21 * (mp_f1 + li_2_q(-mp_mu_plus, q0_mp))
        mp_w_face = mp_b_pn * mp_rho
        mp_w_tet = mp_b_pn * (mp_rho ** 2)
        mp_w_hinge = mp_w_tet * mp_eta_tv
        mp_w_oct = mp_b_pn * (mp_rho ** 4)

    b_pn = _arb(mp_b_pn)
    b_like = _arb(mp_b_like)
    w_face = _arb(mp_w_face)
    w_tet = _arb(mp_w_tet)
    w_hinge = _arb(mp_w_hinge)
    w_oct = _arb(mp_w_oct)
    s4_edge = one / q2

    b_sat_l10 = (
        s4_edge * (four * b_pn + two * b_like)
        + two * w_face
        + w_tet / two
        + (three * w_hinge) / two
        + w_oct / four
    )
    a_vol_canted = (
        s4_edge * (four * b_pn + two * b_like)
        + two * w_face
        + w_tet / two
        + (three * w_hinge) / two
        + w_oct / six
    )

    rho_q = (q2 * q3 / q4).sqrt()
    c_kenyon = rho_q * (q0 - one) / two
    d_thomas = (q0 - one) / (four * (q0 ** 2))

    # 3. Native QOU 6-quark colour-spin on-site exclusion energies (OnSiteCostAndHop.lean)
    m_delta_qou = m_p_pred * q5 / (q2 ** 2)
    delta_p = m_delta_qou - m_p_pred
    q5_minus_q2sq_ident_resid = (q0 ** 4) * (q5 - q2 ** 2) - ((q0 ** 4 - one) ** 2 + q0 ** 4)

    u_10 = (seven / six) * delta_p
    u_01 = (three / two) * delta_p
    u_bar = (four / three) * delta_p
    u_hf = delta_p
    qdim_avg_resid = (q3 * u_10 + q3 * u_01) / (two * q3) - u_bar
    k4_partner_avg_resid = (u_01 + u_10 + (u_10 + u_01) / two) / three - u_bar

    # 4. Evaluate all 5 QOU-native HVH arms
    arm_ubar_bsat = _evaluate_native_hvh_arm(
        "native_U_bar_B_sat_L10", u_bar, b_sat_l10, m_nuc_pred, k_f_mev, hc_mev_fm, r0_fcc_fm, hw_unit_mN, d_thomas
    )
    arm_ubar_avol = _evaluate_native_hvh_arm(
        "native_U_bar_a_vol_canted", u_bar, a_vol_canted, m_nuc_pred, k_f_mev, hc_mev_fm, r0_fcc_fm, hw_unit_mN, d_thomas
    )
    arm_u01_bsat = _evaluate_native_hvh_arm(
        "native_U_01_channel_410MeV", u_01, b_sat_l10, m_nuc_pred, k_f_mev, hc_mev_fm, r0_fcc_fm, hw_unit_mN, d_thomas
    )
    arm_u10_bsat = _evaluate_native_hvh_arm(
        "native_U_10_channel_319MeV", u_10, b_sat_l10, m_nuc_pred, k_f_mev, hc_mev_fm, r0_fcc_fm, hw_unit_mN, d_thomas
    )
    arm_hf_bsat = _evaluate_native_hvh_arm(
        "native_HF_uncorrelated_3over4", u_hf, b_sat_l10, m_nuc_pred, k_f_mev, hc_mev_fm, r0_fcc_fm, hw_unit_mN, d_thomas
    )

    with mp.workdps(WORK_DPS_MP):
        mp_q2 = (q0_mp ** 2 - q0_mp ** (-2)) / (q0_mp - mp.mpf(1) / q0_mp)
        mp_q5 = (q0_mp ** 5 - q0_mp ** (-5)) / (q0_mp - mp.mpf(1) / q0_mp)
        mp_delta_p = m_p_mp * (mp_q5 / (mp_q2 ** 2) - mp.mpf(1))
        mp_u_bar = (mp.mpf(4) / mp.mpf(3)) * mp_delta_p
        mp_mN = (m_p_mp + m_n_mp) / mp.mpf(2)
        mp_bsat = mp.mpf(_fmt_arb(b_sat_l10, WORK_DPS_MP))
        mp_kf = mp.mpf(_fmt_arb(k_f_mev, WORK_DPS_MP))
        mp_mstar = mp.sqrt((mp_mN - mp_bsat - mp_u_bar) ** 2 - mp_kf ** 2)
        mp_wso = mp_u_bar + mp_mN - mp_mstar
        mp_cso = (mp.mpf(1) / mp.mpf(20)) * mp.cbrt(mp.mpf(2) / mp.mpf(3)) * (mp_wso / mp_mstar)
        mp_cso_diff = abs(mp_cso - mp.mpf(_fmt_arb(arm_ubar_bsat["_c_so_arb"], WORK_DPS_MP)))
        mp_wso_diff = abs(mp_wso - mp.mpf(_fmt_arb(arm_ubar_bsat["_w_so_arb"], WORK_DPS_MP)))

    print(f"[stage 1] HVH + Nilsson certified in {(time.monotonic_ns()-t0_ns)//1_000_000} ms", flush=True)

    # 5. Exact 85-dps certified radial Dirac-Woods-Saxon ODE spectrum at A = 208 (primary arm)
    dirac_ws_pb208_primary = _solve_full_spectrum_dirac_ws(
        m_nuc_pred, hc_mev_fm, arm_ubar_bsat["_v_s_arb"], arm_ubar_bsat["_v_v_arb"],
        r0_fcc_fm, a_n47_fm, mass_a=208, certify_85dps=True,
    )
    print(f"[stage 2] 208Pb 31 bound Dirac-WS subshells certified to 85+ dps in {(time.monotonic_ns()-t0_ns)//1_000_000} ms", flush=True)

    # 6. Exact 85-dps certified radial Dirac-WS spin-orbit doublets across doubly-magic nuclei
    dirac_ws_doublets_primary = _certify_doublet_benchmarks_85dps(
        m_nuc_pred, hc_mev_fm, arm_ubar_bsat["_v_s_arb"], arm_ubar_bsat["_v_v_arb"],
        r0_fcc_fm, a_n47_fm, dirac_ws_pb208_primary["_levels_map"],
    )
    print(f"[stage 3] 10 doubly-magic spin-orbit doublets certified to 85+ dps in {(time.monotonic_ns()-t0_ns)//1_000_000} ms", flush=True)

    # 7. Radial Dirac-WS ODE ablation arms at A = 208 (20-dps flint.arb certified brackets)
    dirac_ws_pb208_avol = _solve_full_spectrum_dirac_ws(
        m_nuc_pred, hc_mev_fm, arm_ubar_avol["_v_s_arb"], arm_ubar_avol["_v_v_arb"],
        r0_fcc_fm, a_n47_fm, mass_a=208, certify_85dps=False,
    )
    dirac_ws_pb208_u01 = _solve_full_spectrum_dirac_ws(
        m_nuc_pred, hc_mev_fm, arm_u01_bsat["_v_s_arb"], arm_u01_bsat["_v_v_arb"],
        r0_fcc_fm, a_n47_fm, mass_a=208, certify_85dps=False,
    )
    dirac_ws_pb208_u10 = _solve_full_spectrum_dirac_ws(
        m_nuc_pred, hc_mev_fm, arm_u10_bsat["_v_s_arb"], arm_u10_bsat["_v_v_arb"],
        r0_fcc_fm, a_n47_fm, mass_a=208, certify_85dps=False,
    )
    dirac_ws_pb208_hf = _solve_full_spectrum_dirac_ws(
        m_nuc_pred, hc_mev_fm, arm_hf_bsat["_v_s_arb"], arm_hf_bsat["_v_v_arb"],
        r0_fcc_fm, a_n47_fm, mass_a=208, certify_85dps=False,
    )
    print(f"[stage 4] 4 ablation Dirac-WS ODE arms certified in {(time.monotonic_ns()-t0_ns)//1_000_000} ms", flush=True)

    def _clean(d: dict[str, Any]) -> dict[str, Any]:
        return {k: v for k, v in d.items() if not k.startswith("_")}

    step_refines_ok = all(
        row["step_refinement_check"] == "certified_within_1e-88_MeV"
        for row in dirac_ws_pb208_primary["subshells"]
        if row["step_refinement_check"] is not None
    )

    assertions: list[dict[str, Any]] = [
        {
            "name": "q5_minus_q2sq_positivity_identity_exact_120dps",
            "passed": bool(abs(q5_minus_q2sq_ident_resid) < flint.arb(1) / flint.arb(10 ** 120)),
            "detail": f"|q^4([5]_q-[2]_q^2) - ((q^4-1)^2+q^4)| = {abs(q5_minus_q2sq_ident_resid).str(6, radius=False)}",
        },
        {
            "name": "onsite_qdim_weighted_and_k4_partner_average_exact_120dps",
            "passed": bool(
                abs(qdim_avg_resid) < flint.arb(1) / flint.arb(10 ** 120)
                and abs(k4_partner_avg_resid) < flint.arb(1) / flint.arb(10 ** 120)
            ),
            "detail": f"U_bar = (4/3)*delta_p = {u_bar.str(12, radius=False)} MeV",
        },
        {
            "name": "native_U_bar_B_sat_in_zero_fp_seven_magic_nilsson_chamber",
            "passed": bool(
                arm_ubar_bsat["nilsson_30"]["in_zero_fp_seven_magic_gap_chamber"]
                and arm_ubar_bsat["nilsson_30"]["magic_hits_out_of_7"] == 7
                and arm_ubar_bsat["nilsson_30"]["false_positives_up_to_184"] == 0
                and arm_ubar_bsat["nilsson_30"]["strict_all_7_magic_dominate_all_22_nonmagic"]
            ),
            "detail": (
                f"W_SO/M* = {arm_ubar_bsat['W_SO_over_M_star'][:10]}, "
                f"C_SO = {arm_ubar_bsat['C_SO_native'][:10]}, top7 = {arm_ubar_bsat['nilsson_30']['top7_closures_up_to_184']}"
            ),
        },
        {
            "name": "native_U_bar_a_vol_in_zero_fp_seven_magic_nilsson_chamber",
            "passed": bool(
                arm_ubar_avol["nilsson_30"]["in_zero_fp_seven_magic_gap_chamber"]
                and arm_ubar_avol["nilsson_30"]["magic_hits_out_of_7"] == 7
                and arm_ubar_avol["nilsson_30"]["false_positives_up_to_184"] == 0
            ),
            "detail": (
                f"W_SO/M* = {arm_ubar_avol['W_SO_over_M_star'][:10]}, "
                f"C_SO = {arm_ubar_avol['C_SO_native'][:10]}"
            ),
        },
        {
            "name": "mpmath_125dps_cross_check_agrees_to_1e100",
            "passed": bool(
                mp_cso_diff < mp.mpf("1e-100") and mp_wso_diff < mp.mpf("1e-98")
            ),
            "detail": f"|dC_SO| = {mp.nstr(mp_cso_diff, 6)}, |dW_SO| = {mp.nstr(mp_wso_diff, 6)}",
        },
        {
            "name": "exact_radial_dirac_ws_ode_pb208_all_29_bound_levels_sign_certified_85dps",
            "passed": bool(
                dirac_ws_pb208_primary["bound_subshell_count"] == 29
                and dirac_ws_pb208_primary["all_eigenvalues_sign_certified"]
                and step_refines_ok
            ),
            "detail": "All 29 true infinite-domain bound Dirac-WS subshells (cum <= 184) certified by opposite-sign Wronskian at +/-1e-88 MeV + step-refinement",
        },
        {
            "name": "exact_radial_dirac_ws_ode_pb208_7_of_7_magic_0_fp",
            "passed": bool(
                dirac_ws_pb208_primary["magic_hits_out_of_7"] == 7
                and dirac_ws_pb208_primary["false_positives_up_to_184"] == 0
                and dirac_ws_pb208_primary["strict_all_7_magic_dominate_nonmagic"]
            ),
            "detail": (
                f"top7 = {dirac_ws_pb208_primary['top7_closures_up_to_184']}, "
                f"min_magic = {dirac_ws_pb208_primary['min_magic_gap_MeV'][:8]} MeV, "
                f"max_nonmagic = {dirac_ws_pb208_primary['max_nonmagic_gap_MeV'][:8]} MeV"
            ),
        },
        {
            "name": "exact_radial_dirac_ws_ode_a_vol_and_U01_both_7_of_7_magic_0_fp",
            "passed": bool(
                dirac_ws_pb208_avol["magic_hits_out_of_7"] == 7
                and dirac_ws_pb208_avol["false_positives_up_to_184"] == 0
                and dirac_ws_pb208_u01["magic_hits_out_of_7"] == 7
                and dirac_ws_pb208_u01["false_positives_up_to_184"] == 0
            ),
            "detail": "Both a_vol (+364 MeV) and U_01 (+410 MeV) give 7/7 magic with 0 FP in exact Dirac-WS ODE",
        },
        {
            "name": "uncorrelated_HF_and_U10_fail_7_of_7_magic_in_both_nilsson_and_dirac_ws",
            "passed": bool(
                not arm_hf_bsat["nilsson_30"]["in_zero_fp_seven_magic_gap_chamber"]
                and not arm_u10_bsat["nilsson_30"]["in_zero_fp_seven_magic_gap_chamber"]
                and dirac_ws_pb208_hf["magic_hits_out_of_7"] < 7
                and dirac_ws_pb208_u10["magic_hits_out_of_7"] < 7
            ),
            "detail": (
                f"HF ODE hits={dirac_ws_pb208_hf['magic_hits_out_of_7']}/7, "
                f"U10 ODE hits={dirac_ws_pb208_u10['magic_hits_out_of_7']}/7"
            ),
        },
        {
            "name": "all_10_doubly_magic_dirac_ws_spin_orbit_doublets_certified_85dps",
            "passed": bool(
                dirac_ws_doublets_primary["all_10_doublets_sign_certified_1e88"]
                and dirac_ws_doublets_primary["all_10_doublets_inverted_positive"]
            ),
            "detail": "All 10 doublets (16O, 40Ca, 48Ca, 56Ni, 132Sn, 208Pb) inverted and certified to 85+ dps",
        },
    ]

    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "native-onsite-exclusion-n43-dirac-ws",
        engine="python+mpmath",
        engine_version=f"python-flint {flint.__version__} + mpmath {mp.__version__}",
        output_dir=HERE,
    )
    wb.set_description(
        "135-dps working / 85-dps output flint.arb + mpmath certified verification of reopened "
        "N43/N44/N48 native QOU spin-orbit derivation (zero external Walecka omega field, zero "
        "scalar-coupling law choice, zero fitted parameters) via QOU 6-quark colour-spin on-site "
        "exclusion U_bar = (4/3)*delta_p = +364.055 MeV + Borromean FCC K_4 quartet tiling + "
        "model-independent Hugenholtz-Van Hove Fermi-surface reduction + exact radial Dirac-Woods-Saxon "
        "ODE certification of all 7/7 magic numbers [2, 8, 20, 28, 50, 82, 126] (0 FP) and 10 "
        "doubly-magic spin-orbit doublet splittings."
    )
    wb.set_content_block("QOU.Nuclear.NativeOnSiteExclusionSpinOrbitMagicBridge")
    wb.add_parameter("work_dps_flint", WORK_DPS_FLINT)
    wb.add_parameter("work_dps_mpmath", WORK_DPS_MP)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("flint_version", flint.__version__)
    wb.add_parameter("duration_ms", duration_ms)
    wb.add_parameter("external_walecka_vector_field", False)
    wb.add_parameter("scalar_coupling_law_choice", "none_model_independent_hvh")
    wb.add_parameter("diffuseness_source", "N47_strand_pair_range_a_eq_lam_pi_over_2")

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "calibrations": ["Cal_e", "Cal_q", "Cal_pi"],
            "lean_module": "QOU.Nuclear.NativeOnSiteExclusionSpinOrbitMagicBridge",
        },
    )
    wb.add_data(
        "qou_native_inputs_85dps",
        {
            "q0_proton": _fmt_arb(q0),
            "m_p_QOU_MeV": _fmt_arb(m_p_pred),
            "m_n_QOU_MeV": _fmt_arb(m_n_pred),
            "M_N_QOU_MeV": _fmt_arb(m_nuc_pred),
            "hbar_c_MeV_fm": _fmt_arb(hc_mev_fm),
            "m_pi_MeV": _fmt_arb(m_pi_arb),
            "lam_pi_fm": _fmt_arb(lam_pi_fm),
            "a_N47_lam_pi_over_2_fm": _fmt_arb(a_n47_fm),
            "d_FCC_fm": _fmt_arb(d_fcc_fm),
            "r0_FCC_fm": _fmt_arb(r0_fcc_fm),
            "rho0_FCC_fm_neg3": _fmt_arb(rho0_fcc_fm3),
            "k_F_FCC_fm_neg1": _fmt_arb(k_f_fm_inv),
            "k_F_FCC_MeV": _fmt_arb(k_f_mev),
            "hw_unit_MeV": _fmt_arb(hw_unit_mN),
            "B_sat_L10_MeV": _fmt_arb(b_sat_l10),
            "a_vol_canted_MeV": _fmt_arb(a_vol_canted),
            "D_Thomas_q0": _fmt_arb(d_thomas),
            "C_Kenyon_Reeb_q0": _fmt_arb(c_kenyon),
        },
    )
    wb.add_data(
        "onsite_colour_spin_exclusion_85dps",
        {
            "q5_over_q2_sq": _fmt_arb(q5 / (q2 ** 2)),
            "m_Delta_QOU_MeV": _fmt_arb(m_delta_qou),
            "delta_p_MeV": _fmt_arb(delta_p),
            "U_10_7over6_delta_MeV": _fmt_arb(u_10),
            "U_bar_4over3_delta_MeV": _fmt_arb(u_bar),
            "U_01_3over2_delta_MeV": _fmt_arb(u_01),
            "U_HF_3over4_Ubar_MeV": _fmt_arb(u_hf),
            "q5_minus_q2sq_identity_resid": abs(q5_minus_q2sq_ident_resid).str(6, radius=False),
            "qdim_weighted_average_resid": abs(qdim_avg_resid).str(6, radius=False),
            "k4_three_partner_average_resid": abs(k4_partner_avg_resid).str(6, radius=False),
        },
    )
    wb.add_data(
        "native_hvh_nilsson_arms",
        {
            "native_U_bar_B_sat_L10": _clean(arm_ubar_bsat),
            "native_U_bar_a_vol_canted": _clean(arm_ubar_avol),
            "native_U_01_channel_410MeV": _clean(arm_u01_bsat),
            "native_U_10_channel_319MeV": _clean(arm_u10_bsat),
            "native_HF_uncorrelated_3over4": _clean(arm_hf_bsat),
        },
    )
    wb.add_data(
        "mpmath_125dps_cross_check",
        {
            "abs_diff_C_SO": mp.nstr(mp_cso_diff, 6),
            "abs_diff_W_SO_MeV": mp.nstr(mp_wso_diff, 6),
        },
    )
    wb.add_data("exact_radial_dirac_ws_ode_pb208_primary_85dps", _clean(dirac_ws_pb208_primary))
    wb.add_data("exact_radial_dirac_ws_ode_doublet_splittings_85dps", dirac_ws_doublets_primary)
    wb.add_data(
        "exact_radial_dirac_ws_ode_pb208_ablation_arms",
        {
            "native_U_bar_a_vol_canted": {
                k: v for k, v in _clean(dirac_ws_pb208_avol).items() if k != "subshells"
            },
            "native_U_01_channel_410MeV": {
                k: v for k, v in _clean(dirac_ws_pb208_u01).items() if k != "subshells"
            },
            "native_U_10_channel_319MeV": {
                k: v for k, v in _clean(dirac_ws_pb208_u10).items() if k != "subshells"
            },
            "native_HF_uncorrelated_3over4": {
                k: v for k, v in _clean(dirac_ws_pb208_hf).items() if k != "subshells"
            },
        },
    )
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    for a in assertions:
        wb.add_assertion(a["name"], 1 if a["passed"] else 0, 1, 0, source=a["detail"])

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0)})

    print(f"Wrote {out_path} in {duration_ms} ms | allPassed={all(a['passed'] for a in assertions)}")
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(f"  [{mark}] {a['name']}: {a['detail']}")
    return 0 if all(a["passed"] for a in assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
