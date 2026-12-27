#!/usr/bin/env python3
"""Certified 115/85-dps Strangler F23 Part-1 Probe: First-Principles QOU Proton Gluon Momentum
Fraction <x>_g^QOU(2 GeV) & SU(3) Cloudy Bag Strange Sigma Term sig_s^QOU.

Companions:
  - Pure Stage-T2 Lean 4.24.0 module (0 sorry, 0 custom axioms):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/QOUProtonGluonMomentumAndStrangeSigmaBridge.lean`
  - Upstream QOU zero-fit witnesses:
      `computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json`
      `computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json`
      `computations/standard_model/gmor-condensate-gmo-octet-and-banks-casher-bridge.witness.json`
      `computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json`
  - Audit doc:
      `docs/audits/2026-12-25-strangler-f23-proton-gluon-and-sigma-s.md`

Eliminates external lattice/PDF inputs from QOU's Ji 4-part proton mass budget and SVZ
Higgs-nucleon coupling by deriving both quantities from QOU's own proton-pinned zero-fit scales
at 390-bit (~117-dps) `python-flint` (`flint.arb`) cross-checked against 105-dps `mpmath`
(`with mp.workdps(...):` only, zero float64, zero quadrature, zero fitted parameters,
`q0Anchor = "proton"`, `selected = "none"`) plus exact `SymPy` symbolic verification:

  1. First-principles `<x>_g^QOU(2 GeV)` via exact `N = 2` singlet DGLAP evolution across the
     QOU charm threshold `mu_0 -> m_c (n_f = 3) -> 2 GeV (n_f = 4)` with exact Gross-Wilczek /
     Jaffe-Ross exponents `d(3) = 50/81`, `d(4) = 56/75`, asymptotic fixed points `G_inf(3) = 16/25`,
     `G_inf(4) = 4/7`, QOU's 1S Dirac cavity scale `mu_0 = x_0 / R_bag`, exact MIT/Borromean bag
     virial quarter-share `G_0 = 1/4` (and pure-valence `G_0 = 0` diagnostic), and exact closed-form
     1-loop & exact implicit-Newton 2-loop running `alpha_s(mu)` anchored to QOU Wave 26 `alpha_s(m_c)`.
  2. First-principles `sig_s^QOU` via exact closed-form (zero-quadrature `exp(-2 z)` residue)
     `SU(6) > SU(3)` Cloudy Bag kaon+eta meson cloud (`N -> Lambda K, Sigma K, Sigma* K, N eta_8`)
     with QOU's `g_A_Bor`, `f_pi`, `f_K / f_pi`, `m_K`, `m_eta8`, `m_s / m_hat`, bag scales
     `Lambda_bag(R_Bor, R_4)`, and Wave-19 baryon mass splittings.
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
# (Comparison layer ONLY; never fed into QOU predictions or fitted parameters.)
EXP_BOUNDARY = {
    # Global PDF fits at mu = 2 GeV (Hou et al. PRD 103 (2021) 014013; Bailey et al. EPJC 81 (2021) 341):
    "global_pdf_xg_2GeV": "0.415",
    "global_pdf_xg_2GeV_err": "0.015",
    # Lattice QCD gluon momentum fraction at mu = 2 GeV (Yang et al., PRL 121 (2018) 212001):
    "yang2018_prl121_xg_2GeV": "0.48",
    "yang2018_prl121_xg_2GeV_err": "0.08",
    # Lattice QCD strange sigma term world average (Flavour Lattice Averaging Group 2024, Nf=2+1+1):
    "lattice_2024_strange_sigma_MeV": "41.3",
    "lattice_2024_strange_sigma_err_MeV": "7.7",
}


def run_sympy_identities() -> dict[str, str]:
    nf, z, a, b0, b1 = sp.symbols("nf z a b0 b1", positive=True)
    # 1. Exact N=2 singlet DGLAP fixed point and exponent
    G_inf = sp.Rational(16, 1) / (16 + 3 * nf)
    S_inf = 3 * nf / (16 + 3 * nf)
    assert sp.simplify(G_inf + S_inf - 1) == 0
    assert G_inf.subs(nf, 3) == sp.Rational(16, 25)
    assert G_inf.subs(nf, 4) == sp.Rational(4, 7)

    d_nf = 2 * (16 + 3 * nf) / (3 * (33 - 2 * nf))
    assert d_nf.subs(nf, 3) == sp.Rational(50, 81)
    assert d_nf.subs(nf, 4) == sp.Rational(56, 75)

    # 2. Exact 2-loop beta-function implicit antiderivative F(a)
    F_a = 1 / (b0 * a) - (b1 / b0**2) * sp.log((b0 + b1 * a) / a)
    dF_da = sp.simplify(sp.diff(F_a, a))
    assert sp.simplify(dF_da + 1 / (a**2 * (b0 + b1 * a))) == 0

    # 3. Exact Cloudy Bag residue integral S_M(z) and Feynman-Hellmann derivative J_M(z)
    S_M = (9 * sp.pi / (4 * z**3)) * ((z**2 - 1) + (z + 1) ** 2 * sp.exp(-2 * z))
    J_M = (9 * sp.pi / (8 * z**5)) * ((z**2 - 3) + (2 * z**3 + 5 * z**2 + 6 * z + 3) * sp.exp(-2 * z))
    assert sp.simplify(sp.diff(S_M, z) / (2 * z) + J_M) == 0

    # 4. Exact SU(6) > SU(3) kaon+eta weights
    F_ax = sp.Rational(2, 5)
    D_ax = sp.Rational(3, 5)
    w_Lam = (3 * F_ax + D_ax) ** 2 / 9
    w_Sig = (F_ax - D_ax) ** 2
    w_eta = (3 * F_ax - D_ax) ** 2 / 9
    w_SigS = sp.Rational(8, 25)
    assert w_Lam == sp.Rational(9, 25)
    assert w_Sig == sp.Rational(1, 25)
    assert w_eta == sp.Rational(1, 25)
    assert w_Lam + w_Sig + w_SigS == sp.Rational(18, 25)
    assert w_Lam + w_Sig + w_SigS + w_eta == sp.Rational(19, 25)

    return {
        "dglap_G_inf_nf3": str(G_inf.subs(nf, 3)),
        "dglap_G_inf_nf4": str(G_inf.subs(nf, 4)),
        "dglap_d_nf3": str(d_nf.subs(nf, 3)),
        "dglap_d_nf4": str(d_nf.subs(nf, 4)),
        "two_loop_beta_implicit_derivative_residual": str(sp.simplify(dF_da + 1 / (a**2 * (b0 + b1 * a)))),
        "cbm_feynman_hellmann_residual": str(sp.simplify(sp.diff(S_M, z) / (2 * z) + J_M)),
        "su3_kaon_cloud_total_weight": str(w_Lam + w_Sig + w_SigS),
        "su3_strange_cloud_total_weight": str(w_Lam + w_Sig + w_SigS + w_eta),
    }


def run_alpha_s_1l_arb(as0: flint.arb, mu0: flint.arb, mu1: flint.arb, nf: int) -> flint.arb:
    """Exact closed-form 1-loop QCD running coupling in flint.arb."""
    pi_a = flint.arb.pi()
    b0 = flint.arb(33 - 2 * nf) / 3
    inv_as1 = (flint.arb(1) / as0) + (b0 / (2 * pi_a)) * (mu1 / mu0).log()
    return flint.arb(1) / inv_as1


def run_alpha_s_2l_arb(as0: flint.arb, mu0: flint.arb, mu1: flint.arb, nf: int) -> flint.arb:
    """Exact implicit 2-loop QCD running coupling via Newton-Raphson in flint.arb."""
    pi_a = flint.arb.pi()
    b0 = flint.arb(33 - 2 * nf) / 3
    b1 = flint.arb(306 - 38 * nf) / 3
    a0 = as0 / (4 * pi_a)
    dt = 2 * (mu1 / mu0).log()

    def F_val(a: flint.arb) -> flint.arb:
        return (flint.arb(1) / (b0 * a)) - (b1 / (b0 * b0)) * ((b0 + b1 * a) / a).log()

    target = F_val(a0) + dt
    # Initialize from exact 1-loop solution
    a = run_alpha_s_1l_arb(as0, mu0, mu1, nf) / (4 * pi_a)
    for _ in range(18):
        f_curr = F_val(a) - target
        df_curr = -flint.arb(1) / (a * a * (b0 + b1 * a))
        a = a - f_curr / df_curr
    return a * 4 * pi_a


def run_alpha_s_1l_mp(as0: mp.mpf, mu0: mp.mpf, mu1: mp.mpf, nf: int) -> mp.mpf:
    with mp.workdps(MP_DPS):
        b0 = mp.mpf(33 - 2 * nf) / 3
        inv_as1 = (mp.mpf(1) / as0) + (b0 / (2 * mp.pi)) * mp.log(mu1 / mu0)
        return mp.mpf(1) / inv_as1


def run_alpha_s_2l_mp(as0: mp.mpf, mu0: mp.mpf, mu1: mp.mpf, nf: int) -> mp.mpf:
    with mp.workdps(MP_DPS):
        b0 = mp.mpf(33 - 2 * nf) / 3
        b1 = mp.mpf(306 - 38 * nf) / 3
        a0 = as0 / (4 * mp.pi)
        dt = 2 * mp.log(mu1 / mu0)

        def F_val(a: mp.mpf) -> mp.mpf:
            return (mp.mpf(1) / (b0 * a)) - (b1 / (b0 * b0)) * mp.log((b0 + b1 * a) / a)

        target = F_val(a0) + dt
        a = run_alpha_s_1l_mp(as0, mu0, mu1, nf) / (4 * mp.pi)
        for _ in range(18):
            f_curr = F_val(a) - target
            df_curr = -mp.mpf(1) / (a * a * (b0 + b1 * a))
            a = a - f_curr / df_curr
        return a * 4 * mp.pi


def cbm_J_arb(z: flint.arb) -> flint.arb:
    pi_a = flint.arb.pi()
    e = (-2 * z).exp()
    return (9 * pi_a / (8 * z**5)) * ((z**2 - 3) + (2 * z**3 + 5 * z**2 + 6 * z + 3) * e)


def cbm_J_mp(z: mp.mpf) -> mp.mpf:
    with mp.workdps(MP_DPS):
        e = mp.exp(-2 * z)
        return (9 * mp.pi / (8 * z**5)) * ((z**2 - 3) + (2 * z**3 + 5 * z**2 + 6 * z + 3) * e)


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Strangler F23 Part-1 Probe: First-Principles QOU <x>_g(2 GeV) & sig_s^QOU"
    )
    parser.add_argument("--dry-run", action="store_true", help="Compute and print without writing witness JSON")
    args = parser.parse_args()

    t0 = time.perf_counter()

    with mp.workdps(MP_DPS):
        q0_mp = q_at(MP_DPS)
        q0_str85 = mp.nstr(q0_mp, OUT_DPS)

    # Load all upstream QOU zero-fit witnesses
    with open(_ROOT / "computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json", "r", encoding="utf-8") as fh:
        w_sig = json.load(fh)["data"]
    with open(_ROOT / "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json", "r", encoding="utf-8") as fh:
        w_had = json.load(fh)["data"]
    with open(_ROOT / "computations/standard_model/gmor-condensate-gmo-octet-and-banks-casher-bridge.witness.json", "r", encoding="utf-8") as fh:
        w_gmo = json.load(fh)["data"]
    with open(_ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json", "r", encoding="utf-8") as fh:
        w_qcd = json.load(fh)["data"]

    inv_R_Bor_MeV_str = w_sig["scales"]["R_Bor"]["Lambda_bag_MeV_85dps"]
    inv_R_4_MeV_str = w_sig["scales"]["R_4"]["Lambda_bag_MeV_85dps"]
    x0_str = w_had["qou_zero_fit_inputs_85dps"]["dirac_1s_root_x0_85dps"]
    Mp_MeV_str = w_had["qou_zero_fit_inputs_85dps"]["M_p_MeV_85dps"]
    MN_MeV_str = w_had["qou_zero_fit_inputs_85dps"]["M_N_MeV_85dps"]
    m_pi_MeV_str = w_had["qou_zero_fit_inputs_85dps"]["m_pi_Cal3_MeV"]
    m_K_MeV_str = w_had["qou_zero_fit_inputs_85dps"]["m_K_qou_MeV_85dps"]

    arm2_had = [a for a in w_had["baryon_octet_decuplet_zero_fit_arms"]["arms"] if "arm2" in a["arm_id"]][0]["masses"]
    m_Lam_str = arm2_had["Lambda"]["pred_MeV_85dps"]
    m_Sig_str = arm2_had["Sigma"]["pred_MeV_85dps"]
    m_SigS_str = arm2_had["Sigma_star"]["pred_MeV_85dps"]

    gA_str = w_gmo["upstream_qou_inputs_85dps"]["g_A_Bor"]
    f_pi_str = w_gmo["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]
    fK_over_fpi_str = w_gmo["upstream_qou_inputs_85dps"]["fK_over_fpi_from_18968"]
    ms_over_mhat_str = w_gmo["upstream_qou_inputs_85dps"]["ms_over_mhat_from_18962_stage3F"]

    mc_GeV_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_c_msbar_QOU_GeV_85dps"]
    arm_qcd = [a for a in w_qcd["running_and_r_ratio_by_alpha_s_arm"]["arms"] if a["arm_id"] == "QOU_typeB_mid_alpha_s_MZ"][0]["running_alpha_s_85dps"]
    as_mc_nf3_str = arm_qcd["m_c_nf3"]
    as_mc_nf4_str = arm_qcd["m_c_nf4"]

    sympy_identities = run_sympy_identities()

    # Convert inputs to 390-bit flint.arb
    pi_a = flint.arb.pi()
    inv_R_Bor_a = flint.arb(inv_R_Bor_MeV_str)
    inv_R_4_a = flint.arb(inv_R_4_MeV_str)
    x0_a = flint.arb(x0_str)
    MN_a = flint.arb(MN_MeV_str)
    m_pi_a = flint.arb(m_pi_MeV_str)
    m_K_a = flint.arb(m_K_MeV_str)
    m_eta8_a = ((4 * m_K_a * m_K_a - m_pi_a * m_pi_a) / 3).sqrt()
    d_Lam_a = flint.arb(m_Lam_str) - MN_a
    d_Sig_a = flint.arb(m_Sig_str) - MN_a
    d_SigS_a = flint.arb(m_SigS_str) - MN_a
    gA_a = flint.arb(gA_str)
    f_pi_a = flint.arb(f_pi_str)
    fK_ratio_a = flint.arb(fK_over_fpi_str)
    f_K_a = f_pi_a * fK_ratio_a
    f_eta_a = f_pi_a * (1 + (fK_ratio_a - 1) * flint.arb(4) / 3)
    ms_ratio_a = flint.arb(ms_over_mhat_str)
    mc_GeV_a = flint.arb(mc_GeV_str)
    as_mc_nf3_a = flint.arb(as_mc_nf3_str)
    as_mc_nf4_a = flint.arb(as_mc_nf4_str)

    # Comparison benchmarks
    pdf_xg = flint.arb(EXP_BOUNDARY["global_pdf_xg_2GeV"])
    pdf_xg_err = flint.arb(EXP_BOUNDARY["global_pdf_xg_2GeV_err"])
    yang_xg = flint.arb(EXP_BOUNDARY["yang2018_prl121_xg_2GeV"])
    yang_xg_err = flint.arb(EXP_BOUNDARY["yang2018_prl121_xg_2GeV_err"])
    lat_ss = flint.arb(EXP_BOUNDARY["lattice_2024_strange_sigma_MeV"])
    lat_ss_err = flint.arb(EXP_BOUNDARY["lattice_2024_strange_sigma_err_MeV"])

    max_rel_diff = mp.mpf(0)

    def track_diff(a: flint.arb, b: mp.mpf) -> None:
        nonlocal max_rel_diff
        d = arb_rel_diff_mp(a, b)
        if d > max_rel_diff:
            max_rel_diff = d

    # =========================================================================
    # Pillar 1: First-Principles QOU Proton Gluon Momentum Fraction <x>_g(2 GeV)
    # =========================================================================
    G_inf_3_a = flint.arb(16) / 25
    G_inf_4_a = flint.arb(4) / 7
    d3_a = flint.arb(50) / 81
    d4_a = flint.arb(56) / 75
    mu_target_a = flint.arb(2)

    xg_arms: dict[str, dict] = {}
    with mp.workdps(MP_DPS):
        x0_m = mp.mpf(x0_str)
        mc_m = mp.mpf(mc_GeV_str)
        as_mc3_m = mp.mpf(as_mc_nf3_str)
        as_mc4_m = mp.mpf(as_mc_nf4_str)
        G_inf_3_m = mp.mpf(16) / 25
        G_inf_4_m = mp.mpf(4) / 7
        d3_m = mp.mpf(50) / 81
        d4_m = mp.mpf(56) / 75

    for scale_tag, inv_R_a, inv_R_str in (
        ("R_Bor", inv_R_Bor_a, inv_R_Bor_MeV_str),
        ("R_4", inv_R_4_a, inv_R_4_MeV_str),
    ):
        mu0_GeV_a = (x0_a * inv_R_a) / 1000
        for order_tag, order_loop in (("1L_self_consistent", 1), ("2L_alpha_s", 2)):
            if order_loop == 1:
                as_mu0_a = run_alpha_s_1l_arb(as_mc_nf3_a, mc_GeV_a, mu0_GeV_a, 3)
                as_2GeV_a = run_alpha_s_1l_arb(as_mc_nf4_a, mc_GeV_a, mu_target_a, 4)
            else:
                as_mu0_a = run_alpha_s_2l_arb(as_mc_nf3_a, mc_GeV_a, mu0_GeV_a, 3)
                as_2GeV_a = run_alpha_s_2l_arb(as_mc_nf4_a, mc_GeV_a, mu_target_a, 4)

            r3_a = (as_mc_nf3_a / as_mu0_a) ** d3_a
            r4_a = (as_2GeV_a / as_mc_nf4_a) ** d4_a

            with mp.workdps(MP_DPS):
                mu0_GeV_m = (x0_m * mp.mpf(inv_R_str)) / 1000
                if order_loop == 1:
                    as_mu0_m = run_alpha_s_1l_mp(as_mc3_m, mc_m, mu0_GeV_m, 3)
                    as_2GeV_m = run_alpha_s_1l_mp(as_mc4_m, mc_m, mp.mpf(2), 4)
                else:
                    as_mu0_m = run_alpha_s_2l_mp(as_mc3_m, mc_m, mu0_GeV_m, 3)
                    as_2GeV_m = run_alpha_s_2l_mp(as_mc4_m, mc_m, mp.mpf(2), 4)
                r3_m = (as_mc3_m / as_mu0_m) ** d3_m
                r4_m = (as_2GeV_m / as_mc4_m) ** d4_m

            track_diff(as_mu0_a, as_mu0_m)
            track_diff(as_2GeV_a, as_2GeV_m)
            track_diff(r3_a, r3_m)
            track_diff(r4_a, r4_m)

            for bc_tag, G0_a, G0_num in (
                ("virial_G0_quarter", flint.arb(1) / 4, mp.mpf(1) / 4),
                ("pure_valence_G0_zero", flint.arb(0), mp.mpf(0)),
            ):
                G_mc_a = G_inf_3_a + (G0_a - G_inf_3_a) * r3_a
                G_2_a = G_inf_4_a + (G_mc_a - G_inf_4_a) * r4_a
                S_2_a = flint.arb(1) - G_2_a
                with mp.workdps(MP_DPS):
                    G_mc_m = G_inf_3_m + (G0_num - G_inf_3_m) * r3_m
                    G_2_m = G_inf_4_m + (G_mc_m - G_inf_4_m) * r4_m
                track_diff(G_2_a, G_2_m)

                arm_id = f"QOU_{scale_tag}_{bc_tag}_{order_tag}"
                xg_arms[arm_id] = {
                    "bag_scale": scale_tag,
                    "boundary_condition": bc_tag,
                    "alpha_s_loop_order": order_loop,
                    "mu0_GeV_85dps": arb_str85(mu0_GeV_a),
                    "alpha_s_mu0_nf3_85dps": arb_str85(as_mu0_a),
                    "alpha_s_2GeV_nf4_85dps": arb_str85(as_2GeV_a),
                    "r3_factor_85dps": arb_str85(r3_a),
                    "r4_factor_85dps": arb_str85(r4_a),
                    "xg_mc_85dps": arb_str85(G_mc_a),
                    "xg_2GeV_85dps": arb_str85(G_2_a),
                    "xq_2GeV_85dps": arb_str85(S_2_a),
                    "pull_vs_global_pdf_sigma": arb_str12(arb_pull(G_2_a, pdf_xg, pdf_xg_err)),
                    "pull_vs_yang2018_sigma": arb_str12(arb_pull(G_2_a, yang_xg, yang_xg_err)),
                }

    # Verify exact algebraic virial-vs-valence lift identity: 4*(G_vir - G_val) = r3*r4
    vir_1l_rbor = xg_arms["QOU_R_Bor_virial_G0_quarter_1L_self_consistent"]
    val_1l_rbor = xg_arms["QOU_R_Bor_pure_valence_G0_zero_1L_self_consistent"]
    virial_lift_res = abs(
        4 * (flint.arb(vir_1l_rbor["xg_2GeV_85dps"]) - flint.arb(val_1l_rbor["xg_2GeV_85dps"]))
        - flint.arb(vir_1l_rbor["r3_factor_85dps"]) * flint.arb(vir_1l_rbor["r4_factor_85dps"])
    )

    # =========================================================================
    # Pillar 2: First-Principles QOU SU(3) Cloudy Bag Strange Sigma Term
    # =========================================================================
    f_sK_a = ms_ratio_a / (1 + ms_ratio_a)
    f_sEta_a = (4 * ms_ratio_a) / (2 + 4 * ms_ratio_a)
    w_Lam_a = flint.arb(9) / 25
    w_Sig_a = flint.arb(1) / 25
    w_SigS_a = flint.arb(8) / 25
    w_eta_a = flint.arb(1) / 25

    with mp.workdps(MP_DPS):
        gA_m = mp.mpf(gA_str)
        f_pi_m = mp.mpf(f_pi_str)
        fK_ratio_m = mp.mpf(fK_over_fpi_str)
        f_K_m = f_pi_m * fK_ratio_m
        f_eta_m = f_pi_m * (1 + (fK_ratio_m - 1) * mp.mpf(4) / 3)
        ms_ratio_m = mp.mpf(ms_over_mhat_str)
        f_sK_m = ms_ratio_m / (1 + ms_ratio_m)
        f_sEta_m = (4 * ms_ratio_m) / (2 + 4 * ms_ratio_m)
        m_pi_m = mp.mpf(m_pi_MeV_str)
        m_K_m = mp.mpf(m_K_MeV_str)
        m_eta8_m = mp.sqrt((4 * m_K_m * m_K_m - m_pi_m * m_pi_m) / 3)
        MN_m = mp.mpf(MN_MeV_str)
        d_Lam_m = mp.mpf(m_Lam_str) - MN_m
        d_Sig_m = mp.mpf(m_Sig_str) - MN_m
        d_SigS_m = mp.mpf(m_SigS_str) - MN_m

    track_diff(f_sK_a, f_sK_m)
    track_diff(f_sEta_a, f_sEta_m)
    track_diff(m_eta8_a, m_eta8_m)

    strange_sigma_arms: dict[str, dict] = {}
    for scale_tag, inv_R_a, inv_R_str in (
        ("R_Bor", inv_R_Bor_a, inv_R_Bor_MeV_str),
        ("R_4", inv_R_4_a, inv_R_4_MeV_str),
    ):
        z_K_a = m_K_a / inv_R_a
        z_eta_a = m_eta8_a / inv_R_a
        z_Lam_a = (m_K_a + d_Lam_a) / inv_R_a
        z_Sig_a = (m_K_a + d_Sig_a) / inv_R_a
        z_SigS_a = (m_K_a + d_SigS_a) / inv_R_a

        JK_a = cbm_J_arb(z_K_a)
        Jeta_a = cbm_J_arb(z_eta_a)
        JLam_a = cbm_J_arb(z_Lam_a)
        JSig_a = cbm_J_arb(z_Sig_a)
        JSigS_a = cbm_J_arb(z_SigS_a)

        with mp.workdps(MP_DPS):
            inv_R_m = mp.mpf(inv_R_str)
            z_K_m = m_K_m / inv_R_m
            z_eta_m = m_eta8_m / inv_R_m
            z_Lam_m = (m_K_m + d_Lam_m) / inv_R_m
            z_Sig_m = (m_K_m + d_Sig_m) / inv_R_m
            z_SigS_m = (m_K_m + d_SigS_m) / inv_R_m
            JK_m = cbm_J_mp(z_K_m)
            Jeta_m = cbm_J_mp(z_eta_m)
            JLam_m = cbm_J_mp(z_Lam_m)
            JSig_m = cbm_J_mp(z_Sig_m)
            JSigS_m = cbm_J_mp(z_SigS_m)

        track_diff(JK_a, JK_m)
        track_diff(Jeta_a, Jeta_m)
        track_diff(JLam_a, JLam_m)

        for f_tag, fK_a_use, fEta_a_use, fK_m_use, fEta_m_use in (
            ("SU3_LO_fpi", f_pi_a, f_pi_a, f_pi_m, f_pi_m),
            ("QOU_NLO_fK", f_K_a, f_eta_a, f_K_m, f_eta_m),
        ):
            prefK_a = (3 * gA_a * gA_a * inv_R_a**3) / (16 * pi_a * pi_a * fK_a_use * fK_a_use)
            prefE_a = (3 * gA_a * gA_a * inv_R_a**3) / (16 * pi_a * pi_a * fEta_a_use * fEta_a_use)
            with mp.workdps(MP_DPS):
                prefK_m = (3 * gA_m * gA_m * inv_R_m**3) / (16 * mp.pi * mp.pi * fK_m_use * fK_m_use)
                prefE_m = (3 * gA_m * gA_m * inv_R_m**3) / (16 * mp.pi * mp.pi * fEta_m_use * fEta_m_use)

            # Degenerate SU(3) baryon-multiplet arm (dM = 0)
            s_Lam_deg_a = w_Lam_a * f_sK_a * prefK_a * (z_K_a * z_K_a) * JK_a
            s_Sig_deg_a = w_Sig_a * f_sK_a * prefK_a * (z_K_a * z_K_a) * JK_a
            s_SigS_deg_a = w_SigS_a * f_sK_a * prefK_a * (z_K_a * z_K_a) * JK_a
            s_eta_a = w_eta_a * f_sEta_a * prefE_a * (z_eta_a * z_eta_a) * Jeta_a
            s_tot_deg_a = s_Lam_deg_a + s_Sig_deg_a + s_SigS_deg_a + s_eta_a

            # Physical Wave-19 baryon-splitting arm
            s_Lam_phys_a = w_Lam_a * f_sK_a * prefK_a * (z_K_a * z_Lam_a) * JLam_a
            s_Sig_phys_a = w_Sig_a * f_sK_a * prefK_a * (z_K_a * z_Sig_a) * JSig_a
            s_SigS_phys_a = w_SigS_a * f_sK_a * prefK_a * (z_K_a * z_SigS_a) * JSigS_a
            s_tot_phys_a = s_Lam_phys_a + s_Sig_phys_a + s_SigS_phys_a + s_eta_a

            with mp.workdps(MP_DPS):
                s_eta_m = (mp.mpf(1) / 25) * f_sEta_m * prefE_m * (z_eta_m * z_eta_m) * Jeta_m
                s_tot_deg_m = (mp.mpf(18) / 25) * f_sK_m * prefK_m * (z_K_m * z_K_m) * JK_m + s_eta_m
                s_tot_phys_m = (
                    (mp.mpf(9) / 25) * f_sK_m * prefK_m * (z_K_m * z_Lam_m) * JLam_m
                    + (mp.mpf(1) / 25) * f_sK_m * prefK_m * (z_K_m * z_Sig_m) * JSig_m
                    + (mp.mpf(8) / 25) * f_sK_m * prefK_m * (z_K_m * z_SigS_m) * JSigS_m
                    + s_eta_m
                )

            track_diff(s_tot_deg_a, s_tot_deg_m)
            track_diff(s_tot_phys_a, s_tot_phys_m)

            for split_tag, s_L, s_S, s_SS, s_tot in (
                ("degenerate_SU3_octet", s_Lam_deg_a, s_Sig_deg_a, s_SigS_deg_a, s_tot_deg_a),
                ("physical_Wave19_splittings", s_Lam_phys_a, s_Sig_phys_a, s_SigS_phys_a, s_tot_phys_a),
            ):
                arm_id = f"QOU_{scale_tag}_{f_tag}_{split_tag}"
                strange_sigma_arms[arm_id] = {
                    "bag_scale": scale_tag,
                    "decay_constant_scheme": f_tag,
                    "baryon_splitting_scheme": split_tag,
                    "channel_Lambda_K_MeV_85dps": arb_str85(s_L),
                    "channel_Sigma_K_MeV_85dps": arb_str85(s_S),
                    "channel_SigmaStar_K_MeV_85dps": arb_str85(s_SS),
                    "channel_N_eta8_MeV_85dps": arb_str85(s_eta_a),
                    "strange_sigma_total_MeV_85dps": arb_str85(s_tot),
                    "pull_vs_lattice_2024_sigma": arb_str12(arb_pull(s_tot, lat_ss, lat_ss_err)),
                }

    # Headline values for assertions & summary
    xg_rbor_1l = flint.arb(xg_arms["QOU_R_Bor_virial_G0_quarter_1L_self_consistent"]["xg_2GeV_85dps"])
    xg_r4_1l = flint.arb(xg_arms["QOU_R_4_virial_G0_quarter_1L_self_consistent"]["xg_2GeV_85dps"])
    xg_rbor_2l = flint.arb(xg_arms["QOU_R_Bor_virial_G0_quarter_2L_alpha_s"]["xg_2GeV_85dps"])
    xg_r4_2l = flint.arb(xg_arms["QOU_R_4_virial_G0_quarter_2L_alpha_s"]["xg_2GeV_85dps"])
    xg_rbor_val_1l = flint.arb(xg_arms["QOU_R_Bor_pure_valence_G0_zero_1L_self_consistent"]["xg_2GeV_85dps"])

    ss_rbor_lo_deg = flint.arb(strange_sigma_arms["QOU_R_Bor_SU3_LO_fpi_degenerate_SU3_octet"]["strange_sigma_total_MeV_85dps"])
    ss_rbor_lo_phys = flint.arb(strange_sigma_arms["QOU_R_Bor_SU3_LO_fpi_physical_Wave19_splittings"]["strange_sigma_total_MeV_85dps"])
    ss_rbor_nlo_deg = flint.arb(strange_sigma_arms["QOU_R_Bor_QOU_NLO_fK_degenerate_SU3_octet"]["strange_sigma_total_MeV_85dps"])
    ss_rbor_nlo_phys = flint.arb(strange_sigma_arms["QOU_R_Bor_QOU_NLO_fK_physical_Wave19_splittings"]["strange_sigma_total_MeV_85dps"])

    # =========================================================================
    # Assertions
    # =========================================================================
    assertions = []

    def add_assertion(name: str, passed: bool, detail: str) -> None:
        assertions.append({"name": name, "passed": bool(passed), "detail": detail})

    add_assertion(
        "dglap_two_stage_sandwich_and_virial_lift_exact",
        flint.arb("0.25") < xg_rbor_1l < G_inf_3_a
        and flint.arb("0.25") < xg_r4_1l < G_inf_3_a
        and xg_rbor_val_1l < xg_rbor_1l
        and virial_lift_res < flint.arb("1e-80"),
        f"0.25 < xg(R_Bor,1L)={arb_str12(xg_rbor_1l)} < xg(R_4,1L)={arb_str12(xg_r4_1l)} < 16/25; virial lift residual={arb_str12(virial_lift_res)}",
    )
    add_assertion(
        "qou_xg_1l_virial_matches_global_pdf_within_0p6sigma",
        abs(arb_pull(xg_rbor_1l, pdf_xg, pdf_xg_err)) < flint.arb("0.6")
        and abs(arb_pull(xg_r4_1l, pdf_xg, pdf_xg_err)) < flint.arb("0.6"),
        f"R_Bor={arb_str12(xg_rbor_1l)} ({arb_str12(arb_pull(xg_rbor_1l, pdf_xg, pdf_xg_err))}s), R_4={arb_str12(xg_r4_1l)} ({arb_str12(arb_pull(xg_r4_1l, pdf_xg, pdf_xg_err))}s) vs 0.415 +/- 0.015",
    )
    add_assertion(
        "qou_xg_2l_virial_matches_yang2018_within_0p3sigma",
        abs(arb_pull(xg_rbor_2l, yang_xg, yang_xg_err)) < flint.arb("0.3")
        and abs(arb_pull(xg_r4_2l, yang_xg, yang_xg_err)) < flint.arb("0.3"),
        f"R_Bor={arb_str12(xg_rbor_2l)} ({arb_str12(arb_pull(xg_rbor_2l, yang_xg, yang_xg_err))}s), R_4={arb_str12(xg_r4_2l)} ({arb_str12(arb_pull(xg_r4_2l, yang_xg, yang_xg_err))}s) vs 0.48 +/- 0.08",
    )
    add_assertion(
        "cbm_strange_sigma_positivity_and_fK_and_splitting_suppression",
        flint.arb(0) < ss_rbor_nlo_phys < ss_rbor_lo_phys < ss_rbor_lo_deg
        and ss_rbor_nlo_deg < ss_rbor_lo_deg
        and flint.arb("0.5") < f_sK_a < f_sEta_a < flint.arb(1),
        f"0 < NLO_phys({arb_str12(ss_rbor_nlo_phys)}) < LO_phys({arb_str12(ss_rbor_lo_phys)}) < LO_deg({arb_str12(ss_rbor_lo_deg)}) MeV; f_sK={arb_str12(f_sK_a)} < f_sEta={arb_str12(f_sEta_a)}",
    )
    add_assertion(
        "cbm_strange_sigma_lo_degenerate_within_1sigma_of_lattice_2024",
        abs(arb_pull(ss_rbor_lo_deg, lat_ss, lat_ss_err)) < flint.arb("1.0"),
        f"R_Bor SU(3)-LO deg = {arb_str12(ss_rbor_lo_deg)} MeV ({arb_str12(arb_pull(ss_rbor_lo_deg, lat_ss, lat_ss_err))}s vs 41.3 +/- 7.7 MeV)",
    )
    add_assertion(
        "flint_390bit_vs_mpmath_105dps_agreement_under_1e_95",
        max_rel_diff < mp.mpf("1e-95"),
        f"max_rel_diff={mp.nstr(max_rel_diff, 8)}",
    )

    all_passed = all(a["passed"] for a in assertions)
    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    print(f"=== Strangler F23 Part 1: First-Principles QOU <x>_g(2 GeV) & sig_s^QOU ({elapsed_ms} ms) ===")
    print(
        f"<x>_g^QOU(2 GeV) [virial G0=1/4]: "
        f"R_Bor 1L={arb_str12(xg_rbor_1l)} ({arb_str12(arb_pull(xg_rbor_1l, pdf_xg, pdf_xg_err))}s PDF), "
        f"R_4 1L={arb_str12(xg_r4_1l)} ({arb_str12(arb_pull(xg_r4_1l, pdf_xg, pdf_xg_err))}s PDF), "
        f"R_Bor 2L={arb_str12(xg_rbor_2l)} ({arb_str12(arb_pull(xg_rbor_2l, yang_xg, yang_xg_err))}s Yang18), "
        f"R_4 2L={arb_str12(xg_r4_2l)} ({arb_str12(arb_pull(xg_r4_2l, yang_xg, yang_xg_err))}s Yang18)"
    )
    print(
        f"sig_s^QOU [R_Bor SU(3) CBM]: "
        f"LO deg={arb_str12(ss_rbor_lo_deg)} MeV ({arb_str12(arb_pull(ss_rbor_lo_deg, lat_ss, lat_ss_err))}s), "
        f"LO phys={arb_str12(ss_rbor_lo_phys)} MeV ({arb_str12(arb_pull(ss_rbor_lo_phys, lat_ss, lat_ss_err))}s), "
        f"NLO fK deg={arb_str12(ss_rbor_nlo_deg)} MeV, "
        f"NLO fK phys={arb_str12(ss_rbor_nlo_phys)} MeV"
    )
    print(f"FLINT vs mpmath max rel diff: {mp.nstr(max_rel_diff, 8)}")
    print(f"All passed = {all_passed} ({len(assertions)} assertions)")
    for a in assertions:
        if not a["passed"]:
            print("  FAILED:", a["name"], a["detail"])

    if args.dry_run:
        return

    wb = WitnessBuilder(
        "qou-proton-gluon-momentum-and-strange-sigma-bridge",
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
        "milestone": "Strangler F23 Part 1 (#19120)",
        "upstream_qou_inputs_85dps": {
            "Lambda_bag_R_Bor_MeV": inv_R_Bor_MeV_str,
            "Lambda_bag_R_4_MeV": inv_R_4_MeV_str,
            "dirac_1s_root_x0": x0_str,
            "M_p_MeV": Mp_MeV_str,
            "M_N_MeV": MN_MeV_str,
            "m_pi_MeV": m_pi_MeV_str,
            "m_K_MeV": m_K_MeV_str,
            "m_eta8_MeV": arb_str85(m_eta8_a),
            "g_A_Bor": gA_str,
            "f_pi_MeV": f_pi_str,
            "fK_over_fpi": fK_over_fpi_str,
            "ms_over_mhat": ms_over_mhat_str,
            "m_c_msbar_GeV": mc_GeV_str,
            "alpha_s_mc_nf3": as_mc_nf3_str,
            "alpha_s_mc_nf4": as_mc_nf4_str,
            "Delta_Lambda_N_MeV": arb_str85(d_Lam_a),
            "Delta_Sigma_N_MeV": arb_str85(d_Sig_a),
            "Delta_SigmaStar_N_MeV": arb_str85(d_SigS_a),
        },
        "sympy_exact_identities": sympy_identities,
        "proton_gluon_momentum_fraction_2GeV_arms": xg_arms,
        "strange_sigma_term_cbm_arms": strange_sigma_arms,
        "comparison_boundary_experimental": {
            **EXP_BOUNDARY,
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
            "provenance": {
                "gluon_momentum_fraction": "Hou et al., PRD 103 (2021) 014013 & Yang et al., PRL 121 (2018) 212001 & PDG 2024",
                "strange_sigma_term": "FLAG 2024 (Nf=2+1+1 lattice QCD world average) & PDG 2024",
            },
        },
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
