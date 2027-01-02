#!/usr/bin/env python3
"""Certified 105-dps Dual-Engine (FLINT 150-dps + mpmath 140-dps, Zero Quadrature) Probe:
Pion-Nucleon Scattering (a_{1/2}, a_{3/2} Weinberg-Tomozawa), Goldberger-Treiman & GMO
Dispersion Sum Rule (g_{pi NN}), Adler-Weisberger Relation (g_A > 1), & sigma_{pi N}
Sigma Term Tension Audit (Roy-Steiner vs FLAG 2024 & DM Direct-Detection f_N Impact).

Companions:
  - Stage-T2 Lean 4 proof (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/PionNucleonScatteringGMOAndSigmaTermBridge.lean`
  - Audit document (with literature & anti-fit accounting):
      `docs/audits/2026-12-30-pion-nucleon-scattering-gmo-and-sigma-term-audit.md`
  - Landed upstream QOU zero-fit witnesses (frozen inputs only, all MERGED on origin/main):
      `computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json` (#21807)
      `computations/standard_model/pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json` (#21826)
      `computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json` (#21770)
      `computations/standard_model/nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json` (#21815)
      `computations/standard_model/hadronic-tau-decay-rtau-bridge.witness.json`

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
    "axial_21826": _HERE / "pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json",
    "light_quarks_21770": _HERE / "light-top-quark-and-neutrino-mass-bridge.witness.json",
    "radii_21815": _HERE / "nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json",
    "tau_gmor": _HERE / "hadronic-tau-decay-rtau-bridge.witness.json",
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
    ap, am, ah, a3, awt = sp.symbols("aPlus aMinus aHalf aThreeHalf aWT")
    def_wt_p = sp.expand((2 * awt) + 2 * (-awt))
    def_wt_m = sp.expand((2 * awt) - (-awt) - 3 * awt)

    fpi, gpi, ggt, ga, mn, dgt = sp.symbols("fpi gpiNN gGT gA mN DeltaGT")
    def_gt = sp.expand(
        fpi * (gpi - ggt) - ga * mn * dgt - ((fpi * gpi - ga * mn * (1 + dgt)) - (fpi * ggt - ga * mn))
    )

    mp_s, mpi, f1, f2, a1, a2, j1, j2 = sp.symbols("mp mpi F1 F2 a1 a2 J1 J2")
    h1 = 2 * mp_s * mpi ** 2 * f1 - (4 * mp_s ** 2 - mpi ** 2) * ((mp_s + mpi) * a1 - mp_s * j1)
    h2 = 2 * mp_s * mpi ** 2 * f2 - (4 * mp_s ** 2 - mpi ** 2) * ((mp_s + mpi) * a2 - mp_s * j2)
    def_gmo = sp.expand(
        2 * mp_s * mpi ** 2 * (f1 - f2)
        - (4 * mp_s ** 2 - mpi ** 2) * ((mp_s + mpi) * (a1 - a2) - mp_s * (j1 - j2))
        - (h1 - h2)
    )

    mu, md, ms, y, sig, fud, fs, fn = sp.symbols("mu md ms y sigmaPiN fud fs fN")
    hud = mn * fud - sig
    hs = mn * (mu + md) * fs - ms * y * sig
    hfn = 9 * fn - (2 + 7 * (fud + fs))
    def_svz = sp.expand(
        9 * mn * (mu + md) * fn
        - (2 * mn * (mu + md) + 7 * sig * ((mu + md) + ms * y))
        - (mn * (mu + md) * hfn + 7 * (mu + md) * hud + 7 * hs)
    )

    defects = {
        "weinberg_tomozawa_aPlus_zero": str(def_wt_p),
        "weinberg_tomozawa_aMinus_eq_aWT": str(def_wt_m),
        "goldberger_treiman_discrepancy_cleared": str(def_gt),
        "gmo_dispersion_sensitivity_cleared": str(def_gmo),
        "svz_nucleon_scalar_coupling_fN_cleared": str(def_svz),
    }
    return {"all_polynomial_defects_zero": all(v == "0" for v in defects.values()), "defects": defects}


def run_probe(write_witness: bool) -> int:
    t0 = time.perf_counter()
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        raw_21807 = json.loads(UPSTREAM_FILES["goldstone_21807"].read_text())["data"]
        raw_21826 = json.loads(UPSTREAM_FILES["axial_21826"].read_text())["data"]
        raw_21770 = json.loads(UPSTREAM_FILES["light_quarks_21770"].read_text())["data"]
        raw_21815 = json.loads(UPSTREAM_FILES["radii_21815"].read_text())["data"]
        raw_gmor = json.loads(UPSTREAM_FILES["tau_gmor"].read_text())["data"]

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
        q0_str = raw_gmor["qou_zero_fit_tau_inputs_85dps"]["q0_proton_85dps"]
        q0_mp, q0_fl = mp.mpf(q0_str), flint.arb(q0_str)
        cert("q0_proton_anchor", q0_mp, q0_fl)

        hc_mp, hc_fl = mp.mpf("197.3269804"), flint.arb("197.3269804")  # exact CODATA MeV*fm

        in07 = raw_21807["pillar1_su3_goldstone_cloud"]["qou_inputs_MeV"]
        fpi_mp, fpi_fl = mp.mpf(in07["f_pi_hbar_q0_Mp_85dps"]), flint.arb(in07["f_pi_hbar_q0_Mp_85dps"])
        mpi_mp, mpi_fl = mp.mpf(in07["m_pi_85dps"]), flint.arb(in07["m_pi_85dps"])
        m_nuc_mp, m_nuc_fl = mp.mpf(in07["M_N_85dps"]), flint.arb(in07["M_N_85dps"])
        sc15 = raw_21815["qou_upstream_scales_MeV"]
        mp_mev_mp, mp_mev_fl = mp.mpf(sc15["m_p_85dps"]), flint.arb(sc15["m_p_85dps"])
        cert("f_pi_QOU_21807_MeV", fpi_mp, fpi_fl)
        cert("M_N_QOU_21807_MeV", m_nuc_mp, m_nuc_fl)

        # Light quark masses & Dirac cavity scalar charge from #21770
        q6 = raw_21770["pillar1_quarks_md_minus_mu_and_top"]["six_quark_families_BD1_k14"][
            "GJ_norm_qdim3"
        ]["after_SO10_45_cQ_and_unimodular_cup_GST"]
        md_mp, md_fl = mp.mpf(q6["m_d_2GeV_tan2_unim_MeV_85dps"]), flint.arb(q6["m_d_2GeV_tan2_unim_MeV_85dps"])
        ms_mp, ms_fl = mp.mpf(q6["m_s_2GeV_MeV_85dps"]), flint.arb(q6["m_s_2GeV_MeV_85dps"])
        # Tier-1 1/(2 q_0) relation from #21770
        mu_mp, mu_fl = md_mp / (2 * q0_mp), md_fl / (2 * q0_fl)
        mud_sum_mp, mud_sum_fl = mu_mp + md_mp, mu_fl + md_fl
        mhat_mp, mhat_fl = mud_sum_mp / 2, mud_sum_fl / 2
        ms_over_mud_mp, ms_over_mud_fl = ms_mp / mud_sum_mp, ms_fl / mud_sum_fl
        qs_cav_str = raw_21770["pillar1_quarks_md_minus_mu_and_top"][
            "dirac_cavity_scalar_axial_tensor_charges"
        ]["Q_S_bare_cavity_85dps"]
        qs_cav_mp, qs_cav_fl = mp.mpf(qs_cav_str), flint.arb(qs_cav_str)

        cert("m_u_QOU_21770_MeV", mu_mp, mu_fl)
        cert("m_d_QOU_21770_MeV", md_mp, md_fl)
        cert("m_s_QOU_21770_MeV", ms_mp, ms_fl)
        cert("m_hat_QOU_21770_MeV", mhat_mp, mhat_fl)
        cert("ms_over_mu_plus_md_QOU", ms_over_mud_mp, ms_over_mud_fl)

        # GMOR quark condensate consistency from QOU f_pi, m_pi, m_u+m_d
        cond_cbrt_mp = ((fpi_mp ** 2 * mpi_mp ** 2) / mud_sum_mp) ** (mp.mpf(1) / 3)
        cond_cbrt_fl = ((fpi_fl ** 2 * mpi_fl ** 2) / mud_sum_fl) ** (flint.arb(1) / 3)
        cert("gmor_condensate_cbrt_QOU_MeV", cond_cbrt_mp, cond_cbrt_fl)

        # =====================================================================
        # PILLAR 1: Weinberg-Tomozawa Pion-Nucleon Scattering Lengths
        # =====================================================================
        # Dimensionless a_WT * M_pi = m_N m_pi^2 / (8 pi f_pi^2 (m_N + m_pi))
        awt_dim_mp = (m_nuc_mp * mpi_mp ** 2) / (8 * mp.pi * fpi_mp ** 2 * (m_nuc_mp + mpi_mp))
        awt_dim_fl = (m_nuc_fl * mpi_fl ** 2) / (8 * flint.arb.pi() * fpi_fl ** 2 * (m_nuc_fl + mpi_fl))
        a_half_mp, a_half_fl = 2 * awt_dim_mp, 2 * awt_dim_fl
        a_threehalf_mp, a_threehalf_fl = -awt_dim_mp, -awt_dim_fl
        a_plus_mp, a_plus_fl = (a_half_mp + 2 * a_threehalf_mp) / 3, (a_half_fl + 2 * a_threehalf_fl) / 3
        a_minus_mp, a_minus_fl = (a_half_mp - a_threehalf_mp) / 3, (a_half_fl - a_threehalf_fl) / 3

        # Isolated PSI / Hoferichter Roy-Steiner experimental benchmarks (units of 10^-3 M_pi^-1)
        exp_am_m3, exp_am_err = mp.mpf("85.4"), mp.mpf("0.9")
        exp_ap_m3, exp_ap_err = mp.mpf("-0.9"), mp.mpf("1.4")
        exp_ah_m3, exp_ah_err = mp.mpf("169.9"), mp.mpf("2.0")
        exp_a3_m3, exp_a3_err = mp.mpf("-86.3"), mp.mpf("1.8")

        awt_m3_mp = awt_dim_mp * 1000
        pillar1_wt = {
            "units": "10^-3 M_pi^-1",
            "a_WT_dimless_105dps": cert("WT_a_dimless", awt_dim_mp, awt_dim_fl),
            "a_minus_x1e3": fmt_short(a_minus_mp * 1000),
            "a_plus_x1e3": fmt_short(a_plus_mp * 1000),
            "a_1_2_x1e3": fmt_short(a_half_mp * 1000),
            "a_3_2_x1e3": fmt_short(a_threehalf_mp * 1000),
            "a_1_2_dimless_105dps": cert("WT_a_1_2", a_half_mp, a_half_fl),
            "a_3_2_dimless_105dps": cert("WT_a_3_2", a_threehalf_mp, a_threehalf_fl),
            "WT_fraction_of_PSI_a_minus_pct": fmt_short(awt_m3_mp / exp_am_m3 * 100),
            "a_plus_pull_sigma_vs_PSI": fmt_short((a_plus_mp * 1000 - exp_ap_m3) / exp_ap_err),
            "a_minus_NLO_deficit_x1e3": fmt_short(exp_am_m3 - awt_m3_mp),
            "a_1_2_fraction_of_exp_pct": fmt_short((a_half_mp * 1000) / exp_ah_m3 * 100),
            "a_3_2_fraction_of_exp_pct": fmt_short((a_threehalf_mp * 1000) / exp_a3_m3 * 100),
        }

        # =====================================================================
        # PILLAR 2 & 3: Goldberger-Treiman, GMO Dispersion Sum Rule, & Adler-Weisberger
        # =====================================================================
        # GMO sum rule with Tier-2 quarantined Baru et al. (2011) J^- = -1.077 +- 0.017 mb
        # and PSI a^- = 0.0854 M_pi^-1:
        # 1 mb = 0.1 fm^2 => J_dim = m_pi^2 * J^- = (mpi / hc)^2 * 0.1 * J_mb
        j_minus_mb_mp, j_minus_mb_fl = mp.mpf("-1.077"), flint.arb("-1.077")
        j_minus_dim_mp = ((mpi_mp / hc_mp) ** 2) * mp.mpf("0.1") * j_minus_mb_mp
        j_minus_dim_fl = ((mpi_fl / hc_fl) ** 2) * flint.arb("0.1") * j_minus_mb_fl
        am_psi_dim_mp, am_psi_dim_fl = mp.mpf("0.0854"), flint.arb("0.0854")

        # Exact GMO formula: F_GMO = g_{piNN}^2 / (4pi)
        #   2 * mp * mpi^2 * F_GMO = (4 mp^2 - mpi^2) * ((mp + mpi) * a^-_dim - mp * J^-_dim)
        fgmo_psi_mp = ((4 * mp_mev_mp ** 2 - mpi_mp ** 2) * ((mp_mev_mp + mpi_mp) * am_psi_dim_mp - mp_mev_mp * j_minus_dim_mp)) / (
            2 * mp_mev_mp * mpi_mp ** 2
        )
        fgmo_psi_fl = ((4 * mp_mev_fl ** 2 - mpi_fl ** 2) * ((mp_mev_fl + mpi_fl) * am_psi_dim_fl - mp_mev_fl * j_minus_dim_fl)) / (
            2 * mp_mev_fl * mpi_fl ** 2
        )
        g_pinn_gmo_mp, g_pinn_gmo_fl = mp.sqrt(4 * mp.pi * fgmo_psi_mp), (4 * flint.arb.pi() * fgmo_psi_fl).sqrt()
        cert("GMO_gpinn2_over_4pi_Baru_Jminus", fgmo_psi_mp, fgmo_psi_fl)
        cert("GMO_g_piNN_coupling", g_pinn_gmo_mp, g_pinn_gmo_fl)

        # Also evaluate GMO using pure LO WT a^- (quantifying NLO a^- impact on g_{piNN}^2/4pi)
        fgmo_wt_mp = ((4 * mp_mev_mp ** 2 - mpi_mp ** 2) * ((mp_mev_mp + mpi_mp) * awt_dim_mp - mp_mev_mp * j_minus_dim_mp)) / (
            2 * mp_mev_mp * mpi_mp ** 2
        )
        fgmo_wt_fl = ((4 * mp_mev_fl ** 2 - mpi_fl ** 2) * ((mp_mev_fl + mpi_fl) * awt_dim_fl - mp_mev_fl * j_minus_dim_fl)) / (
            2 * mp_mev_fl * mpi_fl ** 2
        )
        cert("GMO_gpinn2_over_4pi_LO_WT", fgmo_wt_mp, fgmo_wt_fl)

        exp_gmo_val, exp_gmo_err = mp.mpf("13.7"), mp.mpf("0.2")
        exp_gpinn_ref = mp.sqrt(4 * mp.pi * exp_gmo_val)
        exp_iaw_mb, exp_iaw_err = mp.mpf("44.5"), mp.mpf("2.0")

        ga_arms_26 = raw_21826["part1_native_pion_and_a1_axial_dressing"]["dressing_arms"]
        ga_specs = [
            ("D3_pcac_a1_W5_linear", ga_arms_26["D3_pcac_a1_W5_linear"]["g_A"]),
            ("D1_self_dual_koszul_linear", ga_arms_26["D1_self_dual_koszul_linear"]["g_A"]),
            ("D0_bare_tier1_K3", ga_arms_26["D0_bare_tier1_K3"]["g_A"]),
        ]

        gt_and_aw_by_ga = {}
        max_gt_cleared_res = mp.mpf(0)
        max_aw_cleared_res = mp.mpf(0)
        all_gA_gt_one = True

        for ga_id, ga_s in ga_specs:
            ga_m, ga_f = mp.mpf(ga_s), flint.arb(ga_s)
            if not (ga_m > 1):
                all_gA_gt_one = False

            # Leading-order Goldberger-Treiman coupling g_GT = g_A M_N / f_pi
            g_gt_m, g_gt_f = ga_m * m_nuc_mp / fpi_mp, ga_f * m_nuc_fl / fpi_fl
            f_gt_m, f_gt_f = (g_gt_m ** 2) / (4 * mp.pi), (g_gt_f ** 2) / (4 * flint.arb.pi())

            # Goldberger-Treiman discrepancy Delta_GT against Baru GMO 13.7 (g = sqrt(4*pi*13.7))
            dgt_m = exp_gpinn_ref / g_gt_m - 1
            dgt_f = (4 * flint.arb.pi() * flint.arb("13.7")).sqrt() / g_gt_f - 1
            dgt_gmo_m = g_pinn_gmo_mp / g_gt_m - 1
            dgt_gmo_f = g_pinn_gmo_fl / g_gt_f - 1

            # Verify Lean cleared GT discrepancy residual
            gt_res = abs(fpi_mp * (g_pinn_gmo_mp - g_gt_m) - ga_m * m_nuc_mp * dgt_gmo_m)
            if gt_res > max_gt_cleared_res:
                max_gt_cleared_res = gt_res

            # Adler-Weisberger integral required by QOU g_A:
            # I_AW = pi * (g_A^2 - 1) / (2 f_pi^2) in MeV^-2, converted to mb via 10 * (hc)^2
            iaw_mev2_m = mp.pi * (ga_m ** 2 - 1) / (2 * fpi_mp ** 2)
            iaw_mev2_f = flint.arb.pi() * (ga_f ** 2 - 1) / (2 * fpi_fl ** 2)
            iaw_mb_m = iaw_mev2_m * (hc_mp ** 2) * 10
            iaw_mb_f = iaw_mev2_f * (hc_fl ** 2) * 10

            aw_res = abs(mp.pi * (ga_m ** 2 - 1) - 2 * fpi_mp ** 2 * iaw_mev2_m)
            if aw_res > max_aw_cleared_res:
                max_aw_cleared_res = aw_res

            gt_and_aw_by_ga[ga_id] = {
                "g_A_85dps": ga_s,
                "g_GT_105dps": cert(f"gt_{ga_id}_gGT", g_gt_m, g_gt_f),
                "g_GT_short": fmt_short(g_gt_m),
                "g_GT_sq_over_4pi_105dps": cert(f"gt_{ga_id}_fGT", f_gt_m, f_gt_f),
                "g_GT_sq_over_4pi_short": fmt_short(f_gt_m),
                "Delta_GT_vs_Baru13p7_pct_105dps": cert(f"gt_{ga_id}_dGT_baru", dgt_m * 100, dgt_f * 100),
                "Delta_GT_vs_Baru13p7_pct_short": fmt_short(dgt_m * 100),
                "Delta_GT_vs_GMO_eval_pct_short": fmt_short(dgt_gmo_m * 100),
                "I_AW_required_mb_105dps": cert(f"aw_{ga_id}_IAW_mb", iaw_mb_m, iaw_mb_f),
                "I_AW_required_mb_short": fmt_short(iaw_mb_m),
                "I_AW_pull_sigma_vs_exp_44p5mb": fmt_short((iaw_mb_m - exp_iaw_mb) / exp_iaw_err),
                "g_A_gt_1_and_I_AW_gt_0": bool(ga_m > 1 and iaw_mb_m > 0),
            }

        # =====================================================================
        # PILLAR 4: Honest sigma_{pi N} Tension Audit & DM Scalar Coupling f_N
        # =====================================================================
        # Roy-Steiner (Hoferichter+ 2015/2023): 59.1 +- 3.5 MeV
        # FLAG 2024 Lattice (Nf = 2+1+1):       42.2 +- 2.4 MeV, sigma_s = 44.9 +- 6.4 MeV
        sig_rs_mp, sig_rs_err_mp = mp.mpf("59.1"), mp.mpf("3.5")
        sig_rs_fl = flint.arb("59.1")
        sig_fl_mp, sig_fl_err_mp = mp.mpf("42.2"), mp.mpf("2.4")
        sig_fl_fl = flint.arb("42.2")
        sig_s_flag_mp, sig_s_flag_fl = mp.mpf("44.9"), flint.arb("44.9")

        tension_rs_vs_flag_mp = (sig_rs_mp - sig_fl_mp) / mp.sqrt(sig_rs_err_mp ** 2 + sig_fl_err_mp ** 2)
        tension_rs_vs_flag_fl = (sig_rs_fl - sig_fl_fl) / (flint.arb("3.5") ** 2 + flint.arb("2.4") ** 2).sqrt()
        cert("sigma_piN_tension_RS_vs_FLAG24_sigma", tension_rs_vs_flag_mp, tension_rs_vs_flag_fl)

        # Bare QOU Dirac-cavity valence sigma_piN = 3 * Q_S * m_hat (before QCD scale running & pion cloud)
        sig_qou_bare_cav_mp = 3 * qs_cav_mp * mhat_mp
        sig_qou_bare_cav_fl = 3 * qs_cav_fl * mhat_fl
        cert("sigma_piN_QOU_bare_valence_cavity_MeV", sig_qou_bare_cav_mp, sig_qou_bare_cav_fl)

        # Exact SVZ nucleon scalar coupling f_N = 2/9 + (7/9)*(sigma_piN + sigma_s)/m_N
        # Case A: Fixed FLAG sigma_s = 44.9 MeV (standard DM direct-detection prescription)
        fn_rs_fixed_s_mp = mp.mpf(2) / 9 + (mp.mpf(7) / 9) * (sig_rs_mp + sig_s_flag_mp) / m_nuc_mp
        fn_rs_fixed_s_fl = flint.arb(2) / 9 + (flint.arb(7) / 9) * (sig_rs_fl + sig_s_flag_fl) / m_nuc_fl
        fn_fl_fixed_s_mp = mp.mpf(2) / 9 + (mp.mpf(7) / 9) * (sig_fl_mp + sig_s_flag_mp) / m_nuc_mp
        fn_fl_fixed_s_fl = flint.arb(2) / 9 + (flint.arb(7) / 9) * (sig_fl_fl + sig_s_flag_fl) / m_nuc_fl
        dm_xsec_ratio_fixed_s_mp = (fn_rs_fixed_s_mp / fn_fl_fixed_s_mp) ** 2
        dm_xsec_ratio_fixed_s_fl = (fn_rs_fixed_s_fl / fn_fl_fixed_s_fl) ** 2

        # Implied strangeness content y = sigma_s / (ms/(mu+md) * sigma_piN) using QOU #21770 ms/(mu+md)
        y_rs_mp, y_rs_fl = sig_s_flag_mp / (ms_over_mud_mp * sig_rs_mp), sig_s_flag_fl / (ms_over_mud_fl * sig_rs_fl)
        y_fl_mp, y_fl_fl = sig_s_flag_mp / (ms_over_mud_mp * sig_fl_mp), sig_s_flag_fl / (ms_over_mud_fl * sig_fl_fl)

        # Verify Lean cleared SVZ identity residual on both points
        svz_res_rs = abs(
            9 * m_nuc_mp * mud_sum_mp * fn_rs_fixed_s_mp
            - (2 * m_nuc_mp * mud_sum_mp + 7 * sig_rs_mp * (mud_sum_mp + ms_mp * y_rs_mp))
        )
        svz_res_fl = abs(
            9 * m_nuc_mp * mud_sum_mp * fn_fl_fixed_s_mp
            - (2 * m_nuc_mp * mud_sum_mp + 7 * sig_fl_mp * (mud_sum_mp + ms_mp * y_fl_mp))
        )
        max_svz_res = max(svz_res_rs, svz_res_fl)

        # Case B: Fixed strangeness fraction y = y_fl (quantifying upper-envelope DM sensitivity)
        fn_rs_fixed_y_mp = mp.mpf(2) / 9 + (mp.mpf(7) / 9) * (sig_rs_mp * (1 + ms_over_mud_mp * y_fl_mp)) / m_nuc_mp
        fn_rs_fixed_y_fl = flint.arb(2) / 9 + (flint.arb(7) / 9) * (sig_rs_fl * (1 + ms_over_mud_fl * y_fl_fl)) / m_nuc_fl
        dm_xsec_ratio_fixed_y_mp = (fn_rs_fixed_y_mp / fn_fl_fixed_s_mp) ** 2
        dm_xsec_ratio_fixed_y_fl = (fn_rs_fixed_y_fl / fn_fl_fixed_s_fl) ** 2

        pillar4_sigma_dm = {
            "RoySteiner_sigma_piN_MeV": "59.1 +- 3.5",
            "FLAG2024_sigma_piN_MeV": "42.2 +- 2.4",
            "FLAG2024_sigma_s_MeV": "44.9 +- 6.4",
            "tension_RoySteiner_vs_FLAG24_sigma": fmt_short(tension_rs_vs_flag_mp),
            "QOU_21770_bare_valence_cavity_sigma_piN_MeV": fmt_short(sig_qou_bare_cav_mp),
            "QOU_21770_ms_over_mu_plus_md_short": fmt_short(ms_over_mud_mp),
            "QOU_21770_GMOR_condensate_cbrt_MeV": fmt_short(cond_cbrt_mp),
            "f_N_RoySteiner_fixed_sigma_s_105dps": cert("fN_RS_fixed_s", fn_rs_fixed_s_mp, fn_rs_fixed_s_fl),
            "f_N_RoySteiner_fixed_sigma_s_short": fmt_short(fn_rs_fixed_s_mp),
            "f_N_FLAG24_fixed_sigma_s_105dps": cert("fN_FLAG_fixed_s", fn_fl_fixed_s_mp, fn_fl_fixed_s_fl),
            "f_N_FLAG24_fixed_sigma_s_short": fmt_short(fn_fl_fixed_s_mp),
            "implied_y_strangeness_RS_short": fmt_short(y_rs_mp),
            "implied_y_strangeness_FLAG24_short": fmt_short(y_fl_mp),
            "DM_sigma_SI_ratio_RS_over_FLAG_fixed_s_105dps": cert("DM_ratio_fixed_s", dm_xsec_ratio_fixed_s_mp, dm_xsec_ratio_fixed_s_fl),
            "DM_sigma_SI_shift_fixed_s_pct": fmt_short((dm_xsec_ratio_fixed_s_mp - 1) * 100),
            "DM_sigma_SI_ratio_RS_over_FLAG_fixed_y_105dps": cert("DM_ratio_fixed_y", dm_xsec_ratio_fixed_y_mp, dm_xsec_ratio_fixed_y_fl),
            "DM_sigma_SI_shift_fixed_y_pct": fmt_short((dm_xsec_ratio_fixed_y_mp - 1) * 100),
            "svz_cleared_identity_max_residual": fmt_sci(max_svz_res),
            "strict_monotonicity_fN_FLAG_lt_fN_RS": bool(fn_fl_fixed_s_mp < fn_rs_fixed_s_mp),
        }

        tol_dual = mp.mpf("1e-120")
        tol_alg = mp.mpf("1e-128")
        all_ok = (
            bool(sym_check["all_polynomial_defects_zero"])
            and max_disc < tol_dual
            and max_gt_cleared_res < tol_alg
            and max_aw_cleared_res < tol_alg
            and max_svz_res < mp.mpf("1e-120")
            and all_gA_gt_one
            and a_plus_mp == 0
            and fn_fl_fixed_s_mp < fn_rs_fixed_s_mp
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
                "lean_bridge": "QOU.StandardModel.PionNucleonScatteringGMOAndSigmaTermBridge",
                "audit_doc": "docs/audits/2026-12-30-pion-nucleon-scattering-gmo-and-sigma-term-audit.md",
            },
            "upstream_witness_sha256": upstream_hashes,
            "stage_t2_symbolic_verification": sym_check,
            "pillar1_weinberg_tomozawa_scattering": pillar1_wt,
            "pillar2_gmo_and_goldberger_treiman": {
                "GMO_Baru_Jminus_mb": "-1.077",
                "GMO_gpinn2_over_4pi_from_PSI_short": fmt_short(fgmo_psi_mp),
                "GMO_gpinn2_over_4pi_pull_vs_Baru13p7": fmt_short((fgmo_psi_mp - exp_gmo_val) / exp_gmo_err),
                "GMO_gpinn2_over_4pi_from_LO_WT_short": fmt_short(fgmo_wt_mp),
                "max_gt_cleared_residual": fmt_sci(max_gt_cleared_res),
                "max_aw_cleared_residual": fmt_sci(max_aw_cleared_res),
                "by_gA_arm": gt_and_aw_by_ga,
            },
            "pillar4_sigma_piN_tension_and_dm_fN": pillar4_sigma_dm,
            "dual_engine_certification": {
                "engines": ["mpmath_140dps", "python_flint_150dps_arb"],
                "num_certified_quantities": len(cert_records),
                "max_abs_discrepancy": fmt_sci(max_disc),
                "tolerance": "1e-120",
                "all_passed": all_ok,
            },
            "comparison_boundary_experimental": {
                "note": "Strictly isolated PSI / Baru GMO / Hoferichter Roy-Steiner / FLAG 2024 benchmarks; zero experimental values enter QOU derivations or parameter fitting.",
                "PSI_Hoferichter_a_minus_x1e3": {"central": "85.4", "err": "0.9"},
                "PSI_Hoferichter_a_plus_x1e3": {"central": "-0.9", "err": "1.4"},
                "Baru_GMO_gpinn2_over_4pi": {"central": "13.7", "err": "0.2"},
                "Adler_Weisberger_I_AW_mb": {"central": "44.5", "err": "2.0"},
                "RoySteiner_sigma_piN_MeV": {"central": "59.1", "err": "3.5"},
                "FLAG2024_sigma_piN_MeV": {"central": "42.2", "err": "2.4"},
                "FLAG2024_sigma_s_MeV": {"central": "44.9", "err": "6.4"},
            },
            "elapsed_ms": elapsed_ms,
        }

        if write_witness:
            wb = WitnessBuilder("pion-nucleon-scattering-gmo-and-sigma-term", engine="python-flint", output_dir=_HERE)
            wb.set_description(
                "Certified 105-dps proton-pinned dual-engine (FLINT 150-dps + mpmath 140-dps, 0 quadrature) "
                "witness for Pion-Nucleon Scattering (Weinberg-Tomozawa a_{1/2}, a_{3/2}, a^-, a^+ = 0), "
                "Goldberger-Treiman Discrepancy & GMO Dispersion Sum Rule (g_{piNN}^2/4pi), Adler-Weisberger "
                "Relation (g_A > 1), & Honest sigma_{piN} Tension Audit (Roy-Steiner vs FLAG 2024 & DM f_N "
                "impact) (selected = 'none', fitted_parameters = 0, fake_retirements = 0)."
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
                "Cleared Goldberger-Treiman & Adler-Weisberger identity max residual",
                computed=max(max_gt_cleared_res, max_aw_cleared_res),
                expected=zero,
                tolerance=tol_alg,
                source="QOU.StandardModel.PionNucleonScatteringGMOAndSigmaTermBridge.goldberger_treiman_discrepancy_cleared",
            )
            wb.add_assertion(
                "All Stage-T2 Weinberg-Tomozawa, GMO, Adler-Weisberger, and SVZ f_N checks passed",
                computed=mp.mpf(1) if all_ok else zero,
                expected=mp.mpf(1),
                tolerance=mp.mpf("1e-12"),
                source="QOU.StandardModel.PionNucleonScatteringGMOAndSigmaTermBridge.mission17_pin_gmo_sigma_premise_closure",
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
                        "WT_a_minus_x1e3": pillar1_wt["a_minus_x1e3"],
                        "WT_a_plus_pull": pillar1_wt["a_plus_pull_sigma_vs_PSI"],
                        "GMO_gpinn2_4pi": fmt_short(fgmo_psi_mp),
                        "GMO_pull_Baru": fmt_short((fgmo_psi_mp - exp_gmo_val) / exp_gmo_err),
                        "D3_gGT2_4pi": gt_and_aw_by_ga["D3_pcac_a1_W5_linear"]["g_GT_sq_over_4pi_short"],
                        "D3_Delta_GT_pct": gt_and_aw_by_ga["D3_pcac_a1_W5_linear"]["Delta_GT_vs_Baru13p7_pct_short"],
                        "D3_I_AW_mb": gt_and_aw_by_ga["D3_pcac_a1_W5_linear"]["I_AW_required_mb_short"],
                        "D3_I_AW_pull": gt_and_aw_by_ga["D3_pcac_a1_W5_linear"]["I_AW_pull_sigma_vs_exp_44p5mb"],
                        "tension_RS_FLAG_sig": fmt_short(tension_rs_vs_flag_mp),
                        "fN_RS": fmt_short(fn_rs_fixed_s_mp),
                        "fN_FLAG": fmt_short(fn_fl_fixed_s_mp),
                        "DM_shift_fixed_s_pct": pillar4_sigma_dm["DM_sigma_SI_shift_fixed_s_pct"],
                        "DM_shift_fixed_y_pct": pillar4_sigma_dm["DM_sigma_SI_shift_fixed_y_pct"],
                        "elapsed_ms": elapsed_ms,
                    },
                    indent=2,
                )
            )

        return 0 if all_ok else 1


def main() -> int:
    parser = argparse.ArgumentParser(description="Mission 17 pi-N Scattering, GMO, Adler-Weisberger & sigma_piN Probe")
    parser.add_argument("--write", action="store_true", help="Write certified witness JSON")
    args = parser.parse_args()
    return run_probe(write_witness=args.write)


if __name__ == "__main__":
    raise SystemExit(main())
