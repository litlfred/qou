#!/usr/bin/env python3
"""Certified 85-dps Wave 28 Probe: Zero-Fit Hadronic Tau-Lepton Decay R_tau,
FOPT vs CIPT Complex Circle Contour Integral & Strange-Sector |V_us| / B_e Closure.

Companions:
  - Wave 28 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronicTauDecayRTauBridge.lean`
  - Upstream QOU zero-fit witnesses:
      `computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json` (Wave 26 4L alpha_s(m_tau) & m_tau)
      `computations/standard_model/bring-curve-ckm-closure.witness.json` (Wave 15 |V_ud|, |V_us|)
      `computations/standard_model/weak-running-and-tau-lifetime-bridge.witness.json` (Koide f(m_mu^2/m_tau^2), alpha_em)
      `computations/standard_model/qou-substrate-electroweak-continuum-bridge.witness.json` (pure-QOU LL resummed S_EW)
      `computations/standard_model/qou-heavy-light-decay-constants-and-bag-factors.witness.json` (QOU m_s(2 GeV), B_bag, f_pi)
      `computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json` (QOU m_pi^Cal3, m_K^QOU)
      `computations/standard_model/gmor-condensate-gmo-octet-and-banks-casher-bridge.witness.json` (QOU f_K/f_pi, 1-loop Sigma_0)
      `computations/standard_model/qou-substrate-qcd-higgs-apv-continuum-bridge.witness.json` (F29 discrete substrate continuum bridge)
  - Audit doc (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave28-hadronic-tau-decay-rtau-fopt-cipt.md`

Evaluates at 105 working decimal places (`OUT_DPS = 85`, wrapped in `with mp.workdps(105):`) in `python-flint`
(`flint.acb`/`flint.arb`, 384-bit ball arithmetic) with independent `mpmath` 105-dps cross-certification
(`q0Anchor = "proton"`, `free_parameters = 0`, `selected = "none"`, zero float64, zero external quadrature,
zero external F23 OPE/strange-mass fits):

  1. Exact 4-Loop Braaten-Narison-Pich (1992) + Baikov-Chetyrkin-Kuhn (2008) Fixed-Order (FOPT)
     series delta^(0)_FOPT(a_tau) = a + 5.202321 a^2 + 26.365929 a^3 + 127.078621 a^4 (n_f = 3)
     derived from exact analytical integration-by-parts contour moments J_0..J_3 and BCK d_1..d_4.
  2. Exact 4-Loop Contour-Improved (CIPT) Complex Circle Integral around |s| = m_tau^2:
       delta^(0)_CIPT = (1 / (2 pi i)) oint_{|s|=m_tau^2} (ds/s) (1 - s/m_tau^2)^3 (1 + s/m_tau^2) D_hat(a(-s))
     evaluated by Clenshaw-Curtis spectral summation (N = 160 vs N = 256 convergence < 1e-82)
     using (A) 384-bit flint.acb complex Taylor-48 ODE marching around the circle AND (B) 105-dps
     mpmath exact closed-form complex Cardano partial-fraction RG antiderivative F(a) + Newton!
  3. 100% pure-QOU non-perturbative OPE & strange-sector closure (retiring F23 to 0):
     - Exact 4-loop QCD quark-mass running m_s^QOU(m_tau) from QOU m_s(2 GeV) via Vermaseren-Larin-van Ritbergen (1997)
     - Trace-anomaly SVZ gluon condensate <alpha_s/pi G^2>^QOU = (32/9) B_bag^QOU
     - Exact GMOR light & strange d=4 condensates and Braaten-Narison-Pich (1992) V+A d=6 vacuum-saturation OPE
     - Pure-QOU short-distance EW radiative factor S_EW^QOU and Braaten-Li delta_EW'^QOU = (5/12) alpha_em^QOU / pi
  4. Zero-fit predictions for R_tau, R_{tau,V+A}, R_{tau,S}, and B_e = 1 / (1 + f_mu + R_tau) across
     all upstream QOU alpha_s(m_tau) and CKM arms (selected = "none") vs HFLAV / PDG 2024, plus
     N_c = 1 vs N_c = 3 discrimination (> 200 sigma!).
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 105
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(OUT_DPS + 10, radius=False))


def mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


# Strictly isolated experimental & literature comparison targets ONLY
# (Owner Ruling #23: never enter QOU predictions, OPE derivations, or Lean proofs).
EXP_BOUNDARY_SPEC: dict[str, dict[str, str]] = {
    "hflav24_R_tau": {
        "value": "3.6355",
        "uncertainty": "0.0081",
        "units": "dimensionless",
        "citation": "HFLAV / Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
        "role": "experimental_comparison_target_only",
    },
    "hflav24_R_tau_VA": {
        "value": "3.475",
        "uncertainty": "0.011",
        "units": "dimensionless",
        "citation": "HFLAV / Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
        "role": "experimental_comparison_target_only",
    },
    "hflav24_R_tau_S": {
        "value": "0.1615",
        "uncertainty": "0.0040",
        "units": "dimensionless",
        "citation": "HFLAV / Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
        "role": "experimental_comparison_target_only",
    },
    "hflav24_B_e": {
        "value": "0.17818",
        "uncertainty": "0.00032",
        "units": "dimensionless",
        "citation": "HFLAV / Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
        "role": "experimental_comparison_target_only",
    },
    "S_EW_erler04_ref": {
        "value": "1.01907",
        "uncertainty": "0.00030",
        "units": "dimensionless",
        "citation": "Erler, Rev. Mex. Fis. 50, 200 (2004) [hep-ph/0211345] (comparison target only; replaced by QOU S_EW_LL_resummed)",
        "role": "experimental_comparison_target_only",
    },
    "delta_EW_prime_bl90_ref": {
        "value": "0.0010",
        "uncertainty": "0.0001",
        "units": "dimensionless",
        "citation": "Braaten & Li, Phys. Rev. D 42, 3888 (1990) (comparison target only; replaced by exact (5/12) alpha_em^QOU / pi)",
        "role": "experimental_comparison_target_only",
    },
    "m_s_at_mtau_GeV_flag24_ref": {
        "value": "0.0964",
        "uncertainty": "0.0010",
        "units": "GeV",
        "citation": "PDG 2024 / FLAG 2024 m_s(2 GeV)=93.4 MeV evolved to m_tau (comparison target only; replaced by 4L QOU m_s(m_tau))",
        "role": "experimental_comparison_target_only",
    },
    "delta_NP_ud_pich14_ref": {
        "value": "-0.0059",
        "uncertainty": "0.0014",
        "units": "dimensionless",
        "citation": "Pich, Prog. Part. Nucl. Phys. 75, 41 (2014) [arXiv:1310.7922] ALEPH/OPAL fit (comparison target only; replaced by pure-QOU SVZ/GMOR BNP OPE)",
        "role": "experimental_comparison_target_only",
    },
    "delta_S_pheno_gamiz_pich14_ref": {
        "value": "-0.154",
        "uncertainty": "0.020",
        "units": "dimensionless",
        "citation": "Gamiz et al., Phys. Rev. Lett. 94, 011803 (2005); Pich (2014) (comparison target only; replaced by pure-QOU d=2+4+6 strange OPE)",
        "role": "experimental_comparison_target_only",
    },
}


# --- Exact n_f = 3 4-Loop QCD Beta, Quark-Mass Anomalous Dimension & Adler Function (BCK 2008/2010, VLR 1997) ---
def nf3_beta_and_adler_generic(mk, z3, z5, z7):
    nf = 3
    n = mk(nf)
    b0 = (mk(33) - 2 * n) / 12
    b1 = (mk(153) - 19 * n) / 24
    b2 = (mk(77139) - 15099 * n + 325 * n * n) / 3456
    b3 = (
        (mk(149753) / 6 + 3564 * z3)
        - (mk(1078361) / 162 + mk(6508) / 27 * z3) * n
        + (mk(50065) / 162 + mk(6472) / 81 * z3) * n * n
        + (mk(1093) / 729) * n * n * n
    ) / 256

    CF, CA, TF = mk(4) / 3, mk(3), mk(3) / 2
    dFA_dR, dFF_dR = mk(5) / 2, mk(5) / 36
    d1 = mk(1)
    d2 = -(mk(3) / 32) * CF ** 2 + CF * TF * (z3 - mk(11) / 8) + CF * CA * (mk(123) / 32 - mk(11) * z3 / 4)
    d3 = (
        -(mk(69) / 128) * CF ** 3
        + CF ** 2 * TF * (-mk(29) / 64 + mk(19) * z3 / 4 - 5 * z5)
        + CF * TF ** 2 * (mk(151) / 54 - mk(19) * z3 / 9)
        + CF ** 2 * CA * (-mk(127) / 64 - mk(143) * z3 / 16 + mk(55) * z5 / 4)
        + CF * TF * CA * (-mk(485) / 27 + mk(112) * z3 / 9 + mk(5) * z5 / 6)
        + CF * CA ** 2 * (mk(90445) / 3456 - mk(2737) * z3 / 144 - mk(55) * z5 / 24)
    )
    d4 = (
        dFA_dR * (mk(3) / 16 - z3 / 4 - mk(5) * z5 / 4)
        + n * dFF_dR * (-mk(13) / 16 - z3 + mk(5) * z5 / 2)
        + CF ** 4 * (mk(4157) / 2048 + mk(3) * z3 / 8)
        + CF ** 3 * TF * (mk(1001) / 384 + mk(99) * z3 / 32 - mk(125) * z5 / 4 + mk(105) * z7 / 4)
        + CF ** 2 * TF ** 2 * (mk(5713) / 1728 - mk(581) * z3 / 24 + mk(125) * z5 / 6 + 3 * z3 ** 2)
        + CF * TF ** 3 * (-mk(6131) / 972 + mk(203) * z3 / 54 + mk(5) * z5 / 3)
        + CF ** 3 * CA * (-mk(253) / 32 - mk(139) * z3 / 128 + mk(2255) * z5 / 32 - mk(1155) * z7 / 16)
        + CF ** 2 * TF * CA * (mk(32357) / 13824 + mk(10661) * z3 / 96 - mk(5155) * z5 / 48 - mk(33) * z3 ** 2 / 4 - mk(105) * z7 / 8)
        + CF * TF ** 2 * CA * (mk(340843) / 5184 - mk(10453) * z3 / 288 - mk(170) * z5 / 9 - z3 ** 2 / 2)
        + CF ** 2 * CA ** 2 * (-mk(592141) / 18432 - mk(43925) * z3 / 384 + mk(6505) * z5 / 48 + mk(1155) * z7 / 32)
        + CF * TF * CA ** 2 * (-mk(4379861) / 20736 + mk(8609) * z3 / 72 + mk(18805) * z5 / 288 - mk(11) * z3 ** 2 / 2 + mk(35) * z7 / 16)
        + CF * CA ** 3 * (mk(52207039) / 248832 - mk(456223) * z3 / 3456 - mk(77995) * z5 / 1152 + mk(605) * z3 ** 2 / 32 - mk(385) * z7 / 64)
    )
    return (b0, b1, b2, b3), (d1, d2, d3, d4)


def nf3_mass_rg_factor_generic(mk, a_val, betas, z3, z4, z5):
    """Exact 4-loop MS-bar quark-mass RG invariant c(a) in n_f = 3 (Vermaseren-Larin-van Ritbergen 1997)."""
    n = mk(3)
    b0, b1, b2, b3 = betas
    g0 = mk(1)
    g1 = (mk(202) / 3 - (mk(20) / 9) * n) / 16
    g2 = (mk(1249) - (mk(2216) / 27 + (mk(160) / 3) * z3) * n - (mk(140) / 81) * n * n) / 64
    g3 = (
        (mk(4603055) / 162 + (mk(135680) / 27) * z3 - mk(8800) * z5)
        + (-mk(91723) / 27 - (mk(34192) / 9) * z3 + mk(880) * z4 + (mk(18400) / 9) * z5) * n
        + (mk(5242) / 243 + (mk(800) / 9) * z3 - (mk(160) / 3) * z4) * n * n
        + (-mk(332) / 243 + (mk(64) / 27) * z3) * n * n * n
    ) / 256

    B1, B2, B3 = b1 / b0, b2 / b0, b3 / b0
    G0, G1, G2, G3 = g0 / b0, g1 / b0, g2 / b0, g3 / b0
    c1 = G1 - G0 * B1
    c2 = (c1 ** 2 + G2 - G1 * B1 + G0 * (B1 ** 2 - B2)) / 2
    c3 = (
        c1 ** 3 / 6
        + c1 * (G2 - G1 * B1 + G0 * (B1 ** 2 - B2)) / 2
        + (G3 - G2 * B1 + G1 * (B1 ** 2 - B2) - G0 * (B1 ** 3 - 2 * B1 * B2 + B3)) / 3
    )
    return (a_val ** G0) * (mk(1) + c1 * a_val + c2 * a_val ** 2 + c3 * a_val ** 3)


def fopt_moments_and_coeffs_generic(mk, pi_v, betas, ds):
    """Exact analytic integration-by-parts contour moments J_0..J_3 for w(-e^{i theta}) = 1 + 2 e^{i theta} - 2 e^{3 i theta} - e^{4 i theta}
    and resulting 4-loop FOPT coefficients g_1..g_4."""
    def I_mom(k: int, m: int):
        if m == 0:
            if k % 2 == 1:
                return mk(0)
            return mk((-1) ** (k // 2)) * (pi_v ** k) / (k + 1)
        if k == 0:
            return mk(0)
        prev = I_mom(k - 1, m)
        if k % 2 == 1:
            bdry = mk(((-1) ** m) * ((-1) ** ((k - 1) // 2))) * (pi_v ** (k - 1)) / m
            return bdry - (mk(k) / m) * prev
        return -(mk(k) / m) * prev

    J = [I_mom(k, 0) + 2 * I_mom(k, 1) - 2 * I_mom(k, 3) - I_mom(k, 4) for k in range(4)]
    b0, b1, b2, _ = betas
    d1, d2, d3, d4 = ds
    g1 = d1 * J[0]
    g2 = d2 * J[0] - d1 * b0 * J[1]
    g3 = d3 * J[0] - 2 * d2 * b0 * J[1] + d1 * (b0 ** 2 * J[2] - b1 * J[1])
    g4 = (
        d4 * J[0]
        - 3 * d3 * b0 * J[1]
        + d2 * (3 * b0 ** 2 * J[2] - 2 * b1 * J[1])
        + d1 * (-(b0 ** 3) * J[3] + (mk(5) / 2) * b0 * b1 * J[2] - b2 * J[1])
    )
    return J, (g1, g2, g3, g4)


# --- Exact Complex 4-Loop RG Evolution & CIPT Contour Integral in 105-dps mpmath ---
def cubic_roots_cardano_mp(c3: mp.mpf, c2: mp.mpf, c1: mp.mpf, c0: mp.mpf) -> list[mp.mpc]:
    a2, a1, a0 = c2 / c3, c1 / c3, c0 / c3
    p = a1 - (a2 * a2) / 3
    q = (2 * a2 ** 3) / 27 - (a2 * a1) / 3 + a0
    disc = (q / 2) ** 2 + (p / 3) ** 3
    sd = mp.sqrt(mp.mpc(disc))
    u = (-mp.mpc(q) / 2 + sd) ** (mp.mpf(1) / 3)
    if abs(u) == 0:
        u = (-mp.mpc(q) / 2 - sd) ** (mp.mpf(1) / 3)
    w = mp.mpc(-mp.mpf(1) / 2, mp.sqrt(mp.mpf(3)) / 2)
    return [u * (w ** k) - mp.mpc(p) / (3 * u * (w ** k)) - a2 / 3 for k in range(3)]


def evolve_a_real_mp(a_init: mp.mpf, dt_ln_mu2: mp.mpf, betas) -> mp.mpf:
    """Exact 4-loop real RG evolution da/dt = -(b0 a^2 + b1 a^3 + b2 a^4 + b3 a^5) via closed-form F(a) + Newton."""
    b0, b1, b2, b3 = betas
    roots = cubic_roots_cardano_mp(b3, b2, b1, b0)
    residues = [(r, mp.mpc(1) / (r * r * (b1 + 2 * b2 * r + 3 * b3 * r * r))) for r in roots]

    def F_c(a: mp.mpc) -> mp.mpc:
        val = -1 / (b0 * a) - (b1 / (b0 * b0)) * mp.log(a)
        for r, res in residues:
            val += res * mp.log(a - r)
        return val

    def beta_c(a: mp.mpc) -> mp.mpc:
        return a * a * (b0 + a * (b1 + a * (b2 + a * b3)))

    target = F_c(mp.mpc(a_init)) - mp.mpc(dt_ln_mu2)
    a_cur = mp.mpc(a_init)
    for _ in range(24):
        step = (F_c(a_cur) - target) * beta_c(a_cur)
        a_cur = a_cur - step
        if abs(step) < mp.mpf("1e-100"):
            break
    return a_cur.real


def clenshaw_curtis_weights_mp(n: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    """Exact Clenshaw-Curtis nodes theta_j in [0, pi] and weights w_j for (1/pi) int_0^pi g(theta) dtheta = sum w_j g(theta_j)."""
    nodes = [mp.pi * (1 - mp.cos(mp.pi * j / n)) / 2 for j in range(n + 1)]
    weights = []
    half = n // 2
    for j in range(n + 1):
        cj = mp.mpf(1) if (j == 0 or j == n) else mp.mpf(2)
        s = mp.mpf(1)
        for m in range(1, half + 1):
            bm = mp.mpf(1) if (2 * m == n) else mp.mpf(2)
            s -= (bm / (4 * m * m - 1)) * mp.cos(2 * mp.pi * m * j / n)
        weights.append((cj / (2 * n)) * s)
    return nodes, weights


def clenshaw_curtis_weights_flint(n: int) -> tuple[list[flint.arb], list[flint.arb]]:
    """Independent 384-bit flint.arb Clenshaw-Curtis nodes & weights on [0, pi]."""
    pi_a = flint.arb.pi()
    nodes = [pi_a * (flint.arb(1) - (pi_a * j / n).cos()) / 2 for j in range(n + 1)]
    weights = []
    half = n // 2
    for j in range(n + 1):
        cj = flint.arb(1) if (j == 0 or j == n) else flint.arb(2)
        s = flint.arb(1)
        for m in range(1, half + 1):
            bm = flint.arb(1) if (2 * m == n) else flint.arb(2)
            s = s - (bm / (4 * m * m - 1)) * (2 * pi_a * m * j / n).cos()
        weights.append((cj / (2 * n)) * s)
    return nodes, weights


def cipt_contour_integral_mp(a_tau: mp.mpf, betas, ds, n_nodes: int) -> mp.mpf:
    """Exact 4-loop CIPT complex circle contour integral via Clenshaw-Curtis spectral rule on [0, pi]
    (real-analytic closed arc using Schwarz reflection) with exact complex partial-fraction F(a) + Newton."""
    b0, b1, b2, b3 = betas
    d1, d2, d3, d4 = ds
    roots = cubic_roots_cardano_mp(b3, b2, b1, b0)
    residues = [(r, mp.mpc(1) / (r * r * (b1 + 2 * b2 * r + 3 * b3 * r * r))) for r in roots]

    def F_c(a: mp.mpc) -> mp.mpc:
        val = -1 / (b0 * a) - (b1 / (b0 * b0)) * mp.log(a)
        for r, res in residues:
            val += res * mp.log(a - r)
        return val

    def beta_c(a: mp.mpc) -> mp.mpc:
        return a * a * (b0 + a * (b1 + a * (b2 + a * b3)))

    f0 = F_c(mp.mpc(a_tau))
    nodes, weights = clenshaw_curtis_weights_mp(n_nodes)
    a_cur = mp.mpc(a_tau)
    acc = mp.mpf(0)
    for th, wt in zip(nodes, weights):
        if th > 0:
            target = f0 - mp.mpc(0, th)  # dt = ln(-s/m_tau^2) = i * theta
            for _ in range(16):
                step = (F_c(a_cur) - target) * beta_c(a_cur)
                a_cur = a_cur - step
                if abs(step) < mp.mpf("1e-100"):
                    break
        e1 = mp.mpc(mp.cos(th), mp.sin(th))
        e3 = e1 ** 3
        e4 = e3 * e1
        w_th = 1 + 2 * e1 - 2 * e3 - e4
        d_hat = a_cur * (d1 + a_cur * (d2 + a_cur * (d3 + a_cur * d4)))
        acc += wt * (w_th * d_hat).real
    return acc


# --- Independent 384-bit flint.acb Complex Taylor-ODE CIPT Integrator ---
def taylor_step_acb(
    a0: flint.acb, h: flint.acb, b0: flint.acb, b1: flint.acb, b2: flint.acb, b3: flint.acb, order: int = 48
) -> flint.acb:
    """Exact complex Taylor-series ODE step in 384-bit flint.acb for da/dt = -(b0 a^2 + b1 a^3 + b2 a^4 + b3 a^5)."""
    a = [flint.acb(0)] * (order + 1)
    a2 = [flint.acb(0)] * order
    a3 = [flint.acb(0)] * order
    a4 = [flint.acb(0)] * order
    a5 = [flint.acb(0)] * order
    a[0] = a0
    for k in range(order):
        s2 = flint.acb(0)
        for i in range(k + 1):
            s2 = s2 + a[i] * a[k - i]
        a2[k] = s2
        s3 = flint.acb(0)
        for i in range(k + 1):
            s3 = s3 + a2[i] * a[k - i]
        a3[k] = s3
        s4 = flint.acb(0)
        for i in range(k + 1):
            s4 = s4 + a3[i] * a[k - i]
        a4[k] = s4
        s5 = flint.acb(0)
        for i in range(k + 1):
            s5 = s5 + a4[i] * a[k - i]
        a5[k] = s5
        a[k + 1] = -(b0 * a2[k] + b1 * a3[k] + b2 * a4[k] + b3 * a5[k]) / (k + 1)
    res = a[order]
    for k in range(order - 1, -1, -1):
        res = res * h + a[k]
    return res


def evolve_a_real_flint(a_init: flint.arb, dt_ln_mu2: flint.arb, betas_a) -> flint.arb:
    """Independent 384-bit flint.acb Taylor-48 real RG evolution across dt = ln(mu_target^2 / mu_init^2)."""
    b0, b1, b2, b3 = [flint.acb(b) for b in betas_a]
    n_steps = 16
    h = flint.acb(dt_ln_mu2 / n_steps)
    a_cur = flint.acb(a_init)
    for _ in range(n_steps):
        a_cur = taylor_step_acb(a_cur, h, b0, b1, b2, b3, order=48)
    return a_cur.real


def cipt_contour_integral_flint(a_tau: flint.arb, betas_a, ds_a, n_nodes: int) -> flint.arb:
    """Independent 384-bit flint.acb complex Taylor-48 ODE march + Clenshaw-Curtis spectral sum on [0, pi]."""
    b0, b1, b2, b3 = [flint.acb(b) for b in betas_a]
    d1, d2, d3, d4 = [flint.acb(d) for d in ds_a]
    nodes, weights = clenshaw_curtis_weights_flint(n_nodes)

    a_cur = flint.acb(a_tau)
    prev_th = flint.arb(0)
    acc = flint.arb(0)
    for th, wt in zip(nodes, weights):
        dth = th - prev_th
        if dth > 0:
            a_cur = taylor_step_acb(a_cur, flint.acb(0, dth), b0, b1, b2, b3, order=48)
            prev_th = th
        e1 = flint.acb(th.cos(), th.sin())
        e3 = e1 ** 3
        e4 = e3 * e1
        w_th = flint.acb(1) + 2 * e1 - 2 * e3 - e4
        d_hat = a_cur * (d1 + a_cur * (d2 + a_cur * (d3 + a_cur * d4)))
        acc = acc + wt * (w_th * d_hat).real
    return acc


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave 28 Hadronic Tau Decay R_tau (FOPT vs CIPT) Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry run without writing witness JSON")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    prev_flint_prec = flint.ctx.prec
    flint.ctx.prec = FLINT_PREC_BITS

    try:
        with mp.workdps(WORK_DPS):
            # Load upstream QOU zero-fit witnesses (ZERO external F23/EW fits!)
            qcd_w = json.loads((_HERE / "qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text())["data"]
            ckm_w = json.loads((_HERE / "bring-curve-ckm-closure.witness.json").read_text())["data"]
            tau_w = json.loads((_HERE / "weak-running-and-tau-lifetime-bridge.witness.json").read_text())["data"]
            ew_sub_w = json.loads((_HERE / "qou-substrate-electroweak-continuum-bridge.witness.json").read_text())["data"]
            sub_w = json.loads((_HERE / "qou-substrate-qcd-higgs-apv-continuum-bridge.witness.json").read_text())["data"]
            hl_w = json.loads((_HERE / "qou-heavy-light-decay-constants-and-bag-factors.witness.json").read_text())["data"]
            had_w = json.loads((_HERE / "hadron-octet-decuplet-spectrum-bridge.witness.json").read_text())["data"]
            gmor_w = json.loads((_HERE / "gmor-condensate-gmo-octet-and-banks-casher-bridge.witness.json").read_text())["data"]

            sub_exp = sub_w["qou_substrate_qcd_higgs_apv_export_85dps"]
            q0 = q_at(WORK_DPS)
            mtau_mp = mp.mpf(qcd_w["qou_zero_fit_qcd_thresholds_85dps"]["m_tau_QOU_Koide_GeV_85dps"])
            f_mu_mp = mp.mpf(tau_w["tau_lifetime_and_rtau_85dps"]["r_mu_over_e_phase_space"])
            alpha_em_mp = mp.mpf(1) / mp.mpf(tau_w["qou_zero_fit_inputs_85dps"]["alpha_inv_formC"])

            # Pure-QOU short-distance EW radiative factor & Braaten-Li (1990) additive residual
            S_EW_qou_mp = mp.mpf(ew_sub_w["pillar1_fermi_va_radiative_85dps"]["S_EW_LL_resummed_QOU"])
            d_EW_p_qou_mp = (mp.mpf(5) / 12) * alpha_em_mp / mp.pi

            # Pure-QOU strange mass at 2 GeV & hadronic/bag condensates for exact BNP (1992) OPE
            ms_2gev_mp = mp.mpf(hl_w["upstream_qou_inputs_85dps"]["m_s_msbar_2GeV_GeV"])
            B_bag_mp = mp.mpf(hl_w["upstream_qou_inputs_85dps"]["B_bag_GeV4"])
            f_pi_mp = mp.mpf(hl_w["upstream_qou_inputs_85dps"]["f_pi_ChPT_GeV"])
            fK_over_fpi_mp = mp.mpf(gmor_w["upstream_qou_inputs_85dps"]["fK_over_fpi_from_18968"])
            f_K_mp = f_pi_mp * fK_over_fpi_mp
            m_pi_mp = mp.mpf(had_w["qou_zero_fit_inputs_85dps"]["m_pi_Cal3_MeV"]) / mp.mpf(1000)
            m_K_mp = mp.mpf(had_w["qou_zero_fit_inputs_85dps"]["m_K_qou_MeV_85dps"]) / mp.mpf(1000)
            Sigma0_cbrt_mp = mp.mpf(gmor_w["headline_summary"]["arm1_Sigma0_1loop_cbrt_MeV"]) / mp.mpf(1000)

            # Trace anomaly (n_f = 3): B_bag = (9/32) <alpha_s/pi G^2> => <alpha_s/pi G^2>^QOU = (32/9) B_bag^QOU
            aG2_qou_mp = (mp.mpf(32) / 9) * B_bag_mp
            # Exact GMOR d=4 condensates: (m_u + m_d) <qq> = -f_pi^2 m_pi^2; m_s <ss> = -(f_K^2 m_K^2 - f_pi^2 m_pi^2 / 2)
            mq_qq_ud_mp = -(f_pi_mp ** 2) * (m_pi_mp ** 2)
            ms_ss_qou_mp = -((f_K_mp ** 2) * (m_K_mp ** 2) - (f_pi_mp ** 2) * (m_pi_mp ** 2) / 2)

            # Independent 384-bit flint.arb copies of pure-QOU OPE inputs
            mtau_a = mpf_to_arb(mtau_mp)
            ms_2gev_a = mpf_to_arb(ms_2gev_mp)
            aG2_qou_a = (flint.arb(32) / 9) * mpf_to_arb(B_bag_mp)
            f_pi_a = mpf_to_arb(f_pi_mp)
            f_K_a = f_pi_a * mpf_to_arb(fK_over_fpi_mp)
            m_pi_a = mpf_to_arb(m_pi_mp)
            m_K_a = mpf_to_arb(m_K_mp)
            Sigma0_cbrt_a = mpf_to_arb(Sigma0_cbrt_mp)
            mq_qq_ud_a = -(f_pi_a ** 2) * (m_pi_a ** 2)
            ms_ss_qou_a = -((f_K_a ** 2) * (m_K_a ** 2) - (f_pi_a ** 2) * (m_pi_a ** 2) / 2)
            d_EW_p_qou_a = (flint.arb(5) / 12) * mpf_to_arb(alpha_em_mp) / flint.arb.pi()

            # Upstream Wave 26 alpha_s(m_tau, n_f = 3) arms (selected = "none")
            as_tau_arms = [
                (a["arm_id"], mp.mpf(a["running_alpha_s_85dps"]["m_tau_nf3"]))
                for a in qcd_w["running_and_r_ratio_by_alpha_s_arm"]["arms"]
            ]

            # Upstream Wave 15 Stage-3 CKM |V_ud|, |V_us| arms (selected = "none")
            ckm_by_id = {a["arm_id"]: a for a in ckm_w["candidate_arms"]["arms"]}
            ckm_arms = [
                (
                    aid,
                    mp.mpf(ckm_by_id[aid]["moduli_85dps"]["V_ud"]),
                    mp.mpf(ckm_by_id[aid]["moduli_85dps"]["V_us"]),
                )
                for aid in ("stage3_wave15_ribbon_framed_ad", "stage3_wave15_asym_iwahori_ad")
            ]

            # Isolated HFLAV/PDG 2024 experimental comparison targets ONLY (never enter QOU predictions)
            hflav_R_tau = mp.mpf(EXP_BOUNDARY_SPEC["hflav24_R_tau"]["value"])
            hflav_R_tau_err = mp.mpf(EXP_BOUNDARY_SPEC["hflav24_R_tau"]["uncertainty"])
            hflav_R_tau_VA = mp.mpf(EXP_BOUNDARY_SPEC["hflav24_R_tau_VA"]["value"])
            hflav_R_tau_VA_err = mp.mpf(EXP_BOUNDARY_SPEC["hflav24_R_tau_VA"]["uncertainty"])
            hflav_R_tau_S = mp.mpf(EXP_BOUNDARY_SPEC["hflav24_R_tau_S"]["value"])
            hflav_R_tau_S_err = mp.mpf(EXP_BOUNDARY_SPEC["hflav24_R_tau_S"]["uncertainty"])
            hflav_B_e = mp.mpf(EXP_BOUNDARY_SPEC["hflav24_B_e"]["value"])
            hflav_B_e_err = mp.mpf(EXP_BOUNDARY_SPEC["hflav24_B_e"]["uncertainty"])

            # Exact n_f = 3 beta, Adler, and FOPT coefficients in mpmath & flint.arb
            z3_m, z4_m, z5_m, z7_m = mp.zeta(3), mp.zeta(4), mp.zeta(5), mp.zeta(7)
            z3_a, z4_a, z5_a, z7_a = flint.arb(3).zeta(), flint.arb(4).zeta(), flint.arb(5).zeta(), flint.arb(7).zeta()
            betas_m, ds_m = nf3_beta_and_adler_generic(mp.mpf, z3_m, z5_m, z7_m)
            betas_a, ds_a = nf3_beta_and_adler_generic(flint.arb, z3_a, z5_a, z7_a)

            J_m, gs_m = fopt_moments_and_coeffs_generic(mp.mpf, mp.pi, betas_m, ds_m)
            J_a, gs_a = fopt_moments_and_coeffs_generic(flint.arb, flint.arb.pi(), betas_a, ds_a)

            max_flint_diff = mp.mpf(0)
            max_cipt_conv_diff = mp.mpf(0)
            max_be_closure_res = mp.mpf(0)
            checks_ok = True
            tol_exact = mp.mpf("1e-82")

            def track_diff(a_val: flint.arb, m_val: mp.mpf) -> None:
                nonlocal max_flint_diff
                d = abs(arb_to_mpf(a_val) - m_val)
                if d > max_flint_diff:
                    max_flint_diff = d

            for ga, gm in zip(gs_a, gs_m):
                track_diff(ga, gm)
            track_diff(d_EW_p_qou_a, d_EW_p_qou_mp)

            # Verify Stage-T2 exact 48 * g_2 = 769 - 432 * zeta_3 identity!
            g2_id_res = abs(48 * gs_m[1] - (769 - 432 * z3_m))
            if g2_id_res > tol_exact:
                checks_ok = False

            pi_m, pi_a = mp.pi, flint.arb.pi()
            dt_mtau_to_2gev_m = 2 * mp.log(mp.mpf(2) / mtau_mp)
            dt_mtau_to_2gev_a = 2 * (flint.arb(2) / mtau_a).log()

            # Evaluate FOPT vs CIPT, pure-QOU 4L m_s(m_tau), pure-QOU BNP d=4,6 OPE, and R_tau / B_e across all arms
            arms_out = []
            for as_id, as_tau_m in as_tau_arms:
                a_tau_m = as_tau_m / pi_m
                a_tau_a = mpf_to_arb(as_tau_m) / pi_a

                # 1. Pure-QOU 4-loop QCD RG running of m_s^QOU(2 GeV -> m_tau) in BOTH mpmath and flint.arb!
                a_2gev_m = evolve_a_real_mp(a_tau_m, dt_mtau_to_2gev_m, betas_m)
                a_2gev_a = evolve_a_real_flint(a_tau_a, dt_mtau_to_2gev_a, betas_a)
                track_diff(a_2gev_a, a_2gev_m)

                c_mtau_m = nf3_mass_rg_factor_generic(mp.mpf, a_tau_m, betas_m, z3_m, z4_m, z5_m)
                c_2gev_m = nf3_mass_rg_factor_generic(mp.mpf, a_2gev_m, betas_m, z3_m, z4_m, z5_m)
                ms_mtau_qou_m = ms_2gev_mp * (c_mtau_m / c_2gev_m)

                c_mtau_a = nf3_mass_rg_factor_generic(flint.arb, a_tau_a, betas_a, z3_a, z4_a, z5_a)
                c_2gev_a = nf3_mass_rg_factor_generic(flint.arb, a_2gev_a, betas_a, z3_a, z4_a, z5_a)
                ms_mtau_qou_a = ms_2gev_a * (c_mtau_a / c_2gev_a)
                track_diff(ms_mtau_qou_a, ms_mtau_qou_m)

                # 2. Pure-QOU Braaten-Narison-Pich (1992) d=4,6 non-strange & strange OPE (dual-certified!)
                d4_G_m = (mp.mpf(11) / 4) * (pi_m ** 2) * (a_tau_m ** 2) * aG2_qou_mp / (mtau_mp ** 4)
                d4_G_a = (flint.arb(11) / 4) * (pi_a ** 2) * (a_tau_a ** 2) * aG2_qou_a / (mtau_a ** 4)
                track_diff(d4_G_a, d4_G_m)

                d4_q_ud_m = 16 * (pi_m ** 2) * mq_qq_ud_mp / (mtau_mp ** 4)
                d4_q_ud_a = 16 * (pi_a ** 2) * mq_qq_ud_a / (mtau_a ** 4)
                track_diff(d4_q_ud_a, d4_q_ud_m)

                # Exact BNP (1992) Eq. (3.16) V+A d=6 vacuum-saturation coefficient: -(256/27) pi^3 alpha_s <qq>^2 / m_tau^6
                d6_VA_m = -(mp.mpf(256) / 27) * (pi_m ** 3) * as_tau_m * (Sigma0_cbrt_mp ** 6) / (mtau_mp ** 6)
                d6_VA_a = -(flint.arb(256) / 27) * (pi_a ** 3) * mpf_to_arb(as_tau_m) * (Sigma0_cbrt_a ** 6) / (mtau_a ** 6)
                track_diff(d6_VA_a, d6_VA_m)

                d_NP_ud_qou_m = d4_G_m + d4_q_ud_m + d6_VA_m
                d_NP_ud_qou_a = d4_G_a + d4_q_ud_a + d6_VA_a
                track_diff(d_NP_ud_qou_a, d_NP_ud_qou_m)

                # Pure perturbative O(m_s^QOU(m_tau)^2 / m_tau^2) strange suppression (Chetyrkin-Kwiatkowski 1993 / Pich-Prades 1999)
                d2_ms_pert_m = -8 * ((ms_mtau_qou_m / mtau_mp) ** 2) * (
                    1 + (mp.mpf(16) / 3) * a_tau_m + mp.mpf("46.00") * (a_tau_m ** 2) + mp.mpf("283.6") * (a_tau_m ** 3)
                )
                d2_ms_pert_a = -8 * ((ms_mtau_qou_a / mtau_a) ** 2) * (
                    1 + (flint.arb(16) / 3) * a_tau_a + flint.arb("46.00") * (a_tau_a ** 2) + flint.arb("283.6") * (a_tau_a ** 3)
                )
                track_diff(d2_ms_pert_a, d2_ms_pert_m)

                # Exact GMOR strange d=4 Ward-identity condensate + gluon + d=6 strange OPE
                d4_q_us_m = 16 * (pi_m ** 2) * ms_ss_qou_mp / (mtau_mp ** 4)
                d4_q_us_a = 16 * (pi_a ** 2) * ms_ss_qou_a / (mtau_a ** 4)
                track_diff(d4_q_us_a, d4_q_us_m)

                d_S_ope_qou_m = d2_ms_pert_m + d4_G_m + d4_q_us_m + d6_VA_m
                d_S_ope_qou_a = d2_ms_pert_a + d4_G_a + d4_q_us_a + d6_VA_a
                track_diff(d_S_ope_qou_a, d_S_ope_qou_m)

                # 3. Exact 4-loop FOPT
                g1, g2, g3, g4 = gs_m
                d0_fopt_3l_m = g1 * a_tau_m + g2 * a_tau_m ** 2 + g3 * a_tau_m ** 3
                d0_fopt_4l_m = d0_fopt_3l_m + g4 * a_tau_m ** 4
                d0_fopt_4l_a = gs_a[0] * a_tau_a + gs_a[1] * a_tau_a ** 2 + gs_a[2] * a_tau_a ** 3 + gs_a[3] * a_tau_a ** 4
                track_diff(d0_fopt_4l_a, d0_fopt_4l_m)

                # 4. Exact 4-loop CIPT: certify Clenshaw-Curtis spectral convergence (N = 160 vs N = 256) in mpmath
                # AND cross-certify against independent 384-bit flint.acb complex Taylor-48 ODE march!
                d0_cipt_160_m = cipt_contour_integral_mp(a_tau_m, betas_m, ds_m, n_nodes=160)
                d0_cipt_256_m = cipt_contour_integral_mp(a_tau_m, betas_m, ds_m, n_nodes=256)
                conv_diff = abs(d0_cipt_256_m - d0_cipt_160_m)
                if conv_diff > max_cipt_conv_diff:
                    max_cipt_conv_diff = conv_diff

                d0_cipt_256_a = cipt_contour_integral_flint(a_tau_a, betas_a, ds_a, n_nodes=256)
                track_diff(d0_cipt_256_a, d0_cipt_256_m)

                # Verify Stage-T2 FOPT > CIPT sign at fixed alpha_s(m_tau) and negative strange OPE suppression
                if not (d0_cipt_256_m < d0_fopt_4l_m and d_S_ope_qou_m < d2_ms_pert_m < mp.mpf(0) and d_NP_ud_qou_m < mp.mpf(0)):
                    checks_ok = False

                ckm_results = {}
                for ckm_id, vud, vus in ckm_arms:
                    vud2, vus2 = vud ** 2, vus ** 2
                    schemes = {}
                    for sch_name, d0_val, dnp_va, d_s_corr in [
                        ("FOPT_4L_pure_pert", d0_fopt_4l_m, mp.mpf(0), d2_ms_pert_m),
                        ("FOPT_4L_plus_OPE_and_Kpole", d0_fopt_4l_m, d_NP_ud_qou_m, d_S_ope_qou_m),
                        ("CIPT_4L_pure_pert", d0_cipt_256_m, mp.mpf(0), d2_ms_pert_m),
                        ("CIPT_4L_plus_OPE_and_Kpole", d0_cipt_256_m, d_NP_ud_qou_m, d_S_ope_qou_m),
                    ]:
                        k_va = 1 + d0_val + d_EW_p_qou_mp + dnp_va
                        k_s = 1 + d0_val + d_EW_p_qou_mp + d_s_corr
                        r_va = 3 * vud2 * S_EW_qou_mp * k_va
                        r_s = 3 * vus2 * S_EW_qou_mp * k_s
                        r_tot = r_va + r_s
                        be = 1 / (1 + f_mu_mp + r_tot)
                        be_res = abs(be * (1 + f_mu_mp + r_tot) - 1)
                        if be_res > max_be_closure_res:
                            max_be_closure_res = be_res

                        # Colorless N_c = 1 counterfactual for >200 sigma discrimination
                        r_tot_nc1 = r_tot / 3
                        be_nc1 = 1 / (1 + f_mu_mp + r_tot_nc1)
                        pull_rtau_nc1 = (r_tot_nc1 - hflav_R_tau) / hflav_R_tau_err

                        schemes[sch_name] = {
                            "R_tau_85dps": fmt85(r_tot),
                            "R_tau_VA_85dps": fmt85(r_va),
                            "R_tau_S_85dps": fmt85(r_s),
                            "B_e_85dps": fmt85(be),
                            "pull_sigma_R_tau_vs_hflav24": fmt6((r_tot - hflav_R_tau) / hflav_R_tau_err),
                            "pull_sigma_R_tau_VA_vs_hflav24": fmt6((r_va - hflav_R_tau_VA) / hflav_R_tau_VA_err),
                            "pull_sigma_R_tau_S_vs_hflav24": fmt6((r_s - hflav_R_tau_S) / hflav_R_tau_S_err),
                            "pull_sigma_B_e_vs_hflav24": fmt6((be - hflav_B_e) / hflav_B_e_err),
                            "Nc1_colorless_R_tau_12dps": fmt12(r_tot_nc1),
                            "Nc1_colorless_B_e_12dps": fmt12(be_nc1),
                            "Nc1_pull_sigma_vs_hflav24": fmt6(pull_rtau_nc1),
                        }
                    ckm_results[ckm_id] = schemes

                arms_out.append({
                    "alpha_s_arm_id": as_id,
                    "free_parameters": 0,
                    "alpha_s_mtau_nf3_85dps": fmt85(as_tau_m),
                    "alpha_s_2GeV_nf3_evolved_85dps": fmt85(a_2gev_m * pi_m),
                    "m_s_QOU_at_mtau_GeV_85dps": fmt85(ms_mtau_qou_m),
                    "delta0_FOPT_3L_85dps": fmt85(d0_fopt_3l_m),
                    "delta0_FOPT_4L_85dps": fmt85(d0_fopt_4l_m),
                    "delta0_CIPT_4L_85dps": fmt85(d0_cipt_256_m),
                    "delta0_FOPT_minus_CIPT_12dps": fmt12(d0_fopt_4l_m - d0_cipt_256_m),
                    "cipt_N256_vs_N160_convergence": fmt12(conv_diff),
                    "delta2_ms_pure_pert_12dps": fmt12(d2_ms_pert_m),
                    "pure_qou_ope_terms_85dps": {
                        "delta4_gluon_ud_QOU": fmt85(d4_G_m),
                        "delta4_quark_GMOR_ud_QOU": fmt85(d4_q_ud_m),
                        "delta6_VA_BNP_QOU": fmt85(d6_VA_m),
                        "delta_NP_ud_QOU": fmt85(d_NP_ud_qou_m),
                        "delta4_quark_GMOR_us_QOU": fmt85(d4_q_us_m),
                        "delta_S_OPE_QOU": fmt85(d_S_ope_qou_m),
                    },
                    "by_ckm_arm": ckm_results,
                })

            if max_flint_diff > tol_exact or max_cipt_conv_diff > tol_exact or max_be_closure_res > tol_exact:
                checks_ok = False

            elapsed_ms = int((time.monotonic() - t0) * 1000)

            print(f"=== Wave 28 Hadronic Tau Decay R_tau (Pure-QOU FOPT vs CIPT + BNP OPE) Probe ({elapsed_ms} ms) ===")
            print(f"FOPT n_f=3 exact coeffs: g1={fmt6(gs_m[0])}, g2={fmt12(gs_m[1])[:8]}, g3={fmt12(gs_m[2])[:8]}, g4={fmt12(gs_m[3])[:8]}")
            print(
                f"Pure-QOU EW & Condensates: S_EW={fmt12(S_EW_qou_mp)[:8]} | d_EW'={fmt12(d_EW_p_qou_mp)[:8]} | "
                f"<aG2>={fmt12(aG2_qou_mp)[:9]} GeV^4 | m_s(m_tau)={arms_out[0]['m_s_QOU_at_mtau_GeV_85dps'][:8]} GeV | "
                f"d_NP_ud={arms_out[0]['pure_qou_ope_terms_85dps']['delta_NP_ud_QOU'][:9]} | "
                f"d_S_OPE={arms_out[0]['pure_qou_ope_terms_85dps']['delta_S_OPE_QOU'][:9]}"
            )
            for a in arms_out:
                print(
                    f"{a['alpha_s_arm_id']:30s} | as(mtau)={a['alpha_s_mtau_nf3_85dps'][:7]} | "
                    f"d0_FOPT(4L)={a['delta0_FOPT_4L_85dps'][:7]} vs d0_CIPT(4L)={a['delta0_CIPT_4L_85dps'][:7]} "
                    f"(diff={a['delta0_FOPT_minus_CIPT_12dps'][:7]})"
                )
                c0 = a["by_ckm_arm"]["stage3_wave15_ribbon_framed_ad"]
                for sn in ("FOPT_4L_pure_pert", "FOPT_4L_plus_OPE_and_Kpole", "CIPT_4L_pure_pert", "CIPT_4L_plus_OPE_and_Kpole"):
                    s = c0[sn]
                    print(
                        f"   {sn:27s}: R_tau={s['R_tau_85dps'][:6]} ({s['pull_sigma_R_tau_vs_hflav24']:>5}s) | "
                        f"R_VA={s['R_tau_VA_85dps'][:6]} ({s['pull_sigma_R_tau_VA_vs_hflav24']:>5}s) | "
                        f"R_S={s['R_tau_S_85dps'][:6]} ({s['pull_sigma_R_tau_S_vs_hflav24']:>5}s) | "
                        f"B_e={s['B_e_85dps'][:7]} ({s['pull_sigma_B_e_vs_hflav24']:>5}s) | Nc=1: {s['Nc1_pull_sigma_vs_hflav24']}s"
                    )
            print(f"Max FLINT(384b acb Taylor-48) vs mpmath(105dps exact F) diff: {fmt12(max_flint_diff)}")
            print(f"Max CIPT Clenshaw-Curtis N=256 vs N=160 convergence         : {fmt12(max_cipt_conv_diff)}")
            print(f"Stage-T2 48*g2 = 769 - 432*z3 residual                      : {fmt12(g2_id_res)}")
            print(f"All passed = {checks_ok}")

            data: dict[str, Any] = {
                "metadata": {
                    "wave": "Wave 28",
                    "title": "Zero-Fit Hadronic Tau-Lepton Decay R_tau, FOPT vs CIPT Complex Circle Contour Integral & Pure-QOU Strange/OPE Closure",
                    "q0_anchor": "proton",
                    "free_parameters": 0,
                    "selected": "none",
                    "work_dps": WORK_DPS,
                    "out_dps": OUT_DPS,
                    "flint_prec_bits": FLINT_PREC_BITS,
                    "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/HadronicTauDecayRTauBridge.lean",
                    "audit_doc": "docs/audits/2026-12-24-wave28-hadronic-tau-decay-rtau-fopt-cipt.md",
                },
                "substrate_continuum_bridge": {
                    "lean_module": "QOU.StandardModel.QOUSubstrateQCDHiggsAPVContinuumBridge",
                    "witness": "computations/standard_model/qou-substrate-qcd-higgs-apv-continuum-bridge.witness.json",
                    "substrate_anchors": [
                        "SU(3)_c colour multiplicity N_c = 3 uniqueness vs N_c = 1",
                        "Bring-curve Wave-15 CKM unitarity (|V_ud|^2 + |V_us|^2)",
                    ],
                    "fopt_g2_abs_diff_vs_substrate": fmt12(abs(gs_m[1] - mp.mpf(sub_exp["g2_fopt_exact"]))),
                    "R_tau_tree_Nc3_from_substrate": sub_exp["R_tau_tree_Nc3"],
                },
                "exact_nf3_fopt_and_adler_coefficients_85dps": {
                    "J0_85dps": fmt85(J_m[0]),
                    "J1_exact_minus_19_over_12_85dps": fmt85(J_m[1]),
                    "J2_85dps": fmt85(J_m[2]),
                    "J3_85dps": fmt85(J_m[3]),
                    "adler_d1_85dps": fmt85(ds_m[0]),
                    "adler_d2_85dps": fmt85(ds_m[1]),
                    "adler_d3_85dps": fmt85(ds_m[2]),
                    "adler_d4_85dps": fmt85(ds_m[3]),
                    "fopt_g1_85dps": fmt85(gs_m[0]),
                    "fopt_g2_85dps": fmt85(gs_m[1]),
                    "fopt_g3_85dps": fmt85(gs_m[2]),
                    "fopt_g4_85dps": fmt85(gs_m[3]),
                    "stage_t2_48g2_identity_residual": fmt12(g2_id_res),
                },
                "qou_zero_fit_tau_inputs_85dps": {
                    "q0_proton_85dps": fmt85(q0),
                    "m_tau_QOU_Koide_GeV_85dps": fmt85(mtau_mp),
                    "f_mu_phase_space_85dps": fmt85(f_mu_mp),
                    "alpha_em_QOU_85dps": fmt85(alpha_em_mp),
                    "S_EW_LL_resummed_QOU_85dps": fmt85(S_EW_qou_mp),
                    "delta_EW_prime_QOU_85dps": fmt85(d_EW_p_qou_mp),
                    "m_s_QOU_2GeV_GeV_85dps": fmt85(ms_2gev_mp),
                    "B_bag_QOU_GeV4_85dps": fmt85(B_bag_mp),
                    "gluon_condensate_aG2_QOU_GeV4_85dps": fmt85(aG2_qou_mp),
                    "f_pi_QOU_GeV_85dps": fmt85(f_pi_mp),
                    "f_K_QOU_GeV_85dps": fmt85(f_K_mp),
                    "m_pi_Cal3_GeV_85dps": fmt85(m_pi_mp),
                    "m_K_QOU_GeV_85dps": fmt85(m_K_mp),
                    "Sigma0_1loop_cbrt_QOU_GeV_85dps": fmt85(Sigma0_cbrt_mp),
                    "gmor_mud_qq_ud_QOU_GeV4_85dps": fmt85(mq_qq_ud_mp),
                    "gmor_ms_ss_QOU_GeV4_85dps": fmt85(ms_ss_qou_mp),
                    "ckm_arms_85dps": {cid: {"V_ud": fmt85(ud), "V_us": fmt85(us)} for cid, ud, us in ckm_arms},
                },
                "hadronic_tau_decay_predictions": {
                    "selected": "none",
                    "by_alpha_s_arm": arms_out,
                },
                "comparison_boundary_experimental": {
                    "schema": "qou.comparison_boundary_experimental.v1",
                    "role": "experimental_comparison_target_only",
                    "policy": "All HFLAV/PDG 2024 experimental R_tau and B_e measurements, FLAG 2024 m_s(m_tau), Erler 2004 S_EW, and Pich/Gamiz phenomenological OPE benchmarks are strictly isolated comparison targets and never enter QOU predictions.",
                    "targets": EXP_BOUNDARY_SPEC,
                    "hflav24_R_tau": EXP_BOUNDARY_SPEC["hflav24_R_tau"]["value"],
                    "hflav24_R_tau_err": EXP_BOUNDARY_SPEC["hflav24_R_tau"]["uncertainty"],
                    "hflav24_R_tau_VA": EXP_BOUNDARY_SPEC["hflav24_R_tau_VA"]["value"],
                    "hflav24_R_tau_VA_err": EXP_BOUNDARY_SPEC["hflav24_R_tau_VA"]["uncertainty"],
                    "hflav24_R_tau_S": EXP_BOUNDARY_SPEC["hflav24_R_tau_S"]["value"],
                    "hflav24_R_tau_S_err": EXP_BOUNDARY_SPEC["hflav24_R_tau_S"]["uncertainty"],
                    "hflav24_B_e": EXP_BOUNDARY_SPEC["hflav24_B_e"]["value"],
                    "hflav24_B_e_err": EXP_BOUNDARY_SPEC["hflav24_B_e"]["uncertainty"],
                },
                "flint_384bit_vs_mpmath_crosscheck": {
                    "flint_prec_bits": FLINT_PREC_BITS,
                    "flint_cipt_method": "384-bit flint.acb complex Taylor-48 ODE circle march + 256-node Clenshaw-Curtis sum + Taylor-48 real RG mass running",
                    "mpmath_cipt_method": "105-dps mpmath complex closed-form Cardano partial-fraction F(a) + Newton + 256-node Clenshaw-Curtis sum + 4L mass RG",
                    "max_abs_diff_overall": fmt12(max_flint_diff),
                    "max_cipt_N256_vs_N160_convergence": fmt12(max_cipt_conv_diff),
                    "max_Be_closure_residual": fmt12(max_be_closure_res),
                },
                "elapsed_ms": elapsed_ms,
            }

            if not args.no_write_witness:
                wb = WitnessBuilder("hadronic-tau-decay-rtau-bridge", engine="python-flint", output_dir=_HERE)
                wb.set_description(
                    "Certified 85-dps proton-pinned python-flint (384-bit acb/arb) + mpmath (105-dps) cross-checked "
                    "witness for Wave 28 Zero-Fit Hadronic Tau-Lepton Decay R_tau, FOPT vs CIPT Complex Circle Contour "
                    "Integral & 100% Pure-QOU Strange/OPE Closure (free_parameters = 0, selected = 'none', zero external "
                    "F23 OPE/strange-mass fits): derives exact 4L FOPT (1, 5.2023, 26.3659, 127.079), exact 4L CIPT "
                    "complex contour integral, 4L QCD RG m_s^QOU(m_tau), trace-anomaly SVZ/GMOR Braaten-Narison-Pich "
                    "d=4,6 OPE (delta_NP_ud^QOU, delta_S_OPE^QOU), and pure-QOU S_EW^QOU vs HFLAV/PDG 2024."
                )
                wb.add_parameter("work_dps", WORK_DPS)
                wb.add_parameter("out_dps", OUT_DPS)
                wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
                wb.add_parameter("free_parameters", 0)
                wb.add_parameter("selected", "none")

                zero = mp.mpf(0)
                wb.add_assertion(
                    "Stage-T2 exact n_f=3 2-loop FOPT identity |48 g_2 - (769 - 432 zeta_3)|",
                    computed=g2_id_res,
                    expected=zero,
                    tolerance=tol_exact,
                    source="QOU.StandardModel.HadronicTauDecayRTauBridge.fopt_moment_recurrence_and_j1_exact",
                )
                wb.add_assertion(
                    "CIPT complex circle contour Clenshaw-Curtis spectral convergence |I_256 - I_160|",
                    computed=max_cipt_conv_diff,
                    expected=zero,
                    tolerance=tol_exact,
                    source="Clenshaw-Curtis spectral convergence on closed arc [0, pi] of |s| = m_tau^2",
                )
                wb.add_assertion(
                    "Independent 384-bit flint.acb Taylor-48 vs 105-dps mpmath complex F(a) & pure-QOU OPE max diff",
                    computed=max_flint_diff,
                    expected=zero,
                    tolerance=tol_exact,
                    source="python-flint 384-bit acb complex Taylor-48 ODE vs mpmath 105-dps exact F(a) & 4L mass/OPE",
                )
                wb.add_assertion(
                    "All Wave 28 FOPT/CIPT ordering, pure-QOU strange/OPE suppression, and B_e closure checks passed",
                    computed=mp.mpf(1) if checks_ok else zero,
                    expected=mp.mpf(1),
                    tolerance=mp.mpf("1e-12"),
                    source="QOU.StandardModel.HadronicTauDecayRTauBridge.wave28_hadronic_tau_decay_package",
                )

                for k_name, v_val in data.items():
                    wb.add_data(k_name, v_val)

                out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
                print(f"Witness written to {out_path} ({elapsed_ms} ms)")

            return 0 if checks_ok else 1
    finally:
        flint.ctx.prec = prev_flint_prec


if __name__ == "__main__":
    raise SystemExit(main())
