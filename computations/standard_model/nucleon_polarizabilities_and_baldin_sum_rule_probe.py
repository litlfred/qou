#!/usr/bin/env python3
"""Certified 105-dps Dual-Engine (FLINT 150-dps + mpmath 140-dps, Zero Quadrature) Probe:
Nucleon Electromagnetic Polarizabilities (alpha_E1, beta_M1), Baldin Sum Rule,
Forward/Backward Compton Separation, Chiral Pion-Cloud 10:1 Ratio, Delta(1232)
Paramagnetic-Diamagnetic Cancellation, & Forward Spin Polarizability gamma_0^p.

Companions:
  - Stage-T2 Lean 4 proof (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonPolarizabilitiesAndBaldinSumRuleBridge.lean`
  - Audit document (with literature & anti-fit accounting):
      `docs/audits/2026-12-30-nucleon-polarizabilities-and-baldin-sum-rule-audit.md`
  - Landed upstream QOU zero-fit witnesses (frozen inputs only):
      `computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json` (#21807)
      `computations/standard_model/nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json` (#21815)
      `computations/standard_model/chiral-weinberg-and-chromomagnetic-bridge.witness.json` (#21818)
      `computations/standard_model/pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json` (#21826)
      `computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json` (#21837)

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
    "radii_21815": _HERE / "nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json",
    "weinberg_21818": _HERE / "chiral-weinberg-and-chromomagnetic-bridge.witness.json",
    "axial_21826": _HERE / "pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json",
    "moments_21837": _HERE / "lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json",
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
    ae, bm, sf, sb = sp.symbols("alphaE betaM Sfwd Sbwd")
    def_fwd = sp.expand(2 * ae - (sf + sb) - ((ae + bm - sf) + (ae - bm - sb)))
    def_bwd = sp.expand(2 * bm - (sf - sb) - ((ae + bm - sf) - (ae - bm - sb)))

    piv, fpi, mpi, aem, ga, api, bpi = sp.symbols("piVal fpi mpi alphaEM gA alphaPi betaPi")
    ha = 96 * piv * fpi ** 2 * mpi * api - 5 * aem * ga ** 2
    hb = 192 * piv * fpi ** 2 * mpi * bpi - aem * ga ** 2
    def_10to1 = sp.expand(192 * piv * fpi ** 2 * mpi * (api - 10 * bpi) - (2 * ha - 10 * hb))

    c = sp.Symbol("c")
    ic = (ae + bm) * (1 + c) ** 2 + (ae - bm) * (1 - c) ** 2
    def_compton_c = sp.expand(ic - (2 * ae * (1 + c ** 2) + 4 * bm * c))
    def_compton_fwd = sp.expand(ic.subs(c, 1) - 4 * (ae + bm))
    def_compton_bwd = sp.expand(ic.subs(c, -1) - 4 * (ae - bm))
    def_compton_90 = sp.expand(ic.subs(c, 0) - 2 * ae)

    dm, bd, g0p, g0d, g0 = sp.symbols("DeltaM betaDelta gamma0Pi gamma0Delta gamma0")
    def_g0 = sp.expand(dm * (g0 - g0p) + bd - (dm * (g0 - g0p - g0d) + (dm * g0d + bd)))

    defects = {
        "baldin_forward_inversion": str(def_fwd),
        "baldin_backward_inversion": str(def_bwd),
        "bkm_chiral_ten_to_one_cleared": str(def_10to1),
        "compton_angular_identity": str(def_compton_c),
        "compton_forward_c1": str(def_compton_fwd),
        "compton_backward_cm1": str(def_compton_bwd),
        "compton_orthogonal_c0": str(def_compton_90),
        "forward_spin_polarizability_delta_cleared": str(def_g0),
    }
    return {"all_polynomial_defects_zero": all(v == "0" for v in defects.values()), "defects": defects}


def run_probe(write_witness: bool) -> int:
    t0 = time.perf_counter()
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        raw_21807 = json.loads(UPSTREAM_FILES["goldstone_21807"].read_text())["data"]
        raw_21815 = json.loads(UPSTREAM_FILES["radii_21815"].read_text())["data"]
        raw_21818 = json.loads(UPSTREAM_FILES["weinberg_21818"].read_text())["data"]
        raw_21826 = json.loads(UPSTREAM_FILES["axial_21826"].read_text())["data"]
        raw_21837 = json.loads(UPSTREAM_FILES["moments_21837"].read_text())["data"]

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

        # Core QOU proton-anchored inputs from #21807, #21815, #21818, #21826, #21837
        q0_str = raw_21837["q0_85dps"]
        q0_mp, q0_fl = mp.mpf(q0_str), flint.arb(q0_str)
        cert("q0_proton_anchor", q0_mp, q0_fl)

        alpha_inv_str = raw_21837["alpha0_inv_FormC_85dps"]
        alpha_mp, alpha_fl = mp.mpf(1) / mp.mpf(alpha_inv_str), flint.arb(1) / flint.arb(alpha_inv_str)
        cert("alpha_em_QOU_21837", alpha_mp, alpha_fl)

        # Exact CODATA hbar*c = 197.3269804 MeV*fm (exact SI definition)
        hc_mp, hc_fl = mp.mpf("197.3269804"), flint.arb("197.3269804")
        conv3_mp, conv3_fl = mp.mpf("1e4") * (hc_mp ** 3), flint.arb("1e4") * (hc_fl ** 3)  # MeV^-3 -> 10^-4 fm^3
        conv4_mp, conv4_fl = mp.mpf("1e4") * (hc_mp ** 4), flint.arb("1e4") * (hc_fl ** 4)  # MeV^-4 -> 10^-4 fm^4

        sc15 = raw_21815["qou_upstream_scales_MeV"]
        mp_mev_mp, mp_mev_fl = mp.mpf(sc15["m_p_85dps"]), flint.arb(sc15["m_p_85dps"])
        mn_mev_mp, mn_mev_fl = mp.mpf(sc15["m_n_85dps"]), flint.arb(sc15["m_n_85dps"])
        m_nuc_mp, m_nuc_fl = (mp_mev_mp + mn_mev_mp) / 2, (mp_mev_fl + mn_mev_fl) / 2
        fpi_mp, fpi_fl = mp.mpf(sc15["f_pi_hbar_q0_Mp_85dps"]), flint.arb(sc15["f_pi_hbar_q0_Mp_85dps"])
        mrho_mp, mrho_fl = mp.mpf(raw_21818["pillar1_weinberg_chiral_partners_85dps"]["m_rho_koszul_MeV_85dps"]), flint.arb(raw_21818["pillar1_weinberg_chiral_partners_85dps"]["m_rho_koszul_MeV_85dps"])

        in07 = raw_21807["pillar1_su3_goldstone_cloud"]["qou_inputs_MeV"]
        mpi_mp, mpi_fl = mp.mpf(in07["m_pi_85dps"]), flint.arb(in07["m_pi_85dps"])

        # Proton charge radius from #21815 bag-free Weinberg chiral VMD
        r_ep_fm_str = raw_21815["bag_free_chiral_vmd_arms"][0]["r_E_p_fm_85dps"]
        r_ep_fm_mp, r_ep_fm_fl = mp.mpf(r_ep_fm_str), flint.arb(r_ep_fm_str)
        cert("r_E_p_QOU_21815_fm", r_ep_fm_mp, r_ep_fm_fl)

        # Delta(1232) - N mass splittings from #21807
        arms07 = {a["arm_id"]: a for a in raw_21807["pillar1_su3_goldstone_cloud"]["arms"]}
        dm_tripole_mp = mp.mpf(arms07["static_tripole_MN_over_3"]["masses"]["Delta"]["pred_MeV_85dps"]) - mp.mpf(
            arms07["static_tripole_MN_over_3"]["masses"]["N"]["pred_MeV_85dps"]
        )
        dm_tripole_fl = flint.arb(arms07["static_tripole_MN_over_3"]["masses"]["Delta"]["pred_MeV_85dps"]) - flint.arb(
            arms07["static_tripole_MN_over_3"]["masses"]["N"]["pred_MeV_85dps"]
        )
        dm_bare_mp = mp.mpf(in07["Delta_dec_6AB_85dps"])
        dm_bare_fl = flint.arb(in07["Delta_dec_6AB_85dps"])
        cert("Delta_N_splitting_21807_tripole_MeV", dm_tripole_mp, dm_tripole_fl)
        cert("Delta_N_splitting_21807_bare_MeV", dm_bare_mp, dm_bare_fl)

        # Axial couplings g_A from #21826 (D0 bare, D1 self-dual Koszul, D3 PCAC a1)
        ga_arms_26 = raw_21826["part1_native_pion_and_a1_axial_dressing"]["dressing_arms"]
        ga_specs = [
            ("D3_pcac_a1_W5_linear", ga_arms_26["D3_pcac_a1_W5_linear"]["g_A"]),
            ("D1_self_dual_koszul_linear", ga_arms_26["D1_self_dual_koszul_linear"]["g_A"]),
            ("D0_bare_tier1_K3", ga_arms_26["D0_bare_tier1_K3"]["g_A"]),
        ]

        # Nucleon magnetic moments from #21837 (N3 bag-free + pion cloud, N0 static SU(6))
        mag37 = raw_21837["pillar2_individual_nucleon_magnetic_moments"]["arms"]
        mup_n3_mp, mup_n3_fl = mp.mpf(mag37["N3_BagFree_Uqsl2_K1_plus_Z2ND_R4"]["mu_p_nm_85dps"]), flint.arb(
            mag37["N3_BagFree_Uqsl2_K1_plus_Z2ND_R4"]["mu_p_nm_85dps"]
        )
        mun_n3_mp, mun_n3_fl = mp.mpf(mag37["N3_BagFree_Uqsl2_K1_plus_Z2ND_R4"]["mu_n_nm_85dps"]), flint.arb(
            mag37["N3_BagFree_Uqsl2_K1_plus_Z2ND_R4"]["mu_n_nm_85dps"]
        )
        mu_v_n3_mp, mu_v_n3_fl = (mup_n3_mp - mun_n3_mp) / 2, (mup_n3_fl - mun_n3_fl) / 2
        # SU(6) N->Delta transition magnetic moment scaling: mu_{NDelta} = (4*sqrt(2)/5) * mu_v
        mu_nd_qou_mp = (4 * mp.sqrt(2) / 5) * mu_v_n3_mp
        mu_nd_qou_fl = (4 * flint.arb(2).sqrt() / 5) * mu_v_n3_fl
        mu_nd_su6_mp = 2 * mp.sqrt(2)
        mu_nd_su6_fl = 2 * flint.arb(2).sqrt()
        cert("mu_NDelta_QOU_21837_N3_muN", mu_nd_qou_mp, mu_nd_qou_fl)
        cert("mu_NDelta_SU6_static_2sqrt2_muN", mu_nd_su6_mp, mu_nd_su6_fl)

        # Isolated PDG 2024 / MAMI / HIgS experimental benchmarks (10^-4 fm^3 & 10^-4 fm^4)
        exp_ap, exp_ap_err = mp.mpf("11.2"), mp.mpf("0.4")
        exp_bp, exp_bp_err = mp.mpf("2.5"), mp.mpf("0.4")
        exp_an, exp_an_err = mp.mpf("11.8"), mp.mpf("1.1")
        exp_bn, exp_bn_err = mp.mpf("3.7"), mp.mpf("1.2")
        exp_bal_p, exp_bal_p_err = mp.mpf("13.8"), mp.mpf("0.4")
        exp_bal_n, exp_bal_n_err = mp.mpf("15.2"), mp.mpf("0.4")
        exp_g0_p, exp_g0_p_err = mp.mpf("-0.929"), mp.mpf("0.105")
        exp_bn_minus_bp = exp_bn - exp_bp
        exp_bn_minus_bp_err = mp.sqrt(exp_bn_err ** 2 + exp_bp_err ** 2)
        exp_bal_diff = exp_bal_n - exp_bal_p
        exp_bal_diff_err = mp.sqrt(exp_bal_n_err ** 2 + exp_bal_p_err ** 2)

        # =====================================================================
        # PILLAR 1: BKM O(p^3) Pion-Cloud 10:1 Polarizabilities & Baldin Lock
        # =====================================================================
        bkm_by_ga = {}
        max_ten_to_one_res = mp.mpf(0)
        for ga_id, ga_s in ga_specs:
            ga_m, ga_f = mp.mpf(ga_s), flint.arb(ga_s)
            alpha_pi_m = (5 * alpha_mp * ga_m ** 2) / (96 * mp.pi * fpi_mp ** 2 * mpi_mp) * conv3_mp
            alpha_pi_f = (5 * alpha_fl * ga_f ** 2) / (96 * flint.arb.pi() * fpi_fl ** 2 * mpi_fl) * conv3_fl
            beta_pi_m = (alpha_mp * ga_m ** 2) / (192 * mp.pi * fpi_mp ** 2 * mpi_mp) * conv3_mp
            beta_pi_f = (alpha_fl * ga_f ** 2) / (192 * flint.arb.pi() * fpi_fl ** 2 * mpi_fl) * conv3_fl
            bal_pi_m, bal_pi_f = alpha_pi_m + beta_pi_m, alpha_pi_f + beta_pi_f
            bwd_pi_m, bwd_pi_f = alpha_pi_m - beta_pi_m, alpha_pi_f - beta_pi_f
            g0_pi_m = (alpha_mp * ga_m ** 2) / (24 * (mp.pi ** 2) * (fpi_mp ** 2) * (mpi_mp ** 2)) * conv4_mp
            g0_pi_f = (alpha_fl * ga_f ** 2) / (24 * (flint.arb.pi() ** 2) * (fpi_fl ** 2) * (mpi_fl ** 2)) * conv4_fl

            ratio_10_res = abs(alpha_pi_m / beta_pi_m - 10)
            if ratio_10_res > max_ten_to_one_res:
                max_ten_to_one_res = ratio_10_res

            bkm_by_ga[ga_id] = {
                "g_A_85dps": ga_s,
                "alpha_E1_pi_105dps": cert(f"bkm_{ga_id}_alpha_pi", alpha_pi_m, alpha_pi_f),
                "alpha_E1_pi_short": fmt_short(alpha_pi_m),
                "beta_M1_pi_105dps": cert(f"bkm_{ga_id}_beta_pi", beta_pi_m, beta_pi_f),
                "beta_M1_pi_short": fmt_short(beta_pi_m),
                "ratio_alpha_over_beta_minus_10": fmt_sci(ratio_10_res),
                "Baldin_sum_pi_105dps": cert(f"bkm_{ga_id}_baldin_pi", bal_pi_m, bal_pi_f),
                "Baldin_sum_pi_short": fmt_short(bal_pi_m),
                "Baldin_pi_pull_vs_PDG_p_sigma": fmt_short((bal_pi_m - exp_bal_p) / exp_bal_p_err),
                "backward_diff_pi_105dps": cert(f"bkm_{ga_id}_bwd_pi", bwd_pi_m, bwd_pi_f),
                "gamma0_pi_105dps": cert(f"bkm_{ga_id}_gamma0_pi", g0_pi_m, g0_pi_f),
                "gamma0_pi_short": fmt_short(g0_pi_m),
            }

        # =====================================================================
        # PILLAR 2: Langevin Quark-Core Diamagnetism & Delta(1232) Paramagnetism
        # =====================================================================
        # Exact Langevin core diamagnetism: beta_dia^N = -(alpha * <r_E^2>_p / (2 M_N / hbar*c)) * sum(Q_i^2)
        # sum(Q_i^2)_p = 1, sum(Q_i^2)_n = 2/3 (exact 3:2 ratio!)
        beta_dia_p_mp = -(alpha_mp * (r_ep_fm_mp ** 2)) / (2 * mp_mev_mp / hc_mp) * mp.mpf("1e4")
        beta_dia_p_fl = -(alpha_fl * (r_ep_fm_fl ** 2)) / (2 * mp_mev_fl / hc_fl) * flint.arb("1e4")
        beta_dia_n_mp = (mp.mpf(2) / 3) * beta_dia_p_mp
        beta_dia_n_fl = (flint.arb(2) / 3) * beta_dia_p_fl
        isospin_diff_mp = beta_dia_n_mp - beta_dia_p_mp
        isospin_diff_fl = beta_dia_n_fl - beta_dia_p_fl

        cert("beta_dia_core_proton", beta_dia_p_mp, beta_dia_p_fl)
        cert("beta_dia_core_neutron", beta_dia_n_mp, beta_dia_n_fl)
        cert("isospin_split_beta_n_minus_beta_p", isospin_diff_mp, isospin_diff_fl)

        # Reference BKM D3 pion cloud
        ga_d3_mp, ga_d3_fl = mp.mpf(ga_arms_26["D3_pcac_a1_W5_linear"]["g_A"]), flint.arb(
            ga_arms_26["D3_pcac_a1_W5_linear"]["g_A"]
        )
        alpha_pi_d3_mp = (5 * alpha_mp * ga_d3_mp ** 2) / (96 * mp.pi * fpi_mp ** 2 * mpi_mp) * conv3_mp
        alpha_pi_d3_fl = (5 * alpha_fl * ga_d3_fl ** 2) / (96 * flint.arb.pi() * fpi_fl ** 2 * mpi_fl) * conv3_fl
        beta_pi_d3_mp, beta_pi_d3_fl = alpha_pi_d3_mp / 10, alpha_pi_d3_fl / 10
        g0_pi_d3_mp = (alpha_mp * ga_d3_mp ** 2) / (24 * (mp.pi ** 2) * (fpi_mp ** 2) * (mpi_mp ** 2)) * conv4_mp
        g0_pi_d3_fl = (alpha_fl * ga_d3_fl ** 2) / (24 * (flint.arb.pi() ** 2) * (fpi_fl ** 2) * (mpi_fl ** 2)) * conv4_fl

        delta_arms = [
            ("QOU_21837_N3_muND_and_21807_tripole_dM", mu_nd_qou_mp, mu_nd_qou_fl, dm_tripole_mp, dm_tripole_fl),
            ("SU6_static_2sqrt2_and_21807_tripole_dM", mu_nd_su6_mp, mu_nd_su6_fl, dm_tripole_mp, dm_tripole_fl),
            ("QOU_21837_N3_muND_and_21807_bare_dM", mu_nd_qou_mp, mu_nd_qou_fl, dm_bare_mp, dm_bare_fl),
        ]

        full_nucleon_by_delta_arm = {}
        max_baldin_inv_res = mp.mpf(0)
        max_compton_res = mp.mpf(0)
        all_gamma0_negative = True
        all_beta_lt_alpha = True

        for d_id, mu_m, mu_f, dm_m, dm_f in delta_arms:
            beta_d_m = (alpha_mp * mu_m ** 2) / (2 * m_nuc_mp ** 2 * dm_m) * conv3_mp
            beta_d_f = (alpha_fl * mu_f ** 2) / (2 * m_nuc_fl ** 2 * dm_f) * conv3_fl

            # Total zero-fit proton & neutron polarizabilities (pion cloud + Delta pole + Langevin core)
            ap_m, ap_f = alpha_pi_d3_mp, alpha_pi_d3_fl
            an_m, an_f = alpha_pi_d3_mp, alpha_pi_d3_fl
            bp_m = beta_pi_d3_mp + beta_d_m + beta_dia_p_mp
            bp_f = beta_pi_d3_fl + beta_d_f + beta_dia_p_fl
            bn_m = beta_pi_d3_mp + beta_d_m + beta_dia_n_mp
            bn_f = beta_pi_d3_fl + beta_d_f + beta_dia_n_fl

            bal_p_m, bal_p_f = ap_m + bp_m, ap_f + bp_f
            bwd_p_m, bwd_p_f = ap_m - bp_m, ap_f - bp_f
            bal_n_m, bal_n_f = an_m + bn_m, an_f + bn_f
            bwd_n_m, bwd_n_f = an_m - bn_m, an_f - bn_f

            # Check Lean §1 & §3 identities numerically
            inv_res = max(abs(2 * ap_m - (bal_p_m + bwd_p_m)), abs(2 * bp_m - (bal_p_m - bwd_p_m)))
            if inv_res > max_baldin_inv_res:
                max_baldin_inv_res = inv_res
            c_test = mp.mpf(1) / 2
            ic_lhs = (ap_m + bp_m) * (1 + c_test) ** 2 + (ap_m - bp_m) * (1 - c_test) ** 2
            ic_rhs = 2 * ap_m * (1 + c_test ** 2) + 4 * bp_m * c_test
            comp_res = abs(ic_lhs - ic_rhs)
            if comp_res > max_compton_res:
                max_compton_res = comp_res

            # Forward spin polarizability gamma_0 = gamma_0^(pi) - beta_Delta / (Delta_M / hbar*c)
            g0_d_m = -beta_d_m / (dm_m / hc_mp)
            g0_d_f = -beta_d_f / (dm_f / hc_fl)
            g0_tot_m, g0_tot_f = g0_pi_d3_mp + g0_d_m, g0_pi_d3_fl + g0_d_f
            if not (g0_tot_m < 0):
                all_gamma0_negative = False
            if not (0 < bp_m < ap_m and 0 < bn_m < an_m and bp_m < bn_m):
                all_beta_lt_alpha = False

            full_nucleon_by_delta_arm[d_id] = {
                "beta_M1_Delta_pole_105dps": cert(f"{d_id}_beta_Delta", beta_d_m, beta_d_f),
                "beta_M1_Delta_pole_short": fmt_short(beta_d_m),
                "proton": {
                    "alpha_E1_p_105dps": cert(f"{d_id}_alpha_p", ap_m, ap_f),
                    "alpha_E1_p_short": fmt_short(ap_m),
                    "beta_M1_p_105dps": cert(f"{d_id}_beta_p", bp_m, bp_f),
                    "beta_M1_p_short": fmt_short(bp_m),
                    "Baldin_sum_p_105dps": cert(f"{d_id}_baldin_p", bal_p_m, bal_p_f),
                    "Baldin_sum_p_short": fmt_short(bal_p_m),
                    "backward_diff_p_105dps": cert(f"{d_id}_bwd_p", bwd_p_m, bwd_p_f),
                    "backward_diff_p_short": fmt_short(bwd_p_m),
                    "pull_sigma_alpha_p_vs_PDG24": fmt_short((ap_m - exp_ap) / exp_ap_err),
                    "pull_sigma_beta_p_vs_PDG24": fmt_short((bp_m - exp_bp) / exp_bp_err),
                    "pull_sigma_Baldin_p_vs_PDG24": fmt_short((bal_p_m - exp_bal_p) / exp_bal_p_err),
                },
                "neutron": {
                    "alpha_E1_n_105dps": cert(f"{d_id}_alpha_n", an_m, an_f),
                    "alpha_E1_n_short": fmt_short(an_m),
                    "beta_M1_n_105dps": cert(f"{d_id}_beta_n", bn_m, bn_f),
                    "beta_M1_n_short": fmt_short(bn_m),
                    "Baldin_sum_n_105dps": cert(f"{d_id}_baldin_n", bal_n_m, bal_n_f),
                    "Baldin_sum_n_short": fmt_short(bal_n_m),
                    "backward_diff_n_105dps": cert(f"{d_id}_bwd_n", bwd_n_m, bwd_n_f),
                    "backward_diff_n_short": fmt_short(bwd_n_m),
                    "pull_sigma_alpha_n_vs_PDG24": fmt_short((an_m - exp_an) / exp_an_err),
                    "pull_sigma_beta_n_vs_PDG24": fmt_short((bn_m - exp_bn) / exp_bn_err),
                },
                "forward_spin_polarizability_gamma0_p": {
                    "gamma0_pi_short": fmt_short(g0_pi_d3_mp),
                    "gamma0_Delta_105dps": cert(f"{d_id}_gamma0_D", g0_d_m, g0_d_f),
                    "gamma0_Delta_short": fmt_short(g0_d_m),
                    "gamma0_total_105dps": cert(f"{d_id}_gamma0_tot", g0_tot_m, g0_tot_f),
                    "gamma0_total_short": fmt_short(g0_tot_m),
                    "sign_flipped_negative": bool(g0_tot_m < 0),
                    "pull_sigma_vs_MAMI": fmt_short((g0_tot_m - exp_g0_p) / exp_g0_p_err),
                },
            }

        tol_dual = mp.mpf("1e-120")
        tol_alg = mp.mpf("1e-130")
        all_ok = (
            bool(sym_check["all_polynomial_defects_zero"])
            and max_disc < tol_dual
            and max_ten_to_one_res < tol_alg
            and max_baldin_inv_res < tol_alg
            and max_compton_res < tol_alg
            and all_gamma0_negative
            and all_beta_lt_alpha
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
                "lean_bridge": "QOU.StandardModel.NucleonPolarizabilitiesAndBaldinSumRuleBridge",
                "audit_doc": "docs/audits/2026-12-30-nucleon-polarizabilities-and-baldin-sum-rule-audit.md",
            },
            "upstream_witness_sha256": upstream_hashes,
            "upstream_qou_inputs_summary": {
                "alpha_inv_21837": alpha_inv_str[:25],
                "f_pi_MeV_21815": sc15["f_pi_hbar_q0_Mp_85dps"][:25],
                "m_pi_MeV_21807": in07["m_pi_85dps"],
                "m_p_MeV_21815": sc15["m_p_85dps"],
                "m_n_MeV_21815": sc15["m_n_85dps"],
                "m_rho_MeV_21818": fmt_short(mrho_mp),
                "r_E_p_fm_21815": fmt_short(r_ep_fm_mp),
                "Delta_M_tripole_MeV_21807": fmt_short(dm_tripole_mp),
                "mu_NDelta_QOU_N3_muN": fmt_short(mu_nd_qou_mp),
            },
            "stage_t2_symbolic_verification": sym_check,
            "pillar1_bkm_chiral_pion_cloud_10to1": {
                "max_ten_to_one_residual": fmt_sci(max_ten_to_one_res),
                "by_gA_arm": bkm_by_ga,
            },
            "pillar2_langevin_diamagnetic_core_and_isospin_split": {
                "beta_dia_p_105dps": fmt_out(beta_dia_p_mp),
                "beta_dia_p_short": fmt_short(beta_dia_p_mp),
                "beta_dia_n_105dps": fmt_out(beta_dia_n_mp),
                "beta_dia_n_short": fmt_short(beta_dia_n_mp),
                "exact_p_over_n_charge_sq_ratio": "3/2",
                "predicted_beta_n_minus_beta_p_short": fmt_short(isospin_diff_mp),
                "pull_sigma_beta_n_minus_beta_p_vs_PDG24": fmt_short((isospin_diff_mp - exp_bn_minus_bp) / exp_bn_minus_bp_err),
                "pull_sigma_Baldin_n_minus_p_vs_PDG24": fmt_short((isospin_diff_mp - exp_bal_diff) / exp_bal_diff_err),
            },
            "pillar3_delta1232_paramagnetic_cancellation_and_gamma0": {
                "max_baldin_inversion_residual": fmt_sci(max_baldin_inv_res),
                "max_compton_angular_residual": fmt_sci(max_compton_res),
                "all_gamma0_negative": all_gamma0_negative,
                "all_beta_lt_alpha_and_p_lt_n": all_beta_lt_alpha,
                "by_delta_arm": full_nucleon_by_delta_arm,
            },
            "dual_engine_certification": {
                "engines": ["mpmath_140dps", "python_flint_150dps_arb"],
                "num_certified_quantities": len(cert_records),
                "max_abs_discrepancy": fmt_sci(max_disc),
                "tolerance": "1e-120",
                "all_passed": all_ok,
            },
            "comparison_boundary_experimental": {
                "note": "Strictly isolated PDG 2024 / MAMI / HIgS comparison benchmarks; zero experimental values enter QOU derivations or parameter fitting.",
                "units_polarizabilities": "10^-4 fm^3",
                "units_gamma0": "10^-4 fm^4",
                "alpha_E1_p": {"central": "11.2", "err": "0.4"},
                "beta_M1_p": {"central": "2.5", "err": "0.4"},
                "alpha_E1_n": {"central": "11.8", "err": "1.1"},
                "beta_M1_n": {"central": "3.7", "err": "1.2"},
                "Baldin_p": {"central": "13.8", "err": "0.4"},
                "Baldin_n": {"central": "15.2", "err": "0.4"},
                "gamma0_p_MAMI": {"central": "-0.929", "err": "0.105"},
            },
            "elapsed_ms": elapsed_ms,
        }

        if write_witness:
            wb = WitnessBuilder("nucleon-polarizabilities-and-baldin-sum-rule", engine="python-flint", output_dir=_HERE)
            wb.set_description(
                "Certified 105-dps proton-pinned dual-engine (FLINT 150-dps + mpmath 140-dps, 0 quadrature) "
                "witness for Nucleon Electromagnetic Polarizabilities (alpha_E1, beta_M1), Baldin Sum Rule, "
                "Forward/Backward Compton Separation, Chiral 10:1 Pion-Cloud Ratio, Delta(1232) Paramagnetic-"
                "Diamagnetic Cancellation, & Forward Spin Polarizability gamma_0^p across #21807/#21815/#21818/"
                "#21826/#21837 (selected = 'none', fitted_parameters = 0, fake_retirements = 0)."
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
                "Exact BKM 10:1 chiral pion-cloud ratio residual |alpha_pi/beta_pi - 10|",
                computed=max_ten_to_one_res,
                expected=zero,
                tolerance=tol_alg,
                source="QOU.StandardModel.NucleonPolarizabilitiesAndBaldinSumRuleBridge.bkm_chiral_ten_to_one_pion_ratio",
            )
            wb.add_assertion(
                "Baldin forward/backward inversion & Compton angular separation max residual",
                computed=max(max_baldin_inv_res, max_compton_res),
                expected=zero,
                tolerance=tol_alg,
                source="QOU.StandardModel.NucleonPolarizabilitiesAndBaldinSumRuleBridge.compton_low_energy_angular_separation",
            )
            wb.add_assertion(
                "All Stage-T2 Baldin, 10:1 chiral, paramagnetic-diamagnetic, and gamma_0 < 0 checks passed",
                computed=mp.mpf(1) if all_ok else zero,
                expected=mp.mpf(1),
                tolerance=mp.mpf("1e-12"),
                source="QOU.StandardModel.NucleonPolarizabilitiesAndBaldinSumRuleBridge.mission16_polarizability_premise_closure",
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
                        "BKM_D3_alpha_pi": bkm_by_ga["D3_pcac_a1_W5_linear"]["alpha_E1_pi_short"],
                        "BKM_D3_beta_pi": bkm_by_ga["D3_pcac_a1_W5_linear"]["beta_M1_pi_short"],
                        "BKM_D3_Baldin": bkm_by_ga["D3_pcac_a1_W5_linear"]["Baldin_sum_pi_short"],
                        "BKM_D3_Baldin_pull": bkm_by_ga["D3_pcac_a1_W5_linear"]["Baldin_pi_pull_vs_PDG_p_sigma"],
                        "Langevin_isospin_split": fmt_short(isospin_diff_mp),
                        "Langevin_beta_diff_pull": fmt_short((isospin_diff_mp - exp_bn_minus_bp) / exp_bn_minus_bp_err),
                        "Langevin_Baldin_diff_pull": fmt_short((isospin_diff_mp - exp_bal_diff) / exp_bal_diff_err),
                        "N3_beta_p": full_nucleon_by_delta_arm["QOU_21837_N3_muND_and_21807_tripole_dM"]["proton"]["beta_M1_p_short"],
                        "N3_beta_n": full_nucleon_by_delta_arm["QOU_21837_N3_muND_and_21807_tripole_dM"]["neutron"]["beta_M1_n_short"],
                        "N3_gamma0_p": full_nucleon_by_delta_arm["QOU_21837_N3_muND_and_21807_tripole_dM"]["forward_spin_polarizability_gamma0_p"]["gamma0_total_short"],
                        "SU6_gamma0_p": full_nucleon_by_delta_arm["SU6_static_2sqrt2_and_21807_tripole_dM"]["forward_spin_polarizability_gamma0_p"]["gamma0_total_short"],
                        "elapsed_ms": elapsed_ms,
                    },
                    indent=2,
                )
            )

        return 0 if all_ok else 1


def main() -> int:
    parser = argparse.ArgumentParser(description="Mission 16 Nucleon Polarizabilities & Baldin Sum Rule Probe")
    parser.add_argument("--write", action="store_true", help="Write certified witness JSON")
    args = parser.parse_args()
    return run_probe(write_witness=args.write)


if __name__ == "__main__":
    raise SystemExit(main())
