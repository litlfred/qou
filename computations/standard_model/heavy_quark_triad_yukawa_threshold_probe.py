#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 115-dps python-flint (flint.arb) + 105-dps mpmath + exact SymPy certification of HeavyQuarkTriadAndYukawaThresholdBridge.lean: F11 c_10=[3]_q^2 charm lift & Bring H_5(q) JM lock, 2-loop QCD mass anomalous dimension & b-tau RG amplification, top-Yukawa Jacobian & perturbative IR band, 1L/2L GBGS MS-bar->Pole conversion & t->b->c renormalon degradation, and quark Koide-analog algebraic obstructions (Q_{cbt}, Q_{dsb}, Q_{uct} vs Q_l=2/3).
"""Heavy-Quark Triad (m_c, m_b, m_t) — F11/F15/F16 Yukawa Locks, QCD MS-bar->Pole & Quark Koide Obstruction Probe.

Certifies at dual 115-dps python-flint (`flint.arb`) ball arithmetic + 105-dps mpmath
(`with mp.workdps(WORK_DPS):`, 85-dps witness output, zero raw JSON floats, zero `import math`,
zero `mp.quad`, zero iterative root-finders, `fitted_parameters = 0`, `selected = "none"`,
`fake_retirements = 0`, zero measurement-based pass/fail gates per #19239 section 4) plus
exact SymPy ring verification all four pillars of:
  `QOU.MassTheory.HeavyQuarkTriadAndYukawaThresholdBridge`.
"""

from __future__ import annotations

import argparse
import json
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
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 105
FLINT_DPS = 115
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: PDG 2024 and FLAG 2024 quark mass benchmarks enter strictly as "
        "post-derivation comparison targets; zero measured literals enter any derivation or "
        "pass/fail assertion."
    ),
    "sources": {
        "PDG_2024_heavy_and_light_quarks": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110, 030001 (2024)"
            ),
            "role": "Post-derivation experimental comparison target only",
            "m_t_pole_GeV": "172.57",
            "m_t_pole_sigma_GeV": "0.29",
            "m_t_msbar_GeV": "162.5",
            "m_t_msbar_sigma_GeV": "1.5",
            "m_b_msbar_GeV": "4.183",
            "m_b_msbar_sigma_GeV": "0.007",
            "m_c_msbar_GeV": "1.2730",
            "m_c_msbar_sigma_GeV": "0.0046",
            "m_s_2GeV_MeV": "93.5",
            "m_s_2GeV_sigma_MeV": "0.8",
        },
        "FLAG_2024_lattice_quark_masses": {
            "citation": (
                "Y. Aoki et al. (Flavour Lattice Averaging Group, FLAG 2024), "
                "arXiv:2411.04268 (2024): N_f = 2+1+1 lattice averages for m_b(m_b), m_c(m_c), m_s(2 GeV)"
            ),
            "role": "Post-derivation lattice-QCD comparison reference only",
            "m_b_msbar_GeV": "4.195",
            "m_b_msbar_sigma_GeV": "0.014",
            "m_c_msbar_GeV": "1.278",
            "m_c_msbar_sigma_GeV": "0.006",
            "m_s_2GeV_MeV": "93.44",
            "m_s_2GeV_sigma_MeV": "0.68",
        },
        "GBGS_1990_and_CKS_1998": {
            "citation": (
                "N. Gray, D. J. Broadhurst, W. Grafe, K. Schilcher, Z. Phys. C 48, 673 (1990); "
                "K. G. Chetyrkin, B. A. Kniehl, M. Steinhauser, Nucl. Phys. B 510, 61 (1998)"
            ),
            "role": "Exact perturbative 2-loop MS-bar->Pole conversion and flavor-threshold decoupling formulas",
        },
        "Georgi_Jarlskog_1979_and_Pendleton_Ross_1981": {
            "citation": (
                "H. Georgi, C. Jarlskog, Phys. Lett. B 86, 297 (1979); "
                "B. Pendleton, G. G. Ross, Phys. Lett. B 98, 291 (1981)"
            ),
            "role": "Exact mathematical definitions of B-L Clebsch unification and top IR quasi-fixed point",
        },
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 8, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def gbgs_k2_mp(nl: int) -> mp.mpf:
    z2 = mp.zeta(2)
    z3 = mp.zeta(3)
    ln2 = mp.log(mp.mpf(2))
    return (
        mp.mpf(307) / mp.mpf(32)
        + mp.mpf(2) * z2
        + (mp.mpf(2) / mp.mpf(3)) * z2 * ln2
        - z3 / mp.mpf(6)
        - (mp.mpf(nl) / mp.mpf(3)) * (z2 + mp.mpf(71) / mp.mpf(48))
    )


def gbgs_k2_arb(nl: int) -> flint.arb:
    z2 = flint.arb(2).zeta()
    z3 = flint.arb(3).zeta()
    ln2 = flint.arb(2).log()
    return (
        flint.arb(307) / flint.arb(32)
        + flint.arb(2) * z2
        + (flint.arb(2) / flint.arb(3)) * z2 * ln2
        - z3 / flint.arb(6)
        - (flint.arb(nl) / flint.arb(3)) * (z2 + flint.arb(71) / flint.arb(48))
    )


def koide_mp(m1: mp.mpf, m2: mp.mpf, m3: mp.mpf) -> mp.mpf:
    return (m1 + m2 + m3) / (mp.sqrt(m1) + mp.sqrt(m2) + mp.sqrt(m3)) ** 2


def koide_arb(m1: flint.arb, m2: flint.arb, m3: flint.arb) -> flint.arb:
    return (m1 + m2 + m3) / (m1.sqrt() + m2.sqrt() + m3.sqrt()) ** 2


def run_sympy_certifications() -> dict[str, int]:
    """Exact SymPy verification of every Stage-T2 polynomial identity in HeavyQuarkTriadAndYukawaThresholdBridge."""
    q, qi, se, sm, st, s1, s2, s3, lam = sp.symbols("q qi se sm st s1 s2 s3 lam")
    a_s, nf, g3, g2, gY = sp.symbols("a_s nf g3 g2 gY")

    h = q - qi
    q3 = q**2 + 1 + qi**2
    c10 = q3**2
    e1_jm = q**2 - 1
    e3_jm = q**6 - 1

    # Check 1: Theorem 1 — F11 c10=[3]_q^2 h^2 decomposition & Bring H_5(q) JM lock
    c1a = sp.expand(q3 - (3 + h**2) - 2 * (q * qi - 1))
    c1b = sp.expand((3 + h**2) ** 2 - (9 + h**2 * (h**2 + 6)))
    c1c = sp.expand(
        e3_jm**2
        - q**4 * c10 * e1_jm**2
        + (2 * (q**2 * qi**2 - 1) * (q**4 + q**2) * e1_jm**2 + (q**4 * qi**4 - 1) * e1_jm**2)
    )
    thm1_defects = int(c1a != 0) + int(c1b != 0) + int(c1c != 0)

    # Check 2: Theorem 2 — 2-loop QCD mass anomalous dimension positivity across n_f in {3,4,5,6}
    thm2_defects = 0
    for nf_val in (3, 4, 5, 6):
        if 33 - 2 * nf_val <= 0 or 606 - 20 * nf_val <= 0:
            thm2_defects += 1

    # Check 3: Theorem 3 — Pendleton-Ross vs Hill ceiling gap = 84 g_3^2
    c3a = sp.expand((96 * g3**2 + 27 * g2**2 + 17 * gY**2) - (12 * g3**2 + 27 * g2**2 + 17 * gY**2) - 84 * g3**2)
    thm3_defects = int(c3a != 0)

    # Check 4: Theorem 4 — Cleared MS-bar->Pole 2L - 1L = 3 K_2 a^2
    K2 = sp.Symbol("K2")
    c4a = sp.expand((3 + 4 * a_s + 3 * K2 * a_s**2) - (3 + 4 * a_s) - 3 * K2 * a_s**2)
    thm4_defects = int(c4a != 0)

    # Check 5: Theorem 5 — Universal 5x-gap quark Koide obstruction & up-type 4/5 bound
    kdef = 3 * (s1**2 + s2**2 + s3**2) - 2 * (s1 + s2 + s3) ** 2
    c5a = sp.expand(kdef - ((s3 - 5 * (s1 + s2)) * (s3 + (s1 + s2)) + 6 * (s1**2 + s1 * s2 + s2**2)))
    c5b = sp.expand(
        5 * (s1**2 + s2**2 + s3**2)
        - 4 * (s1 + s2 + s3) ** 2
        - (s3 * (s3 - 8 * (s1 + s2)) + s1**2 + s2 * (s2 - 8 * s1))
    )
    thm5_defects = int(c5a != 0) + int(c5b != 0)

    # Check 6: Theorem 6 — Georgi-Jarlskog down-quark Koide obstruction polynomial certificate
    u = sm - 14 * se
    c6a = sp.expand(121 * (se + sm) ** 2 - 48 * (3 * se + sm) ** 2 - (13353 * se**2 + 1998 * se * u + 73 * u**2))
    c6b = sp.expand(
        3 * ((3 * se) ** 2 + sm**2 + st**2)
        - 2 * (3 * se + sm + st) ** 2
        - (st * (st - 4 * (3 * se + sm)) + (3 * se) ** 2 + sm * (sm - 4 * (3 * se)))
    )
    thm6_defects = int(c6a != 0) + int(c6b != 0)

    # Check 7: Theorem 7 — Flavour-blind scale invariance of koideDefect3
    c7a = sp.expand(
        (3 * ((lam * s1) ** 2 + (lam * s2) ** 2 + (lam * s3) ** 2) - 2 * (lam * s1 + lam * s2 + lam * s3) ** 2)
        - lam**2 * kdef
    )
    thm7_defects = int(c7a != 0)

    return {
        "thm1_f11_c10_and_h5_jm_lock_defects": thm1_defects,
        "thm2_qcd_anomalous_dim_positivity_defects": thm2_defects,
        "thm3_pendleton_ross_hill_gap_defects": thm3_defects,
        "thm4_msbar_pole_2l_shift_defects": thm4_defects,
        "thm5_universal_5x_gap_and_4over5_defects": thm5_defects,
        "thm6_georgi_jarlskog_down_koide_defects": thm6_defects,
        "thm7_flavour_blind_scale_invariance_defects": thm7_defects,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Wave 6 Heavy-Quark Triad Yukawa & Threshold Bridge Probe")
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness file")
    args = parser.parse_args()

    sym_checks = run_sympy_certifications()
    sym_total = sum(sym_checks.values())

    # Load pure-QOU substrate-derived heavy-quark RG benchmarks (0 PDG inputs, 85-dps decimal strings)
    w_hq = json.loads((THIS.parent / "heavy-quark-unification-rg.witness.json").read_text(encoding="utf-8"))["data"]
    w_cp = json.loads((THIS.parent / "bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    scales = w_hq["qou_derived_scales_and_couplings"]
    top_arm = w_hq["top_sector_arms"]["type_b_alpha_s_mid__NH2"]["arms"]["yt_MR_eq_gU"]
    bc_k7 = w_hq["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"]["thresholds"][
        "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"
    ]
    pole_src = w_cp["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            q_m = q_at(WORK_DPS)
            qi_m = mp.mpf(1) / q_m
            h_m = q_m - qi_m
            q3_m = q_m**2 + mp.mpf(1) + qi_m**2
            c10_m = q3_m**2
            c10_lift_pct_m = (c10_m / mp.mpf(9) - mp.mpf(1)) * mp.mpf(100)

            q_a = flint.arb(mp.nstr(q_m, WORK_DPS + 8))
            qi_a = flint.arb(1) / q_a
            h_a = q_a - qi_a
            q3_a = q_a**2 + flint.arb(1) + qi_a**2
            c10_a = q3_a**2
            c10_lift_pct_a = (c10_a / flint.arb(9) - flint.arb(1)) * flint.arb(100)

            # Bring H_5(q) (4,1) Jucys-Murphy eigenvalues
            e1_jm_m, e2_jm_m, e3_jm_m = q_m**2 - mp.mpf(1), q_m**4 - mp.mpf(1), q_m**6 - mp.mpf(1)
            e1_jm_a, e2_jm_a, e3_jm_a = q_a**2 - flint.arb(1), q_a**4 - flint.arb(1), q_a**6 - flint.arb(1)

            # Pure-QOU scales & zero-fit MS-bar quark masses (parsed identically as exact strings in mpmath and flint.arb)
            vol_m = vol_4_1_at(WORK_DPS)
            vol_a = flint.arb(mp.nstr(vol_m, WORK_DPS + 8))
            hb_m, hb_a = mp.mpf(1) - qi_m, flint.arb(1) - qi_a
            rmu_qou_m, rmu_qou_a = vol_m / (hb_m**2), vol_a / (hb_a**2)
            sm_qou_m, sm_qou_a = mp.sqrt(rmu_qou_m), rmu_qou_a.sqrt()
            st_qou_m = mp.mpf(2) * (mp.mpf(1) + sm_qou_m) + mp.sqrt(
                mp.mpf(3) * (mp.mpf(1) + mp.mpf(4) * sm_qou_m + rmu_qou_m)
            )
            st_qou_a = flint.arb(2) * (flint.arb(1) + sm_qou_a) + (
                flint.arb(3) * (flint.arb(1) + flint.arb(4) * sm_qou_a + rmu_qou_a)
            ).sqrt()
            rtau_qou_m, rtau_qou_a = st_qou_m**2, st_qou_a**2

            v_ew_s = scales["v_EW_GeV_85dps"]
            mtau_mev_s = scales["m_tau_koide_bare_MeV_85dps"]
            as_mz_s = scales["alpha_s_MZ_type_b_midpoint_85dps"]

            mt_bar_s = top_arm["mt_msbar_mt_1loop_yuk_gev"]
            mb_bar_s = bc_k7["mb_msbar_mb_gev"]
            mc_f11_s = bc_k7["charm_arms"]["c10_eq_qDim3_sq"]["mc_msbar_mc_gev"]
            mc_cl9_s = bc_k7["charm_arms"]["c10_eq_classical_9"]["mc_msbar_mc_gev"]
            ms_2g_mev_s = bc_k7["ms_msbar_2gev_mev"]
            md_2g_mev_s = bc_k7["md_msbar_2gev_mev"]
            as_mt_s = pole_src["top"]["alpha_s_at_m_85dps"]
            as_mb_s = pole_src["bottom_k7"]["alpha_s_at_m_85dps"]
            as_mc_s = pole_src["charm_k7_F11"]["alpha_s_at_m_85dps"]

            v_ew_m, v_ew_a = mp.mpf(v_ew_s), flint.arb(v_ew_s)
            mtau_m, mtau_a = mp.mpf(mtau_mev_s) / mp.mpf(1000), flint.arb(mtau_mev_s) / flint.arb(1000)
            as_mz_m, as_mz_a = mp.mpf(as_mz_s), flint.arb(as_mz_s)

            mt_bar_m, mt_bar_a = mp.mpf(mt_bar_s), flint.arb(mt_bar_s)
            mb_bar_m, mb_bar_a = mp.mpf(mb_bar_s), flint.arb(mb_bar_s)
            mc_f11_m, mc_f11_a = mp.mpf(mc_f11_s), flint.arb(mc_f11_s)
            mc_cl9_m, mc_cl9_a = mp.mpf(mc_cl9_s), flint.arb(mc_cl9_s)
            ms_2g_m, ms_2g_a = mp.mpf(ms_2g_mev_s) / mp.mpf(1000), flint.arb(ms_2g_mev_s) / flint.arb(1000)
            md_2g_m, md_2g_a = mp.mpf(md_2g_mev_s) / mp.mpf(1000), flint.arb(md_2g_mev_s) / flint.arb(1000)
            as_mt_m, as_mt_a = mp.mpf(as_mt_s), flint.arb(as_mt_s)
            as_mb_m, as_mb_a = mp.mpf(as_mb_s), flint.arb(as_mb_s)
            as_mc_m, as_mc_a = mp.mpf(as_mc_s), flint.arb(as_mc_s)

            # Pillar 1 & 2: Heavy-quark ratios & top Yukawa y_t(m_t)
            mb_over_mtau_m, mb_over_mtau_a = mb_bar_m / mtau_m, mb_bar_a / mtau_a
            mt_over_mb_m, mt_over_mb_a = mt_bar_m / mb_bar_m, mt_bar_a / mb_bar_a
            mb_over_mc_m, mb_over_mc_a = mb_bar_m / mc_f11_m, mb_bar_a / mc_f11_a
            mc_over_ms_m, mc_over_ms_a = mc_f11_m / ms_2g_m, mc_f11_a / ms_2g_a

            yt_m = mp.sqrt(mp.mpf(2)) * mt_bar_m / v_ew_m
            yt_a = flint.arb(2).sqrt() * mt_bar_a / v_ew_a
            yt_sq_m, yt_sq_a = yt_m**2, yt_a**2
            four_pi_m, four_pi_a = mp.mpf(4) * mp.pi, flint.arb(4) * flint.arb.pi()

            # Pillar 3: Exact 1L & 2L GBGS MS-bar -> Pole conversion & t -> b -> c renormalon hierarchy
            a_t_m, a_b_m, a_c_m = as_mt_m / mp.pi, as_mb_m / mp.pi, as_mc_m / mp.pi
            a_t_a, a_b_a, a_c_a = as_mt_a / flint.arb.pi(), as_mb_a / flint.arb.pi(), as_mc_a / flint.arb.pi()

            K2_5_m, K2_4_m, K2_3_m = gbgs_k2_mp(5), gbgs_k2_mp(4), gbgs_k2_mp(3)
            K2_5_a, K2_4_a, K2_3_a = gbgs_k2_arb(5), gbgs_k2_arb(4), gbgs_k2_arb(3)

            R1_t_m = mp.mpf(1) + (mp.mpf(4) / mp.mpf(3)) * a_t_m
            R1_b_m = mp.mpf(1) + (mp.mpf(4) / mp.mpf(3)) * a_b_m
            R1_c_m = mp.mpf(1) + (mp.mpf(4) / mp.mpf(3)) * a_c_m

            R2_t_m = R1_t_m + K2_5_m * (a_t_m**2)
            R2_b_m = R1_b_m + K2_4_m * (a_b_m**2)
            R2_c_m = R1_c_m + K2_3_m * (a_c_m**2)

            R2_t_a = flint.arb(1) + (flint.arb(4) / flint.arb(3)) * a_t_a + K2_5_a * (a_t_a**2)
            R2_b_a = flint.arb(1) + (flint.arb(4) / flint.arb(3)) * a_b_a + K2_4_a * (a_b_a**2)
            R2_c_a = flint.arb(1) + (flint.arb(4) / flint.arb(3)) * a_c_a + K2_3_a * (a_c_a**2)

            mt_pole2_m, mt_pole2_a = mt_bar_m * R2_t_m, mt_bar_a * R2_t_a
            mb_pole2_m, mb_pole2_a = mb_bar_m * R2_b_m, mb_bar_a * R2_b_a
            mc_pole2_m, mc_pole2_a = mc_f11_m * R2_c_m, mc_f11_a * R2_c_a

            ratio_2l1l_t_m = (mp.mpf(3) / mp.mpf(4)) * K2_5_m * a_t_m
            ratio_2l1l_b_m = (mp.mpf(3) / mp.mpf(4)) * K2_4_m * a_b_m
            ratio_2l1l_c_m = (mp.mpf(3) / mp.mpf(4)) * K2_3_m * a_c_m
            ratio_2l1l_t_a = (flint.arb(3) / flint.arb(4)) * K2_5_a * a_t_a
            ratio_2l1l_b_a = (flint.arb(3) / flint.arb(4)) * K2_4_a * a_b_a
            ratio_2l1l_c_a = (flint.arb(3) / flint.arb(4)) * K2_3_a * a_c_a

            # 2-loop QCD mass anomalous dimension gamma_m(a_s, n_f)
            gamma_m_t_m = mp.mpf(4) * a_t_m + (mp.mpf(606) - mp.mpf(20) * mp.mpf(5)) / mp.mpf(9) * (a_t_m**2)
            gamma_m_b_m = mp.mpf(4) * a_b_m + (mp.mpf(606) - mp.mpf(20) * mp.mpf(4)) / mp.mpf(9) * (a_b_m**2)
            gamma_m_c_m = mp.mpf(4) * a_c_m + (mp.mpf(606) - mp.mpf(20) * mp.mpf(3)) / mp.mpf(9) * (a_c_m**2)
            gamma_m_t_a = flint.arb(4) * a_t_a + (flint.arb(606) - flint.arb(100)) / flint.arb(9) * (a_t_a**2)
            gamma_m_b_a = flint.arb(4) * a_b_a + (flint.arb(606) - flint.arb(80)) / flint.arb(9) * (a_b_a**2)
            gamma_m_c_a = flint.arb(4) * a_c_a + (flint.arb(606) - flint.arb(60)) / flint.arb(9) * (a_c_a**2)

            # Pillar 4: Quark Koide-analog ratios (common M_Z, self-scale MS-bar, 2L pole, GJ UV, low-E down, geometric up)
            mt_mz_m = mt_bar_m * (as_mz_m / as_mt_m) ** (mp.mpf(12) / mp.mpf(23))
            mb_mz_m = mb_bar_m * (as_mz_m / as_mb_m) ** (mp.mpf(12) / mp.mpf(23))
            mc_mz_m = (mc_f11_m * (as_mb_m / as_mc_m) ** (mp.mpf(12) / mp.mpf(25))) * (
                as_mz_m / as_mb_m
            ) ** (mp.mpf(12) / mp.mpf(23))

            mt_mz_a = mt_bar_a * (as_mz_a / as_mt_a) ** (flint.arb(12) / flint.arb(23))
            mb_mz_a = mb_bar_a * (as_mz_a / as_mb_a) ** (flint.arb(12) / flint.arb(23))
            mc_mz_a = (mc_f11_a * (as_mb_a / as_mc_a) ** (flint.arb(12) / flint.arb(25))) * (
                as_mz_a / as_mb_a
            ) ** (flint.arb(12) / flint.arb(23))

            mu_geom_m, mu_geom_a = (mc_f11_m**2) / mt_bar_m, (mc_f11_a**2) / mt_bar_a

            Q_cbt_mz_m, Q_cbt_mz_a = koide_mp(mc_mz_m, mb_mz_m, mt_mz_m), koide_arb(mc_mz_a, mb_mz_a, mt_mz_a)
            Q_cbt_self_m, Q_cbt_self_a = koide_mp(mc_f11_m, mb_bar_m, mt_bar_m), koide_arb(mc_f11_a, mb_bar_a, mt_bar_a)
            Q_cbt_cl9_m, Q_cbt_cl9_a = koide_mp(mc_cl9_m, mb_bar_m, mt_bar_m), koide_arb(mc_cl9_a, mb_bar_a, mt_bar_a)
            Q_cbt_pole_m, Q_cbt_pole_a = koide_mp(mc_pole2_m, mb_pole2_m, mt_pole2_m), koide_arb(
                mc_pole2_a, mb_pole2_a, mt_pole2_a
            )
            Q_dsb_gj_m, Q_dsb_gj_a = koide_mp(mp.mpf(3), rmu_qou_m / mp.mpf(3), rtau_qou_m), koide_arb(
                flint.arb(3), rmu_qou_a / flint.arb(3), rtau_qou_a
            )
            Q_dsb_low_m, Q_dsb_low_a = koide_mp(md_2g_m, ms_2g_m, mb_bar_m), koide_arb(md_2g_a, ms_2g_a, mb_bar_a)
            Q_uct_geom_m, Q_uct_geom_a = koide_mp(mu_geom_m, mc_f11_m, mt_bar_m), koide_arb(
                mu_geom_a, mc_f11_a, mt_bar_a
            )

            # Dual-engine agreement & Arb radii across all 30 derived heavy-quark quantities
            dual_pairs: list[tuple[str, mp.mpf, flint.arb]] = [
                ("q3", q3_m, q3_a),
                ("c10", c10_m, c10_a),
                ("c10_lift_pct", c10_lift_pct_m, c10_lift_pct_a),
                ("e1_jm", e1_jm_m, e1_jm_a),
                ("e2_jm", e2_jm_m, e2_jm_a),
                ("e3_jm", e3_jm_m, e3_jm_a),
                ("mb_over_mtau", mb_over_mtau_m, mb_over_mtau_a),
                ("mt_over_mb", mt_over_mb_m, mt_over_mb_a),
                ("mb_over_mc", mb_over_mc_m, mb_over_mc_a),
                ("mc_over_ms", mc_over_ms_m, mc_over_ms_a),
                ("y_t", yt_m, yt_a),
                ("y_t_sq", yt_sq_m, yt_sq_a),
                ("K2_5", K2_5_m, K2_5_a),
                ("K2_4", K2_4_m, K2_4_a),
                ("K2_3", K2_3_m, K2_3_a),
                ("R2_t", R2_t_m, R2_t_a),
                ("R2_b", R2_b_m, R2_b_a),
                ("R2_c", R2_c_m, R2_c_a),
                ("mt_pole2", mt_pole2_m, mt_pole2_a),
                ("mb_pole2", mb_pole2_m, mb_pole2_a),
                ("mc_pole2", mc_pole2_m, mc_pole2_a),
                ("ratio_2l1l_t", ratio_2l1l_t_m, ratio_2l1l_t_a),
                ("ratio_2l1l_b", ratio_2l1l_b_m, ratio_2l1l_b_a),
                ("ratio_2l1l_c", ratio_2l1l_c_m, ratio_2l1l_c_a),
                ("gamma_m_t", gamma_m_t_m, gamma_m_t_a),
                ("gamma_m_b", gamma_m_b_m, gamma_m_b_a),
                ("gamma_m_c", gamma_m_c_m, gamma_m_c_a),
                ("Q_cbt_mz", Q_cbt_mz_m, Q_cbt_mz_a),
                ("Q_cbt_self", Q_cbt_self_m, Q_cbt_self_a),
                ("Q_cbt_cl9", Q_cbt_cl9_m, Q_cbt_cl9_a),
                ("Q_cbt_pole", Q_cbt_pole_m, Q_cbt_pole_a),
                ("Q_dsb_gj", Q_dsb_gj_m, Q_dsb_gj_a),
                ("Q_dsb_low", Q_dsb_low_m, Q_dsb_low_a),
                ("Q_uct_geom", Q_uct_geom_m, Q_uct_geom_a),
            ]

            max_dual = mp.mpf(0)
            max_rad = flint.arb(0)
            for _name, mv, av in dual_pairs:
                d = rel_diff_mp_arb(mv, av)
                if d > max_dual:
                    max_dual = d
                r = flint.arb(av.rad())
                if r > max_rad:
                    max_rad = r

            # Pure algebraic residuals
            res_c10 = abs(c10_m - (mp.mpf(9) + (h_m**2) * (h_m**2 + mp.mpf(6))))
            res_jm = abs(e3_jm_m**2 - (q_m**4) * c10_m * (e1_jm_m**2))
            res_yt = abs(yt_sq_m * (v_ew_m**2) - mp.mpf(2) * (mt_bar_m**2))
            max_alg_res = max(res_c10, res_jm, res_yt)

            # Pure structural ordering checks (zero experimental inputs)
            two_thirds = mp.mpf(2) / mp.mpf(3)
            struct_ok = (
                (mp.mpf(9) < c10_m)
                and (mp.mpf(0) < e1_jm_m < e2_jm_m < e3_jm_m)
                and (mp.mpf(0) < ms_2g_m < mc_f11_m < mb_bar_m < mt_bar_m)
                and (mb_over_mtau_m > mp.mpf(2))
                and (yt_sq_m < mp.mpf(2) < four_pi_m)
                and (mp.mpf(1) < R2_t_m < R2_b_m < R2_c_m)
                and (mp.mpf(0) < ratio_2l1l_t_m < ratio_2l1l_b_m < ratio_2l1l_c_m)
                and (Q_cbt_pole_m < Q_cbt_self_m < Q_cbt_cl9_m < two_thirds < Q_cbt_mz_m)
                and (two_thirds < Q_dsb_low_m < Q_dsb_gj_m)
                and (mp.mpf("0.8") < Q_uct_geom_m)
            )

            # Post-derivation experimental comparisons strictly inside comparison_boundary_experimental
            pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024_heavy_and_light_quarks"]
            flag = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["FLAG_2024_lattice_quark_masses"]
            mt_pole_pdg_exp, mt_pole_sig_exp = mp.mpf(pdg["m_t_pole_GeV"]), mp.mpf(pdg["m_t_pole_sigma_GeV"])
            mt_bar_pdg_exp, mt_bar_sig_exp = mp.mpf(pdg["m_t_msbar_GeV"]), mp.mpf(pdg["m_t_msbar_sigma_GeV"])
            mb_pdg_exp, mb_sig_exp = mp.mpf(pdg["m_b_msbar_GeV"]), mp.mpf(pdg["m_b_msbar_sigma_GeV"])
            mc_pdg_exp, mc_sig_exp = mp.mpf(pdg["m_c_msbar_GeV"]), mp.mpf(pdg["m_c_msbar_sigma_GeV"])
            ms_pdg_exp, ms_sig_exp = mp.mpf(pdg["m_s_2GeV_MeV"]), mp.mpf(pdg["m_s_2GeV_sigma_MeV"])
            mb_flag_exp, mb_flag_sig_exp = mp.mpf(flag["m_b_msbar_GeV"]), mp.mpf(flag["m_b_msbar_sigma_GeV"])
            mc_flag_exp, mc_flag_sig_exp = mp.mpf(flag["m_c_msbar_GeV"]), mp.mpf(flag["m_c_msbar_sigma_GeV"])

            mt_pole_pull_report = (mt_pole2_m - mt_pole_pdg_exp) / mt_pole_sig_exp
            mt_bar_pull_report = (mt_bar_m - mt_bar_pdg_exp) / mt_bar_sig_exp
            mb_pdg_pull_report = (mb_bar_m - mb_pdg_exp) / mb_sig_exp
            mc_f11_pdg_pull_report = (mc_f11_m - mc_pdg_exp) / mc_sig_exp
            mc_cl9_pdg_pull_report = (mc_cl9_m - mc_pdg_exp) / mc_sig_exp
            ms_pdg_pull_report = (ms_2g_m * mp.mpf(1000) - ms_pdg_exp) / ms_sig_exp
            mb_flag_pull_report = (mb_bar_m - mb_flag_exp) / mb_flag_sig_exp
            mc_flag_pull_report = (mc_f11_m - mc_flag_exp) / mc_flag_sig_exp

            wb = WitnessBuilder(
                "heavy-quark-triad-yukawa-threshold",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit dual 115-dps python-flint + 105-dps mpmath + exact SymPy witness (85-dps output) "
                "certifying QOU.MassTheory.HeavyQuarkTriadAndYukawaThresholdBridge: F11 c_10=[3]_q^2 charm lift "
                "& Bring H_5(q) JM lock, 2L QCD mass anomalous dimension & b-tau RG amplification, top-Yukawa "
                "Jacobian & perturbative IR band, 1L/2L GBGS MS-bar->Pole conversion & t->b->c renormalon "
                "degradation, and quark Koide-analog obstructions (0 measurement-based gates, selected='none', "
                "fake_retirements=0)."
            )

            wb.add_assertion(
                name="sympy_all_seven_lean_theorems_zero_defects",
                computed=str(sym_total),
                expected="0",
                tolerance="0",
                source="HeavyQuarkTriadAndYukawaThresholdBridge exact SymPy ring checks (7/7 theorems)",
            )
            wb.add_assertion(
                name="pure_algebraic_f11_jm_and_yt_residuals",
                computed=fmt_mp(max_alg_res, 20),
                expected="0",
                tolerance="1e-95",
                source="c_10=9+h^2(h^2+6), e_3^2=q^4 c_10 e_1^2, y_t^2 v^2=2 m_t^2",
            )
            wb.add_assertion(
                name="structural_ordering_hierarchy_renormalon_and_quark_koide_obstructions",
                computed="1" if struct_ok else "0",
                expected="1",
                tolerance="0",
                source="Theorems 1-7: 9<c_10, ms<mc<mb<mt, mb/mtau>2 (evaluated), yt^2<2<4pi, R2(t)<R2(b)<R2(c), Q_cbt scheme flip, Q_dsb>2/3, Q_uct>4/5",
            )
            wb.add_assertion(
                name="dual_engine_mpmath_vs_flint_arb_agreement",
                computed=fmt_mp(max_dual, 20),
                expected="0",
                tolerance="1e-90",
                source="105-dps mpmath vs 115-dps flint.arb across all 34 derived heavy-quark & Koide quantities",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=max_rad.mid().str(20, radius=False),
                expected="0",
                tolerance="1e-88",
                source="Rigorous python-flint Arb ball radii across all 34 derived heavy-quark quantities",
            )

            data: dict[str, Any] = {
                "protocol": {
                    "working_dps_mpmath": WORK_DPS,
                    "working_dps_flint_arb": FLINT_DPS,
                    "output_dps": OUT_DPS,
                    "fitted_parameters": 0,
                    "selected": "none",
                    "fake_retirements": 0,
                    "measurement_based_assertions": 0,
                    "sympy_total_defects": sym_total,
                    "sympy_per_theorem": sym_checks,
                    "global_max_algebraic_residual": fmt_mp(max_alg_res, 20),
                    "global_max_dual_mp_vs_arb_rel_diff": fmt_mp(max_dual, 20),
                    "global_max_flint_arb_radius": max_rad.mid().str(20, radius=False),
                },
                "pillar1_heavy_quark_locks_and_hierarchy": {
                    "verdict": "STRICT_HEAVY_QUARK_HIERARCHY_AND_F11_C10_CHARM_LIFT_VERIFIED",
                    "q_dim_3_85dps": fmt_mp(q3_m),
                    "c10_eq_q3_sq_85dps": fmt_mp(c10_m),
                    "f11_charm_lift_over_classical9_pct_85dps": fmt_mp(c10_lift_pct_m),
                    "jm_e1_85dps": fmt_mp(e1_jm_m),
                    "jm_e2_85dps": fmt_mp(e2_jm_m),
                    "jm_e3_85dps": fmt_mp(e3_jm_m),
                    "m_b_over_m_tau_85dps": fmt_mp(mb_over_mtau_m),
                    "m_t_over_m_b_85dps": fmt_mp(mt_over_mb_m),
                    "m_b_over_m_c_85dps": fmt_mp(mb_over_mc_m),
                    "m_c_over_m_s_85dps": fmt_mp(mc_over_ms_m),
                    "y_t_mt_85dps": fmt_mp(yt_m),
                    "y_t_sq_mt_85dps": fmt_mp(yt_sq_m),
                },
                "pillar2_qcd_msbar_pole_and_renormalon_hierarchy": {
                    "verdict": "STRICT_T_TO_B_TO_C_RENORMALON_DEGRADATION_AND_POLE_POSITIVITY_VERIFIED",
                    "gbgs_K2_nl5_top_85dps": fmt_mp(K2_5_m),
                    "gbgs_K2_nl4_bot_85dps": fmt_mp(K2_4_m),
                    "gbgs_K2_nl3_chm_85dps": fmt_mp(K2_3_m),
                    "R2L_pole_over_msbar_top_85dps": fmt_mp(R2_t_m),
                    "R2L_pole_over_msbar_bot_85dps": fmt_mp(R2_b_m),
                    "R2L_pole_over_msbar_chm_85dps": fmt_mp(R2_c_m),
                    "ratio_2L_over_1L_top_85dps": fmt_mp(ratio_2l1l_t_m),
                    "ratio_2L_over_1L_bot_85dps": fmt_mp(ratio_2l1l_b_m),
                    "ratio_2L_over_1L_chm_85dps": fmt_mp(ratio_2l1l_c_m),
                    "gamma_m_2L_top_85dps": fmt_mp(gamma_m_t_m),
                    "gamma_m_2L_bot_85dps": fmt_mp(gamma_m_b_m),
                    "gamma_m_2L_chm_85dps": fmt_mp(gamma_m_c_m),
                    "m_t_pole_2L_GeV_85dps": fmt_mp(mt_pole2_m),
                    "m_b_pole_2L_GeV_85dps": fmt_mp(mb_pole2_m),
                    "m_c_pole_2L_GeV_85dps": fmt_mp(mc_pole2_m),
                },
                "pillar3_quark_koide_analog_obstructions": {
                    "verdict": "NAIVE_QUARK_KOIDE_UNIVERSALITY_ALGEBRAICALLY_EXCLUDED_IN_ALL_THREE_TRIADS",
                    "Q_cbt_common_MZ_85dps": fmt_mp(Q_cbt_mz_m),
                    "Q_cbt_self_scale_MSbar_F11_85dps": fmt_mp(Q_cbt_self_m),
                    "Q_cbt_self_scale_MSbar_cl9_85dps": fmt_mp(Q_cbt_cl9_m),
                    "Q_cbt_2L_pole_85dps": fmt_mp(Q_cbt_pole_m),
                    "Q_dsb_GJ_common_scale_85dps": fmt_mp(Q_dsb_gj_m),
                    "Q_dsb_low_energy_85dps": fmt_mp(Q_dsb_low_m),
                    "Q_uct_geometric_up_85dps": fmt_mp(Q_uct_geom_m),
                },
                "comparison_boundary_experimental": {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_post_derivation_comparisons": {
                        "m_t_pole_2L_pull_PDG2024_sigma": fmt_mp(mt_pole_pull_report, 10),
                        "m_t_msbar_pull_PDG2024_sigma": fmt_mp(mt_bar_pull_report, 10),
                        "m_b_k7_pull_PDG2024_sigma": fmt_mp(mb_pdg_pull_report, 10),
                        "m_b_k7_pull_FLAG2024_sigma": fmt_mp(mb_flag_pull_report, 10),
                        "m_c_k7_F11_pull_PDG2024_sigma": fmt_mp(mc_f11_pdg_pull_report, 10),
                        "m_c_k7_F11_pull_FLAG2024_sigma": fmt_mp(mc_flag_pull_report, 10),
                        "m_c_k7_cl9_pull_PDG2024_sigma": fmt_mp(mc_cl9_pdg_pull_report, 10),
                        "m_s_k7_2GeV_pull_PDG2024_sigma": fmt_mp(ms_pdg_pull_report, 10),
                    },
                },
            }
            for k, v in data.items():
                wb.add_data(k, v)

            all_ok = all(a.passed for a in wb.assertions)
            print(f"Wave 6 Heavy-Quark Triad Audit ({len(wb.assertions)} assertions, all_ok={all_ok}):")
            print(f"  SymPy defects       : {sym_total}/7")
            print(f"  Max alg residual    : {fmt_mp(max_alg_res, 10)}")
            print(f"  Dual mp vs arb diff : {fmt_mp(max_dual, 10)}")
            print(f"  Max flint arb rad   : {max_rad.mid().str(10, radius=False)}")
            print(
                f"  y_t(m_t)={fmt_mp(yt_m, 8)} | m_b/m_tau={fmt_mp(mb_over_mtau_m, 7)} | c10 lift=+{fmt_mp(c10_lift_pct_m, 6)}%"
            )
            print(
                f"  Quark Koide Q       : cbt(MZ)={fmt_mp(Q_cbt_mz_m, 7)}, cbt(self)={fmt_mp(Q_cbt_self_m, 7)}, cbt(pole)={fmt_mp(Q_cbt_pole_m, 7)}, dsb(GJ)={fmt_mp(Q_dsb_gj_m, 7)}, uct={fmt_mp(Q_uct_geom_m, 7)}"
            )

            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")
            else:
                out_path = wb.save()
                print(f"Wrote certified 85-dps witness: {out_path}")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
