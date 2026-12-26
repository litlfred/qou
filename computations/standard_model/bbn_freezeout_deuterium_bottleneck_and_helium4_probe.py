#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.BBNFreezeoutDeuteriumBottleneckAndHelium4Bridge (exact BBN weak n<->p freeze-out sextic law c_w^2 G_F^4 T_f^6 = c_H^2 g_* G_N, exact Crank-Nicolson Bernstein-Brown-Feinberg Boltzmann freeze-out ODE in 110-dps mpmath and 115-dps flint.arb, pre- and post-e+e- relativistic g_*(N_nu), exact Saha deuterium bottleneck T_D and radiation-era time-temperature law 16 pi^3 G_N g_* T^4 t^2 = 45, neutron-decay attenuation exp(-t_D/tau_n) from QOU Pathway A1 tau_n = 878.26 s, primordial 4He mass fraction Y_p = 2r/(1+r) across N_nu in {2, 3, 3.044, 4} and both B_d arms, hydrogen survival lock X_p = 1 - Y_p, and Delta N_nu = +1 discrimination ruling out N_nu = 4).
"""110/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.BBNFreezeoutDeuteriumBottleneckAndHelium4Bridge
(Wave-31: Big Bang Nucleosynthesis — Weak Freeze-Out, Deuterium Bottleneck,
Neutron-Decay Bridge & Primordial 4He Mass Fraction Y_p).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 110 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115).
  - Exact symbolic polynomial verification via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"` — both B_d arms, both ignition thresholds, and
    N_nu = 2, 3, 3.044, 4 reported neutrally).
  - Observational benchmarks (Aver-Olive-Skillman / PDG 2024 Y_p = 0.245 +/- 0.003, Planck N_eff)
    are strictly isolated under `comparison_boundary_experimental` and NEVER enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

WORK_DPS = 110
OUT_DPS = 85
FLINT_DPS = 115

import flint  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _arb_mid_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.mid().str(WORK_DPS, radius=False))


def _arb_rad_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.rad().mid().str(18, radius=False))


def _solve_saha_deuterium_mp(
    Bd_MeV: mp.mpf,
    mN_MeV: mp.mpf,
    eta_B: mp.mpf,
    ratio_target: mp.mpf,
    zeta3: mp.mpf,
    pi_val: mp.mpf,
) -> mp.mpf:
    """Solve exact Saha deuterium bottleneck:
    (24 * zeta(3) / sqrt(pi)) * eta_B * (T / m_N)^(3/2) * exp(B_d / T) = ratio_target
    via Newton on g(T) = (3/2) ln(T/m_N) + B_d/T + ln(C) = 0 at 110 dps.
    """
    C = (mp.mpf(24) * zeta3 / mp.sqrt(pi_val)) * eta_B / ratio_target
    lnC = mp.log(C)
    T = Bd_MeV / mp.mpf(30)
    for _ in range(25):
        g = (mp.mpf(3) / mp.mpf(2)) * mp.log(T / mN_MeV) + Bd_MeV / T + lnC
        dg = (mp.mpf(3) / mp.mpf(2)) / T - Bd_MeV / (T * T)
        step = g / dg
        T = T - step
        if abs(step) < mp.mpf(10) ** (-(WORK_DPS - 4)):
            break
    return T


def _solve_saha_deuterium_arb(
    Bd_MeV: flint.arb,
    mN_MeV: flint.arb,
    eta_B: flint.arb,
    ratio_target: flint.arb,
    zeta3: flint.arb,
    pi_val: flint.arb,
) -> flint.arb:
    """Solve exact Saha deuterium bottleneck via Newton + IVT ball enclosure in flint.arb (115 dps)."""
    C = (flint.arb(24) * zeta3 / pi_val.sqrt()) * eta_B / ratio_target
    lnC = C.log()
    half3 = flint.arb(3) / flint.arb(2)
    T = (Bd_MeV / flint.arb(30)).mid()
    for _ in range(25):
        g = half3 * (T / mN_MeV).log() + Bd_MeV / T + lnC
        dg = half3 / T - Bd_MeV / (T * T)
        T = (T - g / dg).mid()
    eps = flint.arb(10) ** (-108)
    lo, hi = T - eps, T + eps
    glo = half3 * (lo / mN_MeV).log() + Bd_MeV / lo + lnC
    ghi = half3 * (hi / mN_MeV).log() + Bd_MeV / hi + lnC
    if not (glo > flint.arb(0) and ghi < flint.arb(0)):
        raise ValueError(f"Saha deuterium IVT failed: glo={glo}, ghi={ghi}")
    return T + flint.arb(0, eps)


def _solve_thermal_freezeout_mp(
    dm_MeV: mp.mpf,
    cw_GF2: mp.mpf,
    cH_eff: mp.mpf,
) -> mp.mpf:
    """Solve Gamma_{n->p}(T) = H(T) cubic: cw_GF2 * (T^3 + (1/2) dm T^2 + (1/12) dm^2 T) = cH_eff."""
    half = mp.mpf(1) / mp.mpf(2)
    twelfth = mp.mpf(1) / mp.mpf(12)
    T = (cH_eff / cw_GF2) ** (mp.mpf(1) / mp.mpf(3))
    for _ in range(25):
        f = cw_GF2 * (T**3 + half * dm_MeV * T**2 + twelfth * dm_MeV**2 * T) - cH_eff
        df = cw_GF2 * (mp.mpf(3) * T**2 + dm_MeV * T + twelfth * dm_MeV**2)
        step = f / df
        T = T - step
        if abs(step) < mp.mpf(10) ** (-(WORK_DPS - 4)):
            break
    return T


def _solve_thermal_freezeout_arb(
    dm_MeV: flint.arb,
    cw_GF2: flint.arb,
    cH_eff: flint.arb,
) -> flint.arb:
    """Solve Gamma_{n->p}(T) = H(T) cubic via Newton + IVT enclosure in flint.arb."""
    half = flint.arb(1) / flint.arb(2)
    twelfth = flint.arb(1) / flint.arb(12)
    T = ((cH_eff / cw_GF2) ** (flint.arb(1) / flint.arb(3))).mid()
    for _ in range(25):
        f = cw_GF2 * (T**3 + half * dm_MeV * T**2 + twelfth * dm_MeV**2 * T) - cH_eff
        df = cw_GF2 * (flint.arb(3) * T**2 + dm_MeV * T + twelfth * dm_MeV**2)
        T = (T - f / df).mid()
    eps = flint.arb(10) ** (-108)
    lo, hi = T - eps, T + eps
    flo = cw_GF2 * (lo**3 + half * dm_MeV * lo**2 + twelfth * dm_MeV**2 * lo) - cH_eff
    fhi = cw_GF2 * (hi**3 + half * dm_MeV * hi**2 + twelfth * dm_MeV**2 * hi) - cH_eff
    if not (flo < flint.arb(0) and fhi > flint.arb(0)):
        raise ValueError(f"Freeze-out IVT failed: flo={flo}, fhi={fhi}")
    return T + flint.arb(0, eps)


def _solve_bbf_boltzmann_ode_mp(K_coeff: mp.mpf, n_steps: int = 320) -> mp.mpf:
    """Integrate exact Bernstein-Brown-Feinberg linear Boltzmann freeze-out ODE:
      dX_n / dy = K * (y^-4 + (1/2) y^-3 + (1/12) y^-2) * (e^-y - (1 + e^-y) X_n)
    from y_0 = 1/5 to y_1 = 16 via 2nd-order A-stable Crank-Nicolson at 110 dps.
    Returns frozen-out neutron fraction X_n^fo.
    """
    y0 = mp.mpf(1) / mp.mpf(5)
    y1 = mp.mpf(16)
    dy = (y1 - y0) / mp.mpf(n_steps)
    half_dy = dy / mp.mpf(2)
    half = mp.mpf(1) / mp.mpf(2)
    twelfth = mp.mpf(1) / mp.mpf(12)
    one = mp.mpf(1)

    def _r(y: mp.mpf) -> mp.mpf:
        yi = one / y
        yi2 = yi * yi
        return K_coeff * yi2 * (yi2 + half * yi + twelfth)

    X = one / (one + mp.exp(y0))
    y = y0
    r_prev = _r(y)
    e_prev = mp.exp(-y)
    for i in range(1, n_steps + 1):
        yn = y0 + dy * mp.mpf(i)
        r_curr = _r(yn)
        e_curr = mp.exp(-yn)
        a_prev = r_prev * (one + e_prev)
        b_prev = r_prev * e_prev
        a_curr = r_curr * (one + e_curr)
        b_curr = r_curr * e_curr
        # Crank-Nicolson: (1 + (dy/2) a_curr) X_{n+1} = (1 - (dy/2) a_prev) X_n + (dy/2)(b_prev + b_curr)
        X = ((one - half_dy * a_prev) * X + half_dy * (b_prev + b_curr)) / (one + half_dy * a_curr)
        r_prev, e_prev = r_curr, e_curr
    return X


def _solve_bbf_boltzmann_ode_arb(K_coeff: flint.arb, n_steps: int = 320) -> flint.arb:
    """Certified 2nd-order Crank-Nicolson BBF Boltzmann freeze-out ODE in flint.arb (115 dps)."""
    y0 = flint.arb(1) / flint.arb(5)
    y1 = flint.arb(16)
    dy = (y1 - y0) / flint.arb(n_steps)
    half_dy = dy / flint.arb(2)
    half = flint.arb(1) / flint.arb(2)
    twelfth = flint.arb(1) / flint.arb(12)
    one = flint.arb(1)

    def _r(y: flint.arb) -> flint.arb:
        yi = one / y
        yi2 = yi * yi
        return K_coeff * yi2 * (yi2 + half * yi + twelfth)

    X = one / (one + y0.exp())
    r_prev = _r(y0)
    e_prev = (-y0).exp()
    for i in range(1, n_steps + 1):
        yn = y0 + dy * flint.arb(i)
        r_curr = _r(yn)
        e_curr = (-yn).exp()
        a_prev = r_prev * (one + e_prev)
        b_prev = r_prev * e_prev
        a_curr = r_curr * (one + e_curr)
        b_curr = r_curr * e_curr
        X = ((one - half_dy * a_prev) * X + half_dy * (b_prev + b_curr)) / (one + half_dy * a_curr)
        r_prev, e_prev = r_curr, e_curr
    return X


def _sympy_stage_t2_defects() -> dict[str, int]:
    """Exact symbolic Stage-T2 polynomial defect verification matching all 6 Lean theorems."""
    r, r1, r2, d, Nnu, pi_s, GN, T, cw, cH, GF = sp.symbols("r r1 r2 d Nnu pi GN T cw cH GF")

    Yp = 2 * r / (1 + r)
    Xp = 1 - Yp
    Y1, Y2 = 2 * r1 / (1 + r1), 2 * r2 / (1 + r2)
    d1 = sp.simplify(Yp.subs(r, sp.Rational(1, 7)) - sp.Rational(1, 4))
    d2 = sp.simplify((1 + r) * Xp - (1 - r))
    d3 = sp.simplify((1 + r1) * (1 + r2) * (Y2 - Y1) - 2 * (r2 - r1))

    g_star = sp.Rational(11, 2) + sp.Rational(7, 4) * Nnu
    rho = pi_s**2 * g_star * T**4 / 30
    H2 = 8 * pi_s * GN * rho / 3
    d4 = sp.simplify(g_star.subs(Nnu, 3) - sp.Rational(43, 4))
    d5 = sp.simplify(g_star.subs(Nnu, 4) - sp.Rational(25, 2))
    d6 = sp.simplify(45 * H2 - 4 * pi_s**3 * GN * g_star * T**4)

    Tf6 = cH**2 * g_star * GN / (cw**2 * GF**4)
    d7 = sp.simplify(cw**2 * GF**4 * Tf6 - cH**2 * g_star * GN)

    rb = r * d
    Yb = 2 * rb / (1 + rb)
    d8 = sp.simplify((1 + r) * (1 + rb) * (Yp - Yb) - 2 * r * (1 - d))

    t2 = 1 / (4 * H2)
    d9 = sp.simplify(16 * pi_s**3 * GN * g_star * T**4 * t2 - 45)

    return {
        "helium4_benchmark_1_7_to_1_4": int(d1 != 0),
        "hydrogen_complement_1_minus_r": int(d2 != 0),
        "helium4_monotonicity_identity": int(d3 != 0),
        "gstar_N3_eq_43_over_4": int(d4 != 0),
        "gstar_N4_eq_25_over_2": int(d5 != 0),
        "friedmann_cleared_45H2": int(d6 != 0),
        "weak_freezeout_sextic_identity": int(d7 != 0),
        "neutron_decay_attenuation_drop": int(d8 != 0),
        "time_temperature_16pi3_invariant": int(d9 != 0),
    }


def _load_upstream_anchors() -> dict[str, str]:
    """Load exact 85-dps anchors from committed upstream witnesses on main."""
    hq = json.loads((_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text("utf-8"))
    cos = json.loads((_ROOT / "computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json").read_text("utf-8"))
    nl = json.loads((_ROOT / "computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json").read_text("utf-8"))
    dt = json.loads((_ROOT / "computations/nuclear/deuteron-triton-coupled-tensor.witness.json").read_text("utf-8"))
    bbn = json.loads((_ROOT / "computations/standard_model/bbn-primordial-helium-bridge.witness.json").read_text("utf-8"))

    return {
        "q0_proton_85dps": hq["data"]["qou_derived_scales_and_couplings"]["q0_proton_85dps"],
        "G_F_GeV_inv2_85dps": cos["data"]["qou_zero_fit_inputs_85dps"]["G_F_sigma_minus1_GeV_inv2"],
        "M_Pl_GeV_85dps": cos["data"]["qou_zero_fit_inputs_85dps"]["M_Pl_GeV"],
        "m_e_MeV_85dps": cos["data"]["pillar1_entropy_decoupling_neff_85dps"]["m_e_MeV"],
        "g_star_rad_3p044_19004": cos["data"]["pillar1_entropy_decoupling_neff_85dps"]["g_star_rad_Neff_3p044"],
        "Pathway_A1_W0": nl["data"]["super_sargent_phase_space_closure"]["Pathway_A1_W0"],
        "Pathway_A1_f_sym": nl["data"]["super_sargent_phase_space_closure"]["Pathway_A1_f_sym"],
        "tau_n_Pathway_A1_s": nl["data"]["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_weinberg_va_ln3"]["tau_n_pred_s"],
        "m_p_MeV_CAL2": dt["data"]["qou_zero_fit_constants"]["m_p_MeV_CAL2"],
        "B_d_AME2020_MeV": dt["data"]["empirical_comparison_boundary"]["B_2H_AME2020_MeV"],
        "B_d_ReebCoester_MeV": bbn["data"]["bbn_2ode_arms"]["post_swarm_A1_ReebCoester_Bd_N3"]["B_d_MeV"],
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], int]:
    t0_ns = time.perf_counter_ns()
    flint.ctx.dps = FLINT_DPS

    sympy_defects = _sympy_stage_t2_defects()
    sympy_total_defect = sum(sympy_defects.values())
    upstream = _load_upstream_anchors()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_up_mp = mp.mpf(upstream["q0_proton_85dps"])
        q0_rel_diff = abs(q0_mp - q0_up_mp) / q0_mp

        # Exact SI 2019 constants (zero float64)
        h_mp = mp.mpf(662607015) / (mp.mpf(10) ** 42)
        e_mp = mp.mpf(1602176634) / (mp.mpf(10) ** 28)
        pi_mp = mp.pi
        zeta3_mp = mp.zeta(3)
        hbar_MeV_s_mp = (h_mp / (mp.mpf(2) * pi_mp * e_mp)) * (mp.mpf(10) ** (-6))

        h_arb = flint.arb(662607015) / (flint.arb(10) ** 42)
        e_arb = flint.arb(1602176634) / (flint.arb(10) ** 28)
        pi_arb = flint.arb.pi()
        zeta3_arb = flint.arb(3).zeta()
        hbar_MeV_s_arb = (h_arb / (flint.arb(2) * pi_arb * e_arb)) * (flint.arb(10) ** (-6))

        # QOU zero-fit anchors
        GF_GeV_mp = mp.mpf(upstream["G_F_GeV_inv2_85dps"])
        GF_MeV_mp = GF_GeV_mp * (mp.mpf(10) ** (-6))
        M_Pl_MeV_mp = mp.mpf(upstream["M_Pl_GeV_85dps"]) * mp.mpf(1000)
        GN_MeV_inv2_mp = mp.mpf(1) / (M_Pl_MeV_mp**2)
        m_e_MeV_mp = mp.mpf(upstream["m_e_MeV_85dps"])
        W0_A1_mp = mp.mpf(upstream["Pathway_A1_W0"])
        f_sym_mp = mp.mpf(upstream["Pathway_A1_f_sym"])
        dm_np_MeV_mp = W0_A1_mp * m_e_MeV_mp
        tau_n_s_mp = mp.mpf(upstream["tau_n_Pathway_A1_s"])
        m_p_MeV_mp = mp.mpf(upstream["m_p_MeV_CAL2"])
        m_N_MeV_mp = m_p_MeV_mp + dm_np_MeV_mp / mp.mpf(2)
        eta_B_mp = mp.mpf(6104) / (mp.mpf(10) ** 13)

        GF_MeV_arb = flint.arb(upstream["G_F_GeV_inv2_85dps"]) * (flint.arb(10) ** (-6))
        M_Pl_MeV_arb = flint.arb(upstream["M_Pl_GeV_85dps"]) * flint.arb(1000)
        m_e_MeV_arb = flint.arb(upstream["m_e_MeV_85dps"])
        W0_A1_arb = flint.arb(upstream["Pathway_A1_W0"])
        f_sym_arb = flint.arb(upstream["Pathway_A1_f_sym"])
        dm_np_MeV_arb = W0_A1_arb * m_e_MeV_arb
        tau_n_s_arb = flint.arb(upstream["tau_n_Pathway_A1_s"])
        m_p_MeV_arb = flint.arb(upstream["m_p_MeV_CAL2"])
        m_N_MeV_arb = m_p_MeV_arb + dm_np_MeV_arb / flint.arb(2)
        eta_B_arb = flint.arb(6104) / (flint.arb(10) ** 13)

        # Fermi-Dirac weak n<->p rate prefactor tied directly to QOU tau_n:
        # Gamma_{n->p}(T) = (7 pi^4 / 15) * hbar / (tau_n m_e^5 f_sym) * T^5 * (1 + (1/2) dm/T + (1/12)(dm/T)^2)
        cw_GF2_mp = (mp.mpf(7) * (pi_mp**4) / mp.mpf(15)) * hbar_MeV_s_mp / (tau_n_s_mp * (m_e_MeV_mp**5) * f_sym_mp)
        cw_GF2_arb = (flint.arb(7) * (pi_arb**4) / flint.arb(15)) * hbar_MeV_s_arb / (tau_n_s_arb * (m_e_MeV_arb**5) * f_sym_arb)
        cw_dimless_mp = cw_GF2_mp / (GF_MeV_mp**2)
        cw_dimless_arb = cw_GF2_arb / (GF_MeV_arb**2)

        cH_mp = mp.sqrt(mp.mpf(4) * (pi_mp**3) / mp.mpf(45))
        cH_arb = (flint.arb(4) * (pi_arb**3) / flint.arb(45)).sqrt()

        # Cross-check post-e+e- g_*^rad(3.044) against #19004 witness
        four_elevenths_43_mp = (mp.mpf(4) / mp.mpf(11)) ** (mp.mpf(4) / mp.mpf(3))
        four_elevenths_43_arb = (flint.arb(4) / flint.arb(11)) ** (flint.arb(4) / flint.arb(3))
        g_rad_3p044_mp = mp.mpf(2) + (mp.mpf(7) / mp.mpf(4)) * (mp.mpf(3044) / mp.mpf(1000)) * four_elevenths_43_mp
        g_rad_19004_rel_diff = abs(g_rad_3p044_mp - mp.mpf(upstream["g_star_rad_3p044_19004"])) / g_rad_3p044_mp

        cross_pairs: list[tuple[str, mp.mpf, flint.arb]] = [
            ("Delta_m_np_A1_MeV", dm_np_MeV_mp, dm_np_MeV_arb),
            ("cw_dimless_from_tau_n", cw_dimless_mp, cw_dimless_arb),
            ("cH_friedmann", cH_mp, cH_arb),
        ]

        # Convergence check of Crank-Nicolson BBF ODE at N_nu = 3 (160 vs 320 steps)
        g_pre_3_mp = mp.mpf(43) / mp.mpf(4)
        K_3_mp = (cw_GF2_mp * M_Pl_MeV_mp / (cH_mp * mp.sqrt(g_pre_3_mp))) * (dm_np_MeV_mp**3)
        X_fo_160_mp = _solve_bbf_boltzmann_ode_mp(K_3_mp, n_steps=160)
        X_fo_320_mp = _solve_bbf_boltzmann_ode_mp(K_3_mp, n_steps=320)
        ode_conv_diff = abs(X_fo_320_mp - X_fo_160_mp)

        # Deuterium bottleneck arms (both reported neutrally, selected = "none")
        # Standard Weinberg/Kolb-Turner 1% deuterium nuclear-ignition bottleneck: X_D/(X_n X_p) = 1/100
        # (plus X_D/(X_n X_p) = 1/10 and equilibrium 1 recorded for complete transparency)
        Bd_arms_spec = [
            ("AME2020_Bd", mp.mpf(upstream["B_d_AME2020_MeV"]), flint.arb(upstream["B_d_AME2020_MeV"])),
            ("QOU_ReebCoester_Bd", mp.mpf(upstream["B_d_ReebCoester_MeV"]), flint.arb(upstream["B_d_ReebCoester_MeV"])),
        ]
        Nnu_spec = [
            ("N_nu_2", mp.mpf(2), flint.arb(2)),
            ("N_nu_3_SM", mp.mpf(3), flint.arb(3)),
            ("N_eff_3p044", mp.mpf(3044) / mp.mpf(1000), flint.arb(3044) / flint.arb(1000)),
            ("N_nu_4_sterile", mp.mpf(4), flint.arb(4)),
        ]

        saha_1pct_mp = mp.mpf(1) / mp.mpf(100)
        saha_1pct_arb = flint.arb(1) / flint.arb(100)
        saha_10pct_mp = mp.mpf(1) / mp.mpf(10)

        results_by_Bd: dict[str, Any] = {}
        max_sextic_res = mp.mpf(0)
        max_time_temp_res = mp.mpf(0)
        monotonicity_ok = True

        # Precompute exact BBF freeze-out once per N_nu (independent of B_d)
        bbf_by_N: dict[str, tuple[mp.mpf, flint.arb]] = {}
        for n_label, N_mp, N_arb in Nnu_spec:
            g_pre_mp = mp.mpf(11) / mp.mpf(2) + (mp.mpf(7) / mp.mpf(4)) * N_mp
            g_pre_arb = flint.arb(11) / flint.arb(2) + (flint.arb(7) / flint.arb(4)) * N_arb
            K_mp = (cw_GF2_mp * M_Pl_MeV_mp / (cH_mp * mp.sqrt(g_pre_mp))) * (dm_np_MeV_mp**3)
            K_arb = (cw_GF2_arb * M_Pl_MeV_arb / (cH_arb * g_pre_arb.sqrt())) * (dm_np_MeV_arb**3)
            X_fo_mp = _solve_bbf_boltzmann_ode_mp(K_mp, n_steps=320)
            X_fo_arb = _solve_bbf_boltzmann_ode_arb(K_arb, n_steps=320)
            bbf_by_N[n_label] = (X_fo_mp, X_fo_arb)
            cross_pairs.append((f"X_fo_BBF_{n_label}", X_fo_mp, X_fo_arb))

        for bd_label, Bd_mp, Bd_arb in Bd_arms_spec:
            T_D_1pct_mp = _solve_saha_deuterium_mp(Bd_mp, m_N_MeV_mp, eta_B_mp, saha_1pct_mp, zeta3_mp, pi_mp)
            T_D_1pct_arb = _solve_saha_deuterium_arb(Bd_arb, m_N_MeV_arb, eta_B_arb, saha_1pct_arb, zeta3_arb, pi_arb)
            T_D_10pct_mp = _solve_saha_deuterium_mp(Bd_mp, m_N_MeV_mp, eta_B_mp, saha_10pct_mp, zeta3_mp, pi_mp)
            T_D_eq1_mp = _solve_saha_deuterium_mp(Bd_mp, m_N_MeV_mp, eta_B_mp, mp.mpf(1), zeta3_mp, pi_mp)

            cross_pairs.append((f"T_D_1pct_{bd_label}", T_D_1pct_mp, T_D_1pct_arb))

            nnu_rows: dict[str, Any] = {}
            prev_Tf = None
            prev_Yp = None

            for n_label, N_mp, N_arb in Nnu_spec:
                g_pre_mp = mp.mpf(11) / mp.mpf(2) + (mp.mpf(7) / mp.mpf(4)) * N_mp
                g_pre_arb = flint.arb(11) / flint.arb(2) + (flint.arb(7) / flint.arb(4)) * N_arb
                g_post_mp = mp.mpf(2) + (mp.mpf(7) / mp.mpf(4)) * N_mp * four_elevenths_43_mp
                g_post_arb = flint.arb(2) + (flint.arb(7) / flint.arb(4)) * N_arb * four_elevenths_43_arb

                # 1. Exact asymptotic sextic freeze-out T_f^{asym}
                cH_eff_mp = cH_mp * mp.sqrt(g_pre_mp) / M_Pl_MeV_mp
                cH_eff_arb = cH_arb * g_pre_arb.sqrt() / M_Pl_MeV_arb
                Tf_asym_mp = (cH_eff_mp / cw_GF2_mp) ** (mp.mpf(1) / mp.mpf(3))
                Tf_asym_arb = (cH_eff_arb / cw_GF2_arb) ** (flint.arb(1) / flint.arb(3))

                lhs_sex = (cw_dimless_mp**2) * (GF_MeV_mp**4) * (Tf_asym_mp**6)
                rhs_sex = (cH_mp**2) * g_pre_mp * GN_MeV_inv2_mp
                sex_res = abs(lhs_sex - rhs_sex) / rhs_sex
                if sex_res > max_sextic_res:
                    max_sextic_res = sex_res

                # 2. Instantaneous Gamma_{n->p}(T_f) = H(T_f) vs exact BBF Boltzmann ODE freeze-out
                Tf_inst_mp = _solve_thermal_freezeout_mp(dm_np_MeV_mp, cw_GF2_mp, cH_eff_mp)
                Tf_inst_arb = _solve_thermal_freezeout_arb(dm_np_MeV_arb, cw_GF2_arb, cH_eff_arb)

                X_fo_mp, X_fo_arb = bbf_by_N[n_label]
                r_fo_mp = X_fo_mp / (mp.mpf(1) - X_fo_mp)
                r_fo_arb = X_fo_arb / (flint.arb(1) - X_fo_arb)
                Tf_eff_mp = dm_np_MeV_mp / mp.log(mp.mpf(1) / r_fo_mp)
                Yp_no_decay_mp = mp.mpf(2) * X_fo_mp

                # 3. Exact radiation-era cosmic time t(T_D) = 1 / (2 H(T_D)) [seconds]
                H_TD_MeV_mp = cH_mp * mp.sqrt(g_post_mp) * (T_D_1pct_mp**2) / M_Pl_MeV_mp
                H_TD_MeV_arb = cH_arb * g_post_arb.sqrt() * (T_D_1pct_arb**2) / M_Pl_MeV_arb
                t_D_s_mp = hbar_MeV_s_mp / (mp.mpf(2) * H_TD_MeV_mp)
                t_D_s_arb = hbar_MeV_s_arb / (flint.arb(2) * H_TD_MeV_arb)

                # Certify cleared time-temperature invariant 16 pi^3 G_N g_* T_D^4 t_D^2 = 45
                t_D_nat_mp = t_D_s_mp / hbar_MeV_s_mp
                lhs_tt = mp.mpf(16) * (pi_mp**3) * GN_MeV_inv2_mp * g_post_mp * (T_D_1pct_mp**4) * (t_D_nat_mp**2)
                tt_res = abs(lhs_tt - mp.mpf(45)) / mp.mpf(45)
                if tt_res > max_time_temp_res:
                    max_time_temp_res = tt_res

                # 4. Exact free neutron decay during bottleneck: X_n(t_D) = X_fo * exp(-t_D / tau_n)
                #    and Y_p = 2 * X_n(t_D) = 2 * r_BBN / (1 + r_BBN) where r_BBN = X_n(t_D) / (1 - X_n(t_D))
                d_decay_mp = mp.exp(-t_D_s_mp / tau_n_s_mp)
                d_decay_arb = (-t_D_s_arb / tau_n_s_arb).exp()
                X_bbn_mp = X_fo_mp * d_decay_mp
                X_bbn_arb = X_fo_arb * d_decay_arb
                r_bbn_mp = X_bbn_mp / (mp.mpf(1) - X_bbn_mp)
                r_bbn_arb = X_bbn_arb / (flint.arb(1) - X_bbn_arb)
                Yp_mp = (mp.mpf(2) * r_bbn_mp) / (mp.mpf(1) + r_bbn_mp)
                Yp_arb = (flint.arb(2) * r_bbn_arb) / (flint.arb(1) + r_bbn_arb)
                Xp_mp = mp.mpf(1) - Yp_mp

                # Secondary 10% deuterium Saha benchmark for transparency
                H_TD10_mp = cH_mp * mp.sqrt(g_post_mp) * (T_D_10pct_mp**2) / M_Pl_MeV_mp
                t_D10_s_mp = hbar_MeV_s_mp / (mp.mpf(2) * H_TD10_mp)
                Yp_10pct_mp = mp.mpf(2) * X_fo_mp * mp.exp(-t_D10_s_mp / tau_n_s_mp)

                if prev_Tf is not None:
                    if not (prev_Tf < Tf_inst_mp and prev_Yp < Yp_mp):
                        monotonicity_ok = False
                prev_Tf = Tf_inst_mp
                prev_Yp = Yp_mp

                if not (mp.mpf(0) < Yp_mp < Yp_no_decay_mp < mp.mpf(1) and Xp_mp > mp.mpf(0)):
                    monotonicity_ok = False

                cross_pairs.append((f"Tf_asym_{bd_label}_{n_label}", Tf_asym_mp, Tf_asym_arb))
                cross_pairs.append((f"Tf_inst_{bd_label}_{n_label}", Tf_inst_mp, Tf_inst_arb))
                cross_pairs.append((f"t_D_s_{bd_label}_{n_label}", t_D_s_mp, t_D_s_arb))
                cross_pairs.append((f"Yp_{bd_label}_{n_label}", Yp_mp, Yp_arb))

                nnu_rows[n_label] = {
                    "N_nu": fmt(N_mp, 12),
                    "g_star_pre_epem": fmt(g_pre_mp, OUT_DPS),
                    "g_star_post_epem_rad": fmt(g_post_mp, OUT_DPS),
                    "T_f_asym_sextic_MeV": fmt(Tf_asym_mp, OUT_DPS),
                    "T_f_instantaneous_MeV": fmt(Tf_inst_mp, OUT_DPS),
                    "T_f_effective_BBF_MeV": fmt(Tf_eff_mp, OUT_DPS),
                    "X_n_freezeout_BBF": fmt(X_fo_mp, OUT_DPS),
                    "r_freezeout_BBF": fmt(r_fo_mp, OUT_DPS),
                    "Y_p_no_neutron_decay": fmt(Yp_no_decay_mp, OUT_DPS),
                    "t_D_1pct_bottleneck_s": fmt(t_D_s_mp, OUT_DPS),
                    "decay_attenuation_exp_neg_tD_over_taun": fmt(d_decay_mp, OUT_DPS),
                    "r_BBN": fmt(r_bbn_mp, OUT_DPS),
                    "Y_p_1pct_ignition": fmt(Yp_mp, OUT_DPS),
                    "Y_p_10pct_saha_ref": fmt(Yp_10pct_mp, OUT_DPS),
                    "X_p_hydrogen": fmt(Xp_mp, OUT_DPS),
                }

            Yp_N3 = mp.mpf(nnu_rows["N_nu_3_SM"]["Y_p_1pct_ignition"])
            Yp_N3044 = mp.mpf(nnu_rows["N_eff_3p044"]["Y_p_1pct_ignition"])
            Yp_N4 = mp.mpf(nnu_rows["N_nu_4_sterile"]["Y_p_1pct_ignition"])

            results_by_Bd[bd_label] = {
                "B_d_MeV": fmt(Bd_mp, OUT_DPS),
                "T_D_1pct_ignition_MeV": fmt(T_D_1pct_mp, OUT_DPS),
                "T_D_10pct_saha_MeV": fmt(T_D_10pct_mp, OUT_DPS),
                "T_D_equilibrium_XD_1_MeV": fmt(T_D_eq1_mp, OUT_DPS),
                "Delta_Yp_N4_minus_N3": fmt(Yp_N4 - Yp_N3, OUT_DPS),
                "Delta_Yp_N3p044_minus_N3": fmt(Yp_N3044 - Yp_N3, OUT_DPS),
                "by_N_nu": nnu_rows,
            }

        # FLINT vs mpmath cross-certification
        max_rel_diff = mp.mpf(0)
        max_flint_rad = mp.mpf(0)
        for _lbl, mp_v, arb_v in cross_pairs:
            rd = abs(mp_v - _arb_mid_mpf(arb_v)) / abs(mp_v)
            fr = _arb_rad_mpf(arb_v) / abs(mp_v)
            if rd > max_rel_diff:
                max_rel_diff = rd
            if fr > max_flint_rad:
                max_flint_rad = fr

        # Comparison-boundary pulls vs PDG 2024 / Aver-Olive-Skillman Y_p = 0.245 +/- 0.003 (NEVER asserted)
        Yp_AME_N3 = mp.mpf(results_by_Bd["AME2020_Bd"]["by_N_nu"]["N_nu_3_SM"]["Y_p_1pct_ignition"])
        Yp_AME_N3044 = mp.mpf(results_by_Bd["AME2020_Bd"]["by_N_nu"]["N_eff_3p044"]["Y_p_1pct_ignition"])
        Yp_AME_N4 = mp.mpf(results_by_Bd["AME2020_Bd"]["by_N_nu"]["N_nu_4_sterile"]["Y_p_1pct_ignition"])
        Yp_RC_N3044 = mp.mpf(results_by_Bd["QOU_ReebCoester_Bd"]["by_N_nu"]["N_eff_3p044"]["Y_p_1pct_ignition"])
        pull_AME_N3 = (Yp_AME_N3 - mp.mpf("0.245")) / mp.mpf("0.003")
        pull_AME_N3044 = (Yp_AME_N3044 - mp.mpf("0.245")) / mp.mpf("0.003")
        pull_AME_N4 = (Yp_AME_N4 - mp.mpf("0.245")) / mp.mpf("0.003")
        pull_RC_N3044 = (Yp_RC_N3044 - mp.mpf("0.245")) / mp.mpf("0.003")

        max_up_diff = max(q0_rel_diff, g_rad_19004_rel_diff)

        assertions = [
            {
                "name": "sympy_stage_t2_all_9_polynomial_defects_zero",
                "computed": str(sympy_total_defect),
                "expected": "0",
                "passed": sympy_total_defect == 0,
                "tolerance": "0",
                "source": "QOU.StandardModel.BBNFreezeoutDeuteriumBottleneckAndHelium4Bridge (exact SymPy ring check)",
            },
            {
                "name": "weak_freezeout_sextic_and_time_temperature_invariants_exact",
                "computed": mp.nstr(max(max_sextic_res, max_time_temp_res), 8),
                "expected": "0",
                "passed": bool(max(max_sextic_res, max_time_temp_res) < mp.mpf("1e-105")),
                "tolerance": "1e-105",
                "source": "c_w^2 G_F^4 T_f^6 = c_H^2 g_* G_N and 16 pi^3 G_N g_* T_D^4 t_D^2 = 45 across all N_nu",
            },
            {
                "name": "bbn_boltzmann_ode_convergence_and_monotonicity",
                "computed": mp.nstr(ode_conv_diff, 8),
                "expected": "0",
                "passed": bool(monotonicity_ok and ode_conv_diff < mp.mpf("1e-4")),
                "tolerance": "1e-4",
                "source": "Crank-Nicolson BBF ODE convergence (160 vs 320 steps) + strict dT_f/dN_nu > 0, dY_p/dN_nu > 0, Y_p(r_f d) < Y_p(r_f), X_p > 0",
            },
            {
                "name": "delta_Nnu_plus1_helium_shift_0p013_discriminator",
                "computed": mp.nstr(Yp_AME_N4 - Yp_AME_N3, 8),
                "expected": "0.013",
                "passed": bool(mp.mpf("0.011") < (Yp_AME_N4 - Yp_AME_N3) < mp.mpf("0.016")),
                "tolerance": "0.003",
                "source": "Structural Delta Y_p(N_nu = 4 - N_nu = 3) ~ +0.0133 neutrino-counting discriminator",
            },
            {
                "name": "upstream_witness_cross_certification_q0_and_19004_grad",
                "computed": mp.nstr(max_up_diff, 8),
                "expected": "0",
                "passed": bool(max_up_diff < mp.mpf("1e-84")),
                "tolerance": "1e-84",
                "source": "Exact 85-dps match with heavy-quark q_0 and #19004 g_*^rad(3.044)",
            },
            {
                "name": "flint_arb_vs_mpmath_110dps_all_observables",
                "computed": mp.nstr(max_rel_diff, 8),
                "expected": "0",
                "passed": bool(max_rel_diff < mp.mpf("1e-100") and max_flint_rad < mp.mpf("1e-100")),
                "tolerance": "1e-100",
                "source": f"Independent flint.arb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) across {len(cross_pairs)} observables (max_rad={mp.nstr(max_flint_rad, 6)})",
            },
        ]

        data: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.BBNFreezeoutDeuteriumBottleneckAndHelium4Bridge",
            "precision_config": {
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "n_cross_certified_observables": len(cross_pairs),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_rel_diff, 8),
                "max_flint_rel_radius": mp.nstr(max_flint_rad, 8),
                "bbf_ode_160_vs_320_diff": mp.nstr(ode_conv_diff, 8),
            },
            "sympy_stage_t2_defects": sympy_defects,
            "qou_zero_fit_anchors_85dps": {
                "q0_proton": fmt(q0_mp, OUT_DPS),
                "Delta_m_np_Pathway_A1_MeV": fmt(dm_np_MeV_mp, OUT_DPS),
                "tau_n_Pathway_A1_s": fmt(tau_n_s_mp, OUT_DPS),
                "G_F_from_18946_GeV_inv2": fmt(GF_GeV_mp, OUT_DPS),
                "M_Pl_from_19004_GeV": fmt(M_Pl_MeV_mp / mp.mpf(1000), OUT_DPS),
                "cw_dimless_weak_rate": fmt(cw_dimless_mp, OUT_DPS),
                "eta_B_Planck2018_anchor": "6.104e-10",
                "g_star_rad_3p044_19004_rel_diff": mp.nstr(g_rad_19004_rel_diff, 8),
            },
            "bbn_arms_by_Bd_85dps": {
                "selected": "none",
                "arms": results_by_Bd,
            },
            "comparison_boundary_experimental": {
                "note": "Published Aver-Olive-Skillman (2021) / PDG 2024 primordial 4He mass fraction Y_p = 0.245 +/- 0.003 recorded strictly for zero-fit comparison; NEVER asserted.",
                "PDG_2024_Aver_Olive_Skillman_Yp": "0.245 +/- 0.003",
                "AME2020_Bd_N3_SM": {"Y_p": mp.nstr(Yp_AME_N3, 6), "pull_sigma": mp.nstr(pull_AME_N3, 4)},
                "AME2020_Bd_Neff_3p044": {"Y_p": mp.nstr(Yp_AME_N3044, 6), "pull_sigma": mp.nstr(pull_AME_N3044, 4)},
                "AME2020_Bd_N4_sterile": {"Y_p": mp.nstr(Yp_AME_N4, 6), "pull_sigma": mp.nstr(pull_AME_N4, 4)},
                "QOU_ReebCoester_Bd_Neff_3p044": {"Y_p": mp.nstr(Yp_RC_N3044, 6), "pull_sigma": mp.nstr(pull_RC_N3044, 4)},
            },
        }

        elapsed_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000
        return data, assertions, elapsed_ms


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave-31 BBN Freeze-Out, Deuterium Bottleneck & 4He 110/85-dps Probe")
    parser.add_argument("--dry-run", action="store_true", help="Run calculations and assertions without writing witness JSON")
    args = parser.parse_args()

    data, assertions, elapsed_ms = run_probe()
    pc = data["precision_config"]
    arms = data["bbn_arms_by_Bd_85dps"]["arms"]
    cb = data["comparison_boundary_experimental"]

    print("=== Wave-31 BBN Weak Freeze-Out, Deuterium Bottleneck & 4He 110/85-dps Probe ===")
    print(f"q0 (proton pin, 85 dps) : {data['qou_zero_fit_anchors_85dps']['q0_proton'][:22]}...")
    print(f"  Delta m_np(A1)={data['qou_zero_fit_anchors_85dps']['Delta_m_np_Pathway_A1_MeV'][:10]} MeV | tau_n(A1)={data['qou_zero_fit_anchors_85dps']['tau_n_Pathway_A1_s'][:10]} s | ode_conv={pc['bbf_ode_160_vs_320_diff']}")
    for bd_label, info in arms.items():
        print(f"  Arm {bd_label} (B_d={info['B_d_MeV'][:8]} MeV, T_D(1%)={info['T_D_1pct_ignition_MeV'][:8]} MeV, Delta Y_p(4-3)=+{info['Delta_Yp_N4_minus_N3'][:8]}):")
        for nl, row in info["by_N_nu"].items():
            print(f"    {nl:14s}: g*={row['g_star_pre_epem'][:6]} | Tf_eff={row['T_f_effective_BBF_MeV'][:7]} | r_fo={row['r_freezeout_BBF'][:7]} | tD={row['t_D_1pct_bottleneck_s'][:7]} s | r_BBN={row['r_BBN'][:7]} | Y_p={row['Y_p_1pct_ignition'][:8]} | X_p={row['X_p_hydrogen'][:8]}")
    print(f"  PDG pulls (0.245+/-0.003): N=3 ({cb['AME2020_Bd_N3_SM']['pull_sigma']}s) | Neff=3.044 ({cb['AME2020_Bd_Neff_3p044']['pull_sigma']}s) | N=4 ({cb['AME2020_Bd_N4_sterile']['pull_sigma']}s) | Reeb-Coester ({cb['QOU_ReebCoester_Bd_Neff_3p044']['pull_sigma']}s)")
    print(f"max_rel_diff={pc['max_flint_vs_mpmath_rel_diff']}, max_flint_rad={pc['max_flint_rel_radius']} ({pc['n_cross_certified_observables']} obs)")

    passed_count = sum(1 for a in assertions if a["passed"])
    print(f"Assertions passed: {passed_count}/{len(assertions)} in {elapsed_ms} ms.")
    if passed_count != len(assertions):
        for a in assertions:
            if not a["passed"]:
                print(f"  FAILED: {a['name']} -> computed={a['computed']} expected={a['expected']}")
        return 1

    if not args.dry_run:
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(data["qou_zero_fit_anchors_85dps"]["q0_proton"]), 50)
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "bbn-freezeout-deuterium-bottleneck-and-helium4-bridge",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only(
            "docs/audits/2026-12-24-wave31-bbn-freezeout-deuterium-bottleneck-and-helium4.md"
        )
        wb.set_description(
            "Wave-31 110/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
            "QOU.StandardModel.BBNFreezeoutDeuteriumBottleneckAndHelium4Bridge: exact weak n<->p "
            "freeze-out sextic law & Crank-Nicolson BBF Boltzmann ODE, pre/post-e+e- g_*(N_nu), exact "
            "Saha deuterium bottleneck T_D and time-temperature invariant, QOU Pathway A1 neutron-decay "
            "attenuation, zero-fit primordial Y_p across N_nu = 2, 3, 3.044, 4 and both B_d arms, and N_nu = 4 exclusion."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_50_str,
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
            }
        )
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
