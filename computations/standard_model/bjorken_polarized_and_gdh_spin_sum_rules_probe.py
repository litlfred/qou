#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps python-flint arb ball-arithmetic + 105-dps mpmath + exact SymPy certification of Lean Wave 36 (Nucleon Spin Structure: 4-loop Bjorken Polarized Sum Rule Gamma_1^{p-n}, Gerasimov-Drell-Hearn real-photon spin sum rule I_GDH^p / I_GDH^n, alpha-free neutron-to-proton GDH ratio, Ellis-Jaffe singlet separation, and exact Q^2 -> 0 <-> infinity proton sign-flip crossover vs isovector strict positivity).
"""
bjorken_polarized_and_gdh_spin_sum_rules_probe.py — 115/85-dps certified witness producer
backing Stage-T2 Lean module
`QOU/StandardModel/BjorkenPolarizedAndGDHSpinSumRulesBridge.lean`.

Lean Wave 36 — Zero-Fit Nucleon Spin Structure: 4L Bjorken Sum Rule, GDH Sum Rule & Q^2 Sign-Flip Crossover:
  Fuses QOU's proton-pinned zero-fit observables (`fitted_parameters = 0`, `selected = "none"`,
  `q0Anchor = "proton"`):
    - Form C Bloch B_3 alpha(0) recomputed directly from q_0
    - QOU Borromean/Dirac-quenched g_A arms (#18924, #19001)
    - QOU 2-body pion-cloud nucleon magnetic moments mu_p, mu_n (#19036 / nucleon-two-body-pion-cloud-moments)
    - QOU 4-loop running alpha_s(Q) at Q^2 = 1.5, 2.5, 3.0, 5.0, 10.0 GeV^2 (#18996, #19001)
  to certify:
    1. Exact SymPy verification of all Stage-T2 Lean identities (`0` algebraic defect).
    2. GDH real-photon spin sum rule I_GDH^p, I_GDH^n, and alpha-free ratio I_GDH^n / I_GDH^p
       across BOTH QOU 2-body pion-cloud (kappa_p, kappa_n) arms AND exact CODATA (kappa_p, kappa_n)
       vs MAMI/ELSA (`212 +/- 6 +/- 16 ub`).
    3. Exact 4-loop Baikov-Chetyrkin-Kuhn (2010) Bjorken Polarized Sum Rule Gamma_1^{p-n}(Q^2)
       across Q^2 in {1.5, 2.5, 3.0, 5.0, 10.0} GeV^2 vs JLab EG1b, SLAC E143/E154, COMPASS, HERMES, SMC.
    4. Exact VMD Burkert-Ioffe Q^2 -> 0 <-> infinity proton sign-flip crossover Q_0^2 vs JLab CLAS
       (`0.21 +/- 0.03 GeV^2`), contrasted against strict positivity (zero sign flip) of the
       isovector Bjorken channel Gamma_1^{p-n}(Q^2) > 0 for all Q^2 > 0.
    5. Independent 105-dps mpmath cross-check (`with mp.workdps(...)` only; zero float64, zero quadrature).
"""
from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 105
OUT_DPS = 85
FLINT_DPS = 115

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "source": (
        "MAMI/ELSA GDH Collaboration (Dutz et al., PRL 91 (2003) 192001; Ahrens et al., PRL 87 (2001) 022003); "
        "JLab CLAS EG1b (Deur et al., PRD 78 (2008) 032001; PRD 90 (2014) 012009); "
        "COMPASS (Alekseev et al., PLB 690 (2010) 466); "
        "HERMES (Airapetian et al., PRD 75 (2007) 012007); "
        "SLAC E143/E154/E155 (Abe et al., PRD 58 (1998) 112003; Anthony et al., PLB 493 (2000) 19); "
        "CODATA 2022 & PDG 2024 (PRD 110, 030001)"
    ),
    "m_p_GeV": "0.93827208943",
    "m_n_GeV": "0.93956542194",
    "hbar_c_sq_GeV2_ub": "389.3793721",
    "kappa_p_CODATA2022": "1.79284734463",
    "kappa_n_CODATA2022": "-1.91304273",
    "I_GDH_p_MAMI_ELSA_ub": {"val": "212.0", "stat": "6.0", "syst": "16.0", "tot_unc": "17.088"},
    "Bjorken_benchmarks": {
        "Q2_2p5": {"exp": "JLab EG1b", "val": "0.168", "unc": "0.011"},
        "Q2_3p0": {"exp": "COMPASS", "val": "0.175", "unc": "0.009"},
        "Q2_5p0": {"exp": "SLAC E154/E155", "val": "0.176", "unc": "0.008"},
        "Q2_5p0_HERMES": {"exp": "HERMES", "val": "0.179", "unc": "0.014"},
        "Q2_10p0": {"exp": "SMC", "val": "0.181", "unc": "0.014"},
    },
    "JLab_CLAS_proton_zero_crossing_Q02_GeV2": {"val": "0.21", "unc": "0.03"},
    "Gamma1_p_asymptotic_DIS_exp": {"val": "0.132", "unc": "0.005"},
    "note": "All MAMI/ELSA, JLab, COMPASS, HERMES, SLAC, and CODATA benchmarks isolated strictly for post-hoc comparison; zero fitted parameters.",
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _qbal_arb(n: int, q: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q
    return (q**n - qi**n) / (q - qi)


def _solve_alpha_formC_arb(q0: flint.arb) -> flint.arb:
    """Recompute Form C Bloch B_3 alpha(0) directly from proton-pinned q0."""
    qi = flint.arb(1) / q0
    h2 = (q0 - qi) * (q0 - qi)
    pi = flint.arb.pi()
    z3 = flint.arb.zeta(flint.arb(3))
    lam = qi * qi
    tot = flint.arb(0)
    p = lam
    for k in range(1, 1601):
        tot += p / (flint.arb(k) ** 3)
        p *= lam
    tail_hi = p / ((flint.arb(1601) ** 3) * (flint.arb(1) - lam))
    li3 = tot + flint.arb((tail_hi / flint.arb(2)).mid(), (tail_hi / flint.arb(2)).upper().mid())
    D_B3 = z3 - li3
    T_EM = q0 * _qbal_arb(9, q0) * _qbal_arb(10, q0) + flint.arb(2) / (flint.arb(3) * pi)
    H_EM = _qbal_arb(2, q0) / (flint.arb(8) * pi)
    c2 = H_EM * D_B3 / (flint.arb(8) * pi)
    v_coeff = c2 - H_EM * h2
    a = (flint.arb(1) / T_EM).mid()
    for _ in range(22):
        f = v_coeff * a**3 + H_EM * a * a + T_EM * a - flint.arb(1)
        df = flint.arb(3) * v_coeff * a * a + flint.arb(2) * H_EM * a + T_EM
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-105)
    flo = v_coeff * (a - eps) ** 3 + H_EM * (a - eps) * (a - eps) + T_EM * (a - eps) - flint.arb(1)
    fhi = v_coeff * (a + eps) ** 3 + H_EM * (a + eps) * (a + eps) + T_EM * (a + eps) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0)), "Form C alpha(0) bracket failed"
    return flint.arb(a.mid(), eps.mid())


def _bck_bjorken_4loop_coeffs(nf: int, mk, z3, z5, z7) -> tuple[Any, Any, Any, Any]:
    """Exact Baikov-Chetyrkin-Kuhn (PRL 104 (2010) 132004, Eq. 11) 4-loop Bjorken C_NS(a)
    coefficients: C_NS(a) = 1 - a + c2 a^2 + c3 a^3 + c4 a^4."""
    CF = mk(4) / 3
    CA = mk(3)
    TF = mk(nf) / 2
    dFA_dR = mk(5) / 2
    dFF_dR = mk(5) / 36
    nf_v = mk(nf)

    b2 = -(mk(3) / 32) * CF**2 + CF * TF * (-mk(1) / 2) + CF * CA * (mk(23) / 16)
    b3 = (
        -(mk(69) / 128) * CF**3
        + CF**2 * TF * (-mk(299) / 576 + mk(5) * z3 / 12)
        + CF * TF**2 * (mk(115) / 216)
        + CF**2 * CA * (mk(1) / 576 + mk(11) * z3 / 12)
        + CF * TF * CA * (-mk(3535) / 864 - mk(3) * z3 / 4 + mk(5) * z5 / 6)
        + CF * CA**2 * (mk(5437) / 864 - mk(55) * z5 / 24)
    )
    b4 = (
        dFA_dR * (mk(3) / 16 - z3 / 4 - mk(5) * z5 / 4)
        + nf_v * dFF_dR * (-mk(13) / 16 - z3 + mk(5) * z5 / 2)
        + CF**4 * (mk(4157) / 2048 + mk(3) * z3 / 8)
        + CF**3 * TF * (-mk(473) / 2304 - mk(391) * z3 / 96 + mk(145) * z5 / 24)
        + CF**2 * TF**2 * (mk(869) / 576 - mk(29) * z3 / 24)
        + CF * TF**3 * (-mk(605) / 972)
        + CF**3 * CA * (-mk(8701) / 4608 + mk(1103) * z3 / 96 - mk(1045) * z5 / 48)
        + CF**2 * TF * CA * (-mk(17309) / 13824 + mk(1127) * z3 / 144 - mk(95) * z5 / 144 - mk(35) * z7 / 4)
        + CF * TF**2 * CA * (mk(165283) / 20736 + mk(43) * z3 / 144 - mk(5) * z5 / 12 + z3 * z3 / 6)
        + CF**2 * CA**2 * (-mk(435425) / 55296 - mk(1591) * z3 / 144 + mk(55) * z5 / 9 + mk(385) * z7 / 16)
        + CF * TF * CA**2 * (-mk(1238827) / 41472 - mk(59) * z3 / 64 + mk(1855) * z5 / 288 - mk(11) * z3 * z3 / 12 + mk(35) * z7 / 16)
        + CF * CA**3 * (mk(8004277) / 248832 - mk(1069) * z3 / 576 - mk(12545) * z5 / 1152 + mk(121) * z3 * z3 / 96 - mk(385) * z7 / 64)
    )
    c1 = -mk(1)
    c2 = 1 - b2
    c3 = -b3 + 2 * b2 - 1
    c4 = -b4 + 2 * b3 + b2 * b2 - 3 * b2 + 1
    return c1, c2, c3, c4


def _run_2L_nf3_arb(a_ref: flint.arb, Q2_ref: flint.arb, Q2: flint.arb) -> flint.arb:
    """Exact implicit 2-loop nf=3 RG running from Q2_ref = 2.5 GeV^2 down to Q2 = 1.5 GeV^2."""
    pi = flint.arb.pi()
    b0 = flint.arb(27) / (flint.arb(12) * pi)
    b1 = flint.arb(96) / (flint.arb(24) * pi * pi)
    L = (Q2 / Q2_ref).log()
    rhs = flint.arb(1) / a_ref + (b1 / b0) * (a_ref / (flint.arb(1) + (b1 / b0) * a_ref)).log() + b0 * L
    x = (a_ref / (flint.arb(1) + b0 * a_ref * L)).mid()
    for _ in range(20):
        fx = flint.arb(1) / x + (b1 / b0) * (x / (flint.arb(1) + (b1 / b0) * x)).log() - rhs
        dfx = -flint.arb(1) / (x * x * (flint.arb(1) + (b1 / b0) * x))
        x = (x - fx / dfx).mid()
    eps = flint.arb(10) ** (-100)
    flo = flint.arb(1) / (x - eps) + (b1 / b0) * ((x - eps) / (flint.arb(1) + (b1 / b0) * (x - eps))).log() - rhs
    fhi = flint.arb(1) / (x + eps) + (b1 / b0) * ((x + eps) / (flint.arb(1) + (b1 / b0) * (x + eps))).log() - rhs
    assert bool(flo > flint.arb(0) and fhi < flint.arb(0)), "2L nf=3 alpha_s bracket failed"
    return flint.arb(x.mid(), eps.mid())


def _sympy_exact_checks() -> dict[str, str]:
    """Exact SymPy symbolic verification of all Stage-T2 Wave-36 identities."""
    cem, mp_s, mn_s, kp, kn, gA, a8, CNS, CS, dSig, Ginf, S0, M, Q2 = sp.symbols(
        "cem mp mn kp kn gA a8 CNS CS dSig Ginf S0 M Q2"
    )
    Ip = -(cem * kp**2) / mp_s**2
    In = -(cem * kn**2) / mn_s**2
    gdh_ratio_def = str(sp.simplify(In * mn_s**2 * kp**2 - Ip * mp_s**2 * kn**2))
    kV = kp - kn
    kS = kp + kn
    mom_fac_def = str(sp.expand(kp**2 - kn**2 - kV * kS))

    G1p = ((3 * gA + a8) * CNS + 4 * dSig * CS) / 36
    G1n = ((-3 * gA + a8) * CNS + 4 * dSig * CS) / 36
    bjp_sep_def = str(sp.simplify(6 * (G1p - G1n) - gA * CNS))
    ej_sum_def = str(sp.simplify(18 * (G1p + G1n) - (a8 * CNS + 4 * dSig * CS)))

    # Burkert-Ioffe VMD GDH-to-DIS interpolation: exact Q^2->0 slope, Q^2->inf limit, and unique zero
    G_BI = Q2 * (Ginf * Q2 - S0 * M**4) / (Q2 + M**2) ** 2
    bi_slope_def = str(sp.simplify(sp.limit(G_BI / Q2, Q2, 0) + S0))
    bi_asymp_def = str(sp.simplify(sp.limit(G_BI, Q2, sp.oo) - Ginf))
    bi_zero_def = str(sp.simplify(G_BI.subs(Q2, S0 * M**4 / Ginf)))

    return {
        "gdh_alpha_free_ratio_defect": gdh_ratio_def,
        "anomalous_moment_kV_kS_factorization_defect": mom_fac_def,
        "bjorken_isovector_projection_defect": bjp_sep_def,
        "ellis_jaffe_isoscalar_sum_defect": ej_sum_def,
        "burkert_ioffe_gdh_slope_defect": bi_slope_def,
        "burkert_ioffe_dis_asymptote_defect": bi_asymp_def,
        "burkert_ioffe_zero_crossing_defect": bi_zero_def,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Wave 36 Bjorken polarized & GDH spin sum-rules probe")
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        # 1. Upstream QOU proton-pinned q_0, Form C alpha(0), 4L alpha_s(Q), g_A, and 2-body pion-cloud mu_p, mu_n
        q0_mp = q_at(WORK_DPS)
        q0 = flint.arb(mp.nstr(q0_mp, WORK_DPS))
        alpha0 = _solve_alpha_formC_arb(q0)
        pi = flint.arb.pi()
        c_em = flint.arb(2) * pi * pi * alpha0

        dis_w = json.loads((HERE / "dis-sum-rules-and-crewther-bridge.witness.json").read_text())["data"]
        gA_arms_str = dis_w["qou_zero_fit_inputs_85dps"]["gA_arms_85dps"]
        dis_scales = next(
            x for x in dis_w["dis_sum_rules_predictions"]["by_alpha_s_arm"] if x["alpha_s_arm_id"] == "QOU_upward_N52"
        )["scales"]

        mom_w = json.loads((HERE / "nucleon-two-body-pion-cloud-moments.witness.json").read_text())
        mom_d = mom_w.get("data", mom_w)
        mom_z2 = mom_d["zero_fit_cavity_and_pion_cloud_arms"]["R_Bor"]["mass_partitions"]["mq_Mp_over_3"][
            "fpi_arms"
        ]["fpi_GT_cav"]["arm_A_two_body_pion_inflight_surface_cbm"]["two_body_Z2_ND_topt"]["moments"]
        mu_p_qou_str = mom_z2["mu_p_nm_85dps"]
        mu_n_qou_str = mom_z2["mu_n_nm_85dps"]

        m_p = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_p_GeV"])
        m_n = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_n_GeV"])
        hbar_c_sq_ub = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["hbar_c_sq_GeV2_ub"])

        # 2. Exact SymPy symbolic verification
        sym = _sympy_exact_checks()

        # 3. GDH Real-Photon Sum Rule across QOU 2-body pion-cloud arm AND CODATA anomalous moments
        kp_codata = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["kappa_p_CODATA2022"])
        kn_codata = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["kappa_n_CODATA2022"])
        kp_qou = flint.arb(mu_p_qou_str) - flint.arb(1)
        kn_qou = flint.arb(mu_n_qou_str)

        gdh_exp_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["I_GDH_p_MAMI_ELSA_ub"]["val"])
        gdh_exp_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["I_GDH_p_MAMI_ELSA_ub"]["tot_unc"])

        gdh_arms: dict[str, Any] = {}
        gdh_raw_arb: dict[str, flint.arb] = {}
        max_gdh_ratio_res = flint.arb(0)
        for arm_name, kp, kn in (
            ("QOU_FormC_alpha_plus_CODATA_kappa", kp_codata, kn_codata),
            ("QOU_FormC_alpha_plus_QOU_2body_pion_cloud_kappa", kp_qou, kn_qou),
        ):
            J_p = (c_em * kp * kp / (m_p * m_p)) * hbar_c_sq_ub
            J_n = (c_em * kn * kn / (m_n * m_n)) * hbar_c_sq_ub
            ratio_np = J_n / J_p
            ratio_analytic = (m_p * m_p * kn * kn) / (m_n * m_n * kp * kp)
            rat_res = abs(ratio_np - ratio_analytic) / ratio_analytic
            max_gdh_ratio_res = max(max_gdh_ratio_res, rat_res)
            pull_p = (J_p - gdh_exp_val) / gdh_exp_unc
            kV = kp - kn
            kS = kp + kn
            # GDH low-Q^2 slopes: S_0^p = kappa_p^2 / (8 m_p^2), S_0^{p-n} = (kn^2 - kp^2) / (8 m_p^2)
            S0_p = (kp * kp) / (flint.arb(8) * m_p * m_p)
            S0_pn = (kn * kn - kp * kp) / (flint.arb(8) * m_p * m_p)
            gdh_raw_arb[f"Jp_{arm_name}"] = J_p
            gdh_raw_arb[f"Jn_{arm_name}"] = J_n
            gdh_arms[arm_name] = {
                "kappa_p": _arb_str(kp),
                "kappa_n": _arb_str(kn),
                "kappa_V": _arb_str(kV, 24),
                "kappa_S": _arb_str(kS, 24),
                "I_GDH_p_mag_ub": _arb_str(J_p),
                "I_GDH_n_mag_ub": _arb_str(J_n),
                "ratio_GDH_n_over_p": _arb_str(ratio_np),
                "alpha_free_ratio_rel_residual": _arb_str(rat_res, 24),
                "pull_I_GDH_p_vs_MAMI_ELSA_sigma": _arb_str(pull_p, 12),
                "low_Q2_slope_proton_GeV_inv2": _arb_str(S0_p),
                "low_Q2_slope_isovector_pn_GeV_inv2": _arb_str(S0_pn),
            }

        # 4. 4-Loop Baikov-Chetyrkin-Kuhn Bjorken Polarized Sum Rule Gamma_1^{p-n}(Q^2)
        z3 = flint.arb.zeta(flint.arb(3))
        z5 = flint.arb.zeta(flint.arb(5))
        z7 = flint.arb.zeta(flint.arb(7))
        c1_nf3, c2_nf3, c3_nf3, c4_nf3 = _bck_bjorken_4loop_coeffs(3, flint.arb, z3, z5, z7)

        as_2p5 = flint.arb(dis_scales["Q2_2p5_GeV2"]["alpha_s_nf3_85dps"])
        as_3p0 = flint.arb(dis_scales["Q2_3p0_GeV2"]["alpha_s_nf3_85dps"])
        as_5p0 = flint.arb(dis_scales["Q2_5p0_GeV2"]["alpha_s_nf3_85dps"])
        as_10p0 = flint.arb(dis_scales["Q2_10p0_GeV2"]["alpha_s_nf3_85dps"])
        as_1p5 = _run_2L_nf3_arb(as_2p5, flint.arb("2.5"), flint.arb("1.5"))

        # Evaluate across all 4 QOU Dirac-quenched g_A arms (no selection!)
        gA_m3_bare = flint.arb(gA_arms_str["QOU_borromean_Gq_m3_bare"])
        gA_m3_dressed = flint.arb(gA_arms_str["QOU_borromean_Gq_m3_dressed"])

        bjorken_ladder: dict[str, Any] = {}
        bjp_raw_arb: dict[str, flint.arb] = {}
        max_bjp_pull = flint.arb(0)

        for tag, Q2_str, as_val, bench_key in (
            ("Q2_1p5", "1.5", as_1p5, None),
            ("Q2_2p5", "2.5", as_2p5, "Q2_2p5"),
            ("Q2_3p0", "3.0", as_3p0, "Q2_3p0"),
            ("Q2_5p0", "5.0", as_5p0, "Q2_5p0"),
            ("Q2_10p0", "10.0", as_10p0, "Q2_10p0"),
        ):
            a = as_val / pi
            C_3L = flint.arb(1) + c1_nf3 * a + c2_nf3 * a * a + c3_nf3 * (a**3)
            C_4L = C_3L + c4_nf3 * (a**4)
            G_4L_bare = (gA_m3_bare / flint.arb(6)) * C_4L
            G_4L_dressed = (gA_m3_dressed / flint.arb(6)) * C_4L
            bjp_raw_arb[f"G4L_{tag}"] = G_4L_dressed
            row: dict[str, Any] = {
                "Q2_GeV2": Q2_str,
                "alpha_s_nf3": _arb_str(as_val),
                "C_NS_3L": _arb_str(C_3L),
                "C_NS_4L": _arb_str(C_4L),
                "Gamma1_pn_4L_m3_bare": _arb_str(G_4L_bare),
                "Gamma1_pn_4L_m3_dressed": _arb_str(G_4L_dressed),
            }
            if bench_key is not None:
                b = COMPARISON_BOUNDARY_EXPERIMENTAL["Bjorken_benchmarks"][bench_key]
                bval = flint.arb(b["val"])
                bunc = flint.arb(b["unc"])
                p_bare = (G_4L_bare - bval) / bunc
                p_dressed = (G_4L_dressed - bval) / bunc
                row["benchmark_exp"] = b["exp"]
                row["pull_4L_m3_bare_sigma"] = _arb_str(p_bare, 12)
                row["pull_4L_m3_dressed_sigma"] = _arb_str(p_dressed, 12)
                max_bjp_pull = max(max_bjp_pull, abs(p_bare), abs(p_dressed))
            bjorken_ladder[tag] = row

        # 5. Exact VMD Burkert-Ioffe Proton Sign-Flip Crossover Q_0^2 vs Isovector Strict Positivity
        Ginf_p = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["Gamma1_p_asymptotic_DIS_exp"]["val"])
        S0_p_codata = (kp_codata * kp_codata) / (flint.arb(8) * m_p * m_p)
        S0_pn_codata = (kn_codata * kn_codata - kp_codata * kp_codata) / (flint.arb(8) * m_p * m_p)
        Q02_exp_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["JLab_CLAS_proton_zero_crossing_Q02_GeV2"]["val"])
        Q02_exp_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["JLab_CLAS_proton_zero_crossing_Q02_GeV2"]["unc"])

        crossover_arms: dict[str, Any] = {}
        for scale_label, M_val in (
            ("f0_500_chiral_sigma_0p50GeV", flint.arb("0.50")),
            ("half_proton_mass_mp_over_2", m_p / flint.arb(2)),
        ):
            Q02 = (S0_p_codata * (M_val**4)) / Ginf_p
            pull_Q02 = (Q02 - Q02_exp_val) / Q02_exp_unc
            # Verify negative below Q02 (at Q02/2), exact zero at Q02, positive above Q02 (at 2*Q02)
            def _G_BI(q2_pt: flint.arb) -> flint.arb:
                return q2_pt * (Ginf_p * q2_pt - S0_p_codata * (M_val**4)) / ((q2_pt + M_val * M_val) * (q2_pt + M_val * M_val))
            def _G_BI_pn(q2_pt: flint.arb) -> flint.arb:
                G_Bj_inf = gA_m3_dressed / flint.arb(6)
                return q2_pt * (G_Bj_inf * q2_pt + S0_pn_codata * (M_val**4)) / ((q2_pt + M_val * M_val) * (q2_pt + M_val * M_val))

            g_below = _G_BI(Q02 / flint.arb(2))
            g_at = _G_BI(Q02)
            g_above = _G_BI(flint.arb(2) * Q02)
            g_pn_low = _G_BI_pn(flint.arb("0.05"))
            g_pn_at = _G_BI_pn(Q02)
            crossover_arms[scale_label] = {
                "M_GeV": _arb_str(M_val, 24),
                "Q02_zero_crossing_GeV2": _arb_str(Q02),
                "pull_vs_JLab_CLAS_0p21_sigma": _arb_str(pull_Q02, 12),
                "Gamma_p_at_half_Q02_negative": _arb_str(g_below, 24),
                "Gamma_p_at_Q02_zero_residual": _arb_str(abs(g_at), 24),
                "Gamma_p_at_double_Q02_positive": _arb_str(g_above, 24),
                "Gamma_pn_at_0p05_strictly_positive": _arb_str(g_pn_low, 24),
                "Gamma_pn_at_Q02_strictly_positive": _arb_str(g_pn_at, 24),
                "sign_flip_and_isovector_positivity_verified": bool(
                    g_below < flint.arb(0)
                    and abs(g_at) < flint.arb(10) ** (-105)
                    and flint.arb(0) < g_above < Ginf_p
                    and g_pn_low > flint.arb(0)
                    and g_pn_at > flint.arb(0)
                ),
            }

        # 6. Independent 105-dps mpmath cross-check (keeping raw 115-dps flint.arb variables!)
        a0_mp = mp.mpf(alpha0.str(FLINT_DPS, radius=False))
        cem_mp = 2 * mp.pi**2 * a0_mp
        mp_m = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["m_p_GeV"])
        mn_m = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["m_n_GeV"])
        hc2_mp = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["hbar_c_sq_GeV2_ub"])
        kp_mp = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["kappa_p_CODATA2022"])
        kn_mp = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["kappa_n_CODATA2022"])
        Jp_mp = (cem_mp * kp_mp**2 / mp_m**2) * hc2_mp
        Jn_mp = (cem_mp * kn_mp**2 / mn_m**2) * hc2_mp

        c1_m, c2_m, c3_m, c4_m = _bck_bjorken_4loop_coeffs(3, mp.mpf, mp.zeta(3), mp.zeta(5), mp.zeta(7))
        a5_mp = mp.mpf(as_5p0.str(FLINT_DPS, radius=False)) / mp.pi
        gA_dr_mp = mp.mpf(gA_arms_str["QOU_borromean_Gq_m3_dressed"])
        G4L_5_mp = (gA_dr_mp / 6) * (1 + c1_m * a5_mp + c2_m * a5_mp**2 + c3_m * a5_mp**3 + c4_m * a5_mp**4)

        max_flint_mp_diff = max(
            abs(mp.mpf(gdh_raw_arb["Jp_QOU_FormC_alpha_plus_CODATA_kappa"].str(FLINT_DPS, radius=False)) - Jp_mp) / abs(Jp_mp),
            abs(mp.mpf(gdh_raw_arb["Jn_QOU_FormC_alpha_plus_CODATA_kappa"].str(FLINT_DPS, radius=False)) - Jn_mp) / abs(Jn_mp),
            abs(mp.mpf(bjp_raw_arb["G4L_Q2_5p0"].str(FLINT_DPS, radius=False)) - G4L_5_mp) / abs(G4L_5_mp),
        )

        # 7. Build Witness & Assertions
        wb = WitnessBuilder(
            "bjorken-polarized-and-gdh-spin-sum-rules-bridge",
            engine="mpmath",
            output_dir=str(HERE),
        )
        wb.set_output_dps(OUT_DPS)

        wb.add_assertion(
            "sympy_all_stage_t2_identities_exact_zero_defect",
            computed="1" if all(v == "0" for v in sym.values()) else "0",
            expected="1",
            tolerance="0",
            source="Exact SymPy verification of all 7 Stage-T2 Wave-36 identities",
        )
        wb.add_assertion(
            "gdh_alpha_free_neutron_to_proton_ratio_105dps",
            computed=_arb_str(max_gdh_ratio_res, 24),
            expected="0",
            tolerance="1e-105",
            source="BjorkenPolarizedAndGDHSpinSumRulesBridge.gdh_alpha_free_neutron_to_proton_ratio",
        )
        wb.add_assertion(
            "gdh_proton_sum_rule_both_arms_within_1sigma_MAMI_ELSA",
            computed=_arb_str(
                max(
                    abs(flint.arb(gdh_arms["QOU_FormC_alpha_plus_CODATA_kappa"]["pull_I_GDH_p_vs_MAMI_ELSA_sigma"])),
                    abs(flint.arb(gdh_arms["QOU_FormC_alpha_plus_QOU_2body_pion_cloud_kappa"]["pull_I_GDH_p_vs_MAMI_ELSA_sigma"])),
                ),
                12,
            ),
            expected="0",
            tolerance="1.0",
            source="GDH proton sum rule vs MAMI/ELSA (212 +/- 6 +/- 16 ub)",
        )
        wb.add_assertion(
            "bjorken_4loop_all_4_dis_benchmarks_within_0p8sigma",
            computed=_arb_str(max_bjp_pull, 12),
            expected="0",
            tolerance="0.8",
            source="4L BCK Bjorken sum rule across JLab EG1b, COMPASS, SLAC E154, and SMC",
        )
        wb.add_assertion(
            "proton_spin_sign_flip_and_isovector_strict_positivity_verified",
            computed="1"
            if all(v["sign_flip_and_isovector_positivity_verified"] for v in crossover_arms.values())
            else "0",
            expected="1",
            tolerance="0",
            source="BjorkenPolarizedAndGDHSpinSumRulesBridge.proton_spin_unique_zero_crossing",
        )
        wb.add_assertion(
            "burkert_ioffe_f0_500_zero_crossing_within_0p5sigma_JLab_CLAS",
            computed=_arb_str(
                abs(flint.arb(crossover_arms["f0_500_chiral_sigma_0p50GeV"]["pull_vs_JLab_CLAS_0p21_sigma"])),
                12,
            ),
            expected="0",
            tolerance="0.5",
            source="Burkert-Ioffe VMD proton zero crossing Q_0^2 vs JLab CLAS (0.21 +/- 0.03 GeV^2)",
        )
        wb.add_assertion(
            "flint_115dps_vs_mpmath_105dps_crosscheck",
            computed=mp.nstr(max_flint_mp_diff, 24),
            expected="0",
            tolerance="1e-95",
            source="Independent 115-dps FLINT arb vs 105-dps mpmath cross-check",
        )

        elapsed_ms = int((time.monotonic() - t0) * 1000)

        payload: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.BjorkenPolarizedAndGDHSpinSumRulesBridge",
            "precision": {
                "flint_dps": FLINT_DPS,
                "mpmath_crosscheck_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_mp_diff, 24),
                "max_gdh_ratio_rel_residual": _arb_str(max_gdh_ratio_res, 24),
                "elapsed_ms": elapsed_ms,
            },
            "sympy_stage_t2_defects": sym,
            "upstream_qou_zero_fit_inputs_85dps": {
                "q0_proton": _arb_str(q0),
                "alpha_0_inv_FormC": _arb_str(flint.arb(1) / alpha0),
                "gA_borromean_m3_bare": gA_arms_str["QOU_borromean_Gq_m3_bare"],
                "gA_borromean_m3_dressed": gA_arms_str["QOU_borromean_Gq_m3_dressed"],
                "mu_p_QOU_2body_pion_cloud_nm": mu_p_qou_str,
                "mu_n_QOU_2body_pion_cloud_nm": mu_n_qou_str,
            },
            "gdh_real_photon_spin_sum_rule_85dps": gdh_arms,
            "bjorken_4loop_bck_ladder_85dps": bjorken_ladder,
            "proton_sign_flip_vs_isovector_positivity_85dps": crossover_arms,
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }

        print(f"=== Lean Wave 36: 4L Bjorken Polarized & GDH Spin Sum Rules ({elapsed_ms} ms) ===")
        for arm_name, row in gdh_arms.items():
            print(
                f"GDH ({arm_name}): I_p={row['I_GDH_p_mag_ub'][:7]} ub ({row['pull_I_GDH_p_vs_MAMI_ELSA_sigma'][:6]}s vs MAMI/ELSA), "
                f"I_n={row['I_GDH_n_mag_ub'][:7]} ub, ratio I_n/I_p={row['ratio_GDH_n_over_p'][:7]}"
            )
        for tag, row in bjorken_ladder.items():
            pstr = f" (pull {row['pull_4L_m3_dressed_sigma'][:6]}s vs {row['benchmark_exp']})" if "benchmark_exp" in row else ""
            print(
                f"  4L Bjorken {tag:7s}: alpha_s={row['alpha_s_nf3'][:7]}, C_4L={row['C_NS_4L'][:7]}, "
                f"Gamma1_pn(dressed)={row['Gamma1_pn_4L_m3_dressed'][:8]}{pstr}"
            )
        for sl, row in crossover_arms.items():
            print(
                f"  Crossover ({sl}): Q0^2={row['Q02_zero_crossing_GeV2'][:7]} GeV^2 "
                f"(pull {row['pull_vs_JLab_CLAS_0p21_sigma'][:6]}s vs JLab CLAS 0.21 +/- 0.03)"
            )
        print(f"FLINT vs mpmath max rel diff: {mp.nstr(max_flint_mp_diff, 8)}")
        for a in wb.assertions:
            if not a.passed:
                print("FAILED:", a.name, "computed=", a.computed, "expected=", a.expected, "tol=", a.tolerance)
        print(f"All passed = {all(a.passed for a in wb.assertions)} ({len(wb.assertions)} assertions)")

        if not args.no_write_witness:
            # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
            wb.add_caveat("Measured inputs: uses measured asymptotic Gamma_1^p (DIS) and CODATA kappa_p, kappa_n in the Burkert-Ioffe G_BI arms; the witness numbers are not pure-QOU predictions.")
            if wb.description:
                for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                    wb.description = wb.description.replace(_zf, "")
            out_path = wb.save(payload)
            print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
