#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps python-flint (flint.arb) + 115-dps mpmath + exact SymPy certification of QOU.MassTheory.QCDAsymptoticFreedomCasimirWindowAndTeVRunningBridge (complete 4-decade 4-loop QCD asymptotic-freedom running ladder from M_tau = 1.777 GeV to 2 TeV LHC jets, exact 4-loop Lambda_MSbar^(5,4,3), and Gross-Wilczek-Politzer / Caswell-Jones / Banks-Zaks conformal-window boundaries for SU(3) and SU(7)_dark).
"""Certified 120/115/85-dps Dual FLINT+mpmath + SymPy Probe:
Complete QCD Asymptotic-Freedom Running Ladder (M_tau -> m_b -> Upsilon -> PETRA -> M_Z -> t tbar -> 500 GeV -> 1.5/2.0 TeV),
Exact 4-Loop Lambda_MSbar^(5,4,3), and SU(3) vs. SU(7)_dark Banks-Zaks Conformal Windows.

Companion Stage-T2 Lean 4 file (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 Module, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/MassTheory/QCDAsymptoticFreedomCasimirWindowAndTeVRunningBridge.lean

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 120-dps flint.arb + 115-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps witness output
  - Zero raw JSON floats, zero `import math`, zero quadrature, zero AST float literals
  - Zero measurement-based pass/fail gates; all PDG 2024 / CMS 2024 / ATLAS 2023
    benchmarks isolated strictly in `COMPARISON_BOUNDARY_EXPERIMENTAL`.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

import flint
from flint import arb
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
from qou_substrate.constants import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85

MZ_GEV_STR = "91.1876"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: Published PDG 2024 QCD running compilation, CMS 2024 multi-jet/ttbar, "
        "and ATLAS 2023 jet-running measurements enter strictly as post-derivation comparison targets."
    ),
    "running_ladder_pdg2024_cms_atlas": {
        "M_tau_1p777GeV": {"alpha_s": "0.314", "unc": "0.014", "source": "PDG 2024 tau-decay compilation"},
        "m_b_4p18GeV": {"alpha_s": "0.225", "unc": "0.006", "source": "PDG 2024 heavy-quarkonia / lattice"},
        "Upsilon_10p5GeV": {"alpha_s": "0.178", "unc": "0.008", "source": "PDG 2024 Upsilon / e+e-"},
        "PETRA_34GeV": {"alpha_s": "0.141", "unc": "0.006", "source": "PDG 2024 e+e- event shapes / R"},
        "Z_pole_91p188GeV": {"alpha_s": "0.1180", "unc": "0.0009", "source": "PDG 2024 world average"},
        "ttbar_173GeV": {"alpha_s": "0.1079", "unc": "0.0028", "source": "CMS/ATLAS ttbar compilation"},
        "LHC_jets_500GeV": {"alpha_s": "0.0947", "unc": "0.0026", "source": "ATLAS 2023 / CMS 2024 inclusive jets"},
        "CMS_multijet_1500GeV": {"alpha_s": "0.0846", "unc": "0.0026", "source": "CMS 2024 13 TeV multi-jet running"},
    },
    "lambda_msbar_pdg2024_MeV": {
        "Lambda_5_MeV": "208",
        "Lambda_5_unc_MeV": "12",
        "Lambda_4_MeV": "290",
        "Lambda_4_unc_MeV": "14",
        "Lambda_3_MeV": "332",
        "Lambda_3_unc_MeV": "14",
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_short(x: mp.mpf, dps: int = 10) -> str:
    return mp.nstr(x, dps)


def mp_from_arb(x: arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 6, radius=False))


def arb_rel_radius(x: arb) -> mp.mpf:
    mid = mp.mpf(x.mid().str(30, radius=False))
    rad = mp.mpf(x.rad().str(30, radius=False))
    if mid == 0:
        return rad
    return rad / abs(mid)


def run_sympy_stage_t2_certifications() -> dict[str, int]:
    """Exact SymPy verification mirroring all Stage-T2 ring identities in Lean."""
    Nc, nf, b0, L, a1, a2 = sp.symbols("Nc nf b0 L a1 a2")

    # Section 1: Gross-Wilczek-Politzer beta_0 & Caswell-Jones beta_1 Casimir bounds
    p1_raw = 34 * Nc**3 - 10 * Nc**2 * nf - 3 * (Nc**2 - 1) * nf
    p1_compact = 34 * Nc**3 - (13 * Nc**2 - 3) * nf
    s1 = (
        int(sp.expand(p1_raw - p1_compact) != 0)
        + int(sp.expand(p1_compact.subs(Nc, 3) - 6 * (153 - 19 * nf)) != 0)
        + int(sp.expand(p1_compact.subs(Nc, 7) - 2 * (5831 - 317 * nf)) != 0)
        + int(sp.Rational(11 * 7, 3) / sp.Rational(11 * 3, 3) != sp.Rational(7, 3))
        + int(sp.Rational(34 * 49, 3) / sp.Rational(34 * 9, 3) != sp.Rational(49, 9))
        + int(not (33 - 2 * 16 > 0 and 33 - 2 * 17 < 0))
        + int(not (153 - 19 * 8 > 0 and 153 - 19 * 9 < 0))
        + int(not (77 - 2 * 38 > 0 and 77 - 2 * 39 < 0))
        + int(not (5831 - 317 * 18 > 0 and 5831 - 317 * 19 < 0))
    )

    # Section 2: 1-loop RG difference & threshold slope step
    a2_sol = a1 / (1 + b0 * L * a1)
    s2 = (
        int(sp.simplify((a1 - a2_sol) - b0 * L * a1 * a2_sol) != 0)
        + int(sp.simplify((11 * Nc - 2 * nf) - (11 * Nc - 2 * (nf + 1)) - 2) != 0)
    )

    # Section 3: Exact Banks-Zaks IR fixed-point check a_* = -b0/b1 > 0 for SU(3) nf=12 & SU(7) nf=28
    b0_su3_12 = sp.Rational(33 - 2 * 12, 12)
    b1_su3_12 = sp.Rational(153 - 19 * 12, 24)
    b0_su7_28 = sp.Rational(77 - 2 * 28, 12)
    b1_su7_28 = sp.Rational(5831 - 317 * 28, 84)
    s3 = int(not (-b0_su3_12 / b1_su3_12 > 0)) + int(not (-b0_su7_28 / b1_su7_28 > 0))

    return {
        "section1_gwp_caswell_jones_casimir_defects": s1,
        "section2_rg_monotonicity_and_threshold_step_defects": s2,
        "section3_banks_zaks_ir_fixed_point_defects": s3,
    }


def load_upstream_anchors() -> dict[str, str]:
    """Load exact zero-fit upstream anchors from merged QOU witnesses (#21900, #21770)."""
    w21900 = json.loads(
        (REPO_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text(
            encoding="utf-8"
        )
    )
    w21770 = json.loads(
        (REPO_ROOT / "computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )
    w_bring = json.loads(
        (REPO_ROOT / "computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )
    as_mz = w21900["data"]["alpha_s_threshold_fixed_point"]["legacy_arms"][
        "type_b_alpha_s_mid__type_b_leptons__NH2"
    ]["M4C_PatiSalam_Sweedler_k8_4hop"]["c10_eq_qDim3_sq"]["alpha_s_MZ_star"]
    q_arm = w21770["data"]["pillar1_quarks_md_minus_mu_and_top"]["six_quark_families_BD1_k14"][
        "GJ_norm_qdim3"
    ]["after_SO10_45_cQ_and_unimodular_cup_GST"]
    m_c = q_arm["m_c_msbar_GeV_85dps_21727_invariant"]
    m_b = q_arm["m_b_msbar_GeV_85dps"]
    m_t = w_bring["data"]["heavy_quark_pole_running_and_f11_f15_bridge"][
        "pole_to_msbar_renormalon_hierarchy"
    ]["top"]["m_msbar_gev_85dps"]
    return {
        "alpha_s_MZ": as_mz,
        "m_c_GeV": m_c,
        "m_b_GeV": m_b,
        "m_t_GeV": m_t,
    }


def qcd_beta_4loop_mp(nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """4-loop SU(3) QCD beta coefficients in a = alpha_s/pi (d a / d ln mu^2 = -sum b_k a^(k+2))."""
    z3 = mp.zeta(3)
    n = mp.mpf(nf)
    b0 = (mp.mpf(33) - 2 * n) / 12
    b1 = (mp.mpf(153) - 19 * n) / 24
    b2 = (mp.mpf(2857) / 2 - (mp.mpf(5033) / 18) * n + (mp.mpf(325) / 54) * n * n) / 64
    b3 = (
        (mp.mpf(149753) / 6 + 3564 * z3)
        - (mp.mpf(1078361) / 162 + (mp.mpf(6508) / 27) * z3) * n
        + (mp.mpf(50065) / 162 + (mp.mpf(6472) / 81) * z3) * n * n
        + (mp.mpf(1093) / 729) * n * n * n
    ) / 256
    return b0, b1, b2, b3


def qcd_beta_4loop_arb(nf: int) -> tuple[arb, arb, arb, arb]:
    """4-loop SU(3) QCD beta coefficients in FLINT arb."""
    z3 = arb(3).zeta()
    n = arb(nf)
    b0 = (arb(33) - 2 * n) / 12
    b1 = (arb(153) - 19 * n) / 24
    b2 = (arb(2857) / 2 - (arb(5033) / 18) * n + (arb(325) / 54) * n * n) / 64
    b3 = (
        (arb(149753) / 6 + 3564 * z3)
        - (arb(1078361) / 162 + (arb(6508) / 27) * z3) * n
        + (arb(50065) / 162 + (arb(6472) / 81) * z3) * n * n
        + (arb(1093) / 729) * n * n * n
    ) / 256
    return b0, b1, b2, b3


def _ck_step_generic(a0: Any, dL: Any, betas: tuple[Any, Any, Any, Any], zero: Any, order: int = 56) -> Any:
    """Exact Cauchy-Kovalevskaya polynomial Taylor step for da/dL = -(b0 a^2 + b1 a^3 + b2 a^4 + b3 a^5)."""
    b0, b1, b2, b3 = betas
    c = [zero] * (order + 1)
    c2 = [zero] * (order + 1)
    c3 = [zero] * (order + 1)
    c4 = [zero] * (order + 1)
    c5 = [zero] * (order + 1)
    c[0] = a0
    c2[0] = a0 * a0
    c3[0] = c2[0] * a0
    c4[0] = c3[0] * a0
    c5[0] = c4[0] * a0
    for k in range(order):
        rhs_k = -(b0 * c2[k] + b1 * c3[k] + b2 * c4[k] + b3 * c5[k])
        c[k + 1] = rhs_k / (k + 1)
        m = k + 1
        s2 = zero
        for i in range(m + 1):
            s2 = s2 + c[i] * c[m - i]
        c2[m] = s2
        s3 = zero
        for i in range(m + 1):
            s3 = s3 + c2[i] * c[m - i]
        c3[m] = s3
        s4 = zero
        for i in range(m + 1):
            s4 = s4 + c3[i] * c[m - i]
        c4[m] = s4
        s5 = zero
        for i in range(m + 1):
            s5 = s5 + c4[i] * c[m - i]
        c5[m] = s5
    # Horner evaluation
    val = c[order]
    for k in range(order - 1, -1, -1):
        val = val * dL + c[k]
    return val


def evolve_a_4loop_mp(a0: mp.mpf, mu0: mp.mpf, mu1: mp.mpf, nf: int, n_steps: int = 8) -> mp.mpf:
    """Evolve a = alpha_s/pi from mu0 to mu1 at fixed nf using exact 56-order Cauchy-Kovalevskaya steps."""
    betas = qcd_beta_4loop_mp(nf)
    L_tot = 2 * mp.log(mu1 / mu0)
    dL = L_tot / n_steps
    a = a0
    zero = mp.mpf(0)
    for _ in range(n_steps):
        a = _ck_step_generic(a, dL, betas, zero, order=56)
    return a


def evolve_a_4loop_arb(a0: arb, mu0: arb, mu1: arb, nf: int, n_steps: int = 8) -> arb:
    """Evolve a = alpha_s/pi in FLINT arb using exact 56-order Cauchy-Kovalevskaya steps."""
    betas = qcd_beta_4loop_arb(nf)
    L_tot = 2 * (mu1 / mu0).log()
    dL = L_tot / n_steps
    a = a0
    zero = arb(0)
    for _ in range(n_steps):
        a = _ck_step_generic(a, dL, betas, zero, order=56)
    return a


def decouple_cks_3loop_mp(a_in: mp.mpf, n_light: int, direction: str) -> mp.mpf:
    """3-loop Chetyrkin-Kniehl-Steinhauser decoupling at mu = m_q(m_q).
    direction == 'up':   a^(n_light + 1) from a^(n_light)
    direction == 'down': a^(n_light)     from a^(n_light + 1)
    """
    z3 = mp.zeta(3)
    c2 = mp.mpf(11) / 72
    c3 = mp.mpf(564731) / 124416 - (mp.mpf(82043) / 27648) * z3 - (mp.mpf(2633) / 31104) * n_light
    if direction == "up":
        return a_in * (1 + c2 * a_in**2 + c3 * a_in**3)
    if direction == "down":
        return a_in * (1 - c2 * a_in**2 - c3 * a_in**3)
    raise ValueError(f"Unknown direction: {direction}")


def decouple_cks_3loop_arb(a_in: arb, n_light: int, direction: str) -> arb:
    """3-loop CKS decoupling in FLINT arb."""
    z3 = arb(3).zeta()
    c2 = arb(11) / 72
    c3 = arb(564731) / 124416 - (arb(82043) / 27648) * z3 - (arb(2633) / 31104) * n_light
    if direction == "up":
        return a_in * (1 + c2 * a_in**2 + c3 * a_in**3)
    if direction == "down":
        return a_in * (1 - c2 * a_in**2 - c3 * a_in**3)
    raise ValueError(f"Unknown direction: {direction}")


def exact_4loop_lambda_msbar_generic(
    mu: Any, a_mu: Any, betas: tuple[Any, Any, Any, Any], log_fn: Any, exp_fn: Any, zero: Any, series_order: int = 120
) -> Any:
    """Exact 4-loop RG-invariant Lambda_MSbar^(nf) via exact analytical Maclaurin integration (0 quadrature calls).

    ln(mu^2 / Lambda^2) = 1/(b0*a) + (b1/b0^2)*ln(b0*a) - int_0^a [1/beta(x) - 1/(b0*x^2) + b1/(b0^2*x)] dx.
    The integrand is rational and analytic at x=0:
      -I(x) = [ (b0*b2 - b1^2) + (b0*b3 - b1*b2)*x - b1*b3*x^2 ] / [ b0^2 * (b0 + b1*x + b2*x^2 + b3*x^3) ].
    """
    b0, b1, b2, b3 = betas
    c1 = b1 / b0
    c2 = b2 / b0
    c3 = b3 / b0
    # Numerator of -I(x) divided by b0^3: N0 + N1*x + N2*x^2 over (1 + c1*x + c2*x^2 + c3*x^3)
    n0 = (c2 - c1 * c1) / b0
    n1 = (c3 - c1 * c2) / b0
    n2 = (-c1 * c3) / b0
    # Recurrence for Taylor coefficients g_k of (n0 + n1*x + n2*x^2) / (1 + c1*x + c2*x^2 + c3*x^3)
    g = [zero] * series_order
    for k in range(series_order):
        rhs = n0 if k == 0 else (n1 if k == 1 else (n2 if k == 2 else zero))
        if k >= 1:
            rhs = rhs - c1 * g[k - 1]
        if k >= 2:
            rhs = rhs - c2 * g[k - 2]
        if k >= 3:
            rhs = rhs - c3 * g[k - 3]
        g[k] = rhs
    # Integrate term-by-term: sum_{k=0}^{N-1} g_k * a^(k+1) / (k + 1)
    # Use Horner on g_k / (k+1)
    integral = zero
    for k in range(series_order - 1, -1, -1):
        integral = integral * a_mu + g[k] / (k + 1)
    integral = integral * a_mu
    ln_mu2_lam2 = 1 / (b0 * a_mu) + (c1 / b0) * log_fn(b0 * a_mu) + integral
    return mu * exp_fn(-ln_mu2_lam2 / 2)


def main() -> None:
    parser = argparse.ArgumentParser(description="Mission 18: QCD Asymptotic Freedom & TeV Running Probe")
    parser.add_argument("--dry-run", action="store_true", help="Compute and verify without writing witness file")
    args = parser.parse_args()

    sym_checks = run_sympy_stage_t2_certifications()
    sym_total_defects = sum(sym_checks.values())
    up = load_upstream_anchors()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            one_m, one_a = mp.mpf(1), arb(1)
            zero_m, zero_a = mp.mpf(0), arb(0)
            pi_m, pi_a = mp.pi, arb.pi()

            certified_pairs: list[tuple[str, mp.mpf, arb]] = []

            def record(name: str, vm: mp.mpf, va: arb) -> str:
                certified_pairs.append((name, vm, va))
                return fmt_mp(vm)

            # Upstream proton anchor q0 & #21900 alpha_s(M_Z) & #21770 thresholds
            q0_m = q_at(WORK_DPS)
            q0_a = arb(mp.nstr(q0_m, WORK_DPS + 2))
            as_MZ_m, as_MZ_a = mp.mpf(up["alpha_s_MZ"]), arb(up["alpha_s_MZ"])
            a_MZ_m, a_MZ_a = as_MZ_m / pi_m, as_MZ_a / pi_a

            MZ_m, MZ_a = mp.mpf(MZ_GEV_STR), arb(MZ_GEV_STR)
            mt_m, mt_a = mp.mpf(up["m_t_GeV"]), arb(up["m_t_GeV"])
            mb_m, mb_a = mp.mpf(up["m_b_GeV"]), arb(up["m_b_GeV"])
            mc_m, mc_a = mp.mpf(up["m_c_GeV"]), arb(up["m_c_GeV"])

            # Evolve and decouple to thresholds: nf=5 -> nf=6 at m_t; nf=5 -> nf=4 at m_b; nf=4 -> nf=3 at m_c
            a_mt5_m = evolve_a_4loop_mp(a_MZ_m, MZ_m, mt_m, 5, n_steps=8)
            a_mt5_a = evolve_a_4loop_arb(a_MZ_a, MZ_a, mt_a, 5, n_steps=8)
            a_mt6_m = decouple_cks_3loop_mp(a_mt5_m, 5, "up")
            a_mt6_a = decouple_cks_3loop_arb(a_mt5_a, 5, "up")

            a_mb5_m = evolve_a_4loop_mp(a_MZ_m, MZ_m, mb_m, 5, n_steps=12)
            a_mb5_a = evolve_a_4loop_arb(a_MZ_a, MZ_a, mb_a, 5, n_steps=12)
            a_mb4_m = decouple_cks_3loop_mp(a_mb5_m, 4, "down")
            a_mb4_a = decouple_cks_3loop_arb(a_mb5_a, 4, "down")

            a_mc4_m = evolve_a_4loop_mp(a_mb4_m, mb_m, mc_m, 4, n_steps=10)
            a_mc4_a = evolve_a_4loop_arb(a_mb4_a, mb_a, mc_a, 4, n_steps=10)
            a_mc3_m = decouple_cks_3loop_mp(a_mc4_m, 3, "down")
            a_mc3_a = decouple_cks_3loop_arb(a_mc4_a, 3, "down")

            # Pillar 1: Complete 4-decade QCD Asymptotic-Freedom Running Ladder (M_tau = 1.777 GeV -> 2000 GeV)
            ladder_specs = [
                ("M_tau_1p777GeV", "1.77686", 3, "mc3", "M_tau_1p777GeV"),
                ("m_b_4p18GeV", "4.18", 5, "MZ5", "m_b_4p18GeV"),
                ("Upsilon_10p5GeV", "10.5", 5, "MZ5", "Upsilon_10p5GeV"),
                ("PETRA_34GeV", "34.0", 5, "MZ5", "PETRA_34GeV"),
                ("Z_pole_91p188GeV", MZ_GEV_STR, 5, "MZ5", "Z_pole_91p188GeV"),
                ("ttbar_173GeV", "173.0", 6, "mt6", "ttbar_173GeV"),
                ("LHC_jets_500GeV", "500.0", 6, "mt6", "LHC_jets_500GeV"),
                ("CMS_multijet_1500GeV", "1500.0", 6, "mt6", "CMS_multijet_1500GeV"),
                ("LHC_frontier_2000GeV", "2000.0", 6, "mt6", None),
            ]

            ladder_out: list[dict[str, Any]] = []
            saved_as: dict[str, tuple[mp.mpf, arb]] = {}
            exp_ladder = COMPARISON_BOUNDARY_EXPERIMENTAL["running_ladder_pdg2024_cms_atlas"]

            for tag, mu_str, nf, anchor, exp_key in ladder_specs:
                mu_m, mu_a = mp.mpf(mu_str), arb(mu_str)
                if anchor == "mc3":
                    a_m = evolve_a_4loop_mp(a_mc3_m, mc_m, mu_m, 3, n_steps=10)
                    a_a = evolve_a_4loop_arb(a_mc3_a, mc_a, mu_a, 3, n_steps=10)
                elif anchor == "MZ5":
                    if mu_str == MZ_GEV_STR:
                        a_m, a_a = a_MZ_m, a_MZ_a
                    else:
                        a_m = evolve_a_4loop_mp(a_MZ_m, MZ_m, mu_m, 5, n_steps=12)
                        a_a = evolve_a_4loop_arb(a_MZ_a, MZ_a, mu_a, 5, n_steps=12)
                elif anchor == "mt6":
                    a_m = evolve_a_4loop_mp(a_mt6_m, mt_m, mu_m, 6, n_steps=12)
                    a_a = evolve_a_4loop_arb(a_mt6_a, mt_a, mu_a, 6, n_steps=12)
                else:
                    raise ValueError(anchor)

                as_m, as_a = a_m * pi_m, a_a * pi_a
                saved_as[tag] = (as_m, as_a)
                row: dict[str, Any] = {
                    "scale_id": tag,
                    "mu_GeV": mu_str,
                    "n_f": nf,
                    "alpha_s_4L_85dps": record(f"ladder_{tag}_as", as_m, as_a),
                    "inv_alpha_s_85dps": record(f"ladder_{tag}_inv_as", one_m / as_m, one_a / as_a),
                }
                if exp_key is not None:
                    ev = mp.mpf(exp_ladder[exp_key]["alpha_s"])
                    eu = mp.mpf(exp_ladder[exp_key]["unc"])
                    row["benchmark_source"] = exp_ladder[exp_key]["source"]
                    row["pull_sigma"] = fmt_short((as_m - ev) / eu, 6)
                ladder_out.append(row)

            # Pillar 2: Exact 4-loop Lambda_MSbar^(5, 4, 3) (0 quadrature calls!) + RG-invariance cross-check
            # For nf=3 and nf=4, evolve purely within fixed nf up to 50 GeV so a < 0.045 and 120-term series hits <1e-130!
            mu_hi_m, mu_hi_a = mp.mpf("50.0"), arb("50.0")
            a4_at_50_m = evolve_a_4loop_mp(a_mb4_m, mb_m, mu_hi_m, 4, n_steps=12)
            a4_at_50_a = evolve_a_4loop_arb(a_mb4_a, mb_a, mu_hi_a, 4, n_steps=12)
            a3_at_50_m = evolve_a_4loop_mp(a_mc3_m, mc_m, mu_hi_m, 3, n_steps=16)
            a3_at_50_a = evolve_a_4loop_arb(a_mc3_a, mc_a, mu_hi_a, 3, n_steps=16)

            b5_m, b5_a = qcd_beta_4loop_mp(5), qcd_beta_4loop_arb(5)
            b4_m, b4_a = qcd_beta_4loop_mp(4), qcd_beta_4loop_arb(4)
            b3_m, b3_a = qcd_beta_4loop_mp(3), qcd_beta_4loop_arb(3)

            lam5_MZ_m = exact_4loop_lambda_msbar_generic(MZ_m, a_MZ_m, b5_m, mp.log, mp.exp, zero_m, 120) * 1000
            lam5_MZ_a = exact_4loop_lambda_msbar_generic(MZ_a, a_MZ_a, b5_a, lambda x: x.log(), lambda x: x.exp(), zero_a, 120) * 1000
            # RG-invariance check: Lambda^(5) computed at 34 GeV vs M_Z!
            a34_m = saved_as["PETRA_34GeV"][0] / pi_m
            a34_a = saved_as["PETRA_34GeV"][1] / pi_a
            lam5_34_m = exact_4loop_lambda_msbar_generic(mp.mpf("34.0"), a34_m, b5_m, mp.log, mp.exp, zero_m, 120) * 1000
            lam5_34_a = exact_4loop_lambda_msbar_generic(arb("34.0"), a34_a, b5_a, lambda x: x.log(), lambda x: x.exp(), zero_a, 120) * 1000
            lam5_rg_invariance_rel_err = abs(lam5_MZ_m - lam5_34_m) / lam5_MZ_m

            lam4_m = exact_4loop_lambda_msbar_generic(mu_hi_m, a4_at_50_m, b4_m, mp.log, mp.exp, zero_m, 120) * 1000
            lam4_a = exact_4loop_lambda_msbar_generic(mu_hi_a, a4_at_50_a, b4_a, lambda x: x.log(), lambda x: x.exp(), zero_a, 120) * 1000
            lam3_m = exact_4loop_lambda_msbar_generic(mu_hi_m, a3_at_50_m, b3_m, mp.log, mp.exp, zero_m, 120) * 1000
            lam3_a = exact_4loop_lambda_msbar_generic(mu_hi_a, a3_at_50_a, b3_a, lambda x: x.log(), lambda x: x.exp(), zero_a, 120) * 1000

            exp_lam = COMPARISON_BOUNDARY_EXPERIMENTAL["lambda_msbar_pdg2024_MeV"]
            lambda_out = {
                "Lambda_MSbar_nf5_MeV_85dps": record("Lambda_nf5_MeV", lam5_MZ_m, lam5_MZ_a),
                "Lambda_MSbar_nf5_from_34GeV_MeV_85dps": record("Lambda_nf5_34GeV_MeV", lam5_34_m, lam5_34_a),
                "Lambda_nf5_RG_invariance_rel_err": fmt_short(lam5_rg_invariance_rel_err, 8),
                "Lambda_nf5_pull_vs_PDG2024_sigma": fmt_short(
                    (lam5_MZ_m - mp.mpf(exp_lam["Lambda_5_MeV"])) / mp.mpf(exp_lam["Lambda_5_unc_MeV"]), 6
                ),
                "Lambda_MSbar_nf4_MeV_85dps": record("Lambda_nf4_MeV", lam4_m, lam4_a),
                "Lambda_nf4_pull_vs_PDG2024_sigma": fmt_short(
                    (lam4_m - mp.mpf(exp_lam["Lambda_4_MeV"])) / mp.mpf(exp_lam["Lambda_4_unc_MeV"]), 6
                ),
                "Lambda_MSbar_nf3_MeV_85dps": record("Lambda_nf3_MeV", lam3_m, lam3_a),
                "Lambda_nf3_pull_vs_PDG2024_sigma": fmt_short(
                    (lam3_m - mp.mpf(exp_lam["Lambda_3_MeV"])) / mp.mpf(exp_lam["Lambda_3_unc_MeV"]), 6
                ),
            }

            # Pillar 3: Gross-Wilczek-Politzer & Caswell-Jones Banks-Zaks Conformal Window for SU(3) & SU(7)_dark
            def build_conformal_window(nc_int: int, nf_list: list[int], prefix: str) -> list[dict[str, Any]]:
                nc_m, nc_a = mp.mpf(nc_int), arb(nc_int)
                rows: list[dict[str, Any]] = []
                for nf_i in nf_list:
                    nf_m, nf_a = mp.mpf(nf_i), arb(nf_i)
                    # Standard a = alpha_s/pi normalization: b0 = (11 Nc - 2 nf)/12, b1 = [34 Nc^3 - (13 Nc^2 - 3) nf]/(48 Nc)
                    b0_m = (11 * nc_m - 2 * nf_m) / 12
                    b0_a = (11 * nc_a - 2 * nf_a) / 12
                    b1_m = (34 * nc_m**3 - (13 * nc_m**2 - 3) * nf_m) / (48 * nc_m)
                    b1_a = (34 * nc_a**3 - (13 * nc_a**2 - 3) * nf_a) / (48 * nc_a)
                    if b0_m > 0 and b1_m > 0:
                        regime = "asymptotically_free_confining"
                    elif b0_m > 0 and b1_m < 0:
                        regime = "banks_zaks_conformal_window"
                    else:
                        regime = "ir_free_loss_of_asymptotic_freedom"
                    entry: dict[str, Any] = {
                        "N_c": nc_int,
                        "n_f": nf_i,
                        "b0_api_85dps": record(f"{prefix}_nf{nf_i}_b0", b0_m, b0_a),
                        "b1_api_85dps": record(f"{prefix}_nf{nf_i}_b1", b1_m, b1_a),
                        "regime": regime,
                    }
                    if regime == "banks_zaks_conformal_window":
                        as_star_m = -pi_m * b0_m / b1_m
                        as_star_a = -pi_a * b0_a / b1_a
                        entry["alpha_s_IR_fixed_point_2L_85dps"] = record(
                            f"{prefix}_nf{nf_i}_alpha_star", as_star_m, as_star_a
                        )
                    rows.append(entry)
                return rows

            su3_window = build_conformal_window(3, [0, 3, 4, 5, 6, 8, 9, 12, 16, 17], "su3")
            su7_window = build_conformal_window(7, [0, 6, 18, 19, 28, 38, 39], "su7")

            # Record upstream anchors BEFORE the dual-engine verification loop
            q0_s = record("q0", q0_m, q0_a)
            as_MZ_s = record("alpha_s_MZ", as_MZ_m, as_MZ_a)
            as_mt6_s = record("alpha_s_mt_nf6", a_mt6_m * pi_m, a_mt6_a * pi_a)
            as_mb4_s = record("alpha_s_mb_nf4", a_mb4_m * pi_m, a_mb4_a * pi_a)
            as_mc3_s = record("alpha_s_mc_nf3", a_mc3_m * pi_m, a_mc3_a * pi_a)

            # Dual-engine FLINT vs mpmath check across ALL recorded quantities
            max_rel_diff = mp.mpf(0)
            max_rel_rad = mp.mpf(0)
            worst_diff_key = "none"
            worst_rad_key = "none"
            for name, val_m, val_a in certified_pairs:
                a_mid = mp_from_arb(val_a)
                denom = abs(val_m) if abs(val_m) > mp.mpf("1e-30") else one_m
                rdiff = abs(val_m - a_mid) / denom
                rrad = arb_rel_radius(val_a)
                if rdiff > max_rel_diff:
                    max_rel_diff = rdiff
                    worst_diff_key = name
                if rrad > max_rel_rad:
                    max_rel_rad = rrad
                    worst_rad_key = name

            # Pure structural/mathematical monotonicity checks (zero experimental gating!)
            ladder_vals = [saved_as[spec[0]][0] for spec in ladder_specs]
            strict_monotonic_running = all(
                ladder_vals[i] > ladder_vals[i + 1] for i in range(len(ladder_vals) - 1)
            )
            lambda_hierarchy_ok = bool(lam5_MZ_m < lam4_m < lam3_m and lam5_rg_invariance_rel_err < mp.mpf("1e-100"))
            structural_ok = strict_monotonic_running and lambda_hierarchy_ok

            wb = WitnessBuilder(
                "qcd-asymptotic-freedom-and-tev-running",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Certified 120/115/85-dps dual FLINT+mpmath + SymPy witness for "
                "QOU.MassTheory.QCDAsymptoticFreedomCasimirWindowAndTeVRunningBridge: "
                "complete 4-decade 4-loop QCD running ladder (M_tau = 1.777 GeV -> 2000 GeV LHC), "
                "exact 4-loop Lambda_MSbar^(5,4,3) (0 quadrature calls), and Gross-Wilczek-Politzer / "
                "Caswell-Jones / Banks-Zaks conformal windows for SU(3) and SU(7)_dark "
                "(selected='none', fitted_parameters=0, fake_retirements=0, 0 measurement-based gates)."
            )

            wb.add_data(
                "policy_and_governance",
                {
                    "fitted_parameters": 0,
                    "selected": "none",
                    "q0Anchor": "proton",
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "quadrature_calls": 0,
                    "raw_float64_count": 0,
                    "flint_dps": FLINT_DPS,
                    "work_dps_mpmath": WORK_DPS,
                    "output_dps": OUT_DPS,
                    "lean_module": "QOU.MassTheory.QCDAsymptoticFreedomCasimirWindowAndTeVRunningBridge",
                    "upstream_continuity": ["#21770", "#21900", "#21967", "#21981"],
                },
            )
            wb.add_data("sympy_stage_t2_certifications", sym_checks)
            wb.add_data(
                "upstream_anchors_85dps",
                {
                    "q0_85dps": q0_s,
                    "alpha_s_MZ_21900_85dps": as_MZ_s,
                    "alpha_s_mt_nf6_85dps": as_mt6_s,
                    "alpha_s_mb_nf4_85dps": as_mb4_s,
                    "alpha_s_mc_nf3_85dps": as_mc3_s,
                },
            )
            wb.add_data("pillar1_4decade_running_ladder", ladder_out)
            wb.add_data("pillar2_exact_4loop_lambda_msbar", lambda_out)
            wb.add_data(
                "pillar3_banks_zaks_conformal_windows",
                {
                    "su3_asymptotic_freedom_max_nf": 16,
                    "su3_banks_zaks_window_nf_range": [9, 16],
                    "su7_dark_asymptotic_freedom_max_nf": 38,
                    "su7_dark_banks_zaks_window_nf_range": [19, 38],
                    "su3_table": su3_window,
                    "su7_dark_table": su7_window,
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(certified_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_short(max_rel_diff, 12),
                    "worst_diff_quantity": worst_diff_key,
                    "max_flint_arb_rel_radius": fmt_short(max_rel_rad, 12),
                    "worst_rad_quantity": worst_rad_key,
                },
            )
            wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

            wb.add_assertion(
                name="sympy_stage_t2_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all 3 algebraic sections of QCDAsymptoticFreedomCasimirWindowAndTeVRunningBridge.lean",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_short(max_rel_diff, 20),
                expected="0",
                tolerance="1e-100",
                source=f"Max FLINT vs mpmath relative diff across {len(certified_pairs)} pure derived quantities",
            )
            wb.add_assertion(
                name="flint_arb_ball_radius_tight",
                computed=fmt_short(max_rel_rad, 20),
                expected="0",
                tolerance="1e-105",
                source=f"Max FLINT Arb relative ball radius across {len(certified_pairs)} pure derived quantities",
            )
            wb.add_assertion(
                name="asymptotic_freedom_monotonicity_and_lambda_rg_invariance",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="Strict monotone decrease of alpha_s(mu) from 1.777 GeV to 2000 GeV, Lambda^(5) < Lambda^(4) < Lambda^(3), and Lambda^(5) RG invariance < 1e-100",
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            print(f"SymPy defects: {sym_total_defects} {sym_checks}")
            print(
                f"Dual-certified {len(certified_pairs)} quantities: "
                f"max_diff={fmt_short(max_rel_diff, 6)} ({worst_diff_key}), "
                f"max_rad={fmt_short(max_rel_rad, 6)} ({worst_rad_key}), allPassed={all_ok}"
            )
            print("4-Decade QCD Running Ladder:")
            for r in ladder_out:
                pull = f" | pull={r['pull_sigma']}s ({r['benchmark_source']})" if "pull_sigma" in r else ""
                print(
                    f"  {r['scale_id']:22s} (mu={r['mu_GeV']:7s} GeV, nf={r['n_f']}): "
                    f"alpha_s={r['alpha_s_4L_85dps'][:9]}{pull}"
                )
            print(
                f"Lambda_MSbar (4L exact): "
                f"nf=5: {lambda_out['Lambda_MSbar_nf5_MeV_85dps'][:8]} MeV ({lambda_out['Lambda_nf5_pull_vs_PDG2024_sigma']}s, RG_inv={lambda_out['Lambda_nf5_RG_invariance_rel_err']}) | "
                f"nf=4: {lambda_out['Lambda_MSbar_nf4_MeV_85dps'][:8]} MeV ({lambda_out['Lambda_nf4_pull_vs_PDG2024_sigma']}s) | "
                f"nf=3: {lambda_out['Lambda_MSbar_nf3_MeV_85dps'][:8]} MeV ({lambda_out['Lambda_nf3_pull_vs_PDG2024_sigma']}s)"
            )

            if not args.dry_run:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": q0_s,
                        "q0AnchorReason": "evaluates proton-anchored q0 via qou_substrate.constants.q_at(WORK_DPS)",
                    }
                )
                print(f"Saved witness: {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
