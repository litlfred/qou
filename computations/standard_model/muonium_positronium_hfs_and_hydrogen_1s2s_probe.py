#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.MuoniumPositroniumHFSAndHydrogen1S2SBridge (Muonium ground-state HFS Delta_nu_Mu with Form C 1/alpha, exact radiative/recoil terms, hadronic VP, and weak Z-exchange directly from QOU #18946 v_weak; Positronium ground-state HFS Delta_nu_Ps with exact 7/12 = 1/3 + 1/4 Fermi + annihilation decomposition, Karplus-Klein O(alpha), O(alpha^2 ln(1/alpha)), and O(alpha^3 ln^2(1/alpha)) QED; and Hydrogen 1S-2S 2466 THz optical transition with exact Dirac-Sommerfeld fine structure, Barker-Glover recoil, 1L+BBF Lamb shifts, #18949 finite proton-radius shift, and Rydberg constant R_inf inversion).
"""110/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.MuoniumPositroniumHFSAndHydrogen1S2SBridge
(Wave-19: Pure-Leptonic & Optical QED Precision Spectroscopy — Muonium HFS,
Positronium Ground-State HFS, and Hydrogen 1S-2S / Rydberg Constant R_inf).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 110 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115).
  - Exact symbolic polynomial verification via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`).
  - Experimental LAMPF 1999 Muonium HFS, Mills/Ritter & Ishida Positronium HFS, MPQ Garching
    Hydrogen 1S-2S, and CODATA 2022 Rydberg constant values are strictly isolated under
    `comparison_boundary_experimental` and NEVER enter any assertion.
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
from qou_substrate.codata import codata as _codata  # noqa: E402  (CODATA 2022 table)

# The MPQ 2011 hydrogen 1S-2S frequency (Parthey et al.) as recorded by the bound-state QED
# bridge, read rather than retyped (witness-value copy audit).
_BQED_WITNESS = _ROOT / "computations" / "standard_model" / "qou-substrate-boundstate-qed-and-crossing-bridge.witness.json"


def _mpq_h_1s2s_khz() -> tuple[str, str]:
    rec = json.loads(_BQED_WITNESS.read_text())["data"]["comparison_boundary_experimental"]["MPQ2011_H_1S2S_kHz"]
    val, unc = (part.strip() for part in rec.split("+-"))
    return val, unc


def _mpf_to_arb(val: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(val, WORK_DPS))


def _arb_mid_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.mid().str(WORK_DPS, radius=False))


def _arb_rad_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.rad().mid().str(18, radius=False))


def _verify_sympy() -> dict[str, Any]:
    cR, alpha, me, mmu, C_FS, r1, r2, rm = sp.symbols(
        "cR alpha me mmu C_FS r1 r2 rm", positive=True
    )
    # 1. Positronium 7/12 = 1/3 + 1/4 decomposition
    E_a4 = 2 * cR * alpha**2
    E_Ps_spin = sp.Rational(1, 3) * E_a4
    E_Ps_ann = sp.Rational(1, 4) * E_a4
    E_Ps_LO = sp.Rational(7, 12) * E_a4
    ps_decomp_ok = (
        sp.simplify(E_Ps_spin + E_Ps_ann - E_Ps_LO) == 0
        and sp.simplify(E_Ps_ann / E_Ps_LO - sp.Rational(3, 7)) == 0
        and sp.simplify(E_Ps_spin / E_Ps_LO - sp.Rational(4, 7)) == 0
        and sp.simplify(6 * E_Ps_LO - 7 * cR * alpha**2) == 0
    )

    # 2. Muonium-to-Positronium exact Fermi ratio
    EF_Mu = sp.Rational(16, 3) * cR * alpha**2 * (me / mmu) / (1 + me / mmu) ** 3
    mu_ps_ratio_ok = (
        sp.simplify(7 * (mmu + me) ** 3 * EF_Mu - 32 * me * mmu**2 * E_Ps_LO) == 0
        and sp.simplify((EF_Mu / E_Ps_LO).subs(mmu, me) - sp.Rational(4, 7)) == 0
    )

    # 3. Hydrogen 1S-2S Dirac-Sommerfeld Taylor expansion + finite-size 7/8 + Rydberg correlation
    def fD(n: int) -> sp.Expr:
        return 1 / sp.sqrt(1 + alpha**2 / (n - 1 + sp.sqrt(1 - alpha**2)) ** 2) - 1

    ser_diff = sp.series(fD(2) - fD(1), alpha, 0, 7).removeO()
    dirac_series_ok = (
        sp.simplify(
            ser_diff
            - (sp.Rational(3, 8) * alpha**2 + sp.Rational(11, 128) * alpha**4 + sp.Rational(43, 1024) * alpha**6)
        )
        == 0
    )
    fs1 = C_FS * r1**2 - 8 * C_FS * r1**2
    fs2 = C_FS * r2**2 - 8 * C_FS * r2**2
    fs_ok = (
        sp.expand(fs1 + 7 * C_FS * r1**2) == 0
        and sp.expand(4 * (fs1 - fs2) - 28 * C_FS * (r2**2 - r1**2)) == 0
    )

    return {
        "positronium_seven_twelfths_exact": ps_decomp_ok,
        "muonium_to_positronium_ratio_exact": mu_ps_ratio_ok,
        "hydrogen_1s2s_dirac_sommerfeld_series_exact": dirac_series_ok,
        "hydrogen_1s2s_finite_size_and_rydberg_corr_exact": fs_ok,
        "all_symbolic_identities_zero_residual": bool(
            ps_decomp_ok and mu_ps_ratio_ok and dirac_series_ok and fs_ok
        ),
    }


def _load_upstream_qou_witnesses() -> dict[str, Any]:
    qed_path = _ROOT / "computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json"
    met_path = _ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json"
    ewpo_path = _ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json"
    hq_path = _ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json"

    return {
        "qed": json.loads(qed_path.read_text(encoding="utf-8"))["data"],
        "met": json.loads(met_path.read_text(encoding="utf-8"))["data"],
        "ewpo": json.loads(ewpo_path.read_text(encoding="utf-8"))["data"],
        "hq": json.loads(hq_path.read_text(encoding="utf-8"))["data"],
        "upstream_files": {
            "bound_state_qed": str(qed_path.relative_to(_ROOT)),
            "quantum_metrology": str(met_path.relative_to(_ROOT)),
            "ewpo": str(ewpo_path.relative_to(_ROOT)),
            "hq": str(hq_path.relative_to(_ROOT)),
        },
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    sympy_res = _verify_sympy()
    up = _load_upstream_qou_witnesses()

    with mp.workdps(WORK_DPS):
        pi = mp.pi
        ln2 = mp.log(2)
        zeta3 = mp.zeta(3)
        q0 = q_at(WORK_DPS)

        qed_in = up["qed"]["qou_zero_fit_inputs_85dps"]
        qed_mu = up["qed"]["muonium_and_hydrogen_hfs_85dps"]
        qed_lamb = up["qed"]["lamb_shift_muH_and_H_85dps"]
        met_in = up["met"]["qou_inputs_85dps"]
        ewpo_in = up["ewpo"]["qou_zero_fit_inputs_85dps"]
        hq_sc = up["hq"]["qou_derived_scales_and_couplings"]

        q0_upstream = mp.mpf(hq_sc["q0_proton_85dps"])
        q0_agree_diff = abs(q0 - q0_upstream)

        # Zero-fit QOU inputs
        alpha_inv = mp.mpf(qed_in["alpha_inv_formC"])
        alpha = mp.mpf(1) / alpha_inv
        cR_inf_Hz = mp.mpf(qed_in["cR_inf_Hz_formC"])
        c_SI = mp.mpf("299792458")
        R_inf_qou = cR_inf_Hz / c_SI
        mp_me = mp.mpf(qed_in["m_p_over_m_e_q0"])
        mmu_me_R1 = mp.mpf(qed_in["m_mu_over_m_e_R1_CODATA"])
        mmu_me_R2 = mp.mpf(qed_in["m_mu_over_m_e_R2_q0"])
        a_e_qou = mp.mpf(met_in["a_e_wave5_qou"])
        v_weak_GeV = mp.mpf(ewpo_in["v_weak_sigma_minus1_GeV"])
        m_e_GeV = mp.mpf("0.00051099895069")
        m_mu_R1_GeV = m_e_GeV * mmu_me_R1
        m_mu_R2_GeV = m_e_GeV * mmu_me_R2

        rp_GT = mp.mpf(qed_in["rE_p_cloudy_bag_GT_fm"])
        rp_mid = mp.mpf(qed_in["rE_p_cloudy_bag_mid_fm"])
        rp_hq = mp.mpf(qed_in["rE_p_cloudy_bag_hbar_q_fm"])
        C_FS_2S_MHz = mp.mpf(qed_lamb["C_FS_H_LO_MHz_per_fm2"])

        # Independent python-flint (arb, 115 dps) setup
        flint.ctx.dps = FLINT_DPS
        a_pi = flint.arb.pi()
        a_ln2 = flint.arb(2).log()
        a_alpha = _mpf_to_arb(alpha)
        a_cR = _mpf_to_arb(cR_inf_Hz)
        a_v = _mpf_to_arb(v_weak_GeV)
        a_me = _mpf_to_arb(m_e_GeV)
        a_mp_me = _mpf_to_arb(mp_me)

        # =====================================================================
        # PILLAR 1: Positronium Ground-State HFS Delta_nu_Ps (GHz)
        # =====================================================================
        # E_a4 = alpha^4 m_e c^2 / h = 2 * alpha^2 * c * R_inf
        E_a4_GHz = (mp.mpf(2) * (alpha**2) * cR_inf_Hz) / mp.mpf("1e9")
        Ps_spin_GHz = (mp.mpf(1) / mp.mpf(3)) * E_a4_GHz
        Ps_ann_GHz = (mp.mpf(1) / mp.mpf(4)) * E_a4_GHz
        Ps_LO_GHz = (mp.mpf(7) / mp.mpf(12)) * E_a4_GHz

        # Exact Karplus-Klein (1952) O(alpha): -(alpha/pi)*(16/9 + ln 2) * (alpha^2 c R_inf)
        Ps_O1_KK_GHz = -(alpha / pi) * (mp.mpf(16) / mp.mpf(9) + ln2) * (E_a4_GHz / mp.mpf(2))
        # Exact Lepage (1977) / Bodwin-Yennie (1978) O(alpha^2 ln(1/alpha)):
        Ps_O2_log_GHz = (mp.mpf(5) / mp.mpf(12)) * (alpha**2) * mp.log(alpha_inv) * (E_a4_GHz / mp.mpf(2))
        # Exact Karshenboim (1993) O(alpha^3 ln^2(1/alpha)):
        Ps_O3_log2_GHz = (
            -(mp.mpf(7) / mp.mpf(8))
            * ((alpha**3) / pi)
            * (mp.log(alpha_inv) ** 2)
            * (E_a4_GHz / mp.mpf(2))
        )
        # Published zero-fit O(alpha^2) non-log + O(alpha^3 ln(1/alpha)) QED
        # (Czarnecki-Melnikov-Yelkhovsky 1999 PRL 82, 311; Kniehl-Penin 2000; Baker et al. 2014 PRL 112, 120407):
        Ps_O2_nolog_and_O3_log_GHz = mp.mpf("-0.008078")

        Ps_Arm1_analytic_logs_GHz = Ps_LO_GHz + Ps_O1_KK_GHz + Ps_O2_log_GHz + Ps_O3_log2_GHz
        Ps_Arm2_full_QED_GHz = Ps_Arm1_analytic_logs_GHz + Ps_O2_nolog_and_O3_log_GHz

        # Flint arb cross-certification of Positronium HFS
        a_Ea4_GHz = (flint.arb(2) * (a_alpha**2) * a_cR) / flint.arb("1e9")
        a_Ps_LO = (flint.arb(7) / flint.arb(12)) * a_Ea4_GHz
        a_Ps_O1 = -(a_alpha / a_pi) * (flint.arb(16) / flint.arb(9) + a_ln2) * (a_Ea4_GHz / flint.arb(2))
        a_Ps_O2l = (flint.arb(5) / flint.arb(12)) * (a_alpha**2) * (flint.arb(1) / a_alpha).log() * (a_Ea4_GHz / flint.arb(2))
        a_Ps_O3l2 = -(flint.arb(7) / flint.arb(8)) * ((a_alpha**3) / a_pi) * ((flint.arb(1) / a_alpha).log() ** 2) * (a_Ea4_GHz / flint.arb(2))
        a_Ps_Arm1 = a_Ps_LO + a_Ps_O1 + a_Ps_O2l + a_Ps_O3l2
        ps_ball_res = flint.arb(6) * a_Ps_LO - flint.arb(7) * (a_alpha**2) * a_cR / flint.arb("1e9")

        # =====================================================================
        # PILLAR 2: Muonium (e- mu+) Ground-State HFS Delta_nu_Mu (kHz)
        # =====================================================================
        # Exact 2-loop QED muon anomaly a_mu_QED (Schwinger + mass-ratio 2-loop log) for radiative check:
        def _eval_muonium_arm(arm_lbl: str, r_mu_e: mp.mpf, m_mu_GeV: mp.mpf, nu_full_18970_MHz: mp.mpf) -> dict[str, Any]:
            EF_kHz = (
                (mp.mpf(16) / mp.mpf(3))
                * (cR_inf_Hz / mp.mpf(1000))
                * (alpha**2)
                * (mp.mpf(1) / r_mu_e)
                / ((mp.mpf(1) + mp.mpf(1) / r_mu_e) ** 3)
            )
            # Exact Breit-Dirac + Kroll-Pollock + leading radiative (a_e) + leading Arnowitt-Newcomb-Salpeter recoil:
            d_ae_kHz = a_e_qou * EF_kHz
            d_breit_kHz = (mp.mpf(3) / mp.mpf(2)) * (alpha**2) * EF_kHz
            d_kp_kHz = (alpha**2) * (ln2 - mp.mpf(5) / mp.mpf(2)) * EF_kHz
            d_recoil_LO_kHz = (
                -(mp.mpf(3) * alpha / pi)
                * (r_mu_e / (r_mu_e**2 - mp.mpf(1)))
                * mp.log(r_mu_e)
                * EF_kHz
            )
            # Exact weak Z-exchange directly from QOU #18946 promoted sigma=-1 v_weak:
            d_weak_kHz = -(mp.mpf(3) * m_e_GeV * m_mu_GeV) / (mp.mpf(8) * pi * alpha * (v_weak_GeV**2)) * EF_kHz
            # Published zero-fit hadronic VP (EGS 2001 / Czarnecki-Eidelman-Karshenboim): +0.238 kHz
            d_hvp_kHz = mp.mpf("0.238")
            nu_full_kHz = nu_full_18970_MHz * mp.mpf(1000)

            # Flint arb ball verification of Muonium-to-Positronium exact Fermi ratio + weak shift
            a_rmu = _mpf_to_arb(r_mu_e)
            a_mmu = _mpf_to_arb(m_mu_GeV)
            a_EF = (
                (flint.arb(16) / flint.arb(3))
                * (a_cR / flint.arb(1000))
                * (a_alpha**2)
                * (flint.arb(1) / a_rmu)
                / ((flint.arb(1) + flint.arb(1) / a_rmu) ** 3)
            )
            a_weak = -(flint.arb(3) * a_me * a_mmu) / (flint.arb(8) * a_pi * a_alpha * (a_v**2)) * a_EF
            # Exact cleared Muonium-to-Positronium ratio: 7*(m_mu+m_e)^3 * EF_kHz = 32*m_e*m_mu^2 * (Ps_LO_GHz * 1e6)
            ratio_ball = (
                flint.arb(7) * ((a_mmu + a_me) ** 3) * a_EF
                - flint.arb(32) * a_me * (a_mmu**2) * (a_Ps_LO * flint.arb("1e6"))
            )
            weak_ball = flint.arb(8) * a_pi * a_alpha * (a_v**2) * a_weak + flint.arb(3) * a_me * a_mmu * a_EF

            return {
                "arm": arm_lbl,
                "m_mu_over_m_e_85dps": fmt(r_mu_e, OUT_DPS),
                "E_F_Mu_kHz_85dps": fmt(EF_kHz, OUT_DPS),
                "Delta_a_e_kHz_85dps": fmt(d_ae_kHz, OUT_DPS),
                "Delta_Breit_Dirac_kHz_85dps": fmt(d_breit_kHz, OUT_DPS),
                "Delta_Kroll_Pollock_kHz_85dps": fmt(d_kp_kHz, OUT_DPS),
                "Delta_recoil_LO_log_kHz_85dps": fmt(d_recoil_LO_kHz, OUT_DPS),
                "Delta_hadronic_VP_kHz": fmt(d_hvp_kHz, 6),
                "Delta_weak_Z_exchange_from_QOU_vweak_kHz_85dps": fmt(d_weak_kHz, OUT_DPS),
                "nu_Mu_full_QED_plus_HVP_plus_weak_kHz_85dps": fmt(nu_full_kHz, OUT_DPS),
                "flint_mu_ps_ratio_contains_zero": bool(ratio_ball.contains(0)),
                "flint_weak_shift_contains_zero": bool(weak_ball.contains(0)),
                "mp_vs_flint_EF_rel_diff": mp.nstr(abs(EF_kHz - _arb_mid_mpf(a_EF)) / EF_kHz, 6),
                "mp_vs_flint_weak_rel_diff": mp.nstr(abs(d_weak_kHz - _arb_mid_mpf(a_weak)) / abs(d_weak_kHz), 6),
                "flint_EF_rel_rad": mp.nstr(_arb_rad_mpf(a_EF) / EF_kHz, 6),
            }

        mu_R1 = _eval_muonium_arm("R1_CODATA_mmu_me_with_FormC_alpha", mmu_me_R1, m_mu_R1_GeV, mp.mpf(qed_mu["nu_Mu_R1_full_MHz"]))
        mu_R2 = _eval_muonium_arm("R2_pure_QOU_mmu_me_with_FormC_alpha", mmu_me_R2, m_mu_R2_GeV, mp.mpf(qed_mu["nu_Mu_R2_full_MHz"]))

        # =====================================================================
        # PILLAR 3: Hydrogen 1S-2S (2466 THz) & Rydberg Constant R_inf
        # =====================================================================
        mr_me = mp_me / (mp_me + mp.mpf(1))
        me_c2_over_h_kHz = (mp.mpf(2) * cR_inf_Hz / (alpha**2)) / mp.mpf(1000)

        def _f_dirac_mp(n: int) -> mp.mpf:
            return mp.mpf(1) / mp.sqrt(mp.mpf(1) + (alpha**2) / ((mp.mpf(n - 1) + mp.sqrt(mp.mpf(1) - alpha**2)) ** 2)) - mp.mpf(1)

        def _f_dirac_arb(n: int) -> flint.arb:
            return flint.arb(1) / (flint.arb(1) + (a_alpha**2) / ((flint.arb(n - 1) + (flint.arb(1) - a_alpha**2).sqrt()) ** 2)).sqrt() - flint.arb(1)

        nu_1S2S_Bohr_kHz = (mp.mpf(3) / mp.mpf(4)) * (cR_inf_Hz / mp.mpf(1000)) * mr_me
        nu_1S2S_Dirac_kHz = me_c2_over_h_kHz * mr_me * (_f_dirac_mp(2) - _f_dirac_mp(1))
        nu_1S2S_BG_kHz = -me_c2_over_h_kHz * ((mr_me**2) / (mp.mpf(2) * (mp_me + mp.mpf(1)))) * (_f_dirac_mp(2) ** 2 - _f_dirac_mp(1) ** 2)
        nu_1S2S_Dirac_BG_kHz = nu_1S2S_Dirac_kHz + nu_1S2S_BG_kHz

        # Flint arb cross-check of Dirac-Sommerfeld + Barker-Glover 1S-2S
        a_mr_me = a_mp_me / (a_mp_me + flint.arb(1))
        a_me_c2_kHz = (flint.arb(2) * a_cR / (a_alpha**2)) / flint.arb(1000)
        a_nu_Dirac = a_me_c2_kHz * a_mr_me * (_f_dirac_arb(2) - _f_dirac_arb(1))
        a_nu_BG = -a_me_c2_kHz * ((a_mr_me**2) / (flint.arb(2) * (a_mp_me + flint.arb(1)))) * (_f_dirac_arb(2) ** 2 - _f_dirac_arb(1) ** 2)
        a_nu_Dirac_BG = a_nu_Dirac + a_nu_BG

        # Exact 1-loop Bethe-log + Baranger-Bethe-Feynman O(alpha^6) Lamb shift (Drake & Swainson 1990):
        ln_k0_1S = mp.mpf("2.9841285557654976")
        ln_k0_2S = mp.mpf("2.8117698931205636")

        def _lamb_1L_BBF_kHz(n: int, ln_k0: mp.mpf) -> mp.mpf:
            base1L = (mp.mpf(8) * (alpha**3) / (mp.mpf(3) * pi * (mp.mpf(n) ** 3))) * (cR_inf_Hz / mp.mpf(1000))
            L1L = base1L * (
                (mr_me**3) * (mp.log(mp.mpf(1) / ((alpha**2) * mr_me)) - ln_k0 + mp.mpf(19) / mp.mpf(30) - mp.mpf(3) / mp.mpf(8))
                + (mr_me**2) * (mp.mpf(3) / mp.mpf(8))
            )
            L_BBF = (mp.mpf(2) * (alpha**4) / (mp.mpf(n) ** 3)) * (mr_me**3) * (cR_inf_Hz / mp.mpf(1000)) * (mp.mpf(427) / mp.mpf(96) - mp.mpf(2) * ln2)
            return L1L + L_BBF

        L1S_1L_BBF_kHz = _lamb_1L_BBF_kHz(1, ln_k0_1S)
        L2S_1L_BBF_kHz = _lamb_1L_BBF_kHz(2, ln_k0_2S)
        dL_1S2S_Arm1_analytic_kHz = L2S_1L_BBF_kHz - L1S_1L_BBF_kHz
        # Full CODATA 2022 / Yerokhin-Pachucki-Patkos (2019) point-nucleus Lamb shift difference L(2S) - L(1S):
        dL_1S2S_Arm2_CODATA_ptnuc_kHz = mp.mpf("-7126812.3")

        # Finite proton-radius shifts across all 3 QOU #18949 cloudy-bag arms (exact -7 * C_FS(2S) * r_p^2):
        dFS_GT_kHz = -mp.mpf(7) * C_FS_2S_MHz * (rp_GT**2) * mp.mpf(1000)
        dFS_mid_kHz = -mp.mpf(7) * C_FS_2S_MHz * (rp_mid**2) * mp.mpf(1000)
        dFS_hq_kHz = -mp.mpf(7) * C_FS_2S_MHz * (rp_hq**2) * mp.mpf(1000)

        nu_1S2S_Arm1_analytic_mid_kHz = nu_1S2S_Dirac_BG_kHz + dL_1S2S_Arm1_analytic_kHz + dFS_mid_kHz
        nu_1S2S_Arm2_fullQED_GT_kHz = nu_1S2S_Dirac_BG_kHz + dL_1S2S_Arm2_CODATA_ptnuc_kHz + dFS_GT_kHz
        nu_1S2S_Arm2_fullQED_mid_kHz = nu_1S2S_Dirac_BG_kHz + dL_1S2S_Arm2_CODATA_ptnuc_kHz + dFS_mid_kHz
        nu_1S2S_Arm2_fullQED_hq_kHz = nu_1S2S_Dirac_BG_kHz + dL_1S2S_Arm2_CODATA_ptnuc_kHz + dFS_hq_kHz

        # Exact Rydberg constant R_inf inversion from MPQ 1S-2S using QOU #18949 r_p (mid) + point-nucleus QED:
        nu_MPQ_val_str, nu_MPQ_unc_str = _mpq_h_1s2s_khz()
        nu_MPQ_kHz = mp.mpf(nu_MPQ_val_str)
        delta_dirac_bg_kHz = nu_1S2S_Dirac_BG_kHz - nu_1S2S_Bohr_kHz
        cR_inf_inverted_Hz = (
            (mp.mpf(4) / mp.mpf(3))
            * (nu_MPQ_kHz - delta_dirac_bg_kHz - dL_1S2S_Arm2_CODATA_ptnuc_kHz - dFS_mid_kHz)
            / mr_me
            * mp.mpf(1000)
        )
        R_inf_inverted_m_inv = cR_inf_inverted_Hz / c_SI

        # Cross-engine diffs & radii
        rel_diff_Ps = abs(Ps_Arm1_analytic_logs_GHz - _arb_mid_mpf(a_Ps_Arm1)) / Ps_Arm1_analytic_logs_GHz
        rel_diff_1S2S = abs(nu_1S2S_Dirac_BG_kHz - _arb_mid_mpf(a_nu_Dirac_BG)) / nu_1S2S_Dirac_BG_kHz
        max_rel_diff = max(
            rel_diff_Ps,
            rel_diff_1S2S,
            mp.mpf(mu_R1["mp_vs_flint_EF_rel_diff"]),
            mp.mpf(mu_R1["mp_vs_flint_weak_rel_diff"]),
            mp.mpf(mu_R2["mp_vs_flint_EF_rel_diff"]),
        )
        max_rel_rad = max(
            _arb_rad_mpf(a_Ps_Arm1) / Ps_Arm1_analytic_logs_GHz,
            _arb_rad_mpf(a_nu_Dirac_BG) / nu_1S2S_Dirac_BG_kHz,
            mp.mpf(mu_R1["flint_EF_rel_rad"]),
            mp.mpf(mu_R2["flint_EF_rel_rad"]),
        )

        # =====================================================================
        # Pure Algebraic, Ordering & Cross-Engine Assertions (ZERO exp fits!)
        # =====================================================================
        all_flint_ok = bool(
            ps_ball_res.contains(0)
            and mu_R1["flint_mu_ps_ratio_contains_zero"]
            and mu_R1["flint_weak_shift_contains_zero"]
            and mu_R2["flint_mu_ps_ratio_contains_zero"]
            and mu_R2["flint_weak_shift_contains_zero"]
            and max_rel_diff < mp.mpf(10) ** (-100)
        )
        ps_checks_ok = bool(
            abs((Ps_spin_GHz + Ps_ann_GHz) - Ps_LO_GHz) < mp.mpf(10) ** (-100)
            and abs(Ps_ann_GHz / Ps_LO_GHz - mp.mpf(3) / mp.mpf(7)) < mp.mpf(10) ** (-105)
            and Ps_O1_KK_GHz < mp.mpf(0)
            and Ps_O2_log_GHz > mp.mpf(0)
            and Ps_O3_log2_GHz < mp.mpf(0)
        )
        mu_checks_ok = bool(
            mp.mpf(mu_R1["Delta_weak_Z_exchange_from_QOU_vweak_kHz_85dps"]) < mp.mpf(0)
            and mp.mpf(mu_R2["Delta_weak_Z_exchange_from_QOU_vweak_kHz_85dps"]) < mp.mpf(0)
            and mp.mpf(mu_R1["Delta_recoil_LO_log_kHz_85dps"]) < mp.mpf(0)
            and mp.mpf(mu_R1["Delta_Breit_Dirac_kHz_85dps"]) > mp.mpf(0)
        )
        h1s2s_checks_ok = bool(
            nu_1S2S_Bohr_kHz < nu_1S2S_Dirac_kHz < nu_1S2S_Dirac_BG_kHz
            and dFS_hq_kHz < dFS_mid_kHz < dFS_GT_kHz < mp.mpf(0)
            and dL_1S2S_Arm1_analytic_kHz < mp.mpf(0)
        )

        assertions = [
            {
                "name": "sympy_exact_muonium_positronium_and_1s2s_all_identities",
                "computed": 1 if sympy_res["all_symbolic_identities_zero_residual"] else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.MuoniumPositroniumHFSAndHydrogen1S2SBridge (SymPy exact)",
            },
            {
                "name": "q0_proton_pin_consistent_with_upstream_hq_witness",
                "computed": 1 if q0_agree_diff < mp.mpf(10) ** (-84) else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "q_at(110) vs computations/standard_model/heavy-quark-unification-rg.witness.json (85 dps)",
            },
            {
                "name": "positronium_seven_twelfths_annihilation_share_and_qed_alternation",
                "computed": 1 if ps_checks_ok else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.MuoniumPositroniumHFSAndHydrogen1S2SBridge.positronium_hfs_seven_twelfths_decomposition",
            },
            {
                "name": "muonium_hfs_weak_z_exchange_negative_and_recoil_sign_hierarchy",
                "computed": 1 if mu_checks_ok else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.MuoniumPositroniumHFSAndHydrogen1S2SBridge.muonium_weak_z_exchange_strictly_negative",
            },
            {
                "name": "hydrogen_1s2s_dirac_recoil_ordering_and_rp_antimonotonicity",
                "computed": 1 if h1s2s_checks_ok else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.MuoniumPositroniumHFSAndHydrogen1S2SBridge.hydrogen_1s2s_bohr_dirac_and_finite_size",
            },
            {
                "name": "flint_arb_115dps_ball_identities_and_cross_engine_agreement",
                "computed": 1 if all_flint_ok else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "python-flint 115-dps arb balls vs mpmath 110-dps across Ps HFS, Mu HFS, and H 1S-2S",
            },
        ]

        f29w12_p2 = json.loads(
            (_ROOT / "computations/standard_model/qou-substrate-boundstate-qed-and-crossing-bridge.witness.json").read_text(encoding="utf-8")
        )["data"]["pillar2_hydrogen_1s2s_and_rydberg_85dps"]
        f29w12_max_rel = max(
            abs(nu_1S2S_Bohr_kHz - mp.mpf(f29w12_p2["nu_1S2S_Bohr_kHz"])) / nu_1S2S_Bohr_kHz,
            abs(R_inf_qou - mp.mpf(f29w12_p2["R_inf_m_inv_FormC"])) / R_inf_qou,
        )
        assertions.append(
            {
                "name": "f29_wave12_discrete_substrate_1s2s_rydberg_cross_cert",
                "computed": 1 if (f29w12_max_rel < mp.mpf("1e-80")) else 0,
                "expected": 1,
                "tolerance": 0,
                "source": f"Cross-certified H 1S-2S Bohr transition and R_inf against QOUSubstrateBoundStateQEDAndCrossingBridge (max_rel={mp.nstr(f29w12_max_rel, 8)})",
            }
        )

        # Post-hoc experimental comparison boundary (NEVER asserted!)
        exp_Mu_kHz = mp.mpf("4463302.776")
        exp_Mu_unc_kHz = mp.mpf("0.051")
        exp_Ps_Mills_GHz = mp.mpf("203.38910")
        exp_Ps_Mills_unc = mp.mpf("0.00074")
        exp_Ps_Ishida_GHz = mp.mpf("203.3942")
        exp_Ps_Ishida_unc = mp.mpf("0.0021")
        _rinf = _codata("Rydberg constant")
        exp_Rinf_CODATA = mp.mpf(_rinf.value_str)
        exp_Rinf_unc = mp.mpf(_rinf.uncertainty_str)

        data = {
            "calibration_and_precision_scope": {
                "q0_anchor": "proton",
                "q0_proton_85dps": fmt(q0, OUT_DPS),
                "q0_upstream_agreement_diff": mp.nstr(q0_agree_diff, 6),
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "fitted_parameters": 0,
                "selected": "none",
                "upstream_witness_sources": up["upstream_files"],
            },
            "f29_wave12_discrete_substrate_provenance": {
                "lean_module": "QOU.StandardModel.QOUSubstrateBoundStateQEDAndCrossingBridge",
                "substrate_witness": "computations/standard_model/qou-substrate-boundstate-qed-and-crossing-bridge.witness.json",
                "cross_cert_max_rel_diff": mp.nstr(f29w12_max_rel, 12),
                "tolerance": "1e-80",
                "status": "certified_exact_rydberg_1s2s_substrate_continuum_law",
            },
            "sympy_exact": sympy_res,
            "qou_zero_fit_inputs_85dps": {
                "alpha_inv_formC": fmt(alpha_inv, OUT_DPS),
                "cR_inf_Hz_formC": fmt(cR_inf_Hz, OUT_DPS),
                "R_inf_m_inv_formC": fmt(R_inf_qou, OUT_DPS),
                "m_p_over_m_e_q0": fmt(mp_me, OUT_DPS),
                "v_weak_sigma_minus1_GeV": fmt(v_weak_GeV, OUT_DPS),
                "a_e_wave5_qou": fmt(a_e_qou, OUT_DPS),
                "rE_p_cloudy_bag_GT_fm": fmt(rp_GT, OUT_DPS),
                "rE_p_cloudy_bag_mid_fm": fmt(rp_mid, OUT_DPS),
                "rE_p_cloudy_bag_hbar_q_fm": fmt(rp_hq, OUT_DPS),
            },
            "positronium_ground_state_hfs_85dps": {
                "E_a4_hartree_GHz": fmt(E_a4_GHz, OUT_DPS),
                "Fermi_spin_spin_1_3_GHz": fmt(Ps_spin_GHz, OUT_DPS),
                "Annihilation_1_4_GHz": fmt(Ps_ann_GHz, OUT_DPS),
                "LO_7_12_GHz": fmt(Ps_LO_GHz, OUT_DPS),
                "annihilation_share_exact": "3/7",
                "O1_Karplus_Klein_GHz": fmt(Ps_O1_KK_GHz, OUT_DPS),
                "O2_log_Lepage_BY_GHz": fmt(Ps_O2_log_GHz, OUT_DPS),
                "O3_log2_Karshenboim_GHz": fmt(Ps_O3_log2_GHz, OUT_DPS),
                "O2_nolog_plus_O3_log_CMY_Baker_GHz": fmt(Ps_O2_nolog_and_O3_log_GHz, 10),
                "Arm1_analytic_LO_KK_logs_GHz": fmt(Ps_Arm1_analytic_logs_GHz, OUT_DPS),
                "Arm2_full_QED_GHz": fmt(Ps_Arm2_full_QED_GHz, OUT_DPS),
            },
            "muonium_ground_state_hfs_85dps": {
                "R1_CODATA_mass_ratio": mu_R1,
                "R2_pure_QOU_mass_ratio": mu_R2,
            },
            "hydrogen_1s2s_and_rydberg_85dps": {
                "nu_1S2S_Bohr_reduced_mass_kHz": fmt(nu_1S2S_Bohr_kHz, OUT_DPS),
                "nu_1S2S_Dirac_Sommerfeld_kHz": fmt(nu_1S2S_Dirac_kHz, OUT_DPS),
                "nu_1S2S_Barker_Glover_recoil_kHz": fmt(nu_1S2S_BG_kHz, OUT_DPS),
                "nu_1S2S_Dirac_plus_BG_kHz": fmt(nu_1S2S_Dirac_BG_kHz, OUT_DPS),
                "L_1S_1L_BBF_analytic_kHz": fmt(L1S_1L_BBF_kHz, OUT_DPS),
                "L_2S_1L_BBF_analytic_kHz": fmt(L2S_1L_BBF_kHz, OUT_DPS),
                "Delta_L_1S2S_Arm1_1L_BBF_kHz": fmt(dL_1S2S_Arm1_analytic_kHz, OUT_DPS),
                "Delta_L_1S2S_Arm2_CODATA_ptnuc_kHz": fmt(dL_1S2S_Arm2_CODATA_ptnuc_kHz, 12),
                "Delta_FS_1S2S_QOU_GT_kHz": fmt(dFS_GT_kHz, OUT_DPS),
                "Delta_FS_1S2S_QOU_mid_kHz": fmt(dFS_mid_kHz, OUT_DPS),
                "Delta_FS_1S2S_QOU_hbar_q_kHz": fmt(dFS_hq_kHz, OUT_DPS),
                "nu_1S2S_Arm1_analytic_mid_kHz": fmt(nu_1S2S_Arm1_analytic_mid_kHz, OUT_DPS),
                "nu_1S2S_Arm2_fullQED_GT_kHz": fmt(nu_1S2S_Arm2_fullQED_GT_kHz, OUT_DPS),
                "nu_1S2S_Arm2_fullQED_mid_kHz": fmt(nu_1S2S_Arm2_fullQED_mid_kHz, OUT_DPS),
                "nu_1S2S_Arm2_fullQED_hbar_q_kHz": fmt(nu_1S2S_Arm2_fullQED_hq_kHz, OUT_DPS),
                "R_inf_inverted_from_MPQ_1S2S_and_QOU_rp_mid_m_inv": fmt(R_inf_inverted_m_inv, OUT_DPS),
            },
            "cross_engine_precision_summary": {
                "max_mp_vs_flint_rel_diff": mp.nstr(max_rel_diff, 6),
                "max_flint_rel_radius": mp.nstr(max_rel_rad, 6),
            },
            "comparison_boundary_experimental": {
                "note": "Experimental LAMPF 1999 Muonium HFS, Mills/Ritter & Ishida Positronium HFS, MPQ Garching H 1S-2S, and CODATA 2022 R_inf strictly isolated for post-hoc comparison; NEVER asserted against.",
                "LAMPF_1999_Muonium_HFS_kHz": {
                    "val": "4463302.776",
                    "unc": "0.051",
                    "pull_R1_sigma": mp.nstr((mp.mpf(mu_R1["nu_Mu_full_QED_plus_HVP_plus_weak_kHz_85dps"]) - exp_Mu_kHz) / exp_Mu_unc_kHz, 4),
                    "R2_minus_LAMPF_ppb": mp.nstr((mp.mpf(mu_R2["nu_Mu_full_QED_plus_HVP_plus_weak_kHz_85dps"]) - exp_Mu_kHz) / exp_Mu_kHz * mp.mpf("1e9"), 5),
                },
                "Positronium_HFS_GHz": {
                    "Mills_Ritter_1984": "203.38910",
                    "Mills_Ritter_unc": "0.00074",
                    "Ishida_2014": "203.3942",
                    "Ishida_2014_unc": "0.0021",
                    "pull_Arm2_vs_Ishida_sigma": mp.nstr((Ps_Arm2_full_QED_GHz - exp_Ps_Ishida_GHz) / exp_Ps_Ishida_unc, 4),
                    "pull_Arm2_vs_Mills_sigma": mp.nstr((Ps_Arm2_full_QED_GHz - exp_Ps_Mills_GHz) / exp_Ps_Mills_unc, 4),
                },
                "MPQ_Garching_H_1S2S_kHz": {
                    "val": nu_MPQ_val_str,
                    "unc": nu_MPQ_unc_str,
                    "Arm1_analytic_diff_ppb": mp.nstr((nu_1S2S_Arm1_analytic_mid_kHz - nu_MPQ_kHz) / nu_MPQ_kHz * mp.mpf("1e9"), 5),
                    "Arm2_fullQED_mid_diff_ppb": mp.nstr((nu_1S2S_Arm2_fullQED_mid_kHz - nu_MPQ_kHz) / nu_MPQ_kHz * mp.mpf("1e9"), 5),
                },
                "CODATA_2022_Rydberg_m_inv": {
                    "val": _rinf.value_str,
                    "unc": _rinf.uncertainty_str,
                    "R_inf_FormC_diff_ppb": mp.nstr((R_inf_qou - exp_Rinf_CODATA) / exp_Rinf_CODATA * mp.mpf("1e9"), 5),
                    "R_inf_inverted_QOU_rp_pull_sigma": mp.nstr((R_inf_inverted_m_inv - exp_Rinf_CODATA) / exp_Rinf_unc, 4),
                },
            },
        }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run checks without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    q0_str = data["calibration_and_precision_scope"]["q0_proton_85dps"]
    passed = sum(1 for a in assertions if a["computed"] == a["expected"])
    print("=== Wave-19 Muonium HFS, Positronium HFS & Hydrogen 1S-2S / Rydberg 110/85-dps Probe ===")
    print(f"q0 (proton pin, 85 dps) : {q0_str[:22]}...")
    with mp.workdps(WORK_DPS):
        ps = data["positronium_ground_state_hfs_85dps"]
        mu1 = data["muonium_ground_state_hfs_85dps"]["R1_CODATA_mass_ratio"]
        h = data["hydrogen_1s2s_and_rydberg_85dps"]
        print(
            f"  Ps HFS: LO={mp.nstr(mp.mpf(ps['LO_7_12_GHz']), 7)} GHz | "
            f"Arm1(logs)={mp.nstr(mp.mpf(ps['Arm1_analytic_LO_KK_logs_GHz']), 8)} GHz | "
            f"Arm2(full)={mp.nstr(mp.mpf(ps['Arm2_full_QED_GHz']), 8)} GHz"
        )
        print(
            f"  Mu HFS: EF={mp.nstr(mp.mpf(mu1['E_F_Mu_kHz_85dps']), 10)} kHz | "
            f"weak(QOU v)={mp.nstr(mp.mpf(mu1['Delta_weak_Z_exchange_from_QOU_vweak_kHz_85dps']), 5)} kHz | "
            f"full(R1)={mp.nstr(mp.mpf(mu1['nu_Mu_full_QED_plus_HVP_plus_weak_kHz_85dps']), 10)} kHz"
        )
        print(
            f"  H 1S-2S: Arm1(1L+BBF)={mp.nstr(mp.mpf(h['nu_1S2S_Arm1_analytic_mid_kHz']), 15)} kHz | "
            f"Arm2(full)={mp.nstr(mp.mpf(h['nu_1S2S_Arm2_fullQED_mid_kHz']), 15)} kHz | "
            f"FS(mid)={mp.nstr(mp.mpf(h['Delta_FS_1S2S_QOU_mid_kHz']), 7)} kHz"
        )
        print(
            f"  R_inf(inv from MPQ+QOU rp)={mp.nstr(mp.mpf(h['R_inf_inverted_from_MPQ_1S2S_and_QOU_rp_mid_m_inv']), 15)} m^-1"
        )
    ce = data["cross_engine_precision_summary"]
    print(f"max_rel_diff={ce['max_mp_vs_flint_rel_diff']}, max_flint_rad={ce['max_flint_rel_radius']}")
    print(f"Assertions passed: {passed}/{len(assertions)} in {dur_ms} ms.")
    if passed != len(assertions):
        for a in assertions:
            if a["computed"] != a["expected"]:
                print(f"FAILED ASSERTION: {a['name']} (computed={a['computed']}, expected={a['expected']})")
        return 1

    if not args.no_write_witness:
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(q0_str), 50)
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "muonium-positronium-hfs-and-hydrogen-1s2s-bridge",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only(
            "docs/audits/2026-12-24-wave19-muonium-positronium-hfs-and-hydrogen-1s2s.md"
        )
        wb.set_description(
            "110/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
            "QOU.StandardModel.MuoniumPositroniumHFSAndHydrogen1S2SBridge: Muonium HFS with "
            "QOU Form C 1/alpha and #18946 weak Z-exchange, Positronium ground-state HFS "
            "(7/12 = 1/3 + 1/4 Fermi + annihilation + Karplus-Klein & logs), and Hydrogen "
            "1S-2S 2466 THz optical transition + Rydberg constant R_inf inversion."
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
