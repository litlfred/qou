#!/usr/bin/env python3
"""Electron g_e - 2 (a_e) Sub-ppt Precision Lock with Form-C 1/alpha_0,
Cross-Pollination with PR #21804 Quantum Koszul m_rho = 775.311 MeV (+0.22 sigma),
and Pure-QOU g_{rho gamma} Topological Flux Audit (qou-d0g7).

Companion Lean v4.35.0 Stage-T2 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/ElectronGMinus2AndKoszulRhoHvpBridge.lean

Precision & Hygiene Contract:
  - QOU_COMPUTE_DPS = 115, QOU_OUTPUT_DPS = 85 (guard_digits = 30)
  - Dual-engine cross-check: python-flint (arb, 115 dps) vs mpmath (115 dps)
  - Peak-adapted Gauss-Legendre-48/64 quadrature (145-dps Legendre nodes)
  - Exact SymPy symbolic verification of all Stage-T2 Lean ring identities
  - Zero raw float64, zero `import math`, zero external e+e- data in QOU HVP arms,
    zero fitted parameters (`fitted_parameters = 0`), `selected = "none"`,
    `fake_retirements = 0`, `q0Anchor = "proton"`.
"""

from __future__ import annotations

import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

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

import json  # noqa: E402
import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

COMPUTE_DPS = 115
OUTPUT_DPS = 85
arb = flint.arb

# Exact upstream QOU zero-fit parameters (#21767, #21778, #21759/#21768)
DA_HAD5_21767_ARMB_85 = (
    "0.02762532713474638016312552753295960074091436612873778307097324221457877927583982318465"
)
DA_VMD_LIGHT_21767_ARMB_85 = (
    "0.004865289963822469780002078387543354533946260750148383342236491191334483311288740599737"
)
S2_HAT_21778_BIDOUBLET_85 = (
    "0.2313156097903141325620509050858700862577945788823217888048411522855255729310111301636"
)
ALPHA_S_21778_BIDOUBLET_85 = (
    "0.1184705005054531547500310451078931717871884506168279559314112865889496669598382514312"
)
M_PHI_GMO_21767_GEV = "1.01753488023909480320678259702"
M_C_QOU_21767_GEV = "1.27570939104819098548758919460"
M_B_QOU_21767_GEV = "4.09656142026580568866372103113"
SQRT_S0_UD_21767_GEV = "1.28448944028265558570729968379"
SQRT_S0_S_21767_GEV = "1.71788413900085813975745005670"
QOU_MMU_OVER_ME = "206.76828279"   # #21759/#21768
QOU_MTAU_OVER_ME = "3477.4416"     # #21768

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, object] = {
    "source": (
        "X. Fan, T. G. Myers, B. A. D. Sukra, and G. Gabrielse, PRL 130 (2023) 071801; "
        "L. Morel et al., Nature 588 (2020) 61 (Rb-2020); "
        "R. H. Parker et al., Science 360 (2018) 191 (Cs-2018); "
        "CODATA 2022 (Rev. Mod. Phys. 97, 025002); "
        "T. Aoyama, T. Kinoshita, and M. Nio, Atoms 7 (2019) 28; "
        "S. Volkov, Phys. Rev. D 110 (2024) 036001; "
        "PDG 2024 (PRD 110, 030001); WP2020 / BMW2020 / WP2025 / FNAL 2023 & 2025"
    ),
    "a_e_Fan2023": {"val": "0.00115965218059", "unc": "0.00000000000013"},
    "alpha_inv_CODATA2022": {"val": "137.035999177", "unc": "0.000000021"},
    "alpha_inv_Rb2020": {"val": "137.035999206", "unc": "0.000000011"},
    "alpha_inv_Cs2018": {"val": "137.035999046", "unc": "0.000000027"},
    "m_rho_PDG2024_MeV": {"val": "775.26", "unc": "0.23"},
    "Gamma_rho_pipi_PDG2024_MeV": {"val": "149.1", "unc": "0.8"},
    "Gamma_rho_ee_PDG2024_keV": {"val": "7.04", "unc": "0.06"},
    "a_e_HVP_LO_ext_1e12": {"val": "1.860", "unc": "0.015"},
    "a_mu_HVP_LO_WP2020_1e10": {"val": "693.1", "unc": "4.0"},
    "a_mu_HVP_LO_BMW2020_1e10": {"val": "707.5", "unc": "5.5"},
    "a_mu_HVP_LO_WP2025_1e10": {"val": "713.2", "unc": "6.1"},
    "a_mu_exp_FNAL2023_1e11": {"val": "116592059", "unc": "22"},
    "a_mu_exp_FNAL2025_1e11": {"val": "116592071.5", "unc": "14.5"},
    "note": "Isolated strictly for passive post-hoc comparison; zero pass/fail measurement gates.",
}


def s85(x: arb) -> str:
    return x.str(OUTPUT_DPS, radius=False)


def s18(x: arb) -> str:
    return x.str(18, radius=False)


def s14(x: arb) -> str:
    return x.str(14, radius=False)


def arb_to_mp(x: arb) -> mp.mpf:
    return mp.mpf(x.str(COMPUTE_DPS, radius=False))


def qbal_arb(n: int, q: arb) -> arb:
    qi = arb(1) / q
    return (q ** n - qi ** n) / (q - qi)


def solve_alpha_form_c_arb(q0: arb) -> arb:
    qi = arb(1) / q0
    h2 = (q0 - qi) * (q0 - qi)
    pi = arb.pi()
    z3 = arb.zeta(arb(3))
    lam = qi * qi
    tot = arb(0)
    p = lam
    for k in range(1, 1601):
        tot += p / (arb(k) ** 3)
        p *= lam
    tail_hi = p / ((arb(1601) ** 3) * (arb(1) - lam))
    li3 = tot + arb((tail_hi / arb(2)).mid(), (tail_hi / arb(2)).upper().mid())
    D_B3 = z3 - li3
    T_EM = q0 * qbal_arb(9, q0) * qbal_arb(10, q0) + arb(2) / (arb(3) * pi)
    H_EM = qbal_arb(2, q0) / (arb(8) * pi)
    c2 = H_EM * D_B3 / (arb(8) * pi)
    v_coeff = c2 - H_EM * h2
    a = (arb(1) / T_EM).mid()
    for _ in range(24):
        f = v_coeff * a ** 3 + H_EM * a * a + T_EM * a - arb(1)
        df = arb(3) * v_coeff * a * a + arb(2) * H_EM * a + T_EM
        a = (a - f / df).mid()
    eps = arb(10) ** (-108)
    flo = v_coeff * (a - eps) ** 3 + H_EM * (a - eps) ** 2 + T_EM * (a - eps) - arb(1)
    fhi = v_coeff * (a + eps) ** 3 + H_EM * (a + eps) ** 2 + T_EM * (a + eps) - arb(1)
    assert bool(flo < arb(0) and fhi > arb(0)), "Form C alpha(0) bracket failed"
    return arb(a.mid(), eps.mid())


def solve_ew_vev_sigma_neg1_arb(q0: arb) -> arb:
    qi = arb(1) / q0
    h2 = (q0 - qi) * (q0 - qi)
    pi = arb.pi()
    q2 = qbal_arb(2, q0)
    T_EW = q0 * (q2 / arb(2)) * qbal_arb(4, q0) * qbal_arb(6, q0) * qbal_arb(8, q0) + arb(1) / pi
    H_EW = q2 / (arb(8) * pi)
    a = (arb(1) / T_EW).mid()
    for _ in range(24):
        f = h2 * H_EW * a ** 3 - H_EW * a * a + T_EW * a - arb(1)
        df = arb(3) * h2 * H_EW * a * a - arb(2) * H_EW * a + T_EW
        a = (a - f / df).mid()
    eps = arb(10) ** (-108)
    flo = h2 * H_EW * (a - eps) ** 3 - H_EW * (a - eps) ** 2 + T_EW * (a - eps) - arb(1)
    fhi = h2 * H_EW * (a + eps) ** 3 - H_EW * (a + eps) ** 2 + T_EW * (a + eps) - arb(1)
    assert bool(flo < arb(0) and fhi > arb(0)), "Custodial v_weak bracket failed"
    return arb(1) / arb(a.mid(), eps.mid())


def verify_sympy_stage_t2() -> dict[str, str]:
    """Exact SymPy verification of every Stage-T2 identity in ElectronGMinus2AndKoszulRhoHvpBridge.lean."""
    q, mPi2, mp2 = sp.symbols("q mPi2 mp2")
    qi = sp.Integer(1) / q
    q2 = q + qi
    q3 = q ** 2 + 1 + qi ** 2
    h2 = (q - qi) ** 2
    d1 = sp.simplify(q ** 2 * (2 * q3 - 3 * q2) - (q - 1) ** 2 * (2 * q ** 2 + q + 2))
    d2 = sp.simplify(q3 - (3 + h2))
    d3 = sp.simplify(q2 ** 2 - (4 + h2))
    d4 = sp.simplify((q2 ** 2 - q3) - 1)

    mV2 = sp.Rational(2, 3) * mp2
    mRho2 = mPi2 + (q2 / q3) * mp2
    d5 = sp.simplify(3 * q3 * (mRho2 - mV2) - (3 * q3 * mPi2 - (2 * q3 - 3 * q2) * mp2))

    alphaRhoQ = 3 * q2 / q3
    d6 = sp.simplify(q3 * (2 - alphaRhoQ) - (2 * q3 - 3 * q2))

    C1, C2, C3, C4, C5, x1, x2 = sp.symbols("C1 C2 C3 C4 C5 x1 x2")
    P5 = lambda x: C1 * x + C2 * x ** 2 + C3 * x ** 3 + C4 * x ** 4 + C5 * x ** 5
    D5 = (
        C1
        + C2 * (x1 + x2)
        + C3 * (x1 ** 2 + x1 * x2 + x2 ** 2)
        + C4 * (x1 ** 3 + x1 ** 2 * x2 + x1 * x2 ** 2 + x2 ** 3)
        + C5 * (x1 ** 4 + x1 ** 3 * x2 + x1 ** 2 * x2 ** 2 + x1 * x2 ** 3 + x2 ** 4)
    )
    d7 = sp.expand((P5(x2) - P5(x1)) - (x2 - x1) * D5)

    return {
        "quantum_koszul_borromean_factorization": str(d1),
        "q3_equals_3_plus_h2": str(d2),
        "q2_sq_equals_4_plus_h2": str(d3),
        "w_tensor_wstar_q2sq_minus_q3_eq_1": str(d4),
        "koszul_rho_mass_shift_decomposition": str(d5),
        "q_koszul_alpha_rho_softening_defect": str(d6),
        "qed_poly5_finite_difference": str(d7),
    }


def gl_nodes_weights_arb(n: int) -> tuple[list[arb], list[arb]]:
    old_dps = flint.ctx.dps
    flint.ctx.dps = max(old_dps, 145)
    try:
        pi = arb.pi()
        nodes: list[arb] = []
        weights: list[arb] = []
        m = (n + 1) // 2
        for i in range(1, m + 1):
            x = (pi * (arb(i) - arb(1) / arb(4)) / (arb(n) + arb(1) / arb(2))).cos().mid()
            for _ in range(16):
                p0, p1 = arb(1), x
                for k in range(2, n + 1):
                    p0, p1 = p1, (arb(2 * k - 1) * x * p1 - arb(k - 1) * p0) / arb(k)
                dp = arb(n) * (x * p1 - p0) / (x * x - arb(1))
                x = (x - p1 / dp).mid()
            p0, p1 = arb(1), x
            for k in range(2, n + 1):
                p0, p1 = p1, (arb(2 * k - 1) * x * p1 - arb(k - 1) * p0) / arb(k)
            dp = arb(n) * (x * p1 - p0) / (x * x - arb(1))
            w = arb(2) / ((arb(1) - x * x) * dp * dp)
            nodes.append(-x)
            weights.append(w)
            if 2 * i - 1 != n:
                nodes.append(x)
                weights.append(w)
        return nodes, weights
    finally:
        flint.ctx.dps = old_dps


def gl_nodes_weights_mp(n: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    with mp.workdps(145):
        pi = mp.pi
        nodes: list[mp.mpf] = []
        weights: list[mp.mpf] = []
        m = (n + 1) // 2
        for i in range(1, m + 1):
            x = mp.cos(pi * (mp.mpf(i) - mp.mpf("0.25")) / (mp.mpf(n) + mp.mpf("0.5")))
            for _ in range(16):
                p0, p1 = mp.mpf(1), x
                for k in range(2, n + 1):
                    p0, p1 = p1, (mp.mpf(2 * k - 1) * x * p1 - mp.mpf(k - 1) * p0) / mp.mpf(k)
                dp = mp.mpf(n) * (x * p1 - p0) / (x * x - 1)
                x = x - p1 / dp
            p0, p1 = mp.mpf(1), x
            for k in range(2, n + 1):
                p0, p1 = p1, (mp.mpf(2 * k - 1) * x * p1 - mp.mpf(k - 1) * p0) / mp.mpf(k)
            dp = mp.mpf(n) * (x * p1 - p0) / (x * x - 1)
            w = mp.mpf(2) / ((1 - x * x) * dp * dp)
            nodes.append(-x)
            weights.append(w)
            if 2 * i - 1 != n:
                nodes.append(x)
                weights.append(w)
        return nodes, weights


def quad_panels_arb(fn, edges: list[arb], nodes: list[arb], weights: list[arb]) -> arb:
    tot = arb(0)
    for j in range(len(edges) - 1):
        a, b = edges[j], edges[j + 1]
        mid = (a + b) / arb(2)
        half = (b - a) / arb(2)
        sub = arb(0)
        for x, w in zip(nodes, weights):
            sub += w * fn(mid + half * x)
        tot += sub * half
    return tot


def quad_panels_mp(fn, edges: list[mp.mpf], nodes: list[mp.mpf], weights: list[mp.mpf]) -> mp.mpf:
    tot = mp.mpf(0)
    for j in range(len(edges) - 1):
        a, b = edges[j], edges[j + 1]
        mid = (a + b) / 2
        half = (b - a) / 2
        sub = mp.mpf(0)
        for x, w in zip(nodes, weights):
            sub += w * fn(mid + half * x)
        tot += sub * half
    return tot


def K_kernel_arb(s: arb, ml: arb) -> arb:
    r = (arb(4) * ml * ml) / s
    beta = (arb(1) - r).sqrt()
    x = (arb(1) - beta) / (arb(1) + beta)
    t1 = x * x * (arb(1) - x * x / arb(2))
    t2 = (arb(1) + x) ** 2 * (arb(1) + arb(1) / (x * x)) * ((arb(1) + x).log() - x + x * x / arb(2))
    t3 = ((arb(1) + x) / (arb(1) - x)) * x * x * x.log()
    return t1 + t2 + t3


def K_kernel_mp(s: mp.mpf, ml: mp.mpf) -> mp.mpf:
    r = (4 * ml * ml) / s
    beta = mp.sqrt(1 - r)
    x = (1 - beta) / (1 + beta)
    t1 = x * x * (1 - x * x / 2)
    t2 = (1 + x) ** 2 * (1 + 1 / (x * x)) * (mp.log(1 + x) - x + x * x / 2)
    t3 = ((1 + x) / (1 - x)) * x * x * mp.log(x)
    return t1 + t2 + t3


def as_1L_arb(Q: arb, nf: int, Qref: arb, asref: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return asref / (arb(1) + (b0 / (arb(2) * arb.pi())) * asref * (Q / Qref).log())


def gs_h_arb(s: arb, m_pi: arb) -> arb:
    b = (arb(1) - arb(4) * m_pi * m_pi / s).sqrt()
    return (arb(1) / arb.pi()) * b * ((s.sqrt() * (arb(1) + b)) / (arb(2) * m_pi)).log()


def gs_dh_arb(s: arb, m_pi: arb) -> arb:
    b = (arb(1) - arb(4) * m_pi * m_pi / s).sqrt()
    return gs_h_arb(s, m_pi) * (arb(2) * m_pi * m_pi / (s * s * b * b)) + arb(1) / (arb(2) * arb.pi() * s)


def gs_h_mp(s: mp.mpf, m_pi: mp.mpf) -> mp.mpf:
    b = mp.sqrt(1 - 4 * m_pi * m_pi / s)
    return (1 / mp.pi) * b * mp.log((mp.sqrt(s) * (1 + b)) / (2 * m_pi))


def gs_dh_mp(s: mp.mpf, m_pi: mp.mpf) -> mp.mpf:
    b = mp.sqrt(1 - 4 * m_pi * m_pi / s)
    return gs_h_mp(s, m_pi) * (2 * m_pi * m_pi / (s * s * b * b)) + 1 / (2 * mp.pi * s)


def main() -> None:
    set_compute_dps(COMPUTE_DPS)
    flint.ctx.dps = COMPUTE_DPS
    pi = arb.pi()
    z3 = arb.zeta(arb(3))
    z5 = arb.zeta(arb(5))
    ln2 = arb(2).log()

    with mp.workdps(COMPUTE_DPS):
        # 1. SymPy Stage-T2 exact checks
        sym_defects = verify_sympy_stage_t2()
        sym_nonzero = sum(1 for v in sym_defects.values() if v != "0")

        # 2. Pure-QOU inputs
        q0_mp = q_at(COMPUTE_DPS)
        q0 = arb(mp.nstr(q0_mp, COMPUTE_DPS))
        qi = arb(1) / q0
        q2 = qbal_arb(2, q0)
        q3 = qbal_arb(3, q0)
        alpha0 = solve_alpha_form_c_arb(q0)
        alpha0_inv = arb(1) / alpha0
        mp_GeV = arb("0.93827208943")
        N_v = solve_ew_vev_sigma_neg1_arb(q0)
        v_weak = N_v * mp_GeV
        m_e = mp_GeV / arb("1836.15267343")
        m_mu = arb("0.1056583755")
        m_pi = arb("0.13957039")
        MZ = arb("91.1880")

        w_vmd = json.loads((HERE / "vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json").read_text())["data"]
        f_pi = arb(w_vmd["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]) / arb(1000)

        w_g2 = json.loads((HERE / "lepton-gminus2-and-top-width-bridge.witness.json").read_text())["data"]
        a_mu_qed_1e11 = arb(w_g2["muon_amu_qed_ew_bridge_85dps"]["a_mu_QED_5L_times_1e11"])
        a_mu_ew_1e11 = arb(w_g2["muon_amu_qed_ew_bridge_85dps"]["a_mu_EW_1L_plus_2L_CKM_times_1e11"])

        s2_hat = arb(S2_HAT_21778_BIDOUBLET_85)
        as_MZ = arb(ALPHA_S_21778_BIDOUBLET_85)
        m_phi_gmo = arb(M_PHI_GMO_21767_GEV)
        m_c = arb(M_C_QOU_21767_GEV)
        m_b = arb(M_B_QOU_21767_GEV)
        s0_ud = arb(SQRT_S0_UD_21767_GEV) ** 2
        s0_s = arb(SQRT_S0_S_21767_GEV) ** 2
        da_had5_armB = arb(DA_HAD5_21767_ARMB_85)
        da_vmd_armB = arb(DA_VMD_LIGHT_21767_ARMB_85)

        # =====================================================================
        # PILLAR 1: #21804 QUANTUM KOSZUL m_rho & g_{rho gamma} AUDIT (qou-d0g7)
        # =====================================================================
        mV_bor = (arb(2) / arb(3)).sqrt() * mp_GeV
        m_rho_21804 = (m_pi * m_pi + (q2 / q3) * mp_GeV * mp_GeV).sqrt()
        alpha_rho_q = arb(3) * q2 / q3  # q-Koszul coupling (< 2 strictly for all q != 1!)
        softening_ok = bool(arb(3) * q2 < arb(2) * q3 and alpha_rho_q < arb(2) and mV_bor < m_rho_21804)

        b0_21804 = (arb(1) - arb(4) * m_pi * m_pi / (m_rho_21804 ** 2)).sqrt()
        g_rpp_21804 = m_rho_21804 / (arb(2).sqrt() * f_pi)
        Gam_pipi_21804 = (g_rpp_21804 ** 2 * m_rho_21804 / (arb(48) * pi)) * (b0_21804 ** 3)

        # 5 pure-QOU topological/categorical candidates for g_{rho gamma} (selected = "none")
        g_rg_candidates: dict[str, dict[str, str]] = {}
        gam_ee_pdg, gam_ee_unc = arb("7.04"), arb("0.06")
        for cid, g_val, note in [
            ("G1_Sakurai_2strand_GaussBonnet_8pi", (arb(8) * pi).sqrt(), "alpha_rho = r_W = 2 (g^2 = 8 pi)"),
            ("G2_qKoszul_3_q2_over_q3", (arb(12) * pi * q2 / q3).sqrt(), "alpha_rho^(q) = 3 [2]_q/[3]_q = 1.98202 (< 2 strictly)"),
            ("G3_qDeformed_4pi_q2", (arb(4) * pi * q2).sqrt(), "alpha_rho = [2]_q = 2.01090"),
            ("G4_qInverse_16pi_over_q2", (arb(16) * pi / q2).sqrt(), "alpha_rho = 4 / [2]_q = 1.98916"),
            ("G5_KSRF_complete_VMD_g_rpp", g_rpp_21804, "Complete VMD g_{rho gamma} = g_{rho pi pi} = m_rho/(sqrt(2) f_pi)"),
        ]:
            gam_keV = (arb(4) * pi * alpha0 * alpha0 * m_rho_21804 / (arb(3) * g_val * g_val)) * arb("1e6")
            g_rg_candidates[cid] = {
                "note": note,
                "g_rho_gamma": s14(g_val),
                "alpha_rho_eff": s14(g_val * g_val / (arb(4) * pi)),
                "Gamma_rho_ee_keV": s14(gam_keV),
                "sigma_vs_PDG2024_7p04": s14((gam_keV - gam_ee_pdg) / gam_ee_unc),
            }

        # Peak-adapted GL-48 & GL-64 HVP evaluation for BOTH muon (m_mu) and electron (m_e)!
        nodes48, weights48 = gl_nodes_weights_arb(48)
        nodes64, weights64 = gl_nodes_weights_arb(64)

        c2_0 = arb(365) / arb(24) - arb(11) * z3
        c2_nf = arb(11) / arb(12) - (arb(2) / arb(3)) * z3
        c2_3, c2_4, c2_5 = c2_0 - arb(3) * c2_nf, c2_0 - arb(4) * c2_nf, c2_0 - arb(5) * c2_nf
        as_mb = as_1L_arb(m_b, 5, MZ, as_MZ)
        as_mc = as_1L_arb(m_c, 4, m_b, as_mb)

        def hvp_pqcd_tail_arb(s_min: arb, sum_q2: arb, nf: int, Qref: arb, asref: arb, c2: arb, ml: arb, n_w) -> arb:
            nd, wt = n_w
            edges = [arb(0), arb("0.25"), arb("0.5"), arb("0.75"), arb(1)]
            def fn(t: arb) -> arb:
                s = s_min / (t * t)
                Q = s.sqrt()
                a_pi = as_1L_arb(Q, nf, Qref, asref) / pi
                R_s = sum_q2 * (arb(1) + a_pi + c2 * a_pi * a_pi)
                return (arb(2) / t) * K_kernel_arb(s, ml) * R_s
            return (alpha0 * alpha0 / (arb(3) * pi * pi)) * quad_panels_arb(fn, edges, nd, wt)

        # Continuum tails for muon & electron
        a_mu_cont = (
            hvp_pqcd_tail_arb(s0_ud, arb(5) / arb(3), 3, m_c, as_mc, c2_3, m_mu, (nodes48, weights48))
            + hvp_pqcd_tail_arb(s0_s, arb(1) / arb(3), 3, m_c, as_mc, c2_3, m_mu, (nodes48, weights48))
            + hvp_pqcd_tail_arb(arb(4) * m_c * m_c, arb(4) / arb(3), 4, m_c, as_mc, c2_4, m_mu, (nodes48, weights48))
            + hvp_pqcd_tail_arb(arb(4) * m_b * m_b, arb(1) / arb(3), 5, m_b, as_mb, c2_5, m_mu, (nodes48, weights48))
        )
        a_e_cont = (
            hvp_pqcd_tail_arb(s0_ud, arb(5) / arb(3), 3, m_c, as_mc, c2_3, m_e, (nodes48, weights48))
            + hvp_pqcd_tail_arb(s0_s, arb(1) / arb(3), 3, m_c, as_mc, c2_3, m_e, (nodes48, weights48))
            + hvp_pqcd_tail_arb(arb(4) * m_c * m_c, arb(4) / arb(3), 4, m_c, as_mc, c2_4, m_e, (nodes48, weights48))
            + hvp_pqcd_tail_arb(arb(4) * m_b * m_b, arb(1) / arb(3), 5, m_b, as_mb, c2_5, m_e, (nodes48, weights48))
        )

        u_max_ud = (arb(1) - arb(4) * m_pi * m_pi / s0_ud).sqrt()
        s_th = arb(4) * m_pi * m_pi

        def eval_koszul_hvp_arm(m_rho: arb, g_rg: arb, use_gs: bool, n_w) -> dict[str, arb]:
            nd, wt = n_w
            m2 = m_rho * m_rho
            b0 = (arb(1) - s_th / m2).sqrt()
            k0 = m_rho * b0 / arb(2)
            g_rpp = m_rho / (arb(2).sqrt() * f_pi)
            r_rat = g_rpp / g_rg
            Gam = (g_rpp ** 2 * m_rho / (arb(48) * pi)) * (b0 ** 3)
            h0 = gs_h_arb(m2, m_pi)
            dh0 = gs_dh_arb(m2, m_pi)
            edges = [
                arb(0), arb("0.20"), arb("0.33"), arb("0.45"), arb("0.57"), arb("0.68"),
                arb("0.75"), arb("0.785"), arb("0.82"), arb("0.855"), arb("0.870"),
                arb("0.885"), arb("0.900"), arb("0.912"), arb("0.917"), arb("0.922"),
                arb("0.927"), arb("0.930"), b0.mid(), arb("0.9355"), arb("0.938"),
                arb("0.944"), arb("0.950"), arb("0.957"), arb("0.965"), u_max_ud,
            ]

            def R_u(u: arb) -> arb:
                s = s_th / (arb(1) - u * u)
                k = s.sqrt() * u / arb(2)
                Gam_s = Gam * (m2 / s) * (k / k0) ** 3
                if use_gs:
                    h = gs_h_arb(s, m_pi)
                    f_s = (Gam * m2 / (k0 ** 3)) * (k * k * (h - h0) + (m2 - s) * k0 * k0 * dh0)
                    num2 = (m2 + f_s + (r_rat - arb(1)) * s) ** 2 + (m_rho * Gam_s) ** 2
                    den2 = (m2 - s + f_s) ** 2 + (m_rho * Gam_s) ** 2
                else:
                    num2 = (m2 + (r_rat - arb(1)) * s) ** 2 + (m_rho * Gam_s) ** 2
                    den2 = (m2 - s) ** 2 + (m_rho * Gam_s) ** 2
                return (arb(1) / arb(4)) * (u ** 3) * (num2 / den2)

            a_mu_pp = (alpha0 ** 2 / (arb(3) * pi ** 2)) * quad_panels_arb(
                lambda u: K_kernel_arb(s_th / (arb(1) - u * u), m_mu) * (arb(2) * u / (arb(1) - u * u)) * R_u(u),
                edges, nd, wt,
            )
            a_e_pp = (alpha0 ** 2 / (arb(3) * pi ** 2)) * quad_panels_arb(
                lambda u: K_kernel_arb(s_th / (arb(1) - u * u), m_e) * (arb(2) * u / (arb(1) - u * u)) * R_u(u),
                edges, nd, wt,
            )
            da_pp = (alpha0 / (arb(3) * pi)) * quad_panels_arb(
                lambda u: (arb(2) * u / (arb(1) - u * u)) * R_u(u) * (MZ * MZ / (MZ * MZ - s_th / (arb(1) - u * u))),
                edges, nd, wt,
            )
            alpha_rho_eff = g_rg * g_rg / (arb(4) * pi)
            da_om = (alpha0 / alpha_rho_eff) * (arb(1) / arb(9))
            da_ph = (alpha0 / alpha_rho_eff) * (arb(2) / arb(9))
            a_mu_tot = (
                a_mu_pp
                + (alpha0 / pi) * K_kernel_arb(m2, m_mu) * da_om
                + (alpha0 / pi) * K_kernel_arb(m_phi_gmo ** 2, m_mu) * da_ph
                + a_mu_cont
            )
            a_e_tot = (
                a_e_pp
                + (alpha0 / pi) * K_kernel_arb(m2, m_e) * da_om
                + (alpha0 / pi) * K_kernel_arb(m_phi_gmo ** 2, m_e) * da_ph
                + a_e_cont
            )
            da_had5 = da_had5_armB - da_vmd_armB + da_pp + da_om + da_ph
            return {
                "a_mu_pipi": a_mu_pp,
                "a_mu_HVP_LO": a_mu_tot,
                "a_e_pipi": a_e_pp,
                "a_e_HVP_LO": a_e_tot,
                "da_had5": da_had5,
                "Gamma_KSRF_MeV": Gam * arb(1000),
            }

        k1 = eval_koszul_hvp_arm(m_rho_21804, (arb(8) * pi).sqrt(), True, (nodes48, weights48))
        k1_64 = eval_koszul_hvp_arm(m_rho_21804, (arb(8) * pi).sqrt(), True, (nodes64, weights64))
        k2 = eval_koszul_hvp_arm(m_rho_21804, (arb(12) * pi * q2 / q3).sqrt(), True, (nodes48, weights48))
        k3 = eval_koszul_hvp_arm(m_rho_21804, (arb(8) * pi).sqrt(), False, (nodes48, weights48))
        k4 = eval_koszul_hvp_arm(mV_bor, (arb(8) * pi).sqrt(), True, (nodes48, weights48))
        gl_conv_err = max(
            abs(k1["a_mu_pipi"] - k1_64["a_mu_pipi"]) / k1["a_mu_pipi"],
            abs(k1["a_e_pipi"] - k1_64["a_e_pipi"]) / k1["a_e_pipi"],
        )

        # =====================================================================
        # PILLAR 2: ELECTRON g_e - 2 (a_e) SUB-PPT FORM-C PRECISION LOCK
        # =====================================================================
        li4_half = sum(arb(1) / (arb(k) ** 4 * arb(2) ** k) for k in range(1, 430))
        C1 = arb(1) / arb(2)
        C2 = arb(197) / arb(144) + pi ** 2 / arb(12) - (pi ** 2 / arb(2)) * ln2 + (arb(3) / arb(4)) * z3
        C3 = (
            arb(83) / arb(72) * pi ** 2 * z3
            - arb(215) / arb(24) * z5
            + arb(100) / arb(3) * (li4_half + (ln2 ** 4) / arb(24) - (pi ** 2 * ln2 ** 2) / arb(24))
            - arb(239) / arb(2160) * pi ** 4
            + arb(139) / arb(18) * z3
            - arb(298) / arb(9) * pi ** 2 * ln2
            + arb(17101) / arb(810) * pi ** 2
            + arb(28259) / arb(5184)
        )
        C4 = arb("-1.912245764926445574152647167439830054060873390658725345")
        C5_AKN = arb("6.737")   # Aoyama-Kinoshita-Nio 2019 (6.737 +/- 0.159)
        C5_Vol = arb("5.891")   # Volkov 2024 (5.891 +/- 0.126)

        r_emu = arb(1) / arb(QOU_MMU_OVER_ME)
        r_etau = arb(1) / arb(QOU_MTAU_OVER_ME)
        A2_4_emu = (arb(1) / arb(45)) * r_emu ** 2 + ((arb(1) / arb(70)) * r_emu.log() + arb(9) / arb(1960)) * r_emu ** 4
        A2_4_etau = (arb(1) / arb(45)) * r_etau ** 2 + ((arb(1) / arb(70)) * r_etau.log() + arb(9) / arb(1960)) * r_etau ** 4
        A2_6_emu = arb("-7.3739416e-6")
        A2_6_etau = arb("-6.582e-8")
        A3_6_emutau = arb("1.909e-13")

        ae_EW_1L = (m_e ** 2 / (arb(16) * pi ** 2 * v_weak ** 2)) * (
            arb(5) / arb(3) + (arb(1) / arb(3)) * (arb(1) - arb(4) * s2_hat) ** 2
        )
        ae_EW_2L = ae_EW_1L * (a_mu_ew_1e11 / arb("194.79286946953"))
        ae_had_HO = arb("-0.1584e-12")  # Tier-2 continuum NLO(-0.2234) + NNLO(+0.028) + HLbL(+0.037)

        def eval_ae_arb(ainv: arb, C5_val: arb, ae_hvp_lo: arb) -> arb:
            x = arb(1) / (pi * ainv)
            qed_u = C1 * x + C2 * x ** 2 + C3 * x ** 3 + C4 * x ** 4 + C5_val * x ** 5
            qed_m = (A2_4_emu + A2_4_etau) * x ** 2 + (A2_6_emu + A2_6_etau + A3_6_emutau) * x ** 3
            return qed_u + qed_m + ae_EW_2L + ae_hvp_lo + ae_had_HO

        ae_fan = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["a_e_Fan2023"]["val"])
        ae_fan_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["a_e_Fan2023"]["unc"])
        ainv_cod = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_CODATA2022"]["val"])
        ainv_cod_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_CODATA2022"]["unc"])
        ainv_rb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_Rb2020"]["val"])
        ainv_rb_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_Rb2020"]["unc"])
        ainv_cs = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_Cs2018"]["val"])
        ainv_cs_u = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_Cs2018"]["unc"])

        ae_arms: dict[str, dict[str, str]] = {}
        ae_formC_AKN_K1 = eval_ae_arb(alpha0_inv, C5_AKN, k1["a_e_HVP_LO"])
        ae_rb_AKN_K1 = eval_ae_arb(ainv_rb, C5_AKN, k1["a_e_HVP_LO"])
        ae_cs_AKN_K1 = eval_ae_arb(ainv_cs, C5_AKN, k1["a_e_HVP_LO"])
        ordering_rb_fc_cs_ok = bool(ae_rb_AKN_K1 < ae_formC_AKN_K1 < ae_cs_AKN_K1)

        for aid, ainv_u, c5_u, hvp_u, desc in [
            ("AE1_FormC_AKN19_QOU_HVP_K1", alpha0_inv, C5_AKN, k1["a_e_HVP_LO"], "Form-C 1/alpha_0 + AKN19 C5 + QOU #21804 m_rho RChT-GS (alpha_rho=2)"),
            ("AE2_FormC_Volkov24_QOU_HVP_K1", alpha0_inv, C5_Vol, k1["a_e_HVP_LO"], "Form-C 1/alpha_0 + Volkov24 C5 + QOU #21804 m_rho RChT-GS (alpha_rho=2)"),
            ("AE3_FormC_AKN19_QOU_HVP_K2_qKoszul", alpha0_inv, C5_AKN, k2["a_e_HVP_LO"], "Form-C 1/alpha_0 + AKN19 C5 + QOU #21804 m_rho RChT-GS (q-Koszul alpha_rho)"),
            ("AE4_FormC_AKN19_QOU_HVP_K4_mVbor", alpha0_inv, C5_AKN, k4["a_e_HVP_LO"], "Form-C 1/alpha_0 + AKN19 C5 + classical Borromean m_V=766.1 MeV RChT-GS"),
            ("AE5_FormC_AKN19_ext_HVP_1p860", alpha0_inv, C5_AKN, arb("1.860e-12"), "Form-C 1/alpha_0 + AKN19 C5 + external WP/KNT HVP_LO=1.860e-12 reference"),
            ("AE6_Rb2020_AKN19_QOU_HVP_K1", ainv_rb, C5_AKN, k1["a_e_HVP_LO"], "Rb-2020 1/alpha + AKN19 C5 + QOU HVP K1 comparison"),
            ("AE7_Cs2018_AKN19_QOU_HVP_K1", ainv_cs, C5_AKN, k1["a_e_HVP_LO"], "Cs-2018 1/alpha + AKN19 C5 + QOU HVP K1 comparison"),
        ]:
            val = eval_ae_arb(ainv_u, c5_u, hvp_u)
            diff = val - ae_fan
            ae_arms[aid] = {
                "description": desc,
                "a_e_85dps": s85(val),
                "diff_vs_Fan2023": s14(diff),
                "rel_ppt_vs_Fan2023": s14((diff / ae_fan) * arb("1e12")),
                "sigma_vs_Fan2023_13e_m14": s14(diff / ae_fan_u),
            }

        # Exact Newton inversion of 1/alpha from Fan 2023 using QOU HVP K1 (both AKN19 and Volkov24)
        alpha_inversions: dict[str, dict[str, str]] = {}
        for inv_id, c5_u in [("Fan2023_AKN19_QOU_HVP_K1", C5_AKN), ("Fan2023_Volkov24_QOU_HVP_K1", C5_Vol)]:
            u = alpha0_inv.mid()
            for _ in range(18):
                f = eval_ae_arb(u, c5_u, k1["a_e_HVP_LO"]) - ae_fan
                x = arb(1) / (pi * u)
                df_dx = C1 + arb(2) * C2 * x + arb(3) * C3 * x ** 2 + arb(4) * C4 * x ** 3 + arb(5) * c5_u * x ** 4 + arb(2) * (A2_4_emu + A2_4_etau) * x + arb(3) * (A2_6_emu + A2_6_etau + A3_6_emutau) * x ** 2
                df_du = -df_dx / (pi * u * u)
                u = (u - f / df_du).mid()
            x_f = arb(1) / (pi * u)
            df_dx_f = C1 + arb(2) * C2 * x_f + arb(3) * C3 * x_f ** 2 + arb(4) * C4 * x_f ** 3 + arb(5) * c5_u * x_f ** 4
            u_unc = ae_fan_u / (df_dx_f / (pi * u * u))
            alpha_inversions[inv_id] = {
                "alpha_inv_extracted": s18(u),
                "alpha_inv_unc": s14(u_unc),
                "FormC_pull_sigma": s14((alpha0_inv - u) / u_unc),
            }

        # =====================================================================
        # 3. DUAL-ENGINE CROSS-CHECK (FLINT 115 dps vs mpmath 115 dps)
        # =====================================================================
        nodes48_mp, weights48_mp = gl_nodes_weights_mp(48)
        alpha0_mp = arb_to_mp(alpha0)
        m_e_mp = arb_to_mp(m_e)
        m_mu_mp = arb_to_mp(m_mu)
        m_pi_mp = arb_to_mp(m_pi)
        m_rho_mp = arb_to_mp(m_rho_21804)
        m2_mp = m_rho_mp * m_rho_mp
        s_th_mp = 4 * m_pi_mp * m_pi_mp
        b0_mp = mp.sqrt(1 - s_th_mp / m2_mp)
        k0_mp = m_rho_mp * b0_mp / 2
        g_rpp_mp = m_rho_mp / (mp.sqrt(2) * arb_to_mp(f_pi))
        g_rg_mp = mp.sqrt(8 * mp.pi)
        r_mp = g_rpp_mp / g_rg_mp
        Gam_mp = (g_rpp_mp ** 2 * m_rho_mp / (48 * mp.pi)) * (b0_mp ** 3)
        h0_mp = gs_h_mp(m2_mp, m_pi_mp)
        dh0_mp = gs_dh_mp(m2_mp, m_pi_mp)
        u_max_mp = mp.sqrt(1 - s_th_mp / arb_to_mp(s0_ud))
        edges_mp = [
            mp.mpf(0), mp.mpf("0.20"), mp.mpf("0.33"), mp.mpf("0.45"), mp.mpf("0.57"), mp.mpf("0.68"),
            mp.mpf("0.75"), mp.mpf("0.785"), mp.mpf("0.82"), mp.mpf("0.855"), mp.mpf("0.870"),
            mp.mpf("0.885"), mp.mpf("0.900"), mp.mpf("0.912"), mp.mpf("0.917"), mp.mpf("0.922"),
            mp.mpf("0.927"), mp.mpf("0.930"), b0_mp, mp.mpf("0.9355"), mp.mpf("0.938"),
            mp.mpf("0.944"), mp.mpf("0.950"), mp.mpf("0.957"), mp.mpf("0.965"), u_max_mp,
        ]

        def R_u_mp(u: mp.mpf) -> mp.mpf:
            s = s_th_mp / (1 - u * u)
            k = mp.sqrt(s) * u / 2
            h = gs_h_mp(s, m_pi_mp)
            f_s = (Gam_mp * m2_mp / (k0_mp ** 3)) * (k * k * (h - h0_mp) + (m2_mp - s) * k0_mp * k0_mp * dh0_mp)
            Gam_s = Gam_mp * (m2_mp / s) * (k / k0_mp) ** 3
            num2 = (m2_mp + f_s + (r_mp - 1) * s) ** 2 + (m_rho_mp * Gam_s) ** 2
            den2 = (m2_mp - s + f_s) ** 2 + (m_rho_mp * Gam_s) ** 2
            return mp.mpf("0.25") * (u ** 3) * (num2 / den2)

        a_mu_pp_mp = (alpha0_mp ** 2 / (3 * mp.pi ** 2)) * quad_panels_mp(
            lambda u: K_kernel_mp(s_th_mp / (1 - u * u), m_mu_mp) * (2 * u / (1 - u * u)) * R_u_mp(u),
            edges_mp, nodes48_mp, weights48_mp,
        )
        a_e_pp_mp = (alpha0_mp ** 2 / (3 * mp.pi ** 2)) * quad_panels_mp(
            lambda u: K_kernel_mp(s_th_mp / (1 - u * u), m_e_mp) * (2 * u / (1 - u * u)) * R_u_mp(u),
            edges_mp, nodes48_mp, weights48_mp,
        )
        # Cross-check a_e 5-loop QED polynomial in mpmath
        x_mp = alpha0_mp / mp.pi
        ae_u_mp = (
            arb_to_mp(C1) * x_mp
            + arb_to_mp(C2) * x_mp ** 2
            + arb_to_mp(C3) * x_mp ** 3
            + arb_to_mp(C4) * x_mp ** 4
            + arb_to_mp(C5_AKN) * x_mp ** 5
        )
        ae_u_arb = (
            C1 * (alpha0 / pi)
            + C2 * (alpha0 / pi) ** 2
            + C3 * (alpha0 / pi) ** 3
            + C4 * (alpha0 / pi) ** 4
            + C5_AKN * (alpha0 / pi) ** 5
        )

        dual_errs = {
            "a_mu_pipi_K1_rel": abs(arb_to_mp(k1["a_mu_pipi"]) - a_mu_pp_mp) / a_mu_pp_mp,
            "a_e_pipi_K1_rel": abs(arb_to_mp(k1["a_e_pipi"]) - a_e_pp_mp) / a_e_pp_mp,
            "a_e_5L_univ_rel": abs(arb_to_mp(ae_u_arb) - ae_u_mp) / ae_u_mp,
        }
        max_dual_err = max(dual_errs.values())

        # Pack Pillar 1 Koszul HVP summary table
        wp20, wp20_u = arb("693.1"), arb("4.0")
        bmw20, bmw20_u = arb("707.5"), arb("5.5")
        wp25, wp25_u = arb("713.2"), arb("6.1")
        fnal23, fnal23_u = arb("116592059"), arb("22")
        fnal25, fnal25_u = arb("116592071.5"), arb("14.5")
        hvp_ho_1e11 = arb("-85.9")
        hlbl_wp25_1e11 = arb("115.5")

        def pack_k(kd: dict[str, arb], note: str) -> dict[str, str]:
            a10 = kd["a_mu_HVP_LO"] * arb("1e10")
            tot_mu = a_mu_qed_1e11 + a_mu_ew_1e11 + kd["a_mu_HVP_LO"] * arb("1e11") + hvp_ho_1e11 + hlbl_wp25_1e11
            return {
                "description": note,
                "Gamma_KSRF_MeV": s14(kd["Gamma_KSRF_MeV"]),
                "a_mu_HVP_LO_1e10": s85(a10),
                "sigma_a_mu_HVP_vs_WP2020_693p1": s14((a10 - wp20) / wp20_u),
                "sigma_a_mu_HVP_vs_BMW2020_707p5": s14((a10 - bmw20) / bmw20_u),
                "sigma_a_mu_HVP_vs_WP2025_713p2": s14((a10 - wp25) / wp25_u),
                "a_mu_full_WP25_HLbL_1e11": s14(tot_mu),
                "sigma_full_vs_FNAL2023": s14((tot_mu - fnal23) / fnal23_u),
                "sigma_full_vs_FNAL2025": s14((tot_mu - fnal25) / fnal25_u),
                "a_e_HVP_LO_1e12": s85(kd["a_e_HVP_LO"] * arb("1e12")),
                "Delta_alpha_had5_MZ": s85(kd["da_had5"]),
            }

        koszul_hvp_arms = {
            "K1_21804_mrho_775p31_RChT_GS_alpha_rho_2": pack_k(
                k1, "#21804 Koszul m_rho=775.311 MeV (+0.22 sigma), RChT-GS, Sakurai alpha_rho=2",
            ),
            "K2_21804_mrho_775p31_RChT_GS_qKoszul_alpha_rho": pack_k(
                k2, "#21804 Koszul m_rho=775.311 MeV, RChT-GS, q-Koszul alpha_rho=3[2]_q/[3]_q=1.98202",
            ),
            "K3_21804_mrho_775p31_RChT_BW_alpha_rho_2": pack_k(
                k3, "#21804 Koszul m_rho=775.311 MeV, RChT-BW (f_GS=0), Sakurai alpha_rho=2",
            ),
            "K4_Borromean_mV_766p10_RChT_GS_alpha_rho_2": pack_k(
                k4, "Classical Borromean m_V=766.10 MeV (#21805 Arm H4 reference), RChT-GS, alpha_rho=2",
            ),
        }

    # 4. Emit certified 115/85-dps witness
    wb = WitnessBuilder(
        "electron-ge2-and-koszul-mrho-hvp",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUTPUT_DPS)
    wb.add_assertion(
        name="symbolic_stage_t2_lean_identities_zero_defects",
        computed=str(sym_nonzero),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of all 7 identities in ElectronGMinus2AndKoszulRhoHvpBridge.lean",
    )
    wb.add_assertion(
        name="gl48_vs_gl64_self_convergence_muon_and_electron_hvp",
        computed=s14(gl_conv_err),
        expected="0",
        tolerance="1e-95",
        source="GL-48 vs GL-64 self-convergence on #21804 m_rho RChT-GS 2-pion integrals for both m_mu and m_e",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_agreement",
        computed=mp.nstr(max_dual_err, 15),
        expected="0",
        tolerance="1e-95",
        source="Independent FLINT arb (115 dps) vs mpmath (115 dps) cross-check on a_mu_pipi, a_e_pipi, and 5-loop a_e",
    )
    wb.add_assertion(
        name="lean_koszul_softening_and_rb_formc_cs_ordering_verified",
        computed="2" if (softening_ok and ordering_rb_fc_cs_ok) else "0",
        expected="2",
        tolerance="0",
        source="Lean Theorems 3 & 6 verified: 3[2]_q < 2[3]_q, alpha_rho^(q) < 2, m_V < m_rho(#21804), and a_e(Rb) < a_e(Form-C) < a_e(Cs)",
    )

    payload = {
        "q0Anchor": "proton",
        "q0Value": s85(q0),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.StandardModel.ElectronGMinus2AndKoszulRhoHvpBridge",
        "tier1_vs_tier2_boundary": {
            "tier1_unconditional_qou_algebra": [
                "Exact quantum Koszul-Borromean factorization q^2 (2 [3]_q - 3 [2]_q) = (q - 1)^2 (2 q^2 + q + 2) > 0 proving [2]_q/[3]_q < 2/3 and alpha_rho^(q) = 3[2]_q/[3]_q < 2 for all q > 0, q != 1",
                "W tensor W* self-dual Casimir-Koszul identities [3]_q = 3 + h^2, [2]_q^2 = 4 + h^2, [2]_q^2 - [3]_q = 1",
                "Exact #21804 Koszul-pion mass shift decomposition 3 [3]_q (m_rho^2 - m_V^2) = 3 [3]_q m_pi^2 - (2 [3]_q - 3 [2]_q) m_p^2",
                "Exact 5-loop QED finite-difference factorization and strict antitonicity in 1/alpha proving a_e(Rb-2020) < a_e(Form-C) < a_e(Cs-2018)",
            ],
            "tier2_continuum_eft_bridges_conditional": [
                "qou-d0g7 (OPEN): dynamical derivation of g_{rho gamma}^2 = 8 pi (2-strand Gauss-Bonnet) vs q-Koszul g_{rho gamma}^2 = 12 pi [2]_q/[3]_q and the unitary RChT-GS 2-pion form factor from QOU's Borromean/chiral action",
                "Continuum 4-loop (Laporta 2017) & 5-loop (AKN 2019 / Volkov 2024) QED coefficients, 3-loop mass-dependent QED terms, 2-loop EW factor, and higher-order continuum hadronic NLO/NNLO/HLbL",
            ],
        },
        "symbolic_stage_t2_verification": sym_defects,
        "pillar1_koszul_21804_mrho_and_g_rho_gamma_audit": {
            "m_V_Borromean_MeV": s14(mV_bor * arb(1000)),
            "m_rho_21804_Koszul_MeV": s85(m_rho_21804 * arb(1000)),
            "sigma_m_rho_21804_vs_PDG2024_775p26": s14((m_rho_21804 * arb(1000) - arb("775.26")) / arb("0.23")),
            "Gamma_KSRF_pipi_21804_MeV": s14(Gam_pipi_21804 * arb(1000)),
            "q_Koszul_alpha_rho_3_q2_over_q3": s85(alpha_rho_q),
            "g_rho_gamma_candidates": g_rg_candidates,
            "koszul_hvp_arms": koszul_hvp_arms,
        },
        "pillar2_electron_ge2_sub_ppt_form_c_lock": {
            "alpha_0_inv_FormC_85dps": s85(alpha0_inv),
            "FormC_vs_CODATA2022_sigma": s14((alpha0_inv - ainv_cod) / ainv_cod_u),
            "FormC_vs_CODATA2022_ppb": s14(((alpha0_inv - ainv_cod) / ainv_cod) * arb("1e9")),
            "FormC_vs_Rb2020_sigma": s14((alpha0_inv - ainv_rb) / ainv_rb_u),
            "FormC_vs_Cs2018_sigma": s14((alpha0_inv - ainv_cs) / ainv_cs_u),
            "a_e_EW_1L_QOU": s14(ae_EW_1L),
            "a_e_EW_2L_QOU": s14(ae_EW_2L),
            "a_e_benchmark_arms": ae_arms,
            "alpha_inv_extracted_from_Fan2023": alpha_inversions,
            "rb_formc_cs_strict_ordering_verified": ordering_rb_fc_cs_ok,
        },
        "dual_engine_cross_check_115dps": {
            **{k: mp.nstr(v, 15) for k, v in dual_errs.items()},
            "gl48_vs_gl64_self_convergence_rel": s14(gl_conv_err),
        },
        "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
    }

    out_path = wb.save(payload)
    print(f"Wrote {out_path} (all_passed={all(a.passed for a in wb.assertions)})")


if __name__ == "__main__":
    main()
