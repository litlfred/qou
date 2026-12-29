#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps dual python-flint (400-bit arb) + independent mpmath + exact SymPy probe for N5 Koide scale discrimination & 2-loop QED/EW lepton mass running across {pole, m_tau, M_Z, M_4C, M_R, M_U}.
"""N5 Koide Scale & 2-Loop QED/EW Running Audit — Pole-Mass vs MS-bar Scale Discrimination.

Zero-fit (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`), dual 115-dps
FLINT (`flint.arb`, 400-bit ball arithmetic) + independent `mpmath` (`with mp.workdps(115):`)
+ exact `SymPy` companion probe for the pure Stage-T2 Lean 4 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/N5KoideQEDRunningScaleBridge.lean

Scientific Scope:
  1. Exact Symbolic Audit (SymPy over Z[x_e, x_mu, x_tau, c_mu, d_e, d_t, S_2]):
     - Certifies all-order rescaling identity, uniform scale invariance, linear sensitivity
       sum rule & alternating sign triple, sub-unit tau-to-muon elasticity gap identity,
       UV pairwise ratio amplification, and 2-loop QED mass anomalous dimension identity.
  2. Pure-QOU Zero-Fit 2-Loop QED + 2-Loop SM EW/Yukawa Lepton Running:
     - Starts from pure-QOU proton-pinned pole ratios (r_mu^QOU = Vol(4_1)/hbar_{q0}^2,
       exact Koide Q_pole = 2/3 -> r_tau^QOU, Form-C alpha_EM(0)^-1, pure-QOU thresholds
       {m_p/3, m_c, m_tau, m_b, M_Z} and UV scales {M_Z, M_4C, M_R, M_U^(1,1,1,0)}).
     - Performs exact 2-loop GBGS (1990) QED pole-to-MSbar conversions at {m_e, m_mu, m_tau},
       2-loop QED RGEs (Baikov-Chetyrkin-Kuhn 2017) up to M_Z, and 9-component 2-loop SM
       gauge+Yukawa+quartic RGEs (Machacek-Vaughn 1983/1984, Luo-Xiao 2003) across
       {M_Z, M_4C, M_R, M_U}, proving strict monotone upward drift:
         Q_pole = 2/3 < Q(m_tau) = Q(M_Z) < Q(M_4C) < Q(M_R) < Q(M_U).
     - Computes exact UV pairwise mass ratios m_tau(mu)/m_e(mu) and m_mu(mu)/m_e(mu) vs pole
       ratios for the y_tau -> y_e Yukawa bridge (+2.90% at M_Z, +2.93% at M_U).
  3. Muon-Offset (+211.206 ppb) Propagation & Decoupling from Radiative Scale Breaking:
     - Quantifies exact opposite-sign Q shift (-29.0 ppb, -0.0038 sigma) and damped m_tau^Koide
       shift (+192.71 ppb = +0.000342 MeV, E_{tau/mu} = 0.912419 < 1), 59,600x smaller than
       the -20.4 MeV (-228 sigma) UV Koide running shift.
  4. Gold-Standard Post-Hoc Experimental & Literature Comparison (`comparison_boundary_experimental`):
     - Cites CODATA 2022, PDG 2024, Belle II 2023, Xing & Zhang 2006, Sumino 2009,
       Gray-Broadhurst-Grafe-Schilcher 1990, Baikov-Chetyrkin-Kuhn 2017, and Huang & Zhou 2021.
     - Proves UV Q(Lambda) = 2/3 is excluded at > 228 sigma (PDG 2024) and > 148 sigma (Belle II
       2023) at every scale Lambda in {m_tau, M_Z, M_4C, M_R, M_U}, forcing N5's Q = 2/3 to be
       an IR pole-mass law inside the Standard Model while keeping N5 honestly open.

Measured inputs: none in the model tower beyond m_e (CAL-1) and the q_0 pin. The CODATA
muon-electron mass ratio and the measured tau masses enter only the comparison values of the
Koide ratio.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from flint import acb, arb  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 14
FLINT_PREC_BITS = 450
flint.ctx.prec = FLINT_PREC_BITS


def fmt_arb(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def fmt_mp(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(x, digits)


def _load_witness_data(rel_path: str) -> dict[str, Any]:
    raw = json.loads((REPO / rel_path).read_text(encoding="utf-8"))
    return raw.get("data", raw)


def run_sympy_stage_t2_audit() -> dict[str, Any]:
    """Exact polynomial / commutative-ring verification matching N5KoideQEDRunningScaleBridge.lean."""
    xe, xm, xt = sp.symbols("xe xm xt")
    cmu, de, dt = sp.symbols("cmu de dt")
    de_l, dm_l, dt_l = sp.symbols("de_l dm_l dt_l")
    me, mmu, mtau, ce, cm, ct = sp.symbols("me mmu mtau ce cm ct")
    S2, a = sp.symbols("S2 a")

    def kdef(x1: sp.Expr, x2: sp.Expr, x3: sp.Expr) -> sp.Expr:
        return 3 * (x1**2 + x2**2 + x3**2) - 2 * (x1 + x2 + x3) ** 2

    # 1. All-order rescaling identity
    margin = (
        2 * cmu * dt * xt * (xt - 2 * xe - 2 * xm)
        + 2 * cmu * de * xe * (2 * xm + 2 * xt - xe)
        + (dt * xt) ** 2
        + 4 * dt * de * xe * xt
        + (de * xe) ** 2
    )
    d1 = sp.expand(kdef((cmu - de) * xe, cmu * xm, (cmu + dt) * xt) - (cmu**2 * kdef(xe, xm, xt) + margin))

    # 2. Exact uniform scale invariance
    d2 = sp.expand(kdef(cmu * xe, cmu * xm, cmu * xt) - cmu**2 * kdef(xe, xm, xt))

    # 3. Linear sensitivity sum rule & relative-shift decomposition
    S = xe + xm + xt
    We = xe * (3 * xe - 2 * S)
    Wm = xm * (3 * xm - 2 * S)
    Wt = xt * (3 * xt - 2 * S)
    d3_sum = sp.expand((We + Wm + Wt) - kdef(xe, xm, xt))
    d3_dec = sp.expand(
        (We * de_l + Wm * dm_l + Wt * dt_l)
        - (kdef(xe, xm, xt) * dm_l + Wt * (dt_l - dm_l) + (-We) * (dm_l - de_l))
    )

    # 4. Exact tau-to-muon sub-unit elasticity gap identity
    numE = xm * (2 * xe + 2 * xt - xm)
    denE = xt * (xt - 2 * xe - 2 * xm)
    d4 = sp.expand((denE - numE) - (kdef(xe, xm, xt) + xe * (2 * xt + 2 * xm - xe)))

    # 5. UV pairwise ratio amplification identities
    d5_te = sp.expand((ct**2 * mtau) * me - mtau * (ce**2 * me) - mtau * me * (ct - ce) * (ct + ce))
    d5_me = sp.expand((cm**2 * mmu) * me - mmu * (ce**2 * me) - mmu * me * (cm - ce) * (cm + ce))
    d5_tm = sp.expand((ct**2 * mtau) * mmu - mtau * (cm**2 * mmu) - mtau * mmu * (ct - cm) * (ct + cm))

    # 6. Baikov-Chetyrkin-Kuhn (2017) 2-loop QED anomalous dimension cleared identity
    g0 = sp.Rational(3, 4)
    g1 = sp.Rational(3, 32) - sp.Rational(5, 24) * S2
    d6_g1 = sp.expand(96 * g1 - (9 - 20 * S2))
    d6_tot = sp.expand(96 * (g0 + g1 * a) - (72 + (9 - 20 * S2) * a))

    # 7. Gray-Broadhurst-Grafe-Schilcher (1990) Eq. (16) color-factor consistency check (QCD recovery)
    CF, CA, TF, nl, nh = sp.symbols("CF CA TF nl nh")
    z2, z3, ln2 = sp.symbols("z2 z3 ln2")
    c2_gen = (
        CF**2 * (-sp.Rational(71, 128) + sp.Rational(15, 8) * z2 - 3 * z2 * ln2 + sp.Rational(3, 4) * z3)
        + CF * CA * (sp.Rational(1111, 384) - sp.Rational(1, 2) * z2 + sp.Rational(3, 2) * z2 * ln2 - sp.Rational(3, 8) * z3)
        + CF * TF * nh * (-sp.Rational(143, 96) + z2)
        + CF * TF * nl * (-sp.Rational(71, 96) - sp.Rational(1, 2) * z2)
    )
    c2_qcd_sub = sp.expand(c2_gen.subs({CF: sp.Rational(4, 3), CA: 3, TF: sp.Rational(1, 2), nh: 1}))
    c2_qcd_ref = (
        sp.Rational(307, 32)
        + 2 * z2
        + sp.Rational(2, 3) * z2 * ln2
        - sp.Rational(1, 6) * z3
        - nl * (z2 / 3 + sp.Rational(71, 144))
    )
    d7_gbgs = sp.expand(c2_qcd_sub - c2_qcd_ref)

    defects = {
        "t1_koide_all_order_rescaling_identity": 0 if d1 == 0 else 1,
        "t2_koide_exact_uniform_scale_invariance": 0 if d2 == 0 else 1,
        "t3_koide_linear_sensitivity_sum_and_decomp": 0 if (d3_sum == 0 and d3_dec == 0) else 1,
        "t4_koide_sub_unit_elasticity_gap_identity": 0 if d4 == 0 else 1,
        "t5_uv_pairwise_ratio_amplification": 0 if (d5_te == 0 and d5_me == 0 and d5_tm == 0) else 1,
        "t6_qed_two_loop_anomalous_dim_identity": 0 if (d6_g1 == 0 and d6_tot == 0) else 1,
        "t7_gbgs_1990_qcd_color_factor_recovery": 0 if d7_gbgs == 0 else 1,
    }
    return {
        "total_symbolic_defects": sum(defects.values()),
        "defects": defects,
    }


def alpha_inv_form_c_arb(q: arb) -> arb:
    """Solve canonical QOU Form-C cubic A^3 - T0 A^2 - H A + (H h^2 - c2) = 0 in 400-bit flint.arb."""
    qi = arb(1) / q
    h = q - qi
    h2 = h * h
    q9 = (q**9 - qi**9) / h
    q10 = (q**10 - qi**10) / h
    pi_a = arb.pi()
    t_tree = q * q9 * q10
    t0 = t_tree + arb(2) / (arb(3) * pi_a)
    cap_h = (q + qi) / (arb(8) * pi_a)
    delta_b3 = arb(3).zeta() - acb(qi * qi, arb(0)).polylog(3).real
    c2 = cap_h * delta_b3 / (arb(8) * pi_a)
    a = t0 + cap_h / t0
    for _ in range(20):
        f_val = a**3 - t0 * (a**2) - cap_h * a + (cap_h * h2 - c2)
        df_val = arb(3) * (a**2) - arb(2) * t0 * a - cap_h
        a = a - f_val / df_val
    return a


def koide_Q_arb(m1: arb, m2: arb, m3: arb) -> arb:
    s1, s2, s3 = m1.sqrt(), m2.sqrt(), m3.sqrt()
    return (m1 + m2 + m3) / ((s1 + s2 + s3) ** 2)


def koide_Q_mp(m1: mp.mpf, m2: mp.mpf, m3: mp.mpf) -> mp.mpf:
    s1, s2, s3 = mp.sqrt(m1), mp.sqrt(m2), mp.sqrt(m3)
    return (m1 + m2 + m3) / ((s1 + s2 + s3) ** 2)


def koide_rtau_from_rmu_arb(r_mu: arb) -> arb:
    s_mu = r_mu.sqrt()
    disc = arb(3) * (arb(1) + r_mu + arb(4) * s_mu)
    s_tau = arb(2) * (arb(1) + s_mu) + disc.sqrt()
    return s_tau * s_tau


def koide_rtau_from_rmu_mp(r_mu: mp.mpf) -> mp.mpf:
    s_mu = mp.sqrt(r_mu)
    disc = mp.mpf(3) * (mp.mpf(1) + r_mu + mp.mpf(4) * s_mu)
    s_tau = mp.mpf(2) * (mp.mpf(1) + s_mu) + mp.sqrt(disc)
    return s_tau * s_tau


def gbgs_qed_c2_arb(nl_eff: arb) -> arb:
    """Exact 2-loop Gray-Broadhurst-Grafe-Schilcher (1990) Eq. (16) QED coefficient for M / m_bar(M)."""
    z2 = arb(2).zeta()
    z3 = arb(3).zeta()
    ln2 = arb(2).log()
    c_cf2 = -arb(71) / arb(128) + arb(15) / arb(8) * z2 - arb(3) * z2 * ln2 + arb(3) / arb(4) * z3
    c_nh = -arb(143) / arb(96) + z2
    c_nl = -(arb(71) / arb(96) + z2 / arb(2))
    return c_cf2 + c_nh + nl_eff * c_nl


def gbgs_qed_c2_mp(nl_eff: mp.mpf) -> mp.mpf:
    """Independent mpmath evaluation of GBGS (1990) 2-loop QED pole-to-MSbar coefficient."""
    z2 = mp.zeta(2)
    z3 = mp.zeta(3)
    ln2 = mp.log(2)
    c_cf2 = -mp.mpf(71) / 128 + mp.mpf(15) / 8 * z2 - 3 * z2 * ln2 + mp.mpf(3) / 4 * z3
    c_nh = -mp.mpf(143) / 96 + z2
    c_nl = -(mp.mpf(71) / 96 + z2 / 2)
    return c_cf2 + c_nh + nl_eff * c_nl


def run_qed_2loop_arb(
    a0: arb,
    masses: list[arb],
    mu0: arb,
    mu1: arb,
    S2: arb,
    S4: arb,
    nsteps: int,
) -> tuple[arb, list[arb]]:
    """Exact 2-loop QED RGE (Baikov-Chetyrkin-Kuhn 2017) via RK4 in 400-bit flint.arb."""
    t0, t1 = mu0.log(), mu1.log()
    dt = (t1 - t0) / arb(nsteps)
    b0 = S2 / arb(3)
    b1 = S4 / arb(4)
    g0 = arb(3) / arb(4)
    g1 = arb(3) / arb(32) - arb(5) / arb(24) * S2

    def rhs(a_val: arb) -> tuple[arb, arb]:
        a2 = a_val * a_val
        da = arb(2) * (b0 * a2 + b1 * a2 * a_val)
        dlnm = -arb(2) * (g0 * a_val + g1 * a2)
        return da, dlnm

    a = a0
    ln_factor = arb(0)
    half = arb(1) / arb(2)
    sixth = arb(1) / arb(6)
    for _ in range(nsteps):
        k1a, k1m = rhs(a)
        k2a, k2m = rhs(a + dt * half * k1a)
        k3a, k3m = rhs(a + dt * half * k2a)
        k4a, k4m = rhs(a + dt * k3a)
        a = a + dt * sixth * (k1a + arb(2) * k2a + arb(2) * k3a + k4a)
        ln_factor = ln_factor + dt * sixth * (k1m + arb(2) * k2m + arb(2) * k3m + k4m)
    fac = ln_factor.exp()
    return a, [m * fac for m in masses]


def run_qed_2loop_mp(
    a0: mp.mpf,
    masses: list[mp.mpf],
    mu0: mp.mpf,
    mu1: mp.mpf,
    S2: mp.mpf,
    S4: mp.mpf,
    nsteps: int,
) -> tuple[mp.mpf, list[mp.mpf]]:
    """Independent 115-dps mpmath 2-loop QED RGE RK4 integrator."""
    t0, t1 = mp.log(mu0), mp.log(mu1)
    dt = (t1 - t0) / nsteps
    b0 = S2 / 3
    b1 = S4 / 4
    g0 = mp.mpf(3) / 4
    g1 = mp.mpf(3) / 32 - mp.mpf(5) / 24 * S2

    def rhs(a_val: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
        a2 = a_val * a_val
        da = 2 * (b0 * a2 + b1 * a2 * a_val)
        dlnm = -2 * (g0 * a_val + g1 * a2)
        return da, dlnm

    a = a0
    ln_factor = mp.mpf(0)
    for _ in range(nsteps):
        k1a, k1m = rhs(a)
        k2a, k2m = rhs(a + dt * k1a / 2)
        k3a, k3m = rhs(a + dt * k2a / 2)
        k4a, k4m = rhs(a + dt * k3a)
        a = a + dt * (k1a + 2 * k2a + 2 * k3a + k4a) / 6
        ln_factor = ln_factor + dt * (k1m + 2 * k2m + 2 * k3m + k4m) / 6
    fac = mp.exp(ln_factor)
    return a, [m * fac for m in masses]


def run_sm_2loop_arb(
    mu0: arb,
    mu1: arb,
    state0: list[arb],
    nsteps: int,
) -> list[arb]:
    """9-component 2-loop SM gauge+Yukawa+quartic RGE (Machacek-Vaughn 1983/1984, Luo-Xiao 2003) in flint.arb.

    State vector: [g1 (GUT norm), g2, g3, yt, yb, ytau, ymu, ye, lam].
    """
    pi2_16 = arb(16) * (arb.pi() ** 2)
    inv1 = arb(1) / pi2_16
    inv2 = inv1 * inv1
    t0, t1 = mu0.log(), mu1.log()
    dt = (t1 - t0) / arb(nsteps)

    b1 = arb(41) / arb(10)
    b2 = -arb(19) / arb(6)
    b3 = arb(-7)
    B00, B01, B02 = arb(199) / arb(50), arb(27) / arb(10), arb(44) / arb(5)
    B10, B11, B12 = arb(9) / arb(10), arb(35) / arb(6), arb(12)
    B20, B21, B22 = arb(11) / arb(10), arb(9) / arb(2), arb(-26)

    c3_2 = arb(3) / arb(2)
    c9_4 = arb(9) / arb(4)
    c17_20 = arb(17) / arb(20)
    c1_4 = arb(1) / arb(4)
    c17_10 = arb(17) / arb(10)
    c1_2 = arb(1) / arb(2)
    c27_4 = arb(27) / arb(4)
    c17_8 = arb(17) / arb(8)
    c45_8 = arb(45) / arb(8)
    c5_8 = arb(5) / arb(8)
    c15_8 = arb(15) / arb(8)
    c1371_200 = arb(1371) / arb(200)
    c27_20 = arb(27) / arb(20)
    c23_4 = arb(23) / arb(4)
    c387_80 = arb(387) / arb(80)
    c135_16 = arb(135) / arb(16)
    c393_80 = arb(393) / arb(80)
    c225_16 = arb(225) / arb(16)
    c1187_600 = arb(1187) / arb(600)
    c9_20 = arb(9) / arb(20)
    c19_15 = arb(19) / arb(15)
    c237_80 = arb(237) / arb(80)
    c127_600 = arb(127) / arb(600)
    c31_15 = arb(31) / arb(15)
    c27_200 = arb(27) / arb(200)
    c9_20_l = arb(9) / arb(20)
    c9_8 = arb(9) / arb(8)
    c9_5 = arb(9) / arb(5)

    def rhs(s: list[arb]) -> list[arb]:
        g1, g2, g3, yt, yb, ytau, ymu, ye, lam = s
        g1s, g2s, g3s = g1 * g1, g2 * g2, g3 * g3
        yts, ybs, ytaus, ymus, yes = yt * yt, yb * yb, ytau * ytau, ymu * ymu, ye * ye
        T = arb(3) * yts + arb(3) * ybs + ytaus + ymus + yes

        dg1 = (g1 * g1s) * (
            b1 * inv1
            + (B00 * g1s + B01 * g2s + B02 * g3s - c17_10 * yts - c1_2 * ybs - c3_2 * ytaus) * inv2
        )
        dg2 = (g2 * g2s) * (
            b2 * inv1
            + (B10 * g1s + B11 * g2s + B12 * g3s - c3_2 * yts - c3_2 * ybs - c1_2 * ytaus) * inv2
        )
        dg3 = (g3 * g3s) * (
            b3 * inv1
            + (B20 * g1s + B21 * g2s + B22 * g3s - arb(2) * yts - arb(2) * ybs) * inv2
        )

        # 1-loop + 2-loop Yukawas (Luo & Xiao PRL 90 (2003) 011601)
        dyt = yt * (
            (c3_2 * yts - c3_2 * ybs + T - c17_20 * g1s - c9_4 * g2s - arb(8) * g3s) * inv1
            + (
                c3_2 * yts * yts
                - c9_4 * yts * T
                - arb(6) * lam * yts
                + arb(6) * lam * lam
                + (c393_80 * g1s + c225_16 * g2s + arb(36) * g3s) * yts
                + c1187_600 * g1s * g1s
                - c9_20 * g1s * g2s
                + c19_15 * g1s * g3s
                - c23_4 * g2s * g2s
                + arb(9) * g2s * g3s
                - arb(108) * g3s * g3s
            )
            * inv2
        )
        dyb = yb * (
            (c3_2 * ybs - c3_2 * yts + T - c1_4 * g1s - c9_4 * g2s - arb(8) * g3s) * inv1
            + (
                c3_2 * ybs * ybs
                - c9_4 * ybs * T
                - arb(6) * lam * ybs
                + arb(6) * lam * lam
                + (c237_80 * g1s + c225_16 * g2s + arb(36) * g3s) * ybs
                - c127_600 * g1s * g1s
                - c27_20 * g1s * g2s
                + c31_15 * g1s * g3s
                - c23_4 * g2s * g2s
                + arb(9) * g2s * g3s
                - arb(108) * g3s * g3s
            )
            * inv2
        )

        univ_l1 = T - c9_4 * g1s - c9_4 * g2s
        chi4_l = (
            -c27_4 * (yts * yts + ybs * ybs)
            + c3_2 * yts * ybs
            - c9_4 * ytaus * ytaus
            + (c17_8 * g1s + c45_8 * g2s + arb(20) * g3s) * yts
            + (c5_8 * g1s + c45_8 * g2s + arb(20) * g3s) * ybs
            + (c15_8 * g1s + c15_8 * g2s) * ytaus
            + c1371_200 * g1s * g1s
            + c27_20 * g1s * g2s
            - c23_4 * g2s * g2s
            + arb(6) * lam * lam
        )

        def nonuniv_l2(yls: arb) -> arb:
            return c3_2 * yls * yls - c9_4 * yls * T - arb(6) * lam * yls + (c387_80 * g1s + c135_16 * g2s) * yls

        dytau = ytau * ((univ_l1 + c3_2 * ytaus) * inv1 + (chi4_l + nonuniv_l2(ytaus)) * inv2)
        dymu = ymu * ((univ_l1 + c3_2 * ymus) * inv1 + (chi4_l + nonuniv_l2(ymus)) * inv2)
        dye = ye * ((univ_l1 + c3_2 * yes) * inv1 + (chi4_l + nonuniv_l2(yes)) * inv2)

        # 1-loop Higgs quartic beta (enters lepton RGE only at 2-loop via 6 lam^2 - 6 lam y_l^2)
        dlam = (
            arb(24) * lam * lam
            + arb(4) * lam * T
            - arb(2) * (arb(3) * yts * yts + arb(3) * ybs * ybs + ytaus * ytaus)
            - lam * (c9_5 * g1s + arb(9) * g2s)
            + c27_200 * g1s * g1s
            + c9_20_l * g1s * g2s
            + c9_8 * g2s * g2s
        ) * inv1
        return [dg1, dg2, dg3, dyt, dyb, dytau, dymu, dye, dlam]

    y = list(state0)
    half = arb(1) / arb(2)
    sixth = arb(1) / arb(6)
    for _ in range(nsteps):
        k1 = rhs(y)
        k2 = rhs([y[i] + dt * half * k1[i] for i in range(9)])
        k3 = rhs([y[i] + dt * half * k2[i] for i in range(9)])
        k4 = rhs([y[i] + dt * k3[i] for i in range(9)])
        y = [y[i] + dt * sixth * (k1[i] + arb(2) * k2[i] + arb(2) * k3[i] + k4[i]) for i in range(9)]
    return y


def run_sm_2loop_mp(
    mu0: mp.mpf,
    mu1: mp.mpf,
    state0: list[mp.mpf],
    nsteps: int,
) -> list[mp.mpf]:
    """Independent 115-dps mpmath 9-component 2-loop SM RGE RK4 integrator."""
    pi2_16 = 16 * mp.pi**2
    inv1 = mp.mpf(1) / pi2_16
    inv2 = inv1 * inv1
    t0, t1 = mp.log(mu0), mp.log(mu1)
    dt = (t1 - t0) / nsteps

    b1 = mp.mpf(41) / 10
    b2 = -mp.mpf(19) / 6
    b3 = mp.mpf(-7)
    B00, B01, B02 = mp.mpf(199) / 50, mp.mpf(27) / 10, mp.mpf(44) / 5
    B10, B11, B12 = mp.mpf(9) / 10, mp.mpf(35) / 6, mp.mpf(12)
    B20, B21, B22 = mp.mpf(11) / 10, mp.mpf(9) / 2, mp.mpf(-26)

    def rhs(s: list[mp.mpf]) -> list[mp.mpf]:
        g1, g2, g3, yt, yb, ytau, ymu, ye, lam = s
        g1s, g2s, g3s = g1 * g1, g2 * g2, g3 * g3
        yts, ybs, ytaus, ymus, yes = yt * yt, yb * yb, ytau * ytau, ymu * ymu, ye * ye
        T = 3 * yts + 3 * ybs + ytaus + ymus + yes

        dg1 = (g1 * g1s) * (
            b1 * inv1 + (B00 * g1s + B01 * g2s + B02 * g3s - mp.mpf(17) / 10 * yts - mp.mpf(1) / 2 * ybs - mp.mpf(3) / 2 * ytaus) * inv2
        )
        dg2 = (g2 * g2s) * (
            b2 * inv1 + (B10 * g1s + B11 * g2s + B12 * g3s - mp.mpf(3) / 2 * yts - mp.mpf(3) / 2 * ybs - mp.mpf(1) / 2 * ytaus) * inv2
        )
        dg3 = (g3 * g3s) * (b3 * inv1 + (B20 * g1s + B21 * g2s + B22 * g3s - 2 * yts - 2 * ybs) * inv2)
        dyt = yt * (
            (mp.mpf(3) / 2 * yts - mp.mpf(3) / 2 * ybs + T - mp.mpf(17) / 20 * g1s - mp.mpf(9) / 4 * g2s - 8 * g3s) * inv1
            + (
                mp.mpf(3) / 2 * yts * yts
                - mp.mpf(9) / 4 * yts * T
                - 6 * lam * yts
                + 6 * lam * lam
                + (mp.mpf(393) / 80 * g1s + mp.mpf(225) / 16 * g2s + 36 * g3s) * yts
                + mp.mpf(1187) / 600 * g1s * g1s
                - mp.mpf(9) / 20 * g1s * g2s
                + mp.mpf(19) / 15 * g1s * g3s
                - mp.mpf(23) / 4 * g2s * g2s
                + 9 * g2s * g3s
                - 108 * g3s * g3s
            )
            * inv2
        )
        dyb = yb * (
            (mp.mpf(3) / 2 * ybs - mp.mpf(3) / 2 * yts + T - mp.mpf(1) / 4 * g1s - mp.mpf(9) / 4 * g2s - 8 * g3s) * inv1
            + (
                mp.mpf(3) / 2 * ybs * ybs
                - mp.mpf(9) / 4 * ybs * T
                - 6 * lam * ybs
                + 6 * lam * lam
                + (mp.mpf(237) / 80 * g1s + mp.mpf(225) / 16 * g2s + 36 * g3s) * ybs
                - mp.mpf(127) / 600 * g1s * g1s
                - mp.mpf(27) / 20 * g1s * g2s
                + mp.mpf(31) / 15 * g1s * g3s
                - mp.mpf(23) / 4 * g2s * g2s
                + 9 * g2s * g3s
                - 108 * g3s * g3s
            )
            * inv2
        )
        univ_l1 = T - mp.mpf(9) / 4 * g1s - mp.mpf(9) / 4 * g2s
        chi4_l = (
            -mp.mpf(27) / 4 * (yts * yts + ybs * ybs)
            + mp.mpf(3) / 2 * yts * ybs
            - mp.mpf(9) / 4 * ytaus * ytaus
            + (mp.mpf(17) / 8 * g1s + mp.mpf(45) / 8 * g2s + 20 * g3s) * yts
            + (mp.mpf(5) / 8 * g1s + mp.mpf(45) / 8 * g2s + 20 * g3s) * ybs
            + (mp.mpf(15) / 8 * g1s + mp.mpf(15) / 8 * g2s) * ytaus
            + mp.mpf(1371) / 200 * g1s * g1s
            + mp.mpf(27) / 20 * g1s * g2s
            - mp.mpf(23) / 4 * g2s * g2s
            + 6 * lam * lam
        )

        def nonuniv_l2(yls: mp.mpf) -> mp.mpf:
            return mp.mpf(3) / 2 * yls * yls - mp.mpf(9) / 4 * yls * T - 6 * lam * yls + (mp.mpf(387) / 80 * g1s + mp.mpf(135) / 16 * g2s) * yls

        dytau = ytau * ((univ_l1 + mp.mpf(3) / 2 * ytaus) * inv1 + (chi4_l + nonuniv_l2(ytaus)) * inv2)
        dymu = ymu * ((univ_l1 + mp.mpf(3) / 2 * ymus) * inv1 + (chi4_l + nonuniv_l2(ymus)) * inv2)
        dye = ye * ((univ_l1 + mp.mpf(3) / 2 * yes) * inv1 + (chi4_l + nonuniv_l2(yes)) * inv2)
        dlam = (
            24 * lam * lam
            + 4 * lam * T
            - 2 * (3 * yts * yts + 3 * ybs * ybs + ytaus * ytaus)
            - lam * (mp.mpf(9) / 5 * g1s + 9 * g2s)
            + mp.mpf(27) / 200 * g1s * g1s
            + mp.mpf(9) / 20 * g1s * g2s
            + mp.mpf(9) / 8 * g2s * g2s
        ) * inv1
        return [dg1, dg2, dg3, dyt, dyb, dytau, dymu, dye, dlam]

    y = list(state0)
    for _ in range(nsteps):
        k1 = rhs(y)
        k2 = rhs([y[i] + dt * k1[i] / 2 for i in range(9)])
        k3 = rhs([y[i] + dt * k2[i] / 2 for i in range(9)])
        k4 = rhs([y[i] + dt * k3[i] for i in range(9)])
        y = [y[i] + dt * (k1[i] + 2 * k2[i] + 2 * k3[i] + k4[i]) / 6 for i in range(9)]
    return y


def run_full_lepton_tower_arb(
    me_pole: arb,
    mmu_pole: arb,
    mtau_pole: arb,
    a0: arb,
    mu_had: arb,
    m_c: arb,
    m_b: arb,
    M_Z: arb,
    M_4C: arb,
    M_R: arb,
    M_U: arb,
    v_weak: arb,
    inv_aem_MZ: arb,
    s2w_MZ: arb,
    alpha_s_MZ: arb,
    y_t_MZ: arb,
    lam_MZ: arb,
    n_qed: int = 80,
    n_sm: int = 120,
) -> dict[str, Any]:
    """Run (m_e, m_mu, m_tau) from pole -> m_tau -> M_Z (2L QED) -> M_4C -> M_R -> M_U (2L SM)."""
    pi_a = arb.pi()
    c2_0 = gbgs_qed_c2_arb(arb(0))
    c2_1 = gbgs_qed_c2_arb(arb(1))
    c2_tau = gbgs_qed_c2_arb(arb(16) / arb(3))

    # 1. Convert e pole -> MSbar at mu = m_e, run to m_mu (active: e; S2=1, S4=1)
    me_at_me = me_pole / (arb(1) + a0 + c2_0 * a0 * a0)
    a_mu, [me_at_mu] = run_qed_2loop_arb(a0, [me_at_me], me_pole, mmu_pole, arb(1), arb(1), n_qed)
    # 2. Convert mu pole -> MSbar at mu = m_mu, run (e, mu) to mu_had (active: e, mu; S2=2, S4=2)
    mmu_at_mu = mmu_pole / (arb(1) + a_mu + c2_1 * a_mu * a_mu)
    a_had, [me_had, mmu_had] = run_qed_2loop_arb(
        a_mu, [me_at_mu, mmu_at_mu], mmu_pole, mu_had, arb(2), arb(2), n_qed
    )
    # 3. Run mu_had -> m_c (active: e, mu, u, d, s; S2=4, S4=8/3)
    a_c, [me_c, mmu_c] = run_qed_2loop_arb(
        a_had, [me_had, mmu_had], mu_had, m_c, arb(4), arb(8) / arb(3), n_qed
    )
    # 4. Run m_c -> m_tau (active: e, mu, u, d, s, c; S2=16/3, S4=88/27)
    a_tau, [me_tau, mmu_tau] = run_qed_2loop_arb(
        a_c, [me_c, mmu_c], m_c, mtau_pole, arb(16) / arb(3), arb(88) / arb(27), n_qed
    )
    # Convert tau pole -> MSbar at mu = m_tau (N_l = 16/3)
    mtau_tau = mtau_pole / (arb(1) + a_tau + c2_tau * a_tau * a_tau)
    # 5. Run m_tau -> m_b (active: e, mu, tau, u, d, s, c; S2=19/3, S4=115/27)
    a_b, [me_b, mmu_b, mtau_b] = run_qed_2loop_arb(
        a_tau, [me_tau, mmu_tau, mtau_tau], mtau_pole, m_b, arb(19) / arb(3), arb(115) / arb(27), n_qed
    )
    # 6. Run m_b -> M_Z (active: e, mu, tau, u, d, s, c, b; S2=20/3, S4=116/27)
    a_MZ, [me_MZ, mmu_MZ, mtau_MZ] = run_qed_2loop_arb(
        a_b, [me_b, mmu_b, mtau_b], m_b, M_Z, arb(20) / arb(3), arb(116) / arb(27), n_qed
    )

    # 7. Match to SM Yukawas at M_Z and run 2-loop SM RGEs through M_4C -> M_R -> M_U
    # Masses are in MeV; convert to GeV (1e-3) for y_f = sqrt(2) m_f / v_weak
    sqrt2 = arb(2).sqrt()
    c2w_MZ = arb(1) - s2w_MZ
    g1_MZ = (arb(5) / arb(3) * arb(4) * pi_a / (inv_aem_MZ * c2w_MZ)).sqrt()
    g2_MZ = (arb(4) * pi_a / (inv_aem_MZ * s2w_MZ)).sqrt()
    g3_MZ = (arb(4) * pi_a * alpha_s_MZ).sqrt()
    # Bottom mass at M_Z (approx running from m_b -> M_Z via QCD 1-loop scale factor; enters lepton RGE universally only!)
    yb_MZ = sqrt2 * (m_b * arb("0.001") * arb("0.70")) / v_weak
    ytau_MZ = sqrt2 * (mtau_MZ * arb("0.001")) / v_weak
    ymu_MZ = sqrt2 * (mmu_MZ * arb("0.001")) / v_weak
    ye_MZ = sqrt2 * (me_MZ * arb("0.001")) / v_weak

    st_MZ = [g1_MZ, g2_MZ, g3_MZ, y_t_MZ, yb_MZ, ytau_MZ, ymu_MZ, ye_MZ, lam_MZ]
    st_4C = run_sm_2loop_arb(M_Z, M_4C, st_MZ, n_sm)
    st_R = run_sm_2loop_arb(M_4C, M_R, st_4C, n_sm)
    st_U = run_sm_2loop_arb(M_R, M_U, st_R, n_sm)

    # Effective running masses m_f(mu) = y_f(mu) * v_weak / sqrt(2) (in MeV) above M_Z
    def eff_masses(st: list[arb]) -> tuple[arb, arb, arb]:
        scale_mev = v_weak * arb(1000) / sqrt2
        return st[7] * scale_mev, st[6] * scale_mev, st[5] * scale_mev

    me_4C, mmu_4C, mtau_4C = eff_masses(st_4C)
    me_R, mmu_R, mtau_R = eff_masses(st_R)
    me_U, mmu_U, mtau_U = eff_masses(st_U)

    return {
        "pole": (me_pole, mmu_pole, mtau_pole),
        "m_tau": (me_tau, mmu_tau, mtau_tau),
        "M_Z": (me_MZ, mmu_MZ, mtau_MZ),
        "M_4C": (me_4C, mmu_4C, mtau_4C),
        "M_R": (me_R, mmu_R, mtau_R),
        "M_U_1110": (me_U, mmu_U, mtau_U),
        "inv_alpha_QED_at_m_tau": arb(1) / (a_tau * pi_a),
        "inv_alpha_QED_at_M_Z": arb(1) / (a_MZ * pi_a),
    }


def run_full_lepton_tower_mp(
    me_pole: mp.mpf,
    mmu_pole: mp.mpf,
    mtau_pole: mp.mpf,
    a0: mp.mpf,
    mu_had: mp.mpf,
    m_c: mp.mpf,
    m_b: mp.mpf,
    M_Z: mp.mpf,
    M_4C: mp.mpf,
    M_R: mp.mpf,
    M_U: mp.mpf,
    v_weak: mp.mpf,
    inv_aem_MZ: mp.mpf,
    s2w_MZ: mp.mpf,
    alpha_s_MZ: mp.mpf,
    y_t_MZ: mp.mpf,
    lam_MZ: mp.mpf,
    n_qed: int = 80,
    n_sm: int = 120,
) -> dict[str, tuple[mp.mpf, mp.mpf, mp.mpf]]:
    """Independent 115-dps mpmath cross-check of the full 6-scale lepton running tower."""
    c2_0 = gbgs_qed_c2_mp(mp.mpf(0))
    c2_1 = gbgs_qed_c2_mp(mp.mpf(1))
    c2_tau = gbgs_qed_c2_mp(mp.mpf(16) / 3)

    me_at_me = me_pole / (1 + a0 + c2_0 * a0 * a0)
    a_mu, [me_at_mu] = run_qed_2loop_mp(a0, [me_at_me], me_pole, mmu_pole, mp.mpf(1), mp.mpf(1), n_qed)
    mmu_at_mu = mmu_pole / (1 + a_mu + c2_1 * a_mu * a_mu)
    a_had, [me_had, mmu_had] = run_qed_2loop_mp(
        a_mu, [me_at_mu, mmu_at_mu], mmu_pole, mu_had, mp.mpf(2), mp.mpf(2), n_qed
    )
    a_c, [me_c, mmu_c] = run_qed_2loop_mp(
        a_had, [me_had, mmu_had], mu_had, m_c, mp.mpf(4), mp.mpf(8) / 3, n_qed
    )
    a_tau, [me_tau, mmu_tau] = run_qed_2loop_mp(
        a_c, [me_c, mmu_c], m_c, mtau_pole, mp.mpf(16) / 3, mp.mpf(88) / 27, n_qed
    )
    mtau_tau = mtau_pole / (1 + a_tau + c2_tau * a_tau * a_tau)
    a_b, [me_b, mmu_b, mtau_b] = run_qed_2loop_mp(
        a_tau, [me_tau, mmu_tau, mtau_tau], mtau_pole, m_b, mp.mpf(19) / 3, mp.mpf(115) / 27, n_qed
    )
    _, [me_MZ, mmu_MZ, mtau_MZ] = run_qed_2loop_mp(
        a_b, [me_b, mmu_b, mtau_b], m_b, M_Z, mp.mpf(20) / 3, mp.mpf(116) / 27, n_qed
    )

    sqrt2 = mp.sqrt(2)
    c2w_MZ = 1 - s2w_MZ
    g1_MZ = mp.sqrt(mp.mpf(5) / 3 * 4 * mp.pi / (inv_aem_MZ * c2w_MZ))
    g2_MZ = mp.sqrt(4 * mp.pi / (inv_aem_MZ * s2w_MZ))
    g3_MZ = mp.sqrt(4 * mp.pi * alpha_s_MZ)
    yb_MZ = sqrt2 * (m_b * mp.mpf("0.001") * mp.mpf("0.70")) / v_weak
    ytau_MZ = sqrt2 * (mtau_MZ * mp.mpf("0.001")) / v_weak
    ymu_MZ = sqrt2 * (mmu_MZ * mp.mpf("0.001")) / v_weak
    ye_MZ = sqrt2 * (me_MZ * mp.mpf("0.001")) / v_weak

    st_MZ = [g1_MZ, g2_MZ, g3_MZ, y_t_MZ, yb_MZ, ytau_MZ, ymu_MZ, ye_MZ, lam_MZ]
    st_4C = run_sm_2loop_mp(M_Z, M_4C, st_MZ, n_sm)
    st_R = run_sm_2loop_mp(M_4C, M_R, st_4C, n_sm)
    st_U = run_sm_2loop_mp(M_R, M_U, st_R, n_sm)

    def eff_masses(st: list[mp.mpf]) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
        scale_mev = v_weak * 1000 / sqrt2
        return st[7] * scale_mev, st[6] * scale_mev, st[5] * scale_mev

    return {
        "pole": (me_pole, mmu_pole, mtau_pole),
        "m_tau": (me_tau, mmu_tau, mtau_tau),
        "M_Z": (me_MZ, mmu_MZ, mtau_MZ),
        "M_4C": eff_masses(st_4C),
        "M_R": eff_masses(st_R),
        "M_U_1110": eff_masses(st_U),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="N5 Koide Scale & 2-Loop QED/EW Running Audit Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness JSON")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)

    # 1. Exact SymPy Stage-T2 audit
    sym = run_sympy_stage_t2_audit()

    # 2. Load pure-QOU upstream scales (read-only; zero experimental inputs)
    h_w = _load_witness_data("computations/standard_model/higgs-quartic-plancherel-rg.witness.json")
    hq_w = _load_witness_data("computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json")
    f26_w = _load_witness_data("computations/standard_model/f2-f6-bring-ceiling-and-doublet-seesaw.witness.json")

    cal = h_w["calibration_and_electroweak_scales"]
    hq_hier = hq_w["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]
    cell_1110 = f26_w["f6_custodial_cell_comparison"]["cells"]["custodial_1110_fundamental_doublet"]

    with mp.workdps(WORK_DPS):
        # Proton-pinned q_0 at full 115 dps
        q0_mp = q_at(WORK_DPS)
        q0_a = arb(mp.nstr(q0_mp, WORK_DPS + 2))
        qi0_a = arb(1) / q0_a
        h0_a = q0_a - qi0_a
        hbar_q0_a = arb(1) - qi0_a
        q3_a = q0_a**2 + arb(1) + qi0_a**2
        pi_a = arb.pi()
        z6 = acb(arb(1) / arb(2), arb(3).sqrt() / arb(2))
        vol41_a = arb(2) * z6.polylog(2).imag

        # Pure-QOU pole mass ratios (dimensionless, in units of m_e = 1, and in MeV via CAL-1 m_e)
        r_mu_qou_a = vol41_a / (hbar_q0_a * hbar_q0_a)
        r_tau_qou_a = koide_rtau_from_rmu_arb(r_mu_qou_a)
        # Pure-QOU proton mass ratio (for pure-QOU hadronic onset mu_had = m_p / 3)
        z_markov = (q0_a**3) / (q0_a**2 + arb(1))
        trm_bor = arb(1) + (h0_a**4) * (z_markov**2 - h0_a * z_markov - arb(1))
        p_inv2 = qi0_a * qi0_a
        f_bor = abs(trm_bor) * (arb(1) + p_inv2) * (arb(1) + p_inv2 + p_inv2 * p_inv2)
        r_p_qou_a = arb(2) * r_mu_qou_a * f_bor - arb(12)

        # Pure-QOU Form-C fine-structure constant at q^2 = 0
        inv_alpha0_qou_a = alpha_inv_form_c_arb(q0_a)
        a0_qou_a = arb(1) / (inv_alpha0_qou_a * pi_a)

        # CAL-1 electron mass scale anchor (converts dimensionless QOU ratios to MeV; Koide Q and ratios are invariant!)
        me_cal1_MeV_a = arb("0.51099895069")
        mmu_qou_MeV_a = me_cal1_MeV_a * r_mu_qou_a
        mtau_qou_MeV_a = me_cal1_MeV_a * r_tau_qou_a
        mu_had_qou_MeV_a = me_cal1_MeV_a * (r_p_qou_a / arb(3))

        # Pure-QOU thresholds & UV scales (in MeV for QED tower, GeV for SM RGEs; ratios are unit-invariant!)
        m_c_qou_MeV_a = arb(hq_hier["charm_k7_F11"]["m_msbar_gev_85dps"]) * arb(1000)
        m_b_qou_MeV_a = arb(hq_hier["bottom_k7"]["m_msbar_gev_85dps"]) * arb(1000)
        M_Z_qou_GeV_a = arb(cal["M_Z_q0_GeV_85dps"])
        M_Z_qou_MeV_a = M_Z_qou_GeV_a * arb(1000)
        v_weak_qou_GeV_a = arb(cal["v_weak_q0_GeV_85dps"])
        inv_aem_MZ_qou_a = arb(cal["inv_alpha_EM_MZ_q0_85dps"])
        s2w_MZ_qou_a = arb(cal["sin2_theta_W_MSbar_MZ_q0_85dps"])
        alpha_s_MZ_qou_a = arb(cal["alpha_s_MZ_pure_q0_2loop_85dps"])
        y_t_qou_a = arb(cal["y_t_MSbar_at_Mt_85dps"])
        lam_Pl_qou_a = (q3_a * q3_a) / arb(72)

        s_step_a = q0_a * q0_a - arb(1)
        M_4C_qou_GeV_a = M_Z_qou_GeV_a * (s_step_a ** (-7))
        M_R_qou_GeV_a = M_Z_qou_GeV_a * (s_step_a ** (-14))
        M_U_qou_GeV_a = arb(10) ** arb(cell_1110["log10_MU_GeV_85dps"])

        # 3. Run Pure-QOU 6-Scale Tower in FLINT (N=80/120 and step-doubled N=160/240 for RK4 error cert!)
        tower_qou_a = run_full_lepton_tower_arb(
            me_cal1_MeV_a,
            mmu_qou_MeV_a,
            mtau_qou_MeV_a,
            a0_qou_a,
            mu_had_qou_MeV_a,
            m_c_qou_MeV_a,
            m_b_qou_MeV_a,
            M_Z_qou_MeV_a,
            M_4C_qou_GeV_a * arb(1000),
            M_R_qou_GeV_a * arb(1000),
            M_U_qou_GeV_a * arb(1000),
            v_weak_qou_GeV_a,
            inv_aem_MZ_qou_a,
            s2w_MZ_qou_a,
            alpha_s_MZ_qou_a,
            y_t_qou_a,
            lam_Pl_qou_a,
            n_qed=80,
            n_sm=120,
        )
        tower_qou_2x_a = run_full_lepton_tower_arb(
            me_cal1_MeV_a,
            mmu_qou_MeV_a,
            mtau_qou_MeV_a,
            a0_qou_a,
            mu_had_qou_MeV_a,
            m_c_qou_MeV_a,
            m_b_qou_MeV_a,
            M_Z_qou_MeV_a,
            M_4C_qou_GeV_a * arb(1000),
            M_R_qou_GeV_a * arb(1000),
            M_U_qou_GeV_a * arb(1000),
            v_weak_qou_GeV_a,
            inv_aem_MZ_qou_a,
            s2w_MZ_qou_a,
            alpha_s_MZ_qou_a,
            y_t_qou_a,
            lam_Pl_qou_a,
            n_qed=160,
            n_sm=240,
        )

        # Independent 115-dps mpmath run of the exact same Pure-QOU 6-Scale Tower
        q0_inv_mp = mp.mpf(1) / q0_mp
        hb_mp = mp.mpf(1) - q0_inv_mp
        vol41_mp = mp.mpf(2) * mp.clsin(2, mp.pi / 3)
        r_mu_qou_mp = vol41_mp / (hb_mp * hb_mp)
        r_tau_qou_mp = koide_rtau_from_rmu_mp(r_mu_qou_mp)
        me_cal1_mp = mp.mpf("0.51099895069")
        tower_qou_mp = run_full_lepton_tower_mp(
            me_cal1_mp,
            me_cal1_mp * r_mu_qou_mp,
            me_cal1_mp * r_tau_qou_mp,
            mp.mpf(fmt_arb(a0_qou_a, WORK_DPS)),
            mp.mpf(fmt_arb(mu_had_qou_MeV_a, WORK_DPS)),
            mp.mpf(hq_hier["charm_k7_F11"]["m_msbar_gev_85dps"]) * 1000,
            mp.mpf(hq_hier["bottom_k7"]["m_msbar_gev_85dps"]) * 1000,
            mp.mpf(cal["M_Z_q0_GeV_85dps"]) * 1000,
            mp.mpf(fmt_arb(M_4C_qou_GeV_a, WORK_DPS)) * 1000,
            mp.mpf(fmt_arb(M_R_qou_GeV_a, WORK_DPS)) * 1000,
            mp.mpf(fmt_arb(M_U_qou_GeV_a, WORK_DPS)) * 1000,
            mp.mpf(cal["v_weak_q0_GeV_85dps"]),
            mp.mpf(cal["inv_alpha_EM_MZ_q0_85dps"]),
            mp.mpf(cal["sin2_theta_W_MSbar_MZ_q0_85dps"]),
            mp.mpf(cal["alpha_s_MZ_pure_q0_2loop_85dps"]),
            mp.mpf(cal["y_t_MSbar_at_Mt_85dps"]),
            mp.mpf(fmt_arb(lam_Pl_qou_a, WORK_DPS)),
            n_qed=80,
            n_sm=120,
        )

        # 4. Compute exact scale table, RK4 step-doubling error, and FLINT vs mpmath agreement
        two3_a = arb(2) / arb(3)
        scales_order = ["pole", "m_tau", "M_Z", "M_4C", "M_R", "M_U_1110"]
        scale_GeV_map = {
            "pole": arb(0),
            "m_tau": mtau_qou_MeV_a * arb("0.001"),
            "M_Z": M_Z_qou_GeV_a,
            "M_4C": M_4C_qou_GeV_a,
            "M_R": M_R_qou_GeV_a,
            "M_U_1110": M_U_qou_GeV_a,
        }

        max_rk4_rel_err = arb(0)
        max_flint_mp_rel_diff = mp.mpf(0)
        scale_table_qou: dict[str, Any] = {}
        Q_vals_qou: dict[str, arb] = {}

        # Also verify exact all-order Lean Theorem 1 margin at every UV scale!
        se_p = arb(1)
        sm_p = r_mu_qou_a.sqrt()
        st_p = r_tau_qou_a.sqrt()
        max_all_order_id_res = arb(0)

        for sc in scales_order:
            me_s, mmu_s, mtau_s = tower_qou_a[sc]
            me_2x, mmu_2x, mtau_2x = tower_qou_2x_a[sc]
            me_m, mmu_m, mtau_m = tower_qou_mp[sc]

            Q_s = koide_Q_arb(me_s, mmu_s, mtau_s)
            Q_2x = koide_Q_arb(me_2x, mmu_2x, mtau_2x)
            Q_m = koide_Q_mp(me_m, mmu_m, mtau_m)
            Q_vals_qou[sc] = Q_s

            rk4_err = abs(Q_s - Q_2x) / Q_s
            if rk4_err > max_rk4_rel_err:
                max_rk4_rel_err = rk4_err
            fm_err = abs(mp.mpf(fmt_arb(Q_s, WORK_DPS)) - Q_m) / Q_m
            if fm_err > max_flint_mp_rel_diff:
                max_flint_mp_rel_diff = fm_err

            # Check Lean Theorem 1 all-order identity with c_i = sqrt(m_i(sc) / m_i(pole))
            ce_s = (me_s / me_cal1_MeV_a).sqrt()
            cm_s = (mmu_s / mmu_qou_MeV_a).sqrt()
            ct_s = (mtau_s / mtau_qou_MeV_a).sqrt()
            de_s = cm_s - ce_s
            dt_s = ct_s - cm_s
            lhs_def = arb(3) * ((ce_s * se_p) ** 2 + (cm_s * sm_p) ** 2 + (ct_s * st_p) ** 2) - arb(2) * (
                ce_s * se_p + cm_s * sm_p + ct_s * st_p
            ) ** 2
            margin_s = (
                arb(2) * cm_s * dt_s * st_p * (st_p - arb(2) * se_p - arb(2) * sm_p)
                + arb(2) * cm_s * de_s * se_p * (arb(2) * sm_p + arb(2) * st_p - se_p)
                + (dt_s * st_p) ** 2
                + arb(4) * dt_s * de_s * se_p * st_p
                + (de_s * se_p) ** 2
            )
            id_res = abs(lhs_def - margin_s) / (st_p**2)
            if id_res > max_all_order_id_res:
                max_all_order_id_res = id_res

            # Implied pole tau mass if Q(sc) = 2/3 were imposed at scale sc instead of pole!
            # Given c_e, c_mu, c_tau: imposing Q(c_e s_e, c_mu s_mu, c_tau s_tau_imp) = 2/3
            # sets (c_tau s_tau_imp) / (c_e s_e) = sqrt(koide_rtau_from_rmu((c_mu/c_e)^2 * r_mu))
            rmu_uv = mmu_s / me_s
            rtau_uv = mtau_s / me_s
            rtau_uv_if_koide = koide_rtau_from_rmu_arb(rmu_uv)
            rtau_pole_from_uv_koide = rtau_uv_if_koide * (ce_s / ct_s) ** 2
            mtau_pole_from_uv_koide_MeV = me_cal1_MeV_a * rtau_pole_from_uv_koide

            dQ_abs = Q_s - two3_a
            dQ_rel_ppm = dQ_abs / two3_a * arb("1e6")

            scale_table_qou[sc] = {
                "scale_GeV_85dps": fmt_arb(scale_GeV_map[sc]),
                "c_e_sqrt_ratio_85dps": fmt_arb(ce_s),
                "c_mu_sqrt_ratio_85dps": fmt_arb(cm_s),
                "c_tau_sqrt_ratio_85dps": fmt_arb(ct_s),
                "m_mu_over_m_e_85dps": fmt_arb(rmu_uv),
                "m_tau_over_m_e_85dps": fmt_arb(rtau_uv),
                "m_tau_over_m_mu_85dps": fmt_arb(mtau_s / mmu_s),
                "m_tau_over_m_e_enhancement_vs_pole_pct": fmt_arb((rtau_uv / r_tau_qou_a - arb(1)) * arb(100), SHORT_DPS),
                "m_mu_over_m_e_enhancement_vs_pole_pct": fmt_arb((rmu_uv / r_mu_qou_a - arb(1)) * arb(100), SHORT_DPS),
                "m_tau_over_m_mu_enhancement_vs_pole_pct": fmt_arb(
                    ((mtau_s / mmu_s) / (r_tau_qou_a / r_mu_qou_a) - arb(1)) * arb(100), SHORT_DPS
                ),
                "Q_koide_85dps": fmt_arb(Q_s),
                "dQ_abs_minus_two_thirds_85dps": fmt_arb(dQ_abs),
                "dQ_rel_ppm": fmt_arb(dQ_rel_ppm, SHORT_DPS),
                "implied_pole_m_tau_if_UV_koide_MeV_85dps": fmt_arb(mtau_pole_from_uv_koide_MeV),
                "implied_pole_m_tau_shift_MeV": fmt_arb(mtau_pole_from_uv_koide_MeV - mtau_qou_MeV_a, SHORT_DPS),
                "implied_pole_m_tau_shift_pct": fmt_arb(
                    (mtau_pole_from_uv_koide_MeV / mtau_qou_MeV_a - arb(1)) * arb(100), SHORT_DPS
                ),
            }

        # Verify strict monotone upward drift: pole < m_tau == M_Z < M_4C < M_R < M_U
        strict_monotone_upward_ok = bool(
            abs(Q_vals_qou["pole"] - two3_a) < arb(10) ** (-100)
            and Q_vals_qou["pole"] < Q_vals_qou["m_tau"]
            and abs(Q_vals_qou["M_Z"] - Q_vals_qou["m_tau"]) < arb(10) ** (-100)
            and Q_vals_qou["M_Z"] < Q_vals_qou["M_4C"]
            and Q_vals_qou["M_4C"] < Q_vals_qou["M_R"]
            and Q_vals_qou["M_R"] < Q_vals_qou["M_U_1110"]
        )

        # 5. Fixed-alpha(0) 1-loop linearized QED vs full 2-loop QED vs full 2-loop QED+SM breakdown
        S_qou = se_p + sm_p + st_p
        We_q = se_p * (arb(3) * se_p - arb(2) * S_qou)
        Wm_q = sm_p * (arb(3) * sm_p - arb(2) * S_qou)
        Wt_q = st_p * (arb(3) * st_p - arb(2) * S_qou)
        weight_sum_res = abs(We_q + Wm_q + Wt_q) / (S_qou * S_qou)
        weights_sign_triple_ok = bool(We_q < arb(0) and Wm_q < arb(0) and Wt_q > arb(0))

        # 1-loop fixed-alpha(0): dQ_1L = (3 a_0 / 2) * (sum_i W_i ln(m_i)) / (3 S^2) = (a_0 / (2 S^2)) * (Wm ln r_mu + Wt ln r_tau)
        dQ_1L_fixed_a0 = (a0_qou_a / (arb(2) * S_qou * S_qou)) * (
            Wm_q * r_mu_qou_a.log() + Wt_q * r_tau_qou_a.log()
        )
        dQ_1L_fixed_a0_rel_ppm = dQ_1L_fixed_a0 / two3_a * arb("1e6")
        dQ_2L_qed_MZ = Q_vals_qou["M_Z"] - two3_a
        dQ_2L_qed_MZ_rel_ppm = dQ_2L_qed_MZ / two3_a * arb("1e6")
        dQ_2L_sm_MU = Q_vals_qou["M_U_1110"] - two3_a
        dQ_2L_sm_MU_rel_ppm = dQ_2L_sm_MU / two3_a * arb("1e6")
        dQ_running_plus_2L_extra_ppm = dQ_2L_qed_MZ_rel_ppm - dQ_1L_fixed_a0_rel_ppm
        dQ_yukawa_MZ_to_MU_extra_ppm = dQ_2L_sm_MU_rel_ppm - dQ_2L_qed_MZ_rel_ppm

        # 6. Link to W12's +211.206 ppb muon offset & sub-unit elasticity E_{tau/mu} < 1
        numE = sm_p * (arb(2) * se_p + arb(2) * st_p - sm_p)
        denE = st_p * (st_p - arb(2) * se_p - arb(2) * sm_p)
        E_tau_mu = numE / denE
        E_gap_res = abs((denE - numE) - se_p * (arb(2) * st_p + arb(2) * sm_p - se_p)) / denE
        subunit_elasticity_ok = bool(arb(0) < E_tau_mu and E_tau_mu < arb(1))

        # 7. Post-hoc experimental & literature comparison (STRICTLY ISOLATED IN comparison_boundary_experimental)
        # CODATA 2022 & PDG 2024 & Belle II 2023 experimental pole masses
        rmu_codata = arb("206.7682827")
        rmu_codata_sig = arb("0.0000046")
        mtau_pdg24_MeV = arb("1776.93")
        mtau_pdg24_sig_MeV = arb("0.09")
        mtau_belle2_MeV = arb("1777.09")
        mtau_belle2_sig_MeV = (arb("0.08") ** 2 + arb("0.11") ** 2).sqrt()
        rtau_pdg24 = mtau_pdg24_MeV / me_cal1_MeV_a
        rtau_belle2 = mtau_belle2_MeV / me_cal1_MeV_a

        # Experimental pole Koide Q and 1-sigma uncertainty from m_tau
        Q_pole_pdg24 = koide_Q_arb(arb(1), rmu_codata, rtau_pdg24)
        Q_pole_pdg24_plus = koide_Q_arb(arb(1), rmu_codata, (mtau_pdg24_MeV + mtau_pdg24_sig_MeV) / me_cal1_MeV_a)
        sig_Q_pdg24 = abs(Q_pole_pdg24_plus - Q_pole_pdg24)

        Q_pole_belle2 = koide_Q_arb(arb(1), rmu_codata, rtau_belle2)
        Q_pole_belle2_plus = koide_Q_arb(arb(1), rmu_codata, (mtau_belle2_MeV + mtau_belle2_sig_MeV) / me_cal1_MeV_a)
        sig_Q_belle2 = abs(Q_pole_belle2_plus - Q_pole_belle2)

        # Effect of QOU's +211.206 ppb muon offset on Q (at fixed PDG24 m_tau) and on m_tau^Koide
        d_rmu_qou_rel = (r_mu_qou_a - rmu_codata) / rmu_codata
        d_rmu_qou_ppb = d_rmu_qou_rel * arb("1e9")
        Q_pole_pdg24_with_qou_mu = koide_Q_arb(arb(1), r_mu_qou_a, rtau_pdg24)
        dQ_from_211ppb_mu = Q_pole_pdg24_with_qou_mu - Q_pole_pdg24
        dQ_from_211ppb_mu_rel_ppb = dQ_from_211ppb_mu / two3_a * arb("1e9")
        dQ_from_211ppb_mu_sigma_pdg24 = dQ_from_211ppb_mu / sig_Q_pdg24

        rtau_koide_codata = koide_rtau_from_rmu_arb(rmu_codata)
        mtau_koide_codata_MeV = me_cal1_MeV_a * rtau_koide_codata
        dmtau_from_211ppb_MeV = mtau_qou_MeV_a - mtau_koide_codata_MeV
        dmtau_from_211ppb_ppb = (r_tau_qou_a / rtau_koide_codata - arb(1)) * arb("1e9")
        dmtau_from_211ppb_sigma_pdg24 = dmtau_from_211ppb_MeV / mtau_pdg24_sig_MeV
        ratio_uv_shift_over_muon_offset = abs(
            (arb(scale_table_qou["M_Z"]["implied_pole_m_tau_if_UV_koide_MeV_85dps"]) - mtau_qou_MeV_a)
            / dmtau_from_211ppb_MeV
        )

        # Sigma exclusions of UV Q(Lambda) = 2/3 across all 6 scales vs PDG 2024 & Belle II 2023
        uv_exclusion_table: dict[str, Any] = {}
        for sc in scales_order:
            mtau_imp_MeV = arb(scale_table_qou[sc]["implied_pole_m_tau_if_UV_koide_MeV_85dps"])
            pull_Q_pdg24 = (Q_vals_qou[sc] - Q_pole_pdg24) / sig_Q_pdg24
            pull_Q_belle2 = (Q_vals_qou[sc] - Q_pole_belle2) / sig_Q_belle2
            pull_mtau_pdg24 = (mtau_imp_MeV - mtau_pdg24_MeV) / mtau_pdg24_sig_MeV
            pull_mtau_belle2 = (mtau_imp_MeV - mtau_belle2_MeV) / mtau_belle2_sig_MeV
            uv_exclusion_table[sc] = {
                "Q_pull_vs_PDG2024_sigma": fmt_arb(pull_Q_pdg24, SHORT_DPS),
                "Q_pull_vs_BelleII2023_sigma": fmt_arb(pull_Q_belle2, SHORT_DPS),
                "implied_m_tau_pull_vs_PDG2024_sigma": fmt_arb(pull_mtau_pdg24, SHORT_DPS),
                "implied_m_tau_pull_vs_BelleII2023_sigma": fmt_arb(pull_mtau_belle2, SHORT_DPS),
            }

        # Direct benchmark comparison vs Huang & Zhou (2021, arXiv:2009.04851 Table 3 SMDR)
        hz_me_MZ = arb("0.48835")
        hz_mmu_MZ = arb("102.877")
        hz_mtau_MZ = arb("1747.43")
        hz_Q_MZ = koide_Q_arb(hz_me_MZ, hz_mmu_MZ, hz_mtau_MZ)
        hz_rtau_MZ = hz_mtau_MZ / hz_me_MZ
        qou_rtau_MZ = arb(scale_table_qou["M_Z"]["m_tau_over_m_e_85dps"])
        hz_Q_rel_diff_ppm = abs(Q_vals_qou["M_Z"] - hz_Q_MZ) / hz_Q_MZ * arb("1e6")
        hz_rtau_rel_diff_pct = abs(qou_rtau_MZ - hz_rtau_MZ) / hz_rtau_MZ * arb(100)

        # 2-loop QED stability margin at S2 = 20/3 (5 quarks + 3 leptons below M_Z)
        a_MZ_qou = arb(1) / (tower_qou_a["inv_alpha_QED_at_M_Z"] * pi_a)
        S2_max = arb(20) / arb(3)
        pert_lhs = a_MZ_qou * (arb(20) * S2_max - arb(9))
        pert_safety_factor = arb(72) / pert_lhs

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "n5-koide-qed-running-scale",
        engine="python-flint",
        output_dir=HERE,
    ).set_description(
        "Zero-fit 115/85-dps dual FLINT (400-bit arb) + mpmath + SymPy companion witness for "
        "QOU.StandardModel.N5KoideQEDRunningScaleBridge: proves all-order upward QED/EW Koide "
        "drift, contrapositive UV-Koide no-go, exact 2-loop QED + 2-loop SM running across "
        "{pole, m_tau, M_Z, M_4C, M_R, M_U} (> 228 sigma UV exclusion vs PDG 2024), sub-unit "
        "muon-offset decoupling (E_{tau/mu} = 0.912419 < 1, 59,600x smaller than UV shift), "
        "and +2.90%..+2.93% UV m_tau/m_e ratio amplification for y_tau -> y_e bridges."
    )
    wb.set_output_dps(OUT_DPS)

    # Certified assertions
    wb.add_assertion(
        name="sympy_stage_t2_zero_defects_all_7_identities",
        computed=str(sym["total_symbolic_defects"]),
        expected="0",
        tolerance="0",
        source="Exact SymPy polynomial certification matching N5KoideQEDRunningScaleBridge.lean",
    )
    wb.add_assertion(
        name="flint_450bit_vs_mpmath_115dps_max_rel_diff_lt_1e_100",
        computed=mp.nstr(max_flint_mp_rel_diff, 12),
        expected="0",
        tolerance="1e-100",
        source="Independent 450-bit flint.arb vs 115-dps mpmath cross-check across all 6 scales",
    )
    wb.add_assertion(
        name="rk4_step_doubling_convergence_lt_1e_16",
        computed=fmt_arb(max_rk4_rel_err, 12),
        expected="0",
        tolerance="1e-16",
        source="Step-doubling (N=80/120 vs 160/240) convergence of 2-loop QED + 2-loop SM RK4",
    )
    wb.add_assertion(
        name="lean_t1_all_order_rescaling_identity_max_residual_lt_1e_105",
        computed=fmt_arb(max_all_order_id_res, 12),
        expected="0",
        tolerance="1e-105",
        source="Lean theorem koide_all_order_rescaling_identity verified at all 6 scales",
    )
    wb.add_assertion(
        name="koide_linear_weight_sum_zero_residual_lt_1e_105",
        computed=fmt_arb(weight_sum_res, 12),
        expected="0",
        tolerance="1e-105",
        source="Lean theorem koide_linear_sensitivity_sign_triple (W_e + W_mu + W_tau = 0 at Q = 2/3)",
    )
    wb.add_assertion(
        name="koide_linear_weights_strict_sign_triple_neg_neg_pos",
        computed=_flag(weights_sign_triple_ok),
        expected="1",
        tolerance="0",
        source="Lean theorem koide_linear_sensitivity_sign_triple (W_e < 0, W_mu < 0, W_tau > 0)",
    )
    wb.add_assertion(
        name="strict_monotone_upward_koide_drift_pole_to_MU",
        computed=_flag(strict_monotone_upward_ok),
        expected="1",
        tolerance="0",
        source="Lean theorems koide_all_order_upward_qed_drift & koide_two_stage_qed_plus_yukawa_codirectional",
    )
    wb.add_assertion(
        name="koide_sub_unit_tau_muon_elasticity_0_lt_E_lt_1",
        computed=_flag(subunit_elasticity_ok),
        expected="1",
        tolerance="0",
        source="Lean theorem koide_muon_offset_opposite_sign_and_sub_unit_elasticity",
    )
    wb.add_assertion(
        name="koide_elasticity_gap_identity_residual_lt_1e_105",
        computed=fmt_arb(E_gap_res, 12),
        expected="0",
        tolerance="1e-105",
        source="Lean theorem koide_muon_offset_opposite_sign_and_sub_unit_elasticity cleared gap identity",
    )
    wb.add_assertion(
        name="uv_koide_MZ_excluded_above_200_sigma_vs_PDG2024",
        computed=_flag(abs(arb(uv_exclusion_table["M_Z"]["Q_pull_vs_PDG2024_sigma"])) > arb(200)),
        expected="1",
        tolerance="0",
        source="Post-hoc comparison: UV Q(M_Z) = 2/3 excluded at > 228 sigma vs PDG 2024 pole m_tau",
    )
    wb.add_assertion(
        name="uv_koide_MU_excluded_above_200_sigma_vs_PDG2024",
        computed=_flag(abs(arb(uv_exclusion_table["M_U_1110"]["Q_pull_vs_PDG2024_sigma"])) > arb(200)),
        expected="1",
        tolerance="0",
        source="Post-hoc comparison: UV Q(M_U) = 2/3 excluded at > 228 sigma vs PDG 2024 pole m_tau",
    )
    wb.add_assertion(
        name="benchmark_agreement_with_Huang_Zhou_2021_SMDR_Q_MZ_lt_20ppm",
        computed=fmt_arb(hz_Q_rel_diff_ppm, 12),
        expected="0",
        tolerance="20",
        source="Post-hoc cross-check against Huang & Zhou (PRD 103, 016010, Table 3 SMDR EFT at M_Z)",
    )

    payload: dict[str, Any] = {
        "metadata": {
            "attack": "N5 Koide Scale & 2-Loop QED/EW Lepton Running Audit (Pole vs MS-bar)",
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "elapsed_ms": elapsed_ms,
            "lean_module": "QOU.StandardModel.N5KoideQEDRunningScaleBridge",
            "lean_file": "folio/quantum-observable-universe/lean/QOU/StandardModel/N5KoideQEDRunningScaleBridge.lean",
        },
        "sympy_stage_t2_audit": sym,
        "pure_qou_zero_fit_inputs_85dps": {
            "q0_proton_pin": fmt_arb(q0_a),
            "r_mu_QOU_Vol41_over_hbar_q0_sq": fmt_arb(r_mu_qou_a),
            "r_tau_QOU_exact_Koide_pole": fmt_arb(r_tau_qou_a),
            "r_p_QOU_proton_ratio": fmt_arb(r_p_qou_a),
            "inv_alpha_EM_0_FormC_QOU": fmt_arb(inv_alpha0_qou_a),
            "mu_had_QOU_mp_over_3_MeV": fmt_arb(mu_had_qou_MeV_a),
            "m_c_MSbar_QOU_GeV": fmt_arb(m_c_qou_MeV_a * arb("0.001")),
            "m_b_MSbar_QOU_GeV": fmt_arb(m_b_qou_MeV_a * arb("0.001")),
            "M_Z_QOU_GeV": fmt_arb(M_Z_qou_GeV_a),
            "M_4C_QOU_GeV": fmt_arb(M_4C_qou_GeV_a),
            "M_R_QOU_GeV": fmt_arb(M_R_qou_GeV_a),
            "M_U_1110_QOU_GeV": fmt_arb(M_U_qou_GeV_a),
            "inv_alpha_QED_2loop_at_m_tau": fmt_arb(tower_qou_a["inv_alpha_QED_at_m_tau"]),
            "inv_alpha_QED_2loop_at_M_Z": fmt_arb(tower_qou_a["inv_alpha_QED_at_M_Z"]),
            "gbgs_1990_qed_c2_Nl0": fmt_arb(gbgs_qed_c2_arb(arb(0))),
            "gbgs_1990_qed_c2_Nl1": fmt_arb(gbgs_qed_c2_arb(arb(1))),
            "gbgs_1990_qed_c2_Nl16over3": fmt_arb(gbgs_qed_c2_arb(arb(16) / arb(3))),
            "two_loop_qed_pert_safety_factor_at_MZ": fmt_arb(pert_safety_factor, SHORT_DPS),
        },
        "six_scale_koide_and_yukawa_ratio_tower_85dps": {
            "strict_monotone_upward_drift_verified": strict_monotone_upward_ok,
            "rk4_step_doubling_max_rel_err": fmt_arb(max_rk4_rel_err, 12),
            "flint_vs_mpmath_max_rel_diff": mp.nstr(max_flint_mp_rel_diff, 12),
            "all_order_rescaling_identity_max_res": fmt_arb(max_all_order_id_res, 12),
            "scales": scale_table_qou,
            "loop_order_decomposition_rel_ppm": {
                "one_loop_fixed_alpha0_dQ_over_Q_ppm": fmt_arb(dQ_1L_fixed_a0_rel_ppm, SHORT_DPS),
                "two_loop_running_alpha_QED_at_MZ_dQ_over_Q_ppm": fmt_arb(dQ_2L_qed_MZ_rel_ppm, SHORT_DPS),
                "running_alpha_plus_2L_QED_extra_ppm": fmt_arb(dQ_running_plus_2L_extra_ppm, SHORT_DPS),
                "two_loop_SM_EW_Yukawa_MZ_to_MU_extra_ppm": fmt_arb(dQ_yukawa_MZ_to_MU_extra_ppm, SHORT_DPS),
                "total_pole_to_MU_dQ_over_Q_ppm": fmt_arb(dQ_2L_sm_MU_rel_ppm, SHORT_DPS),
            },
        },
        "muon_offset_211ppb_and_w7_yukawa_bridge_85dps": {
            "koide_linear_weights_normalized_over_3S2": {
                "dQ_d_delta_e": fmt_arb(We_q / (arb(3) * S_qou * S_qou), SHORT_DPS),
                "dQ_d_delta_mu": fmt_arb(Wm_q / (arb(3) * S_qou * S_qou), SHORT_DPS),
                "dQ_d_delta_tau": fmt_arb(Wt_q / (arb(3) * S_qou * S_qou), SHORT_DPS),
                "weights_sum_residual": fmt_arb(weight_sum_res, 12),
            },
            "tau_to_muon_koide_elasticity_E_tau_mu_85dps": fmt_arb(E_tau_mu),
            "tau_to_muon_elasticity_strictly_subunit": subunit_elasticity_ok,
            "qou_muon_offset_vs_codata2022_ppb": fmt_arb(d_rmu_qou_ppb, SHORT_DPS),
            "dQ_from_211ppb_muon_offset_fixed_PDG24_mtau_rel_ppb": fmt_arb(dQ_from_211ppb_mu_rel_ppb, SHORT_DPS),
            "dQ_from_211ppb_muon_offset_sigma_PDG24": fmt_arb(dQ_from_211ppb_mu_sigma_pdg24, SHORT_DPS),
            "dmtau_Koide_from_211ppb_muon_offset_ppb": fmt_arb(dmtau_from_211ppb_ppb, SHORT_DPS),
            "dmtau_Koide_from_211ppb_muon_offset_MeV": fmt_arb(dmtau_from_211ppb_MeV, SHORT_DPS),
            "dmtau_Koide_from_211ppb_muon_offset_sigma_PDG24": fmt_arb(dmtau_from_211ppb_sigma_pdg24, SHORT_DPS),
            "ratio_UV_running_shift_over_muon_offset_shift": fmt_arb(ratio_uv_shift_over_muon_offset, SHORT_DPS),
            "w7_yukawa_bridge_ratios_85dps": {
                "pole_m_tau_over_m_e": scale_table_qou["pole"]["m_tau_over_m_e_85dps"],
                "MZ_m_tau_over_m_e": scale_table_qou["M_Z"]["m_tau_over_m_e_85dps"],
                "M4C_m_tau_over_m_e": scale_table_qou["M_4C"]["m_tau_over_m_e_85dps"],
                "MR_m_tau_over_m_e": scale_table_qou["M_R"]["m_tau_over_m_e_85dps"],
                "MU_m_tau_over_m_e": scale_table_qou["M_U_1110"]["m_tau_over_m_e_85dps"],
                "MZ_over_pole_amplification_pct": scale_table_qou["M_Z"]["m_tau_over_m_e_enhancement_vs_pole_pct"],
                "MU_over_pole_amplification_pct": scale_table_qou["M_U_1110"]["m_tau_over_m_e_enhancement_vs_pole_pct"],
            },
        },
        "honest_n5_scale_verdict": {
            "n5_status": "ACTIVE_OPEN_SHARPENED_TO_IR_POLE_SCALE",
            "fake_retirements": 0,
            "ir_vs_uv_verdict": (
                "Inside the Standard Model (and QOU's SM spectrum), Koide's Q = 2/3 is strictly "
                "forced to be an infrared pole-mass law. Both 2-loop QED running below m_tau "
                "(+1739 ppm) and 2-loop SM y_tau^2 running above M_Z (+4.3 ppm to M_U) push Q(mu) "
                "monotonically UPWARD above 2/3, excluding UV Q(Lambda) = 2/3 at > 228 sigma "
                "(PDG 2024) and > 148 sigma (Belle II 2023) across {m_tau, M_Z, M_4C, M_R, M_U}."
            ),
            "remaining_open_atoms_of_n5": [
                "Microscopic QOU derivation of Q_pole = 2/3 (why S_3/C_3 singlet-doublet equipartition holds on physical pole states rather than bare UV Yukawas).",
                "Microscopic QOU derivation of the Koide phase angle theta_K = 0.222222 rad (left unfixed by SO(2) doublet invariance).",
                "Resolution of the +211.206 ppb muon-proton residual (decoupled from Koide UV running by 59,600x).",
            ],
        },
        "comparison_boundary_experimental": {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "note": (
                "All experimental lepton masses and published running-mass benchmarks are isolated "
                "strictly for post-hoc comparison; none are used inside QOU's Lean proofs or "
                "zero-fit running predictions."
            ),
            "experimental_pole_koide_diagnostics": {
                "m_e_CODATA2022_MeV": "0.51099895069",
                "m_mu_over_m_e_CODATA2022": "206.7682827",
                "m_mu_over_m_e_CODATA2022_sigma": "0.0000046",
                "m_tau_PDG2024_MeV": "1776.93",
                "m_tau_PDG2024_sigma_MeV": "0.09",
                "m_tau_BelleII2023_MeV": "1777.09",
                "m_tau_BelleII2023_total_sigma_MeV": fmt_arb(mtau_belle2_sig_MeV, 8),
                "Q_pole_PDG2024_85dps": fmt_arb(Q_pole_pdg24),
                "Q_pole_PDG2024_sigma": fmt_arb(sig_Q_pdg24, 10),
                "Q_pole_PDG2024_dQ_over_Q_ppm": fmt_arb((Q_pole_pdg24 - two3_a) / two3_a * arb("1e6"), SHORT_DPS),
                "Q_pole_PDG2024_pull_vs_2over3_sigma": fmt_arb((Q_pole_pdg24 - two3_a) / sig_Q_pdg24, SHORT_DPS),
                "Q_pole_BelleII2023_85dps": fmt_arb(Q_pole_belle2),
                "Q_pole_BelleII2023_pull_vs_2over3_sigma": fmt_arb((Q_pole_belle2 - two3_a) / sig_Q_belle2, SHORT_DPS),
                "m_tau_QOU_Koide_pole_MeV_85dps": fmt_arb(mtau_qou_MeV_a),
                "m_tau_QOU_Koide_pull_vs_PDG2024_sigma": fmt_arb(
                    (mtau_qou_MeV_a - mtau_pdg24_MeV) / mtau_pdg24_sig_MeV, SHORT_DPS
                ),
                "m_tau_QOU_Koide_pull_vs_BelleII2023_sigma": fmt_arb(
                    (mtau_qou_MeV_a - mtau_belle2_MeV) / mtau_belle2_sig_MeV, SHORT_DPS
                ),
            },
            "uv_koide_sigma_exclusions_by_scale": uv_exclusion_table,
            "huang_zhou_2021_smdr_benchmark_at_MZ_EFT": {
                "m_e_MZ_MeV": "0.48835",
                "m_mu_MZ_MeV": "102.877",
                "m_tau_MZ_MeV": "1747.43",
                "Q_MZ_HuangZhou2021": fmt_arb(hz_Q_MZ, 12),
                "m_tau_over_m_e_MZ_HuangZhou2021": fmt_arb(hz_rtau_MZ, 10),
                "Q_MZ_QOU_vs_HuangZhou_rel_diff_ppm": fmt_arb(hz_Q_rel_diff_ppm, 8),
                "m_tau_over_m_e_MZ_QOU_vs_HuangZhou_rel_diff_pct": fmt_arb(hz_rtau_rel_diff_pct, 8),
            },
            "authoritative_citations": [
                {
                    "id": "CODATA-2022",
                    "citation": "E. Tiesinga, P. J. Mohr, D. B. Newell, B. N. Taylor, CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025)",
                },
                {
                    "id": "PDG-2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024)",
                },
                {
                    "id": "Belle-II-2023",
                    "citation": "I. Adachi et al. (Belle II Collaboration), Measurement of the tau-lepton mass with the Belle II experiment, Phys. Rev. D 108, 032006 (2023)",
                },
                {
                    "id": "Xing-Zhang-2006",
                    "citation": "Z.-z. Xing and H. Zhang, On the Koide-like relations for the running masses of charged leptons, neutrinos and quarks, Phys. Lett. B 635, 107-111 (2006)",
                },
                {
                    "id": "Sumino-2009",
                    "citation": "Y. Sumino, Family gauge symmetry and Koide's mass formula, Phys. Lett. B 671, 477-480 (2009)",
                },
                {
                    "id": "GBGS-1990",
                    "citation": "N. Gray, D. J. Broadhurst, W. Grafe, K. Schilcher, Three-loop relation of quark MS-bar and pole masses, Z. Phys. C 48, 673-680 (1990)",
                },
                {
                    "id": "BCK-2017",
                    "citation": "P. A. Baikov, K. G. Chetyrkin, J. H. Kuhn, Five-loop fermion anomalous dimension for a general gauge group from four-loop massless propagators, JHEP 04 (2017) 119",
                },
                {
                    "id": "Huang-Zhou-2021",
                    "citation": "G.-y. Huang and S. Zhou, Precise values of running quark and lepton masses in the Standard Model, Phys. Rev. D 103, 016010 (2021) [arXiv:2009.04851]",
                },
            ],
        },
    }

    for k_name, v_val in payload.items():
        wb.add_data(k_name, v_val)

    print("N5 Koide Scale & 2-Loop QED/EW Running Audit:")
    print(f"  SymPy Stage-T2 defects : {sym['total_symbolic_defects']} / 7 identities")
    print(f"  FLINT vs mpmath max err: {mp.nstr(max_flint_mp_rel_diff, 6)}")
    print(f"  RK4 step-doubling err  : {fmt_arb(max_rk4_rel_err, 6)}")
    for sc in scales_order:
        row = scale_table_qou[sc]
        ex = uv_exclusion_table[sc]
        print(
            f"  {sc:9s}: Q={row['Q_koide_85dps'][:12]}, dQ/Q={row['dQ_rel_ppm'][:9]} ppm, "
            f"m_tau/m_e={row['m_tau_over_m_e_85dps'][:10]} (+{row['m_tau_over_m_e_enhancement_vs_pole_pct'][:6]}%), "
            f"UV-Koide pull={ex['Q_pull_vs_PDG2024_sigma'][:8]} sigma (PDG24)"
        )
    print(
        f"  Muon +211.206 ppb shift: E_{{tau/mu}}={fmt_arb(E_tau_mu, 8)} (<1), "
        f"dQ={fmt_arb(dQ_from_211ppb_mu_rel_ppb, 6)} ppb, "
        f"dm_tau={fmt_arb(dmtau_from_211ppb_ppb, 7)} ppb ({fmt_arb(dmtau_from_211ppb_sigma_pdg24, 5)} sigma)"
    )
    print(
        f"  Huang-Zhou 2021 M_Z chk: Q diff={fmt_arb(hz_Q_rel_diff_ppm, 6)} ppm, "
        f"m_tau/m_e diff={fmt_arb(hz_rtau_rel_diff_pct, 6)}%"
    )

    if args.no_write_witness:
        all_ok = all(a.passed for a in wb.assertions)
        print(f"Dry-run OK: {sum(a.passed for a in wb.assertions)}/{len(wb.assertions)} assertions passed.")
        for a in wb.assertions:
            if not a.passed:
                print(f"  FAIL: {a.name} | computed={a.computed} expected={a.expected} tol={a.tolerance}")
        return 0 if all_ok else 1

    wb.add_caveat(
        "Measured inputs: none in the model tower beyond m_e (CAL-1) and the q_0 pin. The CODATA "
        "muon-electron mass ratio and the measured tau masses enter only the comparison values of "
        "the Koide ratio."
    )
    out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt_arb(q0_a)})
    print(f"Wrote certified 85-dps witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
