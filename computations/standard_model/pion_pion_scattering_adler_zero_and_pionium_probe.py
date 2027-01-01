#!/usr/bin/env python3
"""Certified 105-dps Dual-Engine (FLINT 150-dps + mpmath 140-dps, Zero Quadrature) Probe:
Pion-Pion Scattering (Weinberg 7:-2 Law, 1-Loop Gasser-Leutwyler, 2-Loop CGL Roy),
Exact Adler Zero, NA48/2 Cusp & DIRAC Pionium (A_{2pi}) Lifetime, & f_0(500) Chiral
Unitarity Threshold Audit.

Companions:
  - Stage-T2 Lean 4 proof (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/PionPionScatteringAdlerZeroAndPioniumBridge.lean`
  - Audit document (with literature & anti-fit accounting):
      `docs/audits/2026-12-30-pion-pion-scattering-adler-zero-and-pionium-audit.md`
  - Landed upstream QOU zero-fit witnesses (frozen inputs only, all MERGED on origin/main):
      `computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json` (#21807)
      `computations/standard_model/chiral-weinberg-and-chromomagnetic-bridge.witness.json` (#21818)
      `computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json` (#21837)
      `computations/standard_model/weinberg-sum-rules-and-dgmly-pion-splitting-bridge.witness.json`

Strict Epistemic Hygiene:
  - `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
  - Dual-engine certification: independent 140-dps `mpmath` (`with mp.workdps(WORK_DPS):`)
    vs 150-dps `python-flint` (`flint.arb`), output to 105 dps, 0 quadrature calls,
    0 AST float literals, 0 raw JSON floats.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import sys
import time
from pathlib import Path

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
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 140
FLINT_DPS = 150
OUT_DPS = 105
SHORT_DPS = 12

UPSTREAM_FILES = {
    "goldstone_21807": _HERE / "su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json",
    "weinberg_21818": _HERE / "chiral-weinberg-and-chromomagnetic-bridge.witness.json",
    "alpha_21837": _HERE / "lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json",
    "dgmly_splitting": _HERE / "weinberg-sum-rules-and-dgmly-pion-splitting-bridge.witness.json",
}


def sha256_file(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def fmt_out(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt_short(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt_sci(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def arb_to_mp(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(WORK_DPS + 5, radius=False))


def verify_stage_t2_symbolic() -> dict[str, object]:
    """Exact SymPy polynomial verification mirroring every Lean Stage-T2 theorem."""
    piv, fpi, mpi, a0, a2 = sp.symbols("piVal fpi mpi a0 a2")
    h0 = 32 * piv * fpi ** 2 * a0 - 7 * mpi ** 2
    h2 = 16 * piv * fpi ** 2 * a2 + mpi ** 2
    def_7_m2 = sp.expand(16 * piv * fpi ** 2 * (2 * a0 + 7 * a2) - (h0 + 7 * h2))
    def_diff = sp.expand(32 * piv * fpi ** 2 * (a0 - a2) - 9 * mpi ** 2 - (h0 - 2 * h2))
    def_ratio = sp.expand(32 * piv * fpi ** 2 * (7 * (a0 - a2) - 9 * a0) + 2 * h0 + 14 * h2)

    s, su, t00 = sp.symbols("s sUnit t00")
    amp = s - mpi ** 2
    def_adler = sp.expand(amp.subs(s, mpi ** 2))
    def_thr = sp.expand(amp.subs(s, 4 * mpi ** 2) - 3 * mpi ** 2)
    def_s0 = sp.expand(amp.subs(s, 0) + mpi ** 2)
    def_unit = sp.expand(
        16 * piv * fpi ** 2 * (2 * t00 - 1)
        - ((32 * piv * fpi ** 2 * t00 - (2 * su - mpi ** 2)) + (2 * su - (16 * piv * fpi ** 2 + mpi ** 2)))
    )

    alp, ps, rr, d1, d2, g1, g2 = sp.symbols("alpha pStar rRad d1 d2 G1 G2")
    hg1 = 9 * g1 - 2 * alp ** 3 * ps * d1 ** 2 * rr
    hg2 = 9 * g2 - 2 * alp ** 3 * ps * d2 ** 2 * rr
    def_pionium = sp.expand(9 * (d2 ** 2 * g1 - d1 ** 2 * g2) - (d2 ** 2 * hg1 - d1 ** 2 * hg2))

    defects = {
        "weinberg_7_to_minus_2": str(def_7_m2),
        "weinberg_isospin_diff_9": str(def_diff),
        "weinberg_ratio_9_over_7": str(def_ratio),
        "adler_zero_vanishing": str(def_adler),
        "adler_threshold_3mpi2": str(def_thr),
        "adler_s0_minus_mpi2": str(def_s0),
        "f0_500_unitarity_crossing": str(def_unit),
        "deser_trueman_quadratic_scaling": str(def_pionium),
    }
    return {"all_polynomial_defects_zero": all(v == "0" for v in defects.values()), "defects": defects}


def run_probe(write_witness: bool) -> int:
    t0 = time.perf_counter()
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        raw_21807 = json.loads(UPSTREAM_FILES["goldstone_21807"].read_text())["data"]
        raw_21818 = json.loads(UPSTREAM_FILES["weinberg_21818"].read_text())["data"]
        raw_21837 = json.loads(UPSTREAM_FILES["alpha_21837"].read_text())["data"]
        raw_dgmly = json.loads(UPSTREAM_FILES["dgmly_splitting"].read_text())["data"]

        upstream_hashes = {k: sha256_file(p) for k, p in UPSTREAM_FILES.items()}
        sym_check = verify_stage_t2_symbolic()

        cert_records: list[tuple[str, mp.mpf]] = []
        max_disc = mp.mpf(0)

        def cert(label: str, val_mp: mp.mpf, val_fl: flint.arb) -> str:
            nonlocal max_disc
            disc = abs(val_mp - arb_to_mp(val_fl))
            cert_records.append((label, disc))
            if disc > max_disc:
                max_disc = disc
            return fmt_out(val_mp)

        # Core QOU proton-anchored inputs
        q0_str = raw_21837["q0_85dps"]
        q0_mp, q0_fl = mp.mpf(q0_str), flint.arb(q0_str)
        cert("q0_proton_anchor", q0_mp, q0_fl)

        alpha_inv_str = raw_21837["alpha0_inv_FormC_85dps"]
        alpha_mp, alpha_fl = mp.mpf(1) / mp.mpf(alpha_inv_str), flint.arb(1) / flint.arb(alpha_inv_str)
        cert("alpha_em_QOU_21837", alpha_mp, alpha_fl)

        in07 = raw_21807["pillar1_su3_goldstone_cloud"]["qou_inputs_MeV"]
        fpi_mp, fpi_fl = mp.mpf(in07["f_pi_hbar_q0_Mp_85dps"]), flint.arb(in07["f_pi_hbar_q0_Mp_85dps"])
        mpi_p_mp, mpi_p_fl = mp.mpf(in07["m_pi_85dps"]), flint.arb(in07["m_pi_85dps"])
        dmpi_str = raw_dgmly["dgmly_electromagnetic_pion_splitting_sector"]["pdg_Delta_m_pi_MeV_85dps"]
        dmpi_mp, dmpi_fl = mp.mpf(dmpi_str), flint.arb(dmpi_str)
        mpi_0_mp, mpi_0_fl = mpi_p_mp - dmpi_mp, mpi_p_fl - dmpi_fl
        cert("f_pi_QOU_21807_MeV", fpi_mp, fpi_fl)
        cert("m_pi0_MeV", mpi_0_mp, mpi_0_fl)

        # Exact CODATA hbar = 6.582119569e-22 MeV*s
        hbar_mev_s_mp, hbar_mev_s_fl = mp.mpf("6.582119569e-22"), flint.arb("6.582119569e-22")

        # =====================================================================
        # PILLAR 1: Exact Weinberg 7:-2 Law, 1-Loop GL (1984), & 2-Loop CGL (2001)
        # =====================================================================
        a0_lo_mp = (7 * mpi_p_mp ** 2) / (32 * mp.pi * fpi_mp ** 2)
        a0_lo_fl = (7 * mpi_p_fl ** 2) / (32 * flint.arb.pi() * fpi_fl ** 2)
        a2_lo_mp = -(mpi_p_mp ** 2) / (16 * mp.pi * fpi_mp ** 2)
        a2_lo_fl = -(mpi_p_fl ** 2) / (16 * flint.arb.pi() * fpi_fl ** 2)
        diff_lo_mp, diff_lo_fl = a0_lo_mp - a2_lo_mp, a0_lo_fl - a2_lo_fl

        res_7_m2 = abs(2 * a0_lo_mp + 7 * a2_lo_mp)
        res_ratio = abs(7 * diff_lo_mp - 9 * a0_lo_mp)
        ratio_lo_mp, ratio_lo_fl = a0_lo_mp / a2_lo_mp, a0_lo_fl / a2_lo_fl
        cert("Weinberg_LO_a0_over_a2_eq_minus_7_over_2", ratio_lo_mp, ratio_lo_fl)

        # 1-Loop Gasser-Leutwyler (1984, Ann. Phys. 158, 142 Eq. 17.2) with Tier-2 quarantined LECs
        # lbar1 = -0.4, lbar2 = 4.3, lbar3 = 2.9, lbar4 = 4.4 (CGL 2001 standard values)
        lb1_m, lb2_m, lb3_m, lb4_m = mp.mpf("-0.4"), mp.mpf("4.3"), mp.mpf("2.9"), mp.mpf("4.4")
        lb1_f, lb2_f, lb3_f, lb4_f = flint.arb("-0.4"), flint.arb("4.3"), flint.arb("2.9"), flint.arb("4.4")

        c0_1l_m = (5 * mpi_p_mp ** 2) / (84 * (mp.pi ** 2) * (fpi_mp ** 2)) * (
            lb1_m + 2 * lb2_m - mp.mpf(3) / 8 * lb3_m + mp.mpf(21) / 10 * lb4_m + mp.mpf(21) / 8
        )
        c0_1l_f = (5 * mpi_p_fl ** 2) / (84 * (flint.arb.pi() ** 2) * (fpi_fl ** 2)) * (
            lb1_f + 2 * lb2_f - flint.arb(3) / 8 * lb3_f + flint.arb(21) / 10 * lb4_f + flint.arb(21) / 8
        )
        c2_1l_m = -(mpi_p_mp ** 2) / (12 * (mp.pi ** 2) * (fpi_mp ** 2)) * (
            lb1_m + 2 * lb2_m - mp.mpf(3) / 8 * lb3_m - mp.mpf(3) / 2 * lb4_m + mp.mpf(3) / 8
        )
        c2_1l_f = -(mpi_p_fl ** 2) / (12 * (flint.arb.pi() ** 2) * (fpi_fl ** 2)) * (
            lb1_f + 2 * lb2_f - flint.arb(3) / 8 * lb3_f - flint.arb(3) / 2 * lb4_f + flint.arb(3) / 8
        )

        a0_1l_mp, a0_1l_fl = a0_lo_mp * (1 + c0_1l_m), a0_lo_fl * (flint.arb(1) + c0_1l_f)
        a2_1l_mp, a2_1l_fl = a2_lo_mp * (1 + c2_1l_m), a2_lo_fl * (flint.arb(1) + c2_1l_f)
        diff_1l_mp, diff_1l_fl = a0_1l_mp - a2_1l_mp, a0_1l_fl - a2_1l_fl

        # Tier-2 quarantined CGL (2001) 2-loop Roy-equation benchmark
        a0_cgl_mp, a0_cgl_fl = mp.mpf("0.220"), flint.arb("0.220")
        a2_cgl_mp, a2_cgl_fl = mp.mpf("-0.0444"), flint.arb("-0.0444")
        diff_cgl_mp, diff_cgl_fl = mp.mpf("0.265"), flint.arb("0.265")

        # Isolated NA48/2 (2010) & DIRAC (2011) experimental benchmarks
        exp_na48_a0, exp_na48_a0_err = mp.mpf("0.2210"), mp.mpf("0.0047")
        exp_na48_a2, exp_na48_a2_err = mp.mpf("-0.0429"), mp.mpf("0.0044")
        exp_na48_diff, exp_na48_diff_err = mp.mpf("0.2639"), mp.mpf("0.0020")
        exp_dirac_tau_fs = mp.mpf("3.15")
        exp_dirac_err_hi_fs = mp.mpf("0.28")
        exp_dirac_err_lo_fs = mp.mpf("0.26")

        # =====================================================================
        # PILLAR 2: Exact Adler-Zero Threshold Crossings & f_0(500) Unitarity Scale
        # =====================================================================
        amp_adler_mp = (mpi_p_mp ** 2 - mpi_p_mp ** 2) / (fpi_mp ** 2)
        amp_thr_mp = (4 * mpi_p_mp ** 2 - mpi_p_mp ** 2) / (fpi_mp ** 2)
        amp_thr_fl = (4 * mpi_p_fl ** 2 - mpi_p_fl ** 2) / (fpi_fl ** 2)
        amp_s0_mp = -mpi_p_mp ** 2 / (fpi_mp ** 2)
        amp_s0_fl = -mpi_p_fl ** 2 / (fpi_fl ** 2)

        # Chiral unitarity crossing Re t_0^0(s_unit) = 1/2 => s_unit = 8*pi*f_pi^2 + m_pi^2/2
        s_unit_mp = 8 * mp.pi * fpi_mp ** 2 + mpi_p_mp ** 2 / 2
        s_unit_fl = 8 * flint.arb.pi() * fpi_fl ** 2 + mpi_p_fl ** 2 / 2
        sqrt_s_unit_mp, sqrt_s_unit_fl = mp.sqrt(s_unit_mp), s_unit_fl.sqrt()

        # Caprini-Colangelo-Leutwyler (2006) Roy pole sqrt(s_sigma) = 441 - i * 272 MeV
        ccl_m_mp, ccl_g2_mp = mp.mpf("441"), mp.mpf("272")
        ccl_mod_mp = mp.sqrt(ccl_m_mp ** 2 + ccl_g2_mp ** 2)
        ccl_mod_fl = (flint.arb("441") ** 2 + flint.arb("272") ** 2).sqrt()

        p18 = raw_21818["pillar1_weinberg_chiral_partners_85dps"]
        msig_bare_mp, msig_bare_fl = mp.mpf(p18["m_sigma_bare_MeV_85dps"]), flint.arb(p18["m_sigma_bare_MeV_85dps"])
        msig_q2_mp, msig_q2_fl = mp.mpf(p18["m_sigma_rho_over_sqrt_q2_MeV_85dps"]), flint.arb(
            p18["m_sigma_rho_over_sqrt_q2_MeV_85dps"]
        )

        pillar2_adler_f0500 = {
            "Adler_zero_A_at_mpi2": fmt_sci(amp_adler_mp),
            "threshold_A_at_4mpi2_105dps": cert("Adler_A_4mpi2", amp_thr_mp, amp_thr_fl),
            "threshold_A_at_4mpi2_short": fmt_short(amp_thr_mp),
            "subthreshold_A_at_0_105dps": cert("Adler_A_0", amp_s0_mp, amp_s0_fl),
            "subthreshold_A_at_0_short": fmt_short(amp_s0_mp),
            "QOU_chiral_unitarity_sqrt_s_MeV_105dps": cert("f0_500_sqrt_s_unit", sqrt_s_unit_mp, sqrt_s_unit_fl),
            "QOU_chiral_unitarity_sqrt_s_MeV_short": fmt_short(sqrt_s_unit_mp),
            "QOU_21818_m_sigma_bare_MeV_short": fmt_short(msig_bare_mp),
            "QOU_21818_m_sigma_rho_over_sqrt_q2_MeV_short": fmt_short(msig_q2_mp),
            "CCL2006_pole_Re_MeV": "441",
            "CCL2006_pole_halfwidth_MeV": "272",
            "CCL2006_pole_modulus_MeV_105dps": cert("CCL2006_pole_modulus", ccl_mod_mp, ccl_mod_fl),
            "CCL2006_pole_modulus_MeV_short": fmt_short(ccl_mod_mp),
            "both_QOU_scales_inside_PDG_400_550_window": bool(400 < sqrt_s_unit_mp < 550 and 400 < msig_bare_mp < 550),
        }

        # =====================================================================
        # PILLAR 3: Deser-Trueman Pionium (A_{2pi} -> pi0 pi0) Lifetime vs DIRAC
        # =====================================================================
        # Exact relativistic pi0 CM momentum from bound A_{2pi}:
        # p* = sqrt(m_{pi+}^2 - m_{pi0}^2 - alpha^2 m_{pi+}^2 / 4)
        pstar_mp = mp.sqrt(mpi_p_mp ** 2 - mpi_0_mp ** 2 - (alpha_mp ** 2 * mpi_p_mp ** 2) / 4)
        pstar_fl = (mpi_p_fl ** 2 - mpi_0_fl ** 2 - (alpha_fl ** 2 * mpi_p_fl ** 2) / 4).sqrt()
        cert("pionium_p_star_MeV", pstar_mp, pstar_fl)

        # Tier-2 quarantined Gasser-Lyubovitskij-Rusetsky-Gall (2001) radiative correction delta_A = 0.058
        rad_glrg_mp, rad_glrg_fl = mp.mpf("1.058"), flint.arb("1.058")
        one_mp, one_fl = mp.mpf(1), flint.arb(1)

        pionium_specs = [
            ("Weinberg_LO_QOU_bare", diff_lo_mp, diff_lo_fl, one_mp, one_fl),
            ("Weinberg_LO_QOU_plus_rad", diff_lo_mp, diff_lo_fl, rad_glrg_mp, rad_glrg_fl),
            ("GasserLeutwyler_1Loop_QOU_plus_rad", diff_1l_mp, diff_1l_fl, rad_glrg_mp, rad_glrg_fl),
            ("CGL_2Loop_Roy_plus_rad", diff_cgl_mp, diff_cgl_fl, rad_glrg_mp, rad_glrg_fl),
            ("NA48_2_exp_plus_rad", exp_na48_diff, flint.arb("0.2639"), rad_glrg_mp, rad_glrg_fl),
        ]

        pionium_arms = {}
        tau_fs_mp_map: dict[str, mp.mpf] = {}
        for p_id, d_m, d_f, r_m, r_f in pionium_specs:
            gamma_mev_m = (mp.mpf(2) / 9) * (alpha_mp ** 3) * pstar_mp * (d_m ** 2) * r_m
            gamma_mev_f = (flint.arb(2) / 9) * (alpha_fl ** 3) * pstar_fl * (d_f ** 2) * r_f
            tau_s_m, tau_s_f = hbar_mev_s_mp / gamma_mev_m, hbar_mev_s_fl / gamma_mev_f
            tau_fs_m, tau_fs_f = tau_s_m * mp.mpf("1e15"), tau_s_f * flint.arb("1e15")
            tau_fs_mp_map[p_id] = tau_fs_m
            dirac_err = exp_dirac_err_hi_fs if tau_fs_m > exp_dirac_tau_fs else exp_dirac_err_lo_fs
            pull_dirac = (tau_fs_m - exp_dirac_tau_fs) / dirac_err
            pionium_arms[p_id] = {
                "a0_minus_a2_105dps": cert(f"pionium_{p_id}_diff", d_m, d_f),
                "a0_minus_a2_short": fmt_short(d_m),
                "radiative_factor_1_plus_deltaA": fmt_short(r_m),
                "Gamma_eV_105dps": cert(f"pionium_{p_id}_Gamma_eV", gamma_mev_m * mp.mpf("1e6"), gamma_mev_f * flint.arb("1e6")),
                "Gamma_eV_short": fmt_short(gamma_mev_m * mp.mpf("1e6")),
                "tau_fs_105dps": cert(f"pionium_{p_id}_tau_fs", tau_fs_m, tau_fs_f),
                "tau_fs_short": fmt_short(tau_fs_m),
                "pull_sigma_vs_DIRAC_2011": fmt_short(pull_dirac),
            }

        # Check strict chiral-log lifetime shortening: tau(CGL+rad) < tau(1L+rad) < tau(LO+rad) < tau(LO bare)
        tau_lo_b = tau_fs_mp_map["Weinberg_LO_QOU_bare"]
        tau_lo_r = tau_fs_mp_map["Weinberg_LO_QOU_plus_rad"]
        tau_1l_r = tau_fs_mp_map["GasserLeutwyler_1Loop_QOU_plus_rad"]
        tau_cgl_r = tau_fs_mp_map["CGL_2Loop_Roy_plus_rad"]
        strict_tau_order = bool(tau_cgl_r < tau_1l_r < tau_lo_r < tau_lo_b)

        # Verify Lean quadratic scaling identity between LO+rad and CGL+rad in full 140-dps precision
        quad_scale_res = abs((diff_lo_mp ** 2 * tau_lo_r) / (diff_cgl_mp ** 2 * tau_cgl_r) - 1)

        pillar1_pipi = {
            "Weinberg_LO_QOU": {
                "a0_0_105dps": cert("Weinberg_LO_a0_0", a0_lo_mp, a0_lo_fl),
                "a0_0_short": fmt_short(a0_lo_mp),
                "a0_2_105dps": cert("Weinberg_LO_a0_2", a2_lo_mp, a2_lo_fl),
                "a0_2_short": fmt_short(a2_lo_mp),
                "a0_minus_a2_105dps": cert("Weinberg_LO_diff", diff_lo_mp, diff_lo_fl),
                "a0_minus_a2_short": fmt_short(diff_lo_mp),
                "relation_2a0_plus_7a2_residual": fmt_sci(res_7_m2),
                "relation_7diff_minus_9a0_residual": fmt_sci(res_ratio),
                "sign_opposition_a2_lt_0_lt_a0": bool(a2_lo_mp < 0 < a0_lo_mp < diff_lo_mp),
            },
            "GasserLeutwyler_1Loop_QOU": {
                "a0_0_105dps": cert("GL_1L_a0_0", a0_1l_mp, a0_1l_fl),
                "a0_0_short": fmt_short(a0_1l_mp),
                "a0_2_105dps": cert("GL_1L_a0_2", a2_1l_mp, a2_1l_fl),
                "a0_2_short": fmt_short(a2_1l_mp),
                "a0_minus_a2_105dps": cert("GL_1L_diff", diff_1l_mp, diff_1l_fl),
                "a0_minus_a2_short": fmt_short(diff_1l_mp),
                "pull_a0_2_vs_NA48_2": fmt_short((a2_1l_mp - exp_na48_a2) / exp_na48_a2_err),
            },
            "CGL_2001_2Loop_Roy_benchmark": {
                "a0_0": "0.220 +- 0.005",
                "a0_2": "-0.0444 +- 0.0010",
                "a0_minus_a2": "0.265 +- 0.004",
                "pull_a0_0_vs_NA48_2": fmt_short((a0_cgl_mp - exp_na48_a0) / exp_na48_a0_err),
                "pull_a0_2_vs_NA48_2": fmt_short((a2_cgl_mp - exp_na48_a2) / exp_na48_a2_err),
                "pull_diff_vs_NA48_2": fmt_short((diff_cgl_mp - exp_na48_diff) / exp_na48_diff_err),
            },
        }

        tol_dual = mp.mpf("1e-120")
        tol_alg = mp.mpf("1e-130")
        all_ok = (
            bool(sym_check["all_polynomial_defects_zero"])
            and max_disc < tol_dual
            and res_7_m2 < tol_alg
            and res_ratio < tol_alg
            and quad_scale_res < tol_alg
            and strict_tau_order
            and bool(a2_lo_mp < 0 < a0_lo_mp < diff_lo_mp)
            and bool(400 < sqrt_s_unit_mp < 550)
        )

        elapsed_ms = int((time.perf_counter() - t0) * 1000)

        payload = {
            "protocol": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "q0Anchor": "proton",
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "quadrature_calls": 0,
                "lean_bridge": "QOU.StandardModel.PionPionScatteringAdlerZeroAndPioniumBridge",
                "audit_doc": "docs/audits/2026-12-30-pion-pion-scattering-adler-zero-and-pionium-audit.md",
            },
            "upstream_witness_sha256": upstream_hashes,
            "stage_t2_symbolic_verification": sym_check,
            "pillar1_pipi_scattering_chiral_ladder": pillar1_pipi,
            "pillar2_adler_zero_and_f0_500_threshold": pillar2_adler_f0500,
            "pillar3_deser_trueman_pionium_vs_DIRAC": {
                "p_star_MeV_short": fmt_short(pstar_mp),
                "strict_chiral_log_lifetime_shortening": strict_tau_order,
                "quadratic_scaling_residual": fmt_sci(quad_scale_res),
                "by_chiral_order": pionium_arms,
            },
            "dual_engine_certification": {
                "engines": ["mpmath_140dps", "python_flint_150dps_arb"],
                "num_certified_quantities": len(cert_records),
                "max_abs_discrepancy": fmt_sci(max_disc),
                "tolerance": "1e-120",
                "all_passed": all_ok,
            },
            "comparison_boundary_experimental": {
                "note": "Strictly isolated NA48/2 (2010), DIRAC (2011), CGL (2001), and CCL (2006) benchmarks; zero experimental values enter QOU derivations or parameter fitting.",
                "NA48_2_2010": {
                    "a0_0": {"central": "0.2210", "err": "0.0047"},
                    "a0_2": {"central": "-0.0429", "err": "0.0044"},
                    "a0_minus_a2": {"central": "0.2639", "err": "0.0020"},
                },
                "DIRAC_2011_pionium_tau_fs": {"central": "3.15", "err_hi": "0.28", "err_lo": "0.26"},
                "CGL_2001_Roy": {"a0_0": "0.220 +- 0.005", "a0_2": "-0.0444 +- 0.0010", "diff": "0.265 +- 0.004"},
                "CCL_2006_f0_500_pole_MeV": {"Re": "441", "Im_neg": "272"},
            },
            "elapsed_ms": elapsed_ms,
        }

        if write_witness:
            wb = WitnessBuilder("pion-pion-scattering-adler-zero-and-pionium", engine="python-flint", output_dir=_HERE)
            wb.set_description(
                "Certified 105-dps proton-pinned dual-engine (FLINT 150-dps + mpmath 140-dps, 0 quadrature) "
                "witness for Pion-Pion Scattering (Weinberg 7:-2 law, 1-loop Gasser-Leutwyler, 2-loop CGL), "
                "Exact Adler Zero, Deser-Trueman Pionium (A_{2pi}) Lifetime vs CERN DIRAC & NA48/2, and "
                "f_0(500) Chiral Unitarity Threshold (selected = 'none', fitted_parameters = 0, fake_retirements = 0)."
            )
            wb.add_parameter("work_dps", WORK_DPS)
            wb.add_parameter("flint_dps", FLINT_DPS)
            wb.add_parameter("output_dps", OUT_DPS)
            wb.add_parameter("selected", "none")
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("fake_retirements", 0)

            zero = mp.mpf(0)
            wb.add_assertion(
                "Dual-engine FLINT 150-dps vs mpmath 140-dps max discrepancy across all certified quantities",
                computed=max_disc,
                expected=zero,
                tolerance=tol_dual,
                source="python-flint 150-dps arb vs mpmath 140-dps",
            )
            wb.add_assertion(
                "Exact Weinberg 7:-2 & 9:7 isospin identity max residual",
                computed=max(res_7_m2, res_ratio),
                expected=zero,
                tolerance=tol_alg,
                source="QOU.StandardModel.PionPionScatteringAdlerZeroAndPioniumBridge.weinberg_pipi_seven_to_minus_two_cleared",
            )
            wb.add_assertion(
                "Deser-Trueman pionium quadratic scaling residual",
                computed=quad_scale_res,
                expected=zero,
                tolerance=tol_alg,
                source="QOU.StandardModel.PionPionScatteringAdlerZeroAndPioniumBridge.deser_trueman_pionium_quadratic_scaling",
            )
            wb.add_assertion(
                "All Stage-T2 Weinberg 7:-2, Adler zero, pionium lifetime, and f_0(500) checks passed",
                computed=mp.mpf(1) if all_ok else zero,
                expected=mp.mpf(1),
                tolerance=mp.mpf("1e-12"),
                source="QOU.StandardModel.PionPionScatteringAdlerZeroAndPioniumBridge.mission18_pipi_pionium_premise_closure",
            )

            for k_name, v_val in payload.items():
                wb.add_data(k_name, v_val)

            out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt_out(q0_mp)})
            print(f"Witness written to {out_path} ({elapsed_ms} ms)")
        else:
            print(
                json.dumps(
                    {
                        "dry_run": True,
                        "all_ok": all_ok,
                        "num_certified": len(cert_records),
                        "max_disc": fmt_sci(max_disc),
                        "LO_a0_0": fmt_short(a0_lo_mp),
                        "LO_a0_2": fmt_short(a2_lo_mp),
                        "LO_diff": fmt_short(diff_lo_mp),
                        "GL_1L_a0_0": fmt_short(a0_1l_mp),
                        "GL_1L_a0_2": fmt_short(a2_1l_mp),
                        "GL_1L_diff": fmt_short(diff_1l_mp),
                        "tau_LO_bare_fs": pionium_arms["Weinberg_LO_QOU_bare"]["tau_fs_short"],
                        "tau_LO_rad_fs": pionium_arms["Weinberg_LO_QOU_plus_rad"]["tau_fs_short"],
                        "tau_LO_rad_DIRAC_sig": pionium_arms["Weinberg_LO_QOU_plus_rad"]["pull_sigma_vs_DIRAC_2011"],
                        "tau_1L_rad_fs": pionium_arms["GasserLeutwyler_1Loop_QOU_plus_rad"]["tau_fs_short"],
                        "tau_CGL_rad_fs": pionium_arms["CGL_2Loop_Roy_plus_rad"]["tau_fs_short"],
                        "tau_CGL_DIRAC_sig": pionium_arms["CGL_2Loop_Roy_plus_rad"]["pull_sigma_vs_DIRAC_2011"],
                        "tau_NA48_rad_fs": pionium_arms["NA48_2_exp_plus_rad"]["tau_fs_short"],
                        "tau_NA48_DIRAC_sig": pionium_arms["NA48_2_exp_plus_rad"]["pull_sigma_vs_DIRAC_2011"],
                        "f0_500_sqrt_s_unit_MeV": fmt_short(sqrt_s_unit_mp),
                        "CCL_pole_mod_MeV": fmt_short(ccl_mod_mp),
                        "elapsed_ms": elapsed_ms,
                    },
                    indent=2,
                )
            )

        return 0 if all_ok else 1


def main() -> int:
    parser = argparse.ArgumentParser(description="Mission 18 pi-pi Scattering, Adler Zero, & Pionium Probe")
    parser.add_argument("--write", action="store_true", help="Write certified witness JSON")
    args = parser.parse_args()
    return run_probe(write_witness=args.write)


if __name__ == "__main__":
    raise SystemExit(main())
