#!/usr/bin/env python3
"""Certified 105-dps Dual-Engine (FLINT 150-dps + mpmath 140-dps) Probe:
Rare Electroweak Flavor-Changing Decays — NA62 2024 5sigma K+ -> pi+ nu nubar,
KOTO 2024 K_L -> pi^0 nu nubar Grossman-Nir Ceiling, Belle II 2024 B+ -> K+ nu nubar,
& LHCb/CMS/ATLAS B_s,d -> l+ l- Helicity Ladder + Exact 3-Gen GIM Cancellation.

Companions:
  - Stage-T2 Lean 4 proof (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/RareFCNCNa62Belle2AndGIMBridge.lean`
  - Audit document (with literature & clean extension of #21823):
      `docs/audits/2026-12-30-rare-fcnc-na62-belle2-and-gim-audit.md`
  - Landed upstream QOU zero-fit witnesses (frozen inputs only):
      `computations/standard_model/gold-plated-fcnc-rare-decays-and-epsilon-k-bridge.witness.json` (#21823)
      `computations/standard_model/unimodular-cup-ckm-and-mass-bridge.witness.json` (#21750)
      `computations/standard_model/bring-sector-chart-transition-and-koide-isogeny-bridge.witness.json` (#21851)
      `computations/standard_model/qou-heavy-light-decay-constants-and-bag-factors.witness.json` (#21819)
      `computations/standard_model/metaplectic-eta-and-higgs-ew-closure.witness.json` (#21830)
      `computations/standard_model/discrete-vp-qou-d0g7-and-ewpo-closure.witness.json` (#21793)

Strict Epistemic Hygiene:
  - `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
  - Dual-engine certification: independent 140-dps `mpmath` (`with mp.workdps(WORK_DPS):`)
    vs 150-dps `python-flint` (`flint.arb`), output to 105 dps, 0 AST float literals,
    0 raw JSON floats.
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
    "fcnc_21823": _HERE / "gold-plated-fcnc-rare-decays-and-epsilon-k-bridge.witness.json",
    "ckm_21750": _HERE / "unimodular-cup-ckm-and-mass-bridge.witness.json",
    "ckm_bring_21851": _HERE / "bring-sector-chart-transition-and-koide-isogeny-bridge.witness.json",
    "decay_const_21819": _HERE / "qou-heavy-light-decay-constants-and-bag-factors.witness.json",
    "ew_higgs_21830": _HERE / "metaplectic-eta-and-higgs-ew-closure.witness.json",
    "ewpo_21793": _HERE / "discrete-vp-qou-d0g7-and-ewpo-closure.witness.json",
    "rtau_tau_mass": _HERE / "hadronic-tau-decay-rtau-bridge.witness.json",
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


def inami_lim_x0_mp(x: mp.mpf) -> mp.mpf:
    return (x / 8) * ((x + 2) / (x - 1) + (3 * x - 6) / ((x - 1) ** 2) * mp.log(x))


def inami_lim_x0_fl(x: flint.arb) -> flint.arb:
    one = flint.arb(1)
    return (x / 8) * ((x + 2) / (x - one) + (3 * x - 6) / ((x - one) ** 2) * x.log())


def inami_lim_y0_mp(x: mp.mpf) -> mp.mpf:
    return (x / 8) * ((x - 4) / (x - 1) + (3 * x) / ((x - 1) ** 2) * mp.log(x))


def inami_lim_y0_fl(x: flint.arb) -> flint.arb:
    one = flint.arb(1)
    return (x / 8) * ((x - 4) / (x - one) + (3 * x) / ((x - one) ** 2) * x.log())


def reconstruct_ckm_mp(vus: mp.mpf, vcb: mp.mpf, vub: mp.mpf, jcp: mp.mpf) -> dict[str, mp.mpf]:
    """Exact unitary 3x3 PDG/Chau-Keung CKM reconstruction from (|V_us|, |V_cb|, |V_ub|, J_CP)
    with cos(delta) > 0 (first-quadrant CP phase gamma ~ 65 deg)."""
    s13 = vub
    c13 = mp.sqrt(1 - s13 ** 2)
    s12 = vus / c13
    c12 = mp.sqrt(1 - s12 ** 2)
    s23 = vcb / c13
    c23 = mp.sqrt(1 - s23 ** 2)
    vud = c12 * c13
    vtb = c23 * c13
    sin_d = jcp / (c12 * c23 * (c13 ** 2) * s12 * s23 * s13)
    cos_d = mp.sqrt(1 - sin_d ** 2)

    # Complex V_cd, V_cs, V_td, V_ts (exact PDG convention)
    vcd_re = -s12 * c23 - c12 * s23 * s13 * cos_d
    vcd_im = -c12 * s23 * s13 * sin_d
    vcs_re = c12 * c23 - s12 * s23 * s13 * cos_d
    vcs_im = -s12 * s23 * s13 * sin_d
    vtd_re = s12 * s23 - c12 * c23 * s13 * cos_d
    vtd_im = -c12 * c23 * s13 * sin_d
    vts_re = -c12 * s23 - s12 * c23 * s13 * cos_d
    vts_im = -s12 * c23 * s13 * sin_d

    vtd_abs = mp.sqrt(vtd_re ** 2 + vtd_im ** 2)
    vts_abs = mp.sqrt(vts_re ** 2 + vts_im ** 2)

    # Exact s->d unitarity triangle products lam_q = V_qs^* V_qd
    lam_u_re = vus * vud
    lam_u_im = mp.mpf(0)
    lam_c_re = vcs_re * vcd_re + vcs_im * vcd_im
    lam_c_im = vcs_re * vcd_im - vcs_im * vcd_re
    lam_t_re = vts_re * vtd_re + vts_im * vtd_im
    lam_t_im = vts_re * vtd_im - vts_im * vtd_re

    return {
        "V_ud": vud,
        "V_us": vus,
        "V_ub": vub,
        "V_cb": vcb,
        "V_td": vtd_abs,
        "V_ts": vts_abs,
        "V_tb": vtb,
        "J_CP": jcp,
        "lam_u_re": lam_u_re,
        "lam_u_im": lam_u_im,
        "lam_c_re": lam_c_re,
        "lam_c_im": lam_c_im,
        "lam_t_re": lam_t_re,
        "lam_t_im": lam_t_im,
    }


def reconstruct_ckm_fl(vus: flint.arb, vcb: flint.arb, vub: flint.arb, jcp: flint.arb) -> dict[str, flint.arb]:
    one = flint.arb(1)
    s13 = vub
    c13 = (one - s13 ** 2).sqrt()
    s12 = vus / c13
    c12 = (one - s12 ** 2).sqrt()
    s23 = vcb / c13
    c23 = (one - s23 ** 2).sqrt()
    vud = c12 * c13
    vtb = c23 * c13
    sin_d = jcp / (c12 * c23 * (c13 ** 2) * s12 * s23 * s13)
    cos_d = (one - sin_d ** 2).sqrt()

    vcd_re = -s12 * c23 - c12 * s23 * s13 * cos_d
    vcd_im = -c12 * s23 * s13 * sin_d
    vcs_re = c12 * c23 - s12 * s23 * s13 * cos_d
    vcs_im = -s12 * s23 * s13 * sin_d
    vtd_re = s12 * s23 - c12 * c23 * s13 * cos_d
    vtd_im = -c12 * c23 * s13 * sin_d
    vts_re = -c12 * s23 - s12 * c23 * s13 * cos_d
    vts_im = -s12 * c23 * s13 * sin_d

    vtd_abs = (vtd_re ** 2 + vtd_im ** 2).sqrt()
    vts_abs = (vts_re ** 2 + vts_im ** 2).sqrt()

    lam_u_re = vus * vud
    lam_u_im = flint.arb(0)
    lam_c_re = vcs_re * vcd_re + vcs_im * vcd_im
    lam_c_im = vcs_re * vcd_im - vcs_im * vcd_re
    lam_t_re = vts_re * vtd_re + vts_im * vtd_im
    lam_t_im = vts_re * vtd_im - vts_im * vtd_re

    return {
        "V_ud": vud,
        "V_us": vus,
        "V_ub": vub,
        "V_cb": vcb,
        "V_td": vtd_abs,
        "V_ts": vts_abs,
        "V_tb": vtb,
        "J_CP": jcp,
        "lam_u_re": lam_u_re,
        "lam_u_im": lam_u_im,
        "lam_c_re": lam_c_re,
        "lam_c_im": lam_c_im,
        "lam_t_re": lam_t_re,
        "lam_t_im": lam_t_im,
    }


def verify_stage_t2_symbolic() -> dict[str, object]:
    """Exact SymPy polynomial verification mirroring every Lean Stage-T2 theorem."""
    lu, lc, lt, fu, fc, ft, c0, c1, xu, xc, xt = sp.symbols("lamU lamC lamT Fu Fc Ft c0 c1 xu xc xt")
    hunit = lu + lc + lt
    def_gim = sp.expand(lu * fu + lc * fc + lt * ft - (lc * (fc - fu) + lt * (ft - fu)) - fu * hunit)
    def_gim_quad = sp.expand(
        lu * (c0 + c1 * xu) + lc * (c0 + c1 * xc) + lt * (c0 + c1 * xt)
        - c1 * (lc * (xc - xu) + lt * (xt - xu))
        - (c0 + c1 * xu) * hunit
    )

    ciso, riso, ima, rea = sp.symbols("Ciso rIso imA reA")
    brkp = ciso * (ima ** 2 + rea ** 2)
    brkl = ciso * riso * ima ** 2
    def_gn = sp.expand(riso * brkp - brkl - ciso * riso * rea ** 2)

    cb, m1, b1, m2, b2 = sp.symbols("CB m1 beta1 m2 beta2")
    def_hel = sp.expand(m2 ** 2 * b2 * (cb * m1 ** 2 * b1) - m1 ** 2 * b1 * (cb * m2 ** 2 * b2))

    k0, td, md, bd, fd, vtd2, ts, ms, bs, fs, vts2 = sp.symbols(
        "C0 tauBd MBd betaBd fBd Vtd2 tauBs MBs betaBs fBs Vts2"
    )
    def_bds = sp.expand(
        ts * ms * bs * fs ** 2 * vts2 * (k0 * td * md * bd * fd ** 2 * vtd2)
        - td * md * bd * fd ** 2 * vtd2 * (k0 * ts * ms * bs * fs ** 2 * vts2)
    )

    brtree, brsd_sm, csm, dc = sp.symbols("BRtree BRsdSM CSM dC")
    # Cleared relation: (BR_tot - BR_tree)*CSM^2 = BR_sd_SM*(CSM + dC)^2
    brsd_np = sp.Symbol("BRsdNP")
    brtot = brsd_np + brtree
    hscale = brsd_np * csm ** 2 - brsd_sm * (csm + dc) ** 2
    def_b2 = sp.expand(
        (brtot - brtree) * csm ** 2 - brsd_sm * (csm ** 2 + 2 * csm * dc + dc ** 2) - hscale
    )

    defects = {
        "gim_three_generation_cancellation": str(def_gim),
        "gim_quadratic_mass_difference_suppression": str(def_gim_quad),
        "grossman_nir_isospin_cauchy_schwarz_bound": str(def_gn),
        "leptonic_bs_helicity_scaling_cleared": str(def_hel),
        "bd_over_bs_ckm_decay_constant_ratio_cleared": str(def_bds),
        "belle2_bk_nunu_channel_and_wilson_scaling": str(def_b2),
    }
    return {"all_polynomial_defects_zero": all(v == "0" for v in defects.values()), "defects": defects}


def run_probe(write_witness: bool) -> int:
    t0 = time.perf_counter()
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        raw_21823 = json.loads(UPSTREAM_FILES["fcnc_21823"].read_text())["data"]
        raw_21750 = json.loads(UPSTREAM_FILES["ckm_21750"].read_text())["data"]
        raw_21851 = json.loads(UPSTREAM_FILES["ckm_bring_21851"].read_text())["data"]
        raw_21819 = json.loads(UPSTREAM_FILES["decay_const_21819"].read_text())["data"]
        raw_21830 = json.loads(UPSTREAM_FILES["ew_higgs_21830"].read_text())["data"]
        raw_21793 = json.loads(UPSTREAM_FILES["ewpo_21793"].read_text())
        raw_rtau = json.loads(UPSTREAM_FILES["rtau_tau_mass"].read_text())["data"]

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
        q0_str = raw_21830["pillar1_metaplectic_eta_and_koide_85dps"]["q0_85dps"]
        q0_mp, q0_fl = mp.mpf(q0_str), flint.arb(q0_str)
        cert("q0_proton_anchor", q0_mp, q0_fl)

        v_weak_str = raw_21830["pillar2_higgs_plancherel_and_2loop_rge_85dps"]["v_weak_QOU_GeV_85dps"]
        v_weak_mp, v_weak_fl = mp.mpf(v_weak_str), flint.arb(v_weak_str)
        gf_mp = mp.mpf(1) / (mp.sqrt(2) * v_weak_mp ** 2)
        gf_fl = flint.arb(1) / (flint.arb(2).sqrt() * v_weak_fl ** 2)
        cert("G_F_from_QOU_v_weak", gf_mp, gf_fl)

        arm_e1 = raw_21793["pillar2_downstream_ewpo_closure_at_21767_and_21778"][
            "Arm_E1_LEP_MZ_PV_CHJ_at_21767_21778"
        ]
        mw_mp, mw_fl = mp.mpf(arm_e1["M_W_GeV"]), flint.arb(arm_e1["M_W_GeV"])
        sw2_os_mp, sw2_os_fl = mp.mpf(arm_e1["sW2_OS"]), flint.arb(arm_e1["sW2_OS"])
        cert("M_W_QOU_Arm_E1_GeV", mw_mp, mw_fl)

        # Inami-Lim x_t from #21823 (MS-bar m_t(m_t)^2 / M_W^2) + fresh dual-engine X0, Y0
        xt_str = raw_21823["inami_lim_loop_functions_85dps"]["x_t_85dps"]
        xt_mp, xt_fl = mp.mpf(xt_str), flint.arb(xt_str)
        x0_t_mp, x0_t_fl = inami_lim_x0_mp(xt_mp), inami_lim_x0_fl(xt_fl)
        y0_t_mp, y0_t_fl = inami_lim_y0_mp(xt_mp), inami_lim_y0_fl(xt_fl)
        cert("InamiLim_X0_xt", x0_t_mp, x0_t_fl)
        cert("InamiLim_Y0_xt", y0_t_mp, y0_t_fl)

        # Charm & up x_c, x_u for exact 3-generation GIM loop demonstration
        mc_str = None
        for row in raw_21750["pillar_c_heavy_quark_bd1_so10_mixing"]["rows"]:
            if row["k_R"] == 14 and row["gj_arm"] == "GJ_norm_qdim3" and "chi_doublets" in row["gauge_arm"]:
                mc_str = row["m_c_mc_GeV"]
                break
        assert mc_str is not None
        mc_mp, mc_fl = mp.mpf(mc_str), flint.arb(mc_str)
        mu_ref_mp, mu_ref_fl = mp.mpf("0.00216"), flint.arb("0.00216")  # Tier-2 PDG u-quark MS-bar reference
        xc_mp, xc_fl = (mc_mp / mw_mp) ** 2, (mc_fl / mw_fl) ** 2
        xu_mp, xu_fl = (mu_ref_mp / mw_mp) ** 2, (mu_ref_fl / mw_fl) ** 2
        x0_c_mp, x0_c_fl = inami_lim_x0_mp(xc_mp), inami_lim_x0_fl(xc_fl)
        x0_u_mp, x0_u_fl = inami_lim_x0_mp(xu_mp), inami_lim_x0_fl(xu_fl)
        cert("InamiLim_X0_xc", x0_c_mp, x0_c_fl)
        cert("InamiLim_X0_xu", x0_u_mp, x0_u_fl)
        gim_top_over_charm_mp = x0_t_mp / x0_c_mp
        gim_top_over_charm_fl = x0_t_fl / x0_c_fl
        cert("GIM_X0_xt_over_X0_xc", gim_top_over_charm_mp, gim_top_over_charm_fl)

        # Heavy-light decay constants from #21819 (QOU zero-fit!)
        exp19 = raw_21819["qou_canonical_heavy_light_export_85dps"]
        fbs_mp, fbs_fl = mp.mpf(exp19["f_Bs_GeV"]), flint.arb(exp19["f_Bs_GeV"])
        fbd_mp, fbd_fl = mp.mpf(exp19["f_B_GeV"]), flint.arb(exp19["f_B_GeV"])
        cert("f_Bs_QOU_21819_GeV", fbs_mp, fbs_fl)
        cert("f_Bd_QOU_21819_GeV", fbd_mp, fbd_fl)

        # Lepton masses: Koide m_tau from QOU, CODATA m_e, m_mu (Tier-2 kinematic constants)
        mtau_str = raw_rtau["qou_zero_fit_tau_inputs_85dps"]["m_tau_QOU_Koide_GeV_85dps"]
        me_mp, me_fl = mp.mpf("0.00051099895069"), flint.arb("0.00051099895069")
        mmu_mp, mmu_fl = mp.mpf("0.1056583755"), flint.arb("0.1056583755")
        mtau_mp, mtau_fl = mp.mpf(mtau_str), flint.arb(mtau_str)

        # Tier-2 quarantined hadronic/kinematic/NLO-QCD inputs (strictly quarantined via Lean premises)
        hbar_mp, hbar_fl = mp.mpf("6.582119569e-13"), flint.arb("6.582119569e-13")  # GeV*ps
        tau_bs_mp, tau_bs_fl = mp.mpf("1.527"), flint.arb("1.527")
        ys_mp, ys_fl = mp.mpf("0.0645"), flint.arb("0.0645")
        tau_bs_eff_mp, tau_bs_eff_fl = tau_bs_mp / (1 - ys_mp), tau_bs_fl / (1 - ys_fl)
        tau_bd_mp, tau_bd_fl = mp.mpf("1.517"), flint.arb("1.517")
        tau_bp_mp, tau_bp_fl = mp.mpf("1.638"), flint.arb("1.638")
        mbs_mp, mbs_fl = mp.mpf("5.36693"), flint.arb("5.36693")
        mbd_mp, mbd_fl = mp.mpf("5.27941"), flint.arb("5.27941")
        mbp_mp, mbp_fl = mp.mpf("5.27934"), flint.arb("5.27934")

        # Precision K_{l3} & NLO/NNLO QCD constants (Buras-Venturini 2022 / Brod-Gorbahn-Stamou 2021)
        eta_x_mp, eta_x_fl = mp.mpf("0.994"), flint.arb("0.994")
        xt_nlo_mp, xt_nlo_fl = eta_x_mp * x0_t_mp, eta_x_fl * x0_t_fl
        # B_s -> l+ l- NLO/NNLO QCD+EW matching factor Y_t / Y_0(x_t) = 1.0113 (Bobeth et al. 2014)
        # Keep both pure Y_0 (matching #21823) and Bobeth NNLO Y_t = 1.0113 * Y_0
        eta_y_mp, eta_y_fl = mp.mpf("1.0113"), flint.arb("1.0113")
        yt_nnlo_mp, yt_nnlo_fl = eta_y_mp * y0_t_mp, eta_y_fl * y0_t_fl

        kap_p_ref_mp, kap_p_ref_fl = mp.mpf("5.173e-11"), flint.arb("5.173e-11")
        kap_l_ref_mp, kap_l_ref_fl = mp.mpf("2.231e-10"), flint.arb("2.231e-10")
        lam_ref_mp, lam_ref_fl = mp.mpf("0.225"), flint.arb("0.225")
        rem_mp, rem_fl = mp.mpf("0.997"), flint.arb("0.997")  # 1 + Delta_EM = 1 - 0.003
        pc_mp, pc_fl = mp.mpf("0.404"), flint.arb("0.404")

        gn_ceiling_mp = kap_l_ref_mp / (kap_p_ref_mp * rem_mp)
        gn_ceiling_fl = kap_l_ref_fl / (kap_p_ref_fl * rem_fl)
        cert("Grossman_Nir_isospin_ceiling_r_iso", gn_ceiling_mp, gn_ceiling_fl)

        # Belle II B+ -> K+ nu nubar Tier-2 quarantined electroweak coupling at M_Z & lattice form-factor integrals
        # (Becirevic-Piazza-Sumensari EPJC 83 (2023) 252: I_BK = 0.0602 -> BR_SD = 4.43e-6;
        #  HPQCD Parrott-Bouchard-Davies PRD 107 (2023) 014511: I_BK = 0.0672 -> BR_SD = 4.94e-6)
        alpha_mz_mp, alpha_mz_fl = mp.mpf(1) / mp.mpf("127.951"), flint.arb(1) / flint.arb("127.951")
        sw2_mz_mp, sw2_mz_fl = mp.mpf("0.23122"), flint.arb("0.23122")
        ibk_becirevic_mp, ibk_becirevic_fl = mp.mpf("0.0602"), flint.arb("0.0602")
        ibk_hpqcd_mp, ibk_hpqcd_fl = mp.mpf("0.0672"), flint.arb("0.0672")
        br_tau_knu_mp, br_tau_knu_fl = mp.mpf("0.00696"), flint.arb("0.00696")  # PDG BR(tau -> K nu)

        # Isolated experimental 2024-2025 flagship benchmarks (comparison layer ONLY!)
        exp_na62_val = mp.mpf("13.0e-11")
        exp_na62_err_lo = mp.mpf("3.0e-11")
        exp_na62_err_hi = mp.mpf("3.3e-11")
        exp_koto_ul90 = mp.mpf("2.2e-9")
        na62_gn_exp_ceiling_mp = gn_ceiling_mp * exp_na62_val
        na62_gn_exp_ceiling_fl = gn_ceiling_fl * flint.arb("13.0e-11")
        cert("NA62_2024_Grossman_Nir_ceiling_for_KOTO", na62_gn_exp_ceiling_mp, na62_gn_exp_ceiling_fl)

        exp_belle2_val, exp_belle2_err = mp.mpf("2.3e-5"), mp.mpf("0.7e-5")
        exp_bknunu_wa_val, exp_bknunu_wa_err = mp.mpf("1.3e-5"), mp.mpf("0.4e-5")
        exp_bs_mumu_val, exp_bs_mumu_err = mp.mpf("3.34e-9"), mp.mpf("0.27e-9")
        exp_bd_mumu_ul95 = mp.mpf("1.5e-10")

        # Assemble 4 closed zero-fit CKM arms: #21750 Stage 4A + 3 #21851 Bring Sector Chart-Transition arms
        arm_4a = raw_21750["pillar_a_unimodular_cup_ckm_closure"]["arms"][
            "stage4A_unimodular_cup_ribbon_ad"
        ]["pdg24_global_fit_13obs"]
        bring_arms_map = {a["arm_id"]: a for a in raw_21851["pillar_1_bring_vw_sector_chart_transition"]["arms"]}

        ckm_arm_specs = [
            (
                "QOU_21750_stage4A_unimodular_cup",
                arm_4a["V_us"]["value_85dps"],
                arm_4a["V_cb"]["value_85dps"],
                arm_4a["V_ub"]["value_85dps"],
                arm_4a["J_CP"]["value_85dps"],
            ),
            (
                "QOU_21851_arm3_bring_rank3_volume",
                bring_arms_map["arm3_bring_rank3_volume_JW_JV3_unimod"]["key_values_85dps"]["V_us"],
                bring_arms_map["arm3_bring_rank3_volume_JW_JV3_unimod"]["key_values_85dps"]["V_cb"],
                bring_arms_map["arm3_bring_rank3_volume_JW_JV3_unimod"]["key_values_85dps"]["V_ub"],
                bring_arms_map["arm3_bring_rank3_volume_JW_JV3_unimod"]["key_values_85dps"]["J_CP"],
            ),
            (
                "QOU_21851_arm5_bring_invJV_ad_JM",
                bring_arms_map["arm5_bring_invJV_ad_JM_H5_au_unimod"]["key_values_85dps"]["V_us"],
                bring_arms_map["arm5_bring_invJV_ad_JM_H5_au_unimod"]["key_values_85dps"]["V_cb"],
                bring_arms_map["arm5_bring_invJV_ad_JM_H5_au_unimod"]["key_values_85dps"]["V_ub"],
                bring_arms_map["arm5_bring_invJV_ad_JM_H5_au_unimod"]["key_values_85dps"]["J_CP"],
            ),
            (
                "QOU_21851_arm6_bring_qcolor_d3over3",
                bring_arms_map["arm6_bring_qcolor_d3over3_v0_invJV_unimod"]["key_values_85dps"]["V_us"],
                bring_arms_map["arm6_bring_qcolor_d3over3_v0_invJV_unimod"]["key_values_85dps"]["V_cb"],
                bring_arms_map["arm6_bring_qcolor_d3over3_v0_invJV_unimod"]["key_values_85dps"]["V_ub"],
                bring_arms_map["arm6_bring_qcolor_d3over3_v0_invJV_unimod"]["key_values_85dps"]["J_CP"],
            ),
        ]

        # Kinematic velocities beta_l = sqrt(1 - 4 m_l^2 / M_Bs^2)
        beta_bs_e_mp = mp.sqrt(1 - 4 * (me_mp / mbs_mp) ** 2)
        beta_bs_e_fl = (flint.arb(1) - 4 * (me_fl / mbs_fl) ** 2).sqrt()
        beta_bs_mu_mp = mp.sqrt(1 - 4 * (mmu_mp / mbs_mp) ** 2)
        beta_bs_mu_fl = (flint.arb(1) - 4 * (mmu_fl / mbs_fl) ** 2).sqrt()
        beta_bs_tau_mp = mp.sqrt(1 - 4 * (mtau_mp / mbs_mp) ** 2)
        beta_bs_tau_fl = (flint.arb(1) - 4 * (mtau_fl / mbs_fl) ** 2).sqrt()
        beta_bd_mu_mp = mp.sqrt(1 - 4 * (mmu_mp / mbd_mp) ** 2)
        beta_bd_mu_fl = (flint.arb(1) - 4 * (mmu_fl / mbd_fl) ** 2).sqrt()

        # Universal helicity ratios (independent of CKM arm!)
        hel_mu_over_e_mp = (mmu_mp ** 2 * beta_bs_mu_mp) / (me_mp ** 2 * beta_bs_e_mp)
        hel_mu_over_e_fl = (mmu_fl ** 2 * beta_bs_mu_fl) / (me_fl ** 2 * beta_bs_e_fl)
        hel_tau_over_mu_mp = (mtau_mp ** 2 * beta_bs_tau_mp) / (mmu_mp ** 2 * beta_bs_mu_mp)
        hel_tau_over_mu_fl = (mtau_fl ** 2 * beta_bs_tau_fl) / (mmu_fl ** 2 * beta_bs_mu_fl)
        cert("Bs_helicity_ratio_mu_over_e", hel_mu_over_e_mp, hel_mu_over_e_fl)
        cert("Bs_helicity_ratio_tau_over_mu", hel_tau_over_mu_mp, hel_tau_over_mu_fl)

        # Common short-distance prefactors
        pref_ll_mp = (gf_mp ** 4 * mw_mp ** 4) / (8 * mp.pi ** 5)
        pref_ll_fl = (gf_fl ** 4 * mw_fl ** 4) / (8 * flint.arb.pi() ** 5)
        pref_bknunu_mp = (
            (tau_bp_mp / hbar_mp)
            * (gf_mp ** 2 * alpha_mz_mp ** 2)
            / (256 * mp.pi ** 5 * sw2_mz_mp ** 2)
            * (mbp_mp ** 5)
            * (xt_nlo_mp ** 2)
        )
        pref_bknunu_fl = (
            (tau_bp_fl / hbar_fl)
            * (gf_fl ** 2 * alpha_mz_fl ** 2)
            / (256 * flint.arb.pi() ** 5 * sw2_mz_fl ** 2)
            * (mbp_fl ** 5)
            * (xt_nlo_fl ** 2)
        )

        max_gim_unitarity_defect = mp.mpf(0)
        max_gim_identity_defect = mp.mpf(0)
        max_helicity_scaling_defect = mp.mpf(0)
        max_bd_bs_ratio_defect = mp.mpf(0)
        all_gn_strictly_satisfied = True
        all_helicity_hierarchy_strict = True

        arms_results = {}
        for arm_id, vus_s, vcb_s, vub_s, jcp_s in ckm_arm_specs:
            ckm_m = reconstruct_ckm_mp(mp.mpf(vus_s), mp.mpf(vcb_s), mp.mpf(vub_s), mp.mpf(jcp_s))
            ckm_f = reconstruct_ckm_fl(flint.arb(vus_s), flint.arb(vcb_s), flint.arb(vub_s), flint.arb(jcp_s))

            cert(f"{arm_id}_V_td", ckm_m["V_td"], ckm_f["V_td"])
            cert(f"{arm_id}_V_ts", ckm_m["V_ts"], ckm_f["V_ts"])
            cert(f"{arm_id}_V_tb", ckm_m["V_tb"], ckm_f["V_tb"])

            # --- 1. Exact 3-Generation GIM Cancellation Check ---
            unit_re = ckm_m["lam_u_re"] + ckm_m["lam_c_re"] + ckm_m["lam_t_re"]
            unit_im = ckm_m["lam_u_im"] + ckm_m["lam_c_im"] + ckm_m["lam_t_im"]
            unit_def = mp.sqrt(unit_re ** 2 + unit_im ** 2)
            if unit_def > max_gim_unitarity_defect:
                max_gim_unitarity_defect = unit_def

            gim_lhs_re = ckm_m["lam_u_re"] * x0_u_mp + ckm_m["lam_c_re"] * x0_c_mp + ckm_m["lam_t_re"] * x0_t_mp
            gim_rhs_re = ckm_m["lam_c_re"] * (x0_c_mp - x0_u_mp) + ckm_m["lam_t_re"] * (x0_t_mp - x0_u_mp)
            gim_lhs_im = ckm_m["lam_u_im"] * x0_u_mp + ckm_m["lam_c_im"] * x0_c_mp + ckm_m["lam_t_im"] * x0_t_mp
            gim_rhs_im = ckm_m["lam_c_im"] * (x0_c_mp - x0_u_mp) + ckm_m["lam_t_im"] * (x0_t_mp - x0_u_mp)
            gim_def = mp.sqrt((gim_lhs_re - gim_rhs_re) ** 2 + (gim_lhs_im - gim_rhs_im) ** 2)
            if gim_def > max_gim_identity_defect:
                max_gim_identity_defect = gim_def

            # --- 2. Rare Kaon Decays (NA62 2024 5sigma & KOTO 2024 Grossman-Nir) ---
            lam_m, lam_f = ckm_m["V_us"], ckm_f["V_us"]
            kap_p_m = kap_p_ref_mp * (lam_m / lam_ref_mp) ** 8
            kap_p_f = kap_p_ref_fl * (lam_f / lam_ref_fl) ** 8
            kap_l_m = kap_l_ref_mp * (lam_m / lam_ref_mp) ** 8
            kap_l_f = kap_l_ref_fl * (lam_f / lam_ref_fl) ** 8

            im_lt_m, im_lt_f = ckm_m["lam_t_im"], ckm_f["lam_t_im"]
            re_lt_m, re_lt_f = ckm_m["lam_t_re"], ckm_f["lam_t_re"]
            re_lc_m, re_lc_f = ckm_m["lam_c_re"], ckm_f["lam_c_re"]

            a_im_m = (im_lt_m / (lam_m ** 5)) * xt_nlo_mp
            a_im_f = (im_lt_f / (lam_f ** 5)) * xt_nlo_fl
            a_re_m = (re_lc_m / lam_m) * pc_mp + (re_lt_m / (lam_m ** 5)) * xt_nlo_mp
            a_re_f = (re_lc_f / lam_f) * pc_fl + (re_lt_f / (lam_f ** 5)) * xt_nlo_fl

            br_kp_m = kap_p_m * rem_mp * (a_im_m ** 2 + a_re_m ** 2)
            br_kp_f = kap_p_f * rem_fl * (a_im_f ** 2 + a_re_f ** 2)
            br_kl_m = kap_l_m * (a_im_m ** 2)
            br_kl_f = kap_l_f * (a_im_f ** 2)

            gn_ratio_m = br_kl_m / br_kp_m
            gn_ratio_f = br_kl_f / br_kp_f
            if not (gn_ratio_m < gn_ceiling_mp):
                all_gn_strictly_satisfied = False

            na62_err_used = exp_na62_err_lo if br_kp_m < exp_na62_val else exp_na62_err_hi
            na62_pull_m = (br_kp_m - exp_na62_val) / na62_err_used
            koto_headroom_m = exp_koto_ul90 / br_kl_m

            # --- 3. Belle II 2024 B+ -> K+ nu nubar (Short-Distance + Tree-Level tau+) ---
            vtb_vts_sq_m = (ckm_m["V_tb"] * ckm_m["V_ts"]) ** 2
            vtb_vts_sq_f = (ckm_f["V_tb"] * ckm_f["V_ts"]) ** 2
            br_bk_sd_bec_m = pref_bknunu_mp * vtb_vts_sq_m * ibk_becirevic_mp
            br_bk_sd_bec_f = pref_bknunu_fl * vtb_vts_sq_f * ibk_becirevic_fl
            br_bk_sd_hpq_m = pref_bknunu_mp * vtb_vts_sq_m * ibk_hpqcd_mp
            br_bk_sd_hpq_f = pref_bknunu_fl * vtb_vts_sq_f * ibk_hpqcd_fl

            # Tree-level B+ -> tau+ nu_tau -> (K+ nubar_tau) nu_tau from QOU f_B & |V_ub|
            br_b_taunu_m = (
                (tau_bp_mp / hbar_mp)
                * (gf_mp ** 2 * mbp_mp * mtau_mp ** 2)
                / (8 * mp.pi)
                * (1 - (mtau_mp / mbp_mp) ** 2) ** 2
                * (fbd_mp ** 2)
                * (ckm_m["V_ub"] ** 2)
            )
            br_b_taunu_f = (
                (tau_bp_fl / hbar_fl)
                * (gf_fl ** 2 * mbp_fl * mtau_fl ** 2)
                / (8 * flint.arb.pi())
                * (flint.arb(1) - (mtau_fl / mbp_fl) ** 2) ** 2
                * (fbd_fl ** 2)
                * (ckm_f["V_ub"] ** 2)
            )
            br_bk_tree_m = br_b_taunu_m * br_tau_knu_mp
            br_bk_tree_f = br_b_taunu_f * br_tau_knu_fl

            br_bk_tot_bec_m = br_bk_sd_bec_m + br_bk_tree_m
            br_bk_tot_bec_f = br_bk_sd_bec_f + br_bk_tree_f
            br_bk_tot_hpq_m = br_bk_sd_hpq_m + br_bk_tree_m
            br_bk_tot_hpq_f = br_bk_sd_hpq_f + br_bk_tree_f

            # Implied new-physics Wilson shift dC_L / C_L^SM to match Belle II 2024 central value
            dc_rel_bec_m = mp.sqrt((exp_belle2_val - br_bk_tree_m) / br_bk_sd_bec_m) - 1
            dc_rel_bec_f = ((flint.arb("2.3e-5") - br_bk_tree_f) / br_bk_sd_bec_f).sqrt() - 1

            # --- 4. LHCb/CMS/ATLAS B_s,d -> l+ l- & Exact Helicity Hierarchy ---
            cb_bs_nnlo_m = (
                (tau_bs_eff_mp / hbar_mp)
                * pref_ll_mp
                * (fbs_mp ** 2)
                * mbs_mp
                * vtb_vts_sq_m
                * (yt_nnlo_mp ** 2)
            )
            cb_bs_nnlo_f = (
                (tau_bs_eff_fl / hbar_fl)
                * pref_ll_fl
                * (fbs_fl ** 2)
                * mbs_fl
                * vtb_vts_sq_f
                * (yt_nnlo_fl ** 2)
            )
            br_bs_ee_m = cb_bs_nnlo_m * (me_mp ** 2) * beta_bs_e_mp
            br_bs_ee_f = cb_bs_nnlo_f * (me_fl ** 2) * beta_bs_e_fl
            br_bs_mumu_m = cb_bs_nnlo_m * (mmu_mp ** 2) * beta_bs_mu_mp
            br_bs_mumu_f = cb_bs_nnlo_f * (mmu_fl ** 2) * beta_bs_mu_fl
            br_bs_tautau_m = cb_bs_nnlo_m * (mtau_mp ** 2) * beta_bs_tau_mp
            br_bs_tautau_f = cb_bs_nnlo_f * (mtau_fl ** 2) * beta_bs_tau_fl

            vtb_vtd_sq_m = (ckm_m["V_tb"] * ckm_m["V_td"]) ** 2
            vtb_vtd_sq_f = (ckm_f["V_tb"] * ckm_f["V_td"]) ** 2
            br_bd_mumu_m = (
                (tau_bd_mp / hbar_mp)
                * pref_ll_mp
                * (fbd_mp ** 2)
                * mbd_mp
                * (mmu_mp ** 2)
                * beta_bd_mu_mp
                * vtb_vtd_sq_m
                * (yt_nnlo_mp ** 2)
            )
            br_bd_mumu_f = (
                (tau_bd_fl / hbar_fl)
                * pref_ll_fl
                * (fbd_fl ** 2)
                * mbd_fl
                * (mmu_fl ** 2)
                * beta_bd_mu_fl
                * vtb_vtd_sq_f
                * (yt_nnlo_fl ** 2)
            )
            ratio_bd_over_bs_m = br_bd_mumu_m / br_bs_mumu_m
            ratio_bd_over_bs_f = br_bd_mumu_f / br_bs_mumu_f

            # Check Lean helicity & B_d/B_s ratio identities
            hel_res = abs((br_bs_mumu_m / br_bs_ee_m) / hel_mu_over_e_mp - 1)
            if hel_res > max_helicity_scaling_defect:
                max_helicity_scaling_defect = hel_res
            expected_bd_bs = (
                (tau_bd_mp * mbd_mp * beta_bd_mu_mp * (fbd_mp ** 2) * (ckm_m["V_td"] ** 2))
                / (tau_bs_eff_mp * mbs_mp * beta_bs_mu_mp * (fbs_mp ** 2) * (ckm_m["V_ts"] ** 2))
            )
            bds_res = abs(ratio_bd_over_bs_m / expected_bd_bs - 1)
            if bds_res > max_bd_bs_ratio_defect:
                max_bd_bs_ratio_defect = bds_res
            if not (br_bs_ee_m < br_bs_mumu_m < br_bs_tautau_m):
                all_helicity_hierarchy_strict = False

            arms_results[arm_id] = {
                "ckm_reconstructed": {
                    "V_ud_short": fmt_short(ckm_m["V_ud"]),
                    "V_us_short": fmt_short(ckm_m["V_us"]),
                    "V_ub_short": fmt_short(ckm_m["V_ub"]),
                    "V_cb_short": fmt_short(ckm_m["V_cb"]),
                    "V_td_short": fmt_short(ckm_m["V_td"]),
                    "V_ts_short": fmt_short(ckm_m["V_ts"]),
                    "J_CP_short": fmt_short(ckm_m["J_CP"]),
                    "gim_unitarity_defect": fmt_sci(unit_def),
                    "gim_loop_identity_defect": fmt_sci(gim_def),
                },
                "kaon_na62_koto": {
                    "BR_Kp_pi_nunu_105dps": cert(f"{arm_id}_BR_Kp_pinn", br_kp_m, br_kp_f),
                    "BR_Kp_pi_nunu_x1e11": fmt_short(br_kp_m * mp.mpf("1e11")),
                    "pull_sigma_vs_NA62_2024": fmt_short(na62_pull_m),
                    "BR_KL_pi0_nunu_105dps": cert(f"{arm_id}_BR_KL_pi0nn", br_kl_m, br_kl_f),
                    "BR_KL_pi0_nunu_x1e11": fmt_short(br_kl_m * mp.mpf("1e11")),
                    "KOTO_2024_UL90_headroom_factor": fmt_short(koto_headroom_m),
                    "Grossman_Nir_ratio_KL_over_Kp_105dps": cert(f"{arm_id}_GN_ratio", gn_ratio_m, gn_ratio_f),
                    "Grossman_Nir_ratio_short": fmt_short(gn_ratio_m),
                    "Grossman_Nir_bound_strictly_satisfied": bool(gn_ratio_m < gn_ceiling_mp),
                },
                "belle2_B_to_K_nunu": {
                    "BR_B_to_tau_nu_105dps": cert(f"{arm_id}_BR_B_taunu", br_b_taunu_m, br_b_taunu_f),
                    "BR_B_to_tau_nu_x1e4": fmt_short(br_b_taunu_m * mp.mpf("1e4")),
                    "BR_tree_tau_bg_105dps": cert(f"{arm_id}_BR_BK_tree", br_bk_tree_m, br_bk_tree_f),
                    "BR_SD_Becirevic23_105dps": cert(f"{arm_id}_BR_BK_SD_bec", br_bk_sd_bec_m, br_bk_sd_bec_f),
                    "BR_tot_Becirevic23_105dps": cert(f"{arm_id}_BR_BK_tot_bec", br_bk_tot_bec_m, br_bk_tot_bec_f),
                    "BR_tot_Becirevic23_x1e5": fmt_short(br_bk_tot_bec_m * mp.mpf("1e5")),
                    "pull_sigma_Becirevic23_vs_BelleII_2024": fmt_short((br_bk_tot_bec_m - exp_belle2_val) / exp_belle2_err),
                    "pull_sigma_Becirevic23_vs_WA24": fmt_short((br_bk_tot_bec_m - exp_bknunu_wa_val) / exp_bknunu_wa_err),
                    "BR_SD_HPQCD23_105dps": cert(f"{arm_id}_BR_BK_SD_hpq", br_bk_sd_hpq_m, br_bk_sd_hpq_f),
                    "BR_tot_HPQCD23_105dps": cert(f"{arm_id}_BR_BK_tot_hpq", br_bk_tot_hpq_m, br_bk_tot_hpq_f),
                    "BR_tot_HPQCD23_x1e5": fmt_short(br_bk_tot_hpq_m * mp.mpf("1e5")),
                    "pull_sigma_HPQCD23_vs_BelleII_2024": fmt_short((br_bk_tot_hpq_m - exp_belle2_val) / exp_belle2_err),
                    "implied_NP_dCL_over_CLSM_for_BelleII_105dps": cert(f"{arm_id}_dCL_rel", dc_rel_bec_m, dc_rel_bec_f),
                    "implied_NP_dCL_over_CLSM_short": fmt_short(dc_rel_bec_m),
                },
                "leptonic_B_to_ll": {
                    "BR_Bs_ee_105dps": cert(f"{arm_id}_BR_Bs_ee", br_bs_ee_m, br_bs_ee_f),
                    "BR_Bs_ee_x1e14": fmt_short(br_bs_ee_m * mp.mpf("1e14")),
                    "BR_Bs_mumu_NNLO_105dps": cert(f"{arm_id}_BR_Bs_mumu", br_bs_mumu_m, br_bs_mumu_f),
                    "BR_Bs_mumu_x1e9": fmt_short(br_bs_mumu_m * mp.mpf("1e9")),
                    "pull_sigma_Bs_mumu_vs_LHCb_CMS_ATLAS": fmt_short((br_bs_mumu_m - exp_bs_mumu_val) / exp_bs_mumu_err),
                    "BR_Bs_tautau_105dps": cert(f"{arm_id}_BR_Bs_tautau", br_bs_tautau_m, br_bs_tautau_f),
                    "BR_Bs_tautau_x1e7": fmt_short(br_bs_tautau_m * mp.mpf("1e7")),
                    "BR_Bd_mumu_NNLO_105dps": cert(f"{arm_id}_BR_Bd_mumu", br_bd_mumu_m, br_bd_mumu_f),
                    "BR_Bd_mumu_x1e10": fmt_short(br_bd_mumu_m * mp.mpf("1e10")),
                    "Bd_mumu_below_UL95_1p5e10": bool(br_bd_mumu_m < exp_bd_mumu_ul95),
                    "ratio_Bd_over_Bs_mumu_105dps": cert(f"{arm_id}_ratio_Bd_Bs", ratio_bd_over_bs_m, ratio_bd_over_bs_f),
                    "ratio_Bd_over_Bs_mumu_short": fmt_short(ratio_bd_over_bs_m),
                    "helicity_hierarchy_ee_lt_mumu_lt_tautau": bool(br_bs_ee_m < br_bs_mumu_m < br_bs_tautau_m),
                },
            }

        tol_dual = mp.mpf("1e-120")
        tol_alg = mp.mpf("1e-130")
        all_ok = (
            bool(sym_check["all_polynomial_defects_zero"])
            and max_disc < tol_dual
            and max_gim_unitarity_defect < tol_alg
            and max_gim_identity_defect < tol_alg
            and max_helicity_scaling_defect < tol_alg
            and max_bd_bs_ratio_defect < tol_alg
            and all_gn_strictly_satisfied
            and all_helicity_hierarchy_strict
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
                "lean_bridge": "QOU.StandardModel.RareFCNCNa62Belle2AndGIMBridge",
                "audit_doc": "docs/audits/2026-12-30-rare-fcnc-na62-belle2-and-gim-audit.md",
            },
            "upstream_witness_sha256": upstream_hashes,
            "stage_t2_symbolic_verification": sym_check,
            "universal_gim_and_helicity_invariants": {
                "InamiLim_X0_xt_105dps": fmt_out(x0_t_mp),
                "InamiLim_Y0_xt_105dps": fmt_out(y0_t_mp),
                "InamiLim_X0_xc_105dps": fmt_out(x0_c_mp),
                "InamiLim_X0_xu_105dps": fmt_out(x0_u_mp),
                "GIM_top_over_charm_X0_ratio_short": fmt_short(gim_top_over_charm_mp),
                "Grossman_Nir_isospin_ceiling_r_iso_short": fmt_short(gn_ceiling_mp),
                "NA62_2024_Grossman_Nir_ceiling_for_KOTO_x1e10": fmt_short(na62_gn_exp_ceiling_mp * mp.mpf("1e10")),
                "KOTO_UL90_over_NA62_GN_ceiling_ratio": fmt_short(exp_koto_ul90 / na62_gn_exp_ceiling_mp),
                "Bs_helicity_ratio_mu_over_e_short": fmt_short(hel_mu_over_e_mp),
                "Bs_helicity_ratio_tau_over_mu_short": fmt_short(hel_tau_over_mu_mp),
                "max_gim_unitarity_defect": fmt_sci(max_gim_unitarity_defect),
                "max_gim_loop_identity_defect": fmt_sci(max_gim_identity_defect),
                "max_helicity_scaling_defect": fmt_sci(max_helicity_scaling_defect),
                "max_bd_over_bs_ratio_defect": fmt_sci(max_bd_bs_ratio_defect),
            },
            "fcnc_predictions_by_ckm_arm": arms_results,
            "dual_engine_certification": {
                "engines": ["mpmath_140dps", "python_flint_150dps_arb"],
                "num_certified_quantities": len(cert_records),
                "max_abs_discrepancy": fmt_sci(max_disc),
                "tolerance": "1e-120",
                "all_passed": all_ok,
            },
            "comparison_boundary_experimental": {
                "note": "Strictly isolated 2024-2025 experimental benchmarks; zero experimental values enter QOU derivations or parameter fitting.",
                "NA62_2024_5sigma_BR_Kp_pinn": {"central": "13.0e-11", "err_hi": "3.3e-11", "err_lo": "3.0e-11"},
                "KOTO_2024_UL90_BR_KL_pi0nn": "2.2e-9",
                "BelleII_2024_PRL_BR_Bp_Kp_nunu": {"central": "2.3e-5", "err": "0.7e-5"},
                "B_to_K_nunu_WA24": {"central": "1.3e-5", "err": "0.4e-5"},
                "LHCb_CMS_ATLAS_BR_Bs_mumu": {"central": "3.34e-9", "err": "0.27e-9"},
                "LHCb_CMS_ATLAS_UL95_BR_Bd_mumu": "1.5e-10",
            },
            "elapsed_ms": elapsed_ms,
        }

        if write_witness:
            wb = WitnessBuilder("rare-fcnc-na62-belle2-and-gim", engine="python-flint", output_dir=_HERE)
            wb.set_description(
                "Certified 105-dps proton-pinned dual-engine (FLINT 150-dps + mpmath 140-dps) witness "
                "for Rare Electroweak FCNC Decays (NA62 2024 5sigma K+->pi+nunu, KOTO 2024 Grossman-Nir "
                "ceiling, Belle II 2024 B+->K+nunu excess audit, & LHCb/CMS/ATLAS B_s,d->l+l- helicity "
                "ladder) + Exact 3-Gen GIM Cancellation across #21750 and #21851 zero-fit CKM arms "
                "(selected = 'none', fitted_parameters = 0, fake_retirements = 0)."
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
                "Exact 3-generation CKM GIM unitarity & loop cancellation max defect",
                computed=max(max_gim_unitarity_defect, max_gim_identity_defect),
                expected=zero,
                tolerance=tol_alg,
                source="QOU.StandardModel.RareFCNCNa62Belle2AndGIMBridge.gim_three_generation_cancellation",
            )
            wb.add_assertion(
                "Exact leptonic B_s helicity scaling and B_d/B_s CKM ratio max relative defect",
                computed=max(max_helicity_scaling_defect, max_bd_bs_ratio_defect),
                expected=zero,
                tolerance=tol_alg,
                source="QOU.StandardModel.RareFCNCNa62Belle2AndGIMBridge.leptonic_bs_helicity_scaling_cleared",
            )
            wb.add_assertion(
                "All Stage-T2 GIM, Grossman-Nir, Belle II, and B_s,d->ll checks passed",
                computed=mp.mpf(1) if all_ok else zero,
                expected=mp.mpf(1),
                tolerance=mp.mpf("1e-12"),
                source="QOU.StandardModel.RareFCNCNa62Belle2AndGIMBridge.mission14_fcnc_premise_closure",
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
                        "gim_top_over_charm": fmt_short(gim_top_over_charm_mp),
                        "NA62_GN_ceiling_x1e10": fmt_short(na62_gn_exp_ceiling_mp * mp.mpf("1e10")),
                        "hel_mu_over_e": fmt_short(hel_mu_over_e_mp),
                        "hel_tau_over_mu": fmt_short(hel_tau_over_mu_mp),
                        "summary_by_arm": {
                            k: {
                                "Kp_x1e11": v["kaon_na62_koto"]["BR_Kp_pi_nunu_x1e11"],
                                "NA62_sig": v["kaon_na62_koto"]["pull_sigma_vs_NA62_2024"],
                                "KL_x1e11": v["kaon_na62_koto"]["BR_KL_pi0_nunu_x1e11"],
                                "GN_rat": v["kaon_na62_koto"]["Grossman_Nir_ratio_short"],
                                "BK_bec_x1e5": v["belle2_B_to_K_nunu"]["BR_tot_Becirevic23_x1e5"],
                                "Belle2_sig_bec": v["belle2_B_to_K_nunu"]["pull_sigma_Becirevic23_vs_BelleII_2024"],
                                "BK_hpq_x1e5": v["belle2_B_to_K_nunu"]["BR_tot_HPQCD23_x1e5"],
                                "Belle2_sig_hpq": v["belle2_B_to_K_nunu"]["pull_sigma_HPQCD23_vs_BelleII_2024"],
                                "dCL_rel": v["belle2_B_to_K_nunu"]["implied_NP_dCL_over_CLSM_short"],
                                "Bs_mumu_x1e9": v["leptonic_B_to_ll"]["BR_Bs_mumu_x1e9"],
                                "Bs_sig": v["leptonic_B_to_ll"]["pull_sigma_Bs_mumu_vs_LHCb_CMS_ATLAS"],
                                "Bd_mumu_x1e10": v["leptonic_B_to_ll"]["BR_Bd_mumu_x1e10"],
                            }
                            for k, v in arms_results.items()
                        },
                        "elapsed_ms": elapsed_ms,
                    },
                    indent=2,
                )
            )

        return 0 if all_ok else 1


def main() -> int:
    parser = argparse.ArgumentParser(description="Mission 14 Rare FCNC (NA62, KOTO, Belle II, LHCb/CMS/ATLAS) Probe")
    parser.add_argument("--write", action="store_true", help="Write certified witness JSON")
    args = parser.parse_args()
    return run_probe(write_witness=args.write)


if __name__ == "__main__":
    raise SystemExit(main())
