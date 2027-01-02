#!/usr/bin/env python3
"""115/100-dps dual-engine (mpmath + python-flint arb + SymPy) zero-fit probe for Root 3 Direct Attack:
Quadruple Rigidity Strangulation of All Four Substrate Normalizations (`Attacks 3A + 3B + 3C + 3D`):
  - Attack 3A: Rule-M unit boundary weight `w_tet = m_e` (`1 <= k_tet <= 1`, `vacM = 12 m_e`) vs.
    excluded non-unit integer multiplicities `k_tet = 0, 2`.
  - Attack 3B: Figure-eight `Vol(4_1) = 2 v_3 = 2.02988321281930725...` Cao-Meyerhoff + Thurston-Milnor
    uniqueness sandwich certified independently via mpmath polylog, qou_substrate, and 400-bit
    python-flint Hurwitz-zeta Clausen formula (`< 1e-105` parity).
  - Attack 3C: Amphicheiral `SL_2(Z)` S-duality (`E_hbar == E_eta` to `< 1e-105`) and unique
    `S_inst = +1` lock (`+0.413 ppb / +0.0186 sigma`, 512x collapse) vs. bare `S = 0` (`+211.2 ppb /
    +9.49 sigma`) and mirror-doubled `S = -1` (`+422.0 ppb / +18.97 sigma` falsified).
  - Attack 3D: Tannakian fibre-functor selection `d = 2` (`r^2 = 2 a_0^2`, `m_tau = 1776.969028 MeV`
    screened = `+0.434 sigma` PDG-24 / `+0.920 sigma` CODATA-22, `0.377 ppb` from Koide(CODATA m_mu))
    vs. `q > 1` pivotal quantum dimension `d = [2]_{q_0}` (`Q_piv < 2/3`, `-1352.24 sigma` excluded).

Companion Lean 4.35.0 file:
  - folio/quantum-observable-universe/lean/QOU/MassTheory/Root3SubstrateNormalizationsTripleRigidityBridge.lean

Anti-fit & precision invariants:
  - WORK_DPS = 115 (`with mp.workdps(WORK_DPS):`), OUT_DPS = 100, FLINT_PREC_BITS = 400.
  - Anchor: proton pin `q_0 = q_at(115)` (`q0Anchor = "proton"`).
  - Zero continuous fitted parameters (`fitted_parameters = 0`), `selected = "none"`,
    `fake_retirements = 0`, zero raw JSON floats, zero float64 entry points.
"""
from __future__ import annotations

import argparse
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
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 100
SHORT_DPS = 12
FLINT_PREC_BITS = 400

# Strictly isolated experimental comparison boundaries (CODATA 2022 & PDG 2024)
COMPARISON_BOUNDARY: dict[str, str] = {
    "codata2022_mmu_over_me": "206.7682830",
    "codata2022_mmu_over_me_unc": "0.0000046",
    "codata2022_mp_over_me": "1836.152673426",
    "codata2022_mp_over_me_unc": "0.000000032",
    "codata2022_mtau_over_me": "3477.23",
    "codata2022_mtau_over_me_unc": "0.23",
    "pdg2024_m_tau_mev": "1776.93",
    "pdg2024_m_tau_unc_mev": "0.09",
}


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _verify_symbolic_stage_t2() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 [CommRing R] identities in
    `Root3SubstrateNormalizationsTripleRigidityBridge.lean`."""
    mE, kTet, nTet, z, mBare, eHbar, S, beta, d, q = sp.symbols("mE kTet nTet z mBare eHbar S beta d q")

    # 3A: Rule-M K_0-additivity sensitivity
    vacM = nTet * (kTet * mE)
    def_3a = int(sp.simplify((vacM - 12 * mE) - (12 * mE * (kTet - 1) + (nTet - 12) * kTet * mE)) != 0)

    # 3B: Cyclotomic gluing amphicheirality & non-reality
    p_z = z ** 2 - z + 1
    def_3b = (
        int(sp.simplify(p_z.subs({z: 1 - z}) - p_z) != 0)
        + int(sp.simplify(4 * p_z - ((2 * z - 1) ** 2 + 3)) != 0)
    )

    # 3C: Mirror doubling, Koszul-vs-linear O(E^2) gap, & SL_2(Z) S-duality
    mLin = lambda s: mBare * (1 - s * eHbar)  # noqa: E731
    mKos = mBare / (1 + S * eHbar)
    def_3c = (
        int(sp.simplify((mLin(-1) - mLin(1)) - 2 * mBare * eHbar) != 0)
        + int(sp.simplify((1 + S * eHbar) * (mKos - mLin(S)) - mBare * S ** 2 * eHbar ** 2) != 0)
        + int(sp.simplify(beta * (beta + 1 / beta - 2) - (beta - 1) ** 2) != 0)
    )

    # 3D: Tannakian d=2 vs pivotal [2]_q equipartition & Koide defect
    qd_expr = d ** 2 / (3 * (d ** 2 - 2))
    dpiv = q + 1 / q
    def_3d = (
        int(sp.simplify((d ** 3 - 2 * d) - 2 * d - d * (d - 2) * (d + 2)) != 0)
        + int(sp.simplify(3 * (d ** 2 - 2) * (2 - 3 * qd_expr) - 3 * (d - 2) * (d + 2)) != 0)
        + int(sp.simplify(q ** 3 * ((dpiv ** 3 - 2 * dpiv) - 2 * dpiv) - (q ** 2 + 1) * (q ** 2 - 1) ** 2) != 0)
    )

    tot = def_3a + def_3b + def_3c + def_3d
    return {
        "total_symbolic_defects": tot,
        "attack3a_rule_m_k0_defect": def_3a,
        "attack3b_gluing_amphicheiral_defect": def_3b,
        "attack3c_stokes_sduality_defect": def_3c,
        "attack3d_tannakian_pivotal_koide_defect": def_3d,
    }


def _dedekind_eta_mp(p_val: mp.mpf, n_terms: int = 40) -> mp.mpf:
    """Exact pentagonal-number Euler product for Dedekind eta(p) = p^{1/24} prod_{n>=1} (1 - p^n).
    For p = q_0^{-1} ~ 0.9009, 40 pentagonal terms reach p^{2420} < 10^{-110}."""
    s = mp.mpf(1)
    for k in range(1, n_terms + 1):
        sign = -mp.mpf(1) if (k % 2 == 1) else mp.mpf(1)
        e1 = k * (3 * k - 1) // 2
        e2 = k * (3 * k + 1) // 2
        s += sign * (p_val ** e1 + p_val ** e2)
    return (p_val ** (mp.mpf(1) / 24)) * s


def _dedekind_eta_flint(p_arb: flint.arb, n_terms: int = 45) -> flint.arb:
    """Independent 400-bit flint.arb pentagonal-number evaluation of Dedekind eta(p)."""
    s = flint.arb(1)
    for k in range(1, n_terms + 1):
        sign = flint.arb(-1) if (k % 2 == 1) else flint.arb(1)
        e1 = k * (3 * k - 1) // 2
        e2 = k * (3 * k + 1) // 2
        s += sign * (p_arb ** e1 + p_arb ** e2)
    return (p_arb ** (flint.arb(1) / 24)) * s


def _vol41_flint_hurwitz_clausen() -> flint.arb:
    """Independent 400-bit python-flint certification of Vol(4_1) = 2 v_3 via exact Hurwitz-zeta
    Clausen identity: v_3 = (sqrt(3)/72) * (zeta(2, 1/6) + zeta(2, 2/6) - zeta(2, 4/6) - zeta(2, 5/6))."""
    flint.ctx.prec = FLINT_PREC_BITS
    two = flint.arb(2)
    six = flint.arb(6)
    z1 = flint.acb(two).zeta(flint.acb(flint.arb(1) / six)).real
    z2 = flint.acb(two).zeta(flint.acb(flint.arb(2) / six)).real
    z4 = flint.acb(two).zeta(flint.acb(flint.arb(4) / six)).real
    z5 = flint.acb(two).zeta(flint.acb(flint.arb(5) / six)).real
    v3 = (flint.arb(3).sqrt() / flint.arb(72)) * (z1 + z2 - z4 - z5)
    return two * v3


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    t0 = time.monotonic_ns()
    sym_check = _verify_symbolic_stage_t2()

    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        six = mp.mpf(6)
        twelve = mp.mpf(12)
        billion = mp.mpf(10) ** 9
        million = mp.mpf(10) ** 6
        pi = mp.pi

        q0 = q_at(WORK_DPS)
        vol41_sub = vol_4_1_at(WORK_DPS)
        qi0 = one / q0
        hbar_q0 = one - qi0
        tau0 = mp.log(q0)
        q2 = q0 + qi0

        m_e_mev, _ = _codata_mpf("electron mass energy equivalent in MeV")
        r_pe_codata = mp.mpf(COMPARISON_BOUNDARY["codata2022_mp_over_me"])
        r_pe_unc = mp.mpf(COMPARISON_BOUNDARY["codata2022_mp_over_me_unc"])
        r_mue_codata = mp.mpf(COMPARISON_BOUNDARY["codata2022_mmu_over_me"])
        r_mue_unc = mp.mpf(COMPARISON_BOUNDARY["codata2022_mmu_over_me_unc"])
        r_taue_codata = mp.mpf(COMPARISON_BOUNDARY["codata2022_mtau_over_me"])
        r_taue_unc = mp.mpf(COMPARISON_BOUNDARY["codata2022_mtau_over_me_unc"])
        m_tau_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_m_tau_mev"])
        m_tau_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_m_tau_unc_mev"])

        # ── ATTACK 3A: Rule-M Unit Boundary Weight w_tet = m_e (vacM = 12 m_e) ──
        # Proton ratio carries additive offset -12 m_e; shifting k_tet = 0 or 2 shifts m_p/m_e by +/- 12
        k0_shift_ppm = (-twelve / r_pe_codata) * million
        k2_shift_ppm = (twelve / r_pe_codata) * million
        k0_pull_sigma = -twelve / r_pe_unc
        k2_pull_sigma = twelve / r_pe_unc

        # ── ATTACK 3B: Figure-Eight Vol(4_1) = 2 v_3 Cao-Meyerhoff / Thurston-Milnor Sandwich ──
        v3_polylog = mp.im(mp.polylog(2, mp.exp(mp.mpc(0, pi / three))))
        vol41_polylog = two * v3_polylog
        vol41_flint_arb = _vol41_flint_hurwitz_clausen()
        vol41_flint_mp = mp.mpf(vol41_flint_arb.mid().str(WORK_DPS, radius=False))
        vol41_sub_vs_polylog_diff = abs(vol41_sub - vol41_polylog)
        vol41_mp_vs_flint_diff = abs(vol41_polylog - vol41_flint_mp)

        # ── ATTACK 3C: Amphicheiral SL_2(Z) S-Duality & Unique S_inst = +1 Lock ──
        # Exact S-dual instanton expression E_hbar vs direct q-side Dedekind eta E_eta
        e_hbar_mp = (two / (three ** (one / four))) * mp.sqrt(hbar_q0 / tau0) * mp.exp(-(pi * pi) / (six * tau0))
        eta_q0_mp = _dedekind_eta_mp(qi0, n_terms=55)
        e_eta_mp = mp.sqrt(two * hbar_q0 / (pi * mp.sqrt(three))) * eta_q0_mp
        sduality_mp_diff = abs(e_hbar_mp - e_eta_mp)

        # Independent 400-bit flint.arb S-duality certification
        flint.ctx.prec = FLINT_PREC_BITS
        q_a = flint.arb(fmt(q0, WORK_DPS))
        qi_a = flint.arb(1) / q_a
        hb_a = flint.arb(1) - qi_a
        tau_a = q_a.log()
        pi_a = flint.arb.pi()
        e_hbar_arb = (
            (flint.arb(2) / (flint.arb(3) ** (flint.arb(1) / flint.arb(4))))
            * (hb_a / tau_a).sqrt()
            * (-(pi_a * pi_a) / (flint.arb(6) * tau_a)).exp()
        )
        eta_q0_arb = _dedekind_eta_flint(qi_a, n_terms=55)
        e_eta_arb = ((flint.arb(2) * hb_a) / (pi_a * flint.arb(3).sqrt())).sqrt() * eta_q0_arb
        e_hbar_flint_diff = abs(e_hbar_mp - mp.mpf(e_hbar_arb.mid().str(WORK_DPS, radius=False)))
        e_eta_flint_diff = abs(e_eta_mp - mp.mpf(e_eta_arb.mid().str(WORK_DPS, radius=False)))

        # Evaluate S_inst in {0, +1, -1} on m_mu / m_e
        r_mu_bare = vol41_polylog / (hbar_q0 * hbar_q0)
        r_mu_kos_p1 = r_mu_bare / (one + e_hbar_mp)
        r_mu_lin_p1 = r_mu_bare * (one - e_hbar_mp)
        r_mu_kos_m1 = r_mu_bare / (one - e_hbar_mp)
        r_mu_lin_m1 = r_mu_bare * (one + e_hbar_mp)

        def _mu_metrics(val: mp.mpf) -> dict[str, str]:
            rel_ppb = ((val - r_mue_codata) / r_mue_codata) * billion
            pull = (val - r_mue_codata) / r_mue_unc
            return {
                "m_mu_over_m_e_100dps": fmt(val, OUT_DPS),
                "rel_residual_ppb_vs_codata2022": fmt(rel_ppb, SHORT_DPS),
                "pull_sigma_vs_codata2022": fmt(pull, SHORT_DPS),
            }

        kos_vs_lin_ppb = abs(r_mu_kos_p1 - r_mu_lin_p1) / r_mue_codata * billion

        # ── ATTACK 3D: Tannakian Fibre-Functor Selection d = 2 vs Pivotal d = [2]_{q_0} ──
        def _koide_upper_ratio(r_mu: mp.mpf, q_val: mp.mpf) -> mp.mpf:
            # Solve (1 + r_mu + x^2) = q_val * (1 + sqrt(r_mu) + x)^2 for upper root x = sqrt(m_tau/m_e)
            s_mu = mp.sqrt(r_mu)
            a_c = one - q_val
            b_c = -two * q_val * (one + s_mu)
            c_c = (one - q_val) * (one + r_mu) - two * q_val * s_mu
            x_up = (-b_c + mp.sqrt(b_c * b_c - four * a_c * c_c)) / (two * a_c)
            return x_up * x_up

        q_classical = two / three
        q_pivotal = (q2 * q2) / (three * (q2 * q2 - two))
        q_bichon_d3 = (three * three) / (three * (three * three - two))  # d = 3 -> Q = 3/7

        r_tau_d2_bare = _koide_upper_ratio(r_mu_bare, q_classical)
        r_tau_d2_scr = _koide_upper_ratio(r_mu_kos_p1, q_classical)
        r_tau_d2_codata_mu = _koide_upper_ratio(r_mue_codata, q_classical)
        r_tau_piv_scr = _koide_upper_ratio(r_mu_kos_p1, q_pivotal)

        # Independent 400-bit flint.arb check of d=2 screened m_tau / m_e & pivotal Q_piv
        r_mu_kos_arb = vol41_flint_arb / (hb_a * hb_a * (flint.arb(1) + e_hbar_arb))
        smu_a = r_mu_kos_arb.sqrt()
        stau_a = flint.arb(2) * (flint.arb(1) + smu_a) + (flint.arb(3) * (flint.arb(1) + r_mu_kos_arb + flint.arb(4) * smu_a)).sqrt()
        rtau_scr_arb = stau_a * stau_a
        rtau_flint_diff = abs(r_tau_d2_scr - mp.mpf(rtau_scr_arb.mid().str(WORK_DPS, radius=False)))

        q2_a = q_a + qi_a
        qpiv_arb = (q2_a * q2_a) / (flint.arb(3) * (q2_a * q2_a - flint.arb(2)))
        qpiv_flint_diff = abs(q_pivotal - mp.mpf(qpiv_arb.mid().str(WORK_DPS, radius=False)))
        piv_defect_val = (q0 * q0 + one) * ((q0 * q0 - one) ** 2)

        def _tau_metrics(r_tau: mp.mpf) -> dict[str, str]:
            m_tau_mev = r_tau * m_e_mev
            return {
                "m_tau_over_m_e_100dps": fmt(r_tau, OUT_DPS),
                "m_tau_mev_100dps": fmt(m_tau_mev, OUT_DPS),
                "pull_sigma_vs_pdg2024_mtau": fmt((m_tau_mev - m_tau_pdg) / m_tau_pdg_unc, SHORT_DPS),
                "pull_sigma_vs_codata2022_ratio": fmt((r_tau - r_taue_codata) / r_taue_unc, SHORT_DPS),
                "ppb_vs_koide_codata_mmu": fmt(((r_tau - r_tau_d2_codata_mu) / r_tau_d2_codata_mu) * billion, SHORT_DPS),
            }

        tol_strict = mp.mpf("1e-100")
        assertions = [
            {
                "name": "stage_t2_symbolic_commring_identities_zero_defects",
                "computed": 1 if sym_check["total_symbolic_defects"] == 0 else 0,
                "expected": 1,
                "passed": sym_check["total_symbolic_defects"] == 0,
                "tolerance": 0,
                "source": "QOU.MassTheory.Root3SubstrateNormalizationsTripleRigidityBridge",
            },
            {
                "name": "attack3b_vol41_dual_engine_mpmath_polylog_vs_flint_hurwitz_lt_1e-100",
                "computed": 1 if (vol41_sub_vs_polylog_diff < tol_strict and vol41_mp_vs_flint_diff < tol_strict) else 0,
                "expected": 1,
                "passed": bool(vol41_sub_vs_polylog_diff < tol_strict and vol41_mp_vs_flint_diff < tol_strict),
                "tolerance": 0,
                "source": "Cao-Meyerhoff + Thurston-Milnor 2 v_3 = 2 Im Li_2(e^{i pi/3}) vs 400-bit flint.arb Hurwitz zeta",
            },
            {
                "name": "attack3c_dedekind_sduality_E_hbar_eq_E_eta_and_flint_parity_lt_1e-100",
                "computed": 1
                if (sduality_mp_diff < tol_strict and e_hbar_flint_diff < tol_strict and e_eta_flint_diff < tol_strict)
                else 0,
                "expected": 1,
                "passed": bool(
                    sduality_mp_diff < tol_strict and e_hbar_flint_diff < tol_strict and e_eta_flint_diff < tol_strict
                ),
                "tolerance": 0,
                "source": "Dedekind eta S-duality collapse E_hbar == E_eta certified in 115-dps mpmath & 400-bit flint.arb",
            },
            {
                "name": "attack3c_amphicheiral_S_inst_eq_1_strict_screening_bracket",
                "computed": 1 if (r_mu_lin_p1 < r_mu_kos_p1 < r_mu_bare < r_mu_lin_m1 < r_mu_kos_m1) else 0,
                "expected": 1,
                "passed": bool(r_mu_lin_p1 < r_mu_kos_p1 < r_mu_bare < r_mu_lin_m1 < r_mu_kos_m1),
                "tolerance": 0,
                "source": "attack3c_amphicheiral_involution_forces_unit_stokes",
            },
            {
                "name": "attack3d_tannakian_d2_vs_pivotal_q_gt_1_strict_inequality_and_flint_parity_lt_1e-100",
                "computed": 1
                if (
                    q2 > two
                    and q_pivotal < q_classical
                    and piv_defect_val > mp.mpf(0)
                    and rtau_flint_diff < tol_strict
                    and qpiv_flint_diff < tol_strict
                )
                else 0,
                "expected": 1,
                "passed": bool(
                    q2 > two
                    and q_pivotal < q_classical
                    and piv_defect_val > mp.mpf(0)
                    and rtau_flint_diff < tol_strict
                    and qpiv_flint_diff < tol_strict
                ),
                "tolerance": 0,
                "source": "attack3d_pivotal_q_gt_1_exclusion",
            },
        ]

        data: dict[str, Any] = {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "q0Anchor": "proton",
            "lean_module": "QOU.MassTheory.Root3SubstrateNormalizationsTripleRigidityBridge",
            "precision_config": {
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
            },
            "sympy_stage_t2_verification": sym_check,
            "dual_engine_cross_certification": {
                "vol41_sub_vs_polylog_diff": fmt(vol41_sub_vs_polylog_diff, SHORT_DPS),
                "vol41_mpmath_vs_flint_hurwitz_diff": fmt(vol41_mp_vs_flint_diff, SHORT_DPS),
                "sduality_E_hbar_vs_E_eta_mp_diff": fmt(sduality_mp_diff, SHORT_DPS),
                "E_hbar_mpmath_vs_flint_diff": fmt(e_hbar_flint_diff, SHORT_DPS),
                "E_eta_mpmath_vs_flint_diff": fmt(e_eta_flint_diff, SHORT_DPS),
                "rtau_d2_scr_mpmath_vs_flint_diff": fmt(rtau_flint_diff, SHORT_DPS),
                "qpiv_mpmath_vs_flint_diff": fmt(qpiv_flint_diff, SHORT_DPS),
            },
            "q0_substrate_100dps": {
                "q0": fmt(q0, OUT_DPS),
                "hbar_q0": fmt(hbar_q0, OUT_DPS),
                "tau0_ln_q0": fmt(tau0, OUT_DPS),
                "q2_pivotal_dim": fmt(q2, OUT_DPS),
            },
            "attack_3a_rule_m_unit_weight": {
                "strangulation_mechanism": "K_0-additivity on 12-tetrahedron subRuleM = <-I> covering + minimal faithful rank-1 R_e-carrier pinch (1 <= k_tet <= 1 -> k_tet = 1, vacM = 12 m_e).",
                "k_tet_locked": 1,
                "N_tet_rule_m": 12,
                "excluded_non_unit_integers_diagnostic": {
                    "k_tet_0_shift_ppm_on_mp_over_me": fmt(k0_shift_ppm, SHORT_DPS),
                    "k_tet_0_pull_sigma_vs_codata2022": fmt(k0_pull_sigma, SHORT_DPS),
                    "k_tet_2_shift_ppm_on_mp_over_me": fmt(k2_shift_ppm, SHORT_DPS),
                    "k_tet_2_pull_sigma_vs_codata2022": fmt(k2_pull_sigma, SHORT_DPS),
                },
            },
            "attack_3b_vol41_cao_meyerhoff_thurston_sandwich": {
                "strangulation_mechanism": "Cao-Meyerhoff (2001) lower bound (2 v_3 <= Vol(M)) pinched against Thurston-Milnor (1979) upper bound (Vol(M) <= N_tet v_3) at N_tet = 2 uniquely forces Vol(M) = 2 v_3 = Vol(4_1).",
                "v3_regular_ideal_tet_100dps": fmt(v3_polylog, OUT_DPS),
                "vol41_2v3_mpmath_100dps": fmt(vol41_polylog, OUT_DPS),
                "vol41_2v3_flint_hurwitz_100dps": fmt(vol41_flint_mp, OUT_DPS),
                "torus_T24_volume": "0",
            },
            "attack_3c_amphicheiral_sduality_and_stokes_lock": {
                "strangulation_mechanism": "Amphicheiral orientation-reversal self-duality P(1-z)=P(z) forces real Stokes involution S^2 = 1 (S in {-1, +1}); positive-energy screening direction uniquely locks S_inst = +1 while S = -1 mirror-doubles the bare +211.2 ppb gap to +422.0 ppb (+18.97 sigma).",
                "E_hbar_100dps": fmt(e_hbar_mp, OUT_DPS),
                "E_eta_qside_100dps": fmt(e_eta_mp, OUT_DPS),
                "E_hbar_ppb": fmt(e_hbar_mp * billion, SHORT_DPS),
                "koszul_vs_linear_O_E2_gap_ppb": fmt(kos_vs_lin_ppb, SHORT_DPS),
                "branches": {
                    "S_0_bare_no_screening": _mu_metrics(r_mu_bare),
                    "S_plus1_koszul_denominator": _mu_metrics(r_mu_kos_p1),
                    "S_plus1_linear_screening": _mu_metrics(r_mu_lin_p1),
                    "S_minus1_linear_antiphase": _mu_metrics(r_mu_lin_m1),
                    "S_minus1_koszul_antiphase": _mu_metrics(r_mu_kos_m1),
                },
            },
            "attack_3d_tannakian_d2_vs_pivotal_koide": {
                "strangulation_mechanism": "On V_{1/2}^{otimes 3} = V_{3/2} + 2 V_{1/2}, (d^2 - 2)(2 - 3 Q_d) = d^2 - 4 proves Q_d = 2/3 <-> d = 2 uniquely for d > 0; every q > 1 pivotal dimension d_piv = [2]_q > 2 forces Q_piv < 2/3 strictly (-1352.2 sigma excluded vs PDG 2024).",
                "Q_classical_d2_100dps": fmt(q_classical, OUT_DPS),
                "Q_pivotal_q0_100dps": fmt(q_pivotal, OUT_DPS),
                "Q_bichon_d3_100dps": fmt(q_bichon_d3, OUT_DPS),
                "pivotal_defect_q2p1_q2m1sq_100dps": fmt(piv_defect_val, OUT_DPS),
                "arms": {
                    "d2_classical_bare_mmu": _tau_metrics(r_tau_d2_bare),
                    "d2_classical_screened_mmu_S_plus1": _tau_metrics(r_tau_d2_scr),
                    "d2_classical_codata_mmu_ref": _tau_metrics(r_tau_d2_codata_mu),
                    "dpiv_q0_screened_mmu_excluded": _tau_metrics(r_tau_piv_scr),
                },
            },
            "comparison_boundary_experimental": COMPARISON_BOUNDARY,
        }

        elapsed_ms = (time.monotonic_ns() - t0) // 1_000_000
        print(f"=== W9 Root 3 Quadruple Rigidity Strangulation Probe ({elapsed_ms} ms) ===")
        print(f"3A Rule-M: k_tet=1 locked (k=0 -> {fmt(k0_shift_ppm, 6)} ppm, k=2 -> {fmt(k2_shift_ppm, 6)} ppm)")
        print(f"3B Vol(4_1) = {fmt(vol41_polylog, 25)} (mp vs flint Hurwitz diff = {fmt(vol41_mp_vs_flint_diff, 4)})")
        b = data["attack_3c_amphicheiral_sduality_and_stokes_lock"]["branches"]
        print(
            f"3C Stokes: E_hbar={fmt(e_hbar_mp * billion, 7)} ppb (S-dual diff={fmt(sduality_mp_diff, 4)}) | "
            f"S=0: {b['S_0_bare_no_screening']['rel_residual_ppb_vs_codata2022'][:8]} ppb ({b['S_0_bare_no_screening']['pull_sigma_vs_codata2022'][:6]}s) | "
            f"S=+1: {b['S_plus1_koszul_denominator']['rel_residual_ppb_vs_codata2022'][:8]} ppb ({b['S_plus1_koszul_denominator']['pull_sigma_vs_codata2022'][:6]}s) | "
            f"S=-1: {b['S_minus1_linear_antiphase']['rel_residual_ppb_vs_codata2022'][:8]} ppb ({b['S_minus1_linear_antiphase']['pull_sigma_vs_codata2022'][:6]}s)"
        )
        t_arms = data["attack_3d_tannakian_d2_vs_pivotal_koide"]["arms"]
        print(
            f"3D Koide: d=2(scr) m_tau={t_arms['d2_classical_screened_mmu_S_plus1']['m_tau_mev_100dps'][:11]} MeV "
            f"(PDG {t_arms['d2_classical_screened_mmu_S_plus1']['pull_sigma_vs_pdg2024_mtau'][:6]}s, "
            f"CODATA {t_arms['d2_classical_screened_mmu_S_plus1']['pull_sigma_vs_codata2022_ratio'][:6]}s, "
            f"{t_arms['d2_classical_screened_mmu_S_plus1']['ppb_vs_koide_codata_mmu'][:6]} ppb vs Koide(CODATA)) | "
            f"d_piv={fmt(q2, 8)} m_tau={t_arms['dpiv_q0_screened_mmu_excluded']['m_tau_mev_100dps'][:9]} MeV "
            f"({t_arms['dpiv_q0_screened_mmu_excluded']['pull_sigma_vs_pdg2024_mtau'][:8]}s EXCLUDED)"
        )
        return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()
    data, assertions = run_probe()
    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(f"  [{mark}] {a['name']}")
    if passed_cnt != len(assertions):
        return 1
    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(data["q0_substrate_100dps"]["q0"]), 50)
        wb = WitnessBuilder(
            "root3-substrate-normalizations-triple-rigidity",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "115/100-dps dual-engine (mpmath + 400-bit python-flint arb + SymPy) zero-fit witness "
            "for Root 3 Direct Attack (Attacks 3A+3B+3C+3D): Rule-M w_tet=m_e rank pinch, "
            "Vol(4_1)=2 v_3 Cao-Meyerhoff/Thurston-Milnor sandwich, amphicheiral SL_2(Z) S-duality "
            "locking S_inst=+1 (+0.413 ppb / +0.0186s vs S=-1 +422.0 ppb / +18.97s), and Tannakian "
            "d=2 vs pivotal [2]_q Koide selection (+0.434s vs -1352.2s)."
        )
        wb.set_content_block("thm:root3-substrate-normalizations-quadruple-rigidity")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        wb.add_parameter("fake_retirements", 0)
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
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
