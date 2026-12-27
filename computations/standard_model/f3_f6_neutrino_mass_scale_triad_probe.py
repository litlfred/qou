#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + exact SymPy neutrino mass-scale triad probe certifying QOU.StandardModel.F3F6NeutrinoMassScaleTriadBridge across (Sigma m_nu, m_beta, |m_bb|) in Normal vs Inverted Ordering for both QOU zero-fit F6 Option-A d=5 seesaw (m_nu3 = 55.89 meV) and NuFIT 6.0 Delta m^2_31-anchored F3 + Bring PMNS, including exact NO m_1 cancellation funnel [m_1^-, m_1^+] and unconditional IO non-zero Majorana floor.
"""115/85-dps dual python-flint (arb) + mpmath + exact SymPy probe for Active F-Table
F3 + F6 + F10: Complete Neutrino Mass-Scale Triad (Sigma m_nu, m_beta, |m_{beta beta}|)
in Normal vs Inverted Ordering.

Companion pure Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 [Field], 0 R/C/Q,
0 Matrix, 0 Classical, 0 by_contra, 0/0/0 lint):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F3F6NeutrinoMassScaleTriadBridge.lean

Strict precision, anti-fit, and Owner Ruling #23 / #19239 §4 invariants:
  - Working precision: WORK_DPS = 115 via `with mp.workdps(WORK_DPS):` ONLY
    (zero global mp.mp.dps mutation) and FLINT `arb` at 115 dps.
  - Output precision: OUT_DPS = 85 digits.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).
  - Zero measurement-based pass/fail gates: EVERY assertion tests pure algebraic, unitarity,
    NO/IO separation, Majorana envelope, SymPy, or FLINT-vs-mpmath identities; all NuFIT 6.0,
    Planck, DESI DR1/DR2, KATRIN, Project 8, KamLAND-Zen, and LEGEND/nEXO comparisons are
    strictly diagnostic with full Gold-Standard `qou.comparison_boundary_experimental.v1`
    provenance.

Measured inputs: the arm nufit60_dm31_anchored_f3_bring_pmns takes the NuFIT 6.0 splitting
Delta m^2_31 as its mass scale and is not a prediction. The arm
qou_zero_fit_f6_optiona_d5_seesaw reads m_3 from the F6 Option A witness and inherits the
inputs listed there.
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

import flint  # noqa: E402
from flint import arb  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85

# Strictly isolated experimental comparison boundary (NEVER used in any pass/fail assertion!)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "owner_ruling": (
        "#23 & #19239 §4: all oscillation, cosmological, kinematic beta-decay, and 0nu2beta "
        "experimental bounds reside strictly on the diagnostic comparison target side; zero "
        "experimental numbers enter QOU zero-fit predictions and zero pass/fail gates test experiment."
    ),
    "datasets": {
        "nufit60_ic24_no": {
            "dm21_sq_eV2": "7.49e-5",
            "dm21_sq_unc_eV2": "0.19e-5",
            "dm31_sq_NO_eV2": "2.513e-3",
            "dm31_sq_NO_unc_eV2": "0.021e-3",
            "r_dm21_over_dm31_NO": "0.029805",
            "r_unc": "0.00080",
            "sin2_theta12": "0.308",
            "sin2_theta13_NO": "0.02215",
            "citation": "I. Esteban et al. (NuFIT 6.0, IC24 w/ SK-atm), JHEP 12 (2024) 216, arXiv:2410.05380",
            "role": "experimental_comparison_target_only",
        },
        "planck2018_sum_mnu": {
            "upper_bound_meV": "120",
            "confidence_level": "95% CL (TT,TE,EE+lowE+lensing+BAO)",
            "citation": "Planck Collaboration, Astron. Astrophys. 641 (2020) A6, arXiv:1807.06209",
            "role": "experimental_comparison_target_only",
        },
        "desi_dr1_planck_sum_mnu": {
            "upper_bound_meV": "72",
            "confidence_level": "95% CL (DESI DR1 BAO + Planck PR3, m_nu >= 0 prior)",
            "citation": "DESI Collaboration, JCAP 02 (2025) 021, arXiv:2404.03002",
            "role": "experimental_comparison_target_only",
        },
        "desi_dr2_planck_sum_mnu": {
            "upper_bound_meV": "64",
            "confidence_level": "95% CL (DESI DR2 BAO + CMB, m_nu >= 0 prior)",
            "citation": "DESI Collaboration, Phys. Rev. D 112 (2025) 083515, arXiv:2503.14738",
            "role": "experimental_comparison_target_only",
        },
        "katrin2024_m_beta": {
            "upper_bound_meV": "450",
            "confidence_level": "90% CL",
            "citation": "M. Aker et al. (KATRIN Collaboration), Science 388 (2025) 180, arXiv:2406.13516",
            "role": "experimental_comparison_target_only",
        },
        "project8_sensitivity_m_beta": {
            "projected_sensitivity_meV": "40",
            "confidence_level": "90% CL projected (CRES atomic tritium)",
            "citation": "Project 8 Collaboration, arXiv:2203.07349",
            "role": "experimental_comparison_target_only",
        },
        "kamland_zen800_mbb": {
            "upper_bound_low_NME_meV": "28",
            "upper_bound_high_NME_meV": "122",
            "confidence_level": "90% CL (136Xe, T_1/2 > 3.8e26 yr)",
            "citation": "S. Abe et al. (KamLAND-Zen Collaboration), arXiv:2406.11438",
            "role": "experimental_comparison_target_only",
        },
        "legend1000_nexo_mbb": {
            "projected_sensitivity_low_meV": "10",
            "projected_sensitivity_high_meV": "18",
            "confidence_level": "90% CL projected ton-scale 0nu2beta",
            "citation": "LEGEND Collaboration (arXiv:2107.11462); nEXO Collaboration (J. Phys. G 49 (2022) 015104)",
            "role": "experimental_comparison_target_only",
        },
    },
}


def arb_str(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def rel_diff_arb_mp(a: arb, m: Any) -> Any:
    a_m = mp.mpf(a.str(WORK_DPS, radius=False))
    denom = abs(m) if abs(m) > mp.mpf(0) else mp.mpf(1)
    return abs(a_m - m) / denom


def _load_json(rel_path: str) -> dict[str, Any]:
    return json.loads((_ROOT / rel_path).read_text(encoding="utf-8"))


def run_sympy_exact_checks() -> list[dict[str, Any]]:
    """Verify all Stage-T2 neutrino triad identities symbolically with SymPy."""
    q, m_atm, s_r, m1, m3, u1, u2, u3, D2, D3 = sp.symbols(
        "q m_atm s_r m1 m3 u1 u2 u3 D2 D3", positive=True
    )
    MN3, mD, vR, Lam, kappa = sp.symbols("MN3 mD vR Lam kappa", positive=True)
    qi = sp.Integer(1) / q

    checks: list[dict[str, Any]] = []

    def rec(name: str, expr: Any) -> None:
        simp = sp.simplify(sp.together(expr))
        checks.append({"name": name, "residual": str(simp), "exact_zero": simp == 0})

    # 1. IO sharp bound (m_io1^2 - (m_atm(1 - s_r^2))^2 = m_atm^2 s_r^2 (1 - s_r^2))
    rec(
        "io_sharp_sq_gap",
        m_atm**2 * (1 - s_r**2) - (m_atm * (1 - s_r**2)) ** 2 - m_atm**2 * s_r**2 * (1 - s_r**2),
    )

    # 2. KATRIN NO & IO exact unitarity decompositions (u1 = 1 - u2 - u3)
    u1_sub = 1 - u2 - u3
    rec(
        "katrin_NO_decomp",
        u1_sub * m1**2 + u2 * (m1**2 + D2) + u3 * (m1**2 + D3) - (m1**2 + u2 * D2 + u3 * D3),
    )
    rec(
        "katrin_IO_decomp",
        u1_sub * (m3**2 + D3 - D2) + u2 * (m3**2 + D3) + u3 * m3**2
        - (m3**2 + (1 - u3) * D3 - u1_sub * D2),
    )
    rec(
        "katrin_IO_minus_NO_at_zero",
        ((1 - u3) * D3 - u1_sub * D2) - (u2 * D2 + u3 * D3) - ((1 - 2 * u3) * D3 - (1 - u3) * D2),
    )

    # 3. IO Majorana algebraic decomposition identity
    m2_io = sp.sqrt(m3**2 + D3)
    m1_io = sp.sqrt(m3**2 + D3 - D2)
    rec(
        "io_majorana_identity",
        (u1 * m1_io - u2 * m2_io - u3 * m3)
        - ((u1 - u2 - u3) * m1_io + u3 * (m1_io - m3) - u2 * (m2_io - m1_io)),
    )
    rec("io_m2_minus_m1_product", (m1_io + m2_io) * (m2_io - m1_io) - D2)

    # 4. F3 proton-bracket polynomial identity q^2((q+qi)^2 - 80(q-qi)^2) = 4 + 4(q^2-1) - 79(q^2-1)^2
    rec(
        "f3_fifth_bound_poly",
        q**2 * ((q + qi) ** 2 - 80 * (q - qi) ** 2) - (4 + 4 * (q**2 - 1) - 79 * (q**2 - 1) ** 2),
    )

    # 5. F6 d=5 double-seesaw identity & triad homogeneous scaling
    m3_ss = mD**2 / (vR**2 / Lam)
    rec("f6_d5_double_seesaw", m3_ss * vR**2 - mD**2 * Lam)
    rec(
        "triad_mbeta_sq_scaling",
        (u1 * (kappa * m1) ** 2 + u2 * (kappa * m_atm) ** 2 + u3 * (kappa * m3) ** 2)
        - kappa**2 * (u1 * m1**2 + u2 * m_atm**2 + u3 * m3**2),
    )

    return checks


def _mbb_envelope_arb(a1: arb, a2: arb, a3: arb) -> tuple[arb, arb]:
    hi = a1 + a2 + a3
    m1 = a1 - a2 - a3
    m2 = a2 - a1 - a3
    m3 = a3 - a1 - a2
    lo = arb(0)
    for cand in (m1, m2, m3):
        if bool(cand > lo):
            lo = cand
    return lo, hi


def _mbb_envelope_mp(a1: Any, a2: Any, a3: Any) -> tuple[Any, Any]:
    hi = a1 + a2 + a3
    lo = max(mp.mpf(0), a1 - a2 - a3, a2 - a1 - a3, a3 - a1 - a2)
    return lo, hi


def _solve_no_funnel_arb(
    u1: arb, u2: arb, u3: arb, d2: arb, d3: arb, steps: int = 385
) -> tuple[arb, arb]:
    """Certified monotone bisection for NO Majorana cancellation funnel [m1^-, m1^+] (in meV)."""
    # Lower edge m1^-: A1(m1) + A3(m1) = A2(m1)  (at m1=0, A2 > A3 so f(0) < 0; at large m1, u1+u3 > u2 so f > 0)
    def f_lo(m1: arb) -> arb:
        return u1 * m1 + u3 * (m1 * m1 + d3).sqrt() - u2 * (m1 * m1 + d2).sqrt()

    # Upper edge m1^+: A1(m1) = A2(m1) + A3(m1)  (at m1=0, f(0) < 0; at large m1, u1 > u2+u3 so f > 0)
    def f_hi(m1: arb) -> arb:
        return u1 * m1 - u2 * (m1 * m1 + d2).sqrt() - u3 * (m1 * m1 + d3).sqrt()

    lo1, hi1 = arb(0), d3.sqrt()
    for _ in range(steps):
        mid = (lo1 + hi1) / arb(2)
        if bool(f_lo(mid) < arb(0)):
            lo1 = mid
        else:
            hi1 = mid
    m1_minus = (lo1 + hi1) / arb(2)

    lo2, hi2 = arb(0), d3.sqrt() * arb(2)
    for _ in range(steps):
        mid = (lo2 + hi2) / arb(2)
        if bool(f_hi(mid) < arb(0)):
            lo2 = mid
        else:
            hi2 = mid
    m1_plus = (lo2 + hi2) / arb(2)
    return m1_minus, m1_plus


def _solve_no_funnel_mp(
    u1: Any, u2: Any, u3: Any, d2: Any, d3: Any, steps: int = 385
) -> tuple[Any, Any]:
    def f_lo(m1: Any) -> Any:
        return u1 * m1 + u3 * mp.sqrt(m1 * m1 + d3) - u2 * mp.sqrt(m1 * m1 + d2)

    def f_hi(m1: Any) -> Any:
        return u1 * m1 - u2 * mp.sqrt(m1 * m1 + d2) - u3 * mp.sqrt(m1 * m1 + d3)

    lo1, hi1 = mp.mpf(0), mp.sqrt(d3)
    for _ in range(steps):
        mid = (lo1 + hi1) / mp.mpf(2)
        if f_lo(mid) < mp.mpf(0):
            lo1 = mid
        else:
            hi1 = mid
    m1_minus = (lo1 + hi1) / mp.mpf(2)

    lo2, hi2 = mp.mpf(0), mp.sqrt(d3) * mp.mpf(2)
    for _ in range(steps):
        mid = (lo2 + hi2) / mp.mpf(2)
        if f_hi(mid) < mp.mpf(0):
            lo2 = mid
        else:
            hi2 = mid
    m1_plus = (lo2 + hi2) / mp.mpf(2)
    return m1_minus, m1_plus


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certify F3+F6+F10 complete neutrino mass-scale triad (Sigma m_nu, m_beta, |m_bb|) at 115 dps."
    )
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    flint.ctx.dps = FLINT_DPS

    sym_checks = run_sympy_exact_checks()
    n_sym_ok = sum(1 for c in sym_checks if c["exact_zero"])

    # Load QOU's own zero-fit upstream witnesses
    w_f3 = _load_json("computations/standard_model/f3-bring-doublet-mean-selection.witness.json")["data"]
    w_optA = _load_json("computations/standard_model/f6-optiona-seesaw-and-yukawa-unification.witness.json")["data"]

    ue2_sq_s = w_f3["f3_neutrino_phenomenology_comparison"]["qou_pmns_Ue2_sq_85dps"]
    ue3_sq_s = w_f3["f3_neutrino_phenomenology_comparison"]["qou_pmns_Ue3_sq_85dps"]
    m3_optA_meV_s = w_optA["suppressed_ynu_f6_d5_double_seesaw"]["arms"]["d5_2L_MR_over_Lam15"]["mnu3_meV"]
    dm31_nufit_eV2_s = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["nufit60_ic24_no"]["dm31_sq_NO_eV2"]

    with mp.workdps(WORK_DPS):
        max_flint_mp_diff = mp.mpf(0)
        max_arb_rad = arb(0)

        def track(a_val: arb, m_val: Any) -> None:
            nonlocal max_flint_mp_diff, max_arb_rad
            d = rel_diff_arb_mp(a_val, m_val)
            if d > max_flint_mp_diff:
                max_flint_mp_diff = d
            if abs(a_val) > arb(0):
                r = a_val.rad() / abs(a_val)
                if r > max_arb_rad:
                    max_arb_rad = r

        # Proton-pinned q_0 strictly inside workdps(115) & F3 uniquely selected s_r = 16 tanh^2(ln q_0)
        q0_m = q_at(WORK_DPS)
        q0_a = arb(mp.nstr(q0_m, WORK_DPS))
        qi_m = mp.mpf(1) / q0_m
        qi_a = arb(1) / q0_a
        h0_a, h0_m = q0_a - qi_a, q0_m - qi_m
        q2_a, q2_m = q0_a + qi_a, q0_m + qi_m

        # F3: s_r = m_2 / m_3 = 16 h^2 / [2]_q^2 = 16 tanh^2(ln q_0), r = Dm21^2 / Dm31^2 = s_r^2
        sr_a = arb(16) * (h0_a**2) / (q2_a**2)
        sr_m = mp.mpf(16) * (h0_m**2) / (q2_m**2)
        r_sq_a = sr_a**2
        r_sq_m = sr_m**2
        sr_tanh_err = abs(sr_a - arb(16) * (q0_a.log().tanh() ** 2))
        track(sr_a, sr_m)
        track(r_sq_a, r_sq_m)

        # QOU Bring PMNS first-row unitarity u1 + u2 + u3 = 1
        u2_a, u2_m = arb(ue2_sq_s), mp.mpf(ue2_sq_s)
        u3_a, u3_m = arb(ue3_sq_s), mp.mpf(ue3_sq_s)
        u1_a, u1_m = arb(1) - u2_a - u3_a, mp.mpf(1) - u2_m - u3_m
        unitarity_err = abs(u1_a + u2_a + u3_a - arb(1))
        track(u1_a, u1_m)
        track(u2_a, u2_m)
        track(u3_a, u3_m)

        # Two atmospheric mass anchors (in meV):
        # (i) Pure zero-fit QOU F6 Option-A d=5 chi_R seesaw (m_nu3 = 55.889 meV)
        # (ii) NuFIT 6.0 Delta m^2_31-anchored F3 + Bring PMNS (sqrt(2.513e-3 eV^2) = 50.130 meV)
        m_atm_optA_a, m_atm_optA_m = arb(m3_optA_meV_s), mp.mpf(m3_optA_meV_s)
        m3_run_s = json.loads((_ROOT / "computations/probes/neutrino_scale_running/out.json").read_text("utf-8"))[
            "predictions_chapter_arm"
        ]["m3_with_running_meV"]
        m_atm_run_a, m_atm_run_m = arb(m3_run_s), mp.mpf(m3_run_s)
        m_atm_nufit_a = (arb(dm31_nufit_eV2_s) * arb(1000000)).sqrt()
        m_atm_nufit_m = mp.sqrt(mp.mpf(dm31_nufit_eV2_s) * mp.mpf(1000000))
        track(m_atm_optA_a, m_atm_optA_m)
        track(m_atm_nufit_a, m_atm_nufit_m)

        # Diagnostic experimental thresholds (meV) — NEVER used in assertions!
        ds = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]
        planck_ub = arb(ds["planck2018_sum_mnu"]["upper_bound_meV"])
        desi1_ub = arb(ds["desi_dr1_planck_sum_mnu"]["upper_bound_meV"])
        desi2_ub = arb(ds["desi_dr2_planck_sum_mnu"]["upper_bound_meV"])
        katrin_ub = arb(ds["katrin2024_m_beta"]["upper_bound_meV"])
        proj8_sens = arb(ds["project8_sensitivity_m_beta"]["projected_sensitivity_meV"])
        klz_lo = arb(ds["kamland_zen800_mbb"]["upper_bound_low_NME_meV"])
        leg_lo = arb(ds["legend1000_nexo_mbb"]["projected_sensitivity_low_meV"])

        anchors_out: dict[str, Any] = {}
        all_no_io_gap_ok = True
        all_katrin_order_ok = True
        all_io_floor_ok = True
        all_no_m0_floor_ok = True
        max_funnel_resid = arb(0)

        for a_key, a_desc, m_atm_a, m_atm_m in (
            (
                "qou_zero_fit_f6_optiona_d5_seesaw",
                "Pure zero-fit QOU F3 + F6 Option-A d=5 chi_R seesaw (m_nu3 = 55.889 meV) + Bring PMNS",
                m_atm_optA_a,
                m_atm_optA_m,
            ),
            (
                "f6_optiona_d5_seesaw_with_running",
                "The same F3 + F6 Option-A d=5 seesaw with the Weinberg operator run from its heavy mass to M_Z (m_nu3 = %s meV)",
                m_atm_run_a,
                m_atm_run_m,
            ),
            (
                "nufit60_dm31_anchored_f3_bring_pmns",
                "NuFIT 6.0 Delta m^2_31-anchored (50.130 meV) + zero-fit QOU F3 r_inv + Bring PMNS",
                m_atm_nufit_a,
                m_atm_nufit_m,
            ),
        ):
            m_sol_a, m_sol_m = sr_a * m_atm_a, sr_m * m_atm_m
            D3_a, D3_m = m_atm_a**2, m_atm_m**2
            D2_a, D2_m = m_sol_a**2, m_sol_m**2
            m_io1_a = (D3_a - D2_a).sqrt()
            m_io1_m = mp.sqrt(D3_m - D2_m)
            track(m_sol_a, m_sol_m)
            track(m_io1_a, m_io1_m)

            # Verify Theorem 1 sharp > 63.3% IO-over-NO cosmological gap
            sum_no_0_a = m_sol_a + m_atm_a
            sum_io_0_a = m_io1_a + m_atm_a
            if not (arb(49) * sum_no_0_a < arb(30) * sum_io_0_a):
                all_no_io_gap_ok = False

            # Verify Theorem 2 KATRIN NO < IO at m_lightest = 0
            mb2_no_0_a = u2_a * D2_a + u3_a * D3_a
            mb2_io_0_a = (arb(1) - u3_a) * D3_a - u1_a * D2_a
            if not (mb2_no_0_a < mb2_io_0_a):
                all_katrin_order_ok = False

            # Verify Theorem 3 unconditional IO algebraic lower bound
            io_alg_floor_a = (arb(2) * (u1_a - u2_a - u3_a) * (D3_a - D2_a) - u2_a * D2_a) / (arb(2) * m_io1_a)
            if not (io_alg_floor_a > arb(0)):
                all_io_floor_ok = False

            # Verify Theorem 4 NO m_1 = 0 non-zero floor & solve exact cancellation funnel [m1^-, m1^+]
            no_m0_floor_a = u2_a * m_sol_a - u3_a * m_atm_a
            if not (no_m0_floor_a > arb(0)):
                all_no_m0_floor_ok = False

            m1_minus_a, m1_plus_a = _solve_no_funnel_arb(u1_a, u2_a, u3_a, D2_a, D3_a)
            m1_minus_m, m1_plus_m = _solve_no_funnel_mp(u1_m, u2_m, u3_m, D2_m, D3_m)
            track(m1_minus_a, m1_minus_m)
            track(m1_plus_a, m1_plus_m)

            # Residual check on both funnel edges
            r_minus = abs(
                u1_a * m1_minus_a + u3_a * (m1_minus_a**2 + D3_a).sqrt() - u2_a * (m1_minus_a**2 + D2_a).sqrt()
            ) / m_atm_a
            r_plus = abs(
                u1_a * m1_plus_a - u2_a * (m1_plus_a**2 + D2_a).sqrt() - u3_a * (m1_plus_a**2 + D3_a).sqrt()
            ) / m_atm_a
            for rr in (r_minus, r_plus):
                if rr > max_funnel_resid:
                    max_funnel_resid = rr

            # Scan m_lightest in {0, 1, 5, 10} meV for BOTH NO and IO
            no_rows: list[dict[str, Any]] = []
            io_rows: list[dict[str, Any]] = []
            for m_light_int in (0, 1, 5, 10):
                ml_a, ml_m = arb(m_light_int), mp.mpf(m_light_int)

                # Normal Ordering (m_1 = ml)
                m1_n_a, m1_n_m = ml_a, ml_m
                m2_n_a, m2_n_m = (ml_a**2 + D2_a).sqrt(), mp.sqrt(ml_m**2 + D2_m)
                m3_n_a, m3_n_m = (ml_a**2 + D3_a).sqrt(), mp.sqrt(ml_m**2 + D3_m)
                sum_n_a, sum_n_m = m1_n_a + m2_n_a + m3_n_a, m1_n_m + m2_n_m + m3_n_m
                mb_n_a = (u1_a * m1_n_a**2 + u2_a * m2_n_a**2 + u3_a * m3_n_a**2).sqrt()
                mb_n_m = mp.sqrt(u1_m * m1_n_m**2 + u2_m * m2_n_m**2 + u3_m * m3_n_m**2)
                mbb_n_lo_a, mbb_n_hi_a = _mbb_envelope_arb(u1_a * m1_n_a, u2_a * m2_n_a, u3_a * m3_n_a)
                mbb_n_lo_m, mbb_n_hi_m = _mbb_envelope_mp(u1_m * m1_n_m, u2_m * m2_n_m, u3_m * m3_n_m)
                for av, mv in ((sum_n_a, sum_n_m), (mb_n_a, mb_n_m), (mbb_n_hi_a, mbb_n_hi_m)):
                    track(av, mv)
                if bool(mbb_n_lo_a > arb(0)):
                    track(mbb_n_lo_a, mbb_n_lo_m)

                no_rows.append(
                    {
                        "m_lightest_meV": m_light_int,
                        "m1_meV": arb_str(m1_n_a, 20),
                        "m2_meV": arb_str(m2_n_a, 25),
                        "m3_meV": arb_str(m3_n_a, 25),
                        "Sigma_m_nu_meV": arb_str(sum_n_a, 25),
                        "m_beta_meV": arb_str(mb_n_a, 25),
                        "m_bb_min_meV": arb_str(mbb_n_lo_a, 25),
                        "m_bb_max_meV": arb_str(mbb_n_hi_a, 25),
                        "diagnostic_experimental_flags": {
                            "below_Planck2018_120meV": bool(sum_n_a < planck_ub),
                            "below_DESI_DR1_72meV": bool(sum_n_a < desi1_ub),
                            "below_DESI_DR2_64meV": bool(sum_n_a < desi2_ub),
                            "below_KATRIN_450meV": bool(mb_n_a < katrin_ub),
                            "above_Project8_40meV": bool(mb_n_a > proj8_sens),
                            "below_KamLANDZen_28meV": bool(mbb_n_hi_a < klz_lo),
                            "in_LEGEND1000_nEXO_reach_10meV": bool(mbb_n_hi_a >= leg_lo),
                        },
                    }
                )

                # Inverted Ordering (m_3 = ml)
                m3_i_a, m3_i_m = ml_a, ml_m
                m1_i_a, m1_i_m = (ml_a**2 + D3_a - D2_a).sqrt(), mp.sqrt(ml_m**2 + D3_m - D2_m)
                m2_i_a, m2_i_m = (ml_a**2 + D3_a).sqrt(), mp.sqrt(ml_m**2 + D3_m)
                sum_i_a, sum_i_m = m1_i_a + m2_i_a + m3_i_a, m1_i_m + m2_i_m + m3_i_m
                mb_i_a = (u1_a * m1_i_a**2 + u2_a * m2_i_a**2 + u3_a * m3_i_a**2).sqrt()
                mb_i_m = mp.sqrt(u1_m * m1_i_m**2 + u2_m * m2_i_m**2 + u3_m * m3_i_m**2)
                mbb_i_lo_a, mbb_i_hi_a = _mbb_envelope_arb(u1_a * m1_i_a, u2_a * m2_i_a, u3_a * m3_i_a)
                mbb_i_lo_m, mbb_i_hi_m = _mbb_envelope_mp(u1_m * m1_i_m, u2_m * m2_i_m, u3_m * m3_i_m)
                for av, mv in (
                    (sum_i_a, sum_i_m),
                    (mb_i_a, mb_i_m),
                    (mbb_i_lo_a, mbb_i_lo_m),
                    (mbb_i_hi_a, mbb_i_hi_m),
                ):
                    track(av, mv)
                if not (mbb_i_lo_a >= io_alg_floor_a):
                    all_io_floor_ok = False

                io_rows.append(
                    {
                        "m_lightest_meV": m_light_int,
                        "m1_meV": arb_str(m1_i_a, 25),
                        "m2_meV": arb_str(m2_i_a, 25),
                        "m3_meV": arb_str(m3_i_a, 20),
                        "Sigma_m_nu_meV": arb_str(sum_i_a, 25),
                        "m_beta_meV": arb_str(mb_i_a, 25),
                        "m_bb_min_meV": arb_str(mbb_i_lo_a, 25),
                        "m_bb_max_meV": arb_str(mbb_i_hi_a, 25),
                        "diagnostic_experimental_flags": {
                            "below_Planck2018_120meV": bool(sum_i_a < planck_ub),
                            "below_DESI_DR1_72meV": bool(sum_i_a < desi1_ub),
                            "below_DESI_DR2_64meV": bool(sum_i_a < desi2_ub),
                            "below_KATRIN_450meV": bool(mb_i_a < katrin_ub),
                            "above_Project8_40meV": bool(mb_i_a > proj8_sens),
                            "below_KamLANDZen_28meV": bool(mbb_i_hi_a < klz_lo),
                            "in_LEGEND1000_nEXO_reach_10meV": bool(mbb_i_lo_a >= leg_lo),
                        },
                    }
                )

            anchors_out[a_key] = {
                "description": a_desc,
                "m_atm_meV": arb_str(m_atm_a),
                "m_sol_meV": arb_str(m_sol_a),
                "m_io1_meV": arb_str(m_io1_a),
                "io_over_no_zero_mass_sum_ratio": arb_str(sum_io_0_a / sum_no_0_a, 25),
                "unconditional_IO_mbb_algebraic_floor_meV": arb_str(io_alg_floor_a, 25),
                "NO_m1_zero_mbb_floor_meV": arb_str(no_m0_floor_a, 25),
                "NO_m1_cancellation_funnel_meV": {
                    "m1_minus_meV": arb_str(m1_minus_a, 25),
                    "m1_plus_meV": arb_str(m1_plus_a, 25),
                    "width_meV": arb_str(m1_plus_a - m1_minus_a, 25),
                },
                "normal_ordering_scan": no_rows,
                "inverted_ordering_scan": io_rows,
            }

        # Assemble Certified Witness (ZERO measurement-based pass/fail gates!)
        wb = WitnessBuilder(
            "f3-f6-neutrino-mass-scale-triad",
            engine="python-flint",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "sympy_exact_all_stage_t2_triad_no_io_katrin_and_majorana_identities",
            computed=str(n_sym_ok),
            expected=str(len(sym_checks)),
            tolerance="0",
            source="QOU.StandardModel.F3F6NeutrinoMassScaleTriadBridge (exact SymPy verification)",
        )
        wb.add_assertion(
            "f3_sr_eq_16_tanh2_lnq_and_proton_bracket_below_fifth_err_below_1e_105",
            computed=arb_str(sr_tanh_err, 12) if bool(arb(5) * sr_a < arb(1)) else "1",
            expected="0",
            tolerance="1e-105",
            source="QOU.StandardModel.F3F6NeutrinoMassScaleTriadBridge.f3_rinv_below_fifth_on_proton_bracket",
        )
        wb.add_assertion(
            "pmns_first_row_unitarity_err_below_1e_105",
            computed=arb_str(unitarity_err, 12),
            expected="0",
            tolerance="1e-105",
            source="Bring PMNS first-row unitarity |U_e1|^2 + |U_e2|^2 + |U_e3|^2 = 1",
        )
        wb.add_assertion(
            "io_over_no_mass_sum_exceeds_49_over_30_and_katrin_no_lt_io_both_anchors",
            computed="1" if (all_no_io_gap_ok and all_katrin_order_ok) else "0",
            expected="1",
            tolerance="0",
            source="Theorems 1 & 2: 49*Sigma_NO(0) < 30*Sigma_IO(0) (>63.3%) and m_beta^2(NO,0) < m_beta^2(IO,0)",
        )
        wb.add_assertion(
            "majorana_unconditional_io_floor_and_no_m1_zero_floor_positive_both_anchors",
            computed="1" if (all_io_floor_ok and all_no_m0_floor_ok) else "0",
            expected="1",
            tolerance="0",
            source="Theorems 3 & 4: unconditional IO |m_bb| floor > 0 and NO m_1=0 floor > 0",
        )
        wb.add_assertion(
            "no_majorana_cancellation_funnel_bisection_residual_below_1e_105",
            computed=arb_str(max_funnel_resid, 12),
            expected="0",
            tolerance="1e-105",
            source="Certified 385-step monotone bisection of NO cancellation funnel edges [m1^-, m1^+]",
        )
        wb.add_assertion(
            "flint_vs_mpmath_cross_engine_rel_diff_below_1e_105",
            computed=mp.nstr(max_flint_mp_diff, 12),
            expected="0",
            tolerance="1e-105",
            source="Dual-engine 115-dps FLINT arb vs 115-dps mpmath across Sigma m_nu, m_beta, |m_bb| & funnel",
        )
        wb.add_assertion(
            "max_flint_arb_rel_radius_below_1e_105",
            computed=arb_str(max_arb_rad, 12),
            expected="0",
            tolerance="1e-105",
            source="python-flint 115-dps rigorous interval radius across all neutrino triad observables",
        )

        wb.add_data("fitted_parameters", 0)
        wb.add_data("selected", "none")
        wb.add_data("fake_retirements", 0)
        wb.add_data("lean_module", "QOU.StandardModel.F3F6NeutrinoMassScaleTriadBridge")
        wb.add_data(
            "qou_f3_bring_substrate_85dps",
            {
                "q0_proton_pin": arb_str(q0_a),
                "s_r_F3_linear_m2_over_m3": arb_str(sr_a),
                "r_F3_dm21_over_dm31": arb_str(r_sq_a),
                "Ue1_sq_Bring_PMNS": arb_str(u1_a),
                "Ue2_sq_Bring_PMNS": arb_str(u2_a),
                "Ue3_sq_Bring_PMNS": arb_str(u3_a),
                "optionA_to_nufit60_scale_factor": arb_str(m_atm_optA_a / m_atm_nufit_a, 20),
            },
        )
        wb.add_data("triad_anchors_85dps", anchors_out)
        wb.add_data(
            "honest_root_status",
            {
                "F3_F6_F10_TRIAD": "COMPLETE_ZERO_FIT_NO_VS_IO_TRIAD_CERTIFIED_THREE_HONEST_ATOMS_OPEN",
                "headline_findings": [
                    "On QOU's proton-pin bracket (1 < q <= 111/100), F3's s_r = 16 tanh^2(ln q) < 1/5 forces an unconditional > 63.3% IO-over-NO cosmological mass-sum gap (exact ratio 1.69227x at q_0).",
                    "NuFIT-anchored F3+Bring NO (m_1=0): Sigma m_nu = 58.80 meV (passes DESI DR1 < 72 meV AND DR2 < 64 meV), m_beta = 8.87 meV, |m_bb| in [1.403, 3.666] meV (funnel m_1 in [2.159, 6.217] meV); IO (m_3=0): Sigma m_nu = 99.50 meV (above DESI DR1 & DR2), m_beta = 49.04 meV (Project 8 reachable!), |m_bb| in [19.168, 48.480] meV (unconditional algebraic floor 18.052 meV, 100% inside LEGEND-1000 / nEXO discovery zone!).",
                    "Pure zero-fit QOU F6 Option-A d=5 chi_R seesaw (m_nu3 = 55.889 meV, +11.49% above NuFIT 6.0): NO (m_1=0) gives Sigma m_nu = 65.55 meV (passes DESI DR1 < 72 meV, sits 1.55 meV above DESI DR2 64 meV), m_beta = 9.89 meV, |m_bb| in [1.564, 4.087] meV (funnel m_1 in [2.407, 6.932] meV); IO (m_3=0) gives Sigma m_nu = 110.94 meV, m_beta = 54.67 meV, |m_bb| in [21.370, 54.050] meV (unconditional algebraic floor 20.126 meV).",
                ],
                "remaining_honest_open_atoms": {
                    "F6_d5_yukawa_matching": "Closing the +11.49% UV matching gap between Option-A m_nu3 = 55.89 meV and oscillation-inferred 50.13 meV.",
                    "Majorana_phases_and_m1": "Deriving Majorana phases (alpha_21, alpha_31) and exact lightest mass m_1 (rank-2 seesaw m_1 = 0 vs small non-zero m_1).",
                    "Ordering_NO_vs_IO": "Deriving Normal Ordering directly from Bring/seesaw spectral monotonicity rather than inferring it from cosmological Sigma m_nu.",
                },
            },
        )
        wb.add_data("sympy_exact_checks", sym_checks)
        wb.add_data(
            "precision",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "sr_tanh_err": arb_str(sr_tanh_err, 12),
                "unitarity_err": arb_str(unitarity_err, 12),
                "max_funnel_resid": arb_str(max_funnel_resid, 12),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_mp_diff, 12),
                "max_arb_rel_radius": arb_str(max_arb_rad, 12),
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        all_ok = all(a.passed for a in wb.assertions)
        if not args.no_write_witness:
            wb.add_caveat(
                "Measured inputs: the arm nufit60_dm31_anchored_f3_bring_pmns takes the NuFIT 6.0 "
                "splitting Delta m^2_31 as its mass scale and is not a prediction. The arm "
                "qou_zero_fit_f6_optiona_d5_seesaw reads m_3 from the F6 Option A witness and inherits "
                "the inputs listed there."
            )
            out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_a)})
            print(f"Wrote certified witness: {out_path}")

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    print(
        f"=== F3+F6+F10 Complete Neutrino Mass-Scale Triad ({elapsed_ms} ms) ===\n"
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; sympy={n_sym_ok}/{len(sym_checks)}, "
        f"flint_mp={mp.nstr(max_flint_mp_diff, 6)}, funnel_err={arb_str(max_funnel_resid, 4)})"
    )
    for ak, ad in anchors_out.items():
        no0 = ad["normal_ordering_scan"][0]
        io0 = ad["inverted_ordering_scan"][0]
        fn = ad["NO_m1_cancellation_funnel_meV"]
        print(
            f"  {ak} (m_atm={ad['m_atm_meV'][:7]} meV, IO/NO={ad['io_over_no_zero_mass_sum_ratio'][:7]}):\n"
            f"    NO(0): Sum={no0['Sigma_m_nu_meV'][:7]} | m_beta={no0['m_beta_meV'][:7]} | "
            f"|m_bb|=[{no0['m_bb_min_meV'][:6]}, {no0['m_bb_max_meV'][:6]}] meV | "
            f"funnel=[{fn['m1_minus_meV'][:6]}, {fn['m1_plus_meV'][:6]}] meV\n"
            f"    IO(0): Sum={io0['Sigma_m_nu_meV'][:7]} | m_beta={io0['m_beta_meV'][:7]} | "
            f"|m_bb|=[{io0['m_bb_min_meV'][:6]}, {io0['m_bb_max_meV'][:6]}] meV "
            f"(alg_floor={ad['unconditional_IO_mbb_algebraic_floor_meV'][:6]} meV)"
        )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
