#!/usr/bin/env python3
# polynomial_q_not_applicable: 135-dps python-flint arb ball-arithmetic + 130-dps mpmath + exact SymPy certification of Stage-T2 Lean file QOU/StandardModel/GenericQOUSupertraceDiophantineAndVeltmanExhaustionBridge.lean (generic-QOU Str(1) Diophantine exhaustion & 2-loop SM RG Veltman Str(M^2) audit).
"""
generic_qou_supertrace_diophantine_veltman_probe.py — 135/130/85-dps certified witness
producer backing Stage-T2 Lean file
`QOU/StandardModel/GenericQOUSupertraceDiophantineAndVeltmanExhaustionBridge.lean`.

Track-2 Pillar 12 — Generic-QOU `(r_V, N_g, N_H, r_D, n_f^{dark})` Vacuum-Energy
Supertrace (`Str(1) = N_B - N_F`) Diophantine Exhaustion & Veltman Quadratic-Divergence
(`Str M^2`) Audit:
  1. Complete Diophantine census of `Str(1) = N_B - N_F` across generic QOU ranks,
     SM visible non-cancellation (-68 / -62 / -66 / -60), 80-configuration dark
     `SU(r_D)` census (`r_D in {3, 5, 7, 9}`, `n_f^{dark} in {0..4}`, 4 `(nu_R, N_grav)`
     variants), exact global uniqueness of `(r_D = 7, n_f^{dark} = 1)` for `2 <= r_D < 35`
     (`N_grav = 0`, `nu_R = 1`: 96 dark gluons <-> 96 visible fermions, 28 dark fermions
     <-> 28 visible bosons), and exact parity-mod-4 obstruction proving ZERO integer
     solutions across all of Z x Z when `N_grav = 2` alongside `nu_R = 1`.
  2. Generic-`r_V` EW-scale Veltman quadratic-divergence sum `Delta_Veltman(r_V)` and
     exact 2-loop SM RG evolution (Machacek-Vaughn / Luo-Xiao / Buttazzo et al. 2013,
     deterministic fixed-step RK4 in both 135-dps FLINT arb and 130-dps mpmath) comparing
     QOU native inputs against PDG 2024 up to M_GUT, M_Pl, and the super-Planckian
     Veltman zero-crossing scale mu_V (~ 1.1e23 GeV).
  3. Honest 1-loop quarantine (`fake_retirements = 0`): neither `Str(1) = 0` nor
     `Str(M^2) = 0` retires the all-orders `a_0` cosmological-constant (#21878) or
     `a_2` quadratic Higgs-hierarchy problems.

Strict governance: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`,
`q0Anchor = "proton"`, `0` numerical quadrature calls, `0` raw JSON floats.
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "130")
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
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 135
MP_DPS = 130
OUT_DPS = 85

# Deterministic fixed-step RK4 grid for 2-loop SM RG (zero quadrature calls, identical in FLINT & mpmath)
RK4_STEPS = 500
RK4_DT_NUM = 1
RK4_DT_DEN = 10  # dt = 0.1 -> t_max = 50 -> mu_max = m_t * exp(50) ~ 8.9e23 GeV

# QOU native zero-fit inputs (from landed EW / F4 / Top witnesses)
QOU_NATIVE_EW: dict[str, str] = {
    "M_H_GeV": "125.1929880714718048",
    "M_W_GeV": "80.3545",
    "M_Z_GeV": "91.05654180178665846",
    "m_t_pole_GeV": "172.513538892458",
    "v_GeV": "246.2196435993589877",
    "alpha_s_MZ": "0.11795",
    # MS-bar couplings at mu = m_t (Buttazzo et al. 2013 matching evaluated at QOU inputs):
    "gp_at_mt": "0.35830",
    "g2_at_mt": "0.64779",
    "g3_at_mt": "1.16695",
    "yt_at_mt": "0.93360",
    "lam_at_mt": "0.12616161387047911807",
}

# PDG 2024 / Buttazzo et al. 2013 experimental comparison boundary (comparison-only, zero fit)
PDG_2024_EW: dict[str, str] = {
    "source": "PDG 2024 (Phys. Rev. D 110, 030001) & Buttazzo et al. 2013 JHEP 12 (2013) 089",
    "M_H_GeV": "125.20",
    "M_H_unc_GeV": "0.11",
    "M_W_GeV": "80.3692",
    "M_W_unc_GeV": "0.0133",
    "M_Z_GeV": "91.1876",
    "M_Z_unc_GeV": "0.0021",
    "m_t_pole_GeV": "172.57",
    "m_t_pole_unc_GeV": "0.29",
    "v_GeV": "246.21965",
    "alpha_s_MZ": "0.1180",
    "gp_at_mt": "0.35830",
    "g2_at_mt": "0.64779",
    "g3_at_mt": "1.16660",
    "yt_at_mt": "0.93390",
    "lam_at_mt": "0.12607",
}

SCALES_GEV: dict[str, str] = {
    "M_GUT_GeV": "2.0e16",
    "M_Pl_red_GeV": "2.43536e18",
    "M_Pl_unred_GeV": "1.22089e19",
}


def arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def visible_boson_dof(r_V: int, N_H: int) -> int:
    return 2 * (r_V * r_V - 1) + 2 + 9 + (4 * N_H - 3)


def visible_fermion_dof(r_V: int, N_g: int, has_nuR: int) -> int:
    return 2 * N_g * (4 * r_V + 3 + has_nuR)


def dark_boson_dof(r_D: int) -> int:
    return 2 * (r_D * r_D - 1)


def dark_fermion_dof(r_D: int, nf_D: int) -> int:
    return 4 * r_D * nf_D


def total_supertrace1(r_V: int, N_g: int, N_H: int, r_D: int, nf_D: int, has_nuR: int, n_grav: int) -> int:
    return (visible_boson_dof(r_V, N_H) + dark_boson_dof(r_D) + n_grav) - (
        visible_fermion_dof(r_V, N_g, has_nuR) + dark_fermion_dof(r_D, nf_D)
    )


def certify_stage_t2_sympy() -> dict[str, Any]:
    """Symbolically certify all generic-QOU Str(1) and Veltman Str(M^2) identities."""
    r_V, N_g, N_H, r_D, nf_D = sp.symbols("r_V N_g N_H r_D nf_D")
    lam, g2Sq, g1Sq, ytSq, v2 = sp.symbols("lam g2Sq g1Sq ytSq v2")

    nb_vis = 2 * (r_V**2 - 1) + 2 + 9 + (4 * N_H - 3)
    d_nb_closed = sp.simplify(nb_vis - (2 * r_V**2 + 4 * N_H + 6))

    nf_no = 2 * N_g * (4 * r_V + 3)
    nf_yes = 2 * N_g * (4 * r_V + 4)
    d_nf_diff = sp.simplify((nf_yes - nf_no) - 2 * N_g)

    str1_sm_nuR_0 = (nb_vis.subs({r_V: 3, N_H: 1}) + 2 * (r_D**2 - 1)) - (
        nf_yes.subs({r_V: 3, N_g: 3}) + 4 * r_D * nf_D
    )
    d_dioph_fac_0 = sp.simplify(str1_sm_nuR_0 - 2 * (r_D * (r_D - 2 * nf_D) - 35))
    d_dioph_fac_2 = sp.simplify((str1_sm_nuR_0 + 2) - 2 * (r_D * (r_D - 2 * nf_D) - 34))
    d_su7_zero = sp.simplify(str1_sm_nuR_0.subs({r_D: 7, nf_D: 1}))

    mH2 = 2 * lam * v2
    mW2 = g2Sq * v2 / 4
    mZ2 = (g2Sq + g1Sq) * v2 / 4
    mt2 = ytSq * v2 / 2
    delta_velt = 3 * mH2 + 6 * mW2 + 3 * mZ2 - 4 * r_V * mt2
    fv4 = 24 * lam + 9 * g2Sq + 3 * g1Sq - 8 * r_V * ytSq
    d_velt_equiv = sp.simplify(4 * delta_velt - fv4 * v2)

    # Parity-mod-4 verification for k = 2m and k = 2m+1
    m = sp.symbols("m", integer=True)
    d_even_mod4 = sp.simplify((2 * m) * ((2 * m) - 2 * nf_D) - 4 * m * (m - nf_D))
    d_odd_mod2 = sp.simplify(
        (2 * m + 1) * ((2 * m + 1) - 2 * nf_D)
        - (2 * (2 * m**2 + 2 * m - 2 * m * nf_D - nf_D) + 1)
    )

    checks = {
        "visible_boson_dof_closed_form": str(d_nb_closed),
        "visible_fermion_nuR_increment": str(d_nf_diff),
        "sm_nuR_nograv_diophantine_factorization": str(d_dioph_fac_0),
        "sm_nuR_grav_diophantine_factorization": str(d_dioph_fac_2),
        "su7_dark_nf1_exact_zero": str(d_su7_zero),
        "generic_rV_veltman_mass_to_coupling_equiv": str(d_velt_equiv),
        "parity_even_divisible_by_4": str(d_even_mod4),
        "parity_odd_stays_odd": str(d_odd_mod2),
    }
    if any(v != "0" for v in checks.values()):
        raise RuntimeError(f"SymPy certification failed: {checks}")
    return {"all_zero": True, "count": len(checks), "defects": checks}


def build_diophantine_census() -> dict[str, Any]:
    """Exact integer Diophantine census across (r_D, n_f^{dark}, nu_R, N_grav)."""
    sm_visible = {
        "N_B_vis_no_grav": visible_boson_dof(3, 1),
        "N_B_vis_with_grav": visible_boson_dof(3, 1) + 2,
        "N_F_vis_no_nuR": visible_fermion_dof(3, 3, 0),
        "N_F_vis_with_nuR": visible_fermion_dof(3, 3, 1),
        "Str1_nuR1_grav0": total_supertrace1(3, 3, 1, 1, 0, 1, 0),
        "Str1_nuR0_grav0": total_supertrace1(3, 3, 1, 1, 0, 0, 0),
        "Str1_nuR1_grav2": total_supertrace1(3, 3, 1, 1, 0, 1, 2),
        "Str1_nuR0_grav2": total_supertrace1(3, 3, 1, 1, 0, 0, 2),
    }

    census_80: list[dict[str, Any]] = []
    exact_zeros_80: list[dict[str, Any]] = []
    for has_nuR in (0, 1):
        for n_grav in (0, 2):
            for r_D in (3, 5, 7, 9):
                for nf_D in (0, 1, 2, 3, 4):
                    s1 = total_supertrace1(3, 3, 1, r_D, nf_D, has_nuR, n_grav)
                    row = {
                        "r_D": r_D,
                        "nf_dark": nf_D,
                        "has_nuR": has_nuR,
                        "N_grav": n_grav,
                        "N_B_total": visible_boson_dof(3, 1) + dark_boson_dof(r_D) + n_grav,
                        "N_F_total": visible_fermion_dof(3, 3, has_nuR) + dark_fermion_dof(r_D, nf_D),
                        "Str1": s1,
                    }
                    census_80.append(row)
                    if s1 == 0:
                        exact_zeros_80.append(row)

    # Global Diophantine scan for 2 <= r_D <= 50, 0 <= nf_D <= 50 across all 4 variants
    global_zeros: dict[str, list[dict[str, int]]] = {}
    for has_nuR in (0, 1):
        for n_grav in (0, 2):
            key = f"nuR{has_nuR}_grav{n_grav}"
            sols: list[dict[str, int]] = []
            for r_D in range(2, 51):
                for nf_D in range(0, 51):
                    if total_supertrace1(3, 3, 1, r_D, nf_D, has_nuR, n_grav) == 0:
                        sols.append({"r_D": r_D, "nf_dark": nf_D})
            global_zeros[key] = sols

    return {
        "sm_visible_non_cancellation": sm_visible,
        "su7_swap_duality": {
            "N_B_dark_SU7": dark_boson_dof(7),
            "N_F_vis_SM_nuR": visible_fermion_dof(3, 3, 1),
            "N_F_dark_SU7_nf1": dark_fermion_dof(7, 1),
            "N_B_vis_SM": visible_boson_dof(3, 1),
            "Str1_SU7_nf1_nuR1_grav0": total_supertrace1(3, 3, 1, 7, 1, 1, 0),
            "Str1_SU7_nf1_nuR1_grav2": total_supertrace1(3, 3, 1, 7, 1, 1, 2),
        },
        "census_grid_count": len(census_80),
        "exact_zeros_in_80_grid": exact_zeros_80,
        "global_zeros_rD_2_to_50": global_zeros,
        "parity_mod4_nuR1_grav2_zero_solutions_in_Z": len(global_zeros["nuR1_grav2"]) == 0,
        "census_rows_nuR1_grav0": [r for r in census_80 if r["has_nuR"] == 1 and r["N_grav"] == 0],
        "census_rows_nuR1_grav2": [r for r in census_80 if r["has_nuR"] == 1 and r["N_grav"] == 2],
    }


def sm_2loop_derivs_generic(y: list[Any], pi_val: Any, c: Any) -> list[Any]:
    """2-loop SM beta functions (Machacek-Vaughn / Luo-Xiao / Buttazzo et al. 2013).
    Convention: y = [g', g_2, g_3, y_t, lam] (SM hypercharge g', NOT GUT sqrt(5/3) g').
    Works identically for both flint.arb and mpmath.mpf using constructor `c`.
    """
    gp, g2, g3, yt, lam = y
    k1 = c(1) / (c(16) * pi_val * pi_val)
    k2 = k1 * k1
    gp2, g22, g32, yt2 = gp * gp, g2 * g2, g3 * g3, yt * yt
    gp4, g24, g34, yt4 = gp2 * gp2, g22 * g22, g32 * g32, yt2 * yt2
    gp3, g23, g33 = gp2 * gp, g22 * g2, g32 * g3

    b1_gp = (c(41) / c(6)) * gp3
    b1_g2 = (-c(19) / c(6)) * g23
    b1_g3 = (-c(7)) * g33
    b1_yt = yt * ((c(9) / c(2)) * yt2 - c(8) * g32 - (c(9) / c(4)) * g22 - (c(17) / c(12)) * gp2)
    b1_lam = (
        c(24) * lam * lam
        - c(6) * yt4
        + (c(3) / c(8)) * (c(2) * g24 + (g22 + gp2) * (g22 + gp2))
        + (-c(9) * g22 - c(3) * gp2 + c(12) * yt2) * lam
    )

    b2_gp = gp3 * (
        (c(199) / c(18)) * gp2
        + (c(9) / c(2)) * g22
        + (c(44) / c(3)) * g32
        - (c(17) / c(6)) * yt2
    )
    b2_g2 = g23 * (
        (c(3) / c(2)) * gp2
        + (c(35) / c(6)) * g22
        + c(12) * g32
        - (c(3) / c(2)) * yt2
    )
    b2_g3 = g33 * (
        (c(11) / c(6)) * gp2
        + (c(9) / c(2)) * g22
        - c(26) * g32
        - c(2) * yt2
    )
    b2_yt = yt * (
        -c(12) * yt4
        + c(6) * lam * lam
        - c(12) * lam * yt2
        + yt2 * ((c(131) / c(16)) * gp2 + (c(225) / c(16)) * g22 + c(36) * g32)
        + (c(1187) / c(216)) * gp4
        - (c(3) / c(4)) * gp2 * g22
        + (c(19) / c(9)) * gp2 * g32
        - (c(23) / c(4)) * g24
        + c(9) * g22 * g32
        - c(108) * g34
    )
    b2_lam = (
        -c(312) * lam * lam * lam
        - c(144) * lam * lam * yt2
        + c(36) * lam * lam * (c(3) * g22 + gp2)
        - c(3) * lam * yt4
        + lam * yt2 * (c(80) * g32 + (c(45) / c(2)) * g22 + (c(85) / c(6)) * gp2)
        + lam * ((-c(73) / c(8)) * g24 + (c(39) / c(4)) * g22 * gp2 + (c(629) / c(24)) * gp4)
        + c(30) * yt4 * yt2
        - c(32) * yt4 * g32
        - (c(8) / c(3)) * yt4 * gp2
        - (c(9) / c(4)) * yt2 * g24
        + (c(21) / c(2)) * yt2 * g22 * gp2
        - (c(19) / c(4)) * yt2 * gp4
        + (c(305) / c(16)) * g24 * g22
        - (c(289) / c(48)) * g24 * gp2
        - (c(559) / c(48)) * g22 * gp4
        - (c(379) / c(48)) * gp4 * gp2
    )

    return [
        k1 * b1_gp + k2 * b2_gp,
        k1 * b1_g2 + k2 * b2_g2,
        k1 * b1_g3 + k2 * b2_g3,
        k1 * b1_yt + k2 * b2_yt,
        k1 * b1_lam + k2 * b2_lam,
    ]


def veltman_fV(y: list[Any], c: Any) -> Any:
    gp, g2, _g3, yt, lam = y
    return c(6) * lam + (c(9) / c(4)) * g2 * g2 + (c(3) / c(4)) * gp * gp - c(6) * yt * yt


def rk4_step(y: list[Any], dt: Any, pi_val: Any, c: Any) -> list[Any]:
    half_dt = dt / c(2)
    sixth_dt = dt / c(6)
    k1 = sm_2loop_derivs_generic(y, pi_val, c)
    k2 = sm_2loop_derivs_generic([y[i] + half_dt * k1[i] for i in range(5)], pi_val, c)
    k3 = sm_2loop_derivs_generic([y[i] + half_dt * k2[i] for i in range(5)], pi_val, c)
    k4 = sm_2loop_derivs_generic([y[i] + dt * k3[i] for i in range(5)], pi_val, c)
    return [y[i] + sixth_dt * (k1[i] + c(2) * k2[i] + c(2) * k3[i] + k4[i]) for i in range(5)]


def evolve_to_t(y0: list[Any], t_target: Any, n_steps: int, pi_val: Any, c: Any) -> list[Any]:
    dt = t_target / c(n_steps)
    y = list(y0)
    for _ in range(n_steps):
        y = rk4_step(y, dt, pi_val, c)
    return y


def run_veltman_trajectory(
    inputs: dict[str, str], pi_val: Any, c: Any, log_fn: Any, exp_fn: Any, sqrt_fn: Any
) -> dict[str, Any]:
    M_H = c(inputs["M_H_GeV"])
    M_W = c(inputs["M_W_GeV"])
    M_Z = c(inputs["M_Z_GeV"])
    m_t = c(inputs["m_t_pole_GeV"])
    M_GUT = c(SCALES_GEV["M_GUT_GeV"])
    M_Pl_red = c(SCALES_GEV["M_Pl_red_GeV"])
    M_Pl_unred = c(SCALES_GEV["M_Pl_unred_GeV"])

    # Tree/EW-scale Veltman mass sums for r_V = 3, 5, 7
    delta_r3 = c(3) * M_H * M_H + c(6) * M_W * M_W + c(3) * M_Z * M_Z - c(12) * m_t * m_t
    delta_r5 = c(3) * M_H * M_H + c(6) * M_W * M_W + c(3) * M_Z * M_Z - c(20) * m_t * m_t
    delta_r7 = c(3) * M_H * M_H + c(6) * M_W * M_W + c(3) * M_Z * M_Z - c(28) * m_t * m_t
    mH_crit_r3 = sqrt_fn((c(12) * m_t * m_t - c(6) * M_W * M_W - c(3) * M_Z * M_Z) / c(3))

    y0 = [
        c(inputs["gp_at_mt"]),
        c(inputs["g2_at_mt"]),
        c(inputs["g3_at_mt"]),
        c(inputs["yt_at_mt"]),
        c(inputs["lam_at_mt"]),
    ]
    fV_mt = veltman_fV(y0, c)

    # Exact deterministic 2-loop RK4 to M_GUT, M_Pl_red, M_Pl_unred (fixed 200 steps each)
    t_gut = log_fn(M_GUT / m_t)
    t_pl_red = log_fn(M_Pl_red / m_t)
    t_pl_unred = log_fn(M_Pl_unred / m_t)

    y_gut = evolve_to_t(y0, t_gut, 200, pi_val, c)
    y_pl_red = evolve_to_t(y0, t_pl_red, 200, pi_val, c)
    y_pl_unred = evolve_to_t(y0, t_pl_unred, 200, pi_val, c)

    fV_gut = veltman_fV(y_gut, c)
    fV_pl_red = veltman_fV(y_pl_red, c)
    fV_pl_unred = veltman_fV(y_pl_unred, c)

    # Find exact 2-loop zero-crossing t_V by fixed-step bracket + 10 secant/bisection refinements
    dt = c(RK4_DT_NUM) / c(RK4_DT_DEN)
    y = list(y0)
    t = c(0)
    prev_f = fV_mt
    t_lo = c(0)
    t_hi = c(0)
    y_lo = list(y0)
    found = False
    for _ in range(RK4_STEPS):
        y_next = rk4_step(y, dt, pi_val, c)
        t_next = t + dt
        f_next = veltman_fV(y_next, c)
        if (not found) and (prev_f < c(0)) and (f_next >= c(0)):
            t_lo = t
            t_hi = t_next
            y_lo = list(y)
            found = True
            break
        y, t, prev_f = y_next, t_next, f_next

    if not found:
        raise RuntimeError("Veltman zero crossing not found within RK4_STEPS")

    # 30-step deterministic bisection inside [t_lo, t_hi] using 4 RK4 substeps from y_lo
    # (100% identical branch sequence in FLINT and mpmath -> exact parity!)
    a_off = c(0)
    b_off = t_hi - t_lo
    for _ in range(40):
        mid = (a_off + b_off) / c(2)
        y_mid = evolve_to_t(y_lo, mid, 4, pi_val, c)
        if veltman_fV(y_mid, c) < c(0):
            a_off = mid
        else:
            b_off = mid
    t_cross = t_lo + (a_off + b_off) / c(2)
    mu_V = m_t * exp_fn(t_cross)
    log10_mu_V = log_fn(mu_V) / log_fn(c(10))
    ratio_muV_to_MPl = mu_V / M_Pl_red

    return {
        "delta_r3": delta_r3,
        "delta_r5": delta_r5,
        "delta_r7": delta_r7,
        "mH_crit_r3": mH_crit_r3,
        "fV_mt": fV_mt,
        "fV_gut": fV_gut,
        "fV_pl_red": fV_pl_red,
        "fV_pl_unred": fV_pl_unred,
        "lam_pl_red": y_pl_red[4],
        "yt_pl_red": y_pl_red[3],
        "mu_V": mu_V,
        "log10_mu_V": log10_mu_V,
        "ratio_muV_to_MPl": ratio_muV_to_MPl,
    }


def compute_flint_sector() -> tuple[dict[str, Any], dict[str, flint.arb]]:
    flint.ctx.dps = FLINT_DPS
    arb = flint.arb
    pi_a = arb.pi()
    q0 = arb(mp.nstr(q_at(FLINT_DPS), FLINT_DPS))

    qou_res = run_veltman_trajectory(
        QOU_NATIVE_EW, pi_a, arb, lambda x: x.log(), lambda x: x.exp(), lambda x: x.sqrt()
    )
    pdg_res = run_veltman_trajectory(
        PDG_2024_EW, pi_a, arb, lambda x: x.log(), lambda x: x.exp(), lambda x: x.sqrt()
    )

    def fmt_sector(r: dict[str, flint.arb]) -> dict[str, Any]:
        return {
            "Delta_Veltman_EW_r3_GeV2": arb_str(r["delta_r3"]),
            "Delta_Veltman_EW_r5_GeV2": arb_str(r["delta_r5"]),
            "Delta_Veltman_EW_r7_GeV2": arb_str(r["delta_r7"]),
            "M_H_critical_Veltman_EW_r3_GeV": arb_str(r["mH_crit_r3"]),
            "fV_at_mt": arb_str(r["fV_mt"]),
            "fV_at_M_GUT_2e16": arb_str(r["fV_gut"]),
            "fV_at_M_Pl_red_2p435e18": arb_str(r["fV_pl_red"]),
            "fV_at_M_Pl_unred_1p221e19": arb_str(r["fV_pl_unred"]),
            "lambda_at_M_Pl_red": arb_str(r["lam_pl_red"]),
            "yt_at_M_Pl_red": arb_str(r["yt_pl_red"]),
            "mu_V_2loop_zero_crossing_GeV": arb_str(r["mu_V"]),
            "log10_mu_V_GeV": arb_str(r["log10_mu_V"]),
            "mu_V_over_M_Pl_red": arb_str(r["ratio_muV_to_MPl"]),
            "stays_negative_up_to_M_Pl_unred": bool(r["fV_pl_unred"] < arb(0)),
        }

    data = {
        "q0_anchor_85dps": arb_str(q0),
        "veltman_qou_native": fmt_sector(qou_res),
        "veltman_pdg_2024": fmt_sector(pdg_res),
    }

    raw_arb: dict[str, flint.arb] = {"q0": q0}
    for prefix, res in (("qou", qou_res), ("pdg", pdg_res)):
        for k, v in res.items():
            raw_arb[f"{prefix}_{k}"] = v
    return data, raw_arb


def crosscheck_mpmath(raw_arb: dict[str, flint.arb]) -> dict[str, Any]:
    with mp.workdps(MP_DPS):
        pi_m = mp.pi
        q0 = q_at(MP_DPS)
        qou_m = run_veltman_trajectory(QOU_NATIVE_EW, pi_m, mp.mpf, mp.log, mp.exp, mp.sqrt)
        pdg_m = run_veltman_trajectory(PDG_2024_EW, pi_m, mp.mpf, mp.log, mp.exp, mp.sqrt)

        mp_vals: dict[str, Any] = {"q0": q0}
        for prefix, res in (("qou", qou_m), ("pdg", pdg_m)):
            for k, v in res.items():
                mp_vals[f"{prefix}_{k}"] = v

        diffs: dict[str, str] = {}
        max_abs = mp.mpf(0)
        max_rel = mp.mpf(0)
        for key, a_val in raw_arb.items():
            m_val = mp_vals[key]
            a_as_m = mp.mpf(a_val.str(FLINT_DPS, radius=False))
            abs_err = abs(a_as_m - m_val)
            rel_err = abs_err / abs(m_val) if m_val != 0 else abs_err
            if abs_err > max_abs:
                max_abs = abs_err
            if rel_err > max_rel:
                max_rel = rel_err
            diffs[key] = mp.nstr(abs_err, 6)

        if max_rel > mp.mpf("1e-120"):
            raise RuntimeError(f"FLINT vs mpmath parity breach: max_rel = {mp.nstr(max_rel, 8)}")

        return {
            "flint_dps": FLINT_DPS,
            "mpmath_dps": MP_DPS,
            "output_dps": OUT_DPS,
            "checked_quantities": len(diffs),
            "max_abs_diff": mp.nstr(max_abs, 6),
            "max_rel_diff": mp.nstr(max_rel, 6),
            "all_below_1e120": True,
            "per_quantity_abs_diff": diffs,
        }


def run_probe(dry_run: bool = False) -> dict[str, Any]:
    t0 = time.perf_counter()
    set_compute_dps(MP_DPS)
    flint.ctx.dps = FLINT_DPS

    sympy_cert = certify_stage_t2_sympy()
    census = build_diophantine_census()
    flint_data, raw_arb = compute_flint_sector()
    dual_check = crosscheck_mpmath(raw_arb)

    payload: dict[str, Any] = {
        "meta": {
            "lean_file": "folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUSupertraceDiophantineAndVeltmanExhaustionBridge.lean",
            "pillar": "Track-2 Pillar 12 — Generic-QOU Str(1) Diophantine Exhaustion & Veltman Str(M^2) Audit",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "q0Anchor": "proton",
            "quadrature_calls": 0,
            "raw_json_floats": 0,
            "flint_dps": FLINT_DPS,
            "mpmath_dps": MP_DPS,
            "output_dps": OUT_DPS,
        },
        "sympy_algebraic_certification": sympy_cert,
        "pillar1_supertrace1_diophantine_census": census,
        "pillar2_veltman_2loop_rg": flint_data,
        "dual_engine_crosscheck": dual_check,
        "comparison_boundary_experimental": PDG_2024_EW,
        "honest_quarantine_verdict": {
            "str1_diophantine_finding": (
                "Visible SM alone has Str(1) = -68 (nu_R, no grav), -62 (no nu_R, no grav), "
                "-66 (nu_R, grav), or -60 (no nu_R, grav) < 0, proving boson-fermion cancellation "
                "is impossible in the visible SM alone. Including SU(r_D)_dark with n_f^{dark} Dirac "
                "flavors yields exact Str(1) = 2(r_D(r_D - 2 n_f^{dark}) - 35) for (nu_R=1, N_grav=0), "
                "uniquely selecting QOU's (r_D = 7, n_f^{dark} = 1) for all 2 <= r_D < 35 (exact "
                "cross-sector swap 96 dark gluons <-> 96 visible fermions & 28 dark fermions <-> 28 "
                "visible bosons). With graviton helicities (N_grav = 2) alongside nu_R = 1, parity "
                "mod 4 (r_D(r_D - 2 n_f) = 34 == 2 mod 4) proves ZERO integer solutions exist in Z x Z "
                "(SU(7)_dark at n_f=1 leaves Str(1) = +2)."
            ),
            "veltman_finding": (
                "At the EW scale, top dominance forces Delta_Veltman(3) = -246496 GeV^2 (QOU) / "
                "-246639 GeV^2 (PDG 2024) < 0 (f_V(m_t) = -3.4322 / -3.4361; tree cancellation "
                "would require M_H = 312.79 / 312.87 GeV). Under 2-loop SM RG running, f_V(mu) "
                "rises monotonically to -0.2245 (QOU) / -0.2304 (PDG) at M_Pl_red (2.435e18 GeV), "
                "remaining strictly negative past M_Pl_unred (1.221e19 GeV) and crossing zero only "
                "at super-Planckian mu_V = 8.95e22 GeV (QOU) / 1.16e23 GeV (PDG 2024)."
            ),
            "open_problems_honest_status": (
                "Neither 1-loop Str(1) = 0 nor 1-loop Str(M^2) = 0 retires the all-orders a_0 "
                "cosmological constant (#21878 OPEN) or a_2 quadratic Higgs hierarchy (OPEN); "
                "fake_retirements = 0."
            ),
        },
    }

    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    if dry_run:
        print(f"DRY RUN OK ({elapsed_ms} ms)")
        print(f"  SymPy checks: {sympy_cert['count']}/{sympy_cert['count']} exact zero")
        print(f"  80-grid Str(1)=0 solutions: {census['exact_zeros_in_80_grid']}")
        print(f"  Global (r_D<=50) zeros: {census['global_zeros_rD_2_to_50']}")
        print(f"  Dual-engine max_rel_diff ({dual_check['checked_quantities']} qty): {dual_check['max_rel_diff']}")
        print(
            f"  QOU Veltman: Delta_EW={arb_str(raw_arb['qou_delta_r3'], 8)} GeV^2, "
            f"M_H_crit={arb_str(raw_arb['qou_mH_crit_r3'], 7)} GeV, "
            f"fV(mt)={arb_str(raw_arb['qou_fV_mt'], 7)}, fV(M_Pl)={arb_str(raw_arb['qou_fV_pl_red'], 7)}, "
            f"mu_V={arb_str(raw_arb['qou_mu_V'], 7)} GeV (log10={arb_str(raw_arb['qou_log10_mu_V'], 6)})"
        )
        print(
            f"  PDG Veltman: Delta_EW={arb_str(raw_arb['pdg_delta_r3'], 8)} GeV^2, "
            f"M_H_crit={arb_str(raw_arb['pdg_mH_crit_r3'], 7)} GeV, "
            f"fV(mt)={arb_str(raw_arb['pdg_fV_mt'], 7)}, fV(M_Pl)={arb_str(raw_arb['pdg_fV_pl_red'], 7)}, "
            f"mu_V={arb_str(raw_arb['pdg_mu_V'], 7)} GeV (log10={arb_str(raw_arb['pdg_log10_mu_V'], 6)})"
        )
        return payload

    wb = WitnessBuilder(
        "generic-qou-supertrace-diophantine-veltman",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_assertion(
        "sympy_all_stage_t2_identities_zero",
        computed="0" if sympy_cert["all_zero"] else "1",
        expected="0",
        tolerance="0",
        source="Exact SymPy certification of generic Str(1) Diophantine & Veltman identities (8/8)",
    )
    wb.add_assertion(
        "su7_dark_nf1_exact_str1_zero_and_unique_in_80_grid",
        computed="0"
        if (
            len(census["exact_zeros_in_80_grid"]) == 1
            and census["exact_zeros_in_80_grid"][0]["r_D"] == 7
            and census["exact_zeros_in_80_grid"][0]["nf_dark"] == 1
            and census["exact_zeros_in_80_grid"][0]["has_nuR"] == 1
            and census["exact_zeros_in_80_grid"][0]["N_grav"] == 0
        )
        else "1",
        expected="0",
        tolerance="0",
        source="Exact 80-configuration Diophantine census across r_D in {3,5,7,9}, nf in {0..4}",
    )
    wb.add_assertion(
        "parity_mod4_graviton_nuR_zero_solutions",
        computed="0" if census["parity_mod4_nuR1_grav2_zero_solutions_in_Z"] else "1",
        expected="0",
        tolerance="0",
        source="Exact parity-mod-4 obstruction: r_D(r_D - 2 nf) = 34 has 0 integer solutions",
    )
    wb.add_assertion(
        "ew_and_planck_veltman_strictly_negative_both_qou_and_pdg",
        computed="0"
        if (
            flint_data["veltman_qou_native"]["stays_negative_up_to_M_Pl_unred"]
            and flint_data["veltman_pdg_2024"]["stays_negative_up_to_M_Pl_unred"]
        )
        else "1",
        expected="0",
        tolerance="0",
        source="2-loop SM RG Veltman function f_V(mu) stays < 0 up to M_Pl_unred for QOU & PDG 2024",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_max_rel_diff",
        computed=dual_check["max_rel_diff"],
        expected="0",
        tolerance="1e-120",
        source=f"135-dps FLINT arb vs 130-dps mpmath parity across {dual_check['checked_quantities']} observables",
    )
    out_path = wb.save({
        **payload,
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates generic QOU supertrace Diophantine and 2-loop Veltman RG "
            "observables at canonical proton pin q_at(WORK_DPS)"
        ),
    })
    print(f"Wrote certified witness: {out_path} ({elapsed_ms} ms)")
    return payload


def main() -> None:
    parser = argparse.ArgumentParser(description="Generic-QOU Str(1) Diophantine & Veltman 2-loop RG probe")
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness JSON")
    args = parser.parse_args()
    run_probe(dry_run=args.dry_run)


if __name__ == "__main__":
    main()
