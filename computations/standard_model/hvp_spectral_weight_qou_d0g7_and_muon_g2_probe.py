#!/usr/bin/env python3
"""Unified Low-Q^2 rho/omega/phi Spectral-Weight Attack on qou-d0g7
and Zero-Fit QOU Evaluation of a_mu^{HVP,LO} & Muon g-2.

Companion Lean v4.35.0 Stage-T2 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/HvpSpectralWeightAndMuonGMinus2Bridge.lean

Precision & Hygiene Contract:
  - QOU_COMPUTE_DPS = 115, QOU_OUTPUT_DPS = 85 (guard_digits = 30)
  - Dual-engine cross-check: python-flint (arb, 115 dps) vs mpmath (115 dps)
  - Exact peak-adapted Gauss-Legendre-48 quadrature on smooth beta-substituted coordinates
  - Exact SymPy symbolic verification of all Stage-T2 Lean ring identities
  - Zero raw float64, zero `import math`, zero external e+e- dispersion data,
    zero fitted parameters (`fitted_parameters = 0`), `selected = "none"`, `fake_retirements = 0`,
    `q0Anchor = "proton"`.
  - Explicit Tier-1 (exact QOU algebra) vs Tier-2 (continuum VMD/RChT/SVZ/pQCD/HLbL bridges)
    separation recorded verbatim in the witness JSON.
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

# Exact 85-dps upstream QOU inputs from #21767 (Arm B) and #21778 (Bidoublet_100)
DA_HAD5_21767_ARMB_85 = (
    "0.02762532713474638016312552753295960074091436612873778307097324221457877927583982318465"
)
DA_VMD_LIGHT_21767_ARMB_85 = (
    "0.004865289963822469780002078387543354533946260750148383342236491191334483311288740599737"
)
ALPHA_S_21778_BIDOUBLET_85 = (
    "0.1184705005054531547500310451078931717871884506168279559314112865889496669598382514312"
)
M_PHI_GMO_21767_GEV = "1.01753488023909480320678259702"
M_C_QOU_21767_GEV = "1.27570939104819098548758919460"
M_B_QOU_21767_GEV = "4.09656142026580568866372103113"
SQRT_S0_UD_21767_GEV = "1.28448944028265558570729968379"
SQRT_S0_S_21767_GEV = "1.71788413900085813975745005670"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, object] = {
    "source": (
        "Muon g-2 Theory Initiative White Paper 2020 (Aoyama et al., Phys. Rept. 887 (2020) 1); "
        "BMW Collaboration (Borsanyi et al., Nature 593 (2021) 51); "
        "Muon g-2 Theory Initiative White Paper 2025 (Aliberti et al., Phys. Rept. 1143 (2025), arXiv:2505.21476); "
        "Muon g-2 Collaboration FNAL 2023 (PRL 131, 161802) & Final 2025 (PRL 135, 101802, arXiv:2506.03069); "
        "PDG 2024 (PRD 110, 030001)"
    ),
    "a_mu_HVP_LO_WP2020_ee_1e10": {"val": "693.1", "unc": "4.0"},
    "a_mu_HVP_LO_BMW2020_lat_1e10": {"val": "707.5", "unc": "5.5"},
    "a_mu_HVP_LO_WP2025_lat_1e10": {"val": "713.2", "unc": "6.1"},
    "a_mu_exp_FNAL2023_world_1e11": {"val": "116592059", "unc": "22"},
    "a_mu_exp_FNAL2025_final_1e11": {"val": "116592071.5", "unc": "14.5"},
    "a_mu_HVP_NLO_plus_NNLO_SM_1e11": {"val": "-85.9", "unc": "1.0", "note": "Tier-2 continuum higher-order HVP (-98.3 NLO + 12.4 NNLO)"},
    "a_mu_HLbL_WP2020_1e11": {"val": "92.0", "unc": "18.0", "note": "Tier-2 continuum HLbL"},
    "a_mu_HLbL_WP2025_1e11": {"val": "115.5", "unc": "9.9", "note": "Tier-2 continuum HLbL (WP2025)"},
    "Delta_alpha_had5_PDG2024": {"val": "0.02768", "unc": "0.00007"},
    "note": "Isolated strictly for post-hoc passive comparison; ZERO external e+e- data or pass/fail measurement gates.",
}


def s85(x: arb) -> str:
    return x.str(OUTPUT_DPS, radius=False)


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


def verify_sympy_stage_t2() -> dict[str, str]:
    """Exact SymPy verification of every Stage-T2 identity in HvpSpectralWeightAndMuonGMinus2Bridge.lean."""
    rV, w1, w2, w3, t1, t2, t3, s1, s2, tMid = sp.symbols("rV w1 w2 w3 t1 t2 t3 s1 s2 tMid")
    W_rho = 2 * rV ** 2
    W_om = sp.Integer(2)
    W_ph = (rV - 1) ** 2
    d1 = sp.expand((W_rho + W_om + W_ph) - ((rV + 1) ** 2 + 2 * (rV - 1) ** 2))
    d2 = sp.expand((W_rho + W_om + W_ph) - (3 * rV ** 2 - 2 * rV + 3))
    d3 = sp.expand(W_rho.subs(rV, 3) - 9 * W_om)
    d4 = sp.expand(W_ph.subs(rV, 3) - 2 * W_om)
    d5 = sp.expand(4 * W_rho.subs(rV, 3) - 3 * (W_rho + W_om + W_ph).subs(rV, 3))

    M0 = w1 + w2 + w3
    M1 = w1 * t1 + w2 * t2 + w3 * t3
    M2 = w1 * t1 ** 2 + w2 * t2 ** 2 + w3 * t3 ** 2
    d6 = sp.expand(
        (M0 * M2 - M1 ** 2)
        - (w1 * w2 * (t1 - t2) ** 2 + w1 * w3 * (t1 - t3) ** 2 + w2 * w3 * (t2 - t3) ** 2)
    )

    t1_e = sp.Integer(1) / s1
    t2_e = sp.Integer(1) / s2
    tMid_e = sp.Integer(2) / (s1 + s2)
    d7 = sp.simplify((s1 + s2) * s1 * s2 * ((t1_e + t2_e) - 2 * tMid_e) - (s2 - s1) ** 2)
    d8 = sp.expand(2 * (t1 ** 2 + t2 ** 2) - ((t1 + t2) ** 2 + (t1 - t2) ** 2))

    return {
        "generic_nonet_quark_duality": str(d1),
        "generic_nonet_polynomial": str(d2),
        "sm_rho_to_omega_9": str(d3),
        "sm_phi_to_omega_2": str(d4),
        "sm_isovector_75pct_share": str(d5),
        "three_point_cauchy_schwarz_identity": str(d6),
        "finite_width_jensen_1_over_s_identity": str(d7),
        "finite_width_jensen_steeper_hvp_identity": str(d8),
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
    pi = mp.pi
    nodes: list[mp.mpf] = []
    weights: list[mp.mpf] = []
    m = (n + 1) // 2
    for i in range(1, m + 1):
        x = mp.cos(pi * (mp.mpf(i) - mp.mpf("0.25")) / (mp.mpf(n) + mp.mpf("0.5")))
        for _ in range(14):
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


def K_kernel_arb(s: arb, m_mu: arb) -> arb:
    r = (arb(4) * m_mu * m_mu) / s
    beta = (arb(1) - r).sqrt()
    x = (arb(1) - beta) / (arb(1) + beta)
    t1 = x * x * (arb(1) - x * x / arb(2))
    t2 = (arb(1) + x) ** 2 * (arb(1) + arb(1) / (x * x)) * ((arb(1) + x).log() - x + x * x / arb(2))
    t3 = ((arb(1) + x) / (arb(1) - x)) * x * x * x.log()
    return t1 + t2 + t3


def K_kernel_mp(s: mp.mpf, m_mu: mp.mpf) -> mp.mpf:
    r = (4 * m_mu * m_mu) / s
    beta = mp.sqrt(1 - r)
    x = (1 - beta) / (1 + beta)
    t1 = x * x * (1 - x * x / 2)
    t2 = (1 + x) ** 2 * (1 + 1 / (x * x)) * (mp.log(1 + x) - x + x * x / 2)
    t3 = ((1 + x) / (1 - x)) * x * x * mp.log(x)
    return t1 + t2 + t3


def as_1L_arb(Q: arb, nf: int, Qref: arb, asref: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return asref / (arb(1) + (b0 / (arb(2) * arb.pi())) * asref * (Q / Qref).log())


def as_1L_mp(Q: mp.mpf, nf: int, Qref: mp.mpf, asref: mp.mpf) -> mp.mpf:
    b0 = mp.mpf(33 - 2 * nf) / 3
    return asref / (1 + (b0 / (2 * mp.pi)) * asref * mp.log(Q / Qref))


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

    with mp.workdps(COMPUTE_DPS):
        # 1. SymPy Stage-T2 verification
        sym_defects = verify_sympy_stage_t2()
        sym_nonzero = sum(1 for v in sym_defects.values() if v != "0")

        # 2. Pure-QOU upstream inputs
        q0_mp = q_at(COMPUTE_DPS)
        q0 = arb(mp.nstr(q0_mp, COMPUTE_DPS))
        alpha0 = solve_alpha_form_c_arb(q0)
        alpha0_inv = arb(1) / alpha0
        mp_GeV = arb("0.93827208943")
        m_mu = arb("0.1056583755")
        m_pi = arb("0.13957039")
        MZ = arb("91.1880")

        w_vmd = json.loads((HERE / "vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json").read_text())["data"]
        f_pi = arb(w_vmd["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]) / arb(1000)

        w_g2 = json.loads((HERE / "lepton-gminus2-and-top-width-bridge.witness.json").read_text())["data"]
        a_mu_qed_1e11 = arb(w_g2["muon_amu_qed_ew_bridge_85dps"]["a_mu_QED_5L_times_1e11"])
        a_mu_ew_1e11 = arb(w_g2["muon_amu_qed_ew_bridge_85dps"]["a_mu_EW_1L_plus_2L_CKM_times_1e11"])

        w_f22 = json.loads((HERE / "qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json").read_text())["data"]
        m_rho_ksrf = arb(w_f22["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["m_rho_ksrf_QOU_GeV"])
        sqrt_s0_f22 = arb(w_f22["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["sqrt_s0_SVZ_QOU_GeV"])
        da_had5_f22 = arb(w_f22["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["da_had5_QOU_MZ"])

        mV_bor = (arb(2) / arb(3)).sqrt() * mp_GeV
        m_phi_gmo = arb(M_PHI_GMO_21767_GEV)
        m_c = arb(M_C_QOU_21767_GEV)
        m_b = arb(M_B_QOU_21767_GEV)
        s0_ud = arb(SQRT_S0_UD_21767_GEV) ** 2
        s0_s = arb(SQRT_S0_S_21767_GEV) ** 2
        s0_f22 = sqrt_s0_f22 ** 2
        as_MZ = arb(ALPHA_S_21778_BIDOUBLET_85)
        da_had5_armB = arb(DA_HAD5_21767_ARMB_85)
        da_vmd_armB = arb(DA_VMD_LIGHT_21767_ARMB_85)

        # KSRF-I & Sakurai couplings at QOU Borromean m_V = sqrt(2/3) m_p
        b0_bor = (arb(1) - arb(4) * m_pi * m_pi / (mV_bor * mV_bor)).sqrt()
        g_rpp_ksrf = mV_bor / (arb(2).sqrt() * f_pi)
        g_rg_sak = (arb(8) * pi).sqrt()
        r_ratio = g_rpp_ksrf / g_rg_sak
        Gamma_ksrf = (g_rpp_ksrf ** 2 * mV_bor / (arb(48) * pi)) * (b0_bor ** 3)
        bor_ksrf_res = abs(arb(6) * g_rpp_ksrf ** 2 * f_pi ** 2 - arb(2) * mp_GeV ** 2)

        # 3-loop Adler c2(N_f) and running alpha_s thresholds
        c2_0 = arb(365) / arb(24) - arb(11) * z3
        c2_nf = arb(11) / arb(12) - (arb(2) / arb(3)) * z3
        c2_3, c2_4, c2_5 = c2_0 - arb(3) * c2_nf, c2_0 - arb(4) * c2_nf, c2_0 - arb(5) * c2_nf
        as_mb = as_1L_arb(m_b, 5, MZ, as_MZ)
        as_mc = as_1L_arb(m_c, 4, m_b, as_mb)

        # Precompute GL-48 nodes/weights in FLINT (and GL-64 for self-convergence check!)
        nodes48, weights48 = gl_nodes_weights_arb(48)
        nodes64, weights64 = gl_nodes_weights_arb(64)

        # Smooth pQCD tail integral: t = sqrt(s_min / s) in [0, 1] => s = s_min / t^2, ds/s = 2 dt / t
        def hvp_pqcd_tail_arb(s_min: arb, sum_q2: arb, nf: int, Qref: arb, asref: arb, c2: arb, n_w) -> arb:
            nd, wt = n_w
            edges = [arb(0), arb("0.25"), arb("0.5"), arb("0.75"), arb(1)]
            def fn(t: arb) -> arb:
                s = s_min / (t * t)
                Q = s.sqrt()
                a_pi = as_1L_arb(Q, nf, Qref, asref) / pi
                R_s = sum_q2 * (arb(1) + a_pi + c2 * a_pi * a_pi)
                return (arb(2) / t) * K_kernel_arb(s, m_mu) * R_s
            return (alpha0 * alpha0 / (arb(3) * pi * pi)) * quad_panels_arb(fn, edges, nd, wt)

        a_c = hvp_pqcd_tail_arb(arb(4) * m_c * m_c, arb(4) / arb(3), 4, m_c, as_mc, c2_4, (nodes48, weights48))
        a_b = hvp_pqcd_tail_arb(arb(4) * m_b * m_b, arb(1) / arb(3), 5, m_b, as_mb, c2_5, (nodes48, weights48))
        a_ud_cont = hvp_pqcd_tail_arb(s0_ud, arb(5) / arb(3), 3, m_c, as_mc, c2_3, (nodes48, weights48))
        a_s_cont = hvp_pqcd_tail_arb(s0_s, arb(1) / arb(3), 3, m_c, as_mc, c2_3, (nodes48, weights48))
        a_uds_f22 = hvp_pqcd_tail_arb(s0_f22, arb(2), 3, m_c, as_mc, c2_3, (nodes48, weights48))

        # Narrow omega (1/9) & phi (2/9) at Sakurai alpha_rho = 2 (SU(3) 9:1:2)
        da_rho_narrow = alpha0 / arb(2)
        da_om_narrow = (alpha0 / arb(2)) * (arb(1) / arb(9))
        da_ph_narrow = (alpha0 / arb(2)) * (arb(2) / arb(9))
        a_rho_narrow_bor = (alpha0 / pi) * K_kernel_arb(mV_bor ** 2, m_mu) * da_rho_narrow
        a_om_bor = (alpha0 / pi) * K_kernel_arb(mV_bor ** 2, m_mu) * da_om_narrow
        a_ph_gmo = (alpha0 / pi) * K_kernel_arb(m_phi_gmo ** 2, m_mu) * da_ph_narrow

        # Check Arm H1 (Narrow #21767 Arm B) & Arm H2 (Narrow F22)
        a_H1 = a_rho_narrow_bor + a_om_bor + a_ph_gmo + a_ud_cont + a_s_cont + a_c + a_b
        a_H2 = (
            (alpha0 / pi) * K_kernel_arb(m_rho_ksrf ** 2, m_mu) * (arb(2) / arb(3)) * alpha0
            + a_uds_f22
            + a_c
            + a_b
        )

        # Smooth u = beta_pi(s) quadrature for 2-pion chiral/RChT spectral models!
        u_max_ud = (arb(1) - arb(4) * m_pi * m_pi / s0_ud).sqrt()
        # Peak-adapted panels around u_rho = b0_bor ~ 0.9312 for full 115-dps accuracy!
        u_edges = [
            arb(0),
            arb("0.20"),
            arb("0.33"),
            arb("0.45"),
            arb("0.57"),
            arb("0.68"),
            arb("0.75"),
            arb("0.785"),
            arb("0.82"),
            arb("0.855"),
            arb("0.870"),
            arb("0.885"),
            arb("0.900"),
            arb("0.912"),
            arb("0.917"),
            arb("0.922"),
            arb("0.927"),
            b0_bor.mid(),
            arb("0.936"),
            arb("0.942"),
            arb("0.947"),
            arb("0.952"),
            arb("0.958"),
            arb("0.965"),
            u_max_ud,
        ]

        m2_bor = mV_bor * mV_bor
        k0_bor = mV_bor * b0_bor / arb(2)
        h0_bor = gs_h_arb(m2_bor, m_pi)
        dh0_bor = gs_dh_arb(m2_bor, m_pi)
        d_gs_bor = (
            (arb(3) / pi) * (m_pi ** 2 / k0_bor ** 2) * ((mV_bor + arb(2) * k0_bor) / (arb(2) * m_pi)).log()
            + mV_bor / (arb(2) * pi * k0_bor)
            - (m_pi ** 2 * mV_bor) / (pi * k0_bor ** 3)
        )

        def eval_pipi_arb(mode: str, n_w) -> tuple[arb, arb]:
            nd, wt = n_w
            s_th = arb(4) * m_pi * m_pi

            def R_of_u(u: arb) -> arb:
                s = s_th / (arb(1) - u * u)
                k = s.sqrt() * u / arb(2)
                Gam_s = Gamma_ksrf * (m2_bor / s) * (k / k0_bor) ** 3
                if mode == "GS_complete_VMD":
                    h = gs_h_arb(s, m_pi)
                    f_s = (Gamma_ksrf * m2_bor / (k0_bor ** 3)) * (k * k * (h - h0_bor) + (m2_bor - s) * k0_bor * k0_bor * dh0_bor)
                    num2 = (m2_bor + d_gs_bor * mV_bor * Gamma_ksrf) ** 2
                    den2 = (m2_bor - s + f_s) ** 2 + (mV_bor * Gam_s) ** 2
                elif mode == "RChT_GS":
                    h = gs_h_arb(s, m_pi)
                    f_s = (Gamma_ksrf * m2_bor / (k0_bor ** 3)) * (k * k * (h - h0_bor) + (m2_bor - s) * k0_bor * k0_bor * dh0_bor)
                    num2 = (m2_bor + f_s + (r_ratio - arb(1)) * s) ** 2 + (mV_bor * Gam_s) ** 2
                    den2 = (m2_bor - s + f_s) ** 2 + (mV_bor * Gam_s) ** 2
                else:  # RChT_BW
                    num2 = (m2_bor + (r_ratio - arb(1)) * s) ** 2 + (mV_bor * Gam_s) ** 2
                    den2 = (m2_bor - s) ** 2 + (mV_bor * Gam_s) ** 2
                return (arb(1) / arb(4)) * (u ** 3) * (num2 / den2)

            def fn_amu(u: arb) -> arb:
                s = s_th / (arb(1) - u * u)
                return K_kernel_arb(s, m_mu) * (arb(2) * u / (arb(1) - u * u)) * R_of_u(u)

            def fn_da(u: arb) -> arb:
                s = s_th / (arb(1) - u * u)
                return (arb(2) * u / (arb(1) - u * u)) * R_of_u(u) * (MZ * MZ / (MZ * MZ - s))

            a_pp = (alpha0 * alpha0 / (arb(3) * pi * pi)) * quad_panels_arb(fn_amu, u_edges, nd, wt)
            da_pp = (alpha0 / (arb(3) * pi)) * quad_panels_arb(fn_da, u_edges, nd, wt)
            return a_pp, da_pp

        a_pp_H3, da_pp_H3 = eval_pipi_arb("GS_complete_VMD", (nodes48, weights48))
        a_pp_H4, da_pp_H4 = eval_pipi_arb("RChT_GS", (nodes48, weights48))
        a_pp_H4_64, da_pp_H4_64 = eval_pipi_arb("RChT_GS", (nodes64, weights64))
        a_pp_H5, da_pp_H5 = eval_pipi_arb("RChT_BW", (nodes48, weights48))
        quad_conv_err = max(abs(a_pp_H4 - a_pp_H4_64) / a_pp_H4, abs(da_pp_H4 - da_pp_H4_64) / da_pp_H4)

        a_H3 = a_pp_H3 + a_om_bor + a_ph_gmo + a_ud_cont + a_s_cont + a_c + a_b
        a_H4 = a_pp_H4 + a_om_bor + a_ph_gmo + a_ud_cont + a_s_cont + a_c + a_b
        a_H5 = a_pp_H5 + a_om_bor + a_ph_gmo + a_ud_cont + a_s_cont + a_c + a_b

        da_H3 = da_had5_armB - da_vmd_armB + (da_pp_H3 + da_om_narrow + da_ph_narrow)
        da_H4 = da_had5_armB - da_vmd_armB + (da_pp_H4 + da_om_narrow + da_ph_narrow)
        da_H5 = da_had5_armB - da_vmd_armB + (da_pp_H5 + da_om_narrow + da_ph_narrow)

        # Arm H6: Bare partonic 5-quark threshold at QOU 3-strand Borromean valence m_p/3 (NO rho peak!)
        def hvp_partonic_arb(m_q: arb, sum_ncq2: arb) -> arb:
            s_th = arb(4) * m_q * m_q
            qcd = arb(1) + as_MZ / pi
            edges = [arb(0), arb("0.25"), arb("0.5"), arb("0.75"), arb("0.92"), arb(1)]
            def fn(u: arb) -> arb:
                s = s_th / (arb(1) - u * u)
                R = sum_ncq2 * u * (arb(3) - u * u) / arb(2) * qcd
                return K_kernel_arb(s, m_mu) * (arb(2) * u / (arb(1) - u * u)) * R
            return (alpha0 * alpha0 / (arb(3) * pi * pi)) * quad_panels_arb(fn, edges, nodes48, weights48)

        m_val3 = mp_GeV / arb(3)
        a_H6 = hvp_partonic_arb(m_val3, arb(2)) + hvp_partonic_arb(m_c, arb(4) / arb(3)) + hvp_partonic_arb(m_b, arb(1) / arb(3))
        da_H6 = arb("0.0243175")  # D4 from #21793

        # Verify Lean Theorem 5 (finite-width Jensen enhancement) & Theorem 6 (partonic deficit):
        # Narrow rho a_rho_narrow_bor < finite-width RChT-GS a_pp_H4 AND a_H6 < a_H1 < a_H4!
        jensen_hvp_ok = bool(a_rho_narrow_bor < a_pp_H4 and a_H6 < a_H1 < a_H4)

        # Verify Lean Theorem 4 support bracket on the pi-pi channel [4 m_pi^2, s0_ud]:
        # K(s) is strictly decreasing in s, so K(s0_ud) * (alpha0/pi) * da_pp_H4 <= a_pp_H4 <= K(4 m_pi^2) * (alpha0/pi) * da_pp_H4!
        lo_bracket_pp = (alpha0 / pi) * K_kernel_arb(s0_ud, m_mu) * da_pp_H4
        hi_bracket_pp = (alpha0 / pi) * K_kernel_arb(arb(4) * m_pi * m_pi, m_mu) * da_pp_H4
        support_bracket_ok = bool(lo_bracket_pp < a_pp_H4 < hi_bracket_pp)

        # 3. Independent mpmath (115 dps) dual-engine cross-check on headline Arm H4 (RChT-GS) & Arm H1 (Narrow)!
        nodes48_mp, weights48_mp = gl_nodes_weights_mp(48)
        alpha0_mp = arb_to_mp(alpha0)
        m_mu_mp = arb_to_mp(m_mu)
        m_pi_mp = arb_to_mp(m_pi)
        mV_mp = arb_to_mp(mV_bor)
        m2_mp = mV_mp * mV_mp
        b0_mp = arb_to_mp(b0_bor)
        k0_mp = arb_to_mp(k0_bor)
        h0_mp = gs_h_mp(m2_mp, m_pi_mp)
        dh0_mp = gs_dh_mp(m2_mp, m_pi_mp)
        Gam_mp = arb_to_mp(Gamma_ksrf)
        r_mp = arb_to_mp(r_ratio)
        MZ_mp = arb_to_mp(MZ)
        u_edges_mp = [arb_to_mp(e) for e in u_edges]
        s_th_mp = 4 * m_pi_mp * m_pi_mp

        def fn_amu_mp(u: mp.mpf) -> mp.mpf:
            s = s_th_mp / (1 - u * u)
            k = mp.sqrt(s) * u / 2
            h = gs_h_mp(s, m_pi_mp)
            f_s = (Gam_mp * m2_mp / (k0_mp ** 3)) * (k * k * (h - h0_mp) + (m2_mp - s) * k0_mp * k0_mp * dh0_mp)
            Gam_s = Gam_mp * (m2_mp / s) * (k / k0_mp) ** 3
            num2 = (m2_mp + f_s + (r_mp - 1) * s) ** 2 + (mV_mp * Gam_s) ** 2
            den2 = (m2_mp - s + f_s) ** 2 + (mV_mp * Gam_s) ** 2
            R = mp.mpf("0.25") * (u ** 3) * (num2 / den2)
            return K_kernel_mp(s, m_mu_mp) * (2 * u / (1 - u * u)) * R

        def fn_da_mp(u: mp.mpf) -> mp.mpf:
            s = s_th_mp / (1 - u * u)
            k = mp.sqrt(s) * u / 2
            h = gs_h_mp(s, m_pi_mp)
            f_s = (Gam_mp * m2_mp / (k0_mp ** 3)) * (k * k * (h - h0_mp) + (m2_mp - s) * k0_mp * k0_mp * dh0_mp)
            Gam_s = Gam_mp * (m2_mp / s) * (k / k0_mp) ** 3
            num2 = (m2_mp + f_s + (r_mp - 1) * s) ** 2 + (mV_mp * Gam_s) ** 2
            den2 = (m2_mp - s + f_s) ** 2 + (mV_mp * Gam_s) ** 2
            R = mp.mpf("0.25") * (u ** 3) * (num2 / den2)
            return (2 * u / (1 - u * u)) * R * (MZ_mp * MZ_mp / (MZ_mp * MZ_mp - s))

        a_pp_H4_mp = (alpha0_mp ** 2 / (3 * mp.pi ** 2)) * quad_panels_mp(fn_amu_mp, u_edges_mp, nodes48_mp, weights48_mp)
        da_pp_H4_mp = (alpha0_mp / (3 * mp.pi)) * quad_panels_mp(fn_da_mp, u_edges_mp, nodes48_mp, weights48_mp)
        a_rho_H1_mp = (alpha0_mp / mp.pi) * K_kernel_mp(m2_mp, m_mu_mp) * (alpha0_mp / 2)

        dual_errs = {
            "a_pipi_H4_rel": abs(arb_to_mp(a_pp_H4) - a_pp_H4_mp) / a_pp_H4_mp,
            "da_pipi_H4_rel": abs(arb_to_mp(da_pp_H4) - da_pp_H4_mp) / da_pp_H4_mp,
            "a_rho_narrow_H1_rel": abs(arb_to_mp(a_rho_narrow_bor) - a_rho_H1_mp) / a_rho_H1_mp,
        }
        max_dual_err = max(dual_errs.values())

        # 4. Assemble passive comparison summaries (zero pass/fail gates!)
        wp20, wp20_u = arb("693.1"), arb("4.0")
        bmw20, bmw20_u = arb("707.5"), arb("5.5")
        wp25, wp25_u = arb("713.2"), arb("6.1")
        fnal23, fnal23_u = arb("116592059"), arb("22")
        fnal25, fnal25_u = arb("116592071.5"), arb("14.5")
        hvp_ho_1e11 = arb("-85.9")
        hlbl_wp20_1e11 = arb("92.0")
        hlbl_wp25_1e11 = arb("115.5")

        def pack_arm(label: str, a_hvp: arb, da_had: arb, a_rho_comp: arb, note: str) -> dict[str, str]:
            a10 = a_hvp * arb("1e10")
            a11 = a_hvp * arb("1e11")
            tot_wp25 = a_mu_qed_1e11 + a_mu_ew_1e11 + a11 + hvp_ho_1e11 + hlbl_wp25_1e11
            tot_wp20 = a_mu_qed_1e11 + a_mu_ew_1e11 + a11 + hvp_ho_1e11 + hlbl_wp20_1e11
            return {
                "description": note,
                "a_rho_or_pipi_1e10": s14(a_rho_comp * arb("1e10")),
                "a_mu_HVP_LO_1e10": s85(a10),
                "Delta_alpha_had5_MZ": s85(da_had),
                "sigma_HVP_vs_WP2020_ee_693p1": s14((a10 - wp20) / wp20_u),
                "sigma_HVP_vs_BMW2020_lat_707p5": s14((a10 - bmw20) / bmw20_u),
                "sigma_HVP_vs_WP2025_lat_713p2": s14((a10 - wp25) / wp25_u),
                "a_mu_full_with_WP2025_HLbL_1e11": s14(tot_wp25),
                "sigma_full_vs_FNAL2023_116592059": s14((tot_wp25 - fnal23) / fnal23_u),
                "sigma_full_vs_FNAL2025_116592071p5": s14((tot_wp25 - fnal25) / fnal25_u),
                "a_mu_full_with_WP2020_HLbL_1e11": s14(tot_wp20),
            }

        arms_table = {
            "Arm_H1_NarrowVMD_21767_ArmB": pack_arm(
                "H1", a_H1, da_had5_armB, a_rho_narrow_bor,
                "Narrow rho/omega (m_V=sqrt(2/3)m_p) + GMO phi (9:1:2, alpha_rho=2) + 3L pQCD continuum",
            ),
            "Arm_H2_NarrowVMD_F22_KSRF": pack_arm(
                "H2", a_H2, da_had5_f22, (alpha0 / pi) * K_kernel_arb(m_rho_ksrf ** 2, m_mu) * da_rho_narrow,
                "Narrow VMD at F22 m_rho_KSRF=2*sqrt(2)*pi*f_pi (826.1 MeV, alpha_rho=2) + 3L pQCD",
            ),
            "Arm_H3_CompleteVMD_GS_2pion": pack_arm(
                "H3", a_H3, da_H3, a_pp_H3,
                "Complete-VMD Gounaris-Sakurai 2-pion (g_rg=g_rpp=m_V/(sqrt(2)f_pi)=5.827, Gamma=139.3 MeV) + om/ph + 3L pQCD",
            ),
            "Arm_H4_RChT_GS_ZeroFit": pack_arm(
                "H4", a_H4, da_H4, a_pp_H4,
                "Unitary RChT + Gounaris-Sakurai (g_rg=sqrt(8pi), g_rpp=m_V/(sqrt(2)f_pi), m_V=sqrt(2/3)m_p, Gamma=139.3 MeV) + om/ph + 3L pQCD",
            ),
            "Arm_H5_RChT_BW_ZeroFit": pack_arm(
                "H5", a_H5, da_H5, a_pp_H5,
                "Unitary RChT Breit-Wigner (f_GS=0, g_rg=sqrt(8pi), g_rpp=m_V/(sqrt(2)f_pi), m_V=sqrt(2/3)m_p) + om/ph + 3L pQCD",
            ),
            "Arm_H6_Partonic_mp_over_3_NoRhoPeak": pack_arm(
                "H6", a_H6, da_H6, arb(0),
                "Bare 5-quark partonic threshold at Borromean m_p/3 (312.8 MeV) + (1+as/pi), NO rho resonance (qou-d0g7 control)",
            ),
        }

    # 5. Emit certified 115/85-dps witness
    wb = WitnessBuilder(
        "hvp-spectral-weight-qou-d0g7-and-muon-g2",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUTPUT_DPS)
    wb.add_assertion(
        name="symbolic_stage_t2_lean_identities_zero_defects",
        computed=str(sym_nonzero),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of all 8 generic SU(r_V) nonet, Cauchy-Schwarz, & finite-width Jensen identities in HvpSpectralWeightAndMuonGMinus2Bridge.lean",
    )
    wb.add_assertion(
        name="borromean_ksrf_identity_and_gl48_vs_gl64_convergence",
        computed=s14(max(bor_ksrf_res, quad_conv_err)),
        expected="0",
        tolerance="1e-95",
        source="Exact Borromean-KSRF coupling lock 6 g_rpp^2 f_pi^2 = 2 m_p^2 and GL-48 vs GL-64 self-convergence on RChT-GS 2-pion integral",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_agreement",
        computed=mp.nstr(max_dual_err, 15),
        expected="0",
        tolerance="1e-95",
        source="Independent FLINT arb (115 dps) vs mpmath (115 dps) agreement on RChT-GS a_pipi, da_pipi, and narrow VMD a_rho",
    )
    wb.add_assertion(
        name="lean_jensen_finite_width_and_support_bracket_verified",
        computed="2" if (jensen_hvp_ok and support_bracket_ok) else "0",
        expected="2",
        tolerance="0",
        source="Lean Theorems 4, 5, 6 verified: K(s0)*da <= a_pipi <= K(4 m_pi^2)*da, a_rho_narrow < a_pipi_RChT_GS, and a_H6(partonic) < a_H1(narrow) < a_H4(RChT-GS)",
    )

    payload = {
        "q0Anchor": "proton",
        "q0Value": s85(q0),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.StandardModel.HvpSpectralWeightAndMuonGMinus2Bridge",
        "tier1_vs_tier2_boundary": {
            "tier1_unconditional_qou_algebra": [
                "Generic SU(r_V) ideal-mixed vector-meson nonet weights (2 r_V^2, 2, (r_V - 1)^2) summing to 3 r_V^2 - 2 r_V + 3, pulling back at r_V = 3 to 9 : 1 : 2 and 75% isovector share",
                "Borromean-KSRF lock 6 g_rpp^2 f_pi^2 = 2 m_p^2 & RChT narrow-width area cancellation r^2 g_rg^2 = g_rpp^2",
                "Spectral-moment Cauchy-Schwarz M_1^2 <= M_0 M_2, support brackets t_max M_1 <= M_2 <= t_min M_1, and finite-width Jensen convexity enhancement (t_1 + t_2) t_mid < t_1^2 + t_2^2",
            ],
            "tier2_continuum_eft_bridges_conditional": [
                "qou-d0g7 (OPEN): deriving the Sakurai electromagnetic mixing g_rg = sqrt(8 pi) (alpha_rho = 2), KSRF hadronic width g_rpp = m_V/(sqrt(2) f_pi), and unitary 2-pion RChT-GS form factor directly from QOU's Borromean/chiral action",
                "Continuum 3-loop CKT/Adler pQCD high-energy tail above SVZ duality thresholds (sqrt_s0_ud = 1.2845 GeV, sqrt_s0_s = 1.7179 GeV)",
                "Continuum higher-order HVP (NLO+NNLO = -85.9e-11) and HLbL (+115.5e-11 WP2025 / +92.0e-11 WP2020) used only when assembling total a_mu comparison rows",
            ],
        },
        "symbolic_stage_t2_verification": sym_defects,
        "qou_zero_fit_hadronic_inputs_85dps": {
            "alpha_0_inv_FormC": s85(alpha0_inv),
            "m_V_Borromean_sqrt23_mp_GeV": s85(mV_bor),
            "m_phi_GMO_21767_GeV": s85(m_phi_gmo),
            "f_pi_QOU_GeV": s85(f_pi),
            "g_rpp_KSRF_at_mV": s85(g_rpp_ksrf),
            "g_rg_Sakurai_sqrt8pi": s85(g_rg_sak),
            "r_RChT_g_rpp_over_g_rg": s85(r_ratio),
            "Gamma_rho_KSRF_MeV": s85(Gamma_ksrf * arb(1000)),
            "a_c_pQCD_1e10": s85(a_c * arb("1e10")),
            "a_b_pQCD_1e10": s85(a_b * arb("1e10")),
            "a_omega_narrow_1e10": s85(a_om_bor * arb("1e10")),
            "a_phi_narrow_1e10": s85(a_ph_gmo * arb("1e10")),
        },
        "finite_width_jensen_and_support_bracket_check": {
            "a_rho_narrow_H1_1e10": s14(a_rho_narrow_bor * arb("1e10")),
            "a_pipi_RChT_GS_H4_1e10": s14(a_pp_H4 * arb("1e10")),
            "finite_width_enhancement_1e10": s14((a_pp_H4 - a_rho_narrow_bor) * arb("1e10")),
            "finite_width_enhancement_pct": s14(((a_pp_H4 - a_rho_narrow_bor) / a_rho_narrow_bor) * arb(100)),
            "support_bracket_lo_K_s0_1e10": s14(lo_bracket_pp * arb("1e10")),
            "support_bracket_hi_K_4mpi2_1e10": s14(hi_bracket_pp * arb("1e10")),
            "jensen_and_support_verified": (jensen_hvp_ok and support_bracket_ok),
        },
        "zero_fit_hvp_and_muon_g2_arms": arms_table,
        "dual_engine_cross_check_115dps": {
            **{k: mp.nstr(v, 15) for k, v in dual_errs.items()},
            "gl48_vs_gl64_self_convergence_rel": s14(quad_conv_err),
        },
        "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
    }

    out_path = wb.save(payload)
    print(f"Wrote {out_path} (all_passed={all(a.passed for a in wb.assertions)})")


if __name__ == "__main__":
    main()
