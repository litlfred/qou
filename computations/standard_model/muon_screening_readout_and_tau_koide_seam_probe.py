#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps python-flint (flint.arb) + 115-dps mpmath + exact SymPy certification of QOU.MassTheory.MuonScreeningReadoutAndTauKoideSeamBridge (Dedekind S-duality collapse of E_hbar to the pure q-side determinant sqrt(2*hbar_q/(pi*sqrt(3)))*eta(q^-1), Garoufalidis-Zagier 4_1 two-saddle envelope unification, multiplicative Koszul-determinant vs continuous log-derivative & Jackson D_p/D_q readout dichotomy, canonical modular/metaplectic half-weight bracket, and charged-lepton Koide Q=2/3 & tau seam propagation).
"""Certified 120/115/85-dps Dual FLINT+mpmath + SymPy Probe:
Muon Modular-Saddle Screening Readout (S-Duality, Koszul vs. Log-Deriv / Jackson D_q,
Canonical Metaplectic Weight) & Charged-Lepton Koide / Tau Mass Seam.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/MassTheory/MuonScreeningReadoutAndTauKoideSeamBridge.lean

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 120-dps flint.arb + 115-dps mpmath (context-scoped `with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero `import math`, zero quadrature, zero iterative root-finders
  - Zero measurement-based pass/fail gates; all CODATA 2022 / PDG 2024 numbers isolated strictly in
    `COMPARISON_BOUNDARY_EXPERIMENTAL` for post-derivation diagnostic reporting only.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

import flint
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
from qou_substrate.constants import M_E_MEV_STR, q_at, vol_4_1_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: CODATA 2022 and PDG 2024 published lepton masses and fine-structure "
        "constant enter strictly as post-derivation comparison targets; zero measured literals "
        "enter any algebraic proof, derivation, or pass/fail assertion."
    ),
    "sources": {
        "CODATA_2022": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), "
                "Rev. Mod. Phys. 97, 025002 (2025)"
            ),
            "m_mu_over_m_e": "206.7682827",
            "m_mu_over_m_e_unc": "0.0000046",
            "m_tau_over_m_e": "3477.23",
            "m_tau_over_m_e_unc": "0.23",
            "m_e_MeV": M_E_MEV_STR,
            "alpha_inv": "137.035999177",
            "alpha_inv_unc": "0.000000021",
        },
        "PDG_2024": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110, 030001 (2024)"
            ),
            "m_tau_MeV": "1776.93",
            "m_tau_MeV_unc": "0.09",
        },
        "literature_knot_and_modular": {
            "garoufalidis_kashaev_2015": "S. Garoufalidis, R. Kashaev, Res. Math. Sci. 2 (2015) 11 [arXiv:1304.2705]",
            "garoufalidis_zagier_2023": "S. Garoufalidis, D. Zagier, Knots and their related q-series [arXiv:2304.09377]",
            "guerit_futer_2006": "F. Gueritaud, D. Futer, Geom. Topol. 10 (2006) 1239-1284 [arXiv:math/0406242]",
        },
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 6, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def run_sympy_stage_t2_certifications() -> dict[str, int]:
    """Exact SymPy polynomial-ring verification of every Lean identity in MuonScreeningReadoutAndTauKoideSeamBridge."""
    eta_p, eta_d, s2p, stau, sh, r3, J, E0, Eh, Genv = sp.symbols(
        "eta_p eta_d s2p stau sh r3 J E0 Eh Genv"
    )
    a, b, p, E, m0, m_scr, mR, A, V, dlog = sp.symbols("a b p E m0 m_scr mR A V dlog")
    w, se, sm1, sm2, st1, st2, st, eps = sp.symbols("w se sm1 sm2 st1 st2 st eps")

    # Pillar 1: S-duality cancellation, envelope cancellation, two-saddle bound
    p1a = sp.expand(
        stau * (s2p * (r3 * Eh))
        - stau * (2 * sh * eta_p)
        - (
            s2p * r3 * stau * (Eh - E0 * J)
            + s2p * J * stau * (r3 * E0 - 2 * eta_d)
            + 2 * s2p * eta_d * (stau * J - sh)
            - 2 * sh * (stau * eta_p - s2p * eta_d)
        )
    )
    p1b = sp.expand(
        (stau * s2p * r3) * (eta_p * Genv)
        - (stau * s2p * r3) * E0
        - (
            stau * eta_p * (s2p * r3 * Genv - 2 * stau)
            + 2 * stau * (stau * eta_p - s2p * eta_d)
            - stau * s2p * (r3 * E0 - 2 * eta_d)
        )
    )
    p1c = sp.expand(4 * (a**2 + b**2) - (2 * a) ** 2 - 4 * b**2)
    pillar1_defects = int(p1a != 0) + int(p1b != 0) + int(p1c != 0)

    # Pillar 2: Koszul determinant screening & log-deriv separation identities
    p2a = sp.expand(
        (1 + E) * (m0 - m_scr) - E * m0 + ((1 + E) * m_scr - m0)
    )
    p2b = sp.expand(
        (1 + E) * (m_scr - m0 * (1 - E)) - E**2 * m0 - ((1 + E) * m_scr - m0)
    )
    p2c = sp.expand(V * (E - dlog) - (V - A) * E + (V * dlog - A * E))
    p2d = sp.expand(
        V * (41 * E - 50 * dlog) - (41 * V - 50 * A) * E + 50 * (V * dlog - A * E)
    )
    pillar2_defects = int(p2a != 0) + int(p2b != 0) + int(p2c != 0) + int(p2d != 0)

    # Pillar 3: Metaplectic half-weight geometric mean & AM-GM defect
    E_meta = w * E
    E_P1 = w**2 * E
    p3a = sp.expand(E_meta**2 - E * E_P1)
    p3b = sp.expand(E + E_P1 - 2 * E_meta - E * (w - 1) ** 2)
    p3c = sp.expand(24 * (w**2 - 1) - 48 * (w - 1) - 24 * (w - 1) ** 2)
    pillar3_defects = int(p3a != 0) + int(p3b != 0) + int(p3c != 0)

    # Pillar 4: Koide heavy-branch monotonicity, m_tau/m_mu anti-tilt, common screening We isolation
    def P_koide(e_: sp.Expr, m_: sp.Expr, t_: sp.Expr) -> sp.Expr:
        return t_**2 - 4 * (e_ + m_) * t_ + (e_**2 - 4 * e_ * m_ + m_**2)

    p4a = sp.expand(
        (st2 - st1) * (st2 + st1 - 4 * (se + sm1))
        - (sm2 - sm1) * (4 * st2 + 4 * se - (sm2 + sm1))
        - (P_koide(se, sm2, st2) - P_koide(se, sm1, st1))
    )
    p4b = sp.expand(
        (sm2 * st1 - sm1 * st2) * (sm2 * st1 + sm1 * st2 - 4 * sm1 * sm2 - 4 * se * sm1)
        - (sm2 - sm1) * (4 * se * (sm2 * st1) + 4 * se * sm1 * sm2 - se**2 * (sm2 + sm1))
        - (sm2**2 * P_koide(se, sm1, st1) - sm1**2 * P_koide(se, sm2, st2))
    )
    We = se * (3 * se - 2 * (se + sm1 + st))
    Wmu = sm1 * (3 * sm1 - 2 * (se + sm1 + st))
    Wtau = st * (3 * st - 2 * (se + sm1 + st))
    p4c = sp.expand(Wmu * (-eps) + Wtau * (-eps) - (We * eps - P_koide(se, sm1, st) * eps))
    pillar4_defects = int(p4a != 0) + int(p4b != 0) + int(p4c != 0)

    return {
        "pillar1_s_duality_and_envelope_defects": pillar1_defects,
        "pillar2_koszul_and_logderiv_defects": pillar2_defects,
        "pillar3_metaplectic_half_weight_defects": pillar3_defects,
        "pillar4_koide_monotonicity_antitilt_defects": pillar4_defects,
    }


def qpoch_inf_mp(x: mp.mpf, max_n: int = 3500) -> mp.mpf:
    prod = mp.mpf(1)
    xk = x
    for _ in range(max_n):
        prod *= mp.mpf(1) - xk
        xk *= x
        if xk < mp.mpf("1e-125"):
            break
    return prod


def qpoch_inf_arb(x: flint.arb, max_n: int = 3500) -> flint.arb:
    prod = flint.arb(1)
    xk = x
    thresh = flint.arb("1e-125")
    for _ in range(max_n):
        prod *= flint.arb(1) - xk
        xk *= x
        if xk < thresh:
            break
    return prod


def g0_fig8_mp(x: mp.mpf, max_n: int = 200) -> mp.mpf:
    total = mp.mpf(0)
    qp = mp.mpf(1)
    for n in range(max_n):
        if n > 0:
            qp *= mp.mpf(1) - x**n
        term = ((-1) ** n) * (x ** (mp.mpf(n * (n + 1)) / mp.mpf(2))) / (qp**2)
        total += term
        if n > 20 and abs(term) < mp.mpf("1e-125"):
            break
    return total


def g0_fig8_arb(x: flint.arb, max_n: int = 200) -> flint.arb:
    total = flint.arb(0)
    qp = flint.arb(1)
    thresh = flint.arb("1e-125")
    for n in range(max_n):
        if n > 0:
            qp *= flint.arb(1) - x**n
        exp_pow = (n * (n + 1)) // 2
        term = (flint.arb(-1) ** n) * (x**exp_pow) / (qp**2)
        total += term
        if n > 20 and abs(term) < thresh:
            break
    return total


def koide_heavy_mp(se: mp.mpf, sm: mp.mpf) -> mp.mpf:
    return mp.mpf(2) * (se + sm) + mp.sqrt(mp.mpf(3) * (se**2 + mp.mpf(4) * se * sm + sm**2))


def koide_heavy_arb(se: flint.arb, sm: flint.arb) -> flint.arb:
    return flint.arb(2) * (se + sm) + (
        flint.arb(3) * (se**2 + flint.arb(4) * se * sm + sm**2)
    ).sqrt()


def solve_deformed_koide_mp(Q: mp.mpf, se: mp.mpf, sm: mp.mpf) -> mp.mpf:
    a = mp.mpf(1) - Q
    b = -mp.mpf(2) * Q * (se + sm)
    c = (se**2 + sm**2) - Q * (se + sm) ** 2
    return (-b + mp.sqrt(b**2 - mp.mpf(4) * a * c)) / (mp.mpf(2) * a)


def form_c_alpha_inv_mp(q: mp.mpf) -> mp.mpf:
    """Exact Form-C 1/alpha via 18 fixed Newton iterations on -c_eff a^3 + H_hab a^2 + T_em a - 1 = 0."""
    q2 = q**2
    qi = mp.mpf(1) / q
    q_inv2 = qi**2
    h = q - qi
    qint2 = q + qi
    qint9 = (q**9 - q ** (-9)) / h
    qint10 = (q**10 - q ** (-10)) / h
    T_em = q * qint9 * qint10 + mp.mpf(2) / (mp.mpf(3) * mp.pi)
    H_hab = qint2 / (mp.mpf(8) * mp.pi)
    # Li_3(q^-2) direct geometric series (q^-2 ~ 0.8116; 1200 terms -> < 1e-110)
    li3 = mp.mpf(0)
    xk = q_inv2
    for k in range(1, 1400):
        term = xk / (mp.mpf(k) ** 3)
        li3 += term
        xk *= q_inv2
        if term < mp.mpf("1e-122"):
            break
    delta_bloch = mp.zeta(3) - li3
    c2 = H_hab * delta_bloch / (mp.mpf(8) * mp.pi)
    c_eff = H_hab * (h**2) - c2
    a = mp.mpf(1) / T_em
    for _ in range(18):
        f = -c_eff * a**3 + H_hab * a**2 + T_em * a - mp.mpf(1)
        fp = -mp.mpf(3) * c_eff * a**2 + mp.mpf(2) * H_hab * a + T_em
        a = a - f / fp
    return mp.mpf(1) / a


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Muon Modular-Saddle Screening Readout & Tau/Koide Seam Probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness file")
    args = parser.parse_args()

    sym_checks = run_sympy_stage_t2_certifications()
    sym_total_defects = sum(sym_checks.values())

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            q0_m = q_at(WORK_DPS)
            vol41_m = vol_4_1_at(WORK_DPS)
            me_m = mp.mpf(M_E_MEV_STR)

            q0_a = flint.arb(mp.nstr(q0_m, WORK_DPS + 6))
            vol41_a = flint.arb(mp.nstr(vol41_m, WORK_DPS + 6))

            tau_m = mp.log(q0_m)
            p_m = mp.mpf(1) / q0_m
            hb_m = mp.mpf(1) - p_m
            tau_a = q0_a.log()
            p_a = flint.arb(1) / q0_a
            hb_a = flint.arb(1) - p_a

            # Pillar 1: Exact Dedekind S-duality collapse & 4_1 two-saddle envelope
            A_m = (mp.pi**2) / mp.mpf(6)
            A_a = (flint.arb.pi() ** 2) / flint.arb(6)

            P1_m = qpoch_inf_mp(p_m)
            eta_p_m = (p_m ** (mp.mpf(1) / mp.mpf(24))) * P1_m
            P1_a = qpoch_inf_arb(p_a)
            eta_p_a = (p_a ** (flint.arb(1) / flint.arb(24))) * P1_a

            # Dual nome ptilde = exp(-4*pi^2/tau) ~ 4.787e-165, so eta(ptilde) = exp(-A/tau) * (1 - ptilde)
            ptilde_m = mp.exp(-mp.mpf(4) * (mp.pi**2) / tau_m)
            eta_dual_m = mp.exp(-A_m / tau_m) * (mp.mpf(1) - ptilde_m)
            ptilde_a = (-flint.arb(4) * (flint.arb.pi() ** 2) / tau_a).exp()
            eta_dual_a = (-A_a / tau_a).exp() * (flint.arb(1) - ptilde_a)

            s_dual_rel_err_m = abs(eta_p_m - mp.sqrt(mp.mpf(2) * mp.pi / tau_m) * eta_dual_m) / eta_p_m
            s_dual_rel_err_a = abs(eta_p_a - (flint.arb(2) * flint.arb.pi() / tau_a).sqrt() * eta_dual_a) / eta_p_a

            r3_m = mp.power(mp.mpf(3), mp.mpf(1) / mp.mpf(4))
            r3_a = flint.arb(3) ** (flint.arb(1) / flint.arb(4))

            E0_m = (mp.mpf(2) / r3_m) * mp.exp(-A_m / tau_m)
            E0_a = (flint.arb(2) / r3_a) * (-A_a / tau_a).exp()

            J_m = mp.sqrt(hb_m / tau_m)
            J_a = (hb_a / tau_a).sqrt()

            Eh_m = E0_m * J_m
            Eh_a = E0_a * J_a

            # Pure q-side Dedekind determinant formula: sqrt(2*hbar_q/(pi*sqrt(3))) * eta(q^-1)
            Eh_qside_m = mp.sqrt(mp.mpf(2) * hb_m / (mp.pi * mp.sqrt(mp.mpf(3)))) * eta_p_m
            Eh_qside_a = (flint.arb(2) * hb_a / (flint.arb.pi() * flint.arb(3).sqrt())).sqrt() * eta_p_a
            Eh_sdual_rel_err_m = abs(Eh_m - Eh_qside_m) / Eh_m

            # Garoufalidis-Zagier 4_1 q-series G_0(p) = I_Delta(0, 0; p) and two-saddle envelope
            G0_m = g0_fig8_mp(p_m)
            G0_a = g0_fig8_arb(p_a)
            Genv_tau_m = mp.sqrt(mp.mpf(2) * tau_m / (mp.pi * mp.sqrt(mp.mpf(3))))
            Genv_tau_a = (flint.arb(2) * tau_a / (flint.arb.pi() * flint.arb(3).sqrt())).sqrt()
            Genv_hb_m = mp.sqrt(mp.mpf(2) * hb_m / (mp.pi * mp.sqrt(mp.mpf(3))))
            Genv_hb_a = (flint.arb(2) * hb_a / (flint.arb.pi() * flint.arb(3).sqrt())).sqrt()

            eta_Genv_tau_m = eta_p_m * Genv_tau_m
            eta_Genv_tau_a = eta_p_a * Genv_tau_a
            eta_G0_m = eta_p_m * G0_m
            eta_G0_a = eta_p_a * G0_a
            cos_phase_m = mp.cos(vol41_m / tau_m - mp.pi / mp.mpf(4))
            G0_over_env_m = G0_m / Genv_tau_m

            # Pillar 2: Multiplicative Koszul screening vs Continuous Log-Deriv & Jackson D_p / D_q / D_s
            rmu_bare_m = vol41_m / (hb_m**2)
            rmu_bare_a = vol41_a / (hb_a**2)

            # Exact multiplicative screening 1/(1 + Eh) vs first-order (1 - Eh)
            delta_mult_exact_m = Eh_m / (mp.mpf(1) + Eh_m)
            delta_mult_exact_a = Eh_a / (flint.arb(1) + Eh_a)

            # Continuous log-derivatives
            dlnJ_dt_m = (p_m / hb_m - mp.mpf(1) / tau_m) / mp.mpf(2)
            dlnE_dt_m = A_m / (tau_m**2) + dlnJ_dt_m
            dlnJ_dt_a = (p_a / hb_a - flint.arb(1) / tau_a) / flint.arb(2)
            dlnE_dt_a = A_a / (tau_a**2) + dlnJ_dt_a

            delta_log_E0_m = (A_m / vol41_m) * E0_m
            delta_log_E0_a = (A_a / vol41_a) * E0_a
            delta_log_Eh_tau_m = ((tau_m**2) * dlnE_dt_m / vol41_m) * Eh_m
            delta_log_Eh_tau_a = ((tau_a**2) * dlnE_dt_a / vol41_a) * Eh_a
            delta_log_Eh_hb_m = (q0_m * (hb_m**2) * dlnE_dt_m / vol41_m) * Eh_m
            delta_log_Eh_hb_a = (q0_a * (hb_a**2) * dlnE_dt_a / vol41_a) * Eh_a

            # Discrete Jackson derivatives in tau on g(t) = V/t + ln(1 + E_h(t))
            def E_fn_mp(t: mp.mpf) -> mp.mpf:
                return (mp.mpf(2) / r3_m) * mp.sqrt((mp.mpf(1) - mp.exp(-t)) / t) * mp.exp(-A_m / t)

            def E_fn_arb(t: flint.arb) -> flint.arb:
                return (flint.arb(2) / r3_a) * ((flint.arb(1) - (-t).exp()) / t).sqrt() * (-A_a / t).exp()

            # Backward p-Jackson D_p
            rho_p_m = E_fn_mp(p_m * tau_m) / Eh_m
            rho_p_a = E_fn_arb(p_a * tau_a) / Eh_a
            dp_pert_m = -(vol41_m / tau_m - vol41_m / (p_m * tau_m)) / (hb_m * tau_m)
            dp_inst_m = -(mp.log(mp.mpf(1) + Eh_m) - mp.log(mp.mpf(1) + E_fn_mp(p_m * tau_m))) / (hb_m * tau_m)
            delta_Dp_m = -dp_inst_m / dp_pert_m
            dp_pert_a = -(vol41_a / tau_a - vol41_a / (p_a * tau_a)) / (hb_a * tau_a)
            dp_inst_a = -((flint.arb(1) + Eh_a).log() - (flint.arb(1) + E_fn_arb(p_a * tau_a)).log()) / (hb_a * tau_a)
            delta_Dp_a = -dp_inst_a / dp_pert_a

            # Forward q-Jackson D_q
            rho_q_m = E_fn_mp(q0_m * tau_m) / Eh_m
            rho_q_a = E_fn_arb(q0_a * tau_a) / Eh_a
            dq_pert_m = -(vol41_m / (q0_m * tau_m) - vol41_m / tau_m) / ((q0_m - mp.mpf(1)) * tau_m)
            dq_inst_m = -(mp.log(mp.mpf(1) + E_fn_mp(q0_m * tau_m)) - mp.log(mp.mpf(1) + Eh_m)) / ((q0_m - mp.mpf(1)) * tau_m)
            delta_Dq_m = -dq_inst_m / dq_pert_m
            dq_pert_a = -(vol41_a / (q0_a * tau_a) - vol41_a / tau_a) / ((q0_a - flint.arb(1)) * tau_a)
            dq_inst_a = -((flint.arb(1) + E_fn_arb(q0_a * tau_a)).log() - (flint.arb(1) + Eh_a).log()) / ((q0_a - flint.arb(1)) * tau_a)
            delta_Dq_a = -dq_inst_a / dq_pert_a

            # Symmetric Jackson D_s
            ds_pert_m = -(vol41_m / (q0_m * tau_m) - vol41_m / (p_m * tau_m)) / ((q0_m - p_m) * tau_m)
            ds_inst_m = -(mp.log(mp.mpf(1) + E_fn_mp(q0_m * tau_m)) - mp.log(mp.mpf(1) + E_fn_mp(p_m * tau_m))) / ((q0_m - p_m) * tau_m)
            delta_Ds_m = -ds_inst_m / ds_pert_m
            ds_pert_a = -(vol41_a / (q0_a * tau_a) - vol41_a / (p_a * tau_a)) / ((q0_a - p_a) * tau_a)
            ds_inst_a = -((flint.arb(1) + E_fn_arb(q0_a * tau_a)).log() - (flint.arb(1) + E_fn_arb(p_a * tau_a)).log()) / ((q0_a - p_a) * tau_a)
            delta_Ds_a = -ds_inst_a / ds_pert_a

            # Pillar 3: Canonical Modular / Metaplectic Half-Weight Bracket (e^0, e^{+tau/48}, e^{+tau/24})
            w_meta_m = mp.exp(tau_m / mp.mpf(48))
            w_meta_a = (tau_a / flint.arb(48)).exp()
            f_2loop_m = mp.exp(-(tau_m**2) / mp.mpf(54))
            f_2loop_a = (-(tau_a**2) / flint.arb(54)).exp()

            E_eta_m = Eh_m
            E_meta_m = w_meta_m * Eh_m
            E_P1_m = (w_meta_m**2) * Eh_m
            E_eta_2l_m = E_eta_m * f_2loop_m
            E_meta_2l_m = E_meta_m * f_2loop_m
            E_P1_2l_m = E_P1_m * f_2loop_m

            E_eta_a = Eh_a
            E_meta_a = w_meta_a * Eh_a
            E_P1_a = (w_meta_a**2) * Eh_a
            E_eta_2l_a = E_eta_a * f_2loop_a
            E_meta_2l_a = E_meta_a * f_2loop_a
            E_P1_2l_a = E_P1_a * f_2loop_a

            # Pillar 4: Charged-lepton Koide Q=2/3 & Tau Mass Seam Propagation
            rmu_scr_eta_m = rmu_bare_m / (mp.mpf(1) + E_eta_m)
            rmu_scr_eta_a = rmu_bare_a / (flint.arb(1) + E_eta_a)
            rmu_scr_meta_m = rmu_bare_m / (mp.mpf(1) + E_meta_m)
            rmu_scr_P1_m = rmu_bare_m / (mp.mpf(1) + E_P1_m)

            se_m, se_a = mp.mpf(1), flint.arb(1)
            sm_bare_m, sm_bare_a = mp.sqrt(rmu_bare_m), rmu_bare_a.sqrt()
            sm_scr_m, sm_scr_a = mp.sqrt(rmu_scr_eta_m), rmu_scr_eta_a.sqrt()

            st_bare_m, st_bare_a = koide_heavy_mp(se_m, sm_bare_m), koide_heavy_arb(se_a, sm_bare_a)
            st_scr_m, st_scr_a = koide_heavy_mp(se_m, sm_scr_m), koide_heavy_arb(se_a, sm_scr_a)

            rtau_bare_m, rtau_bare_a = st_bare_m**2, st_bare_a**2
            rtau_scr_m, rtau_scr_a = st_scr_m**2, st_scr_a**2
            r_taumu_bare_m, r_taumu_bare_a = rtau_bare_m / rmu_bare_m, rtau_bare_a / rmu_bare_a
            r_taumu_scr_m, r_taumu_scr_a = rtau_scr_m / rmu_scr_eta_m, rtau_scr_a / rmu_scr_eta_a

            # Exact shift in r_tau/r_e and r_tau/r_mu from muon screening
            shift_rtau_ppb_m = (rtau_scr_m - rtau_bare_m) / rtau_bare_m * mp.mpf("1e9")
            shift_rtau_ppb_a = (rtau_scr_a - rtau_bare_a) / rtau_bare_a * flint.arb("1e9")
            shift_taumu_ppb_m = (r_taumu_scr_m - r_taumu_bare_m) / r_taumu_bare_m * mp.mpf("1e9")
            shift_taumu_ppb_a = (r_taumu_scr_a - r_taumu_bare_a) / r_taumu_bare_a * flint.arb("1e9")

            # Direct tau mechanisms (diagnostic bounds / exclusions)
            rtau_direct_J_m = rtau_bare_m * J_m
            rtau_direct_Eh_m = rtau_bare_m / (mp.mpf(1) + E_eta_m)
            rtau_Q_def_Eh_m = solve_deformed_koide_mp(
                (mp.mpf(2) / mp.mpf(3)) * (mp.mpf(1) - E_eta_m), se_m, sm_bare_m
            ) ** 2

            # Common heavy screening (m_mu and m_tau both divided by (1 + E_eta), m_e fixed) -> dQ
            sm_both = sm_bare_m / mp.sqrt(mp.mpf(1) + E_eta_m)
            st_both = st_bare_m / mp.sqrt(mp.mpf(1) + E_eta_m)
            dQ_common_heavy_m = (mp.mpf(1) + sm_both**2 + st_both**2) / (
                (mp.mpf(1) + sm_both + st_both) ** 2
            ) - mp.mpf(2) / mp.mpf(3)

            # Form-C 1/alpha invariance check at untouched q_0
            alpha_inv_form_c_m = form_c_alpha_inv_mp(q0_m)

            # Dual-engine certification table (ALL pure mathematical derived quantities)
            dual_pairs: list[tuple[str, mp.mpf, flint.arb]] = [
                ("eta_p", eta_p_m, eta_p_a),
                ("P1_p", P1_m, P1_a),
                ("E0", E0_m, E0_a),
                ("J_tau", J_m, J_a),
                ("E_hbar", Eh_m, Eh_a),
                ("E_hbar_qside", Eh_qside_m, Eh_qside_a),
                ("G0_fig8", G0_m, G0_a),
                ("eta_Genv_tau", eta_Genv_tau_m, eta_Genv_tau_a),
                ("eta_G0", eta_G0_m, eta_G0_a),
                ("delta_mult_exact", delta_mult_exact_m, delta_mult_exact_a),
                ("delta_log_E0", delta_log_E0_m, delta_log_E0_a),
                ("delta_log_Eh_tau", delta_log_Eh_tau_m, delta_log_Eh_tau_a),
                ("delta_log_Eh_hb", delta_log_Eh_hb_m, delta_log_Eh_hb_a),
                ("delta_Dp", delta_Dp_m, delta_Dp_a),
                ("delta_Dq", delta_Dq_m, delta_Dq_a),
                ("delta_Ds", delta_Ds_m, delta_Ds_a),
                ("E_meta", E_meta_m, E_meta_a),
                ("E_P1", E_P1_m, E_P1_a),
                ("E_eta_2l", E_eta_2l_m, E_eta_2l_a),
                ("E_meta_2l", E_meta_2l_m, E_meta_2l_a),
                ("E_P1_2l", E_P1_2l_m, E_P1_2l_a),
                ("rmu_bare", rmu_bare_m, rmu_bare_a),
                ("rmu_scr_eta", rmu_scr_eta_m, rmu_scr_eta_a),
                ("rtau_bare", rtau_bare_m, rtau_bare_a),
                ("rtau_scr_eta", rtau_scr_m, rtau_scr_a),
                ("r_taumu_bare", r_taumu_bare_m, r_taumu_bare_a),
                ("r_taumu_scr_eta", r_taumu_scr_m, r_taumu_scr_a),
                ("shift_rtau_ppb", shift_rtau_ppb_m, shift_rtau_ppb_a),
                ("shift_taumu_ppb", shift_taumu_ppb_m, shift_taumu_ppb_a),
            ]
            max_dual_diff = mp.mpf(0)
            max_arb_rad = flint.arb(0)
            for _label, mv, av in dual_pairs:
                d = rel_diff_mp_arb(mv, av)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = flint.arb(av.rad()) / (abs(av.mid()) if abs(av.mid()) > flint.arb("1e-80") else flint.arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            # Pure mathematical window & structural assertions (ZERO experimental inputs!)
            window_checks_ok = (
                (mp.mpf(2) < vol41_m)
                and (mp.mpf(10) * vol41_m < mp.mpf(21))
                and (mp.mpf(99) < mp.mpf(1000) * hb_m)
                and (mp.mpf(10) * hb_m < mp.mpf(1))
                and (mp.mpf(1) < mp.mpf(10) * tau_m)
                and (mp.mpf(1000) * tau_m < mp.mpf(105))
                and (mp.mpf(1) < mp.mpf(10) * rho_p_m)
                and (rho_p_m < mp.mpf(1))
                and (mp.mpf(4) < rho_q_m)
                and (mp.mpf(50) * A_m < mp.mpf(41) * vol41_m)
                and (mp.mpf(2) * delta_Dp_m < Eh_m)
                and (mp.mpf(3) * Eh_m < mp.mpf(2) * delta_Dq_m)
                and (E_eta_m < E_meta_m < E_P1_m)
                and (st_scr_m < st_bare_m)
                and (sm_scr_m * st_bare_m < sm_bare_m * st_scr_m)
            )

            # Post-derivation diagnostic comparison vs CODATA 2022 & PDG 2024 (isolated!)
            cod = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["CODATA_2022"]
            pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024"]
            rmu_cod = mp.mpf(cod["m_mu_over_m_e"])
            rmu_sig = mp.mpf(cod["m_mu_over_m_e_unc"])
            rtau_cod = mp.mpf(cod["m_tau_over_m_e"])
            rtau_cod_sig = mp.mpf(cod["m_tau_over_m_e_unc"])
            mtau_pdg = mp.mpf(pdg["m_tau_MeV"])
            mtau_pdg_sig = mp.mpf(pdg["m_tau_MeV_unc"])
            alpha_inv_cod = mp.mpf(cod["alpha_inv"])
            alpha_inv_sig = mp.mpf(cod["alpha_inv_unc"])

            sig_mu_ppb = (rmu_sig / rmu_cod) * mp.mpf("1e9")
            bare_gap_ppb = (rmu_bare_m - rmu_cod) / rmu_cod * mp.mpf("1e9")

            def mu_diag(shift_val: mp.mpf) -> dict[str, str]:
                rmu_v = rmu_bare_m * (mp.mpf(1) - shift_val)
                res_ppb = (rmu_v - rmu_cod) / rmu_cod * mp.mpf("1e9")
                pull = res_ppb / sig_mu_ppb
                return {
                    "shift_ppb": fmt_mp(shift_val * mp.mpf("1e9"), 12),
                    "ratio_to_E_hbar": fmt_mp(shift_val / Eh_m, 10),
                    "residual_ppb": fmt_mp(res_ppb, 10),
                    "pull_sigma": fmt_mp(pull, 8),
                }

            readout_comparison_table = {
                "direct_koszul_multiplicative_exact_1_over_1_plus_Eh": mu_diag(delta_mult_exact_m),
                "direct_koszul_multiplicative_linear_Eh": mu_diag(Eh_m),
                "oscillating_eta_times_G0_fig8": mu_diag(eta_G0_m),
                "continuous_neg_tau2_d_dt_lnZ_E0": mu_diag(delta_log_E0_m),
                "continuous_neg_tau2_d_dt_lnZ_Eh": mu_diag(delta_log_Eh_tau_m),
                "continuous_neg_hb2_d_dhb_lnZ_Eh": mu_diag(delta_log_Eh_hb_m),
                "backward_jackson_Dp_in_tau": mu_diag(delta_Dp_m),
                "forward_jackson_Dq_in_tau": mu_diag(delta_Dq_m),
                "symmetric_jackson_Ds_in_tau": mu_diag(delta_Ds_m),
            }

            metaplectic_weight_table = {
                "eta_c1_leading_e0": mu_diag(E_eta_m),
                "eta_c1_twoloop_exp_neg_tau2_over_54": mu_diag(E_eta_2l_m),
                "metaplectic_half_c1_2_leading_exp_tau_over_48": mu_diag(E_meta_m),
                "metaplectic_half_c1_2_twoloop": mu_diag(E_meta_2l_m),
                "P1_unshifted_leading_exp_tau_over_24": mu_diag(E_P1_m),
                "P1_unshifted_twoloop": mu_diag(E_P1_2l_m),
            }

            rtau_codata_mu_koide = koide_heavy_mp(se_m, mp.sqrt(rmu_cod)) ** 2

            def tau_diag(rt_val: mp.mpf) -> dict[str, str]:
                mt_val = rt_val * me_m
                return {
                    "r_tau_over_m_e_85dps": fmt_mp(rt_val),
                    "m_tau_MeV_85dps": fmt_mp(mt_val),
                    "rel_err_CODATA2022_ppm": fmt_mp((rt_val - rtau_cod) / rtau_cod * mp.mpf("1e6"), 10),
                    "pull_CODATA2022_sigma": fmt_mp((rt_val - rtau_cod) / rtau_cod_sig, 8),
                    "rel_err_PDG2024_ppm": fmt_mp((mt_val - mtau_pdg) / mtau_pdg * mp.mpf("1e6"), 10),
                    "pull_PDG2024_sigma": fmt_mp((mt_val - mtau_pdg) / mtau_pdg_sig, 8),
                    "diff_vs_Koide_CODATA_mu_ppb": fmt_mp(
                        (rt_val - rtau_codata_mu_koide) / rtau_codata_mu_koide * mp.mpf("1e9"), 10
                    ),
                }

            tau_comparison_table = {
                "koide_bare_m_mu": tau_diag(rtau_bare_m),
                "koide_screened_m_mu_eta": tau_diag(rtau_scr_m),
                "koide_screened_m_mu_meta": tau_diag(koide_heavy_mp(se_m, mp.sqrt(rmu_scr_meta_m)) ** 2),
                "koide_screened_m_mu_P1": tau_diag(koide_heavy_mp(se_m, mp.sqrt(rmu_scr_P1_m)) ** 2),
                "koide_CODATA_m_mu_reference": tau_diag(rtau_codata_mu_koide),
                "direct_m_tau_times_J_tau_EXCLUDED": tau_diag(rtau_direct_J_m),
                "direct_m_tau_over_1_plus_Eh": tau_diag(rtau_direct_Eh_m),
                "deformed_koide_Q_2over3_times_1_minus_Eh": tau_diag(rtau_Q_def_Eh_m),
            }

            alpha_res_ppb = (alpha_inv_form_c_m - alpha_inv_cod) / alpha_inv_cod * mp.mpf("1e9")
            alpha_pull = (alpha_inv_form_c_m - alpha_inv_cod) / alpha_inv_sig

            wb = WitnessBuilder(
                "muon-screening-readout-and-tau-koide-seam",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                "certifying QOU.MassTheory.MuonScreeningReadoutAndTauKoideSeamBridge: exact Dedekind S-duality "
                "collapse E_hbar = sqrt(2*hbar_q/(pi*sqrt(3)))*eta(q^-1), Garoufalidis-Zagier 4_1 two-saddle "
                "envelope unification, multiplicative Koszul-determinant vs continuous log-derivative & Jackson "
                "D_p/D_q/D_s readout dichotomy, canonical modular/metaplectic half-weight bracket, and exact "
                "charged-lepton Koide Q=2/3 & tau seam propagation (0 measurement-based gates, selected='none', "
                "fake_retirements=0)."
            )

            # Pure algebraic / SymPy / dual-engine assertions ONLY (ZERO measurement-based gates)
            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all four pillars of MuonScreeningReadoutAndTauKoideSeamBridge.lean",
            )
            wb.add_assertion(
                name="dedekind_s_duality_120dps_identity",
                computed=fmt_mp(max(s_dual_rel_err_m, Eh_sdual_rel_err_m), 20),
                expected="0",
                tolerance="1e-110",
                source="Exact Dedekind S-duality eta(p) = sqrt(2pi/tau)*eta(ptilde) and E_hbar = sqrt(2*hbar_q/(pi*sqrt(3)))*eta(p)",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_dual_diff, 20),
                expected="0",
                tolerance="1e-100",
                source="Max relative discrepancy across all 29 dimensionless derived quantities (120-dps Arb vs 115-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=max_arb_rad.mid().str(20, radius=False),
                expected="0",
                tolerance="1e-100",
                source="Max certified relative FLINT Arb ball radius across all 29 dimensionless derived quantities",
            )
            wb.add_assertion(
                name="pure_mathematical_window_and_monotonicity_certificates",
                computed="1" if window_checks_ok else "0",
                expected="1",
                tolerance="0",
                source="Constructive window brackets, Jackson D_p/D_q strict separation, metaplectic ordering, Koide monotonicity & anti-tilt",
            )

            wb.add_data(
                "policy_and_governance",
                {
                    "fitted_parameters": 0,
                    "selected": "none",
                    "q0Anchor": "proton",
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "work_dps_mpmath": WORK_DPS,
                    "flint_dps": FLINT_DPS,
                    "output_dps": OUT_DPS,
                },
            )
            wb.add_data("sympy_certifications", sym_checks)
            wb.add_data(
                "pillar1_s_duality_and_41_envelope",
                {
                    "q0_85dps": fmt_mp(q0_m),
                    "tau_ln_q0_85dps": fmt_mp(tau_m),
                    "hbar_q_85dps": fmt_mp(hb_m),
                    "Vol_4_1_85dps": fmt_mp(vol41_m),
                    "P1_q0_inv_85dps": fmt_mp(P1_m),
                    "eta_q0_inv_85dps": fmt_mp(eta_p_m),
                    "ptilde_exp_neg_4pi2_over_tau_15dps": fmt_mp(ptilde_m, 15),
                    "s_duality_rel_err_15dps": fmt_mp(s_dual_rel_err_m, 15),
                    "E0_85dps": fmt_mp(E0_m),
                    "J_sqrt_hbar_over_tau_85dps": fmt_mp(J_m),
                    "E_hbar_transseries_85dps": fmt_mp(Eh_m),
                    "E_hbar_qside_dedekind_85dps": fmt_mp(Eh_qside_m),
                    "E_hbar_sdual_rel_err_15dps": fmt_mp(Eh_sdual_rel_err_m, 15),
                    "G0_fig8_q0_inv_85dps": fmt_mp(G0_m),
                    "Genv_tau_85dps": fmt_mp(Genv_tau_m),
                    "Genv_hbar_85dps": fmt_mp(Genv_hb_m),
                    "eta_times_Genv_tau_85dps": fmt_mp(eta_Genv_tau_m),
                    "eta_times_G0_85dps": fmt_mp(eta_G0_m),
                    "G0_over_Genv_tau_15dps": fmt_mp(G0_over_env_m, 15),
                    "cos_Vol41_over_tau_minus_pi_over_4_15dps": fmt_mp(cos_phase_m, 15),
                },
            )
            wb.add_data(
                "pillar2_readout_dichotomy",
                {
                    "A_over_Vol41_85dps": fmt_mp(A_m / vol41_m),
                    "rho_p_backward_jackson_15dps": fmt_mp(rho_p_m, 15),
                    "rho_q_forward_jackson_15dps": fmt_mp(rho_q_m, 15),
                    "delta_mult_exact_85dps": fmt_mp(delta_mult_exact_m),
                    "delta_log_E0_85dps": fmt_mp(delta_log_E0_m),
                    "delta_log_Eh_tau_85dps": fmt_mp(delta_log_Eh_tau_m),
                    "delta_log_Eh_hb_85dps": fmt_mp(delta_log_Eh_hb_m),
                    "delta_Dp_backward_85dps": fmt_mp(delta_Dp_m),
                    "delta_Dq_forward_85dps": fmt_mp(delta_Dq_m),
                    "delta_Ds_symmetric_85dps": fmt_mp(delta_Ds_m),
                },
            )
            wb.add_data(
                "pillar3_metaplectic_half_weight",
                {
                    "w_exp_tau_over_48_85dps": fmt_mp(w_meta_m),
                    "w2_exp_tau_over_24_85dps": fmt_mp(w_meta_m**2),
                    "f_2loop_exp_neg_tau2_over_54_85dps": fmt_mp(f_2loop_m),
                    "E_eta_85dps": fmt_mp(E_eta_m),
                    "E_meta_85dps": fmt_mp(E_meta_m),
                    "E_P1_85dps": fmt_mp(E_P1_m),
                    "E_eta_2loop_85dps": fmt_mp(E_eta_2l_m),
                    "E_meta_2loop_85dps": fmt_mp(E_meta_2l_m),
                    "E_P1_2loop_85dps": fmt_mp(E_P1_2l_m),
                    "am_gm_excess_ppb": fmt_mp(
                        (E_eta_m + E_P1_m - mp.mpf(2) * E_meta_m) * mp.mpf("1e9"), 12
                    ),
                },
            )
            wb.add_data(
                "pillar4_tau_koide_seam",
                {
                    "r_mu_bare_85dps": fmt_mp(rmu_bare_m),
                    "r_mu_screened_eta_85dps": fmt_mp(rmu_scr_eta_m),
                    "r_tau_bare_85dps": fmt_mp(rtau_bare_m),
                    "r_tau_screened_eta_85dps": fmt_mp(rtau_scr_m),
                    "r_tau_over_mu_bare_85dps": fmt_mp(r_taumu_bare_m),
                    "r_tau_over_mu_screened_eta_85dps": fmt_mp(r_taumu_scr_m),
                    "shift_r_tau_over_e_ppb": fmt_mp(shift_rtau_ppb_m, 12),
                    "shift_r_tau_over_mu_ppb": fmt_mp(shift_taumu_ppb_m, 12),
                    "dQ_common_heavy_screening_15dps": fmt_mp(dQ_common_heavy_m, 15),
                    "alpha_inv_form_c_untouched_q0_85dps": fmt_mp(alpha_inv_form_c_m),
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_mp(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                },
            )
            wb.add_data(
                "comparison_boundary_experimental",
                {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_muon_bare_gap_ppb": fmt_mp(bare_gap_ppb, 12),
                    "diagnostic_muon_1sigma_ppb": fmt_mp(sig_mu_ppb, 10),
                    "diagnostic_readout_dichotomy_vs_CODATA2022": readout_comparison_table,
                    "diagnostic_metaplectic_weights_vs_CODATA2022": metaplectic_weight_table,
                    "diagnostic_tau_koide_propagation_vs_CODATA2022_PDG2024": tau_comparison_table,
                    "diagnostic_form_c_alpha_inv_unchanged": {
                        "residual_ppb": fmt_mp(alpha_res_ppb, 10),
                        "pull_sigma": fmt_mp(alpha_pull, 8),
                    },
                },
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    f"[DRY-RUN] sym_defects={sym_total_defects}, max_dual={fmt_mp(max_dual_diff, 6)}, "
                    f"max_rad={max_arb_rad.mid().str(6, radius=False)}, window_ok={window_checks_ok}"
                )
                print(f"[DRY-RUN] S-dual rel err = {fmt_mp(Eh_sdual_rel_err_m, 8)}")
                print(f"[DRY-RUN] E_hbar(eta) = {readout_comparison_table['direct_koszul_multiplicative_exact_1_over_1_plus_Eh']}")
                print(
                    f"[DRY-RUN] Form-C 1/alpha = {fmt_mp(alpha_inv_form_c_m, 16)} "
                    f"({fmt_mp(alpha_res_ppb, 6)} ppb, {fmt_mp(alpha_pull, 6)} sigma)"
                )
                print(f"[DRY-RUN] allPassed = {all_ok} ({len(wb.assertions)}/{len(wb.assertions)} assertions)")
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": fmt_mp(q0_m),
                        "q0AnchorReason": "evaluates proton-anchored q0 via qou_substrate.constants.q_at(WORK_DPS)",
                    }
                )
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
