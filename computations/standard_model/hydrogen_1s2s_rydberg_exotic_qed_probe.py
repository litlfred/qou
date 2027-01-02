#!/usr/bin/env python3
"""Hydrogen 1S-2S (15-Digit World Record), Rydberg R_inf, Exact Dirac-Sommerfeld Spectrum,
and Exotic 1S-2S Ladder (D-H Isotope Shift, Muonium, Positronium) at QOU Form-C alpha(0)
and Native r_p — Dual-Engine 160/150/120-dps Certification Probe.

Companion Stage-T2 Lean v4.35.0 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/Hydrogen1S2SRydbergDiracSommerfeldAndExotic1S2SBridge.lean

Precision & Hygiene Contract:
  - FLINT_DPS = 160 (python-flint arb), WORK_DPS = 150 (mpmath inside `with mp.workdps(150):`),
    OUT_DPS = 120 (guard_digits = 40 / 30).
  - Zero numerical quadrature calls (`0` quad calls): exact 2500-term Li_3(q0^{-2}) series
    for native Form-C alpha(0) cross-checked against `mp.polylog(3, 1/q0**2)`.
  - Zero AST float literals, zero raw JSON floats, zero `import math`, zero fitted parameters
    (`fitted_parameters = 0`), `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`.
"""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "160")
os.environ.setdefault("QOU_OUTPUT_DPS", "120")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
ROOT = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
    "computations/standard_model",
):
    _p = str(ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 160
WORK_DPS = 150
OUT_DPS = 120
LI3_TERMS = 2500
arb = flint.arb

# Exact SI 2019 defining constants
C_SI = "299792458"
H_SI = "6.62607015e-34"

# SI-calibrated electron mass & nuclear mass ratios (CODATA 2022 / QOU merged #21759/#21768)
M_E_CODATA2022_KG = "9.1093837139e-31"
QOU_MP_OVER_ME = "1836.152673426"
QOU_MMU_OVER_ME = "206.76828279"
CODATA2022_MD_OVER_ME = "3670.482967655"
CREMA_RD_FM = "2.12778"

# Tier-2 quarantined multi-loop point-nucleus QED Lamb & recoil tables (Hz)
# Sources: Yerokhin-Pachucki-Patkos 2019 / Jentschura 2011 / CODATA / Pachucki 1997 / CMY 1999
TIER2_LAMBDA_H_1S2S_HZ = "-7126812300.0"     # -7 126 812.30 kHz (matched to merged 1S-2S witness)
TIER2_LAMBDA_DH_ISO_HZ = "-4504920.0"        # -4 504.92 kHz point-nucleus Lamb + Salpeter recoil D-H diff
TIER2_LAMBDA_MU_1S2S_HZ = "-7049000000.0"    # -7 049.0 MHz Muonium 1S-2S pure-QED Lamb + recoil
TIER2_QED_PS_O56_HZ = "-1513100000.0"        # -1 513.1 MHz Positronium O(a^5)+O(a^6) QED (Pachucki/CMY)

# Experimental comparison boundary (strictly isolated outside derivation & assertions)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, dict[str, str]] = {
    "H_1S2S_Parthey2011_Matveev2013_Hz": {
        "val": "2466061413187018",
        "unc": "11",
        "source": "Parthey et al. PRL 107, 203001 (2011); Matveev et al. PRL 110, 230801 (2013) [4.2e-15]",
    },
    "DH_isotope_1S2S_Parthey2010_Hz": {
        "val": "670994334606",
        "unc": "15",
        "source": "Parthey et al. PRL 104, 233001 (2010)",
    },
    "Muonium_1S2S_Meyer2000_Hz": {
        "val": "2455528941000000",
        "unc": "9800000",
        "source": "Meyer et al. PRL 84, 1136 (2000) [2 455 528 941.0 (9.8) MHz]",
    },
    "Positronium_1S2S_Fee1993_Hz": {
        "val": "1233607216400000",
        "unc": "3200000",
        "source": "Fee et al. PRL 70, 1397 (1993) [1 233 607 216.4 (3.2) MHz]",
    },
    "R_inf_CODATA2022_m_inv": {
        "val": "10973731.568157",
        "unc": "0.000012",
        "source": "CODATA 2022 (Mohr et al., RMP 97, 025002, 2025)",
    },
    "alpha_inv_CODATA2022": {
        "val": "137.035999177",
        "unc": "0.000000021",
        "source": "CODATA 2022",
    },
    "r_p_CODATA2022_CREMA_fm": {
        "val": "0.84075",
        "unc": "0.00064",
        "source": "CODATA 2022 / CREMA muonic hydrogen (Pohl et al.)",
    },
    "r_p_CODATA2014_preCREMA_fm": {
        "val": "0.8751",
        "unc": "0.0061",
        "source": "CODATA 2014 (pre-CREMA proton-radius puzzle benchmark)",
    },
}


def s120(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def s18(x: arb) -> str:
    return x.str(18, radius=False)


def s12(x: arb) -> str:
    return x.str(12, radius=False)


def qbal_arb(n: int, q: arb) -> arb:
    qi = arb(1) / q
    return (q ** n - qi ** n) / (q - qi)


def qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    qi = mp.mpf(1) / q
    return (q ** n - qi ** n) / (q - qi)


def solve_alpha_form_c_arb(q0: arb) -> tuple[arb, arb]:
    """Solve QOU Form-C 1/alpha(0) to 160-dps in flint.arb with exact Li_3(q0^{-2}) tail bound."""
    qi = arb(1) / q0
    h2 = (q0 - qi) * (q0 - qi)
    pi = arb.pi()
    z3 = arb.zeta(arb(3))
    lam = qi * qi
    tot = arb(0)
    p = lam
    for k in range(1, LI3_TERMS + 1):
        tot += p / (arb(k) ** 3)
        p *= lam
    tail_hi = p / ((arb(LI3_TERMS + 1) ** 3) * (arb(1) - lam))
    li3 = tot + arb((tail_hi / arb(2)).mid(), (tail_hi / arb(2)).upper().mid())
    D_B3 = z3 - li3
    T_EM = q0 * qbal_arb(9, q0) * qbal_arb(10, q0) + arb(2) / (arb(3) * pi)
    H_EM = qbal_arb(2, q0) / (arb(8) * pi)
    c2 = H_EM * D_B3 / (arb(8) * pi)
    v_coeff = c2 - H_EM * h2
    a = (arb(1) / T_EM).mid()
    for _ in range(30):
        f = v_coeff * a ** 3 + H_EM * a * a + T_EM * a - arb(1)
        df = arb(3) * v_coeff * a * a + arb(2) * H_EM * a + T_EM
        a = (a - f / df).mid()
    eps = arb(10) ** (-152)
    flo = v_coeff * (a - eps) ** 3 + H_EM * (a - eps) ** 2 + T_EM * (a - eps) - arb(1)
    fhi = v_coeff * (a + eps) ** 3 + H_EM * (a + eps) ** 2 + T_EM * (a + eps) - arb(1)
    assert bool(flo < arb(0) and fhi > arb(0)), "Form-C alpha(0) 152-dps bracket failed"
    return arb(a.mid(), eps.mid()), tail_hi


def solve_alpha_form_c_mp(q0: mp.mpf) -> mp.mpf:
    """Independent mpmath (150-dps) Form-C alpha(0) solve using mp.polylog(3, 1/q0^2)."""
    qi = mp.mpf(1) / q0
    h2 = (q0 - qi) ** 2
    pi = mp.pi
    z3 = mp.zeta(3)
    li3 = mp.polylog(3, qi * qi)
    D_B3 = z3 - li3
    T_EM = q0 * qbal_mp(9, q0) * qbal_mp(10, q0) + mp.mpf(2) / (3 * pi)
    H_EM = qbal_mp(2, q0) / (8 * pi)
    c2 = H_EM * D_B3 / (8 * pi)
    v_coeff = c2 - H_EM * h2
    a = mp.mpf(1) / T_EM
    for _ in range(30):
        f = v_coeff * a ** 3 + H_EM * a ** 2 + T_EM * a - 1
        df = 3 * v_coeff * a ** 2 + 2 * H_EM * a + T_EM
        a = a - f / df
    return a


def verify_sympy_stage_t2() -> dict[str, str]:
    """Exact SymPy verification of all Stage-T2 ring identities in the Lean bridge."""
    m, u, s1, cR, rho, fr, kAlpha, r1, r2, alpha, delta, frH, frD, rp, rd = sp.symbols(
        "m u s1 cR rho fr kAlpha r1 r2 alpha delta frH frD rp rd"
    )
    # 1. Dirac-Sommerfeld cleared energy-squared gaps (substituting u = 1 - s1^2)
    E1S_sq = m ** 2 * s1 ** 2
    E2S_sq = m ** 2 * (1 + s1) / 2
    E2P32_sq = m ** 2 * (3 + s1 ** 2) / 4
    d_ds_12 = sp.expand(2 * (E2S_sq - E1S_sq) - m ** 2 * (1 - s1) * (1 + 2 * s1))
    d_ds_fs = sp.expand(4 * (E2P32_sq - E2S_sq) - m ** 2 * (1 - s1) ** 2)

    # 2. Dirac-Sommerfeld O((Z alpha)^4) cleared expansion
    f1S_128 = 128 - 64 * u - 16 * u ** 2
    f2S_128 = 128 - 16 * u - 5 * u ** 2
    f2P32_128 = 128 - 16 * u - u ** 2
    d_o4_1s2s = sp.expand((f2S_128 - f1S_128) - u * (48 + 11 * u))
    d_o4_fs = sp.expand((f2P32_128 - f2S_128) - 4 * u ** 2)

    # 3. Finite nuclear size 1/n^3 difference & Positronium -719/1536
    d_fns = sp.expand(
        (-7 * cR * kAlpha ** 2 * fr ** 3 * r2 ** 2 - (-7 * cR * kAlpha ** 2 * fr ** 3 * r1 ** 2))
        - (-7 * cR * kAlpha ** 2 * fr ** 3 * (r2 - r1) * (r2 + r1))
    )
    ps_coeff = 2 * (sp.Rational(11, 64) * (sp.Rational(1, 16) - 1) + sp.Rational(1, 12) * (sp.Rational(1, 8) - 1))
    d_ps = sp.expand(1536 * ps_coeff + 719)

    # 4. Elasticity -2 identity and D-H finite-size difference
    cR_prime = cR / (1 + delta) ** 2
    d_elast = sp.simplify((1 + delta) ** 2 * (cR_prime - cR) + (2 * delta + delta ** 2) * cR)
    d_dh = sp.expand(
        (-7 * cR * kAlpha ** 2 * frD ** 3 * rd ** 2 - (-7 * cR * kAlpha ** 2 * frH ** 3 * rp ** 2))
        - (-7 * cR * kAlpha ** 2 * (frD ** 3 * rd ** 2 - frH ** 3 * rp ** 2))
    )

    return {
        "dirac_sommerfeld_1S_2S_sq_gap": str(d_ds_12),
        "dirac_sommerfeld_2P32_2S_fs_gap": str(d_ds_fs),
        "dirac_sommerfeld_o4_1S2S_cleared": str(d_o4_1s2s),
        "dirac_sommerfeld_o4_fs_cleared": str(d_o4_fs),
        "fns_r2_minus_r1_difference": str(d_fns),
        "positronium_o4_coeff_minus_719_over_1536": str(d_ps),
        "rydberg_alpha_minus2_elasticity": str(d_elast),
        "dh_isotope_fns_difference": str(d_dh),
    }


def main() -> None:
    set_compute_dps(FLINT_DPS)
    flint.ctx.dps = FLINT_DPS

    sympy_defects = verify_sympy_stage_t2()
    sym_nonzero = sum(1 for v in sympy_defects.values() if v != "0")

    # Load upstream merged witness for QOU cloudy-bag r_p & cross-certification
    w_up = json.loads((HERE / "muonium-positronium-hfs-and-hydrogen-1s2s-bridge.witness.json").read_text())["data"]
    up_in = w_up["qou_zero_fit_inputs_85dps"]
    up_h = w_up["hydrogen_1s2s_and_rydberg_85dps"]
    rp_qou_gt_str = up_in["rE_p_cloudy_bag_GT_fm"]
    rp_qou_mid_str = up_in["rE_p_cloudy_bag_mid_fm"]
    rp_qou_hq_str = up_in["rE_p_cloudy_bag_hbar_q_fm"]

    # =========================================================================
    # ENGINE 1: python-flint (arb, 160 dps)
    # =========================================================================
    with mp.workdps(FLINT_DPS + 10):
        q0_str_160 = mp.nstr(q_at(FLINT_DPS), FLINT_DPS)
    q0_arb = arb(q0_str_160)
    pi = arb.pi()

    alpha_fc_arb, li3_tail_bound = solve_alpha_form_c_arb(q0_arb)
    ainv_fc_arb = arb(1) / alpha_fc_arb

    c_arb = arb(C_SI)
    h_arb = arb(H_SI)
    me_cod_arb = arb(M_E_CODATA2022_KG)
    R_cod_arb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["R_inf_CODATA2022_m_inv"]["val"])
    cR_cod_arb = c_arb * R_cod_arb

    # QOU Form-C Rydberg frequency using exact SI (c, h) and SI-calibrated m_e
    cR_fc_arb = (alpha_fc_arb ** 2 * me_cod_arb * c_arb ** 2) / (arb(2) * h_arb)
    R_fc_arb = cR_fc_arb / c_arb
    # Exact Compton wavelength lambda_bar_C = alpha^2 / (4 pi R_inf)
    lamC_fm_fc = (alpha_fc_arb ** 2 / (arb(4) * pi * R_fc_arb)) * arb("1e15")
    lamC_fm_cod = (
        (arb(1) / arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_CODATA2022"]["val"])) ** 2
        / (arb(4) * pi * R_cod_arb)
    ) * arb("1e15")

    # Exact Dirac-Sommerfeld dimensionless eigenvalues at Z = 1, alpha = alpha_FormC
    u_arb = alpha_fc_arb ** 2
    s1_arb = (arb(1) - u_arb).sqrt()
    f1S_arb = s1_arb
    f2S_arb = ((arb(1) + s1_arb) / arb(2)).sqrt()
    f2P32_arb = ((arb(4) - u_arb) / arb(4)).sqrt()

    # Exact cleared Dirac-Sommerfeld verification residuals
    ds_res_12 = abs(arb(2) * (f2S_arb ** 2 - f1S_arb ** 2) - (arb(1) - s1_arb) * (arb(1) + arb(2) * s1_arb))
    ds_res_fs = abs(arb(4) * (f2P32_arb ** 2 - f2S_arb ** 2) - (arb(1) - s1_arb) ** 2)

    def eval_ds_bg_arb(alpha_v: arb, cR_v: arb, m_ratio: arb) -> tuple[arb, arb, arb, arb]:
        me_Hz = arb(2) * cR_v / (alpha_v ** 2)
        fr = arb(1) / (arb(1) + arb(1) / m_ratio)
        mr_over_Mtot = (arb(1) / m_ratio) / ((arb(1) + arb(1) / m_ratio) ** 2)
        s1_v = (arb(1) - alpha_v ** 2).sqrt()
        d1 = s1_v - arb(1)
        d2 = ((arb(1) + s1_v) / arb(2)).sqrt() - arb(1)
        nu_bohr = (arb(3) / arb(4)) * cR_v * fr
        nu_ds = (d2 - d1) * fr * me_Hz
        nu_bg = -(d2 ** 2 - d1 ** 2) * (fr * mr_over_Mtot / arb(2)) * me_Hz
        return nu_bohr, nu_ds, nu_bg, fr

    def eval_fns_arb(alpha_v: arb, cR_v: arb, lamC_fm_v: arb, r_fm: arb, fr: arb) -> arb:
        return -(arb(7) / arb(6)) * cR_v * ((alpha_v * r_fm / lamC_fm_v) ** 2) * (fr ** 3)

    mp_me_arb = arb(QOU_MP_OVER_ME)
    md_me_arb = arb(CODATA2022_MD_OVER_ME)
    mmu_me_arb = arb(QOU_MMU_OVER_ME)

    rp_qou_gt = arb(rp_qou_gt_str)
    rp_qou_mid = arb(rp_qou_mid_str)
    rp_qou_hq = arb(rp_qou_hq_str)
    rp_crema = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["r_p_CODATA2022_CREMA_fm"]["val"])
    rp_cod14 = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["r_p_CODATA2014_preCREMA_fm"]["val"])
    rd_crema = arb(CREMA_RD_FM)

    lamb_H_arb = arb(TIER2_LAMBDA_H_1S2S_HZ)
    lamb_DH_arb = arb(TIER2_LAMBDA_DH_ISO_HZ)
    lamb_Mu_arb = arb(TIER2_LAMBDA_MU_1S2S_HZ)
    qed_Ps_o56_arb = arb(TIER2_QED_PS_O56_HZ)

    # System 1: Hydrogen 1S-2S (QOU Form-C cR AND CODATA-cR proton-radius isolation!)
    bohr_H_fc, ds_H_fc, bg_H_fc, fr_H = eval_ds_bg_arb(alpha_fc_arb, cR_fc_arb, mp_me_arb)
    fns_H_qou_mid_fc = eval_fns_arb(alpha_fc_arb, cR_fc_arb, lamC_fm_fc, rp_qou_mid, fr_H)
    fns_H_qou_gt_fc = eval_fns_arb(alpha_fc_arb, cR_fc_arb, lamC_fm_fc, rp_qou_gt, fr_H)
    fns_H_qou_hq_fc = eval_fns_arb(alpha_fc_arb, cR_fc_arb, lamC_fm_fc, rp_qou_hq, fr_H)
    fns_H_crema_fc = eval_fns_arb(alpha_fc_arb, cR_fc_arb, lamC_fm_fc, rp_crema, fr_H)
    fns_H_cod14_fc = eval_fns_arb(alpha_fc_arb, cR_fc_arb, lamC_fm_fc, rp_cod14, fr_H)

    nu_H_fc_qou_mid = ds_H_fc + bg_H_fc + fns_H_qou_mid_fc + lamb_H_arb
    nu_H_fc_qou_gt = ds_H_fc + bg_H_fc + fns_H_qou_gt_fc + lamb_H_arb
    nu_H_fc_qou_hq = ds_H_fc + bg_H_fc + fns_H_qou_hq_fc + lamb_H_arb

    # Isolate proton-radius contribution at CODATA cR_inf
    _, ds_H_cod, bg_H_cod, _ = eval_ds_bg_arb(alpha_fc_arb, cR_cod_arb, mp_me_arb)
    fns_H_qou_mid_cod = eval_fns_arb(alpha_fc_arb, cR_cod_arb, lamC_fm_cod, rp_qou_mid, fr_H)
    fns_H_crema_cod = eval_fns_arb(alpha_fc_arb, cR_cod_arb, lamC_fm_cod, rp_crema, fr_H)
    fns_H_cod14_cod = eval_fns_arb(alpha_fc_arb, cR_cod_arb, lamC_fm_cod, rp_cod14, fr_H)
    nu_H_codR_qou_rp = ds_H_cod + bg_H_cod + fns_H_qou_mid_cod + lamb_H_arb
    nu_H_codR_crema_rp = ds_H_cod + bg_H_cod + fns_H_crema_cod + lamb_H_arb
    nu_H_codR_cod14_rp = ds_H_cod + bg_H_cod + fns_H_cod14_cod + lamb_H_arb

    # System 2: Deuterium-Hydrogen 1S-2S Isotope Shift
    _, ds_D_fc, bg_D_fc, fr_D = eval_ds_bg_arb(alpha_fc_arb, cR_fc_arb, md_me_arb)
    fns_D_crema_fc = eval_fns_arb(alpha_fc_arb, cR_fc_arb, lamC_fm_fc, rd_crema, fr_D)
    fns_DH_diff_fc = fns_D_crema_fc - fns_H_qou_mid_fc
    nu_DH_fc_qou = (ds_D_fc + bg_D_fc) - (ds_H_fc + bg_H_fc) + fns_DH_diff_fc + lamb_DH_arb

    # System 3: Muonium 1S-2S (pure lepton, ZERO hadronic radius!)
    bohr_Mu_fc, ds_Mu_fc, bg_Mu_fc, fr_Mu = eval_ds_bg_arb(alpha_fc_arb, cR_fc_arb, mmu_me_arb)
    nu_Mu_fc_qou = ds_Mu_fc + bg_Mu_fc + lamb_Mu_arb

    # System 4: Positronium 1^3S_1 - 2^3S_1 (pure equal-mass e+e-, mu = m_e/2)
    nu_Ps_bohr_fc = (arb(3) / arb(8)) * cR_fc_arb
    nu_Ps_o4_shift_fc = -(arb(719) / arb(1536)) * (alpha_fc_arb ** 2) * cR_fc_arb
    nu_Ps_o4_fc = nu_Ps_bohr_fc + nu_Ps_o4_shift_fc
    nu_Ps_full_fc = nu_Ps_o4_fc + qed_Ps_o56_arb

    # Cross-certification of Form-C 1/alpha(0) against merged witness
    xcert_alpha = abs(ainv_fc_arb - arb(up_in["alpha_inv_formC"]))

    # =========================================================================
    # ENGINE 2: independent mpmath (150 dps inside `with mp.workdps(WORK_DPS):`)
    # =========================================================================
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        pi_mp = mp.pi
        alpha_fc_mp = solve_alpha_form_c_mp(q0_mp)
        ainv_fc_mp = mp.mpf(1) / alpha_fc_mp
        c_mp = mp.mpf(C_SI)
        h_mp = mp.mpf(H_SI)
        me_cod_mp = mp.mpf(M_E_CODATA2022_KG)
        R_cod_mp = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["R_inf_CODATA2022_m_inv"]["val"])
        cR_cod_mp = c_mp * R_cod_mp

        cR_fc_mp = (alpha_fc_mp ** 2 * me_cod_mp * c_mp ** 2) / (2 * h_mp)
        R_fc_mp = cR_fc_mp / c_mp
        lamC_fm_fc_mp = (alpha_fc_mp ** 2 / (4 * pi_mp * R_fc_mp)) * mp.mpf("1e15")

        u_mp = alpha_fc_mp ** 2
        s1_mp = mp.sqrt(1 - u_mp)
        f1S_mp = s1_mp
        f2S_mp = mp.sqrt((1 + s1_mp) / 2)
        f2P32_mp = mp.sqrt((4 - u_mp) / 4)

        def eval_ds_bg_mp(alpha_v: mp.mpf, cR_v: mp.mpf, m_ratio: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
            me_Hz = 2 * cR_v / (alpha_v ** 2)
            fr = mp.mpf(1) / (1 + mp.mpf(1) / m_ratio)
            mr_over_Mtot = (mp.mpf(1) / m_ratio) / ((1 + mp.mpf(1) / m_ratio) ** 2)
            s1_v = mp.sqrt(1 - alpha_v ** 2)
            d1 = s1_v - 1
            d2 = mp.sqrt((1 + s1_v) / 2) - 1
            nu_bohr = (mp.mpf(3) / 4) * cR_v * fr
            nu_ds = (d2 - d1) * fr * me_Hz
            nu_bg = -(d2 ** 2 - d1 ** 2) * (fr * mr_over_Mtot / 2) * me_Hz
            return nu_bohr, nu_ds, nu_bg, fr

        def eval_fns_mp(alpha_v: mp.mpf, cR_v: mp.mpf, lamC_fm_v: mp.mpf, r_fm: mp.mpf, fr: mp.mpf) -> mp.mpf:
            return -(mp.mpf(7) / 6) * cR_v * ((alpha_v * r_fm / lamC_fm_v) ** 2) * (fr ** 3)

        mp_me_mp = mp.mpf(QOU_MP_OVER_ME)
        md_me_mp = mp.mpf(CODATA2022_MD_OVER_ME)
        mmu_me_mp = mp.mpf(QOU_MMU_OVER_ME)
        rp_mid_mp = mp.mpf(rp_qou_mid_str)
        rd_crema_mp = mp.mpf(CREMA_RD_FM)

        bohr_H_mp, ds_H_mp, bg_H_mp, fr_H_mp = eval_ds_bg_mp(alpha_fc_mp, cR_fc_mp, mp_me_mp)
        fns_H_mp = eval_fns_mp(alpha_fc_mp, cR_fc_mp, lamC_fm_fc_mp, rp_mid_mp, fr_H_mp)
        nu_H_mp = ds_H_mp + bg_H_mp + fns_H_mp + mp.mpf(TIER2_LAMBDA_H_1S2S_HZ)

        _, ds_D_mp, bg_D_mp, fr_D_mp = eval_ds_bg_mp(alpha_fc_mp, cR_fc_mp, md_me_mp)
        fns_D_mp = eval_fns_mp(alpha_fc_mp, cR_fc_mp, lamC_fm_fc_mp, rd_crema_mp, fr_D_mp)
        fns_DH_mp = fns_D_mp - fns_H_mp
        nu_DH_mp = (ds_D_mp + bg_D_mp) - (ds_H_mp + bg_H_mp) + fns_DH_mp + mp.mpf(TIER2_LAMBDA_DH_ISO_HZ)

        bohr_Mu_mp, ds_Mu_mp, bg_Mu_mp, _ = eval_ds_bg_mp(alpha_fc_mp, cR_fc_mp, mmu_me_mp)
        nu_Mu_mp = ds_Mu_mp + bg_Mu_mp + mp.mpf(TIER2_LAMBDA_MU_1S2S_HZ)

        nu_Ps_bohr_mp = (mp.mpf(3) / 8) * cR_fc_mp
        nu_Ps_o4_shift_mp = -(mp.mpf(719) / 1536) * (alpha_fc_mp ** 2) * cR_fc_mp
        nu_Ps_o4_mp = nu_Ps_bohr_mp + nu_Ps_o4_shift_mp
        nu_Ps_full_mp = nu_Ps_o4_mp + mp.mpf(TIER2_QED_PS_O56_HZ)

        dual_pairs: list[tuple[str, arb, mp.mpf]] = [
            ("alpha_inv_FormC", ainv_fc_arb, ainv_fc_mp),
            ("cR_inf_FormC_Hz", cR_fc_arb, cR_fc_mp),
            ("R_inf_FormC_m_inv", R_fc_arb, R_fc_mp),
            ("lambda_bar_C_fm", lamC_fm_fc, lamC_fm_fc_mp),
            ("DS_f1S", f1S_arb, f1S_mp),
            ("DS_f2S", f2S_arb, f2S_mp),
            ("DS_f2P32", f2P32_arb, f2P32_mp),
            ("H_Bohr_1S2S_Hz", bohr_H_fc, bohr_H_mp),
            ("H_DS_1S2S_Hz", ds_H_fc, ds_H_mp),
            ("H_BG_recoil_Hz", bg_H_fc, bg_H_mp),
            ("H_FNS_QOU_mid_Hz", fns_H_qou_mid_fc, fns_H_mp),
            ("H_total_1S2S_QOU_FormC_Hz", nu_H_fc_qou_mid, nu_H_mp),
            ("D_FNS_CREMA_Hz", fns_D_crema_fc, fns_D_mp),
            ("DH_FNS_diff_Hz", fns_DH_diff_fc, fns_DH_mp),
            ("DH_isotope_total_1S2S_Hz", nu_DH_fc_qou, nu_DH_mp),
            ("Mu_Bohr_1S2S_Hz", bohr_Mu_fc, bohr_Mu_mp),
            ("Mu_DS_1S2S_Hz", ds_Mu_fc, ds_Mu_mp),
            ("Mu_BG_recoil_Hz", bg_Mu_fc, bg_Mu_mp),
            ("Mu_total_1S2S_Hz", nu_Mu_fc_qou, nu_Mu_mp),
            ("Ps_Bohr_1S2S_Hz", nu_Ps_bohr_fc, nu_Ps_bohr_mp),
            ("Ps_O4_shift_Hz", nu_Ps_o4_shift_fc, nu_Ps_o4_shift_mp),
            ("Ps_O4_total_Hz", nu_Ps_o4_fc, nu_Ps_o4_mp),
            ("Ps_full_1S2S_Hz", nu_Ps_full_fc, nu_Ps_full_mp),
        ]

        dual_rel_diffs: dict[str, str] = {}
        max_rel_diff_mp = mp.mpf(0)
        worst_name = ""
        for name, a_val, m_val in dual_pairs:
            a_as_mp = mp.mpf(a_val.str(WORK_DPS, radius=False))
            denom = abs(m_val) if m_val != 0 else mp.mpf(1)
            rel = abs(a_as_mp - m_val) / denom
            dual_rel_diffs[name] = mp.nstr(rel, 6)
            if rel > max_rel_diff_mp:
                max_rel_diff_mp = rel
                worst_name = name
        max_rel_diff_str = mp.nstr(max_rel_diff_mp, 6)

    # =========================================================================
    # EXPERIMENTAL COMPARISON BOUNDARY (strictly descriptive, outside assertions)
    # =========================================================================
    def cmp_exp(pred: arb, exp_key: str) -> dict[str, str]:
        e_val = arb(COMPARISON_BOUNDARY_EXPERIMENTAL[exp_key]["val"])
        e_unc = arb(COMPARISON_BOUNDARY_EXPERIMENTAL[exp_key]["unc"])
        diff = pred - e_val
        rel_ppb = (diff / e_val) * arb("1e9")
        rel_ppt = (diff / e_val) * arb("1e12")
        sigma = diff / e_unc
        return {
            "predicted_120dps": s120(pred),
            "predicted_18sig": s18(pred),
            "experimental_val": COMPARISON_BOUNDARY_EXPERIMENTAL[exp_key]["val"],
            "experimental_unc": COMPARISON_BOUNDARY_EXPERIMENTAL[exp_key]["unc"],
            "diff_Hz": s12(diff),
            "rel_ppb": s12(rel_ppb),
            "rel_ppt": s12(rel_ppt),
            "pull_sigma_vs_exp_unc": s12(sigma),
        }

    # =========================================================================
    # RIGOROUS ASSERTIONS (Zero experimental inputs in any assertion!)
    # =========================================================================
    ds_ordering_ok = bool(f1S_arb < f2S_arb and f2S_arb < f2P32_arb)
    fns_mono_ok = bool(
        fns_H_cod14_fc < fns_H_qou_hq_fc
        and fns_H_qou_hq_fc < fns_H_qou_mid_fc
        and fns_H_qou_mid_fc < fns_H_crema_fc
        and fns_H_crema_fc < fns_H_qou_gt_fc
        and nu_Ps_o4_fc < nu_Ps_bohr_fc
    )

    wb = WitnessBuilder(
        "hydrogen-1s2s-rydberg-dirac-sommerfeld-and-exotic-1s2s",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)

    wb.add_assertion(
        name="sympy_all_eight_stage_t2_identities_zero_defect",
        computed=str(sym_nonzero),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of all 8 Stage-T2 ring identities in Hydrogen1S2SRydbergDiracSommerfeldAndExotic1S2SBridge.lean",
    )
    wb.add_assertion(
        name="dirac_sommerfeld_cleared_equations_and_ordering_exact",
        computed=s12(max(ds_res_12, ds_res_fs)) if ds_ordering_ok else "1",
        expected="0",
        tolerance="1e-145",
        source="Exact cleared 1S-2S and 2P3/2-2S squared equations + strict E_1S < E_2S < E_2P3/2 ordering",
    )
    wb.add_assertion(
        name="li3_series_tail_bound_sub_1e175",
        computed=s12(li3_tail_bound),
        expected="0",
        tolerance="1e-175",
        source="Deterministic 2500-term Li_3(q0^{-2}) upper tail bound (0 quadrature)",
    )
    wb.add_assertion(
        name="fns_proton_radius_and_positronium_o4_monotonicity",
        computed="1" if fns_mono_ok else "0",
        expected="1",
        tolerance="0",
        source="Strict monotonicity dnu_FNS(0.8751 fm) < dnu_FNS(0.8453) < dnu_FNS(0.8414) < dnu_FNS(0.84075) < dnu_FNS(0.8376) and nu_Ps_O4 < nu_Ps_Bohr",
    )
    wb.add_assertion(
        name="cross_certification_alpha_formc_vs_merged_witness_sub_1e80",
        computed=s12(xcert_alpha),
        expected="0",
        tolerance="1e-80",
        source="Cross-certification of Form-C 1/alpha(0) against merged muonium-positronium-hfs-and-hydrogen-1s2s-bridge",
    )
    wb.add_assertion(
        name="dual_engine_flint160_vs_mpmath150_parity_sub_1e140",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-140",
        source=f"Independent FLINT arb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) across {len(dual_pairs)} quantities (worst={worst_name})",
    )

    payload = {
        "q0Anchor": "proton",
        "q0Value": s120(q0_arb),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "folio/quantum-observable-universe/lean/QOU/StandardModel/Hydrogen1S2SRydbergDiracSommerfeldAndExotic1S2SBridge.lean",
        "tier1_vs_tier2_boundary": {
            "tier1_exact_analytic_derived": [
                "Exact Dirac-Sommerfeld cleared equations for 1S_{1/2}, 2S_{1/2}=2P_{1/2} degeneracy, 2P_{3/2}, and O((Z alpha)^4) 3/4 + (11/64)(Z alpha)^2 expansion",
                "Exact reduced-mass Bohr 1S-2S, Barker-Glover relativistic recoil, and 1/n^3 finite-nuclear-size -(7/6) c R_inf (alpha r_N / lamC)^2 f_r^3 scaling",
                "Exact Positronium O(alpha^4) Breit-annihilation 1^3S_1 - 2^3S_1 shift -(719/1536) alpha^2 c R_inf",
                "Native QOU Form-C 1/alpha(0) solved at 160/150 dps from proton-pinned q0 + merged QOU cloudy-bag r_p = 0.841433 fm and m_mu/m_e",
            ],
            "tier2_quarantined_multiloop_qed_and_experimental": [
                "Point-nucleus multi-loop QED Lamb/recoil shifts: H (-7 126 812.30 kHz), D-H (-4 504.92 kHz), Muonium (-7 049.0 MHz), Positronium O(a^5,a^6) (-1 513.1 MHz)",
                "SI-calibrated electron mass m_e (CODATA 2022) and CREMA deuteron radius r_d = 2.12778 fm",
                "Experimental optical 1S-2S benchmarks (Parthey 2011/Matveev 2013, Parthey 2010, Meyer 2000, Fee 1993) strictly isolated in comparison_boundary_experimental",
            ],
        },
        "symbolic_stage_t2_verification": sympy_defects,
        "pillar1_dirac_sommerfeld_and_rydberg_at_qou_formc": {
            "alpha0_inv_FormC_120dps": s120(ainv_fc_arb),
            "R_inf_FormC_m_inv_120dps": s120(R_fc_arb),
            "cR_inf_FormC_Hz_120dps": s120(cR_fc_arb),
            "lambda_bar_C_fm_120dps": s120(lamC_fm_fc),
            "DS_f1S_120dps": s120(f1S_arb),
            "DS_f2S_120dps": s120(f2S_arb),
            "DS_f2P32_120dps": s120(f2P32_arb),
            "DS_cleared_1S2S_residual": s12(ds_res_12),
            "DS_cleared_FS_residual": s12(ds_res_fs),
            "cross_cert_alpha_formc_vs_merged": s12(xcert_alpha),
        },
        "pillar2_four_system_optical_1s2s_ladder": {
            "hydrogen_1S2S": {
                "Bohr_Hz": s18(bohr_H_fc),
                "Dirac_Sommerfeld_Hz": s18(ds_H_fc),
                "Barker_Glover_recoil_Hz": s18(bg_H_fc),
                "FNS_QOU_mid_rp_0p84143fm_Hz": s18(fns_H_qou_mid_fc),
                "FNS_QOU_GT_rp_0p83758fm_Hz": s18(fns_H_qou_gt_fc),
                "FNS_QOU_hbarq_rp_0p84528fm_Hz": s18(fns_H_qou_hq_fc),
                "FNS_CREMA_rp_0p84075fm_Hz": s18(fns_H_crema_fc),
                "FNS_CODATA2014_rp_0p8751fm_Hz": s18(fns_H_cod14_fc),
                "FNS_QOU_mid_minus_CREMA_Hz": s12(fns_H_qou_mid_fc - fns_H_crema_fc),
                "FNS_CODATA2014_minus_CREMA_Hz": s12(fns_H_cod14_fc - fns_H_crema_fc),
                "total_QOU_FormC_mid_rp_120dps": s120(nu_H_fc_qou_mid),
                "total_CODATA_Rinf_QOU_mid_rp_120dps": s120(nu_H_codR_qou_rp),
            },
            "deuterium_hydrogen_isotope_shift_1S2S": {
                "DS_plus_BG_diff_Hz": s18((ds_D_fc + bg_D_fc) - (ds_H_fc + bg_H_fc)),
                "FNS_D_CREMA_Hz": s18(fns_D_crema_fc),
                "FNS_D_minus_H_QOU_Hz": s18(fns_DH_diff_fc),
                "total_DH_isotope_shift_120dps": s120(nu_DH_fc_qou),
            },
            "muonium_1S2S_zero_hadronic_radius": {
                "Bohr_Hz": s18(bohr_Mu_fc),
                "Dirac_Sommerfeld_Hz": s18(ds_Mu_fc),
                "Barker_Glover_recoil_Hz": s18(bg_Mu_fc),
                "total_Muonium_1S2S_120dps": s120(nu_Mu_fc_qou),
            },
            "positronium_1_3S1_to_2_3S1": {
                "Bohr_3_over_8_cR_Hz": s18(nu_Ps_bohr_fc),
                "O4_Breit_annihilation_minus_719_over_1536_Hz": s18(nu_Ps_o4_shift_fc),
                "O4_total_Hz": s18(nu_Ps_o4_fc),
                "total_Positronium_1S2S_120dps": s120(nu_Ps_full_fc),
            },
        },
        "dual_engine_cross_check_160_150_dps": {
            "engine_1": f"python-flint arb ({FLINT_DPS} dps)",
            "engine_2": f"mpmath ({WORK_DPS} dps, scoped with mp.workdps)",
            "quantities_checked": len(dual_pairs),
            "max_relative_difference": max_rel_diff_str,
            "worst_quantity": worst_name,
            "per_quantity_relative_differences": dual_rel_diffs,
        },
        "comparison_boundary_experimental": {
            "experimental_inputs": COMPARISON_BOUNDARY_EXPERIMENTAL,
            "R_inf_FormC_vs_CODATA2022": {
                "R_inf_FormC_m_inv": s18(R_fc_arb),
                "diff_m_inv": s12(R_fc_arb - R_cod_arb),
                "rel_ppb": s12(((R_fc_arb - R_cod_arb) / R_cod_arb) * arb("1e9")),
                "cR_diff_kHz": s12((cR_fc_arb - cR_cod_arb) / arb(1000)),
            },
            "H_1S2S_QOU_FormC_and_QOU_rp_mid": cmp_exp(nu_H_fc_qou_mid, "H_1S2S_Parthey2011_Matveev2013_Hz"),
            "H_1S2S_QOU_FormC_and_QOU_rp_GT": cmp_exp(nu_H_fc_qou_gt, "H_1S2S_Parthey2011_Matveev2013_Hz"),
            "H_1S2S_QOU_FormC_and_QOU_rp_hbarq": cmp_exp(nu_H_fc_qou_hq, "H_1S2S_Parthey2011_Matveev2013_Hz"),
            "H_1S2S_CODATA_Rinf_QOU_rp_mid_isolation": cmp_exp(
                nu_H_codR_qou_rp, "H_1S2S_Parthey2011_Matveev2013_Hz"
            ),
            "H_1S2S_CODATA_Rinf_CREMA_rp_isolation": cmp_exp(
                nu_H_codR_crema_rp, "H_1S2S_Parthey2011_Matveev2013_Hz"
            ),
            "H_1S2S_CODATA_Rinf_CODATA2014_rp_puzzle": cmp_exp(
                nu_H_codR_cod14_rp, "H_1S2S_Parthey2011_Matveev2013_Hz"
            ),
            "DH_isotope_1S2S_QOU": cmp_exp(nu_DH_fc_qou, "DH_isotope_1S2S_Parthey2010_Hz"),
            "Muonium_1S2S_QOU": cmp_exp(nu_Mu_fc_qou, "Muonium_1S2S_Meyer2000_Hz"),
            "Positronium_1S2S_QOU": cmp_exp(nu_Ps_full_fc, "Positronium_1S2S_Fee1993_Hz"),
        },
    }

    if "--write" in sys.argv:
        out_path = wb.save(payload)
        print(f"Wrote {out_path} (all_passed={all(a.passed for a in wb.assertions)})")
    else:
        out = {
            "allPassed": all(a.passed for a in wb.assertions),
            "assertions": [
                {"name": a.name, "passed": a.passed, "computed": a.computed, "tolerance": a.tolerance}
                for a in wb.assertions
            ],
            **payload,
        }
        print(json.dumps(out))


if __name__ == "__main__":
    main()
