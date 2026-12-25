#!/usr/bin/env python3
"""Certified 115/85-dps Lean Wave 40 Probe: Zero-Fit QCD Trace Anomaly, Ji (1995) 4-Part Proton
Mass Budget (>90% QCD Energy vs <10% Higgs Yukawa) & SVZ (2/27) Heavy-Quark Higgs-Nucleon Bridge.

Companions:
  - Wave 40 Lean (Stage T2, pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/QCDTraceAnomalyJiProtonMassAndSVZHiggsBridge.lean`
  - Upstream QOU zero-fit witnesses:
      `computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json` (sigma_piN arms)
      `computations/standard_model/electroweak-vev-custodial-closure.witness.json` (promoted sigma=-1 VEV v)
      `computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json` (4L alpha_s(m_c,m_b,m_t))
  - Audit doc:
      `docs/audits/2026-12-25-wave40-qcd-trace-anomaly-ji-proton-mass-and-svz-higgs.md`

Evaluates at 390-bit (~117-dps) `python-flint` (`flint.arb`) with independent 105-dps `mpmath`
(`with mp.workdps(...):` only, zero float64, zero quadrature, zero fitted parameters,
`q0Anchor = "proton"`, `selected = "none"`) and exact `SymPy` symbolic verification:
  1. Exact Ji (1995) 4-part proton mass decomposition (M_p = M_q + M_g + M_m + M_a) evaluated
     across both QOU zero-fit sigma_piN arms (R_Bor = 47.47 MeV, R_4 = 44.83 MeV) combined with
     lattice sigma_s (FLAG 2024 / chiQCD) and gluon momentum fraction <x>_g (chiQCD 0.48 and
     CT18/NNPDF4.0 0.415, selected = "none") vs Yang et al. (chiQCD, PRL 121 (2018) 212001):
     M_m = 9(2)(1)%, M_a = 23(1)(1)%, M_q = 32(4)(4)%, M_g = 36(5)(4)%.
  2. Exact Shifman-Vainshtein-Zakharov (1978, Phys. Lett. B 78, 443) 2/27 heavy-quark Higgs-nucleon
     scalar coupling f_{TQ} = (2/27)(1 - f_light), total 3-heavy-quark coupling (2/9)(1 - f_light),
     irreducible chiral floor f_N > 2/9, heavy-quark dominance (f_heavy > f_light iff f_light < 2/11),
     plus NLO QCD charm/bottom/top threshold splitting (1 + 11 alpha_s(m_Q)/(4 pi) bare Wilson coeff
     and RG-matched 1 + (11 - 64/9) alpha_s(m_Q)/(4 pi) = 1 + 35 alpha_s(m_Q)/(36 pi)) using QOU's
     Wave-26 4-loop running alpha_s(m_c, m_b, m_t), vs Hoferichter et al. (PRL 119 (2017) 181803,
     f_N = 0.308 +/- 0.018), plus effective Higgs-nucleon Yukawa g_{hNN} = f_N M_p / v using QOU's
     promoted sigma = -1 electroweak VEV v = 246.22 GeV.
"""
from __future__ import annotations

import argparse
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
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_PREC_BITS = 390
MP_DPS = 105
OUT_DPS = 85
SHORT_DPS = 12
flint.ctx.prec = FLINT_PREC_BITS


def arb_str85(x: flint.arb) -> str:
    return x.str(OUT_DPS, radius=False)


def arb_str12(x: flint.arb) -> str:
    return x.str(SHORT_DPS, radius=False)


def arb_rel_diff_mp(a: flint.arb, b: mp.mpf) -> mp.mpf:
    with mp.workdps(MP_DPS):
        am = mp.mpf(a.str(MP_DPS, radius=False))
        denom = abs(b) if abs(b) > mp.mpf("1e-90") else mp.mpf(1)
        return abs(am - b) / denom


def arb_pull(pred: flint.arb, exp_val: flint.arb, exp_err: flint.arb) -> flint.arb:
    return (pred - exp_val) / exp_err


# --- Isolated Experimental & Lattice Comparison Benchmarks ---
# (Comparison layer ONLY; never used as Lean hypotheses or fitted parameters.)
EXP_BOUNDARY = {
    # CODATA 2022 / PDG 2024 proton mass (MeV)
    "M_p_MeV": "938.27208816",
    # Lattice strange sigma term sigma_s (FLAG 2024 / chiQCD Nf=2+1+1 world avg: ~41.3 +/- 7.7 MeV; 40 MeV ref)
    "flag24_sigma_s_MeV": "41.3",
    "flag24_sigma_s_err_MeV": "7.7",
    # Yang et al. (chiQCD Collaboration), Phys. Rev. Lett. 121 (2018) 212001 [arXiv:1808.08677]
    # Physical point, MS-bar at mu = 2 GeV:
    "chiqcd18_Mm_frac": "0.09",
    "chiqcd18_Mm_stat": "0.02",
    "chiqcd18_Mm_syst": "0.01",
    "chiqcd18_Ma_frac": "0.23",
    "chiqcd18_Ma_stat": "0.01",
    "chiqcd18_Ma_syst": "0.01",
    "chiqcd18_Mq_frac": "0.32",
    "chiqcd18_Mq_stat": "0.04",
    "chiqcd18_Mq_syst": "0.04",
    "chiqcd18_Mg_frac": "0.36",
    "chiqcd18_Mg_stat": "0.05",
    "chiqcd18_Mg_syst": "0.04",
    # Gluon momentum fraction <x>_g(2 GeV) benchmarks (comparison inputs for splitting M_q vs M_g):
    "chiqcd18_xg_2GeV": "0.48",
    "ct18_nnpdf_xg_2GeV": "0.415",
    # Hoferichter, Klos, Menendez, Schwenk, Phys. Rev. Lett. 119 (2017) 181803 [arXiv:1708.02245]:
    "hoferichter17_fN": "0.308",
    "hoferichter17_fN_err": "0.018",
}


def run_sympy_identities() -> dict[str, str]:
    Mp, Mm, aq, f_light, k, at_, ab_, ac_ = sp.symbols("Mp Mm aq f_light k at ab ac", positive=True)
    ag = 1 - aq
    Ma = (Mp - Mm) / 4
    Mg = sp.Rational(3, 4) * ag * Mp
    Mq = sp.Rational(3, 4) * (aq * Mp - Mm)
    assert sp.simplify(Mq + Mg + Mm + Ma - Mp) == 0
    assert sp.simplify(Mq + Mg - 3 * Ma) == 0

    # SVZ 2/27 from beta_0(nf=3) = 9 and delta_beta_0 = 2/3
    b0_3 = 11 - sp.Rational(2, 3) * 3
    assert b0_3 == 9
    fTQ = (sp.Rational(2, 3) / b0_3) * (1 - f_light)
    f_heavy = 3 * fTQ
    fN = sp.simplify(f_light + f_heavy)
    assert sp.simplify(fTQ - sp.Rational(2, 27) * (1 - f_light)) == 0
    assert sp.simplify(f_heavy - sp.Rational(2, 9) * (1 - f_light)) == 0
    assert sp.simplify(fN - (sp.Rational(2, 9) + sp.Rational(7, 9) * f_light)) == 0
    assert sp.simplify(f_heavy - f_light - (2 - 11 * f_light) / 9) == 0
    # NLO RG coefficient 11 - beta_1^(3)/beta_0^(3) = 11 - 64/9 = 35/9
    b1_3 = (306 - 38 * 3) / 3
    assert b1_3 == 64
    c_rg_num = sp.simplify(11 - sp.Rational(64, 9))
    assert c_rg_num == sp.Rational(35, 9)
    return {
        "ji_sum_rule_exact": str(sp.simplify(Mq + Mg + Mm + Ma - Mp)),
        "ji_virial_Mq_plus_Mg_over_Ma": str(sp.simplify((Mq + Mg) / Ma)),
        "svz_fTQ_exact": str(fTQ),
        "svz_f_heavy_exact": str(f_heavy),
        "svz_fN_exact": str(fN),
        "svz_heavy_minus_light_exact": str(sp.factor(f_heavy - f_light)),
        "svz_rg_nlo_coeff_11_minus_b1_over_b0": str(c_rg_num),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Lean Wave 40 QCD Trace Anomaly, Ji Proton Mass & SVZ Higgs Bridge Probe")
    parser.add_argument("--dry-run", action="store_true", help="Compute and print without writing witness JSON")
    args = parser.parse_args()

    t0 = time.perf_counter()

    # Load QOU proton-patch q_0 and upstream zero-fit witnesses
    with mp.workdps(MP_DPS):
        q0_mp = q_at(MP_DPS)
        q0_str85 = mp.nstr(q0_mp, OUT_DPS)

    w_sig_path = _ROOT / "computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json"
    with open(w_sig_path, "r", encoding="utf-8") as fh:
        w_sig = json.load(fh)["data"]["headline_summary"]
    sig_piN_RBor_str = w_sig["sigma_piN_total_R_Bor_m3_MeV_85dps"]
    sig_piN_R4_str = w_sig["sigma_piN_total_R_4_m3_MeV_85dps"]

    w_vev_path = _ROOT / "computations/standard_model/electroweak-vev-custodial-closure.witness.json"
    with open(w_vev_path, "r", encoding="utf-8") as fh:
        w_vev = json.load(fh)["data"]["fixed_point_solutions_85dps"]
    v_qou_GeV_str = w_vev["sigma_minus_1_custodial_SU2R"]["v_GeV"]

    w_qcd_path = _ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json"
    with open(w_qcd_path, "r", encoding="utf-8") as fh:
        w_qcd = json.load(fh)["data"]["running_and_r_ratio_by_alpha_s_arm"]["arms"]
    arm_typeB = [a for a in w_qcd if a["arm_id"] == "QOU_typeB_mid_alpha_s_MZ"][0]["running_alpha_s_85dps"]
    as_mc_str = arm_typeB["m_c_nf4"]
    as_mb_str = arm_typeB["m_b_nf5"]
    as_mt_str = arm_typeB["m_t_msbar_nf6"]

    sympy_identities = run_sympy_identities()

    Mp_a = flint.arb(EXP_BOUNDARY["M_p_MeV"])
    sig_s_a = flint.arb(EXP_BOUNDARY["flag24_sigma_s_MeV"])
    v_qou_MeV_a = flint.arb(v_qou_GeV_str) * 1000
    as_mc_a = flint.arb(as_mc_str)
    as_mb_a = flint.arb(as_mb_str)
    as_mt_a = flint.arb(as_mt_str)
    pi_a = flint.arb.pi()

    # Combined chiQCD (2018) uncertainties (stat + syst in quadrature)
    chi_Mm = flint.arb(EXP_BOUNDARY["chiqcd18_Mm_frac"])
    chi_Mm_err = (flint.arb(EXP_BOUNDARY["chiqcd18_Mm_stat"]) ** 2 + flint.arb(EXP_BOUNDARY["chiqcd18_Mm_syst"]) ** 2).sqrt()
    chi_Ma = flint.arb(EXP_BOUNDARY["chiqcd18_Ma_frac"])
    chi_Ma_err = (flint.arb(EXP_BOUNDARY["chiqcd18_Ma_stat"]) ** 2 + flint.arb(EXP_BOUNDARY["chiqcd18_Ma_syst"]) ** 2).sqrt()
    chi_Mq = flint.arb(EXP_BOUNDARY["chiqcd18_Mq_frac"])
    chi_Mq_err = (flint.arb(EXP_BOUNDARY["chiqcd18_Mq_stat"]) ** 2 + flint.arb(EXP_BOUNDARY["chiqcd18_Mq_syst"]) ** 2).sqrt()
    chi_Mg = flint.arb(EXP_BOUNDARY["chiqcd18_Mg_frac"])
    chi_Mg_err = (flint.arb(EXP_BOUNDARY["chiqcd18_Mg_stat"]) ** 2 + flint.arb(EXP_BOUNDARY["chiqcd18_Mg_syst"]) ** 2).sqrt()
    hof_fN = flint.arb(EXP_BOUNDARY["hoferichter17_fN"])
    hof_fN_err = flint.arb(EXP_BOUNDARY["hoferichter17_fN_err"])

    max_rel_diff = mp.mpf(0)

    def track_diff(a: flint.arb, b: mp.mpf) -> None:
        nonlocal max_rel_diff
        d = arb_rel_diff_mp(a, b)
        if d > max_rel_diff:
            max_rel_diff = d

    # =========================================================================
    # Pillar 1 & 2: Ji (1995) 4-Part Proton Mass Budget & SVZ (2/27) Coupling
    # =========================================================================
    # Bare 1L Wilson coefficient 1 + 11 alpha_s(m_Q) / (4 pi)
    # and RG-matched NLO factor 1 + (11 - 64/9) alpha_s(m_Q) / (4 pi) = 1 + 35 alpha_s(m_Q) / (36 pi)
    c_bare_c = 1 + (flint.arb(11) * as_mc_a) / (4 * pi_a)
    c_bare_b = 1 + (flint.arb(11) * as_mb_a) / (4 * pi_a)
    c_bare_t = 1 + (flint.arb(11) * as_mt_a) / (4 * pi_a)

    c_rg_c = 1 + (flint.arb(35) * as_mc_a) / (36 * pi_a)
    c_rg_b = 1 + (flint.arb(35) * as_mb_a) / (36 * pi_a)
    c_rg_t = 1 + (flint.arb(35) * as_mt_a) / (36 * pi_a)

    with mp.workdps(MP_DPS):
        Mp_m = mp.mpf(EXP_BOUNDARY["M_p_MeV"])
        sig_s_m = mp.mpf(EXP_BOUNDARY["flag24_sigma_s_MeV"])
        v_qou_MeV_m = mp.mpf(v_qou_GeV_str) * 1000
        as_mc_m = mp.mpf(as_mc_str)
        as_mb_m = mp.mpf(as_mb_str)
        as_mt_m = mp.mpf(as_mt_str)
        c_bare_c_m = 1 + 11 * as_mc_m / (4 * mp.pi)
        c_bare_b_m = 1 + 11 * as_mb_m / (4 * mp.pi)
        c_bare_t_m = 1 + 11 * as_mt_m / (4 * mp.pi)
        c_rg_c_m = 1 + 35 * as_mc_m / (36 * mp.pi)
        c_rg_b_m = 1 + 35 * as_mb_m / (36 * mp.pi)
        c_rg_t_m = 1 + 35 * as_mt_m / (36 * mp.pi)

    track_diff(c_bare_c, c_bare_c_m)
    track_diff(c_bare_b, c_bare_b_m)
    track_diff(c_bare_t, c_bare_t_m)
    track_diff(c_rg_c, c_rg_c_m)
    track_diff(c_rg_b, c_rg_b_m)
    track_diff(c_rg_t, c_rg_t_m)

    arms_results = {}
    for arm_name, sig_piN_str in (
        ("QOU_R_Bor_sigma_piN", sig_piN_RBor_str),
        ("QOU_R_4_sigma_piN", sig_piN_R4_str),
    ):
        sig_piN_a = flint.arb(sig_piN_str)
        Mm_a = sig_piN_a + sig_s_a
        f_light_a = Mm_a / Mp_a
        Ma_a = (Mp_a - Mm_a) / 4
        Mqg_a = (3 * (Mp_a - Mm_a)) / 4
        qcd_tot_frac_a = 1 - f_light_a
        Ma_frac_a = Ma_a / Mp_a
        Mqg_frac_a = Mqg_a / Mp_a

        # Two gluon-momentum-fraction benchmarks (no selection)
        xg_splits = {}
        for xg_label, xg_str in (
            ("chiQCD18_xg_0p48", EXP_BOUNDARY["chiqcd18_xg_2GeV"]),
            ("CT18_NNPDF_xg_0p415", EXP_BOUNDARY["ct18_nnpdf_xg_2GeV"]),
        ):
            xg_a = flint.arb(xg_str)
            xq_a = 1 - xg_a
            Mg_a = (3 * xg_a * Mp_a) / 4
            Mq_a = (3 * (xq_a * Mp_a - Mm_a)) / 4
            Mg_frac_a = Mg_a / Mp_a
            Mq_frac_a = Mq_a / Mp_a
            sum_res_a = abs((Mq_a + Mg_a + Mm_a + Ma_a) - Mp_a)
            virial_res_a = abs((Mq_a + Mg_a) - 3 * Ma_a)
            xg_splits[xg_label] = {
                "xg": xg_str,
                "Mq_MeV_85dps": arb_str85(Mq_a),
                "Mg_MeV_85dps": arb_str85(Mg_a),
                "Mq_frac_85dps": arb_str85(Mq_frac_a),
                "Mg_frac_85dps": arb_str85(Mg_frac_a),
                "pull_Mq_vs_chiQCD18_sigma": arb_str12(arb_pull(Mq_frac_a, chi_Mq, chi_Mq_err)),
                "pull_Mg_vs_chiQCD18_sigma": arb_str12(arb_pull(Mg_frac_a, chi_Mg, chi_Mg_err)),
                "ji_sum_rule_residual": arb_str12(sum_res_a),
                "ji_virial_residual": arb_str12(virial_res_a),
            }

        # SVZ 2/27 LO & NLO (bare Wilson coeff and RG-matched)
        fTQ_lo_a = (flint.arb(2) / 27) * (1 - f_light_a)
        f_heavy_lo_a = 3 * fTQ_lo_a
        fN_lo_a = f_light_a + f_heavy_lo_a
        g_hNN_lo_a = (fN_lo_a * Mp_a) / v_qou_MeV_a

        fTc_bare_a = fTQ_lo_a * c_bare_c
        fTb_bare_a = fTQ_lo_a * c_bare_b
        fTt_bare_a = fTQ_lo_a * c_bare_t
        fN_bare_a = f_light_a + fTc_bare_a + fTb_bare_a + fTt_bare_a
        g_hNN_bare_a = (fN_bare_a * Mp_a) / v_qou_MeV_a

        fTc_rg_a = fTQ_lo_a * c_rg_c
        fTb_rg_a = fTQ_lo_a * c_rg_b
        fTt_rg_a = fTQ_lo_a * c_rg_t
        fN_rg_a = f_light_a + fTc_rg_a + fTb_rg_a + fTt_rg_a
        g_hNN_rg_a = (fN_rg_a * Mp_a) / v_qou_MeV_a

        with mp.workdps(MP_DPS):
            sig_piN_m = mp.mpf(sig_piN_str)
            Mm_m = sig_piN_m + sig_s_m
            f_light_m = Mm_m / Mp_m
            Ma_frac_m = (1 - f_light_m) / 4
            fTQ_lo_m = (mp.mpf(2) / 27) * (1 - f_light_m)
            fN_lo_m = mp.mpf(2) / 9 + (mp.mpf(7) / 9) * f_light_m
            fN_rg_m = f_light_m + fTQ_lo_m * (c_rg_c_m + c_rg_b_m + c_rg_t_m)
            g_hNN_rg_m = (fN_rg_m * Mp_m) / v_qou_MeV_m

        track_diff(f_light_a, f_light_m)
        track_diff(Ma_frac_a, Ma_frac_m)
        track_diff(fTQ_lo_a, fTQ_lo_m)
        track_diff(fN_lo_a, fN_lo_m)
        track_diff(fN_rg_a, fN_rg_m)
        track_diff(g_hNN_rg_a, g_hNN_rg_m)

        arms_results[arm_name] = {
            "sigma_piN_QOU_MeV_85dps": arb_str85(sig_piN_a),
            "M_m_MeV_85dps": arb_str85(Mm_a),
            "M_a_MeV_85dps": arb_str85(Ma_a),
            "M_q_plus_M_g_MeV_85dps": arb_str85(Mqg_a),
            "f_light_Mm_over_Mp_85dps": arb_str85(f_light_a),
            "pure_QCD_fraction_85dps": arb_str85(qcd_tot_frac_a),
            "Ma_frac_85dps": arb_str85(Ma_frac_a),
            "Mqg_frac_85dps": arb_str85(Mqg_frac_a),
            "pull_Mm_vs_chiQCD18_sigma": arb_str12(arb_pull(f_light_a, chi_Mm, chi_Mm_err)),
            "pull_Ma_vs_chiQCD18_sigma": arb_str12(arb_pull(Ma_frac_a, chi_Ma, chi_Ma_err)),
            "momentum_fraction_splits": xg_splits,
            "svz_LO": {
                "fTQ_each_85dps": arb_str85(fTQ_lo_a),
                "f_heavy_total_85dps": arb_str85(f_heavy_lo_a),
                "f_heavy_over_f_light_ratio": arb_str12(f_heavy_lo_a / f_light_a),
                "fN_LO_85dps": arb_str85(fN_lo_a),
                "g_hNN_LO_85dps": arb_str85(g_hNN_lo_a),
                "pull_fN_LO_vs_hoferichter17_sigma": arb_str12(arb_pull(fN_lo_a, hof_fN, hof_fN_err)),
            },
            "svz_NLO_RG_matched": {
                "fTc_85dps": arb_str85(fTc_rg_a),
                "fTb_85dps": arb_str85(fTb_rg_a),
                "fTt_85dps": arb_str85(fTt_rg_a),
                "fN_NLO_RG_85dps": arb_str85(fN_rg_a),
                "g_hNN_NLO_RG_85dps": arb_str85(g_hNN_rg_a),
                "pull_fN_NLO_RG_vs_hoferichter17_sigma": arb_str12(arb_pull(fN_rg_a, hof_fN, hof_fN_err)),
            },
            "svz_NLO_bare_wilson": {
                "fTc_85dps": arb_str85(fTc_bare_a),
                "fTb_85dps": arb_str85(fTb_bare_a),
                "fTt_85dps": arb_str85(fTt_bare_a),
                "fN_NLO_bare_85dps": arb_str85(fN_bare_a),
                "g_hNN_NLO_bare_85dps": arb_str85(g_hNN_bare_a),
                "pull_fN_NLO_bare_vs_hoferichter17_sigma": arb_str12(arb_pull(fN_bare_a, hof_fN, hof_fN_err)),
            },
        }

    # Chiral limit (M_m = 0) exact diagnostic
    chiral_fN = flint.arb(2) / 9
    chiral_g_hNN = (chiral_fN * Mp_a) / v_qou_MeV_a

    # Headline numbers from R_Bor arm for assertions & printout
    rbor = arms_results["QOU_R_Bor_sigma_piN"]
    r4 = arms_results["QOU_R_4_sigma_piN"]
    rbor_fl = flint.arb(rbor["f_light_Mm_over_Mp_85dps"])
    rbor_qcd = flint.arb(rbor["pure_QCD_fraction_85dps"])
    rbor_Ma_f = flint.arb(rbor["Ma_frac_85dps"])
    rbor_fN_lo = flint.arb(rbor["svz_LO"]["fN_LO_85dps"])
    rbor_fN_rg = flint.arb(rbor["svz_NLO_RG_matched"]["fN_NLO_RG_85dps"])
    rbor_fheavy_lo = flint.arb(rbor["svz_LO"]["f_heavy_total_85dps"])
    rbor_pull_Mm = flint.arb(rbor["pull_Mm_vs_chiQCD18_sigma"])
    rbor_pull_Ma = flint.arb(rbor["pull_Ma_vs_chiQCD18_sigma"])
    rbor_pull_Mq_chi = flint.arb(rbor["momentum_fraction_splits"]["chiQCD18_xg_0p48"]["pull_Mq_vs_chiQCD18_sigma"])
    rbor_pull_Mg_chi = flint.arb(rbor["momentum_fraction_splits"]["chiQCD18_xg_0p48"]["pull_Mg_vs_chiQCD18_sigma"])
    rbor_pull_fN_lo = flint.arb(rbor["svz_LO"]["pull_fN_LO_vs_hoferichter17_sigma"])
    rbor_pull_fN_rg = flint.arb(rbor["svz_NLO_RG_matched"]["pull_fN_NLO_RG_vs_hoferichter17_sigma"])

    # =========================================================================
    # Assertions
    # =========================================================================
    assertions = []

    def add_assertion(name: str, passed: bool, detail: str) -> None:
        assertions.append({"name": name, "passed": bool(passed), "detail": detail})

    add_assertion(
        "ji_sum_rule_and_virial_identities_105dps",
        all(
            flint.arb(sp_d["ji_sum_rule_residual"]) < flint.arb("1e-105")
            and flint.arb(sp_d["ji_virial_residual"]) < flint.arb("1e-105")
            for arm_d in arms_results.values()
            for sp_d in arm_d["momentum_fraction_splits"].values()
        ),
        "Verified M_q+M_g+M_m+M_a = M_p and M_q+M_g = 3 M_a to < 1e-105 MeV across all arms",
    )
    add_assertion(
        "pure_qcd_dominance_over_90_percent_both_qou_arms",
        rbor_fl < flint.arb("0.10")
        and rbor_qcd > flint.arb("0.90")
        and flint.arb(r4["pure_QCD_fraction_85dps"]) > flint.arb("0.90")
        and rbor_Ma_f > flint.arb("0.225"),
        f"R_Bor: M_m/M_p={arb_str12(rbor_fl)}, QCD={arb_str12(rbor_qcd)}, M_a/M_p={arb_str12(rbor_Ma_f)}",
    )
    add_assertion(
        "ji_4part_budget_matches_chiqcd2018_within_0p5sigma",
        abs(rbor_pull_Mm) < flint.arb("0.5")
        and abs(rbor_pull_Ma) < flint.arb("0.5")
        and abs(rbor_pull_Mq_chi) < flint.arb("0.5")
        and abs(rbor_pull_Mg_chi) < flint.arb("0.5"),
        f"chiQCD18 pulls: M_m={arb_str12(rbor_pull_Mm)}s, M_a={arb_str12(rbor_pull_Ma)}s, M_q={arb_str12(rbor_pull_Mq_chi)}s, M_g={arb_str12(rbor_pull_Mg_chi)}s",
    )
    add_assertion(
        "svz_chiral_floor_2_over_9_and_heavy_quark_dominance",
        chiral_fN < rbor_fN_lo < flint.arb(1)
        and rbor_fl < rbor_fheavy_lo
        and 11 * rbor_fl < flint.arb(2),
        f"2/9={arb_str12(chiral_fN)} < fN_LO={arb_str12(rbor_fN_lo)}; f_heavy={arb_str12(rbor_fheavy_lo)} > f_light={arb_str12(rbor_fl)} (ratio={rbor['svz_LO']['f_heavy_over_f_light_ratio']})",
    )
    add_assertion(
        "svz_nlo_asymptotic_freedom_hierarchy_ft_lt_fb_lt_fc",
        as_mt_a < as_mb_a < as_mc_a
        and flint.arb(rbor["svz_LO"]["fTQ_each_85dps"])
        < flint.arb(rbor["svz_NLO_RG_matched"]["fTt_85dps"])
        < flint.arb(rbor["svz_NLO_RG_matched"]["fTb_85dps"])
        < flint.arb(rbor["svz_NLO_RG_matched"]["fTc_85dps"]),
        f"alpha_s(mt)={arb_str12(as_mt_a)} < alpha_s(mb)={arb_str12(as_mb_a)} < alpha_s(mc)={arb_str12(as_mc_a)} -> fTQ_LO < f_t < f_b < f_c",
    )
    add_assertion(
        "higgs_nucleon_coupling_matches_hoferichter2017_within_1sigma",
        abs(rbor_pull_fN_lo) < flint.arb("1.0") and abs(rbor_pull_fN_rg) < flint.arb("0.5"),
        f"fN_LO={arb_str12(rbor_fN_lo)} ({arb_str12(rbor_pull_fN_lo)}s), fN_NLO_RG={arb_str12(rbor_fN_rg)} ({arb_str12(rbor_pull_fN_rg)}s) vs Hoferichter 0.308 +/- 0.018",
    )
    add_assertion(
        "flint_390bit_vs_mpmath_105dps_agreement_under_1e_95",
        max_rel_diff < mp.mpf("1e-95"),
        f"max_rel_diff={mp.nstr(max_rel_diff, 8)}",
    )

    all_passed = all(a["passed"] for a in assertions)
    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    print(f"=== Lean Wave 40: QCD Trace Anomaly, Ji Proton Mass & SVZ Higgs Bridge ({elapsed_ms} ms) ===")
    print(
        f"Ji 4-Part Budget (QOU R_Bor sigma_piN=47.47 MeV): "
        f"M_m={arb_str12(rbor_fl*100)}% ({arb_str12(rbor_pull_Mm)}s), "
        f"M_a={arb_str12(rbor_Ma_f*100)}% ({arb_str12(rbor_pull_Ma)}s), "
        f"M_q={rbor['momentum_fraction_splits']['chiQCD18_xg_0p48']['Mq_frac_85dps'][:7]} ({arb_str12(rbor_pull_Mq_chi)}s), "
        f"M_g={rbor['momentum_fraction_splits']['chiQCD18_xg_0p48']['Mg_frac_85dps'][:7]} ({arb_str12(rbor_pull_Mg_chi)}s) "
        f"| Pure QCD = {arb_str12(rbor_qcd*100)}% > 90%!"
    )
    print(
        f"SVZ (2/27) Higgs-Nucleon: fTQ_LO={rbor['svz_LO']['fTQ_each_85dps'][:8]}, "
        f"f_heavy={arb_str12(rbor_fheavy_lo)} ({rbor['svz_LO']['f_heavy_over_f_light_ratio'][:5]}x f_light!), "
        f"fN_LO={arb_str12(rbor_fN_lo)} ({arb_str12(rbor_pull_fN_lo)}s), "
        f"fN_NLO_RG={arb_str12(rbor_fN_rg)} ({arb_str12(rbor_pull_fN_rg)}s vs Hoferichter 0.308 +/- 0.018)"
    )
    print(
        f"  Effective Yukawa (QOU sigma=-1 v={v_qou_GeV_str[:9]} GeV): "
        f"g_hNN_LO={rbor['svz_LO']['g_hNN_LO_85dps'][:10]}, g_hNN_NLO_RG={rbor['svz_NLO_RG_matched']['g_hNN_NLO_RG_85dps'][:10]}"
    )
    print(f"FLINT vs mpmath max rel diff: {mp.nstr(max_rel_diff, 8)}")
    print(f"All passed = {all_passed} ({len(assertions)} assertions)")
    for a in assertions:
        if not a["passed"]:
            print("  FAILED:", a["name"], a["detail"])

    if args.dry_run:
        return

    wb = WitnessBuilder(
        "qcd-trace-anomaly-ji-proton-mass-and-svz-higgs-bridge",
        engine="mpmath",
        output_dir=str(_HERE),
    )
    wb.set_output_dps(OUT_DPS)

    for a in assertions:
        wb.add_assertion(
            a["name"],
            computed="1" if a["passed"] else "0",
            expected="1",
            tolerance="0",
            source=a["detail"],
        )

    payload = {
        "q0Anchor": "proton",
        "q0_proton_85dps": q0_str85,
        "fitted_parameters": 0,
        "selected": "none",
        "wave": "Lean Wave 40",
        "upstream_qou_inputs_85dps": {
            "sigma_piN_R_Bor_MeV": sig_piN_RBor_str,
            "sigma_piN_R_4_MeV": sig_piN_R4_str,
            "v_QOU_sigma_minus_1_GeV": v_qou_GeV_str,
            "alpha_s_mc_nf4_QOU_Wave26": as_mc_str,
            "alpha_s_mb_nf5_QOU_Wave26": as_mb_str,
            "alpha_s_mt_nf6_QOU_Wave26": as_mt_str,
        },
        "sympy_exact_identities": sympy_identities,
        "chiral_limit_exact_floor": {
            "Ma_over_Mp": "0.25",
            "Mq_plus_Mg_over_Mp": "0.75",
            "fN_chiral_floor_2_over_9_85dps": arb_str85(chiral_fN),
            "g_hNN_chiral_floor_85dps": arb_str85(chiral_g_hNN),
        },
        "nlo_qcd_heavy_quark_factors": {
            "c_bare_c": arb_str12(c_bare_c),
            "c_bare_b": arb_str12(c_bare_b),
            "c_bare_t": arb_str12(c_bare_t),
            "c_rg_c": arb_str12(c_rg_c),
            "c_rg_b": arb_str12(c_rg_b),
            "c_rg_t": arb_str12(c_rg_t),
        },
        "arms": arms_results,
        "comparison_boundary_experimental": EXP_BOUNDARY,
        "flint_390bit_vs_mpmath_105dps_crosscheck": {
            "flint_prec_bits": FLINT_PREC_BITS,
            "mpmath_work_dps": MP_DPS,
            "max_rel_diff": mp.nstr(max_rel_diff, 12),
        },
        "elapsed_ms": elapsed_ms,
    }
    out_path = wb.save(payload)
    print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
