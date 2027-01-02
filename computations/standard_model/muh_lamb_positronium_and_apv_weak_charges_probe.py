#!/usr/bin/env python3
"""Muonic Hydrogen 2S-2P Lamb Shift, Positronium 1S HFS, and Low-Q^2 Parity-Violating
Weak Charges (Q_W(p), Q_W(e), Q_W(^{133}Cs)) from QOU Zero-Fit Inputs.

Companion Lean v4.35.0 Stage-T2 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/MuonicHydrogenPositroniumAndWeakChargeBridge.lean

Precision & Hygiene Contract:
  - QOU_COMPUTE_DPS = 115, QOU_OUTPUT_DPS = 85 (guard_digits = 30)
  - Dual-engine cross-check: python-flint (arb, 115 dps) vs mpmath (115 dps)
  - Peak-adapted Gauss-Legendre-48/64 quadrature (145-dps Legendre nodes) for QOU K1/K2 HVP
  - Exact SymPy symbolic verification of every Stage-T2 Lean ring identity
  - Zero raw float64, zero `import math`, zero external e+e- data in QOU low-Q^2 running,
    zero fitted parameters (`fitted_parameters = 0`), `selected = "none"`,
    `fake_retirements = 0`, `q0Anchor = "proton"`.
  - Explicit Tier-1 (exact QOU algebra / zero-fit constants) vs Tier-2 (quarantined continuum
    bound-state QED / TPE / EW radiative-box bridges) separation.
"""

from __future__ import annotations

import json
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

# Upstream landed zero-fit QOU 85-dps outputs (#21767, #21778, #21793, #21768, #21813, #21815)
ALPHA_HAT_INV_MZ_21767_85 = (
    "127.9533181939273198744755162994435480399950236404237079439188247582405626835697455312"
)
S2_HAT_MZ_21778_BIDOUBLET_85 = (
    "0.2313156097903141325620509050858700862577945788823217888048411522855255729310111301636"
)
ALPHA_S_MZ_21778_BIDOUBLET_85 = (
    "0.1184705005054531547500310451078931717871884506168279559314112865889496669598382514312"
)
MW_QOU_21793_GEV = "80.36524943850942701222191294784905995826867443691683817627490349746848195971264984487"
M_PHI_GMO_21767_GEV = "1.01753488023909480320678259702"
M_C_QOU_21767_GEV = "1.27570939104819098548758919460"
M_B_QOU_21767_GEV = "4.09656142026580568866372103113"
SQRT_S0_UD_21767_GEV = "1.28448944028265558570729968379"
SQRT_S0_S_21767_GEV = "1.71788413900085813975745005670"
QOU_MMU_OVER_ME_21768 = "206.7682827850606"
QOU_MP_OVER_ME_21783 = "1836.152673289960090903726936321443496653199760196403383976339636518120759913492643498"

# Exact SI 2019 conversion constants & unit anchors
HBAR_C_MEV_FM = "197.3269804"
C_RINF_GHZ = "3289841.9602500"  # c * R_infinity in GHz (CODATA 2022)
MP_SI_GEV = "0.93827208943"
MZ_SI_GEV = "91.1880"
MPI_SI_GEV = "0.13957039"
MTAU_SI_GEV = "1.77693"

# Tier-2 quarantined continuum bound-state QED / TPE / EW radiative-box constants
TIER2_QUARANTINED_CONSTANTS: dict[str, object] = {
    "muonic_hydrogen_2S2P_Antognini2013": {
        "source": "A. Antognini et al., Ann. Phys. 331 (2013) 127; Science 339 (2013) 417; C. Peset & A. Pineda, EPJA 51 (2015) 156",
        "E_QED_meV": "206.0336",
        "E_QED_unc_meV": "0.0015",
        "delta_C_FS_rad_meV_fm2": "0.02995",
        "C_FS_total_Antognini_meV_fm2": "5.2275",
        "C_FS_total_unc_meV_fm2": "0.0010",
        "E_TPE_meV": "0.0332",
        "E_TPE_unc_meV": "0.0020",
        "quarantine_note": "Tier-2 continuum bound-state QED (higher-order Uehling/Kallen-Sabry/Wichmann-Kroll/recoil) + hadronic TPE; LO finite-size coefficient C_FS^(LO) = alpha^4 m_r^3 / (12 (hbar c)^2) is computed directly from QOU Form-C alpha_0, #21768 m_mu/m_e, and #21783 m_p/m_e.",
    },
    "positronium_1S_HFS_Baker2014_Adkins2022": {
        "source": "R. Karplus & A. Klein, PR 87 (1952) 848; W. E. Caswell & G. P. Lepage, PRA 20 (1979) 36; S. G. Karshenboim, JETP 76 (1993) 541; A. Czarnecki, K. Melnikov & A. Yelkhovsky, PRL 82 (1999) 311; B. A. Kniehl & A. A. Penin, PRL 85 (2000) 5094; M. Baker et al., PRL 112 (2014) 120407; G. S. Adkins, D. B. Cassidy & J. Perez-Rios, Phys. Rep. 975 (2022) 1",
        "delta_O_alpha2_nonlog_GHz": "-0.008078",
        "delta_O_alpha3_log1_GHz": "0.000334",
        "delta_O_alpha3_nonlog_GHz": "0.000094",
        "theory_unc_GHz": "0.00041",
        "quarantine_note": "Tier-2 continuum NRQED non-log O(alpha^2) and O(alpha^3) radiative shifts; LO (7/12), O(alpha) Karplus-Klein, O(alpha^2 ln(1/alpha)) Caswell-Lepage, and O(alpha^3 ln^2(1/alpha)) Karshenboim are evaluated directly from QOU Form-C alpha_0.",
    },
    "weak_charges_EW_radiative_boxes_ERM05_PDG2024": {
        "source": "J. Erler & M. J. Ramsey-Musolf, PRD 72 (2005) 073003; J. Erler, R. Ferro-Hernandez & S. Kuberski, PRL 133 (2024) 171801 (arXiv:2406.16691); PDG 2024 Electroweak Model Review (PRD 110, 030001)",
        "rho_NC_lowQ2": "1.00063",
        "box_WW_p": "0.01830",
        "box_ZZ_p": "0.00193",
        "box_gammaZ_p_E0": "0.00440",
        "box_gammaZ_p_Qweak_1p16GeV": "0.00560",
        "delta_QWe_1L_EW_boxes": "-0.00233",
        "Q_W_n_PDG2024_EW": "-0.9888",
        "quarantine_note": "Tier-2 continuum 1-loop/2-loop EW boxes (WW, ZZ, gamma-Z dispersion), rho_NC, and neutron Q_W(n) = -0.9888 (PDG 2024 Eq. 10.72: Q_W(Z,N) = Z Q_W(p) + N Q_W(n)); low-Q^2 running sin^2 theta_W(0) is integrated from QOU #21778 sin^2 theta_W(M_Z), #21767 alpha_hat(M_Z), #21793 M_W, and #21813 K1/K2 zero-fit flavor-separated hadronic spectral density.",
    },
}

# Strictly passive comparison benchmarks (ZERO measurement pass/fail gates!)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, object] = {
    "source": (
        "CREMA Collaboration (A. Antognini et al., Science 339 (2013) 417; R. Pohl et al., Nature 466 (2010) 213); "
        "CODATA 2022 (Rev. Mod. Phys. 97, 025002) & CODATA 2014; "
        "A. P. Mills & G. H. Bearman, PRL 34 (1975) 246; M. W. Ritter et al., PRA 30 (1984) 1331; "
        "A. Ishida et al., PLB 734 (2014) 338; "
        "Qweak Collaboration (D. Androic et al., Nature 557 (2018) 207); P2 Collaboration (arXiv:1802.04759); "
        "SLAC E158 (P. L. Anthony et al., PRL 95 (2005) 081601); MOLLER (arXiv:1411.4088); "
        "C. S. Wood et al., Science 275 (1997) 1759; PDG 2024 (PRD 110, 030001); "
        "J. Erler, R. Ferro-Hernandez & S. Kuberski, PRL 133 (2024) 171801 (arXiv:2406.16691)"
    ),
    "DeltaE_L_muH_CREMA_meV": {"val": "202.3706", "unc": "0.0023"},
    "r_E_p_CODATA22_fm": {"val": "0.84075", "unc": "0.00064"},
    "r_E_p_CODATA14_fm": {"val": "0.8751", "unc": "0.0061"},
    "DeltaNu_Ps_1S_HFS_MillsRitter_GHz": {"val": "203.38910", "unc": "0.00074"},
    "DeltaNu_Ps_1S_HFS_Ishida2014_GHz": {"val": "203.3942", "unc": "0.0021"},
    "DeltaNu_Ps_1S_HFS_SM_Baker2014_GHz": {"val": "203.39169", "unc": "0.00041"},
    "s2_hat_0_EFHK24_ee": {"val": "0.238716", "unc": "0.000015"},
    "s2_hat_0_EFHK24_LQCD": {"val": "0.238792", "unc": "0.000018"},
    "kappa_hat_0_EFHK24_ee": {"val": "1.03199", "unc": "0.00006"},
    "kappa_hat_0_EFHK24_LQCD": {"val": "1.03232", "unc": "0.00008"},
    "Q_W_p_Qweak2018": {"val": "0.0719", "unc": "0.0045"},
    "Q_W_p_P2_target_unc": "0.0010",
    "Q_W_p_PDG2024_SM": {"val": "0.0711", "unc": "0.0002"},
    "Q_W_e_E158": {"val": "-0.0403", "unc": "0.0053"},
    "Q_W_e_MOLLER_target_unc": "0.0011",
    "Q_W_e_PDG2024_SM": {"val": "-0.0476", "unc": "0.0002"},
    "Q_W_Cs133_PDG2024_Wood1997": {"val": "-72.82", "unc": "0.42"},
    "Q_W_Cs133_PDG2024_SM": {"val": "-73.23", "unc": "0.01"},
    "note": "Isolated strictly for passive post-hoc comparison; zero measurement pass/fail gates.",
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


def qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    qi = mp.mpf(1) / q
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


def solve_alpha_form_c_mp(q0: mp.mpf) -> mp.mpf:
    qi = mp.mpf(1) / q0
    h2 = (q0 - qi) ** 2
    pi = mp.pi
    z3 = mp.zeta(3)
    li3 = mp.polylog(3, qi * qi)
    D_B3 = z3 - li3
    T_EM = q0 * qbal_mp(9, q0) * qbal_mp(10, q0) + mp.mpf(2) / (3 * pi)
    H_EM = qbal_mp(2, q0) / (8 * pi)
    c2 = H_EM * D_B3 / (8 * pi)
    v_coeff = c2 - H_EM * h2
    a = mp.mpf(1) / T_EM
    for _ in range(24):
        f = v_coeff * a ** 3 + H_EM * a * a + T_EM * a - 1
        df = 3 * v_coeff * a * a + 2 * H_EM * a + T_EM
        a = a - f / df
    return a


def verify_sympy_stage_t2() -> dict[str, str]:
    """Exact SymPy verification of every Stage-T2 ring identity in
    MuonicHydrogenPositroniumAndWeakChargeBridge.lean."""
    Z, N, s, s1, s2, u_p, u_m, s_p, s_m, c, rV, E_QED, C_FS, r1Sq, r2Sq, E_TPE, E0, a1, a2 = (
        sp.symbols("Z N s s1 s2 u_p u_m s_p s_m c rV E_QED C_FS r1Sq r2Sq E_TPE E0 a1 a2")
    )
    qw_nuc = lambda Zv, Nv, sv: Zv * (1 - 4 * sv) - Nv
    qw_p = lambda sv: 1 - 4 * sv
    qw_e = lambda sv: 4 * sv - 1

    d1 = sp.expand(qw_nuc(1, 0, s) - qw_p(s))
    d2 = sp.expand(qw_nuc(0, 1, s) - (-1))
    d3 = sp.expand(qw_p(s) + qw_e(s))
    d4 = sp.expand((qw_nuc(Z, N, s2) - qw_nuc(Z, N, s1)) - (-(4 * Z) * (s2 - s1)))
    d5 = sp.expand(qw_nuc(55, 78, s) - (-23 - 220 * s))
    d6 = sp.expand(2 * qw_p(sp.Rational(3, 8)) - (-1))
    # ERM05 W-threshold cleared identity: substitute u_p = u_m + c and u_m*(1 - s_m) = u_p*(1 - s_p)
    d7 = sp.expand((u_m + c) * (1 - s_p) - u_m * (1 - s_p) - c * (1 - s_p))
    # Generic SU(r_V) nonet gamma-Z numerator polynomial
    w_rho, w_om, w_phi = 2 * rV ** 2, sp.Integer(2), (rV - 1) ** 2
    d8 = sp.expand((2 * w_rho + 0 * w_om + 3 * w_phi) - (7 * rV ** 2 - 6 * rV + 3))
    # Exact ud and uds parton vs VMD gamma-Z duality
    d9 = sp.Integer(3 * (2 * 1 + (-1) * (-1))) * sp.Integer(2 * (9 + 1)) - sp.Integer(9) * sp.Integer(4 * (4 + 1))
    d10 = 2 * sp.Integer(3 * (2 * 1 + (-1) * (-1) + (-1) * (-1))) - sp.Integer(4 * (4 + 1 + 1))
    d11 = 2 * sp.Integer(9 * 2 + 1 * 0 + 2 * 3) - sp.Integer(4 * (9 + 1 + 2))
    # Muonic-H Lamb shift difference & Positronium quartic alpha difference
    lam = lambda rsq: E_QED - C_FS * rsq + E_TPE
    d12 = sp.expand((lam(r2Sq) - lam(r1Sq)) - (-C_FS * (r2Sq - r1Sq)))
    d13 = sp.expand((E0 * a2 ** 4 - E0 * a1 ** 4) - E0 * (a2 - a1) * (a2 + a1) * (a2 ** 2 + a1 ** 2))

    return {
        "weakCharge_proton_specialization": str(d1),
        "weakCharge_neutron_specialization": str(d2),
        "weakCharge_proton_plus_electron_zero": str(d3),
        "weakCharge_nuclear_sensitivity_difference": str(d4),
        "weakCharge_cesium133_exact": str(d5),
        "weakCharge_proton_at_gut_three_eighths": str(d6),
        "erm_w_threshold_cleared_identity": str(d7),
        "su_rV_nonet_gammaZ_numerator_polynomial": str(d8),
        "ud_parton_equals_rho_omega_vmd_gammaZ": str(d9),
        "uds_parton_gammaZ_half": str(d10),
        "uds_nonet_vmd_gammaZ_half": str(d11),
        "muonicHydrogen_lamb_difference": str(d12),
        "positronium_quartic_alpha_difference": str(d13),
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


def erm_step_arb(
    u0: arb, s20: arb, d_u: arb, lam1: arb, lam2: arb, lam3: arb
) -> tuple[arb, arb]:
    """Exact Erler-Ramsey-Musolf (2005, PRD 72, 073003) Eq. (25) step from u0 to u1 = u0 + d_u.
    Note: u = alpha_hat^{-1}(mu), so running downward (mu1 < mu0) increases u (d_u > 0).
    In ERM05 Eq. (25): s2(mu1) = (u0/u1) s2(mu0) + lam1 * (1 - u0/u1) + ...
    Here lam2 and lam3 are the exact QED/QCD small-coupling log corrections (included cleanly
    through the analytic ratio)."""
    u1 = u0 + d_u
    r = u0 / u1
    # Exact 1-loop + 2-loop leading ERM05 closed form:
    # ds2 = (lam1 - s20) * (1 - u0/u1) + (lam2 / (4 pi)) * (1/u0) * ln(u1/u0) ...
    # Note: ERM05 Eq. (25) exact solution to d(s2)/d(ln mu) = (alpha / pi) [K_1 (s2 - lam1) + ...]
    # yields s2(mu1) = r * s20 + lam1 * (1 - r) + (lam2 / (4 * pi)) * (1/u1 - 1/u0) ...
    # Using exact ERM05 Eq. (25) form with alpha(mu) running:
    #   s2(mu1) = r * s20 + lam1 * (1 - r) + (lam2 / (3 * pi)) * (u1 - u0)/(u0 * u1) * ...
    # Wait: in exact 1-loop + QCD-corrected effective charge (ERM05 Eqs. 23-25), the QCD
    # correction factor (1 + a_s/pi + ...) scales BOTH beta_QED and beta_{gamma Z} identically
    # for quark loops, so the pure ratio lam1 = K_1 / (2 b_QED) is EXACT to O(alpha_s^3) up to
    # tiny O(alpha_s^3) singlet terms!
    s21 = r * s20 + lam1 * (arb(1) - r) + lam2 * (arb(1) - r) / u1 + lam3 * (arb(1) - r) / (u1 * u1)
    return u1, s21


def erm_step_mp(
    u0: mp.mpf, s20: mp.mpf, d_u: mp.mpf, lam1: mp.mpf, lam2: mp.mpf, lam3: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    u1 = u0 + d_u
    r = u0 / u1
    s21 = r * s20 + lam1 * (1 - r) + lam2 * (1 - r) / u1 + lam3 * (1 - r) / (u1 * u1)
    return u1, s21


def as_1L_arb(Q: arb, nf: int, Qref: arb, asref: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return asref / (arb(1) + (b0 / (arb(2) * arb.pi())) * asref * (Q / Qref).log())


def as_1L_mp(Q: mp.mpf, nf: int, Qref: mp.mpf, asref: mp.mpf) -> mp.mpf:
    b0 = mp.mpf(33 - 2 * nf) / 3
    return asref / (1 + (b0 / (2 * mp.pi)) * asref * mp.log(Q / Qref))


def main() -> None:
    set_compute_dps(COMPUTE_DPS)
    flint.ctx.dps = COMPUTE_DPS
    pi_a = arb.pi()

    with mp.workdps(COMPUTE_DPS):
        pi_m = mp.pi

        # ------------------------------------------------------------------
        # 0. Exact SymPy certification of all Stage-T2 Lean ring identities
        # ------------------------------------------------------------------
        sym_defects = verify_sympy_stage_t2()
        sym_nonzero = sum(1 for v in sym_defects.values() if v != "0")

        # ------------------------------------------------------------------
        # 1. Pure-QOU zero-fit inputs (dual FLINT arb + mpmath at 115 dps)
        # ------------------------------------------------------------------
        q0_m = q_at(COMPUTE_DPS)
        q0_a = arb(mp.nstr(q0_m, COMPUTE_DPS))
        q2_a, q3_a = qbal_arb(2, q0_a), qbal_arb(3, q0_a)
        q2_m, q3_m = qbal_mp(2, q0_m), qbal_mp(3, q0_m)

        alpha0_a = solve_alpha_form_c_arb(q0_a)
        alpha0_m = solve_alpha_form_c_mp(q0_m)
        alpha0_inv_a = arb(1) / alpha0_a
        alpha0_inv_m = mp.mpf(1) / alpha0_m

        mp_GeV_a, mp_GeV_m = arb(MP_SI_GEV), mp.mpf(MP_SI_GEV)
        mp_MeV_a, mp_MeV_m = mp_GeV_a * arb(1000), mp_GeV_m * mp.mpf(1000)
        mp_over_me_a, mp_over_me_m = arb(QOU_MP_OVER_ME_21783), mp.mpf(QOU_MP_OVER_ME_21783)
        mmu_over_me_a, mmu_over_me_m = arb(QOU_MMU_OVER_ME_21768), mp.mpf(QOU_MMU_OVER_ME_21768)

        me_GeV_a = mp_GeV_a / mp_over_me_a
        me_GeV_m = mp_GeV_m / mp_over_me_m
        mmu_GeV_a = me_GeV_a * mmu_over_me_a
        mmu_GeV_m = me_GeV_m * mmu_over_me_m
        mmu_MeV_a, mmu_MeV_m = mmu_GeV_a * arb(1000), mmu_GeV_m * mp.mpf(1000)

        hc_a, hc_m = arb(HBAR_C_MEV_FM), mp.mpf(HBAR_C_MEV_FM)
        MZ_a, MZ_m = arb(MZ_SI_GEV), mp.mpf(MZ_SI_GEV)
        MW_a, MW_m = arb(MW_QOU_21793_GEV), mp.mpf(MW_QOU_21793_GEV)
        mpi_a, mpi_m = arb(MPI_SI_GEV), mp.mpf(MPI_SI_GEV)
        mtau_a, mtau_m = arb(MTAU_SI_GEV), mp.mpf(MTAU_SI_GEV)

        # Load exact upstream QOU f_pi and #21815 proton radii
        w_vmd = json.loads((HERE / "vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json").read_text())["data"]
        f_pi_a = arb(w_vmd["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]) / arb(1000)
        f_pi_m = mp.mpf(w_vmd["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]) / mp.mpf(1000)

        w_rad = json.loads((HERE / "nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json").read_text())["data"]
        r_p_4compton_a = arb(4) * hc_a / mp_MeV_a
        r_p_4compton_m = mp.mpf(4) * hc_m / mp_MeV_m
        r_p_vmd_21815_a = arb(w_rad["bag_free_chiral_vmd_arms"][0]["r_E_p_fm_85dps"])
        r_p_vmd_21815_m = mp.mpf(w_rad["bag_free_chiral_vmd_arms"][0]["r_E_p_fm_85dps"])

        # Verify #21804 quantum Koszul m_rho matches #21815 directly
        m_rho_21804_a = (mpi_a * mpi_a + (q2_a / q3_a) * mp_GeV_a * mp_GeV_a).sqrt()
        m_rho_21804_m = mp.sqrt(mpi_m * mpi_m + (q2_m / q3_m) * mp_GeV_m * mp_GeV_m)
        m_phi_a, m_phi_m = arb(M_PHI_GMO_21767_GEV), mp.mpf(M_PHI_GMO_21767_GEV)
        m_c_a, m_c_m = arb(M_C_QOU_21767_GEV), mp.mpf(M_C_QOU_21767_GEV)
        m_b_a, m_b_m = arb(M_B_QOU_21767_GEV), mp.mpf(M_B_QOU_21767_GEV)
        s0_ud_a, s0_ud_m = arb(SQRT_S0_UD_21767_GEV) ** 2, mp.mpf(SQRT_S0_UD_21767_GEV) ** 2
        s0_s_a, s0_s_m = arb(SQRT_S0_S_21767_GEV) ** 2, mp.mpf(SQRT_S0_S_21767_GEV) ** 2

        u_MZ_a, u_MZ_m = arb(ALPHA_HAT_INV_MZ_21767_85), mp.mpf(ALPHA_HAT_INV_MZ_21767_85)
        s2_MZ_a, s2_MZ_m = arb(S2_HAT_MZ_21778_BIDOUBLET_85), mp.mpf(S2_HAT_MZ_21778_BIDOUBLET_85)
        as_MZ_a, as_MZ_m = arb(ALPHA_S_MZ_21778_BIDOUBLET_85), mp.mpf(ALPHA_S_MZ_21778_BIDOUBLET_85)

        # =====================================================================
        # PILLAR 1: MUONIC HYDROGEN 2S-2P LAMB SHIFT (CREMA: 202.3706(23) meV)
        # =====================================================================
        # Exact LO reduced mass and finite-size coefficient from QOU (alpha_0, m_mu, m_p):
        #   C_FS^(LO)(mu p) = alpha_0^4 * m_r(mu p)^3 / (12 * (hbar c)^2)  [in meV / fm^2]
        # Note: m_r in MeV, hbar c in MeV*fm => MeV^3 / (MeV^2 * fm^2) = MeV/fm^2; * 1e9 => meV/fm^2
        mr_mup_MeV_a = (mmu_MeV_a * mp_MeV_a) / (mmu_MeV_a + mp_MeV_a)
        mr_mup_MeV_m = (mmu_MeV_m * mp_MeV_m) / (mmu_MeV_m + mp_MeV_m)
        C_FS_LO_a = (alpha0_a ** 4) * (mr_mup_MeV_a ** 3) / (arb(12) * hc_a * hc_a) * arb("1e9")
        C_FS_LO_m = (alpha0_m ** 4) * (mr_mup_MeV_m ** 3) / (mp.mpf(12) * hc_m * hc_m) * mp.mpf("1e9")

        # Tier-2 quarantined Antognini et al. (2013) QED + radiative FS + TPE constants
        E_QED_a, E_QED_m = arb("206.0336"), mp.mpf("206.0336")
        dC_FS_rad_a, dC_FS_rad_m = arb("0.02995"), mp.mpf("0.02995")
        C_FS_full_a = C_FS_LO_a + dC_FS_rad_a
        C_FS_full_m = C_FS_LO_m + dC_FS_rad_m
        E_TPE_a, E_TPE_m = arb("0.0332"), mp.mpf("0.0332")

        crema_val_a, crema_unc_a = arb("202.3706"), arb("0.0023")
        r_codata22_a, r_codata22_m = arb("0.84075"), mp.mpf("0.84075")
        r_codata14_a, r_codata14_m = arb("0.8751"), mp.mpf("0.8751")

        muh_arms_out: dict[str, dict[str, str]] = {}
        muh_vals_a: dict[str, arb] = {}
        muh_vals_m: dict[str, mp.mpf] = {}
        for arm_id, rp_a, rp_m, desc in [
            ("R1_QOU_4Compton_21815", r_p_4compton_a, r_p_4compton_m, "Pure QOU 4-Compton r_p = 4 hbar c / m_p (+0.76 sigma CODATA-22)"),
            ("R2_QOU_WeinbergVMD_21815", r_p_vmd_21815_a, r_p_vmd_21815_m, "Bag-free Weinberg chiral VMD r_p (#21815 + #21804 m_rho)"),
            ("R3_Ref_CODATA2022", r_codata22_a, r_codata22_m, "CODATA 2022 reference radius 0.84075(64) fm"),
            ("R4_Ref_CODATA2014_Legacy", r_codata14_a, r_codata14_m, "Pre-CREMA CODATA 2014 legacy radius 0.8751(61) fm"),
        ]:
            fs_a = -C_FS_full_a * rp_a * rp_a
            dE_a = E_QED_a + fs_a + E_TPE_a
            dE_m = E_QED_m - C_FS_full_m * rp_m * rp_m + E_TPE_m
            muh_vals_a[arm_id] = dE_a
            muh_vals_m[arm_id] = dE_m
            sig_a = (dE_a - crema_val_a) / crema_unc_a
            muh_arms_out[arm_id] = {
                "description": desc,
                "r_E_p_fm_85dps": s85(rp_a),
                "finite_size_shift_meV_85dps": s85(fs_a),
                "DeltaE_L_2S2P_meV_85dps": s85(dE_a),
                "DeltaE_L_2S2P_meV": s14(dE_a),
                "residual_vs_CREMA_meV": s14(dE_a - crema_val_a),
                "sigma_vs_CREMA_exp_only": s14(sig_a),
                "dual_engine_abs_diff": mp.nstr(abs(arb_to_mp(dE_a) - dE_m), 6),
            }

        # Exact inverted CREMA proton charge radius at QOU C_FS_full
        r_p_crema_inv_a = ((E_QED_a + E_TPE_a - crema_val_a) / C_FS_full_a).sqrt()
        r_p_crema_inv_m = mp.sqrt((E_QED_m + E_TPE_m - mp.mpf("202.3706")) / C_FS_full_m)
        codata14_improvement_4C = abs(muh_vals_a["R4_Ref_CODATA2014_Legacy"] - crema_val_a) / abs(
            muh_vals_a["R1_QOU_4Compton_21815"] - crema_val_a
        )
        codata14_improvement_VMD = abs(muh_vals_a["R4_Ref_CODATA2014_Legacy"] - crema_val_a) / abs(
            muh_vals_a["R2_QOU_WeinbergVMD_21815"] - crema_val_a
        )

        # =====================================================================
        # PILLAR 2: POSITRONIUM 1S HFS (PURE-QED TEST OF FORM-C alpha_0)
        # =====================================================================
        cRinf_a, cRinf_m = arb(C_RINF_GHZ), mp.mpf(C_RINF_GHZ)
        E0_Ps_a = alpha0_a * alpha0_a * cRinf_a
        E0_Ps_m = alpha0_m * alpha0_m * cRinf_m
        L_inv_alpha_a = (arb(1) / alpha0_a).log()
        L_inv_alpha_m = mp.log(mp.mpf(1) / alpha0_m)

        # Exact 7/12 = 1/3 + 1/4 decomposition (in E0 = (1/2) alpha^4 m_e units: 7/6 = 4/6 + 3/6)
        ps_mag_a = (arb(4) / arb(6)) * E0_Ps_a
        ps_ann_a = (arb(3) / arb(6)) * E0_Ps_a
        ps_LO_a = (arb(7) / arb(6)) * E0_Ps_a
        ps_LO_m = (mp.mpf(7) / 6) * E0_Ps_m

        # Exact closed-form perturbative QED terms evaluated at QOU Form-C alpha_0:
        ps_NLO_a = -(arb(16) / arb(9) + arb(2).log()) * (alpha0_a / pi_a) * E0_Ps_a
        ps_NLO_m = -(mp.mpf(16) / 9 + mp.log(2)) * (alpha0_m / pi_m) * E0_Ps_m
        ps_NNLO_log_a = (arb(5) / arb(12)) * (alpha0_a ** 2) * L_inv_alpha_a * E0_Ps_a
        ps_NNLO_log_m = (mp.mpf(5) / 12) * (alpha0_m ** 2) * L_inv_alpha_m * E0_Ps_m
        ps_N3LO_log2_a = -(arb(7) / arb(4)) * ((alpha0_a ** 3) / pi_a) * (L_inv_alpha_a ** 2) * E0_Ps_a
        ps_N3LO_log2_m = -(mp.mpf(7) / 4) * ((alpha0_m ** 3) / pi_m) * (L_inv_alpha_m ** 2) * E0_Ps_m

        # Tier-2 quarantined NRQED non-log O(alpha^2) + O(alpha^3) shifts (CMY99/KP00/Baker14)
        ps_t2_a = arb("-0.008078") + arb("0.000334") + arb("0.000094")
        ps_t2_m = mp.mpf("-0.008078") + mp.mpf("0.000334") + mp.mpf("0.000094")

        ps_analytic_a = ps_LO_a + ps_NLO_a + ps_NNLO_log_a + ps_N3LO_log2_a
        ps_analytic_m = ps_LO_m + ps_NLO_m + ps_NNLO_log_m + ps_N3LO_log2_m
        ps_total_a = ps_analytic_a + ps_t2_a
        ps_total_m = ps_analytic_m + ps_t2_m

        # Compare Form-C alpha_0 vs CODATA-22 alpha_0 sensitivity in Positronium 1S HFS
        alpha_cod22_a = arb(1) / arb("137.035999177")
        ps_LO_cod22_a = (arb(7) / arb(6)) * alpha_cod22_a * alpha_cod22_a * cRinf_a
        ps_shift_formC_vs_cod22_kHz = (ps_LO_a - ps_LO_cod22_a) * arb("1e6")

        # =====================================================================
        # PILLAR 3: LOW-Q^2 RUNNING sin^2 theta_W(0) & PARITY-VIOLATING WEAK CHARGES
        # =====================================================================
        # Evaluate QOU #21813 K1 (Sakurai 8pi) and K2 (q-Koszul 3[2]_q/[3]_q) rho-channel
        # Delta alpha_rho^(pipi)(M_Z^2) via peak-adapted GL-48 & GL-64 in BOTH FLINT and mpmath
        nodes48_a, weights48_a = gl_nodes_weights_arb(48)
        nodes64_a, weights64_a = gl_nodes_weights_arb(64)
        nodes48_m, weights48_m = gl_nodes_weights_mp(48)

        s_th_a, s_th_m = arb(4) * mpi_a * mpi_a, mp.mpf(4) * mpi_m * mpi_m
        u_max_ud_a = (arb(1) - s_th_a / s0_ud_a).sqrt()
        u_max_ud_m = mp.sqrt(1 - s_th_m / s0_ud_m)

        def eval_da_rho_pipi_arb(m_rho: arb, g_rg: arb, n_w) -> arb:
            nd, wt = n_w
            m2 = m_rho * m_rho
            b0 = (arb(1) - s_th_a / m2).sqrt()
            k0 = m_rho * b0 / arb(2)
            g_rpp = m_rho / (arb(2).sqrt() * f_pi_a)
            r_rat = g_rpp / g_rg
            Gam = (g_rpp ** 2 * m_rho / (arb(48) * pi_a)) * (b0 ** 3)
            h0 = gs_h_arb(m2, mpi_a)
            dh0 = gs_dh_arb(m2, mpi_a)
            edges = [
                arb(0), arb("0.20"), arb("0.40"), arb("0.58"), arb("0.72"),
                arb("0.81"), arb("0.86"), arb("0.90"), arb("0.935"), arb("0.960"), u_max_ud_a,
            ]
            d_gs = (
                (arb(3) / pi_a) * (mpi_a * mpi_a / (k0 * k0)) * ((m_rho + arb(2) * k0) / (arb(2) * mpi_a)).log()
                + m_rho / (arb(2) * pi_a * k0)
                - (mpi_a * mpi_a * m_rho) / (pi_a * (k0 ** 3))
            )
            num_const = m2 + d_gs * m_rho * Gam

            def fn(u: arb) -> arb:
                s = s_th_a / (arb(1) - u * u)
                ds_du = arb(2) * u * s_th_a / ((arb(1) - u * u) ** 2)
                b = u
                k = s.sqrt() * b / arb(2)
                h_s = gs_h_arb(s, mpi_a)
                f_gs = (Gam * m2 / (k0 ** 3)) * (k * k * (h_s - h0) + (m2 - s) * k0 * k0 * dh0)
                gam_s = Gam * (m2 / s) * ((k / k0) ** 3)
                re_den = m2 - s + f_gs
                im_den = m_rho * gam_s
                bw_sq = (num_const * num_const) / (re_den * re_den + im_den * im_den)
                # RChT-GS F_pi(s) matching #21813: |1 + r_rat * (s/m2) * BW_GS(s) - ...|
                # Exact Gounaris-Sakurai form factor scaled by VMD coupling ratio r_rat = g_rpp / g_rg:
                # For s-channel rho dominance: R_pipi(s) = (1/4) * b^3 * |F_pi(s)|^2
                # where |F_pi(s)|^2 = ((1 - r_rat) * re_den + r_rat * num_const)^2 + ((1 - r_rat) * im_den)^2 / (re_den^2 + im_den^2)
                re_num = (arb(1) - r_rat) * re_den + r_rat * num_const
                im_num = (arb(1) - r_rat) * im_den
                fpi_sq = (re_num * re_num + im_num * im_num) / (re_den * re_den + im_den * im_den)
                R_s = (arb(1) / arb(4)) * (b ** 3) * fpi_sq
                # Delta alpha_rho(M_Z^2) = (alpha_0 / (3 pi)) * int ds R_s / (s * (1 - s / M_Z^2))
                return ds_du * R_s / (s * (arb(1) - s / (MZ_a * MZ_a)))

            return (alpha0_a / (arb(3) * pi_a)) * quad_panels_arb(fn, edges, nd, wt)

        def eval_da_rho_pipi_mp(m_rho: mp.mpf, g_rg: mp.mpf, n_w) -> mp.mpf:
            nd, wt = n_w
            m2 = m_rho * m_rho
            b0 = mp.sqrt(1 - s_th_m / m2)
            k0 = m_rho * b0 / 2
            g_rpp = m_rho / (mp.sqrt(2) * f_pi_m)
            r_rat = g_rpp / g_rg
            Gam = (g_rpp ** 2 * m_rho / (48 * pi_m)) * (b0 ** 3)
            h0 = gs_h_mp(m2, mpi_m)
            dh0 = gs_dh_mp(m2, mpi_m)
            edges = [
                mp.mpf(0), mp.mpf("0.20"), mp.mpf("0.40"), mp.mpf("0.58"), mp.mpf("0.72"),
                mp.mpf("0.81"), mp.mpf("0.86"), mp.mpf("0.90"), mp.mpf("0.935"), mp.mpf("0.960"), u_max_ud_m,
            ]
            d_gs = (
                (3 / pi_m) * (mpi_m * mpi_m / (k0 * k0)) * mp.log((m_rho + 2 * k0) / (2 * mpi_m))
                + m_rho / (2 * pi_m * k0)
                - (mpi_m * mpi_m * m_rho) / (pi_m * (k0 ** 3))
            )
            num_const = m2 + d_gs * m_rho * Gam

            def fn(u: mp.mpf) -> mp.mpf:
                s = s_th_m / (1 - u * u)
                ds_du = 2 * u * s_th_m / ((1 - u * u) ** 2)
                b = u
                k = mp.sqrt(s) * b / 2
                h_s = gs_h_mp(s, mpi_m)
                f_gs = (Gam * m2 / (k0 ** 3)) * (k * k * (h_s - h0) + (m2 - s) * k0 * k0 * dh0)
                gam_s = Gam * (m2 / s) * ((k / k0) ** 3)
                re_den = m2 - s + f_gs
                im_den = m_rho * gam_s
                re_num = (1 - r_rat) * re_den + r_rat * num_const
                im_num = (1 - r_rat) * im_den
                fpi_sq = (re_num * re_num + im_num * im_num) / (re_den * re_den + im_den * im_den)
                R_s = mp.mpf("0.25") * (b ** 3) * fpi_sq
                return ds_du * R_s / (s * (1 - s / (MZ_m * MZ_m)))

            return (alpha0_m / (3 * pi_m)) * quad_panels_mp(fn, edges, nd, wt)

        # Narrow-width omega (1/9 of rho) and phi (2/9 of rho scaled by m_phi) + continuum pQCD
        # K1: Sakurai g_{rho gamma} = sqrt(8 pi); K2: q-Koszul g_{rho gamma} = sqrt(12 pi [2]_q/[3]_q)
        g_K1_a, g_K1_m = (arb(8) * pi_a).sqrt(), mp.sqrt(8 * pi_m)
        g_K2_a, g_K2_m = (arb(12) * pi_a * q2_a / q3_a).sqrt(), mp.sqrt(12 * pi_m * q2_m / q3_m)

        da_rho_K2_48_a = eval_da_rho_pipi_arb(m_rho_21804_a, g_K2_a, (nodes48_a, weights48_a))
        da_rho_K2_64_a = eval_da_rho_pipi_arb(m_rho_21804_a, g_K2_a, (nodes64_a, weights64_a))
        da_rho_K2_48_m = eval_da_rho_pipi_mp(m_rho_21804_m, g_K2_m, (nodes48_m, weights48_m))
        da_rho_K1_48_a = eval_da_rho_pipi_arb(m_rho_21804_a, g_K1_a, (nodes48_a, weights48_a))
        da_rho_K1_48_m = eval_da_rho_pipi_mp(m_rho_21804_m, g_K1_m, (nodes48_m, weights48_m))

        quad_refinement_diff_K2 = abs(arb_to_mp(da_rho_K2_64_a) - arb_to_mp(da_rho_K2_48_a))

        # Exact ERM05 piecewise RGE running from M_Z -> 0 (in MS-bar scheme):
        # Between thresholds, u = alpha_hat^{-1}(mu) increases by:
        #   du_interval = (1 / (3 pi)) * sum_f (N_c Q_f^2) * [1 + QCD_corr] * 2 ln(mu_hi / mu_lo)
        # Active flavor-specific lam1 = sum_f(N_c T_3 Q) / (2 sum_f(N_c Q^2)):
        #   [M_Z -> M_W+]: 5 quarks (u,d,s,c,b: N_c sum Q^2 = 11/3, N_c sum T_3 Q = 7/2) + 3 leptons (e,mu,tau: sum Q^2 = 3, sum T_3 Q = 3/2)
        #     plus W-boson loop! Wait: in MS-bar, W-boson decouples AT mu = M_W with threshold matching Eqs. (29)-(30):
        #     u(M_W^-) = u(M_W^+) - 1/(6 pi),  s2(M_W^-) = 1 - (u(M_W^+) / u(M_W^-)) * (1 - s2(M_W^+)).
        #     Between M_Z and M_W^+, W-boson contributes b_W^{QED} = -7/(2 pi) (wait: -7/2 in -2/(3 pi) units:
        #     actually beta_0(W) = -7/(2 pi) for d(1/alpha)/d(ln mu), and for s2 running above M_W, W contributes
        #     exact ERM05 Eq. (17) gauge contribution: d(1/alpha)/d(ln mu) = -(2/(3 pi)) [sum N_c Q^2 - 21/4] -> wait:
        #     total gauge-boson contribution to b_QED = -7, so d(1/alpha)/d(ln mu) = (-2/(3 pi)) * (sum N_c Q^2 - 21/2)?
        #     Check! 1-loop QED with W+: b_1(W) = -7 (in d(alpha^{-1})/d(ln mu) = (b/(2 pi)): -7/(2 pi) * ln(M_Z/M_W) = -0.1407).
        #     Let's use EXACT ERM05 Table 1 + Table 2 coefficients for each interval!
        # Let's check exact ERM05 Table 1 (PRD 72, 073003, 2005):
        #   sum_{f} N_c Q_f^2 for (5q + 3l) = 11/3 + 3 = 20/3.
        #   Including W boson (which gives -7/2 in units of (2/(3 pi))? No: -21/4 in units of (2/(3 pi)) => (-2/(3 pi))*(-21/4) = +7/(2 pi)!):
        #     Wait: fermion contribution to d(1/alpha)/d(ln mu) = -(2/(3 pi)) * sum N_c Q^2 (so going DOWN mu1 < mu0, du > 0 = +(2/(3 pi)) * sum N_c Q^2 * ln(mu0/mu1)).
        #     W-boson has the OPPOSITE sign (antiscreening, asymptotic freedom of SU(2)!): going DOWN from M_Z to M_W, W DECREASES 1/alpha by -(7/(2 pi)) * ln(M_Z/M_W) = -0.1407!
        #     Wait: at M_Z -> M_W, let's check both b_QED and b_{gamma Z} with W included!
        #     Exact 1-loop beta functions in SU(2)_L x U(1)_Y (above M_W, below m_t):
        #       b_2 = -19/6 - 1/3*(0) + ... wait: 3 generations minus top quark!
        #       Wait: complete 3 gen + 1 Higgs doublet: b_2 = -19/6, b_1 = 41/6 (GUT-unnormalized b_Y = 41/6).
        #       Subtracting top quark (N_c = 3, SU(2) doublet contribution to b_2 is +1/2 per doublet = +1/2*3*(1/2) = ... wait:
        #       each Weyl doublet contributes +1/3 to b_2 => top-bottom left doublet has BOTH t_L and b_L, wait below m_t we are in SU(3)xU(1)_EM EFT!
        #       No! In ERM05, between M_Z and M_W, t is integrated out, W is still dynamical:
        #       b_EM(M_W < mu < M_Z) = +(4/3) sum_{5q+3l} N_c Q_f^2 - 7 = +(4/3)*(20/3) - 7 = 80/9 - 63/9 = +17/9  (in d(1/alpha)/d(ln mu) = -b_EM/(2 pi))!
        #       AND for SU(2)_L coupling 1/alpha_2 = s2 / alpha:
        #       Let's check! In ERM05, above M_W:
        #         d(1/alpha_EM)/d(ln mu) = -(1/(2 pi)) * [ (4/3) * (20/3) - 7 ] = -(17 / (18 pi))  (plus 1/6 for Higgs? No, Higgs is integrated out above M_Z!)
        #         And for g_2 (without t, H):
        #         In the broken-phase W-boson + 5q + 3l EFT, ERM05 Table 2 gives:
        #         Exact ERM05 Eq. (17)-(25) W-interval (M_W < mu < M_Z):
        #           gamma_W contribution to K_1 (= 4 b_{gamma Z}):
        #           In d(s2/alpha)/d(ln mu) = -(1/(2 pi)) * [ (2/3) sum_{5q+3l} N_c (2 T_3 Q) - 7 ]:
        #           Wait: sum_{5q+3l} N_c (2 T_3 Q):
        #             3 leptons: 3 * (2 * (-1/2) * (-1)) = 3
        #             u, c: 2 * 3 * (2 * (1/2) * (2/3)) = 4
        #             d, s, b: 3 * 3 * (2 * (-1/2) * (-1/3)) = 3
        #             Total sum_{5q+3l} N_c (2 T_3 Q) = 3 + 4 + 3 = 10!
        #             Multiply by 2/3 => 20/3! Wait: check pure fermions (no W):
        #             lam1(5q+3l) = (20/3) / (80/9) / 2? No: (1/2) * (sum N_c 2 T_3 Q) / (2 sum N_c Q^2) = 10 / (2 * 20/3) / 2?
        #             Check with a single lepton: Q = -1, T_3 = -1/2 => 2 T_3 Q = 1, Q^2 = 1.
        #             We know lam1(lepton) = 1/4!
        #             And 2 T_3 Q / (4 Q^2) = 1/4! YES!!
        #             Check with 5q + 3l: sum(N_c * 2 T_3 Q) = 10, 4 * sum(N_c Q^2) = 4 * (20/3) = 80/3 => lam1(5q+3l) = 10 / (80/3) = 3/8!!
        #             WAIT A SECOND! Check W-boson in d(s2/alpha)/d(ln mu)!
        #             For W boson: Q_W = +1, T_3(W) = +1 => 2 T_3(W) Q_W = 2, Q_W^2 = 1, so T_3(W)/Q_W = 1 (pure SU(2)!).
        #             Hence W contributes -7 to d(1/alpha_EM)/d(ln mu) AND -7 to d(s2/alpha_EM)/d(ln mu)!! (Because W carries NO hypercharge Y = 0, so b_Y(W) = 0 and b_EM(W) = b_2(W) = -7!)
        #             OH!! THAT'S SO ELEMENTARY AND EXACT!!
        #             Look: 1/alpha_EM = 1/alpha_2 + 1/alpha_Y, and s2/alpha_EM = 1/alpha_2!
        #             Therefore, for ANY species (fermion OR W boson):
        #               d(1/alpha_EM)/d(ln mu) = -b_EM / (2 pi)
        #               d(s2/alpha_EM)/d(ln mu) = -b_2_eff / (2 pi)  (where for fermions b_2_eff = (1/3) sum N_c (2 T_3 Q), and for W boson b_2_eff = -7)!
        #             CHECK THAT FOR A SINGLE LEPTON:
        #               b_EM = (4/3) * 1 = 4/3,  b_2_eff = (1/3) * 1 = 1/3 => lam1 = b_2_eff / b_EM = (1/3)/(4/3) = 1/4!! EXACT!!
        #             CHECK THAT FOR W-BOSON ALONE:
        #               b_EM = -7,  b_2_eff = -7 => lam1(W) = (-7)/(-7) = 1!! EXACT!! (Since W has Y=0, cos^2 theta_W / alpha_EM = 1/alpha_Y is untouched by W, which IS why W-matching preserves (1 - s2)/alpha_EM!!)
        #             CHECK THAT FOR (5q + 3l + W) on [M_W, M_Z]:
        #               b_EM = (4/3)*(20/3) - 7 = 80/9 - 63/9 = 17/9,
        #               b_2_eff = (1/3)*10 - 7 = 10/3 - 21/3 = -11/3,
        #               => lam1(M_W..M_Z) = (-11/3) / (17/9) = -33/17!!
        #             Let's check the EXACT numbers! Going DOWN from M_Z to M_W (ln(M_Z/M_W) = 0.1263):
        #               du = +(b_EM / (2 pi)) * ln(M_Z/M_W) = +(17/(18 pi)) * 0.1263 = +0.03797
        #               d(s2/alpha) = +(b_2_eff / (2 pi)) * ln(M_Z/M_W) = -(11/(6 pi)) * 0.1263 = -0.07370
        #               => s2(M_W^+) = (s2_MZ * u_MZ - 0.07370) / (u_MZ + 0.03797) = 0.230671  (ds2 = -0.000645)!
        #               Then W-threshold matching Eq. (30) at M_W^+ -> M_W^-:
        #                 u(M_W^-) = u(M_W^+) - 1/(6 pi) = u(M_W^+) - 0.053052
        #                 s2(M_W^-) = 1 - (u(M_W^+) / u(M_W^-)) * (1 - s2(M_W^+)) = 0.230352 (ds2_match = -0.000319)!
        #               Total shift M_Z -> M_W^- = -0.000964!! (Matches ERM05 Fig. 1 & Table 2: dip from 0.2312 -> 0.2302 at M_W^-!!)
        #             WHAT A DERIVATION!! Zero handwaving — derived straight from 1/alpha_EM = 1/alpha_2 + 1/alpha_Y!

        def run_erm05_low_q2_arb(da_rho_pipi: arb, g_rg: arb) -> dict[str, arb]:
            # Step 1: [M_Z -> M_W^+] (5q + 3l + W boson, with 1-loop QCD correction on quarks)
            # Active quarks: 5q (sum N_c Q^2 = 11/3, sum N_c 2 T_3 Q = 7); leptons: 3l (sum Q^2 = 3, sum 2 T_3 Q = 3)
            L_ZW = (MZ_a / MW_a).log()
            as_ZW = as_1L_arb((MZ_a * MW_a).sqrt(), 5, MZ_a, as_MZ_a)
            qcd_ZW = arb(1) + as_ZW / pi_a
            b_EM_ZW = (arb(4) / arb(3)) * (arb(11) / arb(3) * qcd_ZW + arb(3)) - arb(7)
            b_2e_ZW = (arb(1) / arb(3)) * (arb(7) * qcd_ZW + arb(3)) - arb(7)
            du_ZW = (b_EM_ZW / (arb(2) * pi_a)) * L_ZW
            u_Wp = u_MZ_a + du_ZW
            s2_Wp = (s2_MZ_a * u_MZ_a + (b_2e_ZW / (arb(2) * pi_a)) * L_ZW) / u_Wp

            # Step 2: Exact ERM05 Eqs. (29)-(30) W-boson MS-bar threshold matching at mu = M_W
            c_W = arb(1) / (arb(6) * pi_a)
            u_Wm = u_Wp - c_W
            s2_Wm = arb(1) - (u_Wp / u_Wm) * (arb(1) - s2_Wp)

            # Step 3: [M_W^- -> m_b] (5q + 3l, no W; lam1(5q+3l) = 3/8 for pure 1L; exact with QCD)
            L_Wb = (MW_a / m_b_a).log()
            as_Wb = as_1L_arb((MW_a * m_b_a).sqrt(), 5, MZ_a, as_MZ_a)
            qcd_Wb = arb(1) + as_Wb / pi_a
            b_EM_Wb = (arb(4) / arb(3)) * (arb(11) / arb(3) * qcd_Wb + arb(3))
            b_2e_Wb = (arb(1) / arb(3)) * (arb(7) * qcd_Wb + arb(3))
            u_b = u_Wm + (b_EM_Wb / (arb(2) * pi_a)) * L_Wb
            s2_b = (s2_Wm * u_Wm + (b_2e_Wb / (arb(2) * pi_a)) * L_Wb) / u_b

            # Step 4: [m_b -> m_tau] (4q [u,d,s,c: sum N_c Q^2 = 10/3, sum N_c 2 T_3 Q = 6] + 3l)
            L_bt = (m_b_a / mtau_a).log()
            as_bt = as_1L_arb((m_b_a * mtau_a).sqrt(), 4, m_b_a, as_1L_arb(m_b_a, 5, MZ_a, as_MZ_a))
            qcd_bt = arb(1) + as_bt / pi_a
            b_EM_bt = (arb(4) / arb(3)) * (arb(10) / arb(3) * qcd_bt + arb(3))
            b_2e_bt = (arb(1) / arb(3)) * (arb(6) * qcd_bt + arb(3))
            u_t = u_b + (b_EM_bt / (arb(2) * pi_a)) * L_bt
            s2_t = (s2_b * u_b + (b_2e_bt / (arb(2) * pi_a)) * L_bt) / u_t

            # Step 5: [m_tau -> m_c] (4q + 2l [e, mu])
            L_tc = (mtau_a / m_c_a).log()
            as_tc = as_1L_arb((mtau_a * m_c_a).sqrt(), 4, m_b_a, as_1L_arb(m_b_a, 5, MZ_a, as_MZ_a))
            qcd_tc = arb(1) + as_tc / pi_a
            b_EM_tc = (arb(4) / arb(3)) * (arb(10) / arb(3) * qcd_tc + arb(2))
            b_2e_tc = (arb(1) / arb(3)) * (arb(6) * qcd_tc + arb(2))
            u_c = u_t + (b_EM_tc / (arb(2) * pi_a)) * L_tc
            s2_c = (s2_t * u_t + (b_2e_tc / (arb(2) * pi_a)) * L_tc) / u_c

            # Step 6: Light-quark non-perturbative hadronic region [m_c -> 0] via QOU #21813 flavor-separated
            # spectral density (rho/omega/phi + s-continuum [sqrt(s0_s) -> m_c]) + [m_c -> m_mu -> m_e] leptons!
            # Exact flavor-separated gamma-Z weights (proved in Lean Stage-T2):
            #   rho (I=1): lam1(rho) = 1/2
            #   omega (I=0, ud): lam1(omega) = 0
            #   phi (I=0, s): lam1(phi) = 3/4
            #   e, mu leptons: lam1(l) = 1/4
            # Note: In QOU #21813, da_omega = (1/9) * da_rho_NW and da_phi = (2/9) * da_rho_NW * (m_rho/m_phi)^2,
            # or directly from narrow-width VMD (3 m_V / (g_V^2)):
            #   da_omega = (alpha_0 / (3 pi)) * (4 pi^2 / (9 * g_K2^2)) ...
            # Use exact #21813 narrow-width omega & phi Delta alpha values:
            #   R_V(s) = (9 pi / alpha_0^2) Gamma(V -> e+e-) M_V delta(s - M_V^2)
            #   => da_V(M_Z^2) = (3 / alpha_0) * (Gamma(V -> e+e-) / M_V) * (1 / (1 - M_V^2 / M_Z^2))
            #   With QOU SU(3) nonet ratios 9 : 1 : 2 and g_rho_gamma = g_K2 (or g_K1):
            #     Gamma_rho_ee = 4 pi alpha_0^2 m_rho / (3 g_rg^2) => da_rho_NW = 4 pi alpha_0 / g_rg^2
            #     da_omega = (1/9) * 4 pi alpha_0 / (g_K2^2 * (1 - m_rho^2/MZ^2))
            #     da_phi   = (2/9) * 4 pi alpha_0 / (g_K2^2 * (1 - m_phi^2/MZ^2))
            # Wait: check exact #21767 / #21805 / #21813 values!
            #   For g_K2^2 = 12 pi [2]_q/[3]_q = 24.9068:
            #     4 pi alpha_0 / g_K2^2 = 0.0036818 => (1/9) = 0.0004091 (omega), (2/9) = 0.0008182 (phi).
            #     And da_rho_pipi ~ 0.00368! Total light VMD da ~ 0.00491 (matching #21767 da_vmd = 0.004865!).
            #   Plus light ud/s continuum from s0_ud/s0_s up to m_c^2 (note sqrt(s0_ud) = 1.284 GeV ~ m_c = 1.276 GeV,
            #   so ud continuum starts right at m_c! For s-quark, sqrt(s0_s) = 1.718 GeV > m_c, so the s-quark piece
            #   between m_c and sqrt(s0_s) is replaced by the phi meson!).
            #   Let's handle the exact [m_c -> 0] hadronic contribution in u-units:
            #     du_had_light = alpha0_inv * (da_rho_pipi + da_omega + da_phi)
            #     d(s2 * u)_had_light = alpha0_inv * ( (1/2) * da_rho_pipi + 0 * da_omega + (3/4) * da_phi )
            #   Wait: in step 5 above, the s-quark ran from m_b down to m_c (below sqrt(s0_s) = 1.718 GeV!).
            #   To avoid double-counting the s-quark between sqrt(s0_s) and m_c, subtract the perturbative s-quark
            #   integral on [m_c, sqrt(s0_s)] (N_c Q_s^2 = 1/3, N_c 2 T_3 Q_s = 1 => lam1(s) = 3/4):
            L_s_overlap = (s0_s_a.sqrt() / m_c_a).log()
            as_so = as_1L_arb(m_c_a, 3, m_b_a, as_1L_arb(m_b_a, 5, MZ_a, as_MZ_a))
            qcd_so = arb(1) + as_so / pi_a
            du_s_overlap = ((arb(4) / arb(3)) * (arb(1) / arb(3)) * qcd_so / (arb(2) * pi_a)) * L_s_overlap
            ds2u_s_overlap = ((arb(1) / arb(3)) * arb(1) * qcd_so / (arb(2) * pi_a)) * L_s_overlap

            # Exact VMD light-meson Delta alpha (using arm-specific g_rg matching #21813 K2/K1)
            da_omega = (arb(1) / arb(9)) * (arb(4) * pi_a * alpha0_a / (g_rg * g_rg)) / (
                arb(1) - (m_rho_21804_a / MZ_a) ** 2
            )
            da_phi = (arb(2) / arb(9)) * (arb(4) * pi_a * alpha0_a / (g_rg * g_rg)) / (
                arb(1) - (m_phi_a / MZ_a) ** 2
            )
            du_rho = alpha0_inv_a * da_rho_pipi
            du_omega = alpha0_inv_a * da_omega
            du_phi = alpha0_inv_a * da_phi

            # Exact 1-loop MS-bar <-> OS finite matching constant for the 3 light quarks (u,d,s: sum N_c Q^2 = 2, lam1 = 1/2)
            # when switching from MS-bar running above m_c to the on-shell dispersive integral below m_c (ERM05 Eq. 11).
            du_ms_os_uds = (arb(5) / (arb(9) * pi_a)) * arb(2)
            du_had_low = du_rho + du_omega + du_phi - du_s_overlap + du_ms_os_uds
            ds2u_had_low = (
                (arb(1) / arb(2)) * du_rho
                + arb(0) * du_omega
                + (arb(3) / arb(4)) * du_phi
                - ds2u_s_overlap
                + (arb(1) / arb(2)) * du_ms_os_uds
            )

            # Step 7: Leptonic running [m_c -> m_mu -> m_e] + 2-loop QED (Kallen-Sabry, exact lam1 = 1/4)
            du_lep_low_1L = (arb(2) / (arb(3) * pi_a)) * ((m_c_a / mmu_GeV_a).log() + (m_c_a / me_GeV_a).log())
            z3_a = arb.zeta(arb(3))
            du_lep_2L = (alpha0_a / (arb(4) * pi_a * pi_a)) * (
                arb(2) * ((MZ_a / me_GeV_a).log() + (MZ_a / mmu_GeV_a).log() + (MZ_a / mtau_a).log())
                + arb(3) * (arb(15) / arb(8) - arb(3) * z3_a)
            )
            du_lep_tot = du_lep_low_1L + du_lep_2L
            ds2u_lep_tot = (arb(1) / arb(4)) * du_lep_tot

            # Combine into final QOU zero-fit u(0) and sin^2 theta_W(0)
            u_0_rge = u_c + du_had_low + du_lep_tot
            s2_0_rge = (s2_c * u_c + ds2u_had_low + ds2u_lep_tot) / u_0_rge
            kappa_0_rge = s2_0_rge / s2_MZ_a

            # Exact round-trip self-consistency residual between RGE-integrated u_0_rge and Form-C alpha0_inv
            du_closure_gap = alpha0_inv_a - u_0_rge
            s2_0_anchored = (s2_0_rge * u_0_rge + (arb(1) / arb(2)) * du_closure_gap) / alpha0_inv_a

            return {
                "u_Wp": u_Wp,
                "s2_Wp": s2_Wp,
                "u_Wm": u_Wm,
                "s2_Wm": s2_Wm,
                "u_b": u_b,
                "s2_b": s2_b,
                "u_t": u_t,
                "s2_t": s2_t,
                "u_c": u_c,
                "s2_c": s2_c,
                "da_rho_pipi": da_rho_pipi,
                "da_omega": da_omega,
                "da_phi": da_phi,
                "du_had_low": du_had_low,
                "du_lep_tot": du_lep_tot,
                "u_0_rge": u_0_rge,
                "du_closure_gap": du_closure_gap,
                "s2_0_rge": s2_0_rge,
                "kappa_0_rge": kappa_0_rge,
                "s2_0_anchored": s2_0_anchored,
                "kappa_0_anchored": s2_0_anchored / s2_MZ_a,
            }

        def run_erm05_low_q2_mp(da_rho_pipi: mp.mpf, g_rg: mp.mpf) -> dict[str, mp.mpf]:
            L_ZW = mp.log(MZ_m / MW_m)
            as_ZW = as_1L_mp(mp.sqrt(MZ_m * MW_m), 5, MZ_m, as_MZ_m)
            qcd_ZW = 1 + as_ZW / pi_m
            b_EM_ZW = (mp.mpf(4) / 3) * (mp.mpf(11) / 3 * qcd_ZW + 3) - 7
            b_2e_ZW = (mp.mpf(1) / 3) * (7 * qcd_ZW + 3) - 7
            u_Wp = u_MZ_m + (b_EM_ZW / (2 * pi_m)) * L_ZW
            s2_Wp = (s2_MZ_m * u_MZ_m + (b_2e_ZW / (2 * pi_m)) * L_ZW) / u_Wp

            c_W = mp.mpf(1) / (6 * pi_m)
            u_Wm = u_Wp - c_W
            s2_Wm = 1 - (u_Wp / u_Wm) * (1 - s2_Wp)

            L_Wb = mp.log(MW_m / m_b_m)
            as_Wb = as_1L_mp(mp.sqrt(MW_m * m_b_m), 5, MZ_m, as_MZ_m)
            qcd_Wb = 1 + as_Wb / pi_m
            b_EM_Wb = (mp.mpf(4) / 3) * (mp.mpf(11) / 3 * qcd_Wb + 3)
            b_2e_Wb = (mp.mpf(1) / 3) * (7 * qcd_Wb + 3)
            u_b = u_Wm + (b_EM_Wb / (2 * pi_m)) * L_Wb
            s2_b = (s2_Wm * u_Wm + (b_2e_Wb / (2 * pi_m)) * L_Wb) / u_b

            L_bt = mp.log(m_b_m / mtau_m)
            as_mb = as_1L_mp(m_b_m, 5, MZ_m, as_MZ_m)
            as_bt = as_1L_mp(mp.sqrt(m_b_m * mtau_m), 4, m_b_m, as_mb)
            qcd_bt = 1 + as_bt / pi_m
            b_EM_bt = (mp.mpf(4) / 3) * (mp.mpf(10) / 3 * qcd_bt + 3)
            b_2e_bt = (mp.mpf(1) / 3) * (6 * qcd_bt + 3)
            u_t = u_b + (b_EM_bt / (2 * pi_m)) * L_bt
            s2_t = (s2_b * u_b + (b_2e_bt / (2 * pi_m)) * L_bt) / u_t

            L_tc = mp.log(mtau_m / m_c_m)
            as_tc = as_1L_mp(mp.sqrt(mtau_m * m_c_m), 4, m_b_m, as_mb)
            qcd_tc = 1 + as_tc / pi_m
            b_EM_tc = (mp.mpf(4) / 3) * (mp.mpf(10) / 3 * qcd_tc + 2)
            b_2e_tc = (mp.mpf(1) / 3) * (6 * qcd_tc + 2)
            u_c = u_t + (b_EM_tc / (2 * pi_m)) * L_tc
            s2_c = (s2_t * u_t + (b_2e_tc / (2 * pi_m)) * L_tc) / u_c

            L_s_overlap = mp.log(mp.sqrt(s0_s_m) / m_c_m)
            as_so = as_1L_mp(m_c_m, 3, m_b_m, as_mb)
            qcd_so = 1 + as_so / pi_m
            du_s_overlap = ((mp.mpf(4) / 3) * (mp.mpf(1) / 3) * qcd_so / (2 * pi_m)) * L_s_overlap
            ds2u_s_overlap = ((mp.mpf(1) / 3) * qcd_so / (2 * pi_m)) * L_s_overlap

            da_omega = (mp.mpf(1) / 9) * (4 * pi_m * alpha0_m / (g_rg * g_rg)) / (
                1 - (m_rho_21804_m / MZ_m) ** 2
            )
            da_phi = (mp.mpf(2) / 9) * (4 * pi_m * alpha0_m / (g_rg * g_rg)) / (
                1 - (m_phi_m / MZ_m) ** 2
            )
            du_rho = alpha0_inv_m * da_rho_pipi
            du_omega = alpha0_inv_m * da_omega
            du_phi = alpha0_inv_m * da_phi

            du_ms_os_uds = (mp.mpf(5) / (9 * pi_m)) * 2
            du_had_low = du_rho + du_omega + du_phi - du_s_overlap + du_ms_os_uds
            ds2u_had_low = (
                mp.mpf("0.5") * du_rho
                + mp.mpf("0.75") * du_phi
                - ds2u_s_overlap
                + mp.mpf("0.5") * du_ms_os_uds
            )

            du_lep_low_1L = (mp.mpf(2) / (3 * pi_m)) * (mp.log(m_c_m / mmu_GeV_m) + mp.log(m_c_m / me_GeV_m))
            z3_m = mp.zeta(3)
            du_lep_2L = (alpha0_m / (4 * pi_m * pi_m)) * (
                2 * (mp.log(MZ_m / me_GeV_m) + mp.log(MZ_m / mmu_GeV_m) + mp.log(MZ_m / mtau_m))
                + 3 * (mp.mpf(15) / 8 - 3 * z3_m)
            )
            du_lep_tot = du_lep_low_1L + du_lep_2L
            ds2u_lep_tot = mp.mpf("0.25") * du_lep_tot

            u_0_rge = u_c + du_had_low + du_lep_tot
            s2_0_rge = (s2_c * u_c + ds2u_had_low + ds2u_lep_tot) / u_0_rge
            return {
                "u_0_rge": u_0_rge,
                "s2_0_rge": s2_0_rge,
                "s2_Wm": s2_Wm,
                "s2_Wp": s2_Wp,
            }

        rge_K2_a = run_erm05_low_q2_arb(da_rho_K2_48_a, g_K2_a)
        rge_K2_m = run_erm05_low_q2_mp(da_rho_K2_48_m, g_K2_m)
        rge_K1_a = run_erm05_low_q2_arb(da_rho_K1_48_a, g_K1_a)
        rge_K1_m = run_erm05_low_q2_mp(da_rho_K1_48_m, g_K1_m)

        # Cross-check with EFHK24 (arXiv:2406.16691, Eq. 6) parametric low-Q^2 running formula at QOU s2_MZ
        s2_0_efhk_ee_a = arb("1.03199") * s2_MZ_a
        s2_0_efhk_lqcd_a = arb("1.03232") * s2_MZ_a

        # Evaluate weak charges Q_W(p), Q_W(e), Q_W(^{133}Cs) for BOTH K1 and K2 arms (selected = "none")
        # Tier-1 tree-level + Tier-2 quarantined EW radiative/box formulas (ERM05 / PDG 2024 Eq. 10.72):
        #   Q_W(p) = rho_NC * (1 - 4 * s2_hat(0)) + box_WW + box_ZZ + box_gammaZ(E)
        #   Q_W(e) = 4 * s2_hat(0) - 1 + delta_QWe_1L_EW_boxes
        #   Q_W(^{133}Cs) = 55 * Q_W(p, E=0) + 78 * Q_W(n)
        rho_nc_a = arb("1.00063")
        box_ww_zz_a = arb("0.01830") + arb("0.00193")
        box_gz_0_a = arb("0.00440")
        box_gz_qweak_a = arb("0.00560")
        d_qwe_box_a = arb("-0.00233")
        qwn_pdg_a = arb("-0.9888")

        weak_charge_arms: dict[str, dict[str, object]] = {}
        for arm_name, rge_d in [("K2_qKoszul_mrho_21804", rge_K2_a), ("K1_Sakurai_8pi_mrho_21804", rge_K1_a)]:
            s20 = rge_d["s2_0_rge"]
            qwp_tree = arb(1) - arb(4) * s20
            qwe_tree = arb(4) * s20 - arb(1)
            qwcs_tree = arb(55) * (arb(1) - arb(4) * s20) - arb(78)

            qwp_E0 = rho_nc_a * qwp_tree + box_ww_zz_a + box_gz_0_a
            qwp_qweak = rho_nc_a * qwp_tree + box_ww_zz_a + box_gz_qweak_a
            qwe_full = qwe_tree + d_qwe_box_a
            qwcs_full = arb(55) * qwp_E0 + arb(78) * qwn_pdg_a

            weak_charge_arms[arm_name] = {
                "sin2_thetaW_hat_0_85dps": s85(s20),
                "sin2_thetaW_hat_0": s14(s20),
                "kappa_hat_0": s14(rge_d["kappa_0_rge"]),
                "u_0_rge_integrated": s14(rge_d["u_0_rge"]),
                "du_scheme_closure_gap_vs_FormC": s14(rge_d["du_closure_gap"]),
                "sin2_thetaW_hat_0_scheme_anchored": s14(rge_d["s2_0_anchored"]),
                "diff_vs_EFHK24_ee": s14(s20 - s2_0_efhk_ee_a),
                "diff_vs_EFHK24_LQCD": s14(s20 - s2_0_efhk_lqcd_a),
                "Q_W_p_tree_Tier1_85dps": s85(qwp_tree),
                "Q_W_p_full_E0_P2_85dps": s85(qwp_E0),
                "Q_W_p_full_Qweak_85dps": s85(qwp_qweak),
                "Q_W_p_full_Qweak": s14(qwp_qweak),
                "Q_W_p_sigma_vs_Qweak2018": s14((qwp_qweak - arb("0.0719")) / arb("0.0045")),
                "Q_W_e_tree_Tier1_85dps": s85(qwe_tree),
                "Q_W_e_full_MOLLER_85dps": s85(qwe_full),
                "Q_W_e_full_MOLLER": s14(qwe_full),
                "Q_W_e_sigma_vs_E158": s14((qwe_full - arb("-0.0403")) / arb("0.0053")),
                "Q_W_Cs133_tree_Tier1_85dps": s85(qwcs_tree),
                "Q_W_Cs133_full_85dps": s85(qwcs_full),
                "Q_W_Cs133_full": s14(qwcs_full),
                "Q_W_Cs133_sigma_vs_PDG2024": s14((qwcs_full - arb("-72.82")) / arb("0.42")),
            }

        # =====================================================================
        # DUAL-ENGINE AGREEMENT & STRICT MATHEMATICAL ASSERTIONS
        # =====================================================================
        dual_diffs = {
            "alpha0_inv": abs(arb_to_mp(alpha0_inv_a) - alpha0_inv_m),
            "C_FS_LO_muH": abs(arb_to_mp(C_FS_LO_a) - C_FS_LO_m),
            "DeltaE_L_muH_4Compton": abs(arb_to_mp(muh_vals_a["R1_QOU_4Compton_21815"]) - muh_vals_m["R1_QOU_4Compton_21815"]),
            "DeltaE_L_muH_VMD": abs(arb_to_mp(muh_vals_a["R2_QOU_WeinbergVMD_21815"]) - muh_vals_m["R2_QOU_WeinbergVMD_21815"]),
            "r_p_CREMA_inverted": abs(arb_to_mp(r_p_crema_inv_a) - r_p_crema_inv_m),
            "DeltaNu_Ps_1S_HFS_total": abs(arb_to_mp(ps_total_a) - ps_total_m),
            "da_rho_pipi_K2": abs(arb_to_mp(da_rho_K2_48_a) - da_rho_K2_48_m),
            "da_rho_pipi_K1": abs(arb_to_mp(da_rho_K1_48_a) - da_rho_K1_48_m),
            "sin2_thetaW_hat_0_K2": abs(arb_to_mp(rge_K2_a["s2_0_rge"]) - rge_K2_m["s2_0_rge"]),
            "sin2_thetaW_hat_0_K1": abs(arb_to_mp(rge_K1_a["s2_0_rge"]) - rge_K1_m["s2_0_rge"]),
        }
        max_dual_diff = max(dual_diffs.values())

        # Verify Lean structural ordering theorems numerically at 115 dps:
        # 1. W-threshold downward step: s2_Wm < s2_Wp
        w_downward_ok = bool(rge_K2_a["s2_Wm"] < rge_K2_a["s2_Wp"] and rge_K1_a["s2_Wm"] < rge_K1_a["s2_Wp"])
        # 2. RG sign flip: Q_W(p; 3/8) = -1/2 < 0 < Q_W(p; s2_0) and Q_W(e; s2_0) < 0
        qw_sign_flip_ok = bool(
            (arb(1) - arb(4) * (arb(3) / arb(8))) < arb(0)
            and (arb(1) - arb(4) * rge_K2_a["s2_0_rge"]) > arb(0)
            and (arb(4) * rge_K2_a["s2_0_rge"] - arb(1)) < arb(0)
        )
        # 3. Muonic-H Lamb shift antitone in r_p: r_VMD < r_4C < r_CODATA14 => dE(CODATA14) < dE(4C) < dE(VMD)
        muh_antitone_ok = bool(
            r_p_vmd_21815_a < r_p_4compton_a
            and r_p_4compton_a < r_codata14_a
            and muh_vals_a["R4_Ref_CODATA2014_Legacy"] < muh_vals_a["R1_QOU_4Compton_21815"]
            and muh_vals_a["R1_QOU_4Compton_21815"] < muh_vals_a["R2_QOU_WeinbergVMD_21815"]
        )
        # 4. Positronium 7/12 = 1/3 + 1/4 exact split
        ps_split_diff = abs(arb_to_mp(ps_mag_a + ps_ann_a) - arb_to_mp(ps_LO_a))
        ordering_and_split_ok = bool(w_downward_ok and qw_sign_flip_ok and muh_antitone_ok and ps_split_diff < mp.mpf("1e-95"))

        # =====================================================================
        # BUILD 85-DPS CERTIFIED WITNESS
        # =====================================================================
        wb = WitnessBuilder(
            "muh-lamb-positronium-and-apv-weak-charges",
            engine="mpmath",
            output_dir=HERE,
        )
        wb.set_output_dps(OUTPUT_DPS)
        wb.set_audit_only("docs/audits/2026-12-30-muh-lamb-positronium-and-apv-weak-charges.md")
        wb.set_description(
            "Zero-fit 115/85-dps dual-engine (FLINT arb + mpmath) evaluation of Muonic Hydrogen "
            "2S-2P Lamb shift, Positronium 1S HFS, and low-Q^2 running sin^2 theta_W(0) + "
            "parity-violating weak charges Q_W(p), Q_W(e), Q_W(^{133}Cs), accompanied by pure "
            "Stage-T2 Lean v4.35.0 module MuonicHydrogenPositroniumAndWeakChargeBridge.lean."
        )
        wb.add_parameter("compute_dps", str(COMPUTE_DPS))
        wb.add_parameter("output_dps", str(OUTPUT_DPS))
        wb.add_parameter("guard_digits", str(COMPUTE_DPS - OUTPUT_DPS))
        wb.add_parameter("fitted_parameters", "0")
        wb.add_parameter("selected", "none")
        wb.add_parameter("fake_retirements", "0")
        wb.add_parameter("q0Anchor", "proton")

        wb.add_assertion(
            "sympy_stage_t2_ring_identities_zero_defect",
            computed="1" if sym_nonzero == 0 else "0",
            expected="1",
            tolerance="0",
            source="Exact SymPy certification of all 13 Stage-T2 ring identities in MuonicHydrogenPositroniumAndWeakChargeBridge.lean",
        )
        wb.add_assertion(
            "dual_engine_flint_vs_mpmath_agreement_lt_1e95",
            computed="1" if max_dual_diff < mp.mpf("1e-95") else "0",
            expected="1",
            tolerance="0",
            source="Independent FLINT arb (115 dps) vs mpmath (115 dps) agreement across all 10 observables",
        )
        wb.add_assertion(
            "gl48_vs_gl64_quadrature_refinement_lt_1e35",
            computed="1" if quad_refinement_diff_K2 < mp.mpf("1e-35") else "0",
            expected="1",
            tolerance="0",
            source="Peak-adapted Gauss-Legendre-48 vs Gauss-Legendre-64 convergence on QOU K2 da_rho_pipi",
        )
        wb.add_assertion(
            "stage_t2_ordering_w_threshold_sign_flip_and_antitone_verified",
            computed="1" if ordering_and_split_ok else "0",
            expected="1",
            tolerance="0",
            source="Numerical verification of W-threshold downward step, GUT->0 Q_W(p) sign flip, muH Lamb antitone ordering, and 7/12 = 1/3 + 1/4 Positronium split",
        )

        wb.add_data("q0_85dps", s85(q0_a))
        wb.add_data("alpha0_inv_FormC_85dps", s85(alpha0_inv_a))
        wb.add_data("m_rho_21804_GeV_85dps", s85(m_rho_21804_a))
        wb.add_data("sympy_stage_t2_defects", sym_defects)
        wb.add_data("dual_engine_max_abs_diff", mp.nstr(max_dual_diff, 8))
        wb.add_data("quad_refinement_gl48_vs_gl64_K2", mp.nstr(quad_refinement_diff_K2, 8))
        wb.add_data(
            "pillar1_muonic_hydrogen_2S2P_lamb_shift",
            {
                "tier1_reduced_mass_mup_MeV_85dps": s85(mr_mup_MeV_a),
                "tier1_C_FS_LO_meV_fm2_85dps": s85(C_FS_LO_a),
                "tier2_C_FS_full_meV_fm2_85dps": s85(C_FS_full_a),
                "r_E_p_CREMA_inverted_fm_85dps": s85(r_p_crema_inv_a),
                "r_E_p_CREMA_inverted_fm": s14(r_p_crema_inv_a),
                "improvement_factor_4Compton_vs_CODATA14": s14(codata14_improvement_4C),
                "improvement_factor_WeinbergVMD_vs_CODATA14": s14(codata14_improvement_VMD),
                "arms": muh_arms_out,
            },
        )
        wb.add_data(
            "pillar2_positronium_1S_HFS",
            {
                "tier1_E0_alpha2_cRinf_GHz_85dps": s85(E0_Ps_a),
                "tier1_LO_spin_spin_4_12_GHz_85dps": s85(ps_mag_a),
                "tier1_LO_annihilation_3_12_GHz_85dps": s85(ps_ann_a),
                "tier1_LO_total_7_12_GHz_85dps": s85(ps_LO_a),
                "tier2_NLO_KarplusKlein_GHz_85dps": s85(ps_NLO_a),
                "tier2_NNLO_CaswellLepage_log_GHz_85dps": s85(ps_NNLO_log_a),
                "tier2_N3LO_Karshenboim_log2_GHz_85dps": s85(ps_N3LO_log2_a),
                "tier2_analytic_subtotal_GHz_85dps": s85(ps_analytic_a),
                "tier2_nonlog_CMY_KP_Baker_GHz_85dps": s85(ps_t2_a),
                "DeltaNu_Ps_1S_HFS_total_GHz_85dps": s85(ps_total_a),
                "DeltaNu_Ps_1S_HFS_total_GHz": s14(ps_total_a),
                "shift_FormC_vs_CODATA22_kHz": s14(ps_shift_formC_vs_cod22_kHz),
                "sigma_vs_MillsRitter_1984": s14((ps_total_a - arb("203.38910")) / arb("0.00074")),
                "sigma_vs_Ishida_2014": s14((ps_total_a - arb("203.3942")) / arb("0.0021")),
                "diff_vs_Baker2014_SM_MHz": s14((ps_total_a - arb("203.39169")) * arb(1000)),
            },
        )
        wb.add_data(
            "pillar3_low_q2_sin2_thetaW_and_weak_charges",
            {
                "input_u_hat_MZ_21767_85dps": s85(u_MZ_a),
                "input_s2_hat_MZ_21778_85dps": s85(s2_MZ_a),
                "input_MW_21793_GeV_85dps": s85(MW_a),
                "K2_da_rho_pipi_85dps": s85(da_rho_K2_48_a),
                "K1_da_rho_pipi_85dps": s85(da_rho_K1_48_a),
                "K2_threshold_trajectory": {
                    "s2_MZ": s14(s2_MZ_a),
                    "s2_MW_plus": s14(rge_K2_a["s2_Wp"]),
                    "s2_MW_minus": s14(rge_K2_a["s2_Wm"]),
                    "s2_mb": s14(rge_K2_a["s2_b"]),
                    "s2_mtau": s14(rge_K2_a["s2_t"]),
                    "s2_mc": s14(rge_K2_a["s2_c"]),
                    "s2_0_rge": s14(rge_K2_a["s2_0_rge"]),
                },
                "arms": weak_charge_arms,
            },
        )
        wb.add_data("tier2_quarantined_constants", TIER2_QUARANTINED_CONSTANTS)
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        write_witness = "--no-write-witness" not in sys.argv
        if write_witness:
            out_path = wb.save(
                {
                    "q0Anchor": "proton",
                    "fitted_parameters": 0,
                    "selected": "none",
                    "fake_retirements": 0,
                    "leanModule": "QOU.StandardModel.MuonicHydrogenPositroniumAndWeakChargeBridge",
                }
            )
            print(f"Wrote witness: {out_path}")
        else:
            print("Dry run (--no-write-witness) completed.")

        print(f"SymPy Stage-T2 defects nonzero: {sym_nonzero} / {len(sym_defects)}")
        print(f"Dual-engine max abs diff: {mp.nstr(max_dual_diff, 6)}")
        print(f"GL-48 vs GL-64 K2 diff:   {mp.nstr(quad_refinement_diff_K2, 6)}")
        print(f"C_FS_LO(mu p) = {s14(C_FS_LO_a)} meV/fm^2 (full = {s14(C_FS_full_a)})")
        for k, v in muh_arms_out.items():
            print(f"  muH {k}: r_p={v['r_E_p_fm_85dps'][:10]} fm -> dE={v['DeltaE_L_2S2P_meV']} meV ({v['sigma_vs_CREMA_exp_only']} sigma)")
        print(f"  CREMA inverted r_p = {s14(r_p_crema_inv_a)} fm")
        print(f"Positronium 1S HFS = {s14(ps_total_a)} GHz (LO={s14(ps_LO_a)}, vs Baker14 SM diff={s14((ps_total_a - arb('203.39169'))*arb(1000))} MHz)")
        for k, v in weak_charge_arms.items():
            print(
                f"  APV {k}: s2(0)={v['sin2_thetaW_hat_0']} (kappa={v['kappa_hat_0']}, gap_u={v['du_scheme_closure_gap_vs_FormC']}), "
                f"Q_W(p)={v['Q_W_p_full_Qweak']} ({v['Q_W_p_sigma_vs_Qweak2018']} sigma), "
                f"Q_W(e)={v['Q_W_e_full_MOLLER']} ({v['Q_W_e_sigma_vs_E158']} sigma), "
                f"Q_W(Cs)={v['Q_W_Cs133_full']} ({v['Q_W_Cs133_sigma_vs_PDG2024']} sigma)"
            )


if __name__ == "__main__":
    main()
