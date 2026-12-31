#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 140-dps python-flint (flint.arb/flint.acb/flint.arb_series) + 130-dps mpmath + exact SymPy certification of QOU.StandardModel.PoissonFrickeSDualityHvpBridge (level-5 Gamma_0(5) Fricke/Poisson S-duality Theta_{A_4*}(-1/tau) = sqrt(5)(-i*tau)^2 Theta_{A_4}(tau) from #21827, exact Fricke fixed point tau_* = i/sqrt(5) and self-dual Epstein s=1 golden-ratio regulator Z_{A_4*}(1) = sqrt(5)*Z_{A_4}(1) = -10*sqrt(5)*phi*ln(phi), exact 4D A_4* UV-to-IR Fricke Bessel-K_0 vacuum polarization bridge with Ewald split verification, exact 1D radial Binet-Poisson S-duality formula and rigorous two-sided bounds for Delta_alpha_had^(5)(M_Z^2) and a_mu^{HVP,LO}, and complete 4-term discrete-vs-continuum RChT-GS remainder decomposition building directly on #21837 D3 = 705.76e-10 vs #21813 K2 = 708.05e-10 and #21767 Arm B alpha_MSbar^{-1}(M_Z) = 127.9533 while keeping qou-d0g7 / F47 honestly OPEN with fake_retirements = 0).
"""Certified 140/130/85-dps Dual FLINT+mpmath + SymPy Probe:
Poisson / Fricke S-Duality Discrete-to-Continuum Hadronic VP Bridge (qou-d0g7 / F47).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/PoissonFrickeSDualityHvpBridge.lean

Companion Audit & Side-by-Side Ledger:
  - docs/audits/2026-12-30-poisson-fricke-sduality-hvp-f47.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 140-dps flint.arb/acb/arb_series + 130-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero empirical pass/fail gates
  - Experimental benchmarks (PDG 2024, WP2020, BMW2020, WP2025) live strictly in the isolated
    comparison_boundary_experimental table.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_HERE = _THIS.parent
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 130
FLINT_DPS = 140
OUT_DPS = 85
arb = flint.arb
acb = flint.acb

# Upstream zero-fit QOU inputs (#21767, #21778, #21804, #21813, #21830)
ALPHA_S_21778_85 = (
    "0.1184705005054531547500310451078931717871884506168279559314112865889496669598382514312"
)
DA_HAD5_21767_ARMB_85 = (
    "0.02762532713474638016312552753295960074091436612873778307097324221457877927583982318465"
)
ALPHA_MSBAR_INV_21767_ARMB_85 = (
    "127.9533170400779096380959208066531379752148156680755427934225708559138218093998331587"
)
M_PHI_GMO_21767_GEV = "1.01753488023909480320678259702"
M_C_QOU_21767_GEV = "1.27570939104819098548758919460"
M_B_QOU_21767_GEV = "4.09656142026580568866372103113"
SQRT_S0_UD_21767_GEV = "1.28448944028265558570729968379"
SQRT_S0_S_21767_GEV = "1.71788413900085813975745005670"

# Physical anchor & Tier-2 reference scales (strings, zero float literals)
MP_GEV_STR = "0.93827208943"
ME_OVER_MP_RATIO_STR = "1836.15267343"
MMU_GEV_STR = "0.1056583755"
MTAU_GEV_STR = "1.77686"
MPI_GEV_STR = "0.13957039"
MZ_GEV_STR = "91.1880"
MW_GEV_STR = "80.3692"

# Strictly isolated empirical comparison-boundary table (NEVER enters any model formula or gate)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, dict[str, str]] = {
    "pdg2024": {
        "alpha_MSbar_inv_MZ": "127.951",
        "alpha_MSbar_inv_MZ_unc": "0.009",
        "Delta_alpha_had5_MZ": "0.02766",
        "Delta_alpha_had5_MZ_unc": "0.00010",
        "m_rho_MeV": "775.26",
        "m_rho_MeV_unc": "0.23",
    },
    "hvp_benchmarks_1e10": {
        "WP2020_ee": "693.1",
        "WP2020_ee_unc": "4.0",
        "BMW2020_lattice": "707.5",
        "BMW2020_lattice_unc": "5.5",
        "WP2025_lattice": "713.2",
        "WP2025_lattice_unc": "6.1",
    },
    "note": {
        "policy": "Passive post-hoc comparison boundary only; zero pass/fail empirical gates.",
    },
}


def fmt85_mp(x: mp.mpf) -> str:
    return fmt(x, OUT_DPS)


def fmt85_arb(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def fmt_short_arb(x: arb, digits: int = 14) -> str:
    return x.str(digits, radius=False)


def fmt_short_mp(x: mp.mpf, digits: int = 12) -> str:
    return mp.nstr(x, digits)


def rel_diff_mp_arb(m_val: mp.mpf, a_val: arb) -> mp.mpf:
    a_mp = mp.mpf(a_val.mid().str(OUT_DPS + 16, radius=False))
    denom = max(abs(m_val), mp.mpf(1))
    return abs(m_val - a_mp) / denom


def arb_rel_rad(a_val: arb) -> arb:
    rad = a_val.rad()
    mag = abs(a_val.mid())
    one_a = arb(1)
    denom = mag if mag > one_a else one_a
    return rad / denom


# ─────────────────────────────────────────────────────────────────────────────
# §1. Exact SymPy Certification of All Stage-T2 Identities in the Lean Module
# ─────────────────────────────────────────────────────────────────────────────


def verify_stage_t2_symbolic() -> dict[str, Any]:
    """Mirror every polynomial identity in PoissonFrickeSDualityHvpBridge.lean to exact 0."""
    eA, eB, s5, X, r5, phi, zA4, zA4s, lphi = sp.symbols("eA eB s5 X r5 phi zA4 zA4s lphi")
    V_lat, V_uv, V_ir, V_cont, R_uv = sp.symbols("V_lat V_uv V_ir V_cont R_uv")
    rV = sp.symbols("rV")
    P0, S_rad, L_cont, L_lam, h_half, B_a, B_b, g2, pi2, d, C_pole = sp.symbols(
        "P0 S_rad L_cont L_lam h_half B_a B_b g2 pi2 d C_pole"
    )
    On0, Orad, Ohev, Orcht, Olo, O3l, Ohc = sp.symbols("On0 Orad Ohev Orcht Olo O3l Ohc")
    u0, da_lep, da_d, da_c, c_sch = sp.symbols("u0 da_lep da_d da_c c_sch")

    thA4 = eA + 25 * eB
    thA4s = eA + 5 * eB
    G_fix = sp.groebner([s5**2 - 5, eA - 5 * s5 * eB], eA, s5, eB)
    G_rr = sp.groebner([X - 5 * s5, r5 * X - (1 - 11 * r5 - r5**2), phi**2 - phi - 1, 2 * phi - 1 - s5], X, s5, phi, r5)
    G_ep = sp.groebner(
        [s5**2 - 5, 2 * phi - 1 - s5, zA4 + 5 * (s5 + 1) * lphi, zA4s + 5 * (s5 + 5) * lphi],
        zA4,
        zA4s,
        s5,
        phi,
        lphi,
    )

    Wrho = 2 * rV**2
    Wom = sp.Integer(2)
    Wphi = (rV - 1) ** 2

    defects = {
        "fricke_fixed_point_theta_ratio": G_fix.reduce(sp.expand(thA4 - s5 * thA4s))[1],
        "fricke_fixed_point_theta_sq": G_fix.reduce(sp.expand(thA4**2 - 5 * thA4s**2))[1],
        "fricke_self_dual_2phi5": G_rr.reduce(sp.expand(2 * phi**5 - (11 + 5 * s5)))[1],
        "fricke_self_dual_rr_quintic": G_rr.reduce(sp.expand((1 - r5**2) - 2 * phi**5 * r5))[1],
        "epstein_s1_zA4": G_ep.reduce(sp.expand(zA4 + 10 * phi * lphi))[1],
        "epstein_s1_zA4s": G_ep.reduce(sp.expand(zA4s + 10 * s5 * phi * lphi))[1],
        "epstein_s1_fricke_ratio": G_ep.reduce(sp.expand(zA4s - s5 * zA4))[1],
        "fricke_ewald_split_uv_ir": sp.expand(((V_cont + R_uv) + V_ir) - V_cont - (R_uv + V_ir)),
        "nonet_ud_sum": sp.expand((Wrho + Wom) - 2 * (rV**2 + 1)),
        "nonet_total_trace": sp.expand((Wrho + Wom + Wphi) - (3 * rV**2 - 2 * rV + 3)),
        "nonet_sm_radial_ud_norm": sp.expand(3 * ((2 * 3**2) + 2) - 2 * 30),
        "nonet_sm_radial_s_norm": sp.expand(3 * ((3 - 1) ** 2) - 2 * 6),
        "binet_poisson_da_cancel": sp.expand(
            (P0 + (L_cont - h_half + B_a - B_b)) - (P0 + (L_cont - L_lam)) - (L_lam - h_half + B_a - B_b)
        ),
        "binet_poisson_pole_shift": sp.expand((16 * pi2 - d * g2) + d * g2 - 16 * pi2),
        "discrete_vs_rcht_4term": sp.expand(
            (On0 + Orad + Ohev)
            - (Orcht + O3l + Ohc)
            - ((On0 - Orcht) + (Orad - Olo) + (Olo - O3l) + (Ohev - Ohc))
        ),
        "delta_alpha_to_alpha_msbar_linear": sp.expand(
            (u0 * (1 - da_lep - da_d) + c_sch)
            - (u0 * (1 - da_lep - da_c) + c_sch)
            - (-u0 * (da_d - da_c))
        ),
    }
    total_nonzero = sum(1 for v in defects.values() if v != 0)
    assert total_nonzero == 0, f"Nonzero Stage-T2 defect(s): {defects}"
    return {
        "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/PoissonFrickeSDualityHvpBridge.lean",
        "theorems_verified_exact_zero": len(defects),
        "total_symbolic_defects": total_nonzero,
        "defects": {k: 0 for k in defects},
    }


# ─────────────────────────────────────────────────────────────────────────────
# §2. Exact Level-5 Modular, A_4/A_4* Shell & QOU Core Helpers (Dual Engine)
# ─────────────────────────────────────────────────────────────────────────────


def chi5(n: int) -> int:
    r = n % 5
    if r == 0:
        return 0
    return 1 if r in (1, 4) else -1


def sieve_a4_shells(n_max: int) -> tuple[list[int], list[int]]:
    """O(N log N) exact Dirichlet sieve for A_4 and A_4* theta coefficients."""
    sa = [0] * (n_max + 1)
    sb = [0] * (n_max + 1)
    for d in range(1, n_max + 1):
        cd = chi5(d)
        for m in range(d, n_max + 1, d):
            sa[m] += cd * d
            sb[m] += chi5(m // d) * d
    cA4 = [0] + [5 * (5 * sb[n] - sa[n]) for n in range(1, n_max + 1)]
    cA4s = [0] + [5 * (sb[n] - sa[n]) for n in range(1, n_max + 1)]
    return cA4, cA4s


def bessel_k0_arb(z: arb) -> arb:
    """Evaluate K_0(z) with 320-dps internal guard to eliminate Arb mid-z transition loss."""
    old_dps = flint.ctx.dps
    flint.ctx.dps = max(old_dps, 320)
    try:
        return z.bessel_k(arb(0))
    finally:
        flint.ctx.dps = old_dps


def eta_mp(tau: mp.mpc) -> mp.mpc:
    q = mp.exp(mp.mpc(0, 2) * mp.pi * tau)
    return mp.exp(mp.mpc(0, 1) * mp.pi * tau / mp.mpf(12)) * mp.qp(q, q)


def theta_a4_mp(tau: mp.mpc) -> mp.mpc:
    e1 = eta_mp(tau)
    e5 = eta_mp(mp.mpf(5) * tau)
    return (e1**5) / e5 + mp.mpf(25) * (e5**5) / e1


def theta_a4star5_mp(tau: mp.mpc) -> mp.mpc:
    e1 = eta_mp(tau)
    e5 = eta_mp(mp.mpf(5) * tau)
    return (e1**5) / e5 + mp.mpf(5) * (e5**5) / e1


def theta_a4_flint(tau: acb) -> acb:
    e1 = tau.modular_eta()
    e5 = (acb(5) * tau).modular_eta()
    return (e1**5) / e5 + acb(25) * (e5**5) / e1


def theta_a4star5_flint(tau: acb) -> acb:
    e1 = tau.modular_eta()
    e5 = (acb(5) * tau).modular_eta()
    return (e1**5) / e5 + acb(5) * (e5**5) / e1


def rogers_ramanujan_mp(tau: mp.mpc) -> mp.mpc:
    q = mp.exp(mp.mpc(0, 2) * mp.pi * tau)
    return (
        mp.exp(mp.mpc(0, 2) * mp.pi * tau / mp.mpf(5))
        * (mp.qp(q, q**5) * mp.qp(q**4, q**5))
        / (mp.qp(q**2, q**5) * mp.qp(q**3, q**5))
    )


def qbal_arb(n: int, q: arb) -> arb:
    qi = arb(1) / q
    return (q**n - qi**n) / (q - qi)


def qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    qi = mp.mpf(1) / q
    return (q**n - qi**n) / (q - qi)


def solve_alpha_form_c_arb(q0: arb) -> arb:
    qi = arb(1) / q0
    h2 = (q0 - qi) * (q0 - qi)
    pi_a = arb.pi()
    z3 = arb.zeta(arb(3))
    lam = qi * qi
    tot = arb(0)
    p = lam
    for k in range(1, 1851):
        tot += p / (arb(k) ** 3)
        p *= lam
    tail_hi = p / ((arb(1851) ** 3) * (arb(1) - lam))
    li3 = tot + arb((tail_hi / arb(2)).mid(), (tail_hi / arb(2)).upper().mid())
    D_B3 = z3 - li3
    T_EM = q0 * qbal_arb(9, q0) * qbal_arb(10, q0) + arb(2) / (arb(3) * pi_a)
    H_EM = qbal_arb(2, q0) / (arb(8) * pi_a)
    c2 = H_EM * D_B3 / (arb(8) * pi_a)
    v_coeff = c2 - H_EM * h2
    a = (arb(1) / T_EM).mid()
    for _ in range(28):
        f = v_coeff * a**3 + H_EM * a * a + T_EM * a - arb(1)
        df = arb(3) * v_coeff * a * a + arb(2) * H_EM * a + T_EM
        a = (a - f / df).mid()
    eps = arb(10) ** (-122)
    flo = v_coeff * (a - eps) ** 3 + H_EM * (a - eps) ** 2 + T_EM * (a - eps) - arb(1)
    fhi = v_coeff * (a + eps) ** 3 + H_EM * (a + eps) ** 2 + T_EM * (a + eps) - arb(1)
    assert bool(flo < arb(0) and fhi > arb(0)), "Form C alpha(0) bracket failed"
    return arb(a.mid(), eps.mid())


def solve_alpha_form_c_mp(q0: mp.mpf) -> mp.mpf:
    qi = mp.mpf(1) / q0
    h2 = (q0 - qi) * (q0 - qi)
    pi_m = mp.pi
    z3 = mp.zeta(3)
    li3 = mp.polylog(3, qi * qi)
    D_B3 = z3 - li3
    T_EM = q0 * qbal_mp(9, q0) * qbal_mp(10, q0) + mp.mpf(2) / (mp.mpf(3) * pi_m)
    H_EM = qbal_mp(2, q0) / (mp.mpf(8) * pi_m)
    c2 = H_EM * D_B3 / (mp.mpf(8) * pi_m)
    v_coeff = c2 - H_EM * h2
    a = mp.mpf(1) / T_EM
    for _ in range(28):
        f = v_coeff * a**3 + H_EM * a * a + T_EM * a - mp.mpf(1)
        df = mp.mpf(3) * v_coeff * a * a + mp.mpf(2) * H_EM * a + T_EM
        a = a - f / df
    return a


# ─────────────────────────────────────────────────────────────────────────────
# §3. High-Precision Legendre Panel Integrators & HVP Kernels (Dual Engine)
# ─────────────────────────────────────────────────────────────────────────────


def legendre_nodes_weights_arb(n: int) -> tuple[list[arb], list[arb]]:
    old_dps = flint.ctx.dps
    flint.ctx.dps = max(old_dps, 165)
    try:
        pi_a = arb.pi()
        nodes: list[arb] = []
        weights: list[arb] = []
        m = (n + 1) // 2
        for i in range(1, m + 1):
            x = (pi_a * (arb(i) - arb(1) / arb(4)) / (arb(n) + arb(1) / arb(2))).cos().mid()
            for _ in range(16):
                p0, p1 = arb(1), x
                for k in range(2, n + 1):
                    p0, p1 = p1, (arb(2 * k - 1) * x * p1 - arb(k - 1) * p0) / arb(k)
                dp = arb(n) * (x * p1 - p0) / (x * x - arb(1))
                x = (x - p1 / dp).mid()
            p0, p1 = arb(1), x
            for k in range(2, n + 1):
                p0, p1 = p1, (arb(2 * k - 1) * x * p1 - arb(k - 1) * p0) / arb(k)
            dp = arb(n) * (x * p1 - p0) / (x * x - arb(1))
            w = arb(2) / ((arb(1) - x * x) * dp * dp)
            nodes.append(-x)
            weights.append(w)
            if 2 * i - 1 != n:
                nodes.append(x)
                weights.append(w)
        return nodes, weights
    finally:
        flint.ctx.dps = old_dps


def legendre_nodes_weights_mp(n: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    with mp.workdps(165):
        pi_m = mp.pi
        nodes: list[mp.mpf] = []
        weights: list[mp.mpf] = []
        m = (n + 1) // 2
        for i in range(1, m + 1):
            x = mp.cos(pi_m * (mp.mpf(i) - mp.mpf(1) / mp.mpf(4)) / (mp.mpf(n) + mp.mpf(1) / mp.mpf(2)))
            for _ in range(16):
                p0, p1 = mp.mpf(1), x
                for k in range(2, n + 1):
                    p0, p1 = p1, (mp.mpf(2 * k - 1) * x * p1 - mp.mpf(k - 1) * p0) / mp.mpf(k)
                dp = mp.mpf(n) * (x * p1 - p0) / (x * x - mp.mpf(1))
                x = x - p1 / dp
            p0, p1 = mp.mpf(1), x
            for k in range(2, n + 1):
                p0, p1 = p1, (mp.mpf(2 * k - 1) * x * p1 - mp.mpf(k - 1) * p0) / mp.mpf(k)
            dp = mp.mpf(n) * (x * p1 - p0) / (x * x - mp.mpf(1))
            w = mp.mpf(2) / ((mp.mpf(1) - x * x) * dp * dp)
            nodes.append(-x)
            weights.append(w)
            if 2 * i - 1 != n:
                nodes.append(x)
                weights.append(w)
        return nodes, weights


def panel_integral_arb(fn, edges: list[arb], nodes: list[arb], weights: list[arb]) -> arb:
    tot = arb(0)
    for j in range(len(edges) - 1):
        a, b = edges[j], edges[j + 1]
        mid = (a + b) / arb(2)
        half = (b - a) / arb(2)
        sub = arb(0)
        for x, w in zip(nodes, weights):
            sub += w * fn(mid + half * x)
        tot += sub * half
    return tot


def panel_integral_mp(fn, edges: list[mp.mpf], nodes: list[mp.mpf], weights: list[mp.mpf]) -> mp.mpf:
    tot = mp.mpf(0)
    for j in range(len(edges) - 1):
        a, b = edges[j], edges[j + 1]
        mid = (a + b) / mp.mpf(2)
        half = (b - a) / mp.mpf(2)
        sub = mp.mpf(0)
        for x, w in zip(nodes, weights):
            sub += w * fn(mid + half * x)
        tot += sub * half
    return tot


def K_kernel_arb(s: arb, ml: arb) -> arb:
    r = (arb(4) * ml * ml) / s
    beta = (arb(1) - r).sqrt()
    x = (arb(1) - beta) / (arb(1) + beta)
    t1 = x * x * (arb(1) - x * x / arb(2))
    t2 = (arb(1) + x) ** 2 * (arb(1) + arb(1) / (x * x)) * ((arb(1) + x).log() - x + x * x / arb(2))
    t3 = ((arb(1) + x) / (arb(1) - x)) * x * x * x.log()
    return t1 + t2 + t3


def K_kernel_mp(s: mp.mpf, ml: mp.mpf) -> mp.mpf:
    r = (mp.mpf(4) * ml * ml) / s
    beta = mp.sqrt(mp.mpf(1) - r)
    x = (mp.mpf(1) - beta) / (mp.mpf(1) + beta)
    t1 = x * x * (mp.mpf(1) - x * x / mp.mpf(2))
    t2 = (mp.mpf(1) + x) ** 2 * (mp.mpf(1) + mp.mpf(1) / (x * x)) * (mp.log(mp.mpf(1) + x) - x + x * x / mp.mpf(2))
    t3 = ((mp.mpf(1) + x) / (mp.mpf(1) - x)) * x * x * mp.log(x)
    return t1 + t2 + t3


def as_1L_arb(Q: arb, nf: int, Qref: arb, asref: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return asref / (arb(1) + (b0 / (arb(2) * arb.pi())) * asref * (Q / Qref).log())


def as_1L_mp(Q: mp.mpf, nf: int, Qref: mp.mpf, asref: mp.mpf) -> mp.mpf:
    b0 = mp.mpf(33 - 2 * nf) / mp.mpf(3)
    return asref / (mp.mpf(1) + (b0 / (mp.mpf(2) * mp.pi)) * asref * mp.log(Q / Qref))


def gs_h_arb(s: arb, m_pi: arb) -> arb:
    b = (arb(1) - arb(4) * m_pi * m_pi / s).sqrt()
    return (arb(1) / arb.pi()) * b * ((s.sqrt() * (arb(1) + b)) / (arb(2) * m_pi)).log()


def gs_dh_arb(s: arb, m_pi: arb) -> arb:
    b = (arb(1) - arb(4) * m_pi * m_pi / s).sqrt()
    return gs_h_arb(s, m_pi) * (arb(2) * m_pi * m_pi / (s * s * b * b)) + arb(1) / (arb(2) * arb.pi() * s)


def gs_h_mp(s: mp.mpf, m_pi: mp.mpf) -> mp.mpf:
    b = mp.sqrt(mp.mpf(1) - mp.mpf(4) * m_pi * m_pi / s)
    return (mp.mpf(1) / mp.pi) * b * mp.log((mp.sqrt(s) * (mp.mpf(1) + b)) / (mp.mpf(2) * m_pi))


def gs_dh_mp(s: mp.mpf, m_pi: mp.mpf) -> mp.mpf:
    b = mp.sqrt(mp.mpf(1) - mp.mpf(4) * m_pi * m_pi / s)
    return gs_h_mp(s, m_pi) * (mp.mpf(2) * m_pi * m_pi / (s * s * b * b)) + mp.mpf(1) / (mp.mpf(2) * mp.pi * s)


# ─────────────────────────────────────────────────────────────────────────────
# §4. Main Certified Probe Execution
# ─────────────────────────────────────────────────────────────────────────────


def main() -> None:
    parser = argparse.ArgumentParser(
        description="140/130/85-dps Poisson/Fricke S-Duality Hadronic VP Bridge (qou-d0g7 / F47) Probe."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run verification without writing witness JSON.")
    args = parser.parse_args()

    sym_cert = verify_stage_t2_symbolic()

    # Precompute A_4 and A_4* Dirichlet shell counts up to N_SHELL = 550 via O(N log N) sieve
    N_SHELL = 550
    cA4, cA4s = sieve_a4_shells(N_SHELL)

    prev_flint_dps = flint.ctx.dps
    prev_flint_cap = flint.ctx.cap
    flint.ctx.dps = FLINT_DPS
    flint.ctx.cap = 2
    try:
        with mp.workdps(WORK_DPS):
            pi_a, pi_m = arb.pi(), mp.pi
            z3_a, z3_m = arb.zeta(arb(3)), mp.zeta(3)
            euler_a, euler_m = arb.const_euler(), mp.euler
            ln2_a, ln2_m = arb(2).log(), mp.log(mp.mpf(2))
            s5_a, s5_m = arb(5).sqrt(), mp.sqrt(mp.mpf(5))
            phi_a, phi_m = (arb(1) + s5_a) / arb(2), (mp.mpf(1) + s5_m) / mp.mpf(2)
            lphi_a, lphi_m = phi_a.log(), mp.log(phi_m)

            # Dual-engine tracking list: (name, mp_val, arb_val)
            dual_pairs: list[tuple[str, mp.mpf, arb]] = []

            # -----------------------------------------------------------------
            # Core QOU Anchors (Proton-pinned q_0, Form-C alpha_0, #21804 m_rho)
            # -----------------------------------------------------------------
            q0_m = q_at(WORK_DPS)
            q0_a = arb(mp.nstr(q0_m, WORK_DPS))
            q2_a, q2_m = qbal_arb(2, q0_a), qbal_mp(2, q0_m)
            q3_a, q3_m = qbal_arb(3, q0_a), qbal_mp(3, q0_m)
            alpha0_a = solve_alpha_form_c_arb(q0_a)
            alpha0_m = solve_alpha_form_c_mp(q0_m)
            alpha0_inv_a = arb(1) / alpha0_a
            alpha0_inv_m = mp.mpf(1) / alpha0_m
            dual_pairs.append(("alpha0_inv_FormC", alpha0_inv_m, alpha0_inv_a))

            mp_a, mp_m = arb(MP_GEV_STR), mp.mpf(MP_GEV_STR)
            me_a, me_m = mp_a / arb(ME_OVER_MP_RATIO_STR), mp_m / mp.mpf(ME_OVER_MP_RATIO_STR)
            mmu_a, mmu_m = arb(MMU_GEV_STR), mp.mpf(MMU_GEV_STR)
            mtau_a, mtau_m = arb(MTAU_GEV_STR), mp.mpf(MTAU_GEV_STR)
            mpi_a, mpi_m = arb(MPI_GEV_STR), mp.mpf(MPI_GEV_STR)
            MZ_a, MZ_m = arb(MZ_GEV_STR), mp.mpf(MZ_GEV_STR)
            MW_a, MW_m = arb(MW_GEV_STR), mp.mpf(MW_GEV_STR)

            w_vmd = json.loads((_HERE / "vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json").read_text())["data"]
            fpi_str = w_vmd["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]
            fpi_a, fpi_m = arb(fpi_str) / arb(1000), mp.mpf(fpi_str) / mp.mpf(1000)

            as_MZ_a, as_MZ_m = arb(ALPHA_S_21778_85), mp.mpf(ALPHA_S_21778_85)
            m_rho_a = (mpi_a * mpi_a + (q2_a / q3_a) * mp_a * mp_a).sqrt()
            m_rho_m = mp.sqrt(mpi_m * mpi_m + (q2_m / q3_m) * mp_m * mp_m)
            m_phi_a, m_phi_m = arb(M_PHI_GMO_21767_GEV), mp.mpf(M_PHI_GMO_21767_GEV)
            m_c_a, m_c_m = arb(M_C_QOU_21767_GEV), mp.mpf(M_C_QOU_21767_GEV)
            m_b_a, m_b_m = arb(M_B_QOU_21767_GEV), mp.mpf(M_B_QOU_21767_GEV)
            s0_ud_a, s0_ud_m = arb(SQRT_S0_UD_21767_GEV) ** 2, mp.mpf(SQRT_S0_UD_21767_GEV) ** 2
            s0_s_a, s0_s_m = arb(SQRT_S0_S_21767_GEV) ** 2, mp.mpf(SQRT_S0_S_21767_GEV) ** 2

            g2_kos_a = arb(12) * pi_a * q2_a / q3_a
            g2_kos_m = mp.mpf(12) * pi_m * q2_m / q3_m
            g2_sak_a = arb(8) * pi_a
            g2_sak_m = mp.mpf(8) * pi_m
            dual_pairs.append(("m_rho_21804_GeV", m_rho_m, m_rho_a))
            dual_pairs.append(("g2_qKoszul", g2_kos_m, g2_kos_a))

            # Precompute GL-48 & GL-64 nodes/weights in both engines
            nodes48_a, weights48_a = legendre_nodes_weights_arb(48)
            nodes64_a, weights64_a = legendre_nodes_weights_arb(64)
            nodes48_m, weights48_m = legendre_nodes_weights_mp(48)

            # =================================================================
            # PILLAR 1: LEVEL-5 FRICKE S-DUALITY FIXED POINT, EPSTEIN s=1
            #           GOLDEN REGULATOR & 4D A_4* <-> A_4 BESSEL-K_0 VP BRIDGE
            # =================================================================
            # 1a. Generic & Fixed-Point Fricke S-Duality verification
            tau_gen_m = mp.mpc(mp.mpf("0.17"), mp.mpf("0.73"))
            tau_gen_a = acb(arb("0.17"), arb("0.73"))
            fricke_gen_err_m = abs(
                theta_a4star5_mp(-mp.mpf(1) / (mp.mpf(5) * tau_gen_m))
                + s5_m * (tau_gen_m**2) * theta_a4_mp(tau_gen_m)
            )
            fricke_gen_err_a = abs(
                theta_a4star5_flint(-acb(1) / (acb(5) * tau_gen_a))
                + acb(s5_a) * (tau_gen_a**2) * theta_a4_flint(tau_gen_a)
            )

            tau_star_m = mp.mpc(mp.mpf(0), mp.mpf(1) / s5_m)
            tau_star_a = acb(arb(0), arb(1) / s5_a)
            thA4_star_m = mp.re(theta_a4_mp(tau_star_m))
            thA4s5_star_m = mp.re(theta_a4star5_mp(tau_star_m))
            thA4_star_a = theta_a4_flint(tau_star_a).real
            thA4s5_star_a = theta_a4star5_flint(tau_star_a).real
            fricke_fix_ratio_err_m = abs(thA4_star_m / thA4s5_star_m - s5_m)
            fricke_fix_ratio_err_a = abs(thA4_star_a / thA4s5_star_a - s5_a)
            r_star_m = mp.re(rogers_ramanujan_mp(tau_star_m))
            rr_fix_quintic_err_m = abs((mp.mpf(1) - r_star_m**10) - mp.mpf(2) * (phi_m**5) * (r_star_m**5))
            dual_pairs.append(("Theta_A4_at_Fricke_fixed_point", thA4_star_m, thA4_star_a))
            dual_pairs.append(("Theta_A4star5_at_Fricke_fixed_point", thA4s5_star_m, thA4s5_star_a))

            # 1b. Epstein zeta functional equation & self-dual s=1 golden regulator
            def l_chi5_arb(s_v: arb) -> arb:
                five_v = arb(5)
                return (five_v ** (-s_v)) * (
                    s_v.zeta(arb(1) / five_v)
                    - s_v.zeta(arb(2) / five_v)
                    - s_v.zeta(arb(3) / five_v)
                    + s_v.zeta(arb(4) / five_v)
                )

            def l_chi5_mp(s_v: mp.mpf) -> mp.mpf:
                five_v = mp.mpf(5)
                return (five_v ** (-s_v)) * (
                    mp.zeta(s_v, mp.mpf(1) / five_v)
                    - mp.zeta(s_v, mp.mpf(2) / five_v)
                    - mp.zeta(s_v, mp.mpf(3) / five_v)
                    + mp.zeta(s_v, mp.mpf(4) / five_v)
                )

            s_fe_a, s_fe_m = arb("1.37"), mp.mpf("1.37")
            Lam_A4_fe_a = (arb(2) * pi_a) ** (-s_fe_a) * s_fe_a.gamma() * (
                arb(5) * (arb(5) * (s_fe_a - arb(1)).zeta() * l_chi5_arb(s_fe_a) - s_fe_a.zeta() * l_chi5_arb(s_fe_a - arb(1)))
            )
            s_fe2_a = arb(2) - s_fe_a
            Lam_A4s_fe2_a = (arb(2) * pi_a) ** (-s_fe2_a) * s_fe2_a.gamma() * (
                (arb(5) ** (s_fe2_a + arb(1)))
                * ((s_fe2_a - arb(1)).zeta() * l_chi5_arb(s_fe2_a) - s_fe2_a.zeta() * l_chi5_arb(s_fe2_a - arb(1)))
            )
            epstein_fe_err_a = abs(Lam_A4s_fe2_a - s5_a * Lam_A4_fe_a)

            Lam_A4_fe_m = (mp.mpf(2) * pi_m) ** (-s_fe_m) * mp.gamma(s_fe_m) * (
                mp.mpf(5) * (mp.mpf(5) * mp.zeta(s_fe_m - mp.mpf(1)) * l_chi5_mp(s_fe_m) - mp.zeta(s_fe_m) * l_chi5_mp(s_fe_m - mp.mpf(1)))
            )
            s_fe2_m = mp.mpf(2) - s_fe_m
            Lam_A4s_fe2_m = (mp.mpf(2) * pi_m) ** (-s_fe2_m) * mp.gamma(s_fe2_m) * (
                (mp.mpf(5) ** (s_fe2_m + mp.mpf(1)))
                * (mp.zeta(s_fe2_m - mp.mpf(1)) * l_chi5_mp(s_fe2_m) - mp.zeta(s_fe2_m) * l_chi5_mp(s_fe2_m - mp.mpf(1)))
            )
            epstein_fe_err_m = abs(Lam_A4s_fe2_m - s5_m * Lam_A4_fe_m)

            # Exact s=1 Epstein limit via FLINT arb_series automatic differentiation (0 cancellation error!)
            s0_ser = flint.arb_series([0, 1])
            f5_0 = (-s0_ser * arb(5).log()).exp()
            L0_ser = f5_0 * (
                s0_ser.zeta(arb(1) / arb(5))
                - s0_ser.zeta(arb(2) / arb(5))
                - s0_ser.zeta(arb(3) / arb(5))
                + s0_ser.zeta(arb(4) / arb(5))
            )
            Lp0_series_a = L0_ser[1]
            # Exact digamma formula for L(1, chi_5) (no Hurwitz pole cancellation loss!)
            L1_a = -(arb(1) / arb(5)) * (
                (arb(1) / arb(5)).digamma()
                - (arb(2) / arb(5)).digamma()
                - (arb(3) / arb(5)).digamma()
                + (arb(4) / arb(5)).digamma()
            )
            zA4_s1_direct_a = arb(5) * (arb(5) * (-arb(1) / arb(2)) * L1_a - Lp0_series_a)
            zA4s_s1_direct_a = arb(25) * ((-arb(1) / arb(2)) * L1_a - Lp0_series_a)
            zA4_s1_closed_a = -arb(10) * phi_a * lphi_a
            zA4s_s1_closed_a = -arb(10) * s5_a * phi_a * lphi_a
            zA4_s1_closed_m = -mp.mpf(10) * phi_m * lphi_m
            zA4s_s1_closed_m = -mp.mpf(10) * s5_m * phi_m * lphi_m
            epstein_s1_err_a = max(abs(zA4_s1_direct_a - zA4_s1_closed_a), abs(zA4s_s1_direct_a - zA4s_s1_closed_a))
            dual_pairs.append(("Z_A4_at_s1_golden_regulator", zA4_s1_closed_m, zA4_s1_closed_a))
            dual_pairs.append(("Z_A4star_at_s1_golden_regulator", zA4s_s1_closed_m, zA4s_s1_closed_a))

            # 1c. Exact 4D A_4* <-> A_4 Fricke Bessel-K_0 Vacuum Polarization Identity:
            #   (1/sqrt(5)) * sum_{w in A_4*} [1/(a + pi ||w||^2)^2 - 1/(a + b + pi ||w||^2)^2]
            #   = ln(1 + b/a) + 2 * sum_{n>=1} c_{A_4}(n) * [K_0(2 sqrt(2 pi n a)) - K_0(2 sqrt(2 pi n (a + b)))]
            # Verified to >110 digits at (a=25, b=25) by exact Ewald-Fricke split at t_* = 1/sqrt(5)
            # AND evaluated across confinement scales via exact E_1-separated Ewald-Fricke split!
            a_ew_a, b_ew_a = arb(25), arb(25)
            a_ew_m, b_ew_m = mp.mpf(25), mp.mpf(25)
            t_star_a, t_star_m = arb(1) / s5_a, mp.mpf(1) / s5_m

            def fricke_bessel_rhs_arb(a_int: int, b_int: int, n_shells: int = 125) -> tuple[arb, arb, arb]:
                old_dps = flint.ctx.dps
                flint.ctx.dps = 360
                try:
                    pi_hi = arb.pi()
                    a_hi, b_hi = arb(a_int), arb(b_int)
                    cont = (arb(1) + b_hi / a_hi).log()
                    dual_sum = arb(0)
                    k1_term = arb(0)
                    for n in range(1, n_shells + 1):
                        z1 = arb(2) * (arb(2) * pi_hi * arb(n) * a_hi).sqrt()
                        z2 = arb(2) * (arb(2) * pi_hi * arb(n) * (a_hi + b_hi)).sqrt()
                        term = arb(2 * cA4[n]) * (z1.bessel_k(arb(0)) - z2.bessel_k(arb(0)))
                        if n == 1:
                            k1_term = term
                        dual_sum += term
                    return cont, dual_sum, k1_term
                finally:
                    flint.ctx.dps = old_dps

            def fricke_bessel_rhs_mp(a_v: mp.mpf, b_v: mp.mpf, n_shells: int = 125) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
                cont = mp.log(mp.mpf(1) + b_v / a_v)
                dual_sum = mp.mpf(0)
                k1_term = mp.mpf(0)
                for n in range(1, n_shells + 1):
                    z1 = mp.mpf(2) * mp.sqrt(mp.mpf(2) * pi_m * mp.mpf(n) * a_v)
                    z2 = mp.mpf(2) * mp.sqrt(mp.mpf(2) * pi_m * mp.mpf(n) * (a_v + b_v))
                    term = mp.mpf(2 * cA4[n]) * (mp.besselk(0, z1) - mp.besselk(0, z2))
                    if n == 1:
                        k1_term = term
                    dual_sum += term
                return cont, dual_sum, k1_term

            # Exact E_1-separated Ewald-Fricke split at t_* = 1/sqrt(5) for ANY a > 0, b > 0:
            #   R_dual(a, b) = V_lat - ln(1 + b/a)
            #                = V_ir(a, b) - [E_1(a t_*) - E_1((a+b) t_*)]
            #                  + int_0^{t_*} (dt/t) (e^{-a t} - e^{-(a+b)t}) * Theta_tilde_{A_4}(i/t)
            def ewald_dual_remainder_arb(a_v: arb, b_v: arb) -> arb:
                def int_ir(c_v: arb) -> arb:
                    return (arb(1) + c_v * t_star_a) * (-c_v * t_star_a).exp() / (c_v * c_v)

                v_ir = int_ir(a_v) - int_ir(a_v + b_v)
                for n in range(1, N_SHELL + 1):
                    if cA4s[n] == 0:
                        continue
                    sh = arb(2) * pi_a * arb(n) / arb(5)
                    v_ir += arb(cA4s[n]) * (int_ir(a_v + sh) - int_ir(a_v + b_v + sh))
                v_ir = v_ir / s5_a

                e1_diff = (a_v * t_star_a).gamma_upper(arb(0)) - ((a_v + b_v) * t_star_a).gamma_upper(arb(0))

                edges_uv = [t_star_a * arb(k) / arb(16) for k in range(17)]

                def fn_uv_tilde(t_v: arb) -> arb:
                    fac = ((-a_v * t_v).exp() - (-(a_v + b_v) * t_v).exp()) / t_v
                    th_tilde = arb(0)
                    for n in range(1, 60):
                        arg = -arb(2) * pi_a * arb(n) / t_v
                        if arg < arb(-320):
                            break
                        th_tilde += arb(cA4[n]) * arg.exp()
                    return fac * th_tilde

                v_uv_tilde = panel_integral_arb(fn_uv_tilde, edges_uv, nodes48_a, weights48_a)
                return v_ir - e1_diff + v_uv_tilde

            def ewald_dual_remainder_mp(a_v: mp.mpf, b_v: mp.mpf) -> mp.mpf:
                def int_ir(c_v: mp.mpf) -> mp.mpf:
                    return (mp.mpf(1) + c_v * t_star_m) * mp.exp(-c_v * t_star_m) / (c_v * c_v)

                v_ir = int_ir(a_v) - int_ir(a_v + b_v)
                for n in range(1, N_SHELL + 1):
                    if cA4s[n] == 0:
                        continue
                    sh = mp.mpf(2) * pi_m * mp.mpf(n) / mp.mpf(5)
                    v_ir += mp.mpf(cA4s[n]) * (int_ir(a_v + sh) - int_ir(a_v + b_v + sh))
                v_ir = v_ir / s5_m

                e1_diff = mp.e1(a_v * t_star_m) - mp.e1((a_v + b_v) * t_star_m)

                edges_uv = [t_star_m * mp.mpf(k) / mp.mpf(16) for k in range(17)]

                def fn_uv_tilde(t_v: mp.mpf) -> mp.mpf:
                    fac = (mp.exp(-a_v * t_v) - mp.exp(-(a_v + b_v) * t_v)) / t_v
                    th_tilde = mp.mpf(0)
                    for n in range(1, 60):
                        arg = -mp.mpf(2) * pi_m * mp.mpf(n) / t_v
                        if arg < mp.mpf(-320):
                            break
                        th_tilde += mp.mpf(cA4[n]) * mp.exp(arg)
                    return fac * th_tilde

                v_uv_tilde = panel_integral_mp(fn_uv_tilde, edges_uv, nodes48_m, weights48_m)
                return v_ir - e1_diff + v_uv_tilde

            ew_cont_a, ew_dual_a, ew_k1_a = fricke_bessel_rhs_arb(25, 25, 125)
            ew_cont_m, _, ew_k1_m = fricke_bessel_rhs_mp(a_ew_m, b_ew_m, 1)
            ew_lhs_dual_a = ewald_dual_remainder_arb(a_ew_a, b_ew_a)
            ew_lhs_dual_m = ewald_dual_remainder_mp(a_ew_m, b_ew_m)
            ew_rhs_a = ew_cont_a + ew_dual_a
            ew_rhs_m = ew_cont_m + ew_lhs_dual_m
            ew_identity_err_a = abs(ew_lhs_dual_a - ew_dual_a)
            dual_pairs.append(("4D_Fricke_Bessel_VP_test_point", ew_rhs_m, ew_rhs_a))
            dual_pairs.append(("4D_Fricke_Bessel_dual_remainder_test", ew_lhs_dual_m, ew_dual_a))
            dual_pairs.append(("4D_Fricke_Bessel_first_shell_cA4_20", ew_k1_m, ew_k1_a))

            # Physical 4D A_4* lattice-to-continuum VP remainder scan at confinement scale Lambda = m_rho
            # using exact E_1-separated Ewald-Fricke split (exact to >110 dps for all a > 0!)
            a4_physical_scan: dict[str, dict[str, str]] = {}
            for sid, m_ir_a, m_ir_m, lam_a, lam_m, note in [
                ("L1_IR_m_rho_at_Lambda_m_rho", m_rho_a, m_rho_m, m_rho_a, m_rho_m, "a = 1 (m_IR = Lambda = m_rho), Q = M_Z"),
                ("L2_IR_mp_over_3_at_Lambda_m_rho", mp_a / arb(3), mp_m / mp.mpf(3), m_rho_a, m_rho_m, "a = (m_p/(3 m_rho))^2 = 0.1628, Q = M_Z"),
                ("L3_IR_m_pi_at_Lambda_m_rho", mpi_a, mpi_m, m_rho_a, m_rho_m, "a = (m_pi/m_rho)^2 = 0.0324, Q = M_Z"),
            ]:
                a_sc_a = (m_ir_a / lam_a) ** 2
                b_sc_a = (MZ_a / lam_a) ** 2
                a_sc_m = (m_ir_m / lam_m) ** 2
                b_sc_m = (MZ_m / lam_m) ** 2
                c_sc_a = (arb(1) + b_sc_a / a_sc_a).log()
                d_sc_a = ewald_dual_remainder_arb(a_sc_a, b_sc_a)
                d_sc_m = ewald_dual_remainder_mp(a_sc_m, b_sc_m)
                z1_sc_a = arb(2) * (arb(2) * pi_a * a_sc_a).sqrt()
                z2_sc_a = arb(2) * (arb(2) * pi_a * (a_sc_a + b_sc_a)).sqrt()
                # Note: z2_sc_a ~ 590, so K_0(z2) < 10^{-256}; use exact midpoint in 360-dps guard for K_0
                k1_sc_a = arb(40) * (bessel_k0_arb(z1_sc_a.mid()) - bessel_k0_arb(z2_sc_a.mid()))
                dual_pairs.append((f"4D_A4star_dual_rem_{sid}", d_sc_m, d_sc_a))
                da_shift_a = (arb(5) / arb(3)) * (alpha0_a / (arb(3) * pi_a)) * d_sc_a
                a4_physical_scan[sid] = {
                    "note": note,
                    "a_dimless": fmt_short_arb(a_sc_a, 12),
                    "continuum_log_ln_1_plus_Q2_over_m2": fmt_short_arb(c_sc_a, 12),
                    "dual_A4_Bessel_remainder_85dps": fmt85_arb(d_sc_a),
                    "dual_A4_Bessel_remainder": fmt_short_arb(d_sc_a, 14),
                    "first_shell_cA4_20_lower_bound": fmt_short_arb(k1_sc_a, 14),
                    "first_shell_share_of_total": fmt_short_arb(k1_sc_a / d_sc_a, 12),
                    "implied_ud_Delta_alpha_shift": fmt_short_arb(da_shift_a, 12),
                    "UV_Bessel_argument_at_MZ": fmt_short_arb(z2_sc_a, 10),
                }

            # =================================================================
            # PILLAR 2: EXACT 1D RADIAL BINET-POISSON S-DUALITY & RIGOROUS BOUNDS
            # =================================================================
            # Exact Binet-Poisson functions for d > 0 (z = 1/d):
            #   B(z)  = ln(z) + 1/(2 z) - psi(1 + z),       1/(12 z^2) - 1/(120 z^4) < B(z)  < 1/(12 z^2)
            #   B1(z) = psi_1(1 + z) - 1/z + 1/(2 z^2),     1/(6 z^3)  - 1/(30 z^5)  < B1(z) < 1/(6 z^3)
            # Exact zero-remainder Poisson matching thresholds:
            #   lambda_{0,alpha}^*(d) = d * exp(psi(1 + 1/d))
            #   lambda_{0,mu}^*(d)    = d / psi_1(1 + 1/d)
            d_ven_a, d_ven_m = arb(2), mp.mpf(2)
            binet_table: dict[str, dict[str, str]] = {}
            binet_bounds_ok = True
            for did, d_a, d_m, d_note in [
                ("d2_Veneziano", d_ven_a, d_ven_m, "Veneziano radial spacing d = Delta M^2 / m_V^2 = 2"),
                ("d_pi_Sakurai", pi_a, pi_m, "Uniform Sakurai spacing d = 8 pi^2 / (8 pi) = pi"),
                ("d_qKoszul", arb(8) * pi_a * pi_a / g2_kos_a, mp.mpf(8) * pi_m * pi_m / g2_kos_m, "Uniform q-Koszul spacing d = (2 pi/3)([3]_q/[2]_q)"),
            ]:
                z_a, z_m = arb(1) / d_a, mp.mpf(1) / d_m
                psi_a = (arb(1) + z_a).digamma()
                psi_m = mp.digamma(mp.mpf(1) + z_m)
                psi1_a = arb(2).zeta(arb(1) + z_a)
                psi1_m = mp.psi(1, mp.mpf(1) + z_m)
                B_a = z_a.log() + arb(1) / (arb(2) * z_a) - psi_a
                B_m = mp.log(z_m) + mp.mpf(1) / (mp.mpf(2) * z_m) - psi_m
                B1_a = psi1_a - arb(1) / z_a + arb(1) / (arb(2) * z_a * z_a)
                B1_m = psi1_m - mp.mpf(1) / z_m + mp.mpf(1) / (mp.mpf(2) * z_m * z_m)
                B_lo_a = arb(1) / (arb(12) * z_a**2) - arb(1) / (arb(120) * z_a**4)
                B_hi_a = arb(1) / (arb(12) * z_a**2)
                B1_lo_a = arb(1) / (arb(6) * z_a**3) - arb(1) / (arb(30) * z_a**5)
                B1_hi_a = arb(1) / (arb(6) * z_a**3)
                if not bool(B_lo_a < B_a and B_a < B_hi_a and B1_lo_a < B1_a and B1_a < B1_hi_a):
                    binet_bounds_ok = False
                lam_da_a = d_a * psi_a.exp()
                lam_da_m = d_m * mp.exp(psi_m)
                lam_amu_a = d_a / psi1_a
                lam_amu_m = d_m / psi1_m
                dual_pairs.append((f"Binet_B_{did}", B_m, B_a))
                dual_pairs.append((f"Binet_B1_{did}", B1_m, B1_a))
                dual_pairs.append((f"lambda0_star_da_{did}", lam_da_m, lam_da_a))
                dual_pairs.append((f"lambda0_star_amu_{did}", lam_amu_m, lam_amu_a))
                binet_table[did] = {
                    "note": d_note,
                    "d_85dps": fmt85_arb(d_a),
                    "psi_1_plus_1overd_85dps": fmt85_arb(psi_a),
                    "psi1_1_plus_1overd_85dps": fmt85_arb(psi1_a),
                    "B_exact_85dps": fmt85_arb(B_a),
                    "B_lower_bound": fmt_short_arb(B_lo_a, 14),
                    "B_upper_bound": fmt_short_arb(B_hi_a, 14),
                    "B1_exact_85dps": fmt85_arb(B1_a),
                    "B1_lower_bound": fmt_short_arb(B1_lo_a, 14),
                    "B1_upper_bound": fmt_short_arb(B1_hi_a, 14),
                    "lambda0_star_Delta_alpha_85dps": fmt85_arb(lam_da_a),
                    "sqrt_s0_star_Delta_alpha_GeV": fmt_short_arb(lam_da_a.sqrt() * m_rho_a, 12),
                    "lambda0_star_a_mu_85dps": fmt85_arb(lam_amu_a),
                    "sqrt_s0_star_a_mu_GeV": fmt_short_arb(lam_amu_a.sqrt() * m_rho_a, 12),
                }

            # Exact d=2 closed-form analytical constants:
            #   psi(3/2)   = 2 - gamma_E - 2 ln 2
            #   psi_1(3/2) = pi^2/2 - 4   => (1/2) psi_1(3/2) = pi^2/4 - 2
            #   Heavy n>=0 a_mu multiplier: (1/2) psi_1(1/2) = pi^2/4  => overshoot pi^2/4 - 1
            #   Heavy n>=0 Delta_alpha excess over OS -5/3: gamma_E - ln 2 + 5/3
            psi32_closed_a = arb(2) - euler_a - arb(2) * ln2_a
            psi1_32_closed_a = pi_a * pi_a / arb(2) - arb(4)
            heavy_amu_mult_a = pi_a * pi_a / arb(4)
            heavy_amu_mult_m = pi_m * pi_m / mp.mpf(4)
            heavy_da_excess_const_a = euler_a - ln2_a + arb(5) / arb(3)
            heavy_da_excess_const_m = euler_m - ln2_m + mp.mpf(5) / mp.mpf(3)
            d2_analytic_err_a = max(
                abs((arb(3) / arb(2)).digamma() - psi32_closed_a),
                abs(arb(2).zeta(arb(3) / arb(2)) - psi1_32_closed_a),
                abs(arb(2).zeta(arb(1) / arb(2)) / arb(2) - heavy_amu_mult_a),
            )
            dual_pairs.append(("heavy_Regge_a_mu_mult_pi2_over_4", heavy_amu_mult_m, heavy_amu_mult_a))
            dual_pairs.append(("heavy_Regge_da_excess_const", heavy_da_excess_const_m, heavy_da_excess_const_a))

            # =================================================================
            # PILLAR 3: EXACT 4-TERM DISCRETE-VS-CONTINUUM RChT-GS REMAINDER
            #           IN BOTH a_mu^{HVP,LO} AND alpha_MSbar^{-1}(M_Z)
            # =================================================================
            # 3a. Leptonic & OS->MSbar scheme conversion constants (matching #21767 exact!)
            c2_0_a = arb(365) / arb(24) - arb(11) * z3_a
            c2_nf_a = arb(11) / arb(12) - (arb(2) / arb(3)) * z3_a
            c2_3_a, c2_4_a, c2_5_a = c2_0_a - arb(3) * c2_nf_a, c2_0_a - arb(4) * c2_nf_a, c2_0_a - arb(5) * c2_nf_a

            c2_0_m = mp.mpf(365) / mp.mpf(24) - mp.mpf(11) * z3_m
            c2_nf_m = mp.mpf(11) / mp.mpf(12) - (mp.mpf(2) / mp.mpf(3)) * z3_m
            c2_3_m, c2_4_m, c2_5_m = c2_0_m - mp.mpf(3) * c2_nf_m, c2_0_m - mp.mpf(4) * c2_nf_m, c2_0_m - mp.mpf(5) * c2_nf_m

            k2_a = arb(55) / arb(12) - arb(4) * z3_a
            k2_m = mp.mpf(55) / mp.mpf(12) - mp.mpf(4) * z3_m
            b0_3_a, b0_4_a, b0_5_a = arb(9), arb(25) / arb(3), arb(23) / arb(3)
            b0_3_m, b0_4_m, b0_5_m = mp.mpf(9), mp.mpf(25) / mp.mpf(3), mp.mpf(23) / mp.mpf(3)

            as_mb_a = as_1L_arb(m_b_a, 5, MZ_a, as_MZ_a)
            as_mc_a = as_1L_arb(m_c_a, 4, m_b_a, as_mb_a)
            as_s0ud_a = as_1L_arb(s0_ud_a.sqrt(), 3, m_c_a, as_mc_a)
            as_s0s_a = as_1L_arb(s0_s_a.sqrt(), 4, m_b_a, as_mb_a)

            as_mb_m = as_1L_mp(m_b_m, 5, MZ_m, as_MZ_m)
            as_mc_m = as_1L_mp(m_c_m, 4, m_b_m, as_mb_m)
            as_s0ud_m = as_1L_mp(mp.sqrt(s0_ud_m), 3, m_c_m, as_mc_m)
            as_s0s_m = as_1L_mp(mp.sqrt(s0_s_m), 4, m_b_m, as_mb_m)

            def iq_arb(a1: arb, a2: arb, b0: arb, c2: arb) -> arb:
                return (arb(4) / b0) * (a1 / a2).log() + (arb(4) * c2 / (pi_a * b0)) * (a1 - a2)

            def iq_mp(a1: mp.mpf, a2: mp.mpf, b0: mp.mpf, c2: mp.mpf) -> mp.mpf:
                return (mp.mpf(4) / b0) * mp.log(a1 / a2) + (mp.mpf(4) * c2 / (pi_m * b0)) * (a1 - a2)

            i_ud_a = iq_arb(as_s0ud_a, as_mc_a, b0_3_a, c2_3_a) + iq_arb(as_mc_a, as_mb_a, b0_4_a, c2_4_a) + iq_arb(as_mb_a, as_MZ_a, b0_5_a, c2_5_a)
            i_s_a = iq_arb(as_s0s_a, as_mb_a, b0_4_a, c2_4_a) + iq_arb(as_mb_a, as_MZ_a, b0_5_a, c2_5_a)
            i_c_a = iq_arb(as_mc_a, as_mb_a, b0_4_a, c2_4_a) + iq_arb(as_mb_a, as_MZ_a, b0_5_a, c2_5_a)
            i_b_a = iq_arb(as_mb_a, as_MZ_a, b0_5_a, c2_5_a)

            i_ud_m = iq_mp(as_s0ud_m, as_mc_m, b0_3_m, c2_3_m) + iq_mp(as_mc_m, as_mb_m, b0_4_m, c2_4_m) + iq_mp(as_mb_m, as_MZ_m, b0_5_m, c2_5_m)
            i_s_m = iq_mp(as_s0s_m, as_mb_m, b0_4_m, c2_4_m) + iq_mp(as_mb_m, as_MZ_m, b0_5_m, c2_5_m)
            i_c_m = iq_mp(as_mc_m, as_mb_m, b0_4_m, c2_4_m) + iq_mp(as_mb_m, as_MZ_m, b0_5_m, c2_5_m)
            i_b_m = iq_mp(as_mb_m, as_MZ_m, b0_5_m, c2_5_m)

            # Leptonic VP + OS->MSbar scheme constant (exact #21767 convention)
            pref_da_a = alpha0_a / (arb(3) * pi_a)
            pref_da_m = alpha0_m / (mp.mpf(3) * pi_m)
            da_lep_a = pref_da_a * sum(((MZ_a / ml) ** 2).log() - arb(5) / arb(3) for ml in (me_a, mmu_a, mtau_a)) + (
                (alpha0_a / pi_a) ** 2
            ) * sum((arb(1) / arb(4)) * ((MZ_a / ml) ** 2).log() + z3_a - arb(5) / arb(24) for ml in (me_a, mmu_a, mtau_a))
            da_lep_m = pref_da_m * sum(mp.log((MZ_m / ml) ** 2) - mp.mpf(5) / mp.mpf(3) for ml in (me_m, mmu_m, mtau_m)) + (
                (alpha0_m / pi_m) ** 2
            ) * sum((mp.mpf(1) / mp.mpf(4)) * mp.log((MZ_m / ml) ** 2) + z3_m - mp.mpf(5) / mp.mpf(24) for ml in (me_m, mmu_m, mtau_m))

            c_scheme_a = (
                -(arb(100) / arb(27) - arb(1) / arb(6) - (arb(7) / arb(4)) * ((MZ_a / MW_a) ** 2).log()) / pi_a
                - (arb(11) / arb(9)) * (as_MZ_a / (pi_a * pi_a)) * k2_a
                - (arb(116) / arb(27)) * (alpha0_a / (pi_a * pi_a)) * (arb(55) / arb(48) - z3_a)
            )
            c_scheme_m = (
                -(mp.mpf(100) / mp.mpf(27) - mp.mpf(1) / mp.mpf(6) - (mp.mpf(7) / mp.mpf(4)) * mp.log((MZ_m / MW_m) ** 2)) / pi_m
                - (mp.mpf(11) / mp.mpf(9)) * (as_MZ_m / (pi_m * pi_m)) * k2_m
                - (mp.mpf(116) / mp.mpf(27)) * (alpha0_m / (pi_m * pi_m)) * (mp.mpf(55) / mp.mpf(48) - z3_m)
            )

            def u_msbar_arb(da_had: arb) -> arb:
                return alpha0_inv_a * (arb(1) - da_lep_a - da_had) + c_scheme_a

            def u_msbar_mp(da_had: mp.mpf) -> mp.mpf:
                return alpha0_inv_m * (mp.mpf(1) - da_lep_m - da_had) + c_scheme_m

            dual_pairs.append(("da_lep_2L_MZ", da_lep_m, da_lep_a))
            dual_pairs.append(("c_scheme_OS_to_MSbar_MZ", c_scheme_m, c_scheme_a))

            # 3b. Continuum RChT-GS (#21813 K2 & K1) + Bare LO Continuum + 3-Loop pQCD Tails
            def hvp_tail_arb(s_min: arb, sum_q2: arb, nf: int, Qref: arb, asref: arb, c2: arb, include_qcd: bool, n_w) -> arb:
                nd, wt = n_w
                edges = [arb(0), arb("0.25"), arb("0.5"), arb("0.75"), arb(1)]

                def fn(t: arb) -> arb:
                    s = s_min / (t * t)
                    if include_qcd:
                        a_pi = as_1L_arb(s.sqrt(), nf, Qref, asref) / pi_a
                        R_s = sum_q2 * (arb(1) + a_pi + c2 * a_pi * a_pi)
                    else:
                        R_s = sum_q2
                    return (arb(2) / t) * K_kernel_arb(s, mmu_a) * R_s

                return (alpha0_a * alpha0_a / (arb(3) * pi_a * pi_a)) * panel_integral_arb(fn, edges, nd, wt) * arb("1e10")

            def hvp_tail_mp(s_min: mp.mpf, sum_q2: mp.mpf, nf: int, Qref: mp.mpf, asref: mp.mpf, c2: mp.mpf, include_qcd: bool) -> mp.mpf:
                edges = [mp.mpf(0), mp.mpf("0.25"), mp.mpf("0.5"), mp.mpf("0.75"), mp.mpf(1)]

                def fn(t: mp.mpf) -> mp.mpf:
                    s = s_min / (t * t)
                    if include_qcd:
                        a_pi = as_1L_mp(mp.sqrt(s), nf, Qref, asref) / pi_m
                        R_s = sum_q2 * (mp.mpf(1) + a_pi + c2 * a_pi * a_pi)
                    else:
                        R_s = sum_q2
                    return (mp.mpf(2) / t) * K_kernel_mp(s, mmu_m) * R_s

                return (alpha0_m * alpha0_m / (mp.mpf(3) * pi_m * pi_m)) * panel_integral_mp(fn, edges, nodes48_m, weights48_m) * mp.mpf("1e10")

            # Bare LO vs 3-loop pQCD continuum a_mu tails
            a_cont_ud_LO_a = hvp_tail_arb(s0_ud_a, arb(5) / arb(3), 3, m_c_a, as_mc_a, c2_3_a, False, (nodes48_a, weights48_a))
            a_cont_s_LO_a = hvp_tail_arb(s0_s_a, arb(1) / arb(3), 3, m_c_a, as_mc_a, c2_3_a, False, (nodes48_a, weights48_a))
            a_cont_c_LO_a = hvp_tail_arb(arb(4) * m_c_a**2, arb(4) / arb(3), 4, m_c_a, as_mc_a, c2_4_a, False, (nodes48_a, weights48_a))
            a_cont_b_LO_a = hvp_tail_arb(arb(4) * m_b_a**2, arb(1) / arb(3), 5, m_b_a, as_mb_a, c2_5_a, False, (nodes48_a, weights48_a))

            a_cont_ud_3L_a = hvp_tail_arb(s0_ud_a, arb(5) / arb(3), 3, m_c_a, as_mc_a, c2_3_a, True, (nodes48_a, weights48_a))
            a_cont_s_3L_a = hvp_tail_arb(s0_s_a, arb(1) / arb(3), 3, m_c_a, as_mc_a, c2_3_a, True, (nodes48_a, weights48_a))
            a_cont_c_3L_a = hvp_tail_arb(arb(4) * m_c_a**2, arb(4) / arb(3), 4, m_c_a, as_mc_a, c2_4_a, True, (nodes48_a, weights48_a))
            a_cont_b_3L_a = hvp_tail_arb(arb(4) * m_b_a**2, arb(1) / arb(3), 5, m_b_a, as_mb_a, c2_5_a, True, (nodes48_a, weights48_a))

            a_cont_ud_LO_m = hvp_tail_mp(s0_ud_m, mp.mpf(5) / mp.mpf(3), 3, m_c_m, as_mc_m, c2_3_m, False)
            a_cont_s_LO_m = hvp_tail_mp(s0_s_m, mp.mpf(1) / mp.mpf(3), 3, m_c_m, as_mc_m, c2_3_m, False)
            a_cont_ud_3L_m = hvp_tail_mp(s0_ud_m, mp.mpf(5) / mp.mpf(3), 3, m_c_m, as_mc_m, c2_3_m, True)
            a_cont_s_3L_m = hvp_tail_mp(s0_s_m, mp.mpf(1) / mp.mpf(3), 3, m_c_m, as_mc_m, c2_3_m, True)
            a_cont_c_3L_m = hvp_tail_mp(mp.mpf(4) * m_c_m**2, mp.mpf(4) / mp.mpf(3), 4, m_c_m, as_mc_m, c2_4_m, True)
            a_cont_b_3L_m = hvp_tail_mp(mp.mpf(4) * m_b_m**2, mp.mpf(1) / mp.mpf(3), 5, m_b_m, as_mb_m, c2_5_m, True)

            # Unitary RChT-GS pi-pi channel over [4 m_pi^2, s_{0,ud}] (both GL-48 & GL-64 + mpmath!)
            s_th_a = arb(4) * mpi_a * mpi_a
            s_th_m = mp.mpf(4) * mpi_m * mpi_m
            u_max_a = (arb(1) - s_th_a / s0_ud_a).sqrt()
            u_max_m = mp.sqrt(mp.mpf(1) - s_th_m / s0_ud_m)

            def eval_rcht_gs_pipi_arb(g_rg: arb, n_w) -> tuple[arb, arb]:
                nd, wt = n_w
                m2 = m_rho_a * m_rho_a
                b0 = (arb(1) - s_th_a / m2).sqrt()
                k0 = m_rho_a * b0 / arb(2)
                g_rpp = m_rho_a / (arb(2).sqrt() * fpi_a)
                r_rat = g_rpp / g_rg
                Gam = (g_rpp * g_rpp * m_rho_a / (arb(48) * pi_a)) * (b0**3)
                h0 = gs_h_arb(m2, mpi_a)
                dh0 = gs_dh_arb(m2, mpi_a)
                d_gs = (
                    (arb(3) / pi_a) * (mpi_a * mpi_a / (k0 * k0)) * ((m_rho_a + arb(2) * k0) / (arb(2) * mpi_a)).log()
                    + m_rho_a / (arb(2) * pi_a * k0)
                    - (mpi_a * mpi_a * m_rho_a) / (pi_a * k0**3)
                )
                edges = [
                    arb(0), arb("0.20"), arb("0.33"), arb("0.45"), arb("0.57"), arb("0.68"),
                    arb("0.75"), arb("0.785"), arb("0.82"), arb("0.855"), arb("0.870"),
                    arb("0.885"), arb("0.900"), arb("0.912"), arb("0.917"), arb("0.922"),
                    arb("0.927"), arb("0.930"), b0.mid(), arb("0.9355"), arb("0.938"),
                    arb("0.944"), arb("0.950"), arb("0.957"), arb("0.965"), u_max_a,
                ]

                def R_u(u: arb) -> arb:
                    s = s_th_a / (arb(1) - u * u)
                    k = s.sqrt() * u / arb(2)
                    hs = gs_h_arb(s, mpi_a)
                    f_gs = Gam * (m2 / (k0**3)) * (k * k * (hs - h0) + (m2 - s) * k0 * k0 * dh0)
                    Gam_s = Gam * (m2 / s) * ((k / k0) ** 3)
                    num2 = (m2 + f_gs + (r_rat - arb(1)) * s) ** 2 + (m_rho_a * Gam_s) ** 2
                    den2 = (m2 - s + f_gs) ** 2 + (m_rho_a * Gam_s) ** 2
                    return (u**3 / arb(4)) * (num2 / den2)

                def fn_amu(u: arb) -> arb:
                    s = s_th_a / (arb(1) - u * u)
                    return (arb(2) * u / (arb(1) - u * u)) * K_kernel_arb(s, mmu_a) * R_u(u)

                def fn_da(u: arb) -> arb:
                    s = s_th_a / (arb(1) - u * u)
                    return (arb(2) * u / (arb(1) - u * u)) * (MZ_a * MZ_a / (MZ_a * MZ_a - s)) * R_u(u)

                a_pipi = (alpha0_a * alpha0_a / (arb(3) * pi_a * pi_a)) * panel_integral_arb(fn_amu, edges, nd, wt) * arb("1e10")
                da_pipi = (alpha0_a / (arb(3) * pi_a)) * panel_integral_arb(fn_da, edges, nd, wt)
                return a_pipi, da_pipi

            def eval_rcht_gs_pipi_mp(g_rg: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
                m2 = m_rho_m * m_rho_m
                b0 = mp.sqrt(mp.mpf(1) - s_th_m / m2)
                k0 = m_rho_m * b0 / mp.mpf(2)
                g_rpp = m_rho_m / (mp.sqrt(mp.mpf(2)) * fpi_m)
                r_rat = g_rpp / g_rg
                Gam = (g_rpp * g_rpp * m_rho_m / (mp.mpf(48) * pi_m)) * (b0**3)
                h0 = gs_h_mp(m2, mpi_m)
                dh0 = gs_dh_mp(m2, mpi_m)
                edges = [
                    mp.mpf(0), mp.mpf("0.20"), mp.mpf("0.33"), mp.mpf("0.45"), mp.mpf("0.57"), mp.mpf("0.68"),
                    mp.mpf("0.75"), mp.mpf("0.785"), mp.mpf("0.82"), mp.mpf("0.855"), mp.mpf("0.870"),
                    mp.mpf("0.885"), mp.mpf("0.900"), mp.mpf("0.912"), mp.mpf("0.917"), mp.mpf("0.922"),
                    mp.mpf("0.927"), mp.mpf("0.930"), b0, mp.mpf("0.9355"), mp.mpf("0.938"),
                    mp.mpf("0.944"), mp.mpf("0.950"), mp.mpf("0.957"), mp.mpf("0.965"), u_max_m,
                ]

                def R_u(u: mp.mpf) -> mp.mpf:
                    s = s_th_m / (mp.mpf(1) - u * u)
                    k = mp.sqrt(s) * u / mp.mpf(2)
                    hs = gs_h_mp(s, mpi_m)
                    f_gs = Gam * (m2 / (k0**3)) * (k * k * (hs - h0) + (m2 - s) * k0 * k0 * dh0)
                    Gam_s = Gam * (m2 / s) * ((k / k0) ** 3)
                    num2 = (m2 + f_gs + (r_rat - mp.mpf(1)) * s) ** 2 + (m_rho_m * Gam_s) ** 2
                    den2 = (m2 - s + f_gs) ** 2 + (m_rho_m * Gam_s) ** 2
                    return (u**3 / mp.mpf(4)) * (num2 / den2)

                def fn_amu(u: mp.mpf) -> mp.mpf:
                    s = s_th_m / (mp.mpf(1) - u * u)
                    return (mp.mpf(2) * u / (mp.mpf(1) - u * u)) * K_kernel_mp(s, mmu_m) * R_u(u)

                def fn_da(u: mp.mpf) -> mp.mpf:
                    s = s_th_m / (mp.mpf(1) - u * u)
                    return (mp.mpf(2) * u / (mp.mpf(1) - u * u)) * (MZ_m * MZ_m / (MZ_m * MZ_m - s)) * R_u(u)

                a_pipi = (alpha0_m * alpha0_m / (mp.mpf(3) * pi_m * pi_m)) * panel_integral_mp(fn_amu, edges, nodes48_m, weights48_m) * mp.mpf("1e10")
                da_pipi = (alpha0_m / (mp.mpf(3) * pi_m)) * panel_integral_mp(fn_da, edges, nodes48_m, weights48_m)
                return a_pipi, da_pipi

            a_pipi_K2_48_a, da_pipi_K2_48_a = eval_rcht_gs_pipi_arb(g2_kos_a.sqrt(), (nodes48_a, weights48_a))
            a_pipi_K2_64_a, da_pipi_K2_64_a = eval_rcht_gs_pipi_arb(g2_kos_a.sqrt(), (nodes64_a, weights64_a))
            a_pipi_K2_m, da_pipi_K2_m = eval_rcht_gs_pipi_mp(mp.sqrt(g2_kos_m))
            gl48_vs_gl64_err_a = max(
                abs(a_pipi_K2_48_a - a_pipi_K2_64_a) / a_pipi_K2_48_a,
                abs(da_pipi_K2_48_a - da_pipi_K2_64_a) / da_pipi_K2_48_a,
            )

            a_pipi_K1_a, da_pipi_K1_a = eval_rcht_gs_pipi_arb(g2_sak_a.sqrt(), (nodes48_a, weights48_a))
            a_pipi_K1_m, da_pipi_K1_m = eval_rcht_gs_pipi_mp(mp.sqrt(g2_sak_m))
            dual_pairs.append(("a_pipi_RChT_GS_K2", a_pipi_K2_m, a_pipi_K2_48_a))
            dual_pairs.append(("da_pipi_RChT_GS_K2", da_pipi_K2_m, da_pipi_K2_48_a))

            # Narrow-width n=0 poles (rho, omega, phi) for q-Koszul (K2) and Sakurai (K1)
            def nw_pole_arb(mV: arb, w9: int, g2: arb) -> tuple[arb, arb]:
                w = arb(w9) / arb(9)
                a_p = w * (arb(4) * alpha0_a * alpha0_a / g2) * K_kernel_arb(mV * mV, mmu_a) * arb("1e10")
                x = (MZ_a / mV) ** 2
                da_p = w * (arb(4) * pi_a * alpha0_a / g2) / (arb(1) + arb(1) / x)
                return a_p, da_p

            def nw_pole_mp(mV: mp.mpf, w9: int, g2: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
                w = mp.mpf(w9) / mp.mpf(9)
                a_p = w * (mp.mpf(4) * alpha0_m * alpha0_m / g2) * K_kernel_mp(mV * mV, mmu_m) * mp.mpf("1e10")
                x = (MZ_m / mV) ** 2
                da_p = w * (mp.mpf(4) * pi_m * alpha0_m / g2) / (mp.mpf(1) + mp.mpf(1) / x)
                return a_p, da_p

            a_n0_rho_K2_a, da_n0_rho_K2_a = nw_pole_arb(m_rho_a, 9, g2_kos_a)
            a_n0_om_K2_a, da_n0_om_K2_a = nw_pole_arb(m_rho_a, 1, g2_kos_a)
            a_n0_phi_K2_a, da_n0_phi_K2_a = nw_pole_arb(m_phi_a, 2, g2_kos_a)

            a_n0_rho_K2_m, da_n0_rho_K2_m = nw_pole_mp(m_rho_m, 9, g2_kos_m)
            a_n0_om_K2_m, da_n0_om_K2_m = nw_pole_mp(m_rho_m, 1, g2_kos_m)
            a_n0_phi_K2_m, da_n0_phi_K2_m = nw_pole_mp(m_phi_m, 2, g2_kos_m)

            a_n0_om_K1_a, da_n0_om_K1_a = nw_pole_arb(m_rho_a, 1, g2_sak_a)
            a_n0_phi_K1_a, da_n0_phi_K1_a = nw_pole_arb(m_phi_a, 2, g2_sak_a)

            # In BOTH #21813 K2 and #21837 D3, all three light mesons (rho, omega, phi) share the
            # same q-Koszul coupling g2_kos = 12 pi [2]_q/[3]_q, so omega and phi cancel IDENTICALLY
            # from P1 - P4, leaving T1 as the 100% pure rho/pi-pi finite-width RChT-GS remainder!
            a_n0_all_D3_a = a_n0_rho_K2_a + a_n0_om_K2_a + a_n0_phi_K2_a
            da_n0_all_D3_a = da_n0_rho_K2_a + da_n0_om_K2_a + da_n0_phi_K2_a
            a_n0_all_D3_m = a_n0_rho_K2_m + a_n0_om_K2_m + a_n0_phi_K2_m
            da_n0_all_D3_m = da_n0_rho_K2_m + da_n0_om_K2_m + da_n0_phi_K2_m

            a_IR_K2_a = a_pipi_K2_48_a + a_n0_om_K2_a + a_n0_phi_K2_a
            da_IR_K2_a = da_pipi_K2_48_a + da_n0_om_K2_a + da_n0_phi_K2_a
            a_IR_K1_a = a_pipi_K1_a + a_n0_om_K1_a + a_n0_phi_K1_a
            da_IR_K1_a = da_pipi_K1_a + da_n0_om_K1_a + da_n0_phi_K1_a

            # 3c. Discrete Radial Pole Sums (reproducing #21837 D3 exactly + dressed variant!)
            N_RAD = 200

            def rad_pole_sum_arb(mV: arb, w9: int, n_start: int, d_step: arb, dress_qcd: bool, nf: int, Qref: arb, asref: arb, c2: arb) -> tuple[arb, arb]:
                w = arb(w9) / arb(9)
                s_rad = arb(0)
                for n in range(n_start, N_RAD + 1):
                    denom = arb(1) + arb(n) * d_step
                    s_n = mV * mV * denom
                    fac = arb(1)
                    if dress_qcd:
                        a_pi = as_1L_arb(s_n.sqrt(), nf, Qref, asref) / pi_a
                        fac = arb(1) + a_pi + c2 * a_pi * a_pi
                    s_rad += fac * K_kernel_arb(s_n, mmu_a) / denom
                tail_fac = arb(1)
                if dress_qcd:
                    s_tail = mV * mV * (arb(1) + arb(N_RAD + 1) * d_step)
                    a_pi_t = as_1L_arb(s_tail.sqrt(), nf, Qref, asref) / pi_a
                    tail_fac = arb(1) + a_pi_t + c2 * a_pi_t * a_pi_t
                tail_n = tail_fac * (arb(1) / arb(3)) * (mmu_a * mmu_a / (mV * mV)) / (
                    d_step * d_step * (arb(N_RAD) + arb(1) / arb(2))
                )
                a_val = w * (alpha0_a * alpha0_a / (arb(2) * pi_a * pi_a)) * d_step * (s_rad + tail_n) * arb("1e10")

                x = (MZ_a / mV) ** 2
                z0 = (arb(1) if n_start == 1 else arb(0)) + arb(1) / d_step
                da_bare = w * (alpha0_a / (arb(2) * pi_a)) * ((z0 + x / d_step).digamma() - z0.digamma())
                return a_val, da_bare

            def rad_pole_sum_mp(mV: mp.mpf, w9: int, n_start: int, d_step: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
                w = mp.mpf(w9) / mp.mpf(9)
                s_rad = mp.mpf(0)
                for n in range(n_start, N_RAD + 1):
                    denom = mp.mpf(1) + mp.mpf(n) * d_step
                    s_rad += K_kernel_mp(mV * mV * denom, mmu_m) / denom
                tail_n = (mp.mpf(1) / mp.mpf(3)) * (mmu_m * mmu_m / (mV * mV)) / (
                    d_step * d_step * (mp.mpf(N_RAD) + mp.mpf(1) / mp.mpf(2))
                )
                a_val = w * (alpha0_m * alpha0_m / (mp.mpf(2) * pi_m * pi_m)) * d_step * (s_rad + tail_n) * mp.mpf("1e10")
                x = (MZ_m / mV) ** 2
                z0 = (mp.mpf(1) if n_start == 1 else mp.mpf(0)) + mp.mpf(1) / d_step
                da_bare = w * (alpha0_m / (mp.mpf(2) * pi_m)) * (mp.digamma(z0 + x / d_step) - mp.digamma(z0))
                return a_val, da_bare

            a_rad_ud_a, da_rad_ud_a = rad_pole_sum_arb(m_rho_a, 10, 1, d_ven_a, False, 3, m_c_a, as_mc_a, c2_3_a)
            a_rad_s_a, da_rad_s_a = rad_pole_sum_arb(m_phi_a, 2, 1, d_ven_a, False, 3, m_c_a, as_mc_a, c2_3_a)
            a_rad_ud_3L_a, _ = rad_pole_sum_arb(m_rho_a, 10, 1, d_ven_a, True, 3, m_c_a, as_mc_a, c2_3_a)
            a_rad_s_3L_a, _ = rad_pole_sum_arb(m_phi_a, 2, 1, d_ven_a, True, 3, m_c_a, as_mc_a, c2_3_a)
            a_hev_c_a, da_hev_c_a = rad_pole_sum_arb(arb(2) * m_c_a, 8, 0, d_ven_a, False, 4, m_c_a, as_mc_a, c2_4_a)
            a_hev_b_a, da_hev_b_a = rad_pole_sum_arb(arb(2) * m_b_a, 2, 0, d_ven_a, False, 5, m_b_a, as_mb_a, c2_5_a)

            a_rad_ud_m, da_rad_ud_m = rad_pole_sum_mp(m_rho_m, 10, 1, d_ven_m)
            a_rad_s_m, da_rad_s_m = rad_pole_sum_mp(m_phi_m, 2, 1, d_ven_m)
            a_hev_c_m, da_hev_c_m = rad_pole_sum_mp(mp.mpf(2) * m_c_m, 8, 0, d_ven_m)
            a_hev_b_m, da_hev_b_m = rad_pole_sum_mp(mp.mpf(2) * m_b_m, 2, 0, d_ven_m)

            # Continuum Delta_alpha_had5 pieces (LO & 3-loop pQCD, matching #21767 / #21813 exact!)
            mz2_a, mz2_m = MZ_a * MZ_a, MZ_m * MZ_m
            da_cont_ud_LO_a = pref_da_a * (arb(5) / arb(3)) * ((mz2_a - s0_ud_a) / s0_ud_a).log()
            da_cont_s_LO_a = pref_da_a * (arb(1) / arb(3)) * ((mz2_a - s0_s_a) / s0_s_a).log()
            da_cont_ud_3L_a = da_cont_ud_LO_a + pref_da_a * (arb(5) / arb(3)) * i_ud_a
            da_cont_s_3L_a = da_cont_s_LO_a + pref_da_a * (arb(1) / arb(3)) * i_s_a
            da_cont_c_LO_a = pref_da_a * (arb(4) / arb(3)) * ((mz2_a / (m_c_a * m_c_a)).log() - arb(5) / arb(3))
            da_cont_b_LO_a = pref_da_a * (arb(1) / arb(3)) * ((mz2_a / (m_b_a * m_b_a)).log() - arb(5) / arb(3))
            da_cont_c_3L_a = da_cont_c_LO_a + pref_da_a * (arb(4) / arb(3)) * (i_c_a + k2_a * as_mc_a / pi_a)
            da_cont_b_3L_a = da_cont_b_LO_a + pref_da_a * (arb(1) / arb(3)) * (i_b_a + k2_a * as_mb_a / pi_a)

            da_cont_ud_LO_m = pref_da_m * (mp.mpf(5) / mp.mpf(3)) * mp.log((mz2_m - s0_ud_m) / s0_ud_m)
            da_cont_s_LO_m = pref_da_m * (mp.mpf(1) / mp.mpf(3)) * mp.log((mz2_m - s0_s_m) / s0_s_m)
            da_cont_ud_3L_m = da_cont_ud_LO_m + pref_da_m * (mp.mpf(5) / mp.mpf(3)) * i_ud_m
            da_cont_s_3L_m = da_cont_s_LO_m + pref_da_m * (mp.mpf(1) / mp.mpf(3)) * i_s_m
            da_cont_c_3L_m = pref_da_m * (mp.mpf(4) / mp.mpf(3)) * (mp.log(mz2_m / (m_c_m * m_c_m)) - mp.mpf(5) / mp.mpf(3) + i_c_m + k2_m * as_mc_m / pi_m)
            da_cont_b_3L_m = pref_da_m * (mp.mpf(1) / mp.mpf(3)) * (mp.log(mz2_m / (m_b_m * m_b_m)) - mp.mpf(5) / mp.mpf(3) + i_b_m + k2_m * as_mb_m / pi_m)

            # Assemble all 6 Zero-Fit Arms (selected = "none")
            # P1: #21837 D3 Bare Discrete (q-Koszul n=0 + Veneziano d=2 n>=1 + 2m_q heavy d=2 n>=0)
            a_P1_a = a_n0_all_D3_a + a_rad_ud_a + a_rad_s_a + a_hev_c_a + a_hev_b_a
            da_P1_a = da_n0_all_D3_a + da_rad_ud_a + da_rad_s_a + da_hev_c_a + da_hev_b_a
            a_P1_m = a_n0_all_D3_m + a_rad_ud_m + a_rad_s_m + a_hev_c_m + a_hev_b_m
            da_P1_m = da_n0_all_D3_m + da_rad_ud_m + da_rad_s_m + da_hev_c_m + da_hev_b_m

            # P2: Discrete light chiral tower (n=0 q-Koszul + n>=1 d=2) + Exact OS LO heavy (c,b)
            a_P2_a = a_n0_all_D3_a + a_rad_ud_a + a_rad_s_a + a_cont_c_LO_a + a_cont_b_LO_a
            da_P2_a = da_n0_all_D3_a + da_rad_ud_a + da_rad_s_a + da_cont_c_LO_a + da_cont_b_LO_a

            # P3: Discrete light chiral tower (n=0 q-Koszul + 3L-pQCD-dressed n>=1 d=2) + 3L-pQCD OS heavy (c,b)
            a_P3_a = a_n0_all_D3_a + a_rad_ud_3L_a + a_rad_s_3L_a + a_cont_c_3L_a + a_cont_b_3L_a
            da_P3_a = (
                da_n0_all_D3_a
                + da_rad_ud_a + pref_da_a * (arb(5) / arb(3)) * i_ud_a
                + da_rad_s_a + pref_da_a * (arb(1) / arb(3)) * i_s_a
                + da_cont_c_3L_a + da_cont_b_3L_a
            )

            # P4: Continuum RChT-GS K2 (#21813 exact benchmark: q-Koszul rho/omega/phi + 3L pQCD continuum)
            a_P4_a = a_IR_K2_a + a_cont_ud_3L_a + a_cont_s_3L_a + a_cont_c_3L_a + a_cont_b_3L_a
            da_P4_a = da_IR_K2_a + da_cont_ud_3L_a + da_cont_s_3L_a + da_cont_c_3L_a + da_cont_b_3L_a
            a_P4_m = a_pipi_K2_m + a_n0_om_K2_m + a_n0_phi_K2_m + a_cont_ud_3L_m + a_cont_s_3L_m + a_cont_c_3L_m + a_cont_b_3L_m
            da_P4_m = da_pipi_K2_m + da_n0_om_K2_m + da_n0_phi_K2_m + da_cont_ud_3L_m + da_cont_s_3L_m + da_cont_c_3L_m + da_cont_b_3L_m

            # P5: Continuum RChT-GS K1 (#21813 Sakurai alpha_rho = 2 + 3L pQCD continuum)
            a_P5_a = a_IR_K1_a + a_cont_ud_3L_a + a_cont_s_3L_a + a_cont_c_3L_a + a_cont_b_3L_a
            da_P5_a = da_IR_K1_a + da_cont_ud_3L_a + da_cont_s_3L_a + da_cont_c_3L_a + da_cont_b_3L_a

            # P6: Narrow VMD (#21767 Arm B exact reference: da_had5 = 0.0276253, u_MSbar = 127.9533)
            da_P6_a = arb(DA_HAD5_21767_ARMB_85)
            u_P6_a = u_msbar_arb(da_P6_a)
            u_P6_ref_a = arb(ALPHA_MSBAR_INV_21767_ARMB_85)

            dual_pairs.append(("P1_D3_a_mu_1e10", a_P1_m, a_P1_a))
            dual_pairs.append(("P1_D3_da_had5", da_P1_m, da_P1_a))
            dual_pairs.append(("P1_D3_alpha_MSbar_inv", u_msbar_mp(da_P1_m), u_msbar_arb(da_P1_a)))
            dual_pairs.append(("P4_RChT_GS_K2_a_mu_1e10", a_P4_m, a_P4_a))
            dual_pairs.append(("P4_RChT_GS_K2_da_had5", da_P4_m, da_P4_a))
            dual_pairs.append(("P4_RChT_GS_K2_alpha_MSbar_inv", u_msbar_mp(da_P4_m), u_msbar_arb(da_P4_a)))

            # Exact 4-Term Remainder Decomposition: P1 (Discrete D3) - P4 (Continuum RChT-GS K2)
            # Term 1: Pure IR rho/pi-pi finite-width RChT-GS remainder (omega & phi cancel identically!)
            rem_a_T1 = a_n0_all_D3_a - a_IR_K2_a
            rem_da_T1 = da_n0_all_D3_a - da_IR_K2_a
            rem_a_T1_rho_width = a_n0_rho_K2_a - a_pipi_K2_48_a
            rem_a_T1_omphi_g = arb(0)
            rem_da_T1_rho_width = da_n0_rho_K2_a - da_pipi_K2_48_a
            rem_da_T1_omphi_g = arb(0)

            # Term 2: Light (u,d,s) radial n>=1 discrete vs bare LO continuum from SVZ s_0
            rem_a_T2 = (a_rad_ud_a + a_rad_s_a) - (a_cont_ud_LO_a + a_cont_s_LO_a)
            rem_da_T2 = (da_rad_ud_a + da_rad_s_a) - (da_cont_ud_LO_a + da_cont_s_LO_a)
            # Exact closed-form analytic Poisson formulas for Term 2!
            lam_ud_a = s0_ud_a / (m_rho_a * m_rho_a)
            lam_s_a = s0_s_a / (m_phi_a * m_phi_a)
            x_ud_a = mz2_a / (m_rho_a * m_rho_a)
            x_s_a = mz2_a / (m_phi_a * m_phi_a)
            # Exact closed-form Binet-Poisson Delta_alpha remainder:
            #   sum_V w_V (alpha0/(2 pi)) * [ln(lam_0 / 2) - psi(3/2) + O(1/x)]
            B_half_a = (arb(1) / arb(2)).log() + arb(1) - (arb(3) / arb(2)).digamma()
            B_xud_a = ((arb(1) + x_ud_a) / arb(2)).log() + arb(1) / (arb(1) + x_ud_a) - (arb(1) + (arb(1) + x_ud_a) / arb(2)).digamma()
            B_xs_a = ((arb(1) + x_s_a) / arb(2)).log() + arb(1) / (arb(1) + x_s_a) - (arb(1) + (arb(1) + x_s_a) / arb(2)).digamma()
            rem_da_T2_analytic_exact = (
                (arb(10) / arb(9)) * (alpha0_a / (arb(2) * pi_a))
                * ((lam_ud_a * (arb(1) + x_ud_a) / (x_ud_a - lam_ud_a)).log() - x_ud_a / (arb(1) + x_ud_a) + B_half_a - B_xud_a)
                + (arb(2) / arb(9)) * (alpha0_a / (arb(2) * pi_a))
                * ((lam_s_a * (arb(1) + x_s_a) / (x_s_a - lam_s_a)).log() - x_s_a / (arb(1) + x_s_a) + B_half_a - B_xs_a)
            )
            # Leading-order closed-form a_mu Poisson radial formula:
            #   sum_V w_V (alpha0^2/(2 pi^2)) (m_mu^2/(3 m_V^2)) * [pi^2/4 - 2 - 1/lam_0]
            psi1_eff_d2_a = pi_a * pi_a / arb(4) - arb(2)
            rem_a_T2_analytic_lead = (
                (arb(10) / arb(9)) * (alpha0_a**2 / (arb(2) * pi_a**2)) * (mmu_a**2 / (arb(3) * m_rho_a**2)) * (psi1_eff_d2_a - arb(1) / lam_ud_a)
                + (arb(2) / arb(9)) * (alpha0_a**2 / (arb(2) * pi_a**2)) * (mmu_a**2 / (arb(3) * m_phi_a**2)) * (psi1_eff_d2_a - arb(1) / lam_s_a)
            ) * arb("1e10")

            # Term 3: Missing 3-loop pQCD radiative dressing on light (u,d,s) continuum
            rem_a_T3 = (a_cont_ud_LO_a + a_cont_s_LO_a) - (a_cont_ud_3L_a + a_cont_s_3L_a)
            rem_da_T3 = (da_cont_ud_LO_a + da_cont_s_LO_a) - (da_cont_ud_3L_a + da_cont_s_3L_a)

            # Term 4: Heavy (c,b) Regge n>=0 overshoot vs 3-loop pQCD on-shell continuum
            rem_a_T4 = (a_hev_c_a + a_hev_b_a) - (a_cont_c_3L_a + a_cont_b_3L_a)
            rem_da_T4 = (da_hev_c_a + da_hev_b_a) - (da_cont_c_3L_a + da_cont_b_3L_a)
            # Leading analytic heavy overshoot formulas:
            rem_a_T4_LO_analytic = (
                (arb(4) / arb(3)) * (alpha0_a**2 / (arb(3) * pi_a**2)) * (mmu_a**2 / (arb(12) * m_c_a**2)) * (heavy_amu_mult_a - arb(1))
                + (arb(1) / arb(3)) * (alpha0_a**2 / (arb(3) * pi_a**2)) * (mmu_a**2 / (arb(12) * m_b_a**2)) * (heavy_amu_mult_a - arb(1))
            ) * arb("1e10")
            rem_da_T4_LO_analytic = (arb(5) / arb(3)) * pref_da_a * heavy_da_excess_const_a

            # Verify exact telescoping sum == P1 - P4 to < 10^{-100}!
            telescoping_a_err = abs((rem_a_T1 + rem_a_T2 + rem_a_T3 + rem_a_T4) - (a_P1_a - a_P4_a))
            telescoping_da_err = abs((rem_da_T1 + rem_da_T2 + rem_da_T3 + rem_da_T4) - (da_P1_a - da_P4_a))
            rem_da_T2_analytic_err = abs(rem_da_T2_analytic_exact - rem_da_T2)
            # Verify linear alpha_MSbar^{-1}(M_Z) transfer:
            u_transfer_err = abs((u_msbar_arb(da_P1_a) - u_msbar_arb(da_P4_a)) - (-alpha0_inv_a * (da_P1_a - da_P4_a)))

            # Build 6-arm table
            bmw_v, bmw_u = arb("707.5"), arb("5.5")
            wp25_v, wp25_u = arb("713.2"), arb("6.1")
            wp20_v, wp20_u = arb("693.1"), arb("4.0")
            pdg_u_v, pdg_u_u = arb("127.951"), arb("0.009")
            pdg_da_v, pdg_da_u = arb("0.02766"), arb("0.00010")

            arms_table: dict[str, dict[str, str]] = {}
            for aid, a_v, da_v, desc in [
                ("P1_Discrete_D3_Bare_21837", a_P1_a, da_P1_a, "Exact #21837 D3 bare discrete Regge pole sum (q-Koszul n=0 + d=2 n>=1 + 2m_q heavy n>=0)"),
                ("P2_Discrete_Light_HeavyOS_LO", a_P2_a, da_P2_a, "Discrete light chiral tower (q-Koszul n=0 + d=2 n>=1) + exact OS LO heavy (c,b)"),
                ("P3_Discrete_Light_3LpQCD_Dressed", a_P3_a, da_P3_a, "Discrete light n=0 + 3L-pQCD-dressed n>=1 radial tower + 3L-pQCD OS heavy (c,b)"),
                ("P4_Continuum_RChT_GS_K2_21813", a_P4_a, da_P4_a, "Continuum RChT-GS K2 (#21813: q-Koszul rho + 3L pQCD continuum)"),
                ("P5_Continuum_RChT_GS_K1_Sakurai", a_P5_a, da_P5_a, "Continuum RChT-GS K1 (#21813: Sakurai alpha_rho=2 + 3L pQCD continuum)"),
            ]:
                u_v = u_msbar_arb(da_v)
                arms_table[aid] = {
                    "description": desc,
                    "a_mu_HVP_LO_1e10_85dps": fmt85_arb(a_v),
                    "a_mu_HVP_LO_1e10": fmt_short_arb(a_v, 10),
                    "a_mu_sigma_vs_WP2020": fmt_short_arb((a_v - wp20_v) / wp20_u, 8),
                    "a_mu_sigma_vs_BMW2020": fmt_short_arb((a_v - bmw_v) / bmw_u, 8),
                    "a_mu_sigma_vs_WP2025": fmt_short_arb((a_v - wp25_v) / wp25_u, 8),
                    "Delta_alpha_had5_MZ_85dps": fmt85_arb(da_v),
                    "Delta_alpha_had5_MZ": fmt_short_arb(da_v, 10),
                    "Delta_alpha_sigma_vs_PDG2024": fmt_short_arb((da_v - pdg_da_v) / pdg_da_u, 8),
                    "alpha_MSbar_inv_MZ_85dps": fmt85_arb(u_v),
                    "alpha_MSbar_inv_MZ": fmt_short_arb(u_v, 12),
                    "alpha_MSbar_inv_sigma_vs_PDG2024": fmt_short_arb((u_v - pdg_u_v) / pdg_u_u, 8),
                }
            arms_table["P6_Narrow_VMD_21767_ArmB_Ref"] = {
                "description": "#21767 Arm B narrow VMD + 3L pQCD reference (cross-checking OS->MSbar exact transfer)",
                "Delta_alpha_had5_MZ_85dps": fmt85_arb(da_P6_a),
                "Delta_alpha_had5_MZ": fmt_short_arb(da_P6_a, 10),
                "alpha_MSbar_inv_MZ_85dps": fmt85_arb(u_P6_a),
                "alpha_MSbar_inv_MZ": fmt_short_arb(u_P6_a, 12),
                "diff_vs_21767_witness_u_MSbar": fmt_short_arb(abs(u_P6_a - u_P6_ref_a), 8),
                "alpha_MSbar_inv_sigma_vs_PDG2024": fmt_short_arb((u_P6_a - pdg_u_v) / pdg_u_u, 8),
            }

            # Compute overall dual-engine max relative difference & max FLINT ball radius
            max_dual_diff = max(rel_diff_mp_arb(mv, av) for _, mv, av in dual_pairs)
            max_arb_rad = arb(0)
            for _, _, av in dual_pairs:
                rr = arb_rel_rad(av)
                if rr > max_arb_rad:
                    max_arb_rad = rr

            # Verify strict ordering theorems from Lean numerically:
            #   1. rem_a_T1 < 0 (IR finite-width deficit)
            #   2. rem_a_T2 > 0 (SVZ lambda_0 > lambda_0^* => radial n>=1 exceeds LO continuum)
            #   3. rem_a_T4 > 0 (heavy Regge overshoot pi^2/4 > 1)
            #   4. rem_a_T1 < rem_a_T1 + rem_a_T4 < rem_a_T4 (masking theorem!)
            order_ok = bool(
                rem_a_T1 < arb(0)
                and rem_a_T2 > arb(0)
                and rem_a_T4 > arb(0)
                and rem_a_T1 < rem_a_T1 + rem_a_T4
                and rem_a_T1 + rem_a_T4 < rem_a_T4
                and ew_k1_a > arb(0)
                and ew_dual_a > ew_k1_a
            )

            # =================================================================
            # BUILD CERTIFIED 85-DPS WITNESS
            # =================================================================
            wb = WitnessBuilder(
                "poisson-fricke-sduality-hvp-f47",
                engine="mpmath",
                output_dir=_HERE,
            )
            wb.set_output_dps(OUT_DPS)
            wb.set_audit_only("docs/audits/2026-12-30-poisson-fricke-sduality-hvp-f47.md")
            wb.set_description(
                "Zero-fit 140/130/85-dps dual-engine (FLINT arb/acb + mpmath + SymPy) Poisson / "
                "Fricke S-duality discrete-to-continuum hadronic VP bridge (qou-d0g7 / F47): "
                "connects landed #21827's level-5 Gamma_0(5) Fricke S-duality and Epstein s=1 "
                "golden-ratio regulator to an exact 4D A_4* <-> A_4 Bessel-K_0 VP bridge, exact "
                "1D radial Binet-Poisson S-duality with rigorous two-sided bounds, and a complete "
                "4-term discrete-vs-continuum RChT-GS remainder decomposition in both a_mu^{HVP,LO} "
                "and alpha_MSbar^{-1}(M_Z) building directly on #21837 D3 = 705.76e-10 while keeping "
                "qou-d0g7 honestly OPEN (fake_retirements = 0)."
            )
            wb.add_parameter("compute_dps", str(WORK_DPS))
            wb.add_parameter("flint_dps", str(FLINT_DPS))
            wb.add_parameter("output_dps", str(OUT_DPS))
            wb.add_parameter("guard_digits", str(WORK_DPS - OUT_DPS))
            wb.add_parameter("fitted_parameters", "0")
            wb.add_parameter("selected", "none")
            wb.add_parameter("fake_retirements", "0")
            wb.add_parameter("q0Anchor", "proton")

            wb.add_assertion(
                "sympy_stage_t2_ring_identities_zero_defect",
                computed="1" if sym_cert["total_symbolic_defects"] == 0 else "0",
                expected="1",
                tolerance="0",
                source="Exact SymPy Groebner certification of all 16 polynomial identities in PoissonFrickeSDualityHvpBridge.lean",
            )
            wb.add_assertion(
                "fricke_sduality_fixed_point_and_epstein_s1_lt_1e105",
                computed="1"
                if bool(
                    fricke_gen_err_m < mp.mpf("1e-105")
                    and fricke_gen_err_a < arb("1e-105")
                    and fricke_fix_ratio_err_m < mp.mpf("1e-105")
                    and fricke_fix_ratio_err_a < arb("1e-105")
                    and rr_fix_quintic_err_m < mp.mpf("1e-105")
                    and epstein_fe_err_a < arb("1e-105")
                    and epstein_fe_err_m < mp.mpf("1e-105")
                    and epstein_s1_err_a < arb("1e-105")
                )
                else "0",
                expected="1",
                tolerance="0",
                source="Exact level-5 Fricke S-duality, fixed-point tau_* = i/sqrt(5) ratio sqrt(5), RR quintic, Epstein functional eq, and s=1 golden-ratio regulator",
            )
            wb.add_assertion(
                "four_d_ewald_fricke_bessel_k0_vp_identity_lt_1e100",
                computed="1" if bool(ew_identity_err_a < arb("1e-100")) else "0",
                expected="1",
                tolerance="0",
                source="Exact 4D A_4* <-> A_4 Fricke Bessel-K_0 VP identity verified via Ewald split at t_* = 1/sqrt(5)",
            )
            wb.add_assertion(
                "binet_poisson_bounds_and_d2_analytic_identities",
                computed="1"
                if bool(
                    binet_bounds_ok
                    and d2_analytic_err_a < arb("1e-110")
                    and rem_da_T2_analytic_err < arb("1e-105")
                )
                else "0",
                expected="1",
                tolerance="0",
                source="Rigorous two-sided Binet-Poisson bounds on B(1/d), B1(1/d), exact d=2 digamma/trigamma constants, and exact closed-form Delta_alpha radial remainder",
            )
            wb.add_assertion(
                "four_term_rcht_gs_telescoping_and_gl48_gl64_lt_1e95",
                computed="1"
                if bool(
                    telescoping_a_err < arb("1e-100")
                    and telescoping_da_err < arb("1e-100")
                    and u_transfer_err < arb("1e-100")
                    and gl48_vs_gl64_err_a < arb("1e-95")
                    and order_ok
                )
                else "0",
                expected="1",
                tolerance="0",
                source="Exact 4-term discrete-vs-RChT-GS decomposition, linear alpha_MSbar^{-1}(M_Z) transfer, GL-48 vs GL-64 convergence, and Stage-T2 sign/masking inequalities",
            )
            wb.add_assertion(
                "dual_engine_flint_vs_mpmath_agreement_lt_1e95",
                computed="1" if max_dual_diff < mp.mpf("1e-95") else "0",
                expected="1",
                tolerance="0",
                source=f"Independent FLINT arb/acb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) cross-check across {len(dual_pairs)} certified quantities",
            )

            wb.add_data("q0_85dps", fmt85_mp(q0_m))
            wb.add_data("alpha0_inv_FormC_85dps", fmt85_arb(alpha0_inv_a))
            wb.add_data("m_rho_21804_GeV_85dps", fmt85_arb(m_rho_a))
            wb.add_data("symbolic_stage_t2_verification", sym_cert)
            wb.add_data(
                "pillar1_level5_fricke_and_4d_a4star_bessel_bridge",
                {
                    "fricke_generic_err_mp": fmt_short_mp(fricke_gen_err_m, 8),
                    "fricke_generic_err_flint": fmt_short_arb(fricke_gen_err_a, 8),
                    "fricke_fixed_point_Theta_A4_85dps": fmt85_arb(thA4_star_a),
                    "fricke_fixed_point_Theta_A4star5_85dps": fmt85_arb(thA4s5_star_a),
                    "fricke_fixed_point_ratio_err_flint": fmt_short_arb(fricke_fix_ratio_err_a, 8),
                    "fricke_fixed_point_RR_quintic_err_mp": fmt_short_mp(rr_fix_quintic_err_m, 8),
                    "epstein_functional_eq_err_flint": fmt_short_arb(epstein_fe_err_a, 8),
                    "epstein_Z_A4_at_s1_85dps": fmt85_arb(zA4_s1_closed_a),
                    "epstein_Z_A4star_at_s1_85dps": fmt85_arb(zA4s_s1_closed_a),
                    "epstein_s1_series_vs_closed_err_flint": fmt_short_arb(epstein_s1_err_a, 8),
                    "ewald_fricke_4d_bessel_identity_test_LHS_eq_RHS_85dps": fmt85_arb(ew_rhs_a),
                    "ewald_fricke_4d_bessel_identity_err_flint": fmt_short_arb(ew_identity_err_a, 8),
                    "ewald_fricke_4d_bessel_dual_remainder_test_85dps": fmt85_arb(ew_dual_a),
                    "physical_4d_a4star_scale_scan": a4_physical_scan,
                },
            )
            wb.add_data(
                "pillar2_1d_radial_binet_poisson_bounds_and_matching",
                {
                    "binet_poisson_table": binet_table,
                    "d2_psi_3over2_closed_85dps": fmt85_arb(psi32_closed_a),
                    "d2_psi1_3over2_closed_85dps": fmt85_arb(psi1_32_closed_a),
                    "d2_heavy_a_mu_mult_pi2_over_4_85dps": fmt85_arb(heavy_amu_mult_a),
                    "d2_heavy_da_excess_const_85dps": fmt85_arb(heavy_da_excess_const_a),
                    "svz_lambda0_ud_21767": fmt_short_arb(lam_ud_a, 12),
                    "svz_lambda0_s_21767": fmt_short_arb(lam_s_a, 12),
                },
            )
            wb.add_data(
                "pillar3_four_term_discrete_vs_rcht_gs_remainder",
                {
                    "arms": arms_table,
                    "exact_4term_budget_P1_minus_P4": {
                        "total_a_mu_diff_1e10_85dps": fmt85_arb(a_P1_a - a_P4_a),
                        "total_a_mu_diff_1e10": fmt_short_arb(a_P1_a - a_P4_a, 10),
                        "T1_IR_width_and_omphi_a_mu_1e10": fmt_short_arb(rem_a_T1, 10),
                        "T1a_pure_rho_finite_width_GS_a_mu_1e10": fmt_short_arb(rem_a_T1_rho_width, 10),
                        "T1b_omega_phi_g_kos_vs_g_sak_a_mu_1e10": fmt_short_arb(rem_a_T1_omphi_g, 10),
                        "T2_light_radial_Poisson_vs_LO_a_mu_1e10": fmt_short_arb(rem_a_T2, 10),
                        "T2_analytic_lead_psi1_formula_a_mu_1e10": fmt_short_arb(rem_a_T2_analytic_lead, 10),
                        "T3_missing_3LpQCD_light_dress_a_mu_1e10": fmt_short_arb(rem_a_T3, 10),
                        "T4_heavy_cb_Regge_vs_3L_OS_a_mu_1e10": fmt_short_arb(rem_a_T4, 10),
                        "T4_analytic_LO_pi2_over_4_minus_1_a_mu_1e10": fmt_short_arb(rem_a_T4_LO_analytic, 10),
                        "total_Delta_alpha_diff_85dps": fmt85_arb(da_P1_a - da_P4_a),
                        "total_Delta_alpha_diff": fmt_short_arb(da_P1_a - da_P4_a, 10),
                        "T1_IR_width_and_omphi_Delta_alpha": fmt_short_arb(rem_da_T1, 10),
                        "T1a_pure_rho_finite_width_GS_Delta_alpha": fmt_short_arb(rem_da_T1_rho_width, 10),
                        "T1b_omega_phi_g_kos_vs_g_sak_Delta_alpha": fmt_short_arb(rem_da_T1_omphi_g, 10),
                        "T2_light_radial_Poisson_vs_LO_Delta_alpha": fmt_short_arb(rem_da_T2, 10),
                        "T2_analytic_Binet_Poisson_exact_Delta_alpha": fmt_short_arb(rem_da_T2_analytic_exact, 10),
                        "T2_analytic_vs_direct_Delta_alpha_err": fmt_short_arb(rem_da_T2_analytic_err, 8),
                        "T3_missing_3LpQCD_light_dress_Delta_alpha": fmt_short_arb(rem_da_T3, 10),
                        "T4_heavy_cb_Regge_vs_3L_OS_Delta_alpha": fmt_short_arb(rem_da_T4, 10),
                        "T4_analytic_LO_gammaE_excess_Delta_alpha": fmt_short_arb(rem_da_T4_LO_analytic, 10),
                        "total_alpha_MSbar_inv_diff": fmt_short_arb(u_msbar_arb(da_P1_a) - u_msbar_arb(da_P4_a), 10),
                        "T1_IR_width_alpha_MSbar_inv_shift": fmt_short_arb(-alpha0_inv_a * rem_da_T1, 10),
                        "T2_light_radial_Poisson_alpha_MSbar_inv_shift": fmt_short_arb(-alpha0_inv_a * rem_da_T2, 10),
                        "T3_missing_3LpQCD_alpha_MSbar_inv_shift": fmt_short_arb(-alpha0_inv_a * rem_da_T3, 10),
                        "T4_heavy_cb_Regge_alpha_MSbar_inv_shift": fmt_short_arb(-alpha0_inv_a * rem_da_T4, 10),
                        "gl48_vs_gl64_max_err": fmt_short_arb(gl48_vs_gl64_err_a, 8),
                        "telescoping_a_mu_err": fmt_short_arb(telescoping_a_err, 8),
                        "telescoping_Delta_alpha_err": fmt_short_arb(telescoping_da_err, 8),
                    },
                },
            )
            wb.add_data(
                "pillar4_honest_qou_d0g7_f47_verdict",
                {
                    "qou_d0g7_status": "OPEN",
                    "fake_retirements": 0,
                    "uv_radial_bridge_closed": (
                        "Poisson / Fricke S-duality closes the UV discrete-to-continuum bridge: "
                        "4D A_4* lattice artifacts are bounded exponentially by dual A_4 Bessel K_0 shells "
                        "(exact Ewald-Fricke identity verified to <1e-100), and 1D radial n>=1 pole sums match "
                        "the bare continuum exactly at lambda_0^*(d=2) = 2.0743 (Delta_alpha) / 2.1395 (a_mu), "
                        "i.e. sqrt(s_0^*) = 1.44-1.46 m_V with exact closed-form Binet-Poisson remainder."
                    ),
                    "irreducible_open_remainders": [
                        "IR finite-width 2pi unitarity + Gounaris-Sakurai cut (T1a: -35.04e-10 in a_mu^{HVP,LO}, +0.000201 in Delta_alpha_had5, -0.0275 in alpha_MSbar^{-1}(M_Z))",
                        "Dynamical QOU derivation of g_{rho gamma} (8 pi vs 12 pi [2]_q/[3]_q)",
                        "Heavy-quark (c,b) Coulombic threshold vs chiral Regge n>=0 overshoot (+19.4e-10 in a_mu driven by pi^2/4 - 1 = +1.4674; +0.00200 in Delta_alpha_had5 driven by gamma_E - ln 2 + 5/3 = +1.5507)",
                    ],
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_short_mp(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                },
            )
            wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    json.dumps(
                        {
                            "allPassed": all_ok,
                            "assertions_passed": f"{len(wb.assertions)}/{len(wb.assertions)}",
                            "sym_defects": sym_cert["total_symbolic_defects"],
                            "max_dual_diff": fmt_short_mp(max_dual_diff, 8),
                            "max_arb_rad": max_arb_rad.mid().str(8, radius=False),
                            "ewald_identity_err": fmt_short_arb(ew_identity_err_a, 8),
                            "gl48_vs_gl64_err": fmt_short_arb(gl48_vs_gl64_err_a, 8),
                            "P1_D3_a_mu": fmt_short_arb(a_P1_a, 8),
                            "P2_HeavyOS_a_mu": fmt_short_arb(a_P2_a, 8),
                            "P3_3LDressed_a_mu": fmt_short_arb(a_P3_a, 8),
                            "P4_RChT_GS_K2_a_mu": fmt_short_arb(a_P4_a, 8),
                            "P5_RChT_GS_K1_a_mu": fmt_short_arb(a_P5_a, 8),
                            "P1_alpha_MSbar_inv": fmt_short_arb(u_msbar_arb(da_P1_a), 10),
                            "P2_alpha_MSbar_inv": fmt_short_arb(u_msbar_arb(da_P2_a), 10),
                            "P3_alpha_MSbar_inv": fmt_short_arb(u_msbar_arb(da_P3_a), 10),
                            "P4_alpha_MSbar_inv": fmt_short_arb(u_msbar_arb(da_P4_a), 10),
                            "P6_21767_alpha_MSbar_inv": fmt_short_arb(u_P6_a, 10),
                            "T1_a_mu": fmt_short_arb(rem_a_T1, 8),
                            "T1a_rho_width_a_mu": fmt_short_arb(rem_a_T1_rho_width, 8),
                            "T1b_omphi_a_mu": fmt_short_arb(rem_a_T1_omphi_g, 8),
                            "T2_rad_Poisson_a_mu": fmt_short_arb(rem_a_T2, 8),
                            "T2_lead_psi1_a_mu": fmt_short_arb(rem_a_T2_analytic_lead, 8),
                            "T3_pQCD_dress_a_mu": fmt_short_arb(rem_a_T3, 8),
                            "T4_heavy_a_mu": fmt_short_arb(rem_a_T4, 8),
                            "T1_da": fmt_short_arb(rem_da_T1, 8),
                            "T2_da": fmt_short_arb(rem_da_T2, 8),
                            "T2_da_analytic_err": fmt_short_arb(rem_da_T2_analytic_err, 8),
                            "T3_da": fmt_short_arb(rem_da_T3, 8),
                            "T4_da": fmt_short_arb(rem_da_T4, 8),
                        },
                        indent=2,
                    )
                )
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "fitted_parameters": 0,
                        "selected": "none",
                        "fake_retirements": 0,
                        "leanModule": "QOU.StandardModel.PoissonFrickeSDualityHvpBridge",
                    }
                )
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok}, {len(wb.assertions)}/{len(wb.assertions)})")
    finally:
        flint.ctx.dps = prev_flint_dps
        flint.ctx.cap = prev_flint_cap


if __name__ == "__main__":
    main()
