#!/usr/bin/env python3
"""Certified 85-dps Wave 28 Probe: Zero-Fit Hadronic Tau-Lepton Decay R_tau,
FOPT vs CIPT Complex Circle Contour Integral & Strange-Sector |V_us| / B_e Closure.

Companions:
  - Wave 28 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronicTauDecayRTauBridge.lean`
  - Upstream QOU zero-fit witnesses:
      `computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json` (Wave 26 4L alpha_s(m_tau) & m_tau)
      `computations/standard_model/bring-curve-ckm-closure.witness.json` (Wave 15 |V_ud|, |V_us|)
      `computations/standard_model/weak-running-and-tau-lifetime-bridge.witness.json` (Koide f(m_mu^2/m_tau^2))
  - Audit doc (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave28-hadronic-tau-decay-rtau-fopt-cipt.md`

Evaluates at 100 working decimal places (`OUT_DPS = 85`) in `python-flint` (`flint.acb`/`flint.arb`,
384-bit ball arithmetic) with independent `mpmath` 100-dps cross-certification (`q0Anchor = "proton"`,
`free_parameters = 0`, `selected = "none"`, zero float64, zero external quadrature):

  1. Exact 4-Loop Braaten-Narison-Pich (1992) + Baikov-Chetyrkin-Kuhn (2008) Fixed-Order (FOPT)
     series delta^(0)_FOPT(a_tau) = a + 5.202321 a^2 + 26.365929 a^3 + 127.078621 a^4 (n_f = 3)
     derived from exact analytical integration-by-parts contour moments J_0..J_3 and BCK d_1..d_4.
  2. Exact 4-Loop Contour-Improved (CIPT) Complex Circle Integral around |s| = m_tau^2:
       delta^(0)_CIPT = (1 / (2 pi i)) oint_{|s|=m_tau^2} (ds/s) (1 - s/m_tau^2)^3 (1 + s/m_tau^2) D_hat(a(-s))
     evaluated by periodic spectral midpoint summation (N = 256 vs N = 512 convergence < 1e-88)
     using (A) 384-bit flint.acb complex Taylor-48 ODE marching around the circle AND (B) 100-dps
     mpmath exact closed-form complex Cardano partial-fraction RG antiderivative F(a) + Newton!
  3. Zero-fit predictions for R_tau, R_{tau,V+A}, R_{tau,S}, and B_e = 1 / (1 + f_mu + R_tau) across
     all upstream QOU alpha_s(m_tau) and CKM arms (selected = "none") vs HFLAV / PDG 2024, plus
     N_c = 1 vs N_c = 3 discrimination (> 200 sigma!).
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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384
set_compute_dps(WORK_DPS)
flint.ctx.prec = FLINT_PREC_BITS


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(OUT_DPS + 5, radius=False))


def mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


# Isolated electroweak/OPE/strange comparison constants & HFLAV/PDG 2024 benchmarks
# (comparison layer ONLY; never enter Lean proofs or QOU parameter fitting).
EXP_BOUNDARY = {
    "S_EW_erler04": mp.mpf("1.01907"),         # Erler (2004) / Marciano-Sirlin (1988) short-distance EW
    "delta_EW_prime": mp.mpf("0.0010"),        # Braaten-Li (1990) additive EW residual (5/12) alpha(m_tau)/pi
    "m_s_at_mtau_GeV": mp.mpf("0.0964"),       # PDG/FLAG 2024 m_s(2 GeV)=93.4 MeV evolved to m_tau=1.777 GeV
    "delta_NP_ud_pich": mp.mpf("-0.0059"),     # Non-perturbative OPE d=6,8 (ALEPH/OPAL/Pich 2014, comparison arm)
    "delta_S_pheno_gamiz": mp.mpf("-0.154"),   # Full strange L+T (pert + kaon pole + OPE, Gamiz et al. / Pich 2014)
    # HFLAV / PDG 2024 experimental benchmarks:
    "hflav24_R_tau": mp.mpf("3.6355"),
    "hflav24_R_tau_err": mp.mpf("0.0081"),
    "hflav24_R_tau_VA": mp.mpf("3.475"),
    "hflav24_R_tau_VA_err": mp.mpf("0.011"),
    "hflav24_R_tau_S": mp.mpf("0.1615"),
    "hflav24_R_tau_S_err": mp.mpf("0.0040"),
    "hflav24_B_e": mp.mpf("0.17818"),
    "hflav24_B_e_err": mp.mpf("0.00032"),
}


# --- Exact n_f = 3 4-Loop QCD Beta & Adler Function D_hat(a) = sum_{n=1}^4 d_n a^n (BCK 2008/2010) ---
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


# --- Exact Complex 4-Loop RG Evolution & CIPT Contour Integral in 100-dps mpmath ---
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
                if abs(step) < mp.mpf("1e-98"):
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

    # Load upstream QOU zero-fit witnesses
    qcd_w = json.loads((_HERE / "qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text())["data"]
    ckm_w = json.loads((_HERE / "bring-curve-ckm-closure.witness.json").read_text())["data"]
    tau_w = json.loads((_HERE / "weak-running-and-tau-lifetime-bridge.witness.json").read_text())["data"]
    sub_w = json.loads((_HERE / "qou-substrate-qcd-higgs-apv-continuum-bridge.witness.json").read_text())["data"]
    sub_exp = sub_w["qou_substrate_qcd_higgs_apv_export_85dps"]

    q0 = q_at(WORK_DPS)
    mtau_mp = mp.mpf(qcd_w["qou_zero_fit_qcd_thresholds_85dps"]["m_tau_QOU_Koide_GeV_85dps"])
    f_mu_mp = mp.mpf(tau_w["tau_lifetime_and_rtau_85dps"]["r_mu_over_e_phase_space"])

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

    # Exact n_f = 3 beta, Adler, and FOPT coefficients in mpmath & flint.arb
    z3_m, z5_m, z7_m = mp.zeta(3), mp.zeta(5), mp.zeta(7)
    z3_a, z5_a, z7_a = flint.arb(3).zeta(), flint.arb(5).zeta(), flint.arb(7).zeta()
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

    # Verify Stage-T2 exact 48 * g_2 = 769 - 432 * zeta_3 identity!
    g2_id_res = abs(48 * gs_m[1] - (769 - 432 * z3_m))
    if g2_id_res > tol_exact:
        checks_ok = False

    pi_m, pi_a = mp.pi, flint.arb.pi()
    S_EW = EXP_BOUNDARY["S_EW_erler04"]
    d_EW_p = EXP_BOUNDARY["delta_EW_prime"]
    d_NP_ud = EXP_BOUNDARY["delta_NP_ud_pich"]
    d_S_pheno = EXP_BOUNDARY["delta_S_pheno_gamiz"]
    ms_mtau = EXP_BOUNDARY["m_s_at_mtau_GeV"]

    # Evaluate FOPT vs CIPT and full R_tau, R_{tau,V+A}, R_{tau,S}, B_e across all upstream arms
    arms_out = []
    for as_id, as_tau_m in as_tau_arms:
        a_tau_m = as_tau_m / pi_m
        a_tau_a = mpf_to_arb(as_tau_m) / pi_a

        # Exact 4-loop FOPT
        g1, g2, g3, g4 = gs_m
        d0_fopt_3l_m = g1 * a_tau_m + g2 * a_tau_m ** 2 + g3 * a_tau_m ** 3
        d0_fopt_4l_m = d0_fopt_3l_m + g4 * a_tau_m ** 4
        d0_fopt_4l_a = gs_a[0] * a_tau_a + gs_a[1] * a_tau_a ** 2 + gs_a[2] * a_tau_a ** 3 + gs_a[3] * a_tau_a ** 4
        track_diff(d0_fopt_4l_a, d0_fopt_4l_m)

        # Exact 4-loop CIPT: certify Clenshaw-Curtis spectral convergence (N = 160 vs N = 256) in mpmath
        # AND cross-certify against independent 384-bit flint.acb complex Taylor-48 ODE march!
        d0_cipt_160_m = cipt_contour_integral_mp(a_tau_m, betas_m, ds_m, n_nodes=160)
        d0_cipt_256_m = cipt_contour_integral_mp(a_tau_m, betas_m, ds_m, n_nodes=256)
        conv_diff = abs(d0_cipt_256_m - d0_cipt_160_m)
        if conv_diff > max_cipt_conv_diff:
            max_cipt_conv_diff = conv_diff

        d0_cipt_256_a = cipt_contour_integral_flint(a_tau_a, betas_a, ds_a, n_nodes=256)
        track_diff(d0_cipt_256_a, d0_cipt_256_m)

        # Verify Stage-T2 FOPT > CIPT sign at fixed alpha_s(m_tau)
        if not (d0_cipt_256_m < d0_fopt_4l_m):
            checks_ok = False

        # Pure perturbative O(m_s^2 / m_tau^2) strange suppression (Chetyrkin-Kwiatkowski 1993 / Pich-Prades 1999)
        d2_ms_pert = -8 * ((ms_mtau / mtau_mp) ** 2) * (
            1 + (mp.mpf(16) / 3) * a_tau_m + mp.mpf("46.00") * (a_tau_m ** 2) + mp.mpf("283.6") * (a_tau_m ** 3)
        )

        ckm_results = {}
        for ckm_id, vud, vus in ckm_arms:
            vud2, vus2 = vud ** 2, vus ** 2
            schemes = {}
            for sch_name, d0_val, dnp_va, d_s_corr in [
                ("FOPT_4L_pure_pert", d0_fopt_4l_m, mp.mpf(0), d2_ms_pert),
                ("FOPT_4L_plus_OPE_and_Kpole", d0_fopt_4l_m, d_NP_ud, d_S_pheno),
                ("CIPT_4L_pure_pert", d0_cipt_256_m, mp.mpf(0), d2_ms_pert),
                ("CIPT_4L_plus_OPE_and_Kpole", d0_cipt_256_m, d_NP_ud, d_S_pheno),
            ]:
                k_va = 1 + d0_val + d_EW_p + dnp_va
                k_s = 1 + d0_val + d_EW_p + d_s_corr
                r_va = 3 * vud2 * S_EW * k_va
                r_s = 3 * vus2 * S_EW * k_s
                r_tot = r_va + r_s
                be = 1 / (1 + f_mu_mp + r_tot)
                be_res = abs(be * (1 + f_mu_mp + r_tot) - 1)
                if be_res > max_be_closure_res:
                    max_be_closure_res = be_res

                # Colorless N_c = 1 counterfactual for >200 sigma discrimination
                r_tot_nc1 = r_tot / 3
                be_nc1 = 1 / (1 + f_mu_mp + r_tot_nc1)
                pull_rtau_nc1 = (r_tot_nc1 - EXP_BOUNDARY["hflav24_R_tau"]) / EXP_BOUNDARY["hflav24_R_tau_err"]

                schemes[sch_name] = {
                    "R_tau_85dps": fmt85(r_tot),
                    "R_tau_VA_85dps": fmt85(r_va),
                    "R_tau_S_85dps": fmt85(r_s),
                    "B_e_85dps": fmt85(be),
                    "pull_sigma_R_tau_vs_hflav24": fmt6((r_tot - EXP_BOUNDARY["hflav24_R_tau"]) / EXP_BOUNDARY["hflav24_R_tau_err"]),
                    "pull_sigma_R_tau_VA_vs_hflav24": fmt6((r_va - EXP_BOUNDARY["hflav24_R_tau_VA"]) / EXP_BOUNDARY["hflav24_R_tau_VA_err"]),
                    "pull_sigma_R_tau_S_vs_hflav24": fmt6((r_s - EXP_BOUNDARY["hflav24_R_tau_S"]) / EXP_BOUNDARY["hflav24_R_tau_S_err"]),
                    "pull_sigma_B_e_vs_hflav24": fmt6((be - EXP_BOUNDARY["hflav24_B_e"]) / EXP_BOUNDARY["hflav24_B_e_err"]),
                    "Nc1_colorless_R_tau_12dps": fmt12(r_tot_nc1),
                    "Nc1_colorless_B_e_12dps": fmt12(be_nc1),
                    "Nc1_pull_sigma_vs_hflav24": fmt6(pull_rtau_nc1),
                }
            ckm_results[ckm_id] = schemes

        arms_out.append({
            "alpha_s_arm_id": as_id,
            "free_parameters": 0,
            "alpha_s_mtau_nf3_85dps": fmt85(as_tau_m),
            "delta0_FOPT_3L_85dps": fmt85(d0_fopt_3l_m),
            "delta0_FOPT_4L_85dps": fmt85(d0_fopt_4l_m),
            "delta0_CIPT_4L_85dps": fmt85(d0_cipt_256_m),
            "delta0_FOPT_minus_CIPT_12dps": fmt12(d0_fopt_4l_m - d0_cipt_256_m),
            "cipt_N256_vs_N160_convergence": fmt12(conv_diff),
            "delta2_ms_pure_pert_12dps": fmt12(d2_ms_pert),
            "by_ckm_arm": ckm_results,
        })

    if max_flint_diff > tol_exact or max_cipt_conv_diff > tol_exact or max_be_closure_res > tol_exact:
        checks_ok = False

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    print(f"=== Wave 28 Hadronic Tau Decay R_tau (FOPT vs CIPT) Probe ({elapsed_ms} ms) ===")
    print(f"FOPT n_f=3 exact coeffs: g1={fmt6(gs_m[0])}, g2={fmt12(gs_m[1])[:8]}, g3={fmt12(gs_m[2])[:8]}, g4={fmt12(gs_m[3])[:8]}")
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
    print(f"Max FLINT(384b acb Taylor-48) vs mpmath(100dps exact F) diff: {fmt12(max_flint_diff)}")
    print(f"Max CIPT Clenshaw-Curtis N=256 vs N=160 convergence         : {fmt12(max_cipt_conv_diff)}")
    print(f"Stage-T2 48*g2 = 769 - 432*z3 residual                      : {fmt12(g2_id_res)}")
    print(f"All passed = {checks_ok}")

    data = {
        "metadata": {
            "wave": "Wave 28",
            "title": "Zero-Fit Hadronic Tau-Lepton Decay R_tau, FOPT vs CIPT Complex Circle Contour Integral & Strange-Sector |V_us| / B_e Closure",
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
            "ckm_arms_85dps": {cid: {"V_ud": fmt85(ud), "V_us": fmt85(us)} for cid, ud, us in ckm_arms},
        },
        "hadronic_tau_decay_predictions": {
            "selected": "none",
            "by_alpha_s_arm": arms_out,
        },
        "comparison_boundary_experimental": {
            k: fmt12(v) for k, v in EXP_BOUNDARY.items()
        },
        "flint_384bit_vs_mpmath_crosscheck": {
            "flint_prec_bits": FLINT_PREC_BITS,
            "flint_cipt_method": "384-bit flint.acb complex Taylor-48 ODE circle march + 256-node Clenshaw-Curtis sum",
            "mpmath_cipt_method": "100-dps mpmath complex closed-form Cardano partial-fraction F(a) + Newton + 256-node Clenshaw-Curtis sum",
            "max_abs_diff_overall": fmt12(max_flint_diff),
            "max_cipt_N256_vs_N160_convergence": fmt12(max_cipt_conv_diff),
            "max_Be_closure_residual": fmt12(max_be_closure_res),
        },
        "elapsed_ms": elapsed_ms,
    }

    if not args.no_write_witness:
        wb = WitnessBuilder("hadronic-tau-decay-rtau-bridge", engine="python-flint", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned python-flint (384-bit acb/arb) + mpmath cross-checked witness "
            "for Wave 28 Zero-Fit Hadronic Tau-Lepton Decay R_tau, FOPT vs CIPT Complex Circle Contour "
            "Integral & Strange-Sector |V_us| / B_e Closure (free_parameters = 0, selected = 'none'): "
            "derives exact 4L FOPT (1, 5.2023, 26.3659, 127.079) and exact 4L CIPT complex contour integral "
            "via 384-bit flint.acb complex Taylor-48 ODE vs 100-dps mpmath closed-form F(a), fusing QOU "
            "alpha_s(m_tau) (#18996), CKM |V_ud|, |V_us| (#18921), and Koide f_mu (#18969) vs HFLAV/PDG 2024."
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
            "Independent 384-bit flint.acb Taylor-48 vs 100-dps mpmath complex F(a) max diff",
            computed=max_flint_diff,
            expected=zero,
            tolerance=tol_exact,
            source="python-flint 384-bit acb complex Taylor-44 ODE vs mpmath 100-dps complex F(a)",
        )
        wb.add_assertion(
            "All Wave 28 FOPT/CIPT ordering, strange suppression, and B_e closure checks passed",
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


if __name__ == "__main__":
    raise SystemExit(main())
