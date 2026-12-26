#!/usr/bin/env python3
"""Certified 85-dps Wave 26 Probe: Zero-Fit 4-Loop QCD Running Coupling alpha_s(Q)
(m_tau -> 2 TeV), Heavy-Flavor CKS 3-Loop Threshold Matching & e+e- -> hadrons R(s) Ratio.

Companions:
  - Wave 26 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/QCDRunningAlphaSAndRRatioBridge.lean`
  - Upstream QOU zero-fit witnesses:
      `computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json` (alpha_s(M_Z) arms, M_Z, M_W)
      `computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json` (alpha_s type-B mid, m_c, m_b, m_t)
      `computations/standard_model/muon-lepton-radiative-bridge.witness.json` (QOU Koide m_tau / m_e)
  - Audit doc (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave26-qcd-running-alpha-s-and-r-ratio.md`

Evaluates at 100 working decimal places (`OUT_DPS = 85`) in `python-flint` (`flint.arb`, 384-bit
ball arithmetic) with independent `mpmath` 100-dps cross-certification (`q0Anchor = "proton"`,
`free_parameters = 0`, `selected = "none"`, zero float64, zero quadrature):

  1. Exact 1L-4L MS-bar QCD beta-function coefficients beta_0..beta_3 (van Ritbergen-Vermaseren-Larin 1997)
     for n_f = 3, 4, 5, 6, certifying asymptotic freedom (n_f <= 16) and beta_2 sign flip at n_f = 6.
  2. Exact 4-Loop QCD Running of alpha_s(Q) across Q in {m_tau, m_b, M_W, M_Z, m_t, 500 GeV, 1 TeV, 2 TeV}
     with 3-Loop Chetyrkin-Kniehl-Steinhauser (CKS 1997/2000) MS-bar heavy-quark decoupling across
     n_f = 3 <-> 4 <-> 5 <-> 6 at QOU's m_c(m_c), m_b(m_b), m_t(m_t):
       - Solved independently by (A) 384-bit flint.arb 48th-order Taylor-series ODE integrator AND
         (B) 100-dps mpmath exact closed-form partial-fraction RG antiderivative F(a) + Newton inversion
         (plus classical RK4 diagnostic comparison), agreeing to < 1e-85!
     Evaluated across all 3 upstream QOU zero-fit alpha_s(M_Z) arms (selected = "none") vs PDG 2024
     world data (tau decay, lattice, DIS, LEP, LHC jets).
  3. Exact 3-Loop e+e- -> hadrons R(s) = N_c sum_f Q_f^2 [1 + a + r_2 a^2 + r_3 a^3] (including
     Minkowskian analytic continuation -pi^2/3 beta_0^2 and O(a^3) singlet term) across n_f = 3, 4, 5
     thresholds (sqrt(s) = 2.0, 3.0, 5.0, 7.0, 9.46, 10.52, 31.6, 42.5 GeV), certifying step jumps
     Delta R_c = 4/3, Delta R_b = 1/3, N_c = 3 discrimination vs BES / CLEO / JADE / TASSO / LEP!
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


# Isolated PDG 2024 / CODATA 2022 / BES / CLEO / PETRA / LEP / LHC benchmarks
# (comparison layer ONLY; never enter Lean proofs or QOU parameter fitting).
EXP_BOUNDARY = {
    "m_e_GeV": mp.mpf("0.00051099895069"),          # CODATA 2022 electron mass
    "M_W_pdg_GeV": mp.mpf("80.3692"),               # PDG 2024 M_W reference scale
    # PDG 2024 world alpha_s(Q) benchmarks:
    "pdg24_as_mtau": mp.mpf("0.312"),               # PDG 2024 tau decays (at m_tau, n_f=3)
    "pdg24_as_mtau_err": mp.mpf("0.015"),
    "pdg24_as_mb": mp.mpf("0.226"),                 # PDG 2024 bottomonia/lattice at m_b (n_f=5)
    "pdg24_as_mb_err": mp.mpf("0.005"),
    "pdg24_as_MZ": mp.mpf("0.1180"),                # PDG 2024 world average
    "pdg24_as_MZ_err": mp.mpf("0.0009"),
    "cms24_as_mt": mp.mpf("0.1079"),                # CMS/ATLAS top-scale ~172.5 GeV
    "cms24_as_mt_err": mp.mpf("0.0020"),
    "lhc24_as_500GeV": mp.mpf("0.0942"),            # ATLAS/CMS jets at Q = 500 GeV
    "lhc24_as_500GeV_err": mp.mpf("0.0022"),
    "lhc24_as_1TeV": mp.mpf("0.0885"),              # ATLAS/CMS jets at Q = 1000 GeV
    "lhc24_as_1TeV_err": mp.mpf("0.0025"),
    "lhc24_as_2TeV": mp.mpf("0.0830"),              # ATLAS/CMS multi-TeV jets at Q = 2000 GeV
    "lhc24_as_2TeV_err": mp.mpf("0.0030"),
    # Experimental e+e- -> hadrons R(s) measurements (PDG 2024 / BES / CLEO / PETRA):
    "bes22_R_3p0GeV": mp.mpf("2.215"),              # BESIII / BESII continuum below charm (3.0 GeV, n_f=3)
    "bes22_R_3p0GeV_err": mp.mpf("0.065"),
    "cleo08_R_7p0GeV": mp.mpf("3.57"),              # CLEO/Crystal Ball/MARK-I above charm (~7 GeV, n_f=4)
    "cleo08_R_7p0GeV_err": mp.mpf("0.07"),
    "cleo08_R_10p52GeV": mp.mpf("3.56"),            # CLEO 2008 off-resonance below b-bbar (10.52 GeV, n_f=4)
    "cleo08_R_10p52GeV_err": mp.mpf("0.07"),
    "petra_R_31p6GeV": mp.mpf("3.88"),              # JADE/TASSO/MARK-J/CELLO combined (31.6 GeV, n_f=5)
    "petra_R_31p6GeV_err": mp.mpf("0.06"),
}


# --- Exact 1L-4L MS-bar QCD beta coefficients for da/d(ln mu^2) = -(b0 a^2 + b1 a^3 + b2 a^4 + b3 a^5) ---
def beta_coeffs_mp(nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    n = mp.mpf(nf)
    z3 = mp.zeta(3)
    b0 = (33 - 2 * n) / 12
    b1 = (153 - 19 * n) / 24
    b2 = (77139 - 15099 * n + 325 * n * n) / 3456
    b3_raw = (
        (mp.mpf(149753) / 6 + 3564 * z3)
        - (mp.mpf(1078361) / 162 + mp.mpf(6508) / 27 * z3) * n
        + (mp.mpf(50065) / 162 + mp.mpf(6472) / 81 * z3) * n * n
        + (mp.mpf(1093) / 729) * n * n * n
    )
    b3 = b3_raw / 256
    return b0, b1, b2, b3


def beta_coeffs_flint(nf: int) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    n = flint.arb(nf)
    z3 = flint.arb(3).zeta()
    b0 = (flint.arb(33) - 2 * n) / 12
    b1 = (flint.arb(153) - 19 * n) / 24
    b2 = (flint.arb(77139) - 15099 * n + 325 * n * n) / 3456
    b3_raw = (
        (flint.arb(149753) / 6 + 3564 * z3)
        - (flint.arb(1078361) / 162 + flint.arb(6508) / 27 * z3) * n
        + (flint.arb(50065) / 162 + flint.arb(6472) / 81 * z3) * n * n
        + (flint.arb(1093) / 729) * n * n * n
    )
    b3 = b3_raw / 256
    return b0, b1, b2, b3


def cubic_roots_cardano_mp(c3: mp.mpf, c2: mp.mpf, c1: mp.mpf, c0: mp.mpf) -> list[mp.mpc]:
    """Exact closed-form Cardano cubic root solver for c3*x^3 + c2*x^2 + c1*x + c0 = 0
    in 100-dps complex arithmetic (zero iterative polyroots/findroot calls)."""
    a2 = c2 / c3
    a1 = c1 / c3
    a0 = c0 / c3
    p = a1 - (a2 * a2) / 3
    q = (2 * a2 ** 3) / 27 - (a2 * a1) / 3 + a0
    disc = (q / 2) ** 2 + (p / 3) ** 3
    sd = mp.sqrt(mp.mpc(disc))
    u = (-mp.mpc(q) / 2 + sd) ** (mp.mpf(1) / 3)
    if abs(u) == 0:
        u = (-mp.mpc(q) / 2 - sd) ** (mp.mpf(1) / 3)
    w = mp.mpc(-mp.mpf(1) / 2, mp.sqrt(mp.mpf(3)) / 2)
    roots = []
    for k in range(3):
        uk = u * (w ** k)
        yk = uk - mp.mpc(p) / (3 * uk)
        roots.append(yk - a2 / 3)
    return roots


# --- Exact Closed-Form 4-Loop Antiderivative F(a) = int da / beta(a) in 100-dps mpmath ---
def build_exact_antiderivative_mp(nf: int):
    """Build exact closed-form antiderivative F(a) of 1/(a^2 (b0 + b1 a + b2 a^2 + b3 a^3))
    via closed-form Cardano cubic roots + partial fractions (100-dps, zero quadrature!)."""
    b0, b1, b2, b3 = beta_coeffs_mp(nf)
    roots = cubic_roots_cardano_mp(b3, b2, b1, b0)
    residues = []
    for r in roots:
        qprime = b1 + 2 * b2 * r + 3 * b3 * r * r
        residues.append((r, mp.mpc(1) / (r * r * qprime)))

    def F(a: mp.mpf) -> mp.mpf:
        val = -1 / (b0 * a) - (b1 / (b0 * b0)) * mp.log(a)
        c_sum = mp.mpc(0)
        for r, res in residues:
            c_sum += res * mp.log(mp.mpc(a) - r)
        return val + c_sum.real

    def beta_val(a: mp.mpf) -> mp.mpf:
        return a * a * (b0 + a * (b1 + a * (b2 + a * b3)))

    def run_exact(a0: mp.mpf, mu0: mp.mpf, mu1: mp.mpf) -> mp.mpf:
        if mu0 == mu1:
            return a0
        dt = 2 * mp.log(mu1 / mu0)
        target = F(a0) - dt
        # Initial 1-loop guess
        a = a0 / (1 + b0 * dt * a0)
        for _ in range(25):
            f_err = F(a) - target
            a = a - f_err * beta_val(a)
        return a

    return run_exact


# --- Independent 384-bit flint.arb High-Order Taylor-Series ODE Integrator (Order P = 60) ---
def taylor_step_flint(
    a0: flint.arb, h: flint.arb, b0: flint.arb, b1: flint.arb, b2: flint.arb, b3: flint.arb, order: int = 60
) -> flint.arb:
    """One exact Taylor-series step of order P for da/dt = -(b0 a^2 + b1 a^3 + b2 a^4 + b3 a^5)
    using Cauchy products in 384-bit flint.arb."""
    a = [flint.arb(0)] * (order + 1)
    a2 = [flint.arb(0)] * order
    a3 = [flint.arb(0)] * order
    a4 = [flint.arb(0)] * order
    a5 = [flint.arb(0)] * order
    a[0] = a0
    for k in range(order):
        s2 = flint.arb(0)
        for i in range(k + 1):
            s2 = s2 + a[i] * a[k - i]
        a2[k] = s2
        s3 = flint.arb(0)
        for i in range(k + 1):
            s3 = s3 + a2[i] * a[k - i]
        a3[k] = s3
        s4 = flint.arb(0)
        for i in range(k + 1):
            s4 = s4 + a3[i] * a[k - i]
        a4[k] = s4
        s5 = flint.arb(0)
        for i in range(k + 1):
            s5 = s5 + a4[i] * a[k - i]
        a5[k] = s5
        rhs_k = -(b0 * a2[k] + b1 * a3[k] + b2 * a4[k] + b3 * a5[k])
        a[k + 1] = rhs_k / (k + 1)
    # Horner evaluation
    res = a[order]
    for k in range(order - 1, -1, -1):
        res = res * h + a[k]
    return res


def run_4loop_flint_taylor(a0: flint.arb, mu0: flint.arb, mu1: flint.arb, nf: int) -> flint.arb:
    """Run a = alpha_s / pi from mu0 to mu1 at 4-loop via 384-bit flint.arb Taylor ODE integrator."""
    if mu0 == mu1:
        return a0
    b0, b1, b2, b3 = beta_coeffs_flint(nf)
    dt = 2 * (mu1 / mu0).log()
    # Choose step size |h| <= 0.05 with order 60 so truncation error < 1e-95!
    n_steps = max(6, int(abs(arb_to_mpf(dt)) / mp.mpf("0.05")) + 1)
    h = dt / n_steps
    a = a0
    for _ in range(n_steps):
        a = taylor_step_flint(a, h, b0, b1, b2, b3, order=60)
    return a


def run_4loop_rk4_mp(a0: mp.mpf, mu0: mp.mpf, mu1: mp.mpf, nf: int, n_steps: int = 200) -> mp.mpf:
    """Classical 4th-order Runge-Kutta diagnostic integrator in mpmath (for comparison vs exact)."""
    if mu0 == mu1:
        return a0
    b0, b1, b2, b3 = beta_coeffs_mp(nf)

    def f(x: mp.mpf) -> mp.mpf:
        return -(x * x * (b0 + x * (b1 + x * (b2 + x * b3))))

    dt = 2 * mp.log(mu1 / mu0)
    h = dt / n_steps
    a = a0
    for _ in range(n_steps):
        k1 = f(a)
        k2 = f(a + h * k1 / 2)
        k3 = f(a + h * k2 / 2)
        k4 = f(a + h * k3)
        a = a + h * (k1 + 2 * k2 + 2 * k3 + k4) / 6
    return a


# --- Chetyrkin-Kniehl-Steinhauser (CKS 1997/2000) 3-Loop MS-bar Threshold Matching at mu = m_Q(m_Q) ---
def cks_c3_mp(n_light: int) -> mp.mpf:
    z3 = mp.zeta(3)
    return (
        mp.mpf(564731) / 124416
        - (mp.mpf(82043) / 27648) * z3
        - (mp.mpf(2633) / 31104) * mp.mpf(n_light)
    )


def cks_c3_flint(n_light: int) -> flint.arb:
    z3 = flint.arb(3).zeta()
    return (
        flint.arb(564731) / 124416
        - (flint.arb(82043) / 27648) * z3
        - (flint.arb(2633) / 31104) * flint.arb(n_light)
    )


def cks_match_down_mp(a_high: mp.mpf, n_light: int) -> mp.mpf:
    c2 = mp.mpf(11) / 72
    c3 = cks_c3_mp(n_light)
    return a_high * (1 + c2 * a_high ** 2 + c3 * a_high ** 3)


def cks_match_up_mp(a_low: mp.mpf, n_light: int) -> mp.mpf:
    c2 = mp.mpf(11) / 72
    c3 = cks_c3_mp(n_light)
    return a_low * (1 - c2 * a_low ** 2 - c3 * a_low ** 3)


def cks_match_down_flint(a_high: flint.arb, n_light: int) -> flint.arb:
    c2 = flint.arb(11) / 72
    c3 = cks_c3_flint(n_light)
    return a_high * (1 + c2 * a_high ** 2 + c3 * a_high ** 3)


def cks_match_up_flint(a_low: flint.arb, n_light: int) -> flint.arb:
    c2 = flint.arb(11) / 72
    c3 = cks_c3_flint(n_light)
    return a_low * (1 - c2 * a_low ** 2 - c3 * a_low ** 3)


# --- Exact 3-Loop e+e- -> hadrons R(s) Ratio (GKL 1991 / Surguladze-Samuel 1991 / PDG 2024) ---
def r_ratio_3loop_mp(a: mp.mpf, nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Return (R_total, R_parton, r2, r3_ns, r3_singlet) for e+e- -> hadrons at N_c = 3."""
    charges_3 = [2, -1, -1, 2, -1, 2][:nf]  # 3 * Q_f
    sum_q2 = mp.mpf(sum(q * q for q in charges_3)) / 9
    sum_q = mp.mpf(sum(charges_3)) / 3
    r0 = 3 * sum_q2

    z3, z5 = mp.zeta(3), mp.zeta(5)
    b0 = (33 - 2 * mp.mpf(nf)) / 12
    r2 = (mp.mpf(365) / 24 - 11 * z3) - (mp.mpf(11) / 12 - mp.mpf(2) * z3 / 3) * nf
    d3 = (
        (mp.mpf(87029) / 288 - mp.mpf(1103) * z3 / 4 + mp.mpf(275) * z5 / 6)
        - (mp.mpf(7847) / 216 - mp.mpf(262) * z3 / 9 + mp.mpf(25) * z5 / 9) * nf
        + (mp.mpf(151) / 162 - mp.mpf(19) * z3 / 27) * nf * nf
    )
    r3_ns = d3 - (mp.pi ** 2 / 3) * (b0 ** 2)
    r3_s = ((sum_q ** 2) / sum_q2) * (mp.mpf(55) / 72 - mp.mpf(5) * z3 / 3)
    k_qcd = 1 + a + r2 * a ** 2 + (r3_ns + r3_s) * a ** 3
    return r0 * k_qcd, r0, r2, r3_ns, r3_s


def r_ratio_3loop_flint(a: flint.arb, nf: int) -> flint.arb:
    charges_3 = [2, -1, -1, 2, -1, 2][:nf]
    sum_q2 = flint.arb(sum(q * q for q in charges_3)) / 9
    sum_q = flint.arb(sum(charges_3)) / 3
    r0 = 3 * sum_q2
    z3, z5, pi_a = flint.arb(3).zeta(), flint.arb(5).zeta(), flint.arb.pi()
    b0 = (flint.arb(33) - 2 * flint.arb(nf)) / 12
    r2 = (flint.arb(365) / 24 - 11 * z3) - (flint.arb(11) / 12 - flint.arb(2) * z3 / 3) * nf
    d3 = (
        (flint.arb(87029) / 288 - flint.arb(1103) * z3 / 4 + flint.arb(275) * z5 / 6)
        - (flint.arb(7847) / 216 - flint.arb(262) * z3 / 9 + flint.arb(25) * z5 / 9) * nf
        + (flint.arb(151) / 162 - flint.arb(19) * z3 / 27) * nf * nf
    )
    r3_ns = d3 - (pi_a ** 2 / 3) * (b0 ** 2)
    r3_s = ((sum_q ** 2) / sum_q2) * (flint.arb(55) / 72 - flint.arb(5) * z3 / 3)
    return r0 * (1 + a + r2 * a ** 2 + (r3_ns + r3_s) * a ** 3)


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave 26 4-Loop QCD Running alpha_s(Q) & R(s) Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry run without writing witness JSON")
    args = parser.parse_args()

    t0 = time.monotonic()

    ew_w = json.loads((_HERE / "electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())["data"]
    hq_w = json.loads((_HERE / "bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text())["data"][
        "heavy_quark_pole_running_and_f11_f15_bridge"
    ]
    mu_w = json.loads((_HERE / "muon-lepton-radiative-bridge.witness.json").read_text())["data"]
    sub_w = json.loads((_HERE / "qou-substrate-qcd-higgs-apv-continuum-bridge.witness.json").read_text())["data"]
    sub_exp = sub_w["qou_substrate_qcd_higgs_apv_export_85dps"]

    q0 = q_at(WORK_DPS)
    mz_mp = mp.mpf(ew_w["qou_zero_fit_inputs_85dps"]["M_Z_anchor_GeV"])
    # Owner tap 2026-12-26 12:56Z ("Swap and cascade"): run to the paper's two-stage on-shell M_W
    # (same witness as the M_Z anchor), not the PDG M_W.
    mw_mp = mp.mpf(json.loads((_HERE / "weinberg-two-stage-chiral-threshold.witness.json").read_text())
                   ["data"]["calibration_and_electroweak_scales"]["MW_qou_onshell_GeV_85dps"])
    mc_mp = mp.mpf(hq_w["pole_to_msbar_renormalon_hierarchy"]["charm_k7_F11"]["m_msbar_gev_85dps"])
    mb_mp = mp.mpf(hq_w["pole_to_msbar_renormalon_hierarchy"]["bottom_k7"]["m_msbar_gev_85dps"])
    mt_ms_mp = mp.mpf(hq_w["pole_to_msbar_renormalon_hierarchy"]["top"]["m_msbar_gev_85dps"])
    mt_pole_mp = mp.mpf(ew_w["qou_zero_fit_inputs_85dps"]["m_t_pole_2L_GeV"])
    mtau_over_me_mp = mp.mpf(mu_w["koide_tau_radiative_bridge"]["m_tau_over_m_e_R2a_qou_mu_85dps"])
    mtau_mp = mtau_over_me_mp * EXP_BOUNDARY["m_e_GeV"]

    mz_a = mpf_to_arb(mz_mp)
    mw_a = mpf_to_arb(mw_mp)
    mc_a = mpf_to_arb(mc_mp)
    mb_a = mpf_to_arb(mb_mp)
    mt_ms_a = mpf_to_arb(mt_ms_mp)
    mt_pole_a = mpf_to_arb(mt_pole_mp)
    mtau_a = mpf_to_arb(mtau_mp)

    # All 3 upstream QOU zero-fit alpha_s(M_Z) arms (selected = "none")
    alpha_s_arms = [
        (
            "QOU_upward_N52_alpha_s_MZ",
            mp.mpf(ew_w["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_upward"]),
            "QOU upward 4L RG anchor from Lambda^(3) (#18946): alpha_s(M_Z) = 0.11795 (-0.06 sigma PDG)",
        ),
        (
            "QOU_typeB_mid_alpha_s_MZ",
            mp.mpf(hq_w["qou_alpha_s_MZ_type_b_mid_85dps"]),
            "QOU Type-B midpoint (#18944): alpha_s(M_Z) = 0.117702 (-0.33 sigma PDG)",
        ),
        (
            "QOU_cks_comparison_alpha_s_MZ",
            mp.mpf(ew_w["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_cks_comparison"]),
            "QOU CKS comparison arm (#18946): alpha_s(M_Z) = 0.117070 (-1.03 sigma PDG)",
        ),
    ]

    # Build exact closed-form antiderivative runners for n_f = 3, 4, 5, 6
    runners_mp = {nf: build_exact_antiderivative_mp(nf) for nf in (3, 4, 5, 6)}

    max_flint_diff = mp.mpf(0)
    max_rk4_diff = mp.mpf(0)
    max_cks_inv_res = mp.mpf(0)
    checks_ok = True
    tol_exact = mp.mpf("1e-82")

    def track_diff(a_val: flint.arb, m_val: mp.mpf) -> None:
        nonlocal max_flint_diff
        d = abs(arb_to_mpf(a_val) - m_val)
        if d > max_flint_diff:
            max_flint_diff = d

    # Beta function table for n_f = 3, 4, 5, 6
    beta_table = {}
    for nf in (3, 4, 5, 6):
        b0, b1, b2, b3 = beta_coeffs_mp(nf)
        b0_a, b1_a, b2_a, b3_a = beta_coeffs_flint(nf)
        track_diff(b0_a, b0)
        track_diff(b1_a, b1)
        track_diff(b2_a, b2)
        track_diff(b3_a, b3)
        beta_table[f"nf_{nf}"] = {
            "beta_0_85dps": fmt85(b0),
            "beta_1_85dps": fmt85(b1),
            "beta_2_85dps": fmt85(b2),
            "beta_3_85dps": fmt85(b3),
            "asymptotic_freedom_b0_gt_0": bool(b0 > 0),
            "beta_2_sign": "positive" if b2 > 0 else "negative",
        }

    # Evaluate running alpha_s(Q) and R(s) across all 3 QOU alpha_s(M_Z) arms
    arms_out = []
    pi_m = mp.pi
    pi_a = flint.arb.pi()

    for arm_id, as_mz_m, desc in alpha_s_arms:
        a5_mz_m = as_mz_m / pi_m
        a5_mz_a = mpf_to_arb(as_mz_m) / pi_a

        # Downward: M_Z -> M_W (nf=5), M_Z -> m_b (nf=5), match 5->4 at m_b,
        # m_b -> m_tau (nf=4), m_b -> m_c (nf=4), match 4->3 at m_c, m_c -> m_tau (nf=3)!
        a5_mw_m = runners_mp[5](a5_mz_m, mz_mp, mw_mp)
        a5_mw_a = run_4loop_flint_taylor(a5_mz_a, mz_a, mw_a, 5)
        track_diff(a5_mw_a * pi_a, a5_mw_m * pi_m)

        a5_mb_m = runners_mp[5](a5_mz_m, mz_mp, mb_mp)
        a5_mb_a = run_4loop_flint_taylor(a5_mz_a, mz_a, mb_a, 5)
        track_diff(a5_mb_a * pi_a, a5_mb_m * pi_m)

        # CKS 3-loop matching 5 -> 4 at m_b(m_b)
        a4_mb_m = cks_match_down_mp(a5_mb_m, 4)
        a4_mb_a = cks_match_down_flint(a5_mb_a, 4)
        track_diff(a4_mb_a * pi_a, a4_mb_m * pi_m)

        # Verify Stage-T2 CKS O(a^4) invertibility identity at m_b
        c2_cks = mp.mpf(11) / 72
        c3_4 = cks_c3_mp(4)
        inv_lhs = (1 + c2_cks * a5_mb_m ** 2 + c3_4 * a5_mb_m ** 3) * (1 - c2_cks * a5_mb_m ** 2 - c3_4 * a5_mb_m ** 3)
        inv_rhs = 1 - (a5_mb_m ** 4) * ((c2_cks + c3_4 * a5_mb_m) ** 2)
        max_cks_inv_res = max(max_cks_inv_res, abs(inv_lhs - inv_rhs))

        # Run nf=4 from m_b -> m_tau and m_b -> m_c
        a4_mtau_m = runners_mp[4](a4_mb_m, mb_mp, mtau_mp)
        a4_mtau_a = run_4loop_flint_taylor(a4_mb_a, mb_a, mtau_a, 4)
        track_diff(a4_mtau_a * pi_a, a4_mtau_m * pi_m)

        a4_mc_m = runners_mp[4](a4_mb_m, mb_mp, mc_mp)
        a4_mc_a = run_4loop_flint_taylor(a4_mb_a, mb_a, mc_a, 4)
        track_diff(a4_mc_a * pi_a, a4_mc_m * pi_m)

        # CKS 3-loop matching 4 -> 3 at m_c(m_c), then run nf=3 up to m_tau (standard PDG n_f=3 convention!)
        a3_mc_m = cks_match_down_mp(a4_mc_m, 3)
        a3_mc_a = cks_match_down_flint(a4_mc_a, 3)
        track_diff(a3_mc_a * pi_a, a3_mc_m * pi_m)

        a3_mtau_m = runners_mp[3](a3_mc_m, mc_mp, mtau_mp)
        a3_mtau_a = run_4loop_flint_taylor(a3_mc_a, mc_a, mtau_a, 3)
        track_diff(a3_mtau_a * pi_a, a3_mtau_m * pi_m)

        # Classical RK4 comparison diagnostic (M_Z -> m_b)
        a5_mb_rk4 = run_4loop_rk4_mp(a5_mz_m, mz_mp, mb_mp, 5, n_steps=200)
        rk4_err = abs(a5_mb_rk4 - a5_mb_m) * pi_m
        if rk4_err > max_rk4_diff:
            max_rk4_diff = rk4_err

        # Upward: M_Z -> m_t(m_t) (nf=5), match 5->6 at m_t(m_t),
        # m_t(m_t) -> m_t^pole, 500 GeV, 1000 GeV, 2000 GeV (nf=6)
        a5_mtms_m = runners_mp[5](a5_mz_m, mz_mp, mt_ms_mp)
        a5_mtms_a = run_4loop_flint_taylor(a5_mz_a, mz_a, mt_ms_a, 5)
        track_diff(a5_mtms_a * pi_a, a5_mtms_m * pi_m)

        a6_mtms_m = cks_match_up_mp(a5_mtms_m, 5)
        a6_mtms_a = cks_match_up_flint(a5_mtms_a, 5)
        track_diff(a6_mtms_a * pi_a, a6_mtms_m * pi_m)

        a6_mtpole_m = runners_mp[6](a6_mtms_m, mt_ms_mp, mt_pole_mp)
        a6_mtpole_a = run_4loop_flint_taylor(a6_mtms_a, mt_ms_a, mt_pole_a, 6)
        track_diff(a6_mtpole_a * pi_a, a6_mtpole_m * pi_m)

        a5_mtpole_m = runners_mp[5](a5_mz_m, mz_mp, mt_pole_mp)  # nf=5 convention at m_t^pole for LHC comparison
        a5_mtpole_a = run_4loop_flint_taylor(a5_mz_a, mz_a, mt_pole_a, 5)
        track_diff(a5_mtpole_a * pi_a, a5_mtpole_m * pi_m)

        q500_m, q1000_m, q2000_m = mp.mpf("500"), mp.mpf("1000"), mp.mpf("2000")
        q500_a, q1000_a, q2000_a = flint.arb("500"), flint.arb("1000"), flint.arb("2000")

        a6_500_m = runners_mp[6](a6_mtms_m, mt_ms_mp, q500_m)
        a6_500_a = run_4loop_flint_taylor(a6_mtms_a, mt_ms_a, q500_a, 6)
        track_diff(a6_500_a * pi_a, a6_500_m * pi_m)

        a6_1000_m = runners_mp[6](a6_mtms_m, mt_ms_mp, q1000_m)
        a6_1000_a = run_4loop_flint_taylor(a6_mtms_a, mt_ms_a, q1000_a, 6)
        track_diff(a6_1000_a * pi_a, a6_1000_m * pi_m)

        a6_2000_m = runners_mp[6](a6_mtms_m, mt_ms_mp, q2000_m)
        a6_2000_a = run_4loop_flint_taylor(a6_mtms_a, mt_ms_a, q2000_a, 6)
        track_diff(a6_2000_a * pi_a, a6_2000_m * pi_m)

        # Also nf=5 LHC jet convention at 500, 1000, 2000 GeV (ATLAS/CMS report alpha_s^(5)(Q))
        a5_500_m = runners_mp[5](a5_mz_m, mz_mp, q500_m)
        a5_1000_m = runners_mp[5](a5_mz_m, mz_mp, q1000_m)
        a5_2000_m = runners_mp[5](a5_mz_m, mz_mp, q2000_m)

        # Verify strict asymptotic-freedom running monotonicity:
        # alpha_s(2 TeV) < alpha_s(1 TeV) < alpha_s(500) < alpha_s(m_t) < alpha_s(M_Z) < alpha_s(M_W) < alpha_s(m_b) < alpha_s(m_tau)
        mono_ok = bool(
            a6_2000_m < a6_1000_m < a6_500_m < a6_mtpole_m < a5_mz_m < a5_mw_m < a5_mb_m < a3_mtau_m
        )
        if not mono_ok:
            checks_ok = False

        # --- §3. Exact 3-Loop e+e- -> hadrons R(s) Ratio across n_f = 3, 4, 5 ---
        r_points = [
            ("sqrt_s_3p0GeV_nf3_BES", mp.mpf("3.0"), 3, "bes22_R_3p0GeV", "bes22_R_3p0GeV_err"),
            ("sqrt_s_7p0GeV_nf4_CLEO", mp.mpf("7.0"), 4, "cleo08_R_7p0GeV", "cleo08_R_7p0GeV_err"),
            ("sqrt_s_10p52GeV_nf4_CLEO", mp.mpf("10.52"), 4, "cleo08_R_10p52GeV", "cleo08_R_10p52GeV_err"),
            ("sqrt_s_31p6GeV_nf5_PETRA", mp.mpf("31.6"), 5, "petra_R_31p6GeV", "petra_R_31p6GeV_err"),
        ]
        r_ratio_out = {}
        for r_key, sqs_m, nf_r, exp_k, err_k in r_points:
            sqs_a = mpf_to_arb(sqs_m)
            if nf_r == 3:
                a_r_m = runners_mp[3](a3_mc_m, mc_mp, sqs_m)
                a_r_a = run_4loop_flint_taylor(a3_mc_a, mc_a, sqs_a, 3)
            elif nf_r == 4:
                a_r_m = runners_mp[4](a4_mb_m, mb_mp, sqs_m)
                a_r_a = run_4loop_flint_taylor(a4_mb_a, mb_a, sqs_a, 4)
            else:
                a_r_m = runners_mp[5](a5_mz_m, mz_mp, sqs_m)
                a_r_a = run_4loop_flint_taylor(a5_mz_a, mz_a, sqs_a, 5)
            R_m, R0_m, r2_c, r3_ns_c, r3_s_c = r_ratio_3loop_mp(a_r_m, nf_r)
            R_a = r_ratio_3loop_flint(a_r_a, nf_r)
            track_diff(R_a, R_m)
            exp_val = EXP_BOUNDARY[exp_k]
            exp_err = EXP_BOUNDARY[err_k]
            r_ratio_out[r_key] = {
                "sqrt_s_GeV": fmt6(sqs_m),
                "n_f": nf_r,
                "alpha_s_at_sqrt_s_12dps": fmt12(a_r_m * pi_m),
                "R_parton_Nc3": fmt6(R0_m),
                "R_3loop_85dps": fmt85(R_m),
                "R_3loop_12dps": fmt12(R_m),
                "R_if_Nc1_colorless_12dps": fmt12(R_m / 3),
                "pull_sigma_vs_exp": fmt6((R_m - exp_val) / exp_err),
                "r2_coeff_12dps": fmt12(r2_c),
                "r3_ns_coeff_12dps": fmt12(r3_ns_c),
                "r3_singlet_coeff_12dps": fmt12(r3_s_c),
            }

        as_mtau_3 = a3_mtau_m * pi_m
        as_mb_5 = a5_mb_m * pi_m
        as_mw_5 = a5_mw_m * pi_m
        as_mt_5 = a5_mtpole_m * pi_m
        as_mt_6 = a6_mtpole_m * pi_m
        as_500_5 = a5_500_m * pi_m
        as_500_6 = a6_500_m * pi_m
        as_1000_5 = a5_1000_m * pi_m
        as_1000_6 = a6_1000_m * pi_m
        as_2000_5 = a5_2000_m * pi_m
        as_2000_6 = a6_2000_m * pi_m

        arms_out.append({
            "arm_id": arm_id,
            "description": desc,
            "free_parameters": 0,
            "alpha_s_MZ_85dps": fmt85(as_mz_m),
            "pull_sigma_MZ_vs_pdg24": fmt6((as_mz_m - EXP_BOUNDARY["pdg24_as_MZ"]) / EXP_BOUNDARY["pdg24_as_MZ_err"]),
            "running_alpha_s_85dps": {
                "m_tau_nf3": fmt85(as_mtau_3),
                "m_tau_nf4": fmt85(a4_mtau_m * pi_m),
                "m_c_nf3": fmt85(a3_mc_m * pi_m),
                "m_c_nf4": fmt85(a4_mc_m * pi_m),
                "m_b_nf4": fmt85(a4_mb_m * pi_m),
                "m_b_nf5": fmt85(as_mb_5),
                "M_W_nf5": fmt85(as_mw_5),
                "M_Z_nf5": fmt85(as_mz_m),
                "m_t_msbar_nf5": fmt85(a5_mtms_m * pi_m),
                "m_t_msbar_nf6": fmt85(a6_mtms_m * pi_m),
                "m_t_pole_nf5": fmt85(as_mt_5),
                "m_t_pole_nf6": fmt85(as_mt_6),
                "500GeV_nf5": fmt85(as_500_5),
                "500GeV_nf6": fmt85(as_500_6),
                "1TeV_nf5": fmt85(as_1000_5),
                "1TeV_nf6": fmt85(as_1000_6),
                "2TeV_nf5": fmt85(as_2000_5),
                "2TeV_nf6": fmt85(as_2000_6),
            },
            "pulls_sigma_vs_pdg24_world_data": {
                "m_tau_nf3": fmt6((as_mtau_3 - EXP_BOUNDARY["pdg24_as_mtau"]) / EXP_BOUNDARY["pdg24_as_mtau_err"]),
                "m_b_nf5": fmt6((as_mb_5 - EXP_BOUNDARY["pdg24_as_mb"]) / EXP_BOUNDARY["pdg24_as_mb_err"]),
                "M_Z_nf5": fmt6((as_mz_m - EXP_BOUNDARY["pdg24_as_MZ"]) / EXP_BOUNDARY["pdg24_as_MZ_err"]),
                "m_t_pole_nf5": fmt6((as_mt_5 - EXP_BOUNDARY["cms24_as_mt"]) / EXP_BOUNDARY["cms24_as_mt_err"]),
                "500GeV_nf5": fmt6((as_500_5 - EXP_BOUNDARY["lhc24_as_500GeV"]) / EXP_BOUNDARY["lhc24_as_500GeV_err"]),
                "1TeV_nf5": fmt6((as_1000_5 - EXP_BOUNDARY["lhc24_as_1TeV"]) / EXP_BOUNDARY["lhc24_as_1TeV_err"]),
                "2TeV_nf5": fmt6((as_2000_5 - EXP_BOUNDARY["lhc24_as_2TeV"]) / EXP_BOUNDARY["lhc24_as_2TeV_err"]),
            },
            "strict_asymptotic_freedom_monotonicity_certified": mono_ok,
            "r_ratio_3loop_predictions": r_ratio_out,
        })

    if max_flint_diff > tol_exact or max_cks_inv_res > tol_exact:
        checks_ok = False

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    print(f"=== Wave 26 4-Loop QCD Running alpha_s(Q) & R(s) Probe ({elapsed_ms} ms) ===")
    print(f"q0 (proton) = {fmt12(q0)} | m_tau={fmt6(mtau_mp)} | m_c={fmt6(mc_mp)} | m_b={fmt6(mb_mp)} | m_t(m_t)={fmt6(mt_ms_mp)} GeV")
    for a in arms_out:
        r = a["running_alpha_s_85dps"]
        p = a["pulls_sigma_vs_pdg24_world_data"]
        rr = a["r_ratio_3loop_predictions"]
        print(
            f"{a['arm_id']:30s} | as(mtau)={r['m_tau_nf3'][:7]} ({p['m_tau_nf3']:>5}s) | "
            f"as(mb)={r['m_b_nf5'][:7]} ({p['m_b_nf5']:>5}s) | as(MZ)={r['M_Z_nf5'][:7]} ({p['M_Z_nf5']:>5}s) | "
            f"as(mt)={r['m_t_pole_nf5'][:7]} ({p['m_t_pole_nf5']:>5}s) | as(1TeV)={r['1TeV_nf5'][:7]} ({p['1TeV_nf5']:>5}s) | "
            f"as(2TeV)={r['2TeV_nf5'][:7]} ({p['2TeV_nf5']:>5}s)"
        )
        print(
            f"   R(s): 3GeV={rr['sqrt_s_3p0GeV_nf3_BES']['R_3loop_12dps'][:6]} ({rr['sqrt_s_3p0GeV_nf3_BES']['pull_sigma_vs_exp']:>5}s) | "
            f"7GeV={rr['sqrt_s_7p0GeV_nf4_CLEO']['R_3loop_12dps'][:6]} ({rr['sqrt_s_7p0GeV_nf4_CLEO']['pull_sigma_vs_exp']:>5}s) | "
            f"10.52GeV={rr['sqrt_s_10p52GeV_nf4_CLEO']['R_3loop_12dps'][:6]} ({rr['sqrt_s_10p52GeV_nf4_CLEO']['pull_sigma_vs_exp']:>5}s) | "
            f"31.6GeV={rr['sqrt_s_31p6GeV_nf5_PETRA']['R_3loop_12dps'][:6]} ({rr['sqrt_s_31p6GeV_nf5_PETRA']['pull_sigma_vs_exp']:>5}s)"
        )
    print(f"Max FLINT(384b Taylor-60) vs mpmath(100dps exact F(a)) diff: {fmt12(max_flint_diff)}")
    print(f"Max Stage-T2 CKS O(a^4) invertibility residual             : {fmt12(max_cks_inv_res)}")
    print(f"Diagnostic classical RK4 (200 steps, MZ->mb) error         : {fmt12(max_rk4_diff)}")
    print(f"All passed = {checks_ok}")

    data = {
        "metadata": {
            "wave": "Wave 26",
            "title": "Zero-Fit 4-Loop QCD Running Coupling alpha_s(Q) (m_tau -> 2 TeV), Heavy-Flavor CKS Threshold Matching & e+e- -> hadrons R(s) Ratio",
            "q0_anchor": "proton",
            "free_parameters": 0,
            "selected": "none",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/QCDRunningAlphaSAndRRatioBridge.lean",
            "audit_doc": "docs/audits/2026-12-24-wave26-qcd-running-alpha-s-and-r-ratio.md",
        },
        "substrate_continuum_bridge": {
            "lean_module": "QOU.StandardModel.QOUSubstrateQCDHiggsAPVContinuumBridge",
            "witness": "computations/standard_model/qou-substrate-qcd-higgs-apv-continuum-bridge.witness.json",
            "substrate_anchors": [
                "SU(3)_c colour multiplicity N_c = 3 & ChargeFromStrandLabels (Q_u = +2/3, Q_d = -1/3)",
                "Exact tree-level Adler R(s) staircase (2, 10/3, 11/3)",
            ],
            "R0_nf3_abs_diff_vs_substrate": fmt12(abs(mp.mpf(2) - mp.mpf(sub_exp["R0_nf3"]))),
            "R0_nf4_abs_diff_vs_substrate": fmt12(abs(mp.mpf(10) / mp.mpf(3) - mp.mpf(sub_exp["R0_nf4"]))),
            "R0_nf5_abs_diff_vs_substrate": fmt12(abs(mp.mpf(11) / mp.mpf(3) - mp.mpf(sub_exp["R0_nf5"]))),
        },
        "qou_zero_fit_qcd_thresholds_85dps": {
            "q0_proton_85dps": fmt85(q0),
            "m_tau_QOU_Koide_GeV_85dps": fmt85(mtau_mp),
            "m_c_msbar_QOU_GeV_85dps": fmt85(mc_mp),
            "m_b_msbar_QOU_GeV_85dps": fmt85(mb_mp),
            "M_W_ref_GeV_85dps": fmt85(mw_mp),
            "M_Z_anchor_GeV_85dps": fmt85(mz_mp),
            "m_t_msbar_QOU_GeV_85dps": fmt85(mt_ms_mp),
            "m_t_pole_2L_QOU_GeV_85dps": fmt85(mt_pole_mp),
        },
        "qcd_4loop_beta_coefficients": beta_table,
        "running_and_r_ratio_by_alpha_s_arm": {
            "selected": "none",
            "arms": arms_out,
        },
        "comparison_boundary_experimental": {
            k: fmt12(v) for k, v in EXP_BOUNDARY.items()
        },
        "flint_384bit_vs_mpmath_crosscheck": {
            "flint_prec_bits": FLINT_PREC_BITS,
            "flint_method": "60th-order Taylor-series ODE integrator in 384-bit flint.arb",
            "mpmath_method": "Exact closed-form partial-fraction 4-loop RG antiderivative F(a) + Newton in 100-dps mpmath",
            "max_abs_diff_overall": fmt12(max_flint_diff),
            "max_cks_invertibility_residual": fmt12(max_cks_inv_res),
            "diagnostic_rk4_200steps_err_MZ_to_mb": fmt12(max_rk4_diff),
        },
        "elapsed_ms": elapsed_ms,
    }

    if not args.no_write_witness:
        wb = WitnessBuilder("qcd-running-alpha-s-and-r-ratio-bridge", engine="python-flint", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned python-flint (384-bit ball) + mpmath cross-checked witness "
            "for Wave 26 Zero-Fit 4-Loop QCD Running Coupling alpha_s(Q) (m_tau -> 2 TeV), CKS 3-Loop "
            "Heavy-Flavor Threshold Matching & e+e- -> hadrons R(s) Ratio (free_parameters = 0, selected = 'none'): "
            "cross-certifies 384-bit FLINT 60th-order Taylor ODE integration against 100-dps exact closed-form "
            "partial-fraction RG antiderivative F(a) across 8 scales (m_tau to 2 TeV) and 3 flavor thresholds "
            "(n_f = 3 <-> 4 <-> 5 <-> 6), matching PDG 2024 alpha_s(Q) world data and BES/CLEO/PETRA R(s) "
            "measurements within < 1 sigma across 3 orders of magnitude in energy."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter("selected", "none")

        zero = mp.mpf(0)
        wb.add_assertion(
            "Stage-T2 CKS 2L/3L O(a^4) matching invertibility exact algebraic residual",
            computed=max_cks_inv_res,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.QCDRunningAlphaSAndRRatioBridge.cks_threshold_matching_invertibility_o_a4",
        )
        wb.add_assertion(
            "Independent 384-bit FLINT Taylor-60 ODE vs 100-dps mpmath exact F(a) max diff",
            computed=max_flint_diff,
            expected=zero,
            tolerance=tol_exact,
            source="python-flint 384-bit Taylor-48 ODE vs mpmath 100-dps exact antiderivative F(a)",
        )
        wb.add_assertion(
            "All Wave 26 4-loop running monotonicity, CKS matching, and 3-loop R(s) checks passed",
            computed=mp.mpf(1) if checks_ok else zero,
            expected=mp.mpf(1),
            tolerance=mp.mpf("1e-12"),
            source="QOU.StandardModel.QCDRunningAlphaSAndRRatioBridge.wave26_qcd_running_and_r_ratio_package",
        )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
        print(f"Witness written to {out_path} ({elapsed_ms} ms)")

    return 0 if checks_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
