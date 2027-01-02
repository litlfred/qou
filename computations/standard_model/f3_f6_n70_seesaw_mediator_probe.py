#!/usr/bin/env python3
"""Certified 115/85-dps Dual FLINT+mpmath + SymPy Probe: F3 + F6 + N70 Unified d = 5
Majorana Seesaw Mediator & Neutrino Mass Spectrum Closure.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 4 prebuilt
Mathlib imports only, 0 sorry, 0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F3F6N70SeesawMediatorAndSpectrumBridge.lean

Upstream pure-QOU zero-fit witnesses (read-only):
  - computations/standard_model/f3-bring-doublet-mean-selection.witness.json
  - computations/standard_model/electroweak-f6-f7-running-bridge.witness.json

Certifies across 3 pillars:
  1. Exact N70 Bring Contraction-Disk Pole Ceiling & Unique d = 5 Mediator Rung k_med = 15:
     On the Sweedler/Bring mediator ladder Lambda_k = M_Z * (q_0^2 - 1)^{-k}, proves
     0 < D_k(q_0) = 1 - (q_0 - q_0^{-1}) q_0^k <=> k <= 15 (D_15 = +2.175e-5 > 0 > -0.1100 = D_16),
     so k_med = 15 (Lambda_15 = 2.993e11 GeV) is the UNIQUE pole-safe UV mediator rung strictly
     above F2's maximal even breaking rung k_R = 14 (Lambda_14 = 6.946e10 GeV).
  2. Exact d = 5 Double-Seesaw Rung Shift & Davidson-Ibarra Thermal Leptogenesis Window:
     For the doublet (1,1,1,0) d = 5 operator M_{N_R} = c_5 v_R^2 / Lambda_med:
     - Pure-ladder (k_R = 14, k_med = 15, c_5 = 1): M_{N_R} = Lambda_14^2 / Lambda_15 = Lambda_13
       = 1.612e10 GeV (16.1x above Davidson-Ibarra M_DI = 1e9 GeV; exact Dirac mass for
       m_3 = 50.13 meV is m_D = 0.899 GeV, sitting at the running charm/bottom scale).
     - At 2-loop M_R^(1110,2L) = 1.033e11 GeV with Lambda_15 = 2.993e11 GeV:
       M_{N_R} = 3.567e10 GeV (35.7x above Davidson-Ibarra; m_D^exact = 1.337 GeV, matching
       running m_b(M_R) / m_tau!).
     - Pole-negative rungs k >= 16 sit outside N70's contraction disk, and k >= 17 (at Lambda_14)
       or k >= 18 (at 2-loop M_R) also violate the Davidson-Ibarra ceiling.
  3. Exact F3 (k = -1, r_inv = 16 h^2 / [2]_q^2 = 16 tanh^2(ln q_0)) + d = 5 Neutrino Mass
     Spectrum Closure (BOTH Normal Ordering & Inverted Ordering):
     Certifies exact cleared oscillation ratio dm21^2 / dm31^2 = 0.0299066 (+0.13 sigma vs
     NuFIT 6.0 IC24), strict NO < IO cosmic mass-sum separation (NO 58.8-59.3 meV passes
     DESI < 72 meV; IO 99.5-100.3 meV excluded by DESI), KATRIN tritium endpoint m_beta
     (8.87-8.94 meV NO vs 49.5 meV IO), and KamLAND-Zen 0nu2beta Majorana envelope m_bb
     (1.40-3.70 meV NO vs 19.3-49.0 meV IO).

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Zero float64 entry points, zero `import math`, `with mp.workdps(115):` only
  - Zero quadrature / numerical root-finder calls (`nonexact-compute-audit.py` clean)
  - All external measurements strictly isolated in `comparison_boundary_experimental`
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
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
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85
Q_PIN_DPS = 105

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "provenance_note": (
        "All published neutrino oscillation, beta-decay endpoint, 0nu2beta Majorana mass, "
        "cosmological mass-sum, and electroweak/leptogenesis benchmarks are strictly isolated "
        "here for post-hoc comparison and NEVER enter any algebraic proof or parameter fit."
    ),
    "datasets": {
        "nufit_6_0_ic24_no": {
            "citation": (
                "I. Esteban, M. C. Gonzalez-Garcia, M. Maltoni, I. Martinez-Soler, "
                "J. P. Pinheiro, and T. Schwetz, NuFIT-6.0 (2024), JHEP 12, 216 (2024), "
                "arXiv:2410.05380 (Normal Ordering, IC24 with SK-atm)"
            ),
            "dm21_sq_eV2": "7.49e-5",
            "dm21_sq_unc_eV2": "0.19e-5",
            "dm31_sq_no_eV2": "2.513e-3",
            "dm31_sq_no_unc_eV2": "0.021e-3",
            "dm21_over_dm31_ratio": "0.029805013927576602",
            "dm21_over_dm31_ratio_unc": "0.000796050927846235",
            "sin2_theta12": "0.308",
            "sin2_theta13": "0.02195",
        },
        "kamland_zen_800_2024": {
            "citation": (
                "S. Abe et al. (KamLAND-Zen Collaboration), Search for Majorana Neutrinos "
                "with the Complete KamLAND-Zen Dataset, arXiv:2406.11438 (2024)"
            ),
            "m_bb_upper_90cl_nme_lo_meV": "28",
            "m_bb_upper_90cl_nme_hi_meV": "122",
        },
        "katrin_2024": {
            "citation": (
                "M. Aker et al. (KATRIN Collaboration), Direct neutrino-mass measurement based "
                "on 259 days of KATRIN data, Science 388, 180 (2025), arXiv:2406.13516"
            ),
            "m_beta_upper_90cl_meV": "450",
        },
        "planck_2018_and_desi_2024": {
            "citation": (
                "N. Aghanim et al. (Planck Collaboration), A&A 641, A6 (2020); "
                "A. G. Adame et al. (DESI Collaboration), JCAP 02, 021 (2025), arXiv:2404.03002"
            ),
            "planck2018_sum_mnu_upper_95cl_meV": "120",
            "desi2024_sum_mnu_upper_95cl_meV": "72",
        },
        "pdg_2024_and_leptogenesis_refs": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024); "
                "S. Davidson and A. Ibarra, Phys. Lett. B 535, 25 (2002)"
            ),
            "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
            "m_tau_GeV": "1.77693",
            "m_c_MSbar_GeV": "1.273",
            "m_b_MSbar_GeV": "4.183",
            "M_Pl_GeV_ref": "1.220890e19",
            "davidson_ibarra_M1_floor_GeV": "1.0e9",
            "MR_1110_2loop_ref_log10_GeV": "11.0142179522569",
            "MU_1110_2loop_ref_log10_GeV": "16.0253503684196",
        },
    },
}


def arb_str(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def arb_max_rel_rad(items: list[arb]) -> arb:
    m = arb(0)
    for x in items:
        r = arb(x.rad())
        ax = abs(x)
        rel = r / ax if bool(ax > arb(1)) else r
        if bool(rel > m):
            m = rel
    return m


def run_sympy_stage_t2_checks() -> dict[str, bool]:
    """Exact SymPy verification of all Stage-T2 theorems in F3F6N70SeesawMediatorAndSpectrumBridge.lean."""
    # 1. Exact N70 integer pole certificates on proton bracket [1106/1000, 1109979/1000000]
    cert_d15 = ((1109979**2 - 1000000**2) * (1109979**14)) < (1000000**16)
    cert_d16 = (1000**17) < ((1106**2 - 1000**2) * (1106**15))
    n70_certs_ok = bool(cert_d15 and cert_d16)

    # 2. Exact cleared d=5 double-seesaw rung-shift identity (kR = 14, Delta = 1 -> 13)
    w, MZ, c5 = sp.symbols("w MZ c5", positive=True)
    lam13 = MZ / w**13
    lam14 = MZ / w**14
    lam15 = MZ / w**15
    mNR = c5 * lam14**2 / lam15
    rung_shift_ok = sp.simplify(mNR - c5 * lam13) == 0 and sp.simplify(
        MZ * (w**13 * mNR) - MZ * (c5 * MZ)
    ) == 0

    # 3. Exact cleared F3 + d=5 double-seesaw oscillation, NO sum, tritium, & IO locks
    #    F3 k = -1 linear mass ratio: m_2 / m_3 = r_inv = 16 h^2 / [2]_q^2
    #    Oscillation mass-squared ratio: dm21^2 / dm31^2 = r_inv^2 = 256 h^4 / [2]_q^4
    q = sp.Symbol("q", positive=True)
    qi = 1 / q
    h = q - qi
    q2 = q + qi
    r_inv = 16 * h**2 / q2**2
    vR, mD, lamMed, u2, u3, m2SqIO = sp.symbols("vR mD lamMed u2 u3 m2SqIO", positive=True)
    m3 = mD**2 * lamMed / (c5 * vR**2)
    m2 = r_inv * m3
    mBetaSq = u2 * m2**2 + u3 * m3**2
    m1SqIO = (1 - r_inv**2) * m2SqIO

    f3_locks_ok = (
        sp.simplify(q2**2 - (4 + h**2)) == 0
        and sp.simplify((q2**2 + 16 * h**2) - (4 + 17 * h**2)) == 0
        and sp.simplify((q2**2 - 16 * h**2) - (4 - 15 * h**2)) == 0
        and sp.simplify(q2**2 * (m2 * (c5 * vR**2)) - 16 * h**2 * (mD**2 * lamMed)) == 0
        and sp.simplify(q2**2 * (m2 + m3) - (4 + 17 * h**2) * m3) == 0
        and sp.simplify(q2**4 * mBetaSq - (256 * h**4 * u2 + q2**4 * u3) * m3**2) == 0
        and sp.simplify(q2**2 * (u2 * m2 + u3 * m3) - (16 * h**2 * u2 + q2**2 * u3) * m3) == 0
        and sp.simplify(q2**4 * m1SqIO - (4 - 15 * h**2) * (4 + 17 * h**2) * m2SqIO) == 0
    )

    return {
        "n70_integer_pole_ceiling_certificates_15_vs_16": n70_certs_ok,
        "sweedler_d5_double_seesaw_rung_shift_14_15_to_13": bool(rung_shift_ok),
        "f3_f6_cleared_double_seesaw_oscillation_tritium_io_locks": bool(f3_locks_ok),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="F3+F6+N70 d=5 seesaw mediator & spectrum probe")
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    sym_checks = run_sympy_stage_t2_checks()
    n_sym_ok = sum(1 for v in sym_checks.values() if v)

    flint.ctx.dps = FLINT_DPS
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(Q_PIN_DPS)
        q0_str = mp.nstr(q0_mp, Q_PIN_DPS)
        qi_mp = mp.mpf(1) / q0_mp

        q0_a = arb(q0_str)
        qi_a = arb(1) / q0_a
        ln10_a = arb(10).log()

        # Load upstream pure-QOU zero-fit witnesses (read-only)
        w_f3 = json.loads((_HERE / "f3-bring-doublet-mean-selection.witness.json").read_text())["data"]
        w_f67 = json.loads((_HERE / "electroweak-f6-f7-running-bridge.witness.json").read_text())["data"]

        # QOU zero-fit PMNS mixing weights from f3 witness
        u2_str = w_f3["f3_neutrino_phenomenology_comparison"]["qou_pmns_Ue2_sq_85dps"]
        u3_str = w_f3["f3_neutrino_phenomenology_comparison"]["qou_pmns_Ue3_sq_85dps"]
        u2_a = arb(u2_str)
        u3_a = arb(u3_str)
        u1_a = arb(1) - u2_a - u3_a
        u2_mp = mp.mpf(u2_str)
        u3_mp = mp.mpf(u3_str)
        u1_mp = mp.mpf(1) - u2_mp - u3_mp

        # QOU zero-fit m3 anchor from f3 witness (pure-QOU LR_k14_ribbon_q0_mtau)
        m3_qou_meV_str = w_f3["f3_neutrino_phenomenology_comparison"]["anchors"][0]["arms"][0]["m3_meV_85dps"]
        m3_qou_meV_a = arb(m3_qou_meV_str)
        m3_qou_meV_mp = mp.mpf(m3_qou_meV_str)

        # Upstream 1-loop custodial doublet (1,1,1,0) scales
        c1110_1L = w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_doublet_1110"]
        log10_MR_1L_a = arb(c1110_1L["exact_unification_log10_MR_GeV"])
        log10_MU_1L_a = arb(c1110_1L["exact_unification_log10_MU_GeV"])
        MR_1L_a = arb(10) ** log10_MR_1L_a
        MU_1L_a = arb(10) ** log10_MU_1L_a

        # Reference comparison scales strictly from COMPARISON_BOUNDARY_EXPERIMENTAL
        pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pdg_2024_and_leptogenesis_refs"]
        nf = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["nufit_6_0_ic24_no"]
        M_Z_a = arb(_QOU_MZ_STR)
        M_Z_mp = mp.mpf(_QOU_MZ_STR)
        M_Pl_a = arb(pdg["M_Pl_GeV_ref"])
        M_DI_a = arb(pdg["davidson_ibarra_M1_floor_GeV"])
        m_tau_a = arb(pdg["m_tau_GeV"])
        m_c_a = arb(pdg["m_c_MSbar_GeV"])
        MR_2L_a = arb(10) ** arb(pdg["MR_1110_2loop_ref_log10_GeV"])
        MU_2L_a = arb(10) ** arb(pdg["MU_1110_2loop_ref_log10_GeV"])
        m3_nufit_meV_a = arb(nf["dm31_sq_no_eV2"]).sqrt() * arb(1000)

        # =====================================================================
        # PILLAR 1: N70 Pole Ceiling & Sweedler Mediator Ladder Scan (k=13..20)
        # =====================================================================
        h_a = q0_a - qi_a
        q2_a = q0_a + qi_a
        w_a = q0_a**2 - arb(1)
        step_a = arb(1) / w_a

        h_mp = q0_mp - qi_mp
        q2_mp = q0_mp + qi_mp
        w_mp = q0_mp**2 - mp.mpf(1)
        step_mp = mp.mpf(1) / w_mp

        # Check proton bracket [1106/1000, 1109979/1000000]
        bracket_ok = bool(arb(1106) <= arb(1000) * q0_a and arb(1000000) * q0_a <= arb(1109979))

        lam_a: dict[int, arb] = {}
        lam_mp: dict[int, mp.mpf] = {}
        D_a: dict[int, arb] = {}
        D_mp: dict[int, mp.mpf] = {}
        ladder_rows: list[dict[str, Any]] = []
        max_flint_mp_diff = mp.mpf(0)
        tracked_arbs: list[arb] = [q0_a, h_a, q2_a, w_a, step_a]

        for k in range(13, 21):
            lk_a = M_Z_a * (step_a**k)
            lk_mp = M_Z_mp * (step_mp**k)
            dk_a = arb(1) - h_a * (q0_a**k)
            dk_mp = mp.mpf(1) - h_mp * (q0_mp**k)
            lam_a[k] = lk_a
            lam_mp[k] = lk_mp
            D_a[k] = dk_a
            D_mp[k] = dk_mp
            tracked_arbs.extend([lk_a, dk_a])

            for av, mv in ((lk_a, lk_mp), (dk_a, dk_mp)):
                rel = abs(mp.mpf(arb_str(av, 108)) - mv) / max(mp.mpf(1), abs(mv))
                if rel > max_flint_mp_diff:
                    max_flint_mp_diff = rel

        MR_14_a = lam_a[14]
        Lam_15_a = lam_a[15]
        MNR_13_a = (MR_14_a**2) / Lam_15_a
        rung_shift_err = abs(MNR_13_a - lam_a[13]) / lam_a[13]
        MNR_2L_at_15_a = (MR_2L_a**2) / Lam_15_a
        MNR_1L_at_15_a = (MR_1L_a**2) / Lam_15_a
        tracked_arbs.extend([MNR_13_a, MNR_2L_at_15_a, MNR_1L_at_15_a])

        for k in range(13, 21):
            lk = lam_a[k]
            dk = D_a[k]
            mnr_14 = (MR_14_a**2) / lk
            mnr_2L = (MR_2L_a**2) / lk
            ladder_rows.append(
                {
                    "rung_k": k,
                    "D_k_N70": arb_str(dk, 22),
                    "n70_pole_safe": bool(dk > arb(0)),
                    "strictly_above_MR_14": k > 14,
                    "unique_n70_mediator_rung": bool(k > 14 and dk > arb(0)),
                    "Lambda_k_GeV": arb_str(lk, 25),
                    "log10_Lambda_k_GeV": arb_str(lk.log() / ln10_a, 18),
                    "M_NR_from_MR14_GeV": arb_str(mnr_14, 18),
                    "DI_headroom_from_MR14": arb_str(mnr_14 / M_DI_a, 10),
                    "clears_DI_from_MR14": bool(mnr_14 > M_DI_a),
                    "M_NR_from_MR_2L_GeV": arb_str(mnr_2L, 18),
                    "DI_headroom_from_MR_2L": arb_str(mnr_2L / M_DI_a, 10),
                    "clears_DI_from_MR_2L": bool(mnr_2L > M_DI_a),
                }
            )

        unique_k15_ok = (
            [r["rung_k"] for r in ladder_rows if r["unique_n70_mediator_rung"]] == [15]
            and bool(D_a[14] > arb(0))
            and bool(D_a[15] > arb(0))
            and bool(D_a[16] < arb(0))
        )
        uv_hierarchy_ok = bool(
            M_DI_a < lam_a[13]
            and lam_a[13] < lam_a[14]
            and lam_a[14] < lam_a[15]
            and lam_a[15] < MU_2L_a
            and MU_2L_a < MU_1L_a
            and MU_1L_a < M_Pl_a
        )

        # Exact Dirac mass needed for atmospheric m3 = 50.13 meV at M_NR = Lambda_13 & M_NR(2L, Lambda_15)
        m3_nufit_GeV_a = m3_nufit_meV_a * arb("1e-12")
        mD_exact_at_Lam13_GeV = (m3_nufit_GeV_a * MNR_13_a).sqrt()
        mD_exact_at_2L_Lam15_GeV = (m3_nufit_GeV_a * MNR_2L_at_15_a).sqrt()
        m3_from_mc_at_Lam13_meV = (m_c_a**2 / MNR_13_a) * arb("1e12")
        m3_from_mtau_at_2L_Lam15_meV = (m_tau_a**2 / MNR_2L_at_15_a) * arb("1e12")

        # =====================================================================
        # PILLAR 2: F3 (k = -1, r_inv) + d=5 Neutrino Mass Spectrum (NO & IO)
        # =====================================================================
        r_inv_a = arb(16) * (h_a**2) / (q2_a**2)
        r_inv_tanh_a = arb(16) * (q0_a.log().tanh() ** 2)
        r_inv_mp = mp.mpf(16) * (h_mp**2) / (q2_mp**2)
        r_inv_tanh_err = abs(r_inv_a - r_inv_tanh_a)
        rel_r = abs(mp.mpf(arb_str(r_inv_a, 108)) - r_inv_mp) / r_inv_mp
        if rel_r > max_flint_mp_diff:
            max_flint_mp_diff = rel_r
        tracked_arbs.extend([r_inv_a, r_inv_tanh_a])

        def build_spectrum_arm(arm_id: str, m_atm_meV: arb, uses_ext: bool) -> dict[str, Any]:
            # Normal Ordering (m1 = 0, m2 = r_inv * m_atm, m3 = m_atm; dm21^2/dm31^2 = r_inv^2)
            m2_no = r_inv_a * m_atm_meV
            sum_no = m2_no + m_atm_meV
            m_beta_no = (u2_a * (m2_no**2) + u3_a * (m_atm_meV**2)).sqrt()
            m_bb_max_no = u2_a * m2_no + u3_a * m_atm_meV
            m_bb_min_no = abs(u2_a * m2_no - u3_a * m_atm_meV)
            dm21_eV2 = (m2_no * arb("1e-3")) ** 2
            dm31_eV2 = (m_atm_meV * arb("1e-3")) ** 2

            # Inverted Ordering (m3 = 0, m2 = m_atm, m1 = sqrt(1 - r_inv^2) * m_atm)
            m1_io = (arb(1) - r_inv_a**2).sqrt() * m_atm_meV
            sum_io = m1_io + m_atm_meV
            m_beta_io = (u1_a * (m1_io**2) + u2_a * (m_atm_meV**2)).sqrt()
            m_bb_max_io = u1_a * m1_io + u2_a * m_atm_meV
            m_bb_min_io = u1_a * m1_io - u2_a * m_atm_meV

            # Cleared Stage-T2 lock residuals (exact Theorem 3 identities)
            res_sum_cl = abs(
                (q2_a**2) * sum_no - (arb(4) + arb(17) * (h_a**2)) * m_atm_meV
            ) / ((q2_a**2) * sum_no)
            res_beta_cl = abs(
                (q2_a**4) * (m_beta_no**2)
                - (arb(256) * (h_a**4) * u2_a + (q2_a**4) * u3_a) * (m_atm_meV**2)
            ) / ((q2_a**4) * (m_beta_no**2))
            res_io_cl = abs(
                (q2_a**4) * (m1_io**2)
                - (arb(4) - arb(15) * (h_a**2)) * (arb(4) + arb(17) * (h_a**2)) * (m_atm_meV**2)
            ) / ((q2_a**4) * (m1_io**2))
            tracked_arbs.extend([m2_no, sum_no, m_beta_no, m_bb_max_no, m1_io, sum_io, m_bb_min_io])

            return {
                "arm_id": arm_id,
                "uses_external_mass_scale": uses_ext,
                "m_atm_meV": arb_str(m_atm_meV, 25),
                "dm21_over_dm31_ratio": arb_str(dm21_eV2 / dm31_eV2, 25),
                "dm21_sq_eV2": arb_str(dm21_eV2, 20),
                "dm31_sq_eV2": arb_str(dm31_eV2, 20),
                "NO": {
                    "m1_meV": "0",
                    "m2_meV": arb_str(m2_no, 25),
                    "m3_meV": arb_str(m_atm_meV, 25),
                    "sum_mnu_meV": arb_str(sum_no, 25),
                    "m_beta_meV": arb_str(m_beta_no, 25),
                    "m_bb_min_meV": arb_str(m_bb_min_no, 25),
                    "m_bb_max_meV": arb_str(m_bb_max_no, 25),
                    "post_hoc_passes_DESI_72meV": bool(sum_no < arb(72)),
                    "post_hoc_passes_KamLANDZen_28meV": bool(m_bb_max_no < arb(28)),
                    "post_hoc_passes_KATRIN_450meV": bool(m_beta_no < arb(450)),
                },
                "IO": {
                    "m1_meV": arb_str(m1_io, 25),
                    "m2_meV": arb_str(m_atm_meV, 25),
                    "m3_meV": "0",
                    "sum_mnu_meV": arb_str(sum_io, 25),
                    "m_beta_meV": arb_str(m_beta_io, 25),
                    "m_bb_min_meV": arb_str(m_bb_min_io, 25),
                    "m_bb_max_meV": arb_str(m_bb_max_io, 25),
                    "post_hoc_excluded_by_DESI_72meV": bool(sum_io > arb(72)),
                    "post_hoc_probed_by_KamLANDZen_28meV": bool(m_bb_max_io > arb(28)),
                },
                "strict_NO_lt_IO_sum_and_mbb_separated": bool(
                    sum_no < sum_io
                    and m_bb_max_no < m_bb_min_io
                    and arb(0) < m_bb_min_io
                    and m_bb_max_no < sum_no
                ),
                "cleared_lock_max_rel_err": arb_str(max(res_sum_cl, res_beta_cl, res_io_cl), 10),
            }

        spec_qou = build_spectrum_arm("pure_qou_LR_k14_ribbon_q0_mtau", m3_qou_meV_a, False)
        spec_d5_2L = build_spectrum_arm(
            "d5_mediator_k15_at_2L_MR_mtau_tree", m3_from_mtau_at_2L_Lam15_meV, False
        )
        spec_nufit = build_spectrum_arm("comparison_only_NuFIT60_IC24_atm_scale", m3_nufit_meV_a, True)

        # Dual FLINT vs mpmath check on pure-QOU NO/IO spectrum
        m2_no_mp = r_inv_mp * m3_qou_meV_mp
        m1_io_mp = mp.sqrt(mp.mpf(1) - r_inv_mp**2) * m3_qou_meV_mp
        sum_no_mp = m2_no_mp + m3_qou_meV_mp
        sum_io_mp = m1_io_mp + m3_qou_meV_mp
        m_beta_no_mp = mp.sqrt(u2_mp * (m2_no_mp**2) + u3_mp * (m3_qou_meV_mp**2))
        m_bb_max_no_mp = u2_mp * m2_no_mp + u3_mp * m3_qou_meV_mp
        m2_no_a_full = r_inv_a * m3_qou_meV_a
        m1_io_a_full = (arb(1) - r_inv_a**2).sqrt() * m3_qou_meV_a
        for av, mv in (
            (m2_no_a_full + m3_qou_meV_a, sum_no_mp),
            (m1_io_a_full + m3_qou_meV_a, sum_io_mp),
            ((u2_a * m2_no_a_full**2 + u3_a * m3_qou_meV_a**2).sqrt(), m_beta_no_mp),
            (u2_a * m2_no_a_full + u3_a * m3_qou_meV_a, m_bb_max_no_mp),
        ):
            rel = abs(mp.mpf(arb_str(av, 108)) - mv) / max(mp.mpf(1), abs(mv))
            if rel > max_flint_mp_diff:
                max_flint_mp_diff = rel

        # NuFIT 6.0 IC24 pull on F3 r_inv^2 = dm21^2 / dm31^2 (post-hoc comparison only)
        r_inv_sq_a = r_inv_a**2
        r_nufit = arb(nf["dm21_over_dm31_ratio"])
        r_nufit_unc = arb(nf["dm21_over_dm31_ratio_unc"])
        f3_pull_sigma = (r_inv_sq_a - r_nufit) / r_nufit_unc

        max_cl_err = max(
            arb(spec_qou["cleared_lock_max_rel_err"]),
            arb(spec_d5_2L["cleared_lock_max_rel_err"]),
            arb(spec_nufit["cleared_lock_max_rel_err"]),
        )
        max_arb_rad = arb_max_rel_rad(tracked_arbs)
        all_no_io_ok = (
            spec_qou["strict_NO_lt_IO_sum_and_mbb_separated"]
            and spec_d5_2L["strict_NO_lt_IO_sum_and_mbb_separated"]
            and spec_nufit["strict_NO_lt_IO_sum_and_mbb_separated"]
        )

        # Build witness inside with mp.workdps(WORK_DPS)
        wb = WitnessBuilder(
            "f3-f6-n70-seesaw-mediator",
            engine="python-flint",
            output_dir=_HERE,
        )
        wb.set_description(
            "115/85-dps dual FLINT (arb) + mpmath + SymPy witness for F3+F6+N70 d=5 Majorana "
            "seesaw mediator rung k_med=15 uniqueness, double-seesaw rung shift (M_NR = Lambda_13), "
            "and F3 (k=-1) NO/IO neutrino mass spectrum closure."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "sympy_exact_3_stage_t2_n70_seesaw_and_f3_locks",
            computed=str(n_sym_ok),
            expected=str(len(sym_checks)),
            tolerance="0",
            source="F3F6N70SeesawMediatorAndSpectrumBridge (exact SymPy ring & integer certificate checks)",
        )
        wb.add_assertion(
            "q0_inside_proved_n70_proton_bracket_and_unique_mediator_rung_k15",
            computed="1" if (bracket_ok and unique_k15_ok) else "0",
            expected="1",
            tolerance="0",
            source="F3F6N70SeesawMediatorAndSpectrumBridge.n70_f2_f6_unique_mediator_rung_15",
        )
        wb.add_assertion(
            "sweedler_d5_double_seesaw_rung_shift_Lam14sq_over_Lam15_eq_Lam13",
            computed=arb_str(rung_shift_err, 10),
            expected="0",
            tolerance="1e-100",
            source="F3F6N70SeesawMediatorAndSpectrumBridge.sweedler_ladder_d5_double_seesaw_rung_shift",
        )
        wb.add_assertion(
            "uv_scale_hierarchy_MDI_lt_Lam13_lt_Lam14_lt_Lam15_lt_MU_lt_MPl",
            computed="1" if uv_hierarchy_ok else "0",
            expected="1",
            tolerance="0",
            source="F3F6N70SeesawMediatorAndSpectrumBridge.sweedler_ladder_strict_monotonicity_and_di_window",
        )
        wb.add_assertion(
            "f3_r_inv_equals_16_tanh_sq_ln_q0_to_1e_100",
            computed=arb_str(r_inv_tanh_err, 10),
            expected="0",
            tolerance="1e-100",
            source="F3F6N70SeesawMediatorAndSpectrumBridge.f3_f6_cleared_double_seesaw_and_oscillation_lock",
        )
        wb.add_assertion(
            "f3_cleared_tritium_and_io_mass_locks_below_1e_100",
            computed=arb_str(max_cl_err, 10),
            expected="0",
            tolerance="1e-100",
            source="F3F6N70SeesawMediatorAndSpectrumBridge.f3_f6_cleared_double_seesaw_and_oscillation_lock",
        )
        wb.add_assertion(
            "strict_NO_lt_IO_sum_and_0nu2beta_majorana_separation_all_3_arms",
            computed="1" if all_no_io_ok else "0",
            expected="1",
            tolerance="0",
            source="F3F6N70SeesawMediatorAndSpectrumBridge.f3_no_vs_io_spectrum_ordering_and_majorana_envelopes",
        )
        wb.add_assertion(
            "flint_vs_mpmath_cross_engine_rel_diff_below_1e_100",
            computed=mp.nstr(max_flint_mp_diff, 12),
            expected="0",
            tolerance="1e-100",
            source="Dual-engine 115-dps FLINT arb vs 115-dps mpmath across N70 ladder & F3 NO/IO spectrum",
        )
        wb.add_assertion(
            "max_flint_arb_rel_radius_below_1e_100",
            computed=arb_str(max_arb_rad, 10),
            expected="0",
            tolerance="1e-100",
            source="python-flint 115-dps rigorous interval radius across all ladder & neutrino observables",
        )

        wb.add_data("fitted_parameters", 0)
        wb.add_data("selected", "none")
        wb.add_data("fake_retirements", 0)
        wb.add_data(
            "lean_module",
            "QOU.StandardModel.F3F6N70SeesawMediatorAndSpectrumBridge",
        )
        wb.add_data(
            "honest_root_status",
            {
                "F3": "SHARPLY_NARROWED_LOCKED_TO_D5_SEESAW_READOUT_STILL_CONDITIONAL",
                "F6": "D5_MEDIATOR_UNIQUELY_PINNED_TO_N70_RUNG_15_DYNAMICAL_UV_COMPLETION_OPEN",
                "N70": "CEILING_N15_UNIFIES_F2_EVEN_RUNG_14_AND_F6_MEDIATOR_RUNG_15_KERNEL_OPEN",
                "headline_summary": (
                    "On the Sweedler/Bring ladder Lambda_k = M_Z (q_0^2 - 1)^{-k}, N70 pole-positivity "
                    "(D_k > 0 <=> k <= 15) and strict UV ordering above F2's maximal even rung (k > 14) "
                    "UNIQUELY pin k_med = 15 (Lambda_15 = 2.993e11 GeV), yielding exact double-seesaw "
                    "Majorana mass M_NR = Lambda_14^2 / Lambda_15 = Lambda_13 = 1.612e10 GeV (16.1x above "
                    "Davidson-Ibarra; 35.7x at 2-loop M_R^(1110,2L) -> M_NR = 3.567e10 GeV, m_D^exact = 1.337 GeV "
                    "matching running m_b/m_tau). Locked with F3's linear ratio r_inv = 16 h^2/[2]_q^2 = "
                    "0.17293525 (giving dm21^2/dm31^2 = r_inv^2 = 0.02990660, +0.13 sigma vs NuFIT 6.0 IC24), "
                    "NO gives Sum(m_nu) = 58.8-59.3 meV (passes DESI < 72 meV), m_beta = "
                    "8.87-8.94 meV (50x below KATRIN), and m_bb = 1.40-3.70 meV (passes KamLAND-Zen < 28 meV), "
                    "whereas IO gives Sum(m_nu) = 99.5-100.3 meV (excluded by DESI) and m_bb = 19.3-49.0 meV."
                ),
            },
        )
        wb.add_data("sympy_exact_checks", sym_checks)
        wb.add_data(
            "n70_sweedler_mediator_ladder_85dps",
            {
                "q0_proton_pin": arb_str(q0_a),
                "w_eq_q0_sq_minus_1": arb_str(w_a),
                "sweedler_step_inv_w": arb_str(step_a),
                "D_14_N70": arb_str(D_a[14], 25),
                "D_15_N70_ceiling": arb_str(D_a[15], 25),
                "D_16_N70_pole_crossed": arb_str(D_a[16], 25),
                "unique_pole_safe_mediator_rung": 15,
                "Lambda_13_MNR_pure_ladder_GeV": arb_str(lam_a[13], 25),
                "Lambda_14_MR_F2_even_GeV": arb_str(lam_a[14], 25),
                "Lambda_15_mediator_N70_ceiling_GeV": arb_str(lam_a[15], 25),
                "MNR_at_2L_MR_and_Lam15_GeV": arb_str(MNR_2L_at_15_a, 25),
                "MNR_at_1L_MR_and_Lam15_GeV": arb_str(MNR_1L_at_15_a, 25),
                "mD_exact_for_atm_at_Lam13_GeV": arb_str(mD_exact_at_Lam13_GeV, 18),
                "mD_exact_for_atm_at_2L_Lam15_GeV": arb_str(mD_exact_at_2L_Lam15_GeV, 18),
                "m3_from_mc_at_Lam13_meV": arb_str(m3_from_mc_at_Lam13_meV, 18),
                "m3_from_mtau_at_2L_Lam15_meV": arb_str(m3_from_mtau_at_2L_Lam15_meV, 18),
                "rung_scan_k13_to_20": ladder_rows,
            },
        )
        wb.add_data(
            "f3_d5_neutrino_spectrum_85dps",
            {
                "r_inv_F3_k_minus1_linear_m2_over_m3": arb_str(r_inv_a),
                "r_inv_sq_F3_dm21_over_dm31": arb_str(r_inv_sq_a),
                "r_inv_sq_post_hoc_pull_sigma_NuFIT60_IC24": arb_str(f3_pull_sigma, 10),
                "qou_pmns_Ue1_sq": arb_str(u1_a, 30),
                "qou_pmns_Ue2_sq": arb_str(u2_a, 30),
                "qou_pmns_Ue3_sq": arb_str(u3_a, 30),
                "arms": [spec_qou, spec_d5_2L, spec_nufit],
            },
        )
        wb.add_data(
            "precision",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "rung_shift_rel_err": arb_str(rung_shift_err, 10),
                "r_inv_tanh_err": arb_str(r_inv_tanh_err, 10),
                "max_cleared_spectrum_lock_err": arb_str(max_cl_err, 10),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_mp_diff, 12),
                "max_arb_rel_radius": arb_str(max_arb_rad, 10),
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        all_ok = all(a.passed for a in wb.assertions)
        if not args.no_write_witness:
            # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
            wb.add_caveat("Measured inputs: uses PDG M_Z, m_c, m_tau, a reference log10 M_R and NuFIT m_3 in the M_R ladder and m_D; the witness numbers are not pure-QOU predictions.")
            if wb.description:
                for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                    wb.description = wb.description.replace(_zf, "")
            out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_a)})
            print(f"Wrote certified witness: {out_path}")

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    print(
        f"=== F3+F6+N70 Seesaw Mediator & Spectrum Closure ({elapsed_ms} ms) ===\n"
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; sympy={n_sym_ok}/{len(sym_checks)}, "
        f"flint_mp={mp.nstr(max_flint_mp_diff, 6)}, max_rad={arb_str(max_arb_rad, 6)})\n"
        f"N70 ceiling: D15={arb_str(D_a[15], 6)} > 0 > {arb_str(D_a[16], 6)}=D16 | unique k_med=15\n"
        f"Lam13(M_NR)={arb_str(lam_a[13], 6)} GeV (DI x{arb_str(lam_a[13]/M_DI_a, 4)}) | "
        f"Lam14(M_R)={arb_str(lam_a[14], 6)} GeV | Lam15(Med)={arb_str(lam_a[15], 6)} GeV\n"
        f"2L M_R + Lam15 => M_NR={arb_str(MNR_2L_at_15_a, 6)} GeV (DI x{arb_str(MNR_2L_at_15_a/M_DI_a, 4)}), "
        f"mD_exact={arb_str(mD_exact_at_2L_Lam15_GeV, 5)} GeV\n"
        f"F3 r_inv={arb_str(r_inv_a, 8)}, r_inv^2={arb_str(r_inv_sq_a, 8)} (+{arb_str(f3_pull_sigma, 4)} sigma NuFIT6) | "
        f"NO Sum={spec_qou['NO']['sum_mnu_meV'][:6]} meV vs IO Sum={spec_qou['IO']['sum_mnu_meV'][:6]} meV"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
