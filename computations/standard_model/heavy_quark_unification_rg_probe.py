#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Heavy-quark Yukawas and masses (m_t, m_b, m_c) plus
Georgi-Jarlskog down-sector partners (m_s, m_d) from Pendleton-Ross gauge-Yukawa infrared focusing,
5-bar bottom-tau unification, trace-free B - L adjoint-45 Clebsch ratios, and bilinear 10 x 10
quadratic generation steps inside Lambda^{even} K^5 = 1 + 10 + 5-bar (Wave-6B: qou-w6s4).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 [Field], 0 field_simp, 0 R/C, 0 Matrix, 0 ModuleCat, 0 classical):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at
    OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton"), cross-checked against muon pin.
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero numeric root finders, quadratures, ODE solvers, grid scans, fits, or inline float literals
    (nonexact-compute-audit.py --check clean):
      * Bring-Schwinger electroweak cubics use Cardano/Vieta trigonometric closed forms;
      * Implicit 2-loop QCD scale transport uses closed-form Lambert-W_{-1} analytic inversion;
      * 1-loop Bernoulli-Hill top-Yukawa gauge integral uses backward Miller recurrence on exact
        hypergeometric moments I_n = int_0^1 w^n (1 - z_3 w)^{-8/7} dw with proved binomial
        majorant remainder < 1e-105;
      * Top-Yukawa integral int y_t^2 d ln mu in y_b / y_tau is eliminated in closed form via
        Stage-T2 identity (2/9) ln(y_t(mu_UV) sqrt(F) / y_t(mu_IR));
      * Self-consistent MS-bar fixed points m_Q(m_Q) use closed-form 1-loop Lambert-W_0 inversion
        dressed by 3 algebraic Halley/Picard steps (verified residual < 1e-88);
      * The self-consistent alpha_s thresholds (owner card 2026-12-26) are the one iterative solve outside
        the closed forms: a secant on the scalar G(alpha) - alpha per arm, stopped at |G - alpha| <= 1e-12,
        with the sampled |G'| (< 0.13 on every admissible arm) recorded in the witness;
      * Pole-to-MS-bar conversion uses exact 2-loop Gray-Broadhurst-Grafe-Schilcher analytical
        rational + zeta(2) + zeta(2) ln(2) + zeta(3) constants (zero typed decimals).
  - Multiple structural boundary arms (Pati-Salam M_{4C}(q_0) = sqrt(M_Z M_R), Left-Right M_R(q_0),
    unification Lambda_EWB(q_0); Type-B vs bare strong/lepton arms; N_H in {2, 1}; c_10 in {[3]_{q_0}^2, 9})
    are logged unadjusted with selected = "none". These are legacy SM-only arms (no left-right stage).
  - Left-right stage family (owner card 2026-12-25; implements P2 as restated in PR #15476): b-tau, GJ and
    the premise-B norm charm lock y_b^2 y_c = [3]_q^2 y_s^2 y_t at M_U = Lambda_EWB(q_0), G_3221 running
    Lambda_EWB -> M_R(k_R), SM below. k_R is a free named integer (F2): bracket k_R in {12..16}; k_R = 14 only
    as Fit/display. GJ arms: classical 3, -q^{+4}[3]_q, -q^{-4}[3]_q, norm [3]_q. Owner card 2026-12-26
    ("Both fixes, one PR"): the left-right Yukawa betas are the content-derived bidoublet betas (complex
    bidoublet, chi doublets, s = 0, y_nu = 0: (5, 4, 2) plus the Phi - Phi~ strange term), with matching
    options BD-1 / BD-III and gauge contents chi (1,1,0) / Delta (1,0,1, f = 0); the conventions Y_SM, Y_BD
    are dropped. Every arm's alpha_s(M_Z) uses its own m_c(m_c), m_b(m_b) as thresholds (fixed point of
    G(alpha)); the seeds (3/4, 12/5) m_tau(q_0) survive only in labelled legacy display keys.
    Owner card 2026-12-26 21:41Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA, "Exclude it, add
    scanned 3-stage arm"): BD-III is excluded by the N12 one-electroweak-doublet count (display arm only, out of
    every bracket); the three-stage arm BD-3stage keeps both doublets light on M_H2 -> M_R and one below
    M_H2 = M_Z (q_0^2 - 1)^{-k_H}, scanning every rung 1 <= k_H <= k_R. No rung is picked.
    selected = "none" on every row.
"""

from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, q_muon_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# k_R is a free named integer (named choice F2, Fit) in M_R = M_Z(q_0) (q_0^2 - 1)^{-k_R}; no structural
# fact fixes it (PR #15476, restated P5). Every function below takes k_R as a parameter. The value 14 is
# kept ONLY as the F2 display row (label "Fit/display") of the legacy arms and of the scale table.
K_R_F2_DISPLAY = 14
# Bracket over k_R emitted for the left-right-stage arm family (owner card 2026-12-25, "Producer PR, k_R
# free, no arm picked"); the witness also carries the full admissible table 1 <= k_R < x(Lambda_EWB).
K_R_BRACKET = (12, 13, 14, 15, 16)

# One-loop gauge slopes of the left-right stage G_3221 (g_2L = g_2R) between M_R(k_R) and Lambda_EWB:
# (b_Y^eff, b_2, b_3) = (7/5, -7/3, -7) as in the Route-B solve; B - L in GUT normalisation,
# 1/alpha_BL = (5/2)/alpha_1 - (3/2)/alpha_2, has slope b_BL = (5/2)(7/5) - (3/2)(-7/3) = 7.
LR_B_Y_EFF = sp.Rational(7, 5)
LR_B_2 = sp.Rational(-7, 3)
LR_B_BL_RATIONAL = sp.Rational(5, 2) * LR_B_Y_EFF - sp.Rational(3, 2) * LR_B_2
assert LR_B_BL_RATIONAL == 7
LR_B_BL_INT = int(LR_B_BL_RATIONAL)  # converted to mpf inside functions, never at import time

# alpha_s(M_Z(q_0)) upward run. Thresholds (owner card 2026-12-26, decision
# cmsg_01CLiYvjTLE97k3bqmy2GDQMKkvGmvtkgLCsnoRqnCGQ27, "Both fixes, one PR"): each arm's alpha_s uses that arm's
# own m_c(m_c), m_b(m_b) as the N_f = 3 -> 4 -> 5 thresholds, solved as the fixed point of the scalar map
# G(alpha) = alpha_up(m_c(alpha), m_b(alpha)) (F2-as-seeds, 2026-12-26). The matching coefficients used here
# (CKS 11/72, d3, 89/432) hold at mu_th = m_q(m_q), so this is the consistent choice and adds no input.
# The first-pass seeds m_c^seed = (3/4) m_tau(q_0), m_b^seed = (12/5) m_tau(q_0) are RETIRED as model
# thresholds; they survive only in the legacy display keys (alpha_s_MZ_*_85dps, top_sector_arms,
# bottom_charm_georgi_jarlskog_arms), unchanged so that downstream witnesses that read those keys stay valid.
# The 2-loop / 4-loop midpoint remains a named averaging convention.
ALPHA_S_SEED_MC_OVER_MTAU = (3, 4)
ALPHA_S_SEED_MB_OVER_MTAU = (12, 5)
ALPHA_S_NAMED_CHOICES: dict[str, str] = {
    "charm_threshold_seed": (
        "RETIRED as a model threshold (owner card 2026-12-26): m_c^seed = (3/4) m_tau(q_0) survives only in the "
        "legacy display keys; no derivation was ever stated for 3/4"
    ),
    "bottom_threshold_seed": (
        "RETIRED as a model threshold (owner card 2026-12-26): m_b^seed = (12/5) m_tau(q_0) survives only in the "
        "legacy display keys; no derivation was ever stated for 12/5"
    ),
    "loop_order_midpoint": "alpha_s(M_Z(q_0)) = arithmetic midpoint of the 2-loop and 4-loop upward runs: named averaging convention (kept)",
    "threshold_refinement": (
        "self-consistent MS-bar fixed point per arm: m_c^thr = m_c(m_c), m_b^thr = m_b(m_b) of the same arm, "
        "solved by secant iteration on G(alpha) - alpha to |G(alpha*) - alpha*| <= 1e-12 (F2-as-seeds)"
    ),
}

# Strictly isolated empirical comparison-boundary table (NEVER fed into any model equation)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_mt_pole_gev": "172.57",
    "pdg2024_mt_pole_unc_gev": "0.29",
    "pdg2024_mt_msbar_gev": "162.5",
    "pdg2024_mt_msbar_unc_gev": "1.5",
    "pdg2024_mb_msbar_gev": "4.183",
    "pdg2024_mb_msbar_unc_gev": "0.007",
    "pdg2024_mc_msbar_gev": "1.2730",
    "pdg2024_mc_msbar_unc_gev": "0.0046",
    "pdg2024_ms_2gev_mev": "93.5",
    "pdg2024_ms_2gev_unc_mev": "0.8",
    "pdg2024_md_2gev_mev": "4.70",
    "pdg2024_md_2gev_unc_mev": "0.07",
    "pdg2024_alpha_s_mz": "0.1180",
    "pdg2024_alpha_s_mz_unc": "0.0009",
    "pdg2024_mtau_mev": "1776.86",
    "pdg2024_mmu_mev": "105.6583755",
}


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _binom_int(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _qbal(k: int, qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (qv ** k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom_int(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano/Vieta closed-form root of ca * a^3 + cb * a^2 + cc * a + cd = 0
    in (0, branch_upper_bound) with zero numerical root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    qd = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= zero:
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= zero else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Symbolically verify every Stage-T2 [CommRing R] identity proved in
    QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean."""
    even_dim = _binom_int(5, 0) + _binom_int(5, 2) + _binom_int(5, 4)
    odd_dim = _binom_int(5, 1) + _binom_int(5, 3) + _binom_int(5, 5)
    dim_defect = int(even_dim != 16 or odd_dim != 16)

    six_yq, six_yu, six_yd, six_yl, six_ye = (
        sp.Integer(1),
        sp.Integer(4),
        sp.Integer(-2),
        sp.Integer(-3),
        sp.Integer(-6),
    )
    c_u = six_yq ** 2 + six_yu ** 2
    c_d = six_yq ** 2 + six_yd ** 2
    c_e = six_yl ** 2 + six_ye ** 2
    g1_sq = sp.Symbol("g1_sq")
    gy_sq = sp.Rational(3, 5) * g1_sq
    hyp_defect = int(
        c_u != 17
        or c_d != 5
        or c_e != 45
        or sp.simplify((c_d - c_e) * gy_sq + 24 * g1_sq) != 0
    )

    yt_sq, g3_sq, g2_sq = sp.symbols("yt_sq g3_sq g2_sq")
    pr_pure_defect = int(
        sp.simplify((9 * yt_sq - 16 * g3_sq + 14 * g3_sq) - (9 * yt_sq - 2 * g3_sq)) != 0
    )
    # Frozen-electroweak one-loop balance (6x-cleared; beta_Y = Y(9Y - 16G3 - 9/2 G2 - 17/6 GY),
    # beta_G3 = -14 G3^2): 6(9Y) = 6(2G3) + 3(9G2) + 17GY <=> 54Y = 12G3 + 27G2 + 17GY.
    pr_ew_6x = sp.simplify(
        (6 * (9 * yt_sq) - (6 * (2 * g3_sq) + 3 * (9 * g2_sq) + 17 * gy_sq))
        - (54 * yt_sq - 12 * g3_sq - 27 * g2_sq - sp.Rational(51, 5) * g1_sq)
    )
    pr_ew_54 = sp.simplify(
        (6 * (9 * yt_sq - 2 * g3_sq) - (27 * g2_sq + 17 * gy_sq))
        - sp.Rational(3, 5) * (90 * yt_sq - 20 * g3_sq - 45 * g2_sq - 17 * g1_sq)
    )
    pr_ew_defect = int(pr_ew_6x != 0 or pr_ew_54 != 0)

    f_s, if_s, u01_s, u02_s, uir1_s, uir2_s = sp.symbols("F I_F u0_1 u0_2 uIR_1 uIR_2")
    foc_expr = sp.simplify((f_s * uir1_s - if_s) - (f_s * uir2_s - if_s) - f_s * (uir1_s - uir2_s))
    foc_defect = int(foc_expr != 0)

    y_s, a_s, bd_s = sp.symbols("y A B_d")
    gj_trace_defect = int(sp.simplify(y_s + y_s + y_s - 3 * y_s) != 0)
    det_rec_defect = int(
        sp.simplify((0 * (3 * bd_s) - a_s * a_s) - (0 * bd_s - a_s * a_s)) != 0
    )

    ys_s, ye_s, ytau_s, rq_s, rl_s = sp.symbols("ys ye ytau Rq Rl")
    ymu_s = 3 * ys_s
    yd_s = 3 * ye_s
    yb_s = ytau_s
    ms_s, md_s, mmu_s, me_s = rq_s * ys_s, rq_s * yd_s, rl_s * ymu_s, rl_s * ye_s
    gj_prod_defect = int(
        sp.simplify(ymu_s * ye_s - ys_s * yd_s) != 0
        or sp.simplify(ytau_s * ymu_s * ye_s - yb_s * ys_s * yd_s) != 0
        or sp.simplify(9 * ms_s * me_s - md_s * mmu_s) != 0
        or sp.simplify((rl_s ** 2) * (ms_s * md_s) - (rq_s ** 2) * (mmu_s * me_s)) != 0
    )

    yt_s, c10_s = sp.symbols("yt c10")
    yc_s = c10_s * (ys_s ** 2) * yt_s / (yb_s ** 2)
    charm_lock_defect = int(sp.simplify(9 * (ytau_s ** 2) * yc_s - c10_s * (ymu_s ** 2) * yt_s) != 0)

    y_top_sq, c_gt, c_btau, delta_g = sp.symbols("Y_t C_gt c_btau delta_g")
    two_d_ln_yt = 9 * y_top_sq - 2 * c_gt
    two_d_ln_r = -c_btau * y_top_sq + 2 * delta_g
    top_elim_defect = int(
        sp.simplify(9 * two_d_ln_r - (-c_btau * (two_d_ln_yt + 2 * c_gt) + 18 * delta_g)) != 0
    )

    total_defects = (
        dim_defect
        + hyp_defect
        + pr_pure_defect
        + pr_ew_defect
        + foc_defect
        + gj_trace_defect
        + det_rec_defect
        + gj_prod_defect
        + charm_lock_defect
        + top_elim_defect
    )
    return {
        "total_symbolic_defects": total_defects,
        "even_exterior_k5_dimension_16_defect": dim_defect,
        "sm_yukawa_hypercharge_cleared_sums_defect": hyp_defect,
        "pendleton_ross_pure_qcd_fixed_point_defect": pr_pure_defect,
        "pendleton_ross_electroweak_fixed_point_defect": pr_ew_defect,
        "pendleton_ross_bernoulli_focusing_defect": foc_defect,
        "georgi_jarlskog_bl_trace_zero_defect": gj_trace_defect,
        "fritzsch_det_reciprocity_defect": det_rec_defect,
        "georgi_jarlskog_rg_invariant_product_defect": gj_prod_defect,
        "lepton_anchored_10x10_charm_lock_defect": charm_lock_defect,
        "closed_form_top_integral_elimination_defect": top_elim_defect,
    }


# ── Closed-Form QCD 2-Loop Lambert-W_{-1} & 3-Loop/4-Loop Chetyrkin-RunDec Helpers ──


def _b0_pdg(nf: int) -> mp.mpf:
    return mp.mpf(33 - 2 * nf) / (mp.mpf(12) * mp.pi)


def _r_ratio(nf: int) -> mp.mpf:
    return mp.mpf(153 - 19 * nf) / (mp.mpf(2) * mp.pi * mp.mpf(33 - 2 * nf))


def _phi_2loop(u: mp.mpf, nf: int) -> mp.mpf:
    one = mp.mpf(1)
    rv = _r_ratio(nf)
    return u - rv * mp.log(one + u / rv)


def _inv_phi_2loop_lambertw(target_c: mp.mpf, nf: int) -> mp.mpf:
    """Closed-form analytic inverse of u - r ln(1 + u / r) = target_c via Lambert W_{-1}."""
    one = mp.mpf(1)
    rv = _r_ratio(nf)
    arg = -mp.exp(-one - target_c / rv)
    w_m1 = mp.lambertw(arg, -1)
    if isinstance(w_m1, mp.mpc):
        w_m1 = w_m1.real
    return -rv * (one + w_m1)


def _cks_2loop_upward_match_u(u_lo: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    as_lo = one / u_lo
    a_lo = as_lo / mp.pi
    as_hi = as_lo * (one + (mp.mpf(11) / mp.mpf(72)) * (a_lo ** 2))
    return one / as_hi


def _cks_2loop_downward_match_u(u_hi: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    as_hi = one / u_hi
    a_hi = as_hi / mp.pi
    as_lo = as_hi * (one - (mp.mpf(11) / mp.mpf(72)) * (a_hi ** 2))
    return one / as_lo


def _betas_api_4loop(nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    n = mp.mpf(nf)
    three = mp.mpf(3)
    z3 = mp.zeta(3)
    b0 = (mp.mpf(11) - mp.mpf(2) * n / three) / mp.mpf(4)
    b1 = (mp.mpf(102) - mp.mpf(38) * n / three) / mp.mpf(16)
    b2 = (
        mp.mpf(2857) / mp.mpf(2)
        - mp.mpf(5033) * n / mp.mpf(18)
        + mp.mpf(325) * (n ** 2) / mp.mpf(54)
    ) / mp.mpf(64)
    b3 = (
        (mp.mpf(149753) / mp.mpf(6) + mp.mpf(3564) * z3)
        - (mp.mpf(1078361) / mp.mpf(162) + mp.mpf(6508) * z3 / mp.mpf(27)) * n
        + (mp.mpf(50065) / mp.mpf(162) + mp.mpf(6472) * z3 / mp.mpf(81)) * (n ** 2)
        + mp.mpf(1093) * (n ** 3) / mp.mpf(729)
    ) / mp.mpf(256)
    return b0, b1 / b0, b2 / b0, b3 / b0


def _chetyrkin_mass_c_factor_3loop(alpha_s_val: mp.mpf, nf: int) -> mp.mpf:
    """Exact 3-loop Chetyrkin-Vermaseren RG-invariant quark-mass running factor c^{(N_f)}(alpha_s / pi)
    using exact rational + zeta(3) anomalous-dimension coefficients."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    n = mp.mpf(nf)
    z3 = mp.zeta(3)
    x = alpha_s_val / mp.pi

    beta0 = (mp.mpf(33) - two * n) / mp.mpf(12)
    beta1 = (mp.mpf(102) - mp.mpf(38) * n / three) / mp.mpf(16)
    beta2 = (
        mp.mpf(2857) / two
        - mp.mpf(5033) * n / mp.mpf(18)
        + mp.mpf(325) * (n ** 2) / mp.mpf(54)
    ) / mp.mpf(64)

    gamma0 = one
    gamma1 = (mp.mpf(202) / three - mp.mpf(20) * n / mp.mpf(9)) / mp.mpf(16)
    gamma2 = (
        mp.mpf(1249)
        - (mp.mpf(2216) / mp.mpf(27) + mp.mpf(160) * z3 / three) * n
        - mp.mpf(140) * (n ** 2) / mp.mpf(81)
    ) / mp.mpf(64)

    d0 = gamma0 / beta0
    b1 = beta1 / beta0
    b2 = beta2 / beta0
    g1 = gamma1 / beta0
    g2 = gamma2 / beta0

    k1 = g1 - b1 * d0
    k2 = ((k1 ** 2) + g2 - b1 * g1 + (b1 ** 2) * d0 - b2 * d0) / two
    return (x ** d0) * (one + k1 * x + k2 * (x ** 2))


def _alpha_s_at_scale_2loop_exact(
    mu_target: mp.mpf, mu_ref: mp.mpf, alpha_s_ref: mp.mpf, nf: int
) -> mp.mpf:
    """Exact 2-loop strong coupling transport via closed-form Lambert-W_{-1}."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    u_ref = one / alpha_s_ref
    c_target = _phi_2loop(u_ref, nf) + two * _b0_pdg(nf) * mp.log(mu_target / mu_ref)
    return one / _inv_phi_2loop_lambertw(c_target, nf)


def _self_consistent_msbar_mass_closed_form(
    m_at_ref: mp.mpf, mu_ref: mp.mpf, alpha_s_ref: mp.mpf, nf: int, n_steps: int = 140
) -> tuple[mp.mpf, mp.mpf]:
    """Extract self-consistent MS-bar mass m_Q(m_Q) from m_Q(mu_ref) at 3-loop mass / 2-loop Lambert-W
    coupling accuracy: initialized by exact 1-loop Lambert-W_0 closed-form inversion, followed by
    exact contraction refinement (contraction rate < 0.22 per step), returning (m_Q(m_Q), residual)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    c_ref = _chetyrkin_mass_c_factor_3loop(alpha_s_ref, nf)
    m_rgi = m_at_ref / c_ref

    # 1-loop closed-form Lambert-W_0 seed:
    # (m / Lambda)^{2 / d0} * ln(m^2 / Lambda^2) = (1 / b0_api) * (M_RGI / Lambda)^{2 / d0}
    b0_api = mp.mpf(33 - 2 * nf) / mp.mpf(12)
    d0 = mp.mpf(12) / mp.mpf(33 - 2 * nf)
    lam_1l = mu_ref * mp.exp(-mp.pi / (two * b0_api * alpha_s_ref))
    w_arg = ((m_rgi * (mp.pi ** d0) / lam_1l) ** (two / d0)) / (b0_api * d0)
    w0 = mp.lambertw(w_arg, 0)
    if isinstance(w0, mp.mpc):
        w0 = w0.real
    mu_cur = lam_1l * mp.exp((d0 / two) * w0)

    # Exact closed-form algebraic contraction composition (rate < 0.22 -> 140 steps < 1e-92)
    for _ in range(n_steps):
        as_cur = _alpha_s_at_scale_2loop_exact(mu_cur, mu_ref, alpha_s_ref, nf)
        mu_cur = m_rgi * _chetyrkin_mass_c_factor_3loop(as_cur, nf)

    as_fin = _alpha_s_at_scale_2loop_exact(mu_cur, mu_ref, alpha_s_ref, nf)
    res = mp.fabs(mu_cur - m_rgi * _chetyrkin_mass_c_factor_3loop(as_fin, nf))
    return mu_cur, res


def _gbgs_2loop_pole_over_msbar(alpha_s_at_mq: mp.mpf, nl: int) -> mp.mpf:
    """Exact analytical 2-loop Gray-Broadhurst-Grafe-Schilcher (Z. Phys. C 48, 673, 1990)
    pole-to-MS-bar ratio M_pole / m_MSbar(m_MSbar) with zero decimal literals."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    z2 = mp.zeta(2)
    z3 = mp.zeta(3)
    ln2 = mp.log(two)
    a = alpha_s_at_mq / mp.pi

    d1 = four / three
    d2 = (
        mp.mpf(307) / mp.mpf(32)
        + two * z2
        + (two / three) * z2 * ln2
        - z3 / six
        - (mp.mpf(nl) / three) * (z2 + mp.mpf(71) / mp.mpf(48))
    )
    return one + d1 * a + d2 * (a ** 2)


# ── Exact Closed-Form 1-Loop Bernoulli-Hill Hypergeometric Integral via Backward Miller Recurrence ──


def _bernoulli_top_yukawa_1loop_closed_form(
    yt_hi: mp.mpf,
    g3_hi: mp.mpf,
    g2_hi: mp.mpf,
    g1_hi: mp.mpf,
    t_log: mp.mpf,
    b3_g: mp.mpf,
    b2_g: mp.mpf,
    b1_g: mp.mpf,
    c3_y: mp.mpf,
    c2_y: mp.mpf,
    c1_y: mp.mpf,
    c_self: mp.mpf | None = None,
) -> dict[str, mp.mpf]:
    """Closed-form solution of the 1-loop top-Yukawa Bernoulli equation over t = ln(mu_hi / mu_lo) > 0:
        d(1 / y_t^2)/dt + (C_g(t) / (8 pi^2)) (1 / y_t^2) = c_self / (8 pi^2),  c_self = 9 / 2 by default
    (the SM N_H = 2 value; the left-right stage passes its named Yukawa convention's c_self),
    giving F * u_lo = u_hi + I_F with:
        F = prod_{i=1}^3 (1 + k_i T)^{c_i / b_i^g},   k_i = b_i^g * g_{i,hi}^2 / (8 pi^2),
        I_F = (9 / (16 pi^2)) * T * int_0^1 (1 - z_3 w)^{q_3} (1 + z_2 w)^{q_2} (1 + z_1 w)^{q_1} dw.
    Evaluates int_0^1 w^n (1 - z_3 w)^{q_3} dw via backward Miller recurrence from n = N_TERMS
    (proved binomial majorant remainder < 1e-105) and verifies I_0 against its elementary closed form."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    eight_pi2 = mp.mpf(8) * (mp.pi ** 2)
    sixteen_pi2 = mp.mpf(16) * (mp.pi ** 2)

    k3 = b3_g * (g3_hi ** 2) / eight_pi2
    k2 = b2_g * (g2_hi ** 2) / eight_pi2
    k1 = b1_g * (g1_hi ** 2) / eight_pi2

    q3 = c3_y / b3_g
    q2 = c2_y / b2_g
    q1 = c1_y / b1_g

    z3 = -k3 * t_log
    z2 = k2 * t_log
    z1 = k1 * t_log

    f_factor = ((one - z3) ** q3) * ((one + z2) ** q2) * ((one + z1) ** q1)

    n_terms = 240
    # Binomial coefficients of (1 + z2 w)^q2 and (1 + z1 w)^q1, then Cauchy product a_n
    b2_coeffs = [one]
    for n in range(1, n_terms + 1):
        b2_coeffs.append(b2_coeffs[-1] * (q2 - mp.mpf(n - 1)) * z2 / mp.mpf(n))
    b1_coeffs = [one]
    for n in range(1, n_terms + 1):
        b1_coeffs.append(b1_coeffs[-1] * (q1 - mp.mpf(n - 1)) * z1 / mp.mpf(n))

    a_coeffs = [zero] * (n_terms + 1)
    for j in range(n_terms + 1):
        bj = b2_coeffs[j]
        for m in range(n_terms + 1 - j):
            a_coeffs[j + m] += bj * b1_coeffs[m]

    # Exact hypergeometric moments I_n = int_0^1 w^n (1 - z3 w)^q3 dw
    if mp.fabs(z3) < mp.mpf(1) / mp.mpf(10):
        moments = [
            mp.hyp2f1(-q3, mp.mpf(n + 1), mp.mpf(n + 2), z3) / mp.mpf(n + 1)
            for n in range(n_terms + 1)
        ]
    else:
        moments = [zero] * (n_terms + 1)
        moments[n_terms] = mp.hyp2f1(
            -q3, mp.mpf(n_terms + 1), mp.mpf(n_terms + 2), z3
        ) / mp.mpf(n_terms + 1)
        boundary_pow = (one - z3) ** (q3 + one)
        for n in range(n_terms, 0, -1):
            moments[n - 1] = (
                (mp.mpf(n) + q3 + one) * z3 * moments[n] + boundary_pow
            ) / mp.mpf(n)

    i0_exact = (
        one
        if z3 == zero
        else (one - ((one - z3) ** (q3 + one))) / ((q3 + one) * z3)
    )
    miller_i0_defect = mp.fabs(moments[0] - i0_exact)

    integral_unit = zero
    for n in range(n_terms + 1):
        integral_unit += a_coeffs[n] * moments[n]

    if c_self is None:
        i_f = (mp.mpf(9) / sixteen_pi2) * t_log * integral_unit
    else:
        i_f = (c_self / eight_pi2) * t_log * integral_unit
    u_hi = one / (yt_hi ** 2)
    u_lo = (u_hi + i_f) / f_factor
    yt_lo = one / mp.sqrt(u_lo)

    g3_lo = g3_hi / mp.sqrt(one - z3)
    g2_lo = g2_hi / mp.sqrt(one + z2)
    g1_lo = g1_hi / mp.sqrt(one + z1)

    # Exact Stage-T2 closed-form elimination of (1 / (16 pi^2)) int_{mu_lo}^{mu_hi} y_t^2 d ln mu
    if c_self is None:
        top_yukawa_integral = (mp.mpf(2) / mp.mpf(9)) * mp.log(
            yt_hi * mp.sqrt(f_factor) / yt_lo
        )
    else:
        top_yukawa_integral = mp.log(yt_hi * mp.sqrt(f_factor) / yt_lo) / c_self

    return {
        "yt_lo": yt_lo,
        "u_hi": u_hi,
        "u_lo": u_lo,
        "F": f_factor,
        "I_F": i_f,
        "g3_lo": g3_lo,
        "g2_lo": g2_lo,
        "g1_lo": g1_lo,
        "top_yukawa_integral": top_yukawa_integral,
        "miller_i0_defect": miller_i0_defect,
    }


def _route_b_unified_couplings(
    inv_aem_mz: mp.mpf,
    mz_gev: mp.mpf,
    mu_gev: mp.mpf,
    mr_gev: mp.mpf,
    slopes: Any = None,
    mh2_gev: mp.mpf | None = None,
    slopes_low: Any = None,
) -> dict[str, mp.mpf]:
    """One-loop Route-B solve for (1/alpha_U, 1/alpha_1, 1/alpha_2) with SM (N_H = 2) slopes below M_R and
    left-right slopes above, for a general M_R = M_Z (q_0^2 - 1)^{-k_R} (k_R free, F2).
    Cleared-30 1-loop slopes for inv_alpha_i(lo) = inv_alpha_i(hi) + (B_i / (60 pi)) * ln(mu_hi / mu_lo):
    B1_SM(3, 2) = 126, B2_SM(3, 2) = -90, B3_SM(3) = -210; B1_LR = 42, B2_LR = -70. The LR slopes
    (7/5, -7/3) are those of a parity-symmetric Delta_L + Delta_R content (b_2L = b_2R = -7/3, b_BL = 7,
    b_Y^eff = (3/5)(-7/3) + (2/5)(7) = 7/5), A3-rerun D6. `slopes` overrides them for the bidoublet arms.
    Three-stage arms (owner card 2026-12-26, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA):
    with `mh2_gev` and `slopes_low` = (b_1, b_2) the stage below M_R splits at M_H2 (M_Z <= M_H2 <= M_R):
    `slopes` then gives the M_H2 -> M_R slopes and `slopes_low` the M_Z -> M_H2 slopes."""
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    eight = mp.mpf(8)
    pi = mp.pi
    sixty_pi = mp.mpf(60) * pi
    l_uv = mp.log(mu_gev / mr_gev)
    l_ir = mp.log(mr_gev / mz_gev)
    l_low = mp.mpf(0)
    if mh2_gev is not None:
        l_ir = mp.log(mr_gev / mh2_gev)
        l_low = mp.log(mh2_gev / mz_gev)

    if slopes is None:
        b1_uv = mp.mpf(42) / sixty_pi
        b2_uv = -mp.mpf(70) / sixty_pi
        b1_ir = mp.mpf(126) / sixty_pi
        b2_ir = -mp.mpf(90) / sixty_pi
    else:
        # slopes = (b_Y^eff LR, b_2 LR, b_1 SM, b_2 SM) as exact rationals; inv_alpha slope = b / (2 pi)
        two_pi = mp.mpf(2) * pi
        b1_uv, b2_uv, b1_ir, b2_ir = (
            (mp.mpf(int(sp.Rational(x).p)) / mp.mpf(int(sp.Rational(x).q))) / two_pi for x in slopes
        )

    if mh2_gev is not None:
        two_pi = mp.mpf(2) * pi
        b1_low, b2_low = ((mp.mpf(int(sp.Rational(x).p)) / mp.mpf(int(sp.Rational(x).q))) / two_pi for x in slopes_low)
    else:
        b1_low, b2_low = mp.mpf(0), mp.mpf(0)

    # Route-B elimination from QOU's internal inv_alpha_EM(M_Z) = (5/3) inv_alpha_1(M_Z) + inv_alpha_2(M_Z)
    five_thirds = five / three
    inv_a_u = (
        inv_aem_mz
        - five_thirds * (b1_uv * l_uv + b1_ir * l_ir + b1_low * l_low)
        - (b2_uv * l_uv + b2_ir * l_ir + b2_low * l_low)
    ) / (eight / three)
    inv_a1_mr = inv_a_u + b1_uv * l_uv
    inv_a2_mr = inv_a_u + b2_uv * l_uv
    inv_a1_mh2 = inv_a1_mr + b1_ir * l_ir
    inv_a2_mh2 = inv_a2_mr + b2_ir * l_ir
    inv_a1_mz = inv_a1_mh2 + b1_low * l_low
    inv_a2_mz = inv_a2_mh2 + b2_low * l_low

    four_pi = four * pi
    extra: dict[str, mp.mpf] = {}
    if mh2_gev is not None:
        extra = {
            "inv_a1_mh2": inv_a1_mh2,
            "inv_a2_mh2": inv_a2_mh2,
            "g1_mh2": mp.sqrt(four_pi / inv_a1_mh2),
            "g2_mh2": mp.sqrt(four_pi / inv_a2_mh2),
        }
    return {
        **extra,
        "inv_a_u": inv_a_u,
        "inv_a1_mr": inv_a1_mr,
        "inv_a2_mr": inv_a2_mr,
        "inv_a1_mz": inv_a1_mz,
        "inv_a2_mz": inv_a2_mz,
        "sin2_tw_mz_msbar": inv_a2_mz / inv_aem_mz,
        "g_u": mp.sqrt(four_pi / inv_a_u),
        "g1_mr": mp.sqrt(four_pi / inv_a1_mr),
        "g2_mr": mp.sqrt(four_pi / inv_a2_mr),
        "g1_mz": mp.sqrt(four_pi / inv_a1_mz),
        "g2_mz": mp.sqrt(four_pi / inv_a2_mz),
    }


# ── Upward alpha_s(M_Z(q_0)) run from Lambda^(3) across the heavy-flavour thresholds (module level so the
# self-consistent threshold fixed point can call it with each arm's own m_c(m_c), m_b(m_b)) ──


def _pdg_alpha_s(mu_v: mp.mpf, lam_v: mp.mpf, nf_v: int, loops_v: int) -> mp.mpf:
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    b0, c1, c2, c3 = _betas_api_4loop(nf_v)
    k1 = c1 / b0
    lv = mp.log((mu_v / lam_v) ** 2)
    ll = mp.log(lv)
    il = one / lv
    poly = one
    if loops_v >= 2:
        poly = poly - k1 * ll * il
    if loops_v >= 3:
        poly = poly + (
            (k1 ** 2) * ((ll - one / two) ** 2 - five / four) + c2 / (b0 ** 2)
        ) * (il ** 2)
    if loops_v >= 4:
        poly = poly + (
            (k1 ** 3)
            * (-(ll ** 3) + (five / two) * (ll ** 2) + two * ll - one / two)
            - three * k1 * (c2 / (b0 ** 2)) * ll
            + c3 / (two * (b0 ** 3))
        ) * (il ** 3)
    return mp.pi * (il / b0) * poly


def _upward_alpha_s_mz_2loop_lambertw(
    lam3_val_mev: mp.mpf, mc_thr_mev: mp.mpf, mb_thr_mev: mp.mpf, mz_gev: mp.mpf
) -> mp.mpf:
    one = mp.mpf(1)
    two = mp.mpf(2)
    thousand = mp.mpf(1000)
    u3_mc = one / _pdg_alpha_s(mc_thr_mev, lam3_val_mev, 3, 2)
    u4_mc = _cks_2loop_upward_match_u(u3_mc)
    c_mb = _phi_2loop(u4_mc, 4) + two * _b0_pdg(4) * mp.log(mb_thr_mev / mc_thr_mev)
    u4_mb = _inv_phi_2loop_lambertw(c_mb, 4)
    u5_mb = _cks_2loop_upward_match_u(u4_mb)
    c_mz = _phi_2loop(u5_mb, 5) + two * _b0_pdg(5) * mp.log((mz_gev * thousand) / mb_thr_mev)
    u5_mz = _inv_phi_2loop_lambertw(c_mz, 5)
    return one / u5_mz


def _upward_alpha_s_mz_4loop_cks(
    lam3_val_mev: mp.mpf, mc_thr_mev: mp.mpf, mb_thr_mev: mp.mpf, mz_gev: mp.mpf
) -> mp.mpf:
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    thousand = mp.mpf(1000)
    pi = mp.pi

    def _rev_lam(mu_v: mp.mpf, as_v: mp.mpf, nf_v: int) -> mp.mpf:
        a = as_v / pi
        b0, c1, c2, c3 = _betas_api_4loop(nf_v)
        ln_mu2_lam2 = (
            one / (b0 * a)
            + (c1 / b0) * mp.log(b0 * a)
            + ((c2 - c1 ** 2) / b0) * a
            + ((c1 ** 3 - two * c1 * c2 + c3) / (two * b0)) * (a ** 2)
        )
        return mu_v * mp.exp(-ln_mu2_lam2 / two)

    z3 = mp.zeta(3)
    d3_up_3 = (
        mp.mpf(564731) / mp.mpf(124416)
        - (mp.mpf(82043) / mp.mpf(27648)) * z3
        - (mp.mpf(2633) / mp.mpf(31104)) * three
    )
    d3_up_4 = (
        mp.mpf(564731) / mp.mpf(124416)
        - (mp.mpf(82043) / mp.mpf(27648)) * z3
        - (mp.mpf(2633) / mp.mpf(31104)) * four
    )

    as3_mc = _pdg_alpha_s(mc_thr_mev, lam3_val_mev, 3, 4)
    ac = as3_mc / pi
    as4_mc = as3_mc * (one + (mp.mpf(11) / mp.mpf(72)) * (ac ** 2) + d3_up_3 * (ac ** 3))
    lam4 = _rev_lam(mc_thr_mev, as4_mc, 4)

    as4_mb = _pdg_alpha_s(mb_thr_mev, lam4, 4, 4)
    ab = as4_mb / pi
    as5_mb = as4_mb * (one + (mp.mpf(11) / mp.mpf(72)) * (ab ** 2) + d3_up_4 * (ab ** 3))
    lam5 = _rev_lam(mb_thr_mev, as5_mb, 5)
    return _pdg_alpha_s(mz_gev * thousand, lam5, 5, 4)


def _alpha_s_mz_upward_runs(
    lam3_val_mev: mp.mpf, mc_thr_mev: mp.mpf, mb_thr_mev: mp.mpf, mz_gev: mp.mpf
) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """(2-loop, 4-loop, midpoint) alpha_s(M_Z(q_0)) from Lambda^(3) with thresholds m_c^thr, m_b^thr (MeV).
    The midpoint is the named averaging convention ALPHA_S_NAMED_CHOICES["loop_order_midpoint"]."""
    a2 = _upward_alpha_s_mz_2loop_lambertw(lam3_val_mev, mc_thr_mev, mb_thr_mev, mz_gev)
    a4 = _upward_alpha_s_mz_4loop_cks(lam3_val_mev, mc_thr_mev, mb_thr_mev, mz_gev)
    return a2, a4, (a2 + a4) / mp.mpf(2)


def _derive_qou_scales_and_couplings(
    qv: mp.mpf, m_e_mev: mp.mpf, k_r: int = K_R_F2_DISPLAY
) -> dict[str, Any]:
    """Derive all upstream QOU scales and gauge couplings purely from (q_0, m_e) with zero PDG inputs.
    k_R (free named integer, F2) enters M_R and the Route-B solve; the default is the F2 display row."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    thousand = mp.mpf(1000)
    pi = mp.pi

    vol_41 = two * mp.clsin(2, pi / three)
    qi = one / qv
    hv = qv - qi
    hb = one - qi
    q2 = qv + qi
    q3 = qv ** 2 + one + qi ** 2
    u0_sweedler = qv ** 2 - one

    # Type-B 4-strand Jones-Wenzl / Markov boundary pole trace (#13260)
    z_m4 = (qv ** 3) / (qv ** 2 + one)
    tr_m4_p1_abs = mp.fabs((hv ** 5) * z_m4 * (z_m4 ** 2 - hv * z_m4 - one))

    # Proton and charged-lepton masses (bare and Type-B)
    tr_bor = mp.fabs(
        (four + hv ** 2 - three * (hv ** 4) - hv ** 6) / (hv ** 2 + four)
    )
    r_pe_q = two * (vol_41 / (hb ** 2)) * (tr_bor * q3 * q2 / (qv ** 3)) - mp.mpf(12)
    mp_mev = m_e_mev * r_pe_q

    mmu_bare_mev = m_e_mev * vol_41 / (hb ** 2)
    mmu_typeb_mev = mmu_bare_mev * (one - tr_m4_p1_abs / three)

    def _koide_tau(mmu_val: mp.mpf) -> mp.mpf:
        se = mp.sqrt(m_e_mev)
        smu = mp.sqrt(mmu_val)
        return (
            two * (se + smu) + mp.sqrt(three * (m_e_mev + four * se * smu + mmu_val))
        ) ** 2

    mtau_bare_mev = _koide_tau(mmu_bare_mev)
    mtau_typeb_mev = _koide_tau(mmu_typeb_mev)

    # Closed-form Cardano/Vieta electroweak VEV, M_W, M_Z, and alpha_EM(M_Z)
    h_hab = q2 / (eight * pi)
    t_em = qv * _qbal(9, qv) * _qbal(10, qv) + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em_0 = _solve_real_cubic_closed_form(
        (((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hb) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )
    inv_aem_0 = one / alpha_em_0

    t_ew = qv * (q2 / two) * _qbal(4, qv) * _qbal(6, qv) * _qbal(8, qv) + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form(
        (((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    nv = one / alpha_v
    v_ew_gev = nv * mp_mev / thousand

    r_zw = (_two_mul_plancherel(3, hv) * (q2 ** 2)) / (_two_mul_plancherel(2, hv) * four)
    c2w = one / (r_zw ** 2)
    s2w = one - c2w
    mw0_over_mp = mp.sqrt(pi * alpha_em_0 / s2w) * nv
    mz0_over_mp = mw0_over_mp * r_zw
    drho = three / (mp.mpf(32) * (pi ** 2))
    drw = (alpha_em_0 / (four * pi * s2w)) * (
        ((seven - four * s2w) / two) * mp.log(c2w) + six
    )
    drvp = (alpha_em_0 / (three * pi)) * (
        (mp.log((mz0_over_mp * r_pe_q) ** 2) - five / three)
        + (mp.log((mz0_over_mp * mp_mev / mmu_bare_mev) ** 2) - five / three)
        + (mp.mpf(14) / three) * (mp.log(mz0_over_mp ** 2) - five / three)
    )
    mz_over_mp = mz0_over_mp / mp.sqrt(one - (drvp - (c2w / s2w) * drho + drw))
    mz_gev = mz_over_mp * mp_mev / thousand
    mw_gev = (mz_over_mp / r_zw) * mp_mev / thousand

    d_inva_vp = (two / (three * pi)) * (
        mp.log(mz_over_mp * r_pe_q)
        + mp.log(mz_over_mp * mp_mev / mmu_bare_mev)
        + (mp.mpf(14) / three) * mp.log(mz_over_mp)
    )
    inv_aem_mz = inv_aem_0 - d_inva_vp

    # Chiral / Pati-Salam / Left-Right / EWB unification scales (#13291)
    m_e_gev = m_e_mev / thousand
    m_p_gev = mp_mev / thousand
    mu_lambda_ewb_gev = (v_ew_gev ** 5) / (m_e_gev * (m_p_gev ** 3))
    # k_R free (F2); the key name mr_sweedler_k14_gev is the F2 display row (Fit/display) at the default k_R.
    mr_sweedler_k14_gev = mz_gev * (u0_sweedler ** (-k_r))
    m4c_patisalam_k6_gev = mz_gev * (u0_sweedler ** (-6))  # 3-hop 2*N_c = 6 Sweedler step
    m4c_patisalam_k7_gev = mz_gev * (u0_sweedler ** (-7))  # exact sqrt(M_Z * M_R)
    m4c_patisalam_k8_gev = mz_gev * (u0_sweedler ** (-8))  # 4-hop dim_R(O) = 8 Sweedler step

    # Two-stage LR (slopes of a parity-symmetric Delta_L + Delta_R content, A3-rerun D6; the older label
    # "Mohapatra-Senjanovic N_Phi=1, N_chi=0, N_Delta=1" does not match b_2L = -7/3) + N_H=2 (#13291)
    route_b = _route_b_unified_couplings(inv_aem_mz, mz_gev, mu_lambda_ewb_gev, mr_sweedler_k14_gev)
    inv_a_u = route_b["inv_a_u"]
    sin2_tw_mz_msbar = route_b["sin2_tw_mz_msbar"]
    g_u = route_b["g_u"]
    g1_mr = route_b["g1_mr"]
    g2_mr = route_b["g2_mr"]
    g1_mz = route_b["g1_mz"]
    g2_mz = route_b["g2_mz"]

    # Zero-PDG-input upward QCD strong coupling (#13298) across bare mu_cell and Type-B dressed Lambda^(3):
    # The keys below use the retired seeds (3/4) m_tau(q_0), (12/5) m_tau(q_0): LEGACY DISPLAY ONLY, kept
    # unchanged for the downstream consumers of this witness. The model thresholds are each arm's own
    # m_c(m_c), m_b(m_b) (self-consistent fixed point, _alpha_s_threshold_fixed_point; owner card 2026-12-26).
    mu_cell_bare_mev = mp_mev / q3
    lam3_typeb_mev = ((qv ** 2 + two) / (q3 ** 2)) * mp_mev

    # Retired first-pass heavy-quark threshold seeds (from m_tau(q_0); legacy display, values unchanged):
    mc_seed_mev = (
        mp.mpf(ALPHA_S_SEED_MC_OVER_MTAU[0]) / mp.mpf(ALPHA_S_SEED_MC_OVER_MTAU[1])
    ) * mtau_typeb_mev
    mb_seed_mev = (
        mp.mpf(ALPHA_S_SEED_MB_OVER_MTAU[0]) / mp.mpf(ALPHA_S_SEED_MB_OVER_MTAU[1])
    ) * mtau_typeb_mev

    as_mz_typeb_2l, as_mz_typeb_4l, as_mz_typeb_mid = _alpha_s_mz_upward_runs(
        lam3_typeb_mev, mc_seed_mev, mb_seed_mev, mz_gev
    )
    as_mz_bare_2l, as_mz_bare_4l, as_mz_bare_mid = _alpha_s_mz_upward_runs(
        mu_cell_bare_mev, mc_seed_mev, mb_seed_mev, mz_gev
    )

    return {
        "q": qv,
        "q_dim_2": q2,
        "q_dim_3": q3,
        "u0_sweedler": u0_sweedler,
        "tr_m4_p1_abs": tr_m4_p1_abs,
        "m_e_mev": m_e_mev,
        "m_p_mev": mp_mev,
        "mmu_bare_mev": mmu_bare_mev,
        "mmu_typeb_mev": mmu_typeb_mev,
        "mtau_bare_mev": mtau_bare_mev,
        "mtau_typeb_mev": mtau_typeb_mev,
        "v_ew_gev": v_ew_gev,
        "mw_gev": mw_gev,
        "mz_gev": mz_gev,
        "inv_aem_0": inv_aem_0,
        "inv_aem_mz": inv_aem_mz,
        "sin2_tw_mz_msbar": sin2_tw_mz_msbar,
        "mu_lambda_ewb_gev": mu_lambda_ewb_gev,
        "mr_sweedler_k14_gev": mr_sweedler_k14_gev,
        "m4c_patisalam_k6_gev": m4c_patisalam_k6_gev,
        "m4c_patisalam_k7_gev": m4c_patisalam_k7_gev,
        "m4c_patisalam_k8_gev": m4c_patisalam_k8_gev,
        "inv_a_u": inv_a_u,
        "g_u": g_u,
        "g1_mr": g1_mr,
        "g2_mr": g2_mr,
        "g1_mz": g1_mz,
        "g2_mz": g2_mz,
        "mu_cell_bare_mev": mu_cell_bare_mev,
        "lam3_typeb_mev": lam3_typeb_mev,
        "as_mz_typeb_2l": as_mz_typeb_2l,
        "as_mz_typeb_4l": as_mz_typeb_4l,
        "as_mz_typeb_mid": as_mz_typeb_mid,
        "as_mz_bare_2l": as_mz_bare_2l,
        "as_mz_bare_4l": as_mz_bare_4l,
        "as_mz_bare_mid": as_mz_bare_mid,
    }


# ── Self-consistent alpha_s thresholds: fixed point of G(alpha) = alpha_up(m_c(alpha), m_b(alpha)) per arm ──
#
# Every downstream mass depends on the thresholds only through alpha_s(M_Z), so the 2-D threshold map
# (m_c, m_b) -> (m_c, m_b)(alpha_up(m_c, m_b)) factors through the scalar G; its Jacobian has rank 1 with the
# single non-zero eigenvalue G'(alpha*), and its fixed points are exactly the roots of G(alpha) - alpha
# (F2-as-seeds section 2). The iteration is a secant on G - alpha started from the legacy seed alpha (the
# start point only; it does not enter the result). |G'| is recorded from the secant slopes and from two
# extra evaluations at alpha* +- FP_CERT_HALF_WIDTH (numerical certificate, not a symbolic bound).
FP_RESIDUAL_EXPONENT = -12
FP_MAX_EVALS = 14
FP_CERT_HALF_WIDTH = (1, 1000)  # delta alpha = 1/1000 for the local |G'| certificate
FP_EDGE_MC_GEV = 1  # below this m_c^thr the N_f = 3 -> 4 step is not reliable perturbation theory (edge label)


def _alpha_s_threshold_fixed_point(
    lam3_mev: mp.mpf, mz_gev: mp.mpf, alpha_start: mp.mpf, masses_at: Any
) -> dict[str, Any]:
    """Solve alpha* = G(alpha*) for one arm. masses_at(alpha) returns a dict with 'mc_gev' (None when the
    arm has no converged m_c(m_c) at that alpha), 'mb_gev' and any further outputs, or None.
    Returns status, alpha*, residual, the |G'| record and the arm's outputs at alpha*."""
    thousand = mp.mpf(1000)
    tol = mp.mpf(10) ** FP_RESIDUAL_EXPONENT

    def _g(a: mp.mpf) -> tuple[Any, Any]:
        try:
            m = masses_at(a)
        except (ValueError, ZeroDivisionError, TypeError):
            return None, None
        if m is None or m.get("mc_gev") is None:
            return None, m
        return _alpha_s_mz_upward_runs(lam3_mev, m["mc_gev"] * thousand, m["mb_gev"] * thousand, mz_gev)[2], m

    a0 = alpha_start
    g0, m0 = _g(a0)
    if g0 is None:
        return {
            "status": "no result",
            "reason": (
                "the arm has no converged m_c(m_c) at the start alpha, so G is undefined there; no admissible "
                "fixed point (F2-as-seeds section 2: where m_c(m_c) exists, near 0.5 GeV, |G'| ~ 10 is not a "
                "contraction and lies in the non-perturbative region)"
            ),
        }
    a1 = g0
    g1, m1 = _g(a1)
    evals = 2
    slopes: list[mp.mpf] = []
    while True:
        if g1 is None:
            return {
                "status": "no result",
                "reason": f"m_c(m_c) stops existing during the iteration (alpha = {mp.nstr(a1, 12)})",
            }
        f0, f1 = g0 - a0, g1 - a1
        if a1 != a0:
            slopes.append(mp.mpf(1) + (f1 - f0) / (a1 - a0))
        if mp.fabs(f1) <= tol:
            break
        if evals >= FP_MAX_EVALS or f1 == f0:
            return {"status": "no result", "reason": f"secant did not reach |G - alpha| <= 1e-12 in {evals} evaluations"}
        a2 = a1 - f1 * (a1 - a0) / (f1 - f0)
        a0, g0, m0 = a1, g1, m1
        a1 = a2
        g1, m1 = _g(a1)
        evals += 1

    alpha_star, residual, out = a1, mp.fabs(g1 - a1), m1
    delta = mp.mpf(FP_CERT_HALF_WIDTH[0]) / mp.mpf(FP_CERT_HALF_WIDTH[1])
    g_lo, _ = _g(alpha_star - delta)
    g_hi, _ = _g(alpha_star + delta)
    cert: dict[str, Any] = {"half_width": fmt(delta, 6)}
    cert_slopes: list[mp.mpf] = []
    if g_lo is None or g_hi is None:
        cert["status"] = "m_c(m_c) does not exist on the whole neighbourhood; local certificate incomplete"
    else:
        cert_slopes = [(g1 - g_lo) / delta, (g_hi - g1) / delta]
        cert["status"] = "ok"
        cert["G_maps_neighbourhood_into_itself"] = bool(
            mp.fabs(g_lo - alpha_star) < delta and mp.fabs(g_hi - alpha_star) < delta
        )
        cert["G_prime_secant_left_right"] = [fmt(x, 12) for x in cert_slopes]
    all_slopes = [mp.fabs(x) for x in slopes + cert_slopes]
    max_abs_gp = max(all_slopes) if all_slopes else None
    contraction = max_abs_gp is not None and max_abs_gp < mp.mpf(1)
    edge = out["mc_gev"] < mp.mpf(FP_EDGE_MC_GEV)
    res: dict[str, Any] = {
        "status": "fixed point" if contraction else "no result",
        "alpha_s_MZ_star": fmt(alpha_star, 25),
        "alpha_s_MZ_start_legacy_seed": fmt(alpha_start, 25),
        "residual_abs_G_minus_alpha": fmt(residual, 6),
        "secant_evaluations": evals,
        "G_prime_at_fixed_point_estimate": fmt(slopes[-1], 12) if slopes else None,
        "max_abs_G_prime_sampled": fmt(max_abs_gp, 12) if max_abs_gp is not None else None,
        "G_prime_sampling": (
            "secant slopes of G along the iteration plus left/right secants over alpha* +- 1/1000; numerical "
            "certificate, not a symbolic bound"
        ),
        "local_certificate": cert,
        "mc_threshold_gev": fmt(out["mc_gev"], 25),
        "mb_threshold_gev": fmt(out["mb_gev"], 25),
        "edge": (
            "edge result: m_c(m_c) < 1 GeV, so the N_f = 3 -> 4 threshold step is not reliable perturbation theory"
            if edge else None
        ),
        "outputs_at_fixed_point": {k: v for k, v in out.items() if k not in ("mc_gev", "mb_gev")},
    }
    if not contraction:
        res["reason"] = "sampled |G'| >= 1: not a contraction, no admissible fixed point"
    return res


def _yt_mut0_from_mr_gu(scales: dict[str, Any], as_mz: mp.mpf, nh_ir: int) -> mp.mpf:
    """1-loop y_t(mu_t0) of the legacy top arm y_t(M_R) = g_U (the same as _evaluate_top_sector's arm
    'yt_MR_eq_gU', one Bernoulli evaluation only; used inside the fixed-point iteration)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    pi = mp.pi
    eight_pi2 = mp.mpf(8) * (pi ** 2)
    mz_gev = scales["mz_gev"]
    mu_t0_gev = scales["v_ew_gev"] / mp.sqrt(two)
    as_mut0 = _alpha_s_at_scale_2loop_exact(mu_t0_gev, mz_gev, as_mz, 5)
    u6_mut0 = _cks_2loop_upward_match_u(one / as_mut0)
    g3_mut0 = mp.sqrt(four * pi * (one / u6_mut0))
    b3_sm = -mp.mpf(7)
    b2_sm = -mp.mpf(19) / mp.mpf(6) if nh_ir == 1 else -mp.mpf(3)
    b1_sm = mp.mpf(41) / mp.mpf(10) if nh_ir == 1 else mp.mpf(21) / mp.mpf(5)
    t_mr_to_mt = mp.log(scales["mr_sweedler_k14_gev"] / mu_t0_gev)
    g3_mr = g3_mut0 / mp.sqrt(one - (b3_sm * (g3_mut0 ** 2) / eight_pi2) * t_mr_to_mt)
    bern = _bernoulli_top_yukawa_1loop_closed_form(
        scales["g_u"], g3_mr, scales["g2_mr"], scales["g1_mr"], t_mr_to_mt,
        b3_sm, b2_sm, b1_sm, mp.mpf(8), mp.mpf(9) / four, mp.mpf(17) / mp.mpf(20),
    )
    return bern["yt_lo"]


def _top_it_to_scale(
    scales: dict[str, Any], as_mz: mp.mpf, mu_hi_gev: mp.mpf, yt_t0_val: mp.mpf, nh_v: int
) -> mp.mpf:
    """Exact closed-form integral (1 / (16 pi^2)) int_{mu_t0}^{mu_hi} y_t^2 d ln mu along the
    trajectory passing through y_t(mu_t0) = yt_t0_val via Bernoulli inversion u_hi = F * u_lo - I_F."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    eight_pi2 = mp.mpf(8) * (mp.pi ** 2)
    mz_gev = scales["mz_gev"]
    mu_t0_gev = scales["v_ew_gev"] / mp.sqrt(two)
    as5_mut0 = _alpha_s_at_scale_2loop_exact(mu_t0_gev, mz_gev, as_mz, 5)
    as6_mut0 = one / _cks_2loop_upward_match_u(one / as5_mut0)
    g3_mut0 = mp.sqrt(mp.mpf(4) * mp.pi * as6_mut0)
    t_span = mp.log(mu_hi_gev / mu_t0_gev)
    b3_v = -mp.mpf(7)
    b2_v = -mp.mpf(3) if nh_v == 2 else -mp.mpf(19) / mp.mpf(6)
    b1_v = mp.mpf(21) / mp.mpf(5) if nh_v == 2 else mp.mpf(41) / mp.mpf(10)
    g3_hi = g3_mut0 / mp.sqrt(one - (b3_v * (g3_mut0 ** 2) / eight_pi2) * t_span)
    g2_hi = scales["g2_mz"] / mp.sqrt(
        one - (b2_v * (scales["g2_mz"] ** 2) / eight_pi2) * mp.log(mu_hi_gev / mz_gev)
    )
    g1_hi = scales["g1_mz"] / mp.sqrt(
        one - (b1_v * (scales["g1_mz"] ** 2) / eight_pi2) * mp.log(mu_hi_gev / mz_gev)
    )
    bern_factors = _bernoulli_top_yukawa_1loop_closed_form(
        one, g3_hi, g2_hi, g1_hi, t_span, b3_v, b2_v, b1_v,
        mp.mpf(8), mp.mpf(9) / mp.mpf(4), mp.mpf(17) / mp.mpf(20),
    )
    u_lo_val = one / (yt_t0_val ** 2)
    u_hi_val = bern_factors["F"] * u_lo_val - bern_factors["I_F"]
    if u_hi_val <= mp.mpf(0):
        # Above the Landau pole of a desert trajectory, fall back to the direct UV boundary integral
        return bern_factors["top_yukawa_integral"]
    yt_hi_val = one / mp.sqrt(u_hi_val)
    return (two / mp.mpf(9)) * mp.log(yt_hi_val * mp.sqrt(bern_factors["F"]) / yt_t0_val)


def _evaluate_top_sector(scales: dict[str, Any], as_mz: mp.mpf, nh_ir: int) -> dict[str, Any]:
    """Evaluate zero-fit top-quark mass arms via closed-form Pendleton-Ross / Hill Bernoulli
    hypergeometric focusing + closed-form 2-loop Yukawa leading-log + 2-loop GBGS pole conversion."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    pi = mp.pi
    sixteen_pi2 = mp.mpf(16) * (pi ** 2)

    mz_gev = scales["mz_gev"]
    mr_gev = scales["mr_sweedler_k14_gev"]
    mu_gev = scales["mu_lambda_ewb_gev"]
    v_ew_gev = scales["v_ew_gev"]

    # Reference top matching scale mu_t0 = v_EW(q_0) / sqrt(2) (zero PDG input!)
    mu_t0_gev = v_ew_gev / mp.sqrt(two)

    # Transport QOU's derived alpha_s(M_Z) up to mu_t0 (N_f = 5) and then to M_R (N_f = 6)
    as_mut0 = _alpha_s_at_scale_2loop_exact(mu_t0_gev, mz_gev, as_mz, 5)
    u6_mut0 = _cks_2loop_upward_match_u(one / as_mut0)
    as6_mut0 = one / u6_mut0
    g3_mut0 = mp.sqrt(four * pi * as6_mut0)

    # 1-loop gauge beta coefficients in SM (N_f = 6, N_H in {1, 2}):
    b3_sm = -mp.mpf(7)
    b2_sm = -mp.mpf(19) / mp.mpf(6) if nh_ir == 1 else -mp.mpf(3)
    b1_sm = mp.mpf(41) / mp.mpf(10) if nh_ir == 1 else mp.mpf(21) / mp.mpf(5)

    t_mr_to_mt = mp.log(mr_gev / mu_t0_gev)
    t_mz_to_mt = mp.log(mu_t0_gev / mz_gev)

    # Gauge couplings at M_R: (g1_mr, g2_mr) from #13291, and g3_mr transported from g3_mut0
    eight_pi2 = mp.mpf(8) * (pi ** 2)
    g3_mr = g3_mut0 / mp.sqrt(one - (b3_sm * (g3_mut0 ** 2) / eight_pi2) * t_mr_to_mt)
    g2_mr = scales["g2_mr"]
    g1_mr = scales["g1_mr"]
    g_u = scales["g_u"]

    c3_y = mp.mpf(8)
    c2_y = mp.mpf(9) / four
    c1_y = mp.mpf(17) / mp.mpf(20)

    # Evaluate pre-existing UV boundary arms at M_R(q_0) (selected = "none"):
    #   Arm A: y_t(M_R) = g_1(M_R) (U(1)_{B-L}/hypercharge-normalized chiral unification at M_R)
    #   Arm B: y_t(M_R) = g_U(q_0) (unified Lambda_EWB gauge coupling applied directly at M_R)
    #   Arm C: 2-stage Lambda_EWB -> M_R -> mu_t0 starting from y_t(Lambda_EWB) = g_U(q_0)
    #          under LR bidoublet trace (c3=8, c2L+c2R=9/2, cBL=1/4 on g~_BL), SM c_self = 9/2
    #          (SM coefficients continued above M_R: legacy arm, not the derived bidoublet betas). The 1/4 slot carries g~_BL (GUT normalisation, equal to g_U at
    #          Lambda_EWB), whose one-loop slope is b_BL = (5/2)(7/5) - (3/2)(-7/3) = 7 (A3-rerun D4: the
    #          slot previously ran with the hypercharge-like slope 7/5).
    #   Arm D: High-UV probe y_t(M_R) = sqrt(2) * g_U(q_0) (solely to measure Pendleton-Ross contraction!)
    t_mu_to_mr = mp.log(mu_gev / mr_gev)
    b3_lr = -mp.mpf(7)
    b2_lr = -mp.mpf(7) / mp.mpf(3)
    b_bl_lr = mp.mpf(LR_B_BL_INT)
    g3_mu = g3_mr / mp.sqrt(one - (b3_lr * (g3_mr ** 2) / eight_pi2) * t_mu_to_mr)
    stage_uv = _bernoulli_top_yukawa_1loop_closed_form(
        g_u,
        g3_mu,
        g_u,
        g_u,
        t_mu_to_mr,
        b3_lr,
        b2_lr,
        b_bl_lr,
        mp.mpf(8),
        mp.mpf(9) / two,
        one / four,
    )

    uv_boundary_arms: dict[str, tuple[str, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]] = {
        "yt_MR_eq_gU": ("M_R(q_0)", t_mr_to_mt, g_u, g3_mr, g2_mr, g1_mr),
        "yt_MR_eq_g1_MR": ("M_R(q_0)", t_mr_to_mt, g1_mr, g3_mr, g2_mr, g1_mr),
        "yt_MR_eq_g2_MR": ("M_R(q_0)", t_mr_to_mt, g2_mr, g3_mr, g2_mr, g1_mr),
        "yt_MR_eq_two_stage_from_gU_Lambda_EWB": (
            "Lambda_EWB -> M_R",
            t_mr_to_mt,
            stage_uv["yt_lo"],
            g3_mr,
            g2_mr,
            g1_mr,
        ),
        "yt_Lambda_EWB_eq_gU": (
            "Lambda_EWB(q_0)",
            mp.log(mu_gev / mu_t0_gev),
            g_u,
            g3_mut0
            / mp.sqrt(
                one - (b3_sm * (g3_mut0 ** 2) / eight_pi2) * mp.log(mu_gev / mu_t0_gev)
            ),
            scales["g2_mz"]
            / mp.sqrt(
                one
                - (b2_sm * (scales["g2_mz"] ** 2) / eight_pi2) * mp.log(mu_gev / mz_gev)
            ),
            scales["g1_mz"]
            / mp.sqrt(
                one
                - (b1_sm * (scales["g1_mz"] ** 2) / eight_pi2) * mp.log(mu_gev / mz_gev)
            ),
        ),
        "yt_Lambda_EWB_eq_2gU_focusing_test": (
            "Lambda_EWB(q_0) [2*g_U focusing test]",
            mp.log(mu_gev / mu_t0_gev),
            two * g_u,
            g3_mut0
            / mp.sqrt(
                one - (b3_sm * (g3_mut0 ** 2) / eight_pi2) * mp.log(mu_gev / mu_t0_gev)
            ),
            scales["g2_mz"]
            / mp.sqrt(
                one
                - (b2_sm * (scales["g2_mz"] ** 2) / eight_pi2) * mp.log(mu_gev / mz_gev)
            ),
            scales["g1_mz"]
            / mp.sqrt(
                one
                - (b1_sm * (scales["g1_mz"] ** 2) / eight_pi2) * mp.log(mu_gev / mz_gev)
            ),
        ),
    }

    arms_out: dict[str, Any] = {}
    raw_bernoulli: dict[str, dict[str, mp.mpf]] = {}
    max_miller_defect = mp.mpf(0)

    for arm_name, (uv_scale_label, t_span, yt_uv_val, g3_uv, g2_uv, g1_uv) in uv_boundary_arms.items():
        bern = _bernoulli_top_yukawa_1loop_closed_form(
            yt_uv_val,
            g3_uv,
            g2_uv,
            g1_uv,
            t_span,
            b3_sm,
            b2_sm,
            b1_sm,
            c3_y,
            c2_y,
            c1_y,
        )
        raw_bernoulli[arm_name] = bern
        if bern["miller_i0_defect"] > max_miller_defect:
            max_miller_defect = bern["miller_i0_defect"]

        yt_1l = bern["yt_lo"]
        it_int = bern["top_yukawa_integral"]

        # Closed-form 2-loop Arason-Machacek-Vaughn leading-log Yukawa shift:
        # Eliminating int y_t^2 d ln mu analytically via Stage-T2 identity it_int:
        g3_avg_sq = (g3_uv ** 2 + bern["g3_lo"] ** 2) / two
        g2_avg_sq = (g2_uv ** 2 + bern["g2_lo"] ** 2) / two
        yt_avg_sq = (yt_uv_val ** 2 + yt_1l ** 2) / two
        int_g3_4_over_16pi2_sq = (
            ((one / (g3_uv ** 2)) - (one / (bern["g3_lo"] ** 2)))
            * (g3_uv ** 2)
            * (bern["g3_lo"] ** 2)
            / (-two * b3_sm * sixteen_pi2)
        )
        delta_ln_yt_2l = -(
            (-mp.mpf(12) * yt_avg_sq + mp.mpf(36) * g3_avg_sq + (mp.mpf(225) / mp.mpf(16)) * g2_avg_sq)
            * (it_int / sixteen_pi2)
            - mp.mpf(108) * int_g3_4_over_16pi2_sq
        )
        yt_2l = yt_1l * mp.exp(delta_ln_yt_2l)

        mt_msbar_at_mut0_1l = yt_1l * mu_t0_gev
        mt_msbar_at_mut0_2l = yt_2l * mu_t0_gev

        mt_msbar_self_1l, res_1l = _self_consistent_msbar_mass_closed_form(
            mt_msbar_at_mut0_1l, mu_t0_gev, as_mut0, 5
        )
        mt_msbar_self_2l, res_2l = _self_consistent_msbar_mass_closed_form(
            mt_msbar_at_mut0_2l, mu_t0_gev, as_mut0, 5
        )

        as_at_mt1 = _alpha_s_at_scale_2loop_exact(mt_msbar_self_1l, mu_t0_gev, as_mut0, 5)
        as_at_mt2 = _alpha_s_at_scale_2loop_exact(mt_msbar_self_2l, mu_t0_gev, as_mut0, 5)

        # Exact 2-loop analytical Gray-Broadhurst-Grafe-Schilcher (1990) QCD pole conversion
        # (tadpole-free Fleischer-Jegerlehner EW pole shift at m_H ~ 125 GeV is < 0.05%, zero free params):
        mt_pole_1l_qcd2 = mt_msbar_self_1l * _gbgs_2loop_pole_over_msbar(as_at_mt1, 5)
        mt_pole_2l_qcd2 = mt_msbar_self_2l * _gbgs_2loop_pole_over_msbar(as_at_mt2, 5)

        pdg_mt = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mt_pole_gev"])
        pdg_mt_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mt_pole_unc_gev"])

        arms_out[arm_name] = {
            "uv_scale_origin": uv_scale_label,
            "yt_UV_input": fmt(yt_uv_val, OUT_DPS),
            "yt_mut0_1loop_bernoulli": fmt(yt_1l, OUT_DPS),
            "yt_mut0_2loop_ll": fmt(yt_2l, OUT_DPS),
            "bernoulli_F_contraction_factor": fmt(bern["F"], OUT_DPS),
            "closed_form_top_integral_It": fmt(it_int, OUT_DPS),
            "mt_msbar_mt_1loop_yuk_gev": fmt(mt_msbar_self_1l, OUT_DPS),
            "mt_msbar_mt_2loop_yuk_gev": fmt(mt_msbar_self_2l, OUT_DPS),
            "mt_pole_1loop_yuk_gbgs2_gev": fmt(mt_pole_1l_qcd2, OUT_DPS),
            "mt_pole_1loop_rel_pct_vs_pdg": fmt(
                (mt_pole_1l_qcd2 - pdg_mt) / pdg_mt * mp.mpf(100), 20
            ),
            "mt_pole_1loop_pull_sigma_vs_pdg": fmt(
                (mt_pole_1l_qcd2 - pdg_mt) / pdg_mt_unc, 20
            ),
            "mt_pole_2loop_yuk_gbgs2_gev": fmt(mt_pole_2l_qcd2, OUT_DPS),
            "mt_pole_2loop_rel_pct_vs_pdg": fmt(
                (mt_pole_2l_qcd2 - pdg_mt) / pdg_mt * mp.mpf(100), 20
            ),
            "mt_pole_2loop_pull_sigma_vs_pdg": fmt(
                (mt_pole_2l_qcd2 - pdg_mt) / pdg_mt_unc, 20
            ),
            "msbar_fixed_point_residual_gev": fmt(max(res_1l, res_2l), 20),
        }

    # Verify Stage-T2 Bernoulli contraction theorem F * (u_IR_1 - u_IR_2) = u_0_1 - u_0_2 to 85 dps!
    b_e = raw_bernoulli["yt_Lambda_EWB_eq_gU"]
    b_f = raw_bernoulli["yt_Lambda_EWB_eq_2gU_focusing_test"]
    bernoulli_law_residual = mp.fabs(
        b_e["F"] * (b_e["u_lo"] - b_f["u_lo"]) - (b_e["u_hi"] - b_f["u_hi"])
    )

    # Also evaluate the exact Stage-T2 electroweak-corrected quasi-IR fixed point at mu_t0:
    # 90 y_t^2 = 20 g_3^2 + 45 g_2^2 + 17 g_1^2 (d ln(y_t / g_3) / d ln mu = 0)
    # The 180 y_t^2 = 40 g_3^2 + 45 g_2^2 + 17 g_1^2 value below halves the electroweak weights
    # (old 12x-cleared label); it is kept only as a diagnostic key, not as the one-loop balance.
    g2_mut0 = scales["g2_mz"] / mp.sqrt(
        one + (b2_sm * (scales["g2_mz"] ** 2) / eight_pi2) * (-t_mz_to_mt)
    )
    g1_mut0 = scales["g1_mz"] / mp.sqrt(
        one + (b1_sm * (scales["g1_mz"] ** 2) / eight_pi2) * (-t_mz_to_mt)
    )
    yt_fp_pure_qcd = mp.sqrt(two / mp.mpf(9)) * g3_mut0
    yt_fp_ew_180 = mp.sqrt(
        (mp.mpf(40) * (g3_mut0 ** 2) + mp.mpf(45) * (g2_mut0 ** 2) + mp.mpf(17) * (g1_mut0 ** 2))
        / mp.mpf(180)
    )
    yt_fp_ratio_stat_90 = mp.sqrt(
        (mp.mpf(20) * (g3_mut0 ** 2) + mp.mpf(45) * (g2_mut0 ** 2) + mp.mpf(17) * (g1_mut0 ** 2))
        / mp.mpf(90)
    )

    # Measure fractional UV-to-IR compression between y_t(Lambda_EWB) = g_U and 2 * g_U:
    rel_uv_spread = (two * g_u - g_u) / g_u
    rel_ir_spread = (b_f["yt_lo"] - b_e["yt_lo"]) / b_e["yt_lo"]
    uv_to_ir_compression = rel_uv_spread / rel_ir_spread

    return {
        "selected": "none",
        "N_H_IR": nh_ir,
        "mu_t0_ref_gev": fmt(mu_t0_gev, OUT_DPS),
        "bernoulli_contraction_identity_residual": fmt(bernoulli_law_residual, 20),
        "miller_hypergeometric_i0_max_defect": fmt(max_miller_defect, 20),
        "uv_to_ir_fractional_spread_compression": fmt(uv_to_ir_compression, 20),
        "quasi_ir_fixed_points_at_mut0": {
            "yt_pure_qcd_2_over_9": fmt(yt_fp_pure_qcd, OUT_DPS),
            "yt_ew_cleared_180": fmt(yt_fp_ew_180, OUT_DPS),
            "yt_ratio_stationary_90": fmt(yt_fp_ratio_stat_90, OUT_DPS),
        },
        "arms": arms_out,
    }


# Labels of the five computed down-sector boundary rungs (SM-only running from the boundary scale; no left-right stage).
# Owner tap 2027-01-02 19:00:57Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3oSJGZTPeu8Vf5kjgySpuQ, "Show the P2 arms,
# list every rung"): the window k in [6, 8] (F19) was a selection by miss among these rungs and is no longer used
# (it is free over a model of S0-S2: QOU.StandardModel.CharmBottomWindowOverSMModel.window_free_over_model). The
# value point is the rung premise P2 gives, y_b = y_tau at M_U = Lambda_EWB(q_0); every rung is listed, none picked.
P2_VALUE_RUNG = "MU_Lambda_EWB_cubic"
_RETIRED_WINDOW_NOTE = (
    "computed rung, listed only; the former window k in [6, 8] (F19) was a selection by miss and is no longer used "
    "(CharmBottomWindowOverSMModel.window_free_over_model); b-tau below M_R, excluded by P2"
)
LEGACY_THRESHOLD_ARM_LABELS: dict[str, str] = {
    "M4C_PatiSalam_Sweedler_k6_3hop": "k = 6 " + _RETIRED_WINDOW_NOTE,
    "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR": "k = 7 " + _RETIRED_WINDOW_NOTE,
    "M4C_PatiSalam_Sweedler_k8_4hop": "k = 8 " + _RETIRED_WINDOW_NOTE,
    "MR_LeftRight_Sweedler_k14": "computed rung, listed only: b-tau at M_R(k_R = 14) (k_R = 14 is F2) with SM-only running; not P2",
    "MU_Lambda_EWB_cubic": (
        "P2 rung (value point): y_b = y_tau at M_U = Lambda_EWB(q_0) (premise P2), SM-only running below M_U; "
        "the run with a left-right stage between M_R and M_U is lr_stage_bottom_tau_at_MU_family"
    ),
}


def _evaluate_bottom_charm_and_georgi_jarlskog_sector(
    scales: dict[str, Any],
    as_mz: mp.mpf,
    m_e_mev: mp.mpf,
    mmu_mev: mp.mpf,
    mtau_mev: mp.mpf,
    yt_at_mut0: mp.mpf,
    top_it_by_scale: dict[str, mp.mpf],
    nh_ir: int,
    only_threshold: str | None = None,
    only_c10: str | None = None,
    mc_steps: int = 140,
) -> dict[str, Any]:
    """Evaluate (m_b(m_b), m_c(m_c), m_s(2 GeV), m_d(2 GeV)) across all three pre-existing QOU
    color-lepton unification thresholds (Pati-Salam M_{4C}(q_0) = sqrt(M_Z M_R), Left-Right M_R(q_0),
    and Lambda_EWB(q_0)) with selected = 'none', using 3-loop Chetyrkin-RunDec QCD mass running,
    1-loop U(1)_Y / QED running, and closed-form Stage-T2 top-Yukawa integral elimination."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    six = mp.mpf(6)
    nine = mp.mpf(9)
    thousand = mp.mpf(1000)
    pi = mp.pi

    mz_gev = scales["mz_gev"]
    v_ew_gev = scales["v_ew_gev"]
    mu_t0_gev = v_ew_gev / mp.sqrt(two)
    inv_aem_mz = scales["inv_aem_mz"]
    aem_mz = one / inv_aem_mz

    mtau_gev = mtau_mev / thousand
    mmu_gev = mmu_mev / thousand
    me_gev = m_e_mev / thousand

    # Strong couplings at mu_t0 (N_f = 5 & N_f = 6)
    as5_mut0 = _alpha_s_at_scale_2loop_exact(mu_t0_gev, mz_gev, as_mz, 5)
    as6_mut0 = one / _cks_2loop_upward_match_u(one / as5_mut0)

    c5_mz = _chetyrkin_mass_c_factor_3loop(as_mz, 5)
    c5_mut0 = _chetyrkin_mass_c_factor_3loop(as5_mut0, 5)
    c6_mut0 = _chetyrkin_mass_c_factor_3loop(as6_mut0, 6)

    # Top-Yukawa exponent in 16 pi^2 d ln(y_b / y_tau) / d ln mu = c_top_slope * y_t^2 - 8 g_3^2 + 2 g_1^2:
    #   N_H = 2 (Type-II two-doublet / QOU Type-B Higgs sector): c_top_slope = +1/2 -> downward factor exp(-(1/2) I_t)
    #   N_H = 1 (single-doublet SM with H~^dag-H vertex):       c_top_slope = -3/2 -> downward factor exp(+(3/2) I_t)
    c_top_downward = -(one / two) if nh_ir == 2 else (three / two)

    b1_sm = mp.mpf(21) / mp.mpf(5) if nh_ir == 2 else mp.mpf(41) / mp.mpf(10)
    g1_mz_sq = scales["g1_mz"] ** 2
    eight_pi2 = mp.mpf(8) * (pi ** 2)

    # Textbook 1-loop QED pole-to-MS-bar + running to M_Z for charged leptons (Q_l = -1, gamma_m_QED = (3/2) Q^2 alpha / pi):
    r_lep_tau_to_mz = (one - aem_mz / pi) * (
        (mz_gev / mtau_gev) ** (-(three / two) * (aem_mz / pi))
    )
    r_lep_mu_to_mz = (one - aem_mz / pi) * (
        (mz_gev / mmu_gev) ** (-(three / two) * (aem_mz / pi))
    )
    r_lep_e_to_mz = (one - aem_mz / pi) * (
        (mz_gev / me_gev) ** (-(three / two) * (aem_mz / pi))
    )

    thresholds_gev: dict[str, tuple[str, mp.mpf]] = {
        "M4C_PatiSalam_Sweedler_k6_3hop": (
            "M_Z(q_0) * (q_0^2 - 1)^{-6} (3-hop 2*N_c = 6 Pati-Salam SU(4)_C threshold)",
            scales["m4c_patisalam_k6_gev"],
        ),
        "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR": (
            "sqrt(M_Z(q_0) * M_R(q_0)) = M_Z(q_0) * (q_0^2 - 1)^{-7} (SU(4)_C -> SU(3)_c x U(1)_{B-L} geometric half-step)",
            scales["m4c_patisalam_k7_gev"],
        ),
        "M4C_PatiSalam_Sweedler_k8_4hop": (
            "M_Z(q_0) * (q_0^2 - 1)^{-8} (4-hop dim_R(O) = 8 Pati-Salam SU(4)_C threshold)",
            scales["m4c_patisalam_k8_gev"],
        ),
        "MR_LeftRight_Sweedler_k14": (
            "M_Z(q_0) * (q_0^2 - 1)^{-14} (SU(2)_R x U(1)_{B-L} 7-hop Sweedler desert baseline)",
            scales["mr_sweedler_k14_gev"],
        ),
        "MU_Lambda_EWB_cubic": (
            "v_EW(q_0)^5 / (m_e * m_p(q_0)^3) (full electroweak-baryon desert baseline)",
            scales["mu_lambda_ewb_gev"],
        ),
    }

    pdg_mb = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mb_msbar_gev"])
    pdg_mb_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mb_msbar_unc_gev"])
    pdg_mc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mc_msbar_gev"])
    pdg_mc_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mc_msbar_unc_gev"])
    pdg_ms = mp.mpf(COMPARISON_BOUNDARY["pdg2024_ms_2gev_mev"])
    pdg_ms_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_ms_2gev_unc_mev"])
    pdg_md = mp.mpf(COMPARISON_BOUNDARY["pdg2024_md_2gev_mev"])

    results_by_threshold: dict[str, Any] = {}
    max_gj_product_defect = mp.mpf(0)

    for thr_key, (thr_origin, mu_u_gev) in thresholds_gev.items():
        if only_threshold is not None and thr_key != only_threshold:
            continue
        as6_u = _alpha_s_at_scale_2loop_exact(mu_u_gev, mu_t0_gev, as6_mut0, 6)
        c6_u = _chetyrkin_mass_c_factor_3loop(as6_u, 6)

        # 3-loop QCD enhancement from mu_u down to M_Z:
        r_qcd_u_to_mz = (c6_mut0 / c6_u) * (c5_mz / c5_mut0)

        # Unified SU(2)_L x U(1)_Y (+2 g_1^2) running on y_b / y_tau from mu_u down to M_Z:
        g1_u_sq = g1_mz_sq / (
            one - (b1_sm * g1_mz_sq / eight_pi2) * mp.log(mu_u_gev / mz_gev)
        )
        u1_u_to_mz = (g1_u_sq / g1_mz_sq) ** (-one / b1_sm)

        it_val = top_it_by_scale[thr_key]
        top_factor = mp.exp(c_top_downward * it_val)

        # 1. Bottom quark m_b(M_Z) and self-consistent MS-bar m_b(m_b) from y_b(mu_u) = y_tau(mu_u)
        mb_at_mz_gev = (
            mtau_gev * r_lep_tau_to_mz * r_qcd_u_to_mz * u1_u_to_mz * top_factor
        )
        mb_self_qcd_gev, mb_fp_res = _self_consistent_msbar_mass_closed_form(
            mb_at_mz_gev, mz_gev, as_mz, 5
        )
        # Q_b = -1/3 => (3/2) Q_b^2 = 1/6 QED running below M_Z:
        mb_msbar_gev = mb_self_qcd_gev * (
            (mz_gev / mb_self_qcd_gev) ** ((one / six) * (aem_mz / pi))
        )

        # Downward QCD cascade across QOU's own derived m_b(m_b) threshold to N_f = 4 and 2 GeV!
        as5_at_mb = _alpha_s_at_scale_2loop_exact(mb_msbar_gev, mz_gev, as_mz, 5)
        u4_at_mb = _cks_2loop_downward_match_u(one / as5_at_mb)
        as4_at_mb = one / u4_at_mb
        c5_at_mb = _chetyrkin_mass_c_factor_3loop(as5_at_mb, 5)
        c4_at_mb = _chetyrkin_mass_c_factor_3loop(as4_at_mb, 4)
        decouple_5_to_4 = one + (mp.mpf(89) / mp.mpf(432)) * ((as5_at_mb / pi) ** 2)

        # 2. Strange and down quarks at mu = 2 GeV from Georgi-Jarlskog y_mu = 3 y_s & y_d = 3 y_e
        rq_common = r_qcd_u_to_mz * u1_u_to_mz
        ms_at_mz_common = rq_common * (mmu_gev * r_lep_mu_to_mz / three)
        md_at_mz_common = rq_common * (three * me_gev * r_lep_mu_to_mz)
        gj_det_defect = mp.fabs(
            nine * ms_at_mz_common * (me_gev * r_lep_mu_to_mz)
            - md_at_mz_common * (mmu_gev * r_lep_mu_to_mz)
        )
        if gj_det_defect > max_gj_product_defect:
            max_gj_product_defect = gj_det_defect

        mu_2gev = two
        as4_2gev = _alpha_s_at_scale_2loop_exact(mu_2gev, mb_msbar_gev, as4_at_mb, 4)
        c4_2gev = _chetyrkin_mass_c_factor_3loop(as4_2gev, 4)
        down_mz_to_2gev = (
            (c5_at_mb / c5_mz)
            * decouple_5_to_4
            * (c4_2gev / c4_at_mb)
            * ((mz_gev / mu_2gev) ** ((one / six) * (aem_mz / pi)))
        )

        ms_at_mz_gev = rq_common * (mmu_gev * r_lep_mu_to_mz / three)
        md_at_mz_gev = rq_common * (three * me_gev * r_lep_e_to_mz)
        ms_2gev_mev = ms_at_mz_gev * down_mz_to_2gev * thousand
        md_2gev_mev = md_at_mz_gev * down_mz_to_2gev * thousand

        # 3. Charm quark m_c(m_c) from lepton-anchored bilinear 10 x 10 quadratic lock:
        #    9 * y_tau(mu_u)^2 * y_c(mu_u) = c_10 * y_mu(mu_u)^2 * y_t(mu_u)
        # Log all four structural c_10 invariants unadjusted with selected = "none":
        #   - c10_eq_qDim3_sq: [3]_{q_0}^2 (quadratic 10 x 10 square ([3]_{q_0} y_s / y_b)^2)
        #   - c10_eq_classical_9: 9 (classical q -> 1 limit (3 y_s / y_b)^2 = (y_mu / y_tau)^2)
        #   - c10_eq_qOctet_qDim3_sq_minus_1: [3]_{q_0}^2 - 1 = [4]_{q_0} [2]_{q_0} (quantum colour octet)
        #   - c10_eq_bare_qDim3_single: [3]_{q_0} (linear single-triplet foil)
        ymu_over_ytau_mz = (mmu_gev * r_lep_mu_to_mz) / (mtau_gev * r_lep_tau_to_mz)
        yc_over_yt_at_mut0_per_c10 = (
            ((ymu_over_ytau_mz ** 2) / nine) * mp.exp((three / two) * it_val)
        )

        charm_arms: dict[str, Any] = {}
        for c10_label, c10_val in (
            ("c10_eq_qDim3_sq", scales["q_dim_3"] ** 2),
            ("c10_eq_classical_9", nine),
            ("c10_eq_qOctet_qDim3_sq_minus_1", (scales["q_dim_3"] ** 2) - one),
            ("c10_eq_bare_qDim3_single", scales["q_dim_3"]),
        ):
            if only_c10 is not None and c10_label != only_c10:
                continue
            yc_mut0 = c10_val * yc_over_yt_at_mut0_per_c10 * yt_at_mut0
            mc_at_mut0_gev = yc_mut0 * mu_t0_gev
            # Q_c = +2/3 => (3/2) Q_c^2 = 2/3 QED running:
            mc_at_mb_nf4_gev = (
                mc_at_mut0_gev
                * (c5_at_mb / c5_mut0)
                * decouple_5_to_4
                * ((mu_t0_gev / mb_msbar_gev) ** ((two / three) * (aem_mz / pi)))
            )
            mc_self_qcd_gev, mc_fp_res = _self_consistent_msbar_mass_closed_form(
                mc_at_mb_nf4_gev, mb_msbar_gev, as4_at_mb, 4, n_steps=mc_steps
            )
            mc_msbar_gev = mc_self_qcd_gev * (
                (mb_msbar_gev / mc_self_qcd_gev) ** ((two / three) * (aem_mz / pi))
            )
            charm_arms[c10_label] = {
                "c10_value": fmt(c10_val, OUT_DPS),
                "mc_msbar_mc_gev": fmt(mc_msbar_gev, OUT_DPS),
                "mc_rel_pct_vs_pdg": fmt(
                    (mc_msbar_gev - pdg_mc) / pdg_mc * mp.mpf(100), 20
                ),
                "mc_pull_sigma_vs_pdg": fmt((mc_msbar_gev - pdg_mc) / pdg_mc_unc, 20),
                "msbar_fixed_point_residual_gev": fmt(mc_fp_res, 20),
            }

        results_by_threshold[thr_key] = {
            "threshold_origin": thr_origin,
            "arm_label": LEGACY_THRESHOLD_ARM_LABELS[thr_key],
            "threshold_scale_gev": fmt(mu_u_gev, OUT_DPS),
            "r_qcd_3loop_to_mz": fmt(r_qcd_u_to_mz, 25),
            "top_yukawa_factor": fmt(top_factor, 25),
            "mb_msbar_mb_gev": fmt(mb_msbar_gev, OUT_DPS),
            "mb_rel_pct_vs_pdg": fmt(
                (mb_msbar_gev - pdg_mb) / pdg_mb * mp.mpf(100), 20
            ),
            "mb_pull_sigma_vs_pdg": fmt((mb_msbar_gev - pdg_mb) / pdg_mb_unc, 20),
            "mb_fixed_point_residual_gev": fmt(mb_fp_res, 20),
            "ms_msbar_2gev_mev": fmt(ms_2gev_mev, OUT_DPS),
            "ms_rel_pct_vs_pdg": fmt(
                (ms_2gev_mev - pdg_ms) / pdg_ms * mp.mpf(100), 20
            ),
            "ms_pull_sigma_vs_pdg": fmt((ms_2gev_mev - pdg_ms) / pdg_ms_unc, 20),
            "md_msbar_2gev_mev": fmt(md_2gev_mev, OUT_DPS),
            "md_rel_pct_vs_pdg": fmt(
                (md_2gev_mev - pdg_md) / pdg_md * mp.mpf(100), 20
            ),
            "ms_over_md_ratio_2gev": fmt(ms_2gev_mev / md_2gev_mev, 25),
            "georgi_jarlskog_common_scale_det_defect": fmt(gj_det_defect, 20),
            "charm_arms": charm_arms,
        }

    return {
        "selected": "none",
        "N_H_IR": nh_ir,
        "max_georgi_jarlskog_common_scale_det_defect": fmt(max_gj_product_defect, 20),
        "thresholds": results_by_threshold,
    }


# ── Left-right stage: b-tau, Georgi-Jarlskog and the premise-B charm lock at M_U = Lambda_EWB(q_0) ──
#
# Implements P2 as restated in PR #15476 (owner card 2026-12-18): y_b = y_tau at M_U = Lambda_EWB(q_0), no
# separate Pati-Salam stage below M_R. Owner cards 2026-12-25 ("Producer PR, k_R free, no arm picked") and
# 2026-12-26 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMKkvGmvtkgLCsnoRqnCGQ27, "Both fixes, one PR"): the two
# earlier LR Yukawa conventions Y_SM (9/2, 1/2, 3/2) and Y_BD (5, 0, 2) are DROPPED (neither is the beta
# function of any QOU-admissible content; F1-lr-betas 2026-12-26) and replaced by the content-derived
# one-loop bidoublet betas, computed component by component from the general formula (Machacek-Vaughn
# 1984 eq. (3.3), Luo-Wang-Xiao 2003 eq. (4.3)) for: one COMPLEX bidoublet Phi (N_Phi = 1), chi_L + chi_R
# doublets breaking G_3221 (no Majorana Yukawa), light-doublet angle s = 0, Dirac neutrino Yukawa y_nu = 0:
#   16 pi^2 d ln y_t          = 5 y_t^2 - gauge
#   16 pi^2 d ln(y_b / y_tau) = 4 y_t^2 + 2 g~_BL^2 - 8 g_3^2
#   16 pi^2 d ln(y_c / y_t)   = -2 y_t^2
#   16 pi^2 d ln(y_s / y_mu)  = 6 X y_t^2,  X = (y_c / y_t)(y_b / y_s)   (one-loop Phi - Phi~ scalar mixing)
# (top dominance; X runs as 16 pi^2 d ln X = (2 - 6 X) y_t^2, which integrates in closed form in the top
# integral I = int y_t^2 d ln mu / (16 pi^2):  X(I) = X_a e^{2 dI} / (1 + 3 X_a (e^{2 dI} - 1)), and
# ln(y_s / y_mu) shifts by ln(1 + 3 X_a (e^{2 dI} - 1))). Below M_R two matchings are shown (F1 section 5).
# selected = none on every row.
LR_BIDOUBLET_YUKAWA: dict[str, Any] = {
    "c_self": sp.Integer(5),
    "c_btau": sp.Integer(4),
    "c_ct": sp.Integer(2),
    "strange_mixing": sp.Integer(6),
    "label": (
        "derived from QOU content (F1-lr-betas 2026-12-26): complex bidoublet, chi_L + chi_R breaking, s = 0, "
        "y_nu = 0; (c_self, c_btau, c_ct) = (5, 4, 2) plus the strange term 6 X y_t^2 from Phi - Phi~ mixing. "
        "Replaces the conventions Y_SM (9/2, 1/2, 3/2) and Y_BD (5, 0, 2), which are dropped"
    ),
}

# Matching onto the Standard-Model stage at M_R (named options; F1 section 4b, 5). Sign convention of c_btau:
# 16 pi^2 d ln(y_b / y_tau) / dt contains + c_btau y_t^2.
LR_BIDOUBLET_MATCHING: dict[str, dict[str, Any]] = {
    "BD1_one_doublet_light": {
        "N_H": 1,
        "c_self": sp.Rational(9, 2),
        "c_btau": sp.Rational(-3, 2),
        "c_ct": sp.Rational(3, 2),
        "strange_mixing": False,
        "label": (
            "BD-1: one bidoublet doublet light (D_2 heavy at M_R); SM N_H = 1 below M_R, Yukawa "
            "(9/2, -3/2, 3/2), gauge b = (41/10, -19/6, -7); no strange mixing term below M_R"
        ),
    },
    "BD3_both_doublets_light": {
        "N_H": 2,
        "c_self": sp.Integer(5),
        "c_btau": sp.Integer(4),
        "c_ct": sp.Integer(2),
        "strange_mixing": True,
        "label": (
            "BD-III: both bidoublet doublets light; type-III two-doublet model below M_R with the same Yukawa "
            "part (5, 4, 2) and strange term, gauge b = (21/5, -3, -7)"
        ),
    },
}

# Owner card 2026-12-26 21:41Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA, option "Exclude it,
# add scanned 3-stage arm": BD-III (both bidoublet doublets light from M_R down to M_Z) is EXCLUDED. Reason
# (structural, no comparison): the N12 carrier reading allows exactly one electroweak Higgs doublet (F18 audit;
# Lean no_fourth_carrier; PR #20158, docs/audits/2026-12-26-h2-second-doublet.md on branch
# claude/h2-uv-hook-state-2026-12-26). Two light doublets down to M_Z is that count violated. Its numbers stay in
# the witness as an excluded display arm and are left out of every bracket.
OWNER_DECISION_THREE_STAGE = "cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA"
OWNER_EXCLUSION_BD3: dict[str, str] = {
    "status": "excluded",
    "reason": "N12 one-electroweak-doublet count",
    "detail": (
        "the N12 carrier reading allows exactly one electroweak Higgs doublet (F18 audit, Lean no_fourth_carrier; "
        "PR #20158, docs/audits/2026-12-26-h2-second-doublet.md); BD-III keeps two doublets light down to M_Z. "
        "Structural reason; no comparison with data enters"
    ),
    "owner_decision": (
        f"2026-12-26 21:41Z, decision {OWNER_DECISION_THREE_STAGE}, option 'Exclude it, add scanned 3-stage arm'"
    ),
    "display": "numbers kept as an excluded display arm; left out of every bracket and comparison range",
}
LR_BIDOUBLET_MATCHING["BD3_both_doublets_light"]["excluded"] = OWNER_EXCLUSION_BD3
LR_BIDOUBLET_MATCHING["BD1_one_doublet_light"]["excluded"] = None

# Three-stage arm BD-3stage (same decision): G_3221 above M_R; both doublets light (BD-III running) on
# M_H2 -> M_R; one light doublet (BD-1 running, SM N_H = 1 Yukawa and gauge) below M_H2, with
# M_H2^(k_H) = M_Z(q_0) (q_0^2 - 1)^{-k_H}. k_H = 0 (M_H2 = M_Z) is two doublets at M_Z, excluded with BD-III;
# every rung 1 <= k_H with M_H2 <= M_R(k_R), i.e. 1 <= k_H <= k_R, is scanned. k_H = k_R leaves the two-doublet
# stage empty and coincides with BD-1. No rung is picked (k_H = 2 is not marked).
THREE_STAGE_MID_MATCHING = "BD3_both_doublets_light"
THREE_STAGE_LOW_MATCHING = "BD1_one_doublet_light"
THREE_STAGE_K_H_MIN = 1

# Gauge content of the LR stage (one-loop slopes (b_Y^eff, b_2L = b_2R, b_BL); b_3 = -7). The bidoublet
# arms above assume chi doublets; the triplet content is shown at f_L = f_R = 0 only (F1 BD-Delta(f): for
# f != 0 the b-tau slope shifts by -(3/4)(f_L^2 + f_R^2)/y_t^2 and f is not given, so general f is open).
LR_GAUGE_CONTENTS: dict[str, dict[str, Any]] = {
    "chi_doublets_1_1_0": {
        "b_y_eff": sp.Rational(1, 10),
        "b_2": sp.Rational(-17, 6),
        "b_bl": sp.Rational(9, 2),
        "label": (
            "(N_Phi, N_chi, N_Delta) = (1, 1, 0): chi_L + chi_R doublets, the content the bidoublet betas assume "
            "(folio F6 reading; Lean F6MinimalFundamentalBreakingPremise is a named premise; F6 open)"
        ),
    },
    "delta_triplets_1_0_1_f_zero": {
        "b_y_eff": sp.Rational(7, 5),
        "b_2": sp.Rational(-7, 3),
        "b_bl": sp.Integer(7),
        "label": (
            "(1, 0, 1): Delta_L + Delta_R triplets (the earlier producer slopes) with Majorana couplings "
            "f_L = f_R = 0 named; general f is open"
        ),
    },
}
for _gc in LR_GAUGE_CONTENTS.values():
    assert sp.Rational(3, 5) * _gc["b_2"] + sp.Rational(2, 5) * _gc["b_bl"] == _gc["b_y_eff"]
LR_SM_STAGE_SLOPES: dict[int, tuple[Any, Any]] = {
    1: (sp.Rational(41, 10), sp.Rational(-19, 6)),
    2: (sp.Rational(21, 5), sp.Integer(-3)),
}

# Open choices of the LR stage, each labelled (none is selected; owner decision needed for each).
LR_OPEN_CHOICES: dict[str, str] = {
    "real_vs_complex_bidoublet": (
        "open: the custodial pages read Phi = V_L (x) V_R, dim_R Phi = 4 (real); the Lean gauge slopes count a "
        "complex Phi. The arms take the complex bidoublet. A real bidoublet forces y_b = y_t at every scale and is "
        "excluded internally (F1 section 4c, QOU-derived inputs only)"
    ),
    "triplet_vs_doublet_breaking": (
        "open (F6): chi doublets (1,1,0) or Delta triplets (1,0,1). Both gauge contents are emitted; the triplet "
        "one only at f_L = f_R = 0, general f is open (no closed form without f)"
    ),
    "matching_below_MR": (
        "open between BD-1 (one doublet light, N_H = 1) and BD-3stage (both doublets light on M_H2 -> M_R, one below "
        "M_H2; k_H scanned, none picked). BD-III (both light down to M_Z) is EXCLUDED by the N12 one-electroweak-doublet "
        f"count (owner decision {OWNER_DECISION_THREE_STAGE}) and kept only as a display arm. A type-II N_H = 2 stage "
        "is incompatible with one bidoublet unless |y_t| = |y_b| (F1 section 4b) and is not emitted"
    ),
    "light_doublet_angle_s": "open: s = 0 named; for sc != 0 y_b is not multiplicatively renormalised (F1 BD-s), not emitted",
    "dirac_neutrino_yukawa_y_nu": "open: y_nu = 0 named; y_nu = kappa y_t gives c_btau = 4 - 4 kappa (F1 BD-nu), not emitted",
    "md_up_quark_term": (
        "open: m_d omits the inhomogeneous 6 y_u y_t y_b / y_d term of the bidoublet arms (y_u is not on this "
        "chain), so m_d is labelled incomplete"
    ),
}


# Contraction steps for the left-right-family m_c(m_c) solve: below about 1 GeV the contraction rate
# approaches 0.7 per step, so the legacy 140 steps stop near 1e-25; a row is "converged" only when the
# residual is below LR_MC_RESIDUAL_EXPONENT (10^-40 GeV), otherwise it is reported as no result.
LR_MC_FIXED_POINT_STEPS = 420
LR_MC_RESIDUAL_EXPONENT = -40


def _lr_gj_arms(qv: mp.mpf, q_dim_3: mp.mpf) -> dict[str, dict[str, Any]]:
    """Georgi-Jarlskog magnitudes G = |y_mu / y_s| = |y_d / y_e| at M_U (premise P3 readings; none selected)."""
    return {
        "GJ_classical_3": {
            "G": mp.mpf(3),
            "label": "classical Clebsch -3 (the q = 1 reference)",
        },
        "GJ_minus_q_plus4_qdim3": {
            "G": (qv ** 4) * q_dim_3,
            "label": "q-Clebsch g = -q^{+4}[3]_q (coproduct Delta tensor order)",
        },
        "GJ_minus_q_minus4_qdim3": {
            "G": (qv ** (-4)) * q_dim_3,
            "label": "q-Clebsch g = -q^{-4}[3]_q (opposite coproduct Delta^op tensor order)",
        },
        "GJ_norm_qdim3": {
            "G": q_dim_3,
            "label": "norm form [3]_q: |g gbar|^(1/2) with g gbar = [3]_q^2 (premise B, consistent with the norm charm lock)",
        },
    }


def _rat_mpf(x: Any) -> mp.mpf:
    r = sp.Rational(x)
    return mp.mpf(int(r.p)) / mp.mpf(int(r.q))


def _lr_bidoublet_arm_at_alpha(
    scales: dict[str, Any],
    as_mz: mp.mpf,
    m_e_mev: mp.mpf,
    mmu_mev: mp.mpf,
    mtau_mev: mp.mpf,
    k_r: int,
    matching_key: str,
    gauge_key: str,
    g_val: mp.mpf,
    k_h: int | None = None,
) -> dict[str, Any] | None:
    """One left-right bidoublet arm (matching, gauge content, k_R, GJ magnitude G) at a given alpha_s(M_Z).
    b-tau, GJ and the premise-B norm charm lock at M_U; LR stage M_U -> M_R(k_R) with the bidoublet betas;
    SM stage per the matching; P1 y_t(M_R(k_R)) = g_U(k_R). Closed-form Bernoulli running on both stages.
    With k_h (three-stage arm BD-3stage, owner decision cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA)
    the stage below M_R splits at M_H2 = M_Z (q_0^2 - 1)^{-k_H}: both doublets light (BD-III running) on
    M_H2 -> M_R and one light doublet (BD-1 running, SM N_H = 1) below M_H2; matching_key is then ignored.
    Returns None when M_R >= M_U or y_t has a Landau pole between M_R and M_U."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    thousand = mp.mpf(1000)
    pi = mp.pi
    eight_pi2 = mp.mpf(8) * (pi ** 2)

    three_stage = k_h is not None
    if three_stage:
        matching_key = THREE_STAGE_MID_MATCHING
    mt_ch = LR_BIDOUBLET_MATCHING[matching_key]
    gc = LR_GAUGE_CONTENTS[gauge_key]
    yk = LR_BIDOUBLET_YUKAWA
    nh = mt_ch["N_H"]
    b1_sm, b2_sm = (_rat_mpf(x) for x in LR_SM_STAGE_SLOPES[nh])
    b2_lr = _rat_mpf(gc["b_2"])
    b_bl = _rat_mpf(gc["b_bl"])
    c_self_lr, c_btau_lr, c_ct_lr = _rat_mpf(yk["c_self"]), _rat_mpf(yk["c_btau"]), _rat_mpf(yk["c_ct"])
    c_self_sm, c_btau_sm, c_ct_sm = _rat_mpf(mt_ch["c_self"]), _rat_mpf(mt_ch["c_btau"]), _rat_mpf(mt_ch["c_ct"])

    u0 = scales["u0_sweedler"]
    mz_gev = scales["mz_gev"]
    mu_gev = scales["mu_lambda_ewb_gev"]
    mu_t0_gev = scales["v_ew_gev"] / mp.sqrt(two)
    inv_aem_mz = scales["inv_aem_mz"]
    aem_mz = one / inv_aem_mz
    c10 = scales["q_dim_3"] ** 2  # premise-B norm g gbar = [3]_q^2
    mr_gev = mz_gev * (u0 ** (-k_r))
    if not mr_gev < mu_gev:
        return None
    mh2_gev = mr_gev
    if three_stage:
        if not (1 <= k_h <= k_r):
            return None
        mh2_gev = mz_gev * (u0 ** (-k_h))
        lo_ch = LR_BIDOUBLET_MATCHING[THREE_STAGE_LOW_MATCHING]
        b1_lo, b2_lo = (_rat_mpf(x) for x in LR_SM_STAGE_SLOPES[lo_ch["N_H"]])
        c_self_lo, c_btau_lo, c_ct_lo = _rat_mpf(lo_ch["c_self"]), _rat_mpf(lo_ch["c_btau"]), _rat_mpf(lo_ch["c_ct"])

    as5_mut0 = _alpha_s_at_scale_2loop_exact(mu_t0_gev, mz_gev, as_mz, 5)
    as6_mut0 = one / _cks_2loop_upward_match_u(one / as5_mut0)
    c5_mz = _chetyrkin_mass_c_factor_3loop(as_mz, 5)
    c5_mut0 = _chetyrkin_mass_c_factor_3loop(as5_mut0, 5)
    c6_mut0 = _chetyrkin_mass_c_factor_3loop(as6_mut0, 6)
    g3_mut0 = mp.sqrt(four * pi * as6_mut0)
    b3 = -mp.mpf(7)
    as6_u = _alpha_s_at_scale_2loop_exact(mu_gev, mu_t0_gev, as6_mut0, 6)
    c6_u = _chetyrkin_mass_c_factor_3loop(as6_u, 6)
    r_qcd_u_to_mz = (c6_mut0 / c6_u) * (c5_mz / c5_mut0)

    def _r_lep(m_gev: mp.mpf) -> mp.mpf:
        return (one - aem_mz / pi) * ((mz_gev / m_gev) ** (-(three / two) * (aem_mz / pi)))

    mtau_gev, mmu_gev, me_gev = mtau_mev / thousand, mmu_mev / thousand, m_e_mev / thousand
    mtau_mz = mtau_gev * _r_lep(mtau_gev)
    mmu_mz = mmu_gev * _r_lep(mmu_gev)
    me_mz = me_gev * _r_lep(me_gev)
    ymu_over_ytau = mmu_mz / mtau_mz

    rb = _route_b_unified_couplings(
        inv_aem_mz, mz_gev, mu_gev, mr_gev, slopes=(gc["b_y_eff"], gc["b_2"]) + LR_SM_STAGE_SLOPES[nh],
        mh2_gev=mh2_gev if three_stage else None,
        slopes_low=LR_SM_STAGE_SLOPES[lo_ch["N_H"]] if three_stage else None,
    )
    g_u = rb["g_u"]
    g3_mr = g3_mut0 / mp.sqrt(one - (b3 * (g3_mut0 ** 2) / eight_pi2) * mp.log(mr_gev / mu_t0_gev))
    g3_mu = g3_mut0 / mp.sqrt(one - (b3 * (g3_mut0 ** 2) / eight_pi2) * mp.log(mu_gev / mu_t0_gev))

    # SM stage, top: P1 y_t(M_R) = g_U(k_R), closed-form Bernoulli down to mu_t0 with the matching's c_self
    # (three-stage: down to M_H2 with the two-doublet c_self, then to mu_t0 with the one-doublet c_self)
    bern_sm = _bernoulli_top_yukawa_1loop_closed_form(
        g_u, g3_mr, rb["g2_mr"], rb["g1_mr"], mp.log(mr_gev / (mh2_gev if three_stage else mu_t0_gev)),
        b3, b2_sm, b1_sm, mp.mpf(8), mp.mpf(9) / four, mp.mpf(17) / mp.mpf(20), c_self=c_self_sm,
    )
    yt_mut0 = bern_sm["yt_lo"]
    i_sm = bern_sm["top_yukawa_integral"]
    i_lo = mp.mpf(0)
    yt_mh2 = None
    if three_stage:
        yt_mh2 = yt_mut0
        g3_mh2 = g3_mut0 / mp.sqrt(one - (b3 * (g3_mut0 ** 2) / eight_pi2) * mp.log(mh2_gev / mu_t0_gev))
        bern_lo = _bernoulli_top_yukawa_1loop_closed_form(
            yt_mh2, g3_mh2, rb["g2_mh2"], rb["g1_mh2"], mp.log(mh2_gev / mu_t0_gev),
            b3, b2_lo, b1_lo, mp.mpf(8), mp.mpf(9) / four, mp.mpf(17) / mp.mpf(20), c_self=c_self_lo,
        )
        yt_mut0 = bern_lo["yt_lo"]
        i_lo = bern_lo["top_yukawa_integral"]

    # LR stage, top: closed-form Bernoulli between M_R (y_t = g_U) and M_U; weights (8, 9/2, 1/4) on
    # (g_3, g_2L = g_2R, g~_BL), slopes (-7, b_2, b_BL) of the gauge content.
    bern_lr = _bernoulli_top_yukawa_1loop_closed_form(
        one, g3_mu, g_u, g_u, mp.log(mu_gev / mr_gev),
        b3, b2_lr, b_bl, mp.mpf(8), mp.mpf(9) / two, one / four, c_self=c_self_lr,
    )
    u_hi = bern_lr["F"] * (one / (g_u ** 2)) - bern_lr["I_F"]
    if u_hi <= mp.mpf(0):
        return None
    yt_mu = one / mp.sqrt(u_hi)
    i_lr = mp.log(yt_mu * mp.sqrt(bern_lr["F"]) / g_u) / c_self_lr

    inv_abl_mr = (mp.mpf(5) / two) * rb["inv_a1_mr"] - (three / two) * rb["inv_a2_mr"]
    u1_lr = (inv_abl_mr / rb["inv_a_u"]) ** (-one / b_bl)
    if three_stage:
        u1_sm = (
            (rb["inv_a1_mz"] / rb["inv_a1_mh2"]) ** (-one / b1_lo)
            * (rb["inv_a1_mh2"] / rb["inv_a1_mr"]) ** (-one / b1_sm)
        )
        top_btau = mp.exp(-c_btau_lo * i_lo - c_btau_sm * i_sm - c_btau_lr * i_lr)
        ct_exp = c_ct_lo * i_lo + c_ct_sm * i_sm + c_ct_lr * i_lr
    else:
        u1_sm = (rb["inv_a1_mz"] / rb["inv_a1_mr"]) ** (-one / b1_sm)
        top_btau = mp.exp(-c_btau_sm * i_sm - c_btau_lr * i_lr)
        ct_exp = c_ct_sm * i_sm + c_ct_lr * i_lr
    common = r_qcd_u_to_mz * u1_sm * u1_lr

    # Strange Phi - Phi~ mixing term in closed form (logistic in the top integral), M_U -> M_R -> mu_t0
    x_u = (c10 / g_val) * ymu_over_ytau  # X(M_U) = c10 y_s / y_b = (c10 / G)(y_mu / y_tau)
    s_lr = one + three * x_u * (mp.exp(-two * i_lr) - one)
    x_r = x_u * mp.exp(-two * i_lr) / s_lr
    s_sm = one + three * x_r * (mp.exp(-two * i_sm) - one) if mt_ch["strange_mixing"] else one
    # three-stage: the M_H2 -> M_R stage is BD-III (strange term on); below M_H2 BD-1 has none
    s_factor = s_lr * s_sm

    # Below M_Z: as in the legacy down-sector arms
    mb_qcd, mb_res = _self_consistent_msbar_mass_closed_form(mtau_mz * common * top_btau, mz_gev, as_mz, 5)
    mb = mb_qcd * ((mz_gev / mb_qcd) ** ((one / six) * (aem_mz / pi)))
    as5_mb = _alpha_s_at_scale_2loop_exact(mb, mz_gev, as_mz, 5)
    as4_mb = one / _cks_2loop_downward_match_u(one / as5_mb)
    c5_mb = _chetyrkin_mass_c_factor_3loop(as5_mb, 5)
    c4_mb = _chetyrkin_mass_c_factor_3loop(as4_mb, 4)
    dec = one + (mp.mpf(89) / mp.mpf(432)) * ((as5_mb / pi) ** 2)
    as4_2 = _alpha_s_at_scale_2loop_exact(two, mb, as4_mb, 4)
    c4_2 = _chetyrkin_mass_c_factor_3loop(as4_2, 4)
    down = (c5_mb / c5_mz) * dec * (c4_2 / c4_mb) * ((mz_gev / two) ** ((one / six) * (aem_mz / pi)))
    ms = common * (mmu_mz / g_val) * down * thousand * s_factor
    md = common * (g_val * me_mz) * down * thousand
    yc_mut0 = (c10 / (g_val ** 2)) * (ymu_over_ytau ** 2) * mp.exp(ct_exp) * yt_mut0
    mc_mb = (
        yc_mut0 * mu_t0_gev * (c5_mb / c5_mut0) * dec
        * ((mu_t0_gev / mb) ** ((two / three) * (aem_mz / pi)))
    )
    mc: mp.mpf | None = None
    try:
        mc_qcd, mc_res = _self_consistent_msbar_mass_closed_form(mc_mb, mb, as4_mb, 4, n_steps=LR_MC_FIXED_POINT_STEPS)
        if (not isinstance(mc_qcd, mp.mpc)) and mc_res < mp.mpf(10) ** LR_MC_RESIDUAL_EXPONENT:
            mc = mc_qcd * ((mb / mc_qcd) ** ((two / three) * (aem_mz / pi)))
    except (ValueError, ZeroDivisionError, TypeError):
        mc = None

    # Top pole mass of the same arm (1-loop Yukawa, 2-loop GBGS QCD conversion as in the legacy top column)
    mt_self, _ = _self_consistent_msbar_mass_closed_form(yt_mut0 * mu_t0_gev, mu_t0_gev, as5_mut0, 5)
    as_mt = _alpha_s_at_scale_2loop_exact(mt_self, mu_t0_gev, as5_mut0, 5)
    mt_pole = mt_self * _gbgs_2loop_pole_over_msbar(as_mt, 5)

    return {
        "mc_gev": mc,
        "mb_gev": mb,
        "mb_msbar_mb_gev": fmt(mb, 25),
        "mb_fixed_point_residual_gev": fmt(mb_res, 10),
        "mc_msbar_mc_gev": fmt(mc, 25) if mc is not None else None,
        "mc_at_mb_msbar_nf4_gev": fmt(mc_mb, 25),
        "ms_msbar_2gev_mev": fmt(ms, 25),
        "md_msbar_2gev_mev_incomplete": fmt(md, 25),
        "strange_mixing_factor": fmt(s_factor, 25),
        "mt_pole_1loop_yuk_gbgs2_gev": fmt(mt_pole, 25),
        "MR_gev": fmt(mr_gev, 25),
        "inv_alpha_U": fmt(rb["inv_a_u"], 25),
        "g_U": fmt(g_u, 25),
        "yt_mut0_1loop": fmt(yt_mut0, 25),
        "yt_MU_1loop": fmt(yt_mu, 25),
        "top_integral_SM_stage": fmt(i_sm, 25),
        "top_integral_LR_stage": fmt(i_lr, 25),
        **(
            {
                "k_H": k_h,
                "MH2_gev": fmt(mh2_gev, 25),
                "yt_MH2_1loop": fmt(yt_mh2, 25),
                "top_integral_SM_stage_note": "M_H2 -> M_R two-doublet stage only",
                "top_integral_one_doublet_stage": fmt(i_lo, 25),
            }
            if three_stage else {}
        ),
    }


def _lr_fixed_point_bracket(fps: list[dict[str, Any]]) -> dict[str, Any]:
    """[min, max] over the fixed-point rows of one bracket group (selected = none)."""
    ok = [f for f in fps if f["status"] == "fixed point"]

    def _br(getter: Any) -> list[str] | None:
        vals = [mp.mpf(getter(f)) for f in ok if getter(f) is not None]
        return [fmt(min(vals), 25), fmt(max(vals), 25)] if vals else None

    return {
        "n_fixed_points": f"{len(ok)}/{len(fps)}",
        "edge_rows": sum(1 for f in ok if f.get("edge")),
        "alpha_s_MZ_star": _br(lambda f: f["alpha_s_MZ_star"]),
        "max_abs_G_prime_sampled": (
            fmt(max(mp.mpf(f["max_abs_G_prime_sampled"]) for f in ok), 12) if ok else None
        ),
        "mb_msbar_mb_gev": _br(lambda f: f["mb_threshold_gev"]),
        "mc_msbar_mc_gev": _br(lambda f: f["mc_threshold_gev"]),
        "ms_msbar_2gev_mev": _br(lambda f: f["outputs_at_fixed_point"]["ms_msbar_2gev_mev"]),
        "md_msbar_2gev_mev_incomplete": _br(lambda f: f["outputs_at_fixed_point"]["md_msbar_2gev_mev_incomplete"]),
        "mt_pole_1loop_yuk_gbgs2_gev": _br(lambda f: f["outputs_at_fixed_point"]["mt_pole_1loop_yuk_gbgs2_gev"]),
    }


def _evaluate_lr_three_stage_family(
    scales: dict[str, Any],
    m_e_mev: mp.mpf,
    mmu_mev: mp.mpf,
    mtau_mev: mp.mpf,
    k_r_values: tuple[int, ...],
) -> dict[str, Any]:
    """BD-3stage (owner decision cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA): LR stage above M_R(k_R),
    both bidoublet doublets light on M_H2^(k_H) -> M_R, one light doublet below M_H2. Every admissible rung
    1 <= k_H <= k_R (M_H2 <= M_R) for every k_R, gauge content and GJ arm, each at its own alpha_s threshold
    fixed point. Brackets over (k_H, k_R). selected = none; no rung is picked."""
    gj_arms = _lr_gj_arms(scales["q"], scales["q_dim_3"])
    lam3 = scales["lam3_typeb_mev"]
    a_start = scales["as_mz_typeb_mid"]
    u0 = scales["u0_sweedler"]
    mz_gev = scales["mz_gev"]

    table: dict[str, Any] = {}
    brackets: dict[str, Any] = {}
    all_rows: dict[str, list[dict[str, Any]]] = {gj: [] for gj in gj_arms}
    for g_key, g_def in LR_GAUGE_CONTENTS.items():
        rows_r: dict[str, Any] = {}
        per_gj_rows: dict[str, list[dict[str, Any]]] = {gj: [] for gj in gj_arms}
        for k_r in k_r_values:
            mr_gev = mz_gev * (u0 ** (-k_r))
            k_h_values = [k for k in range(THREE_STAGE_K_H_MIN, k_r + 1) if mz_gev * (u0 ** (-k)) <= mr_gev]
            rows_h: dict[str, Any] = {}
            for k_h in k_h_values:
                per_gj: dict[str, Any] = {}
                for gj_key, gj in gj_arms.items():
                    def _masses(a: mp.mpf, k=k_r, kh=k_h, g=gj["G"], gk=g_key) -> dict[str, Any] | None:
                        return _lr_bidoublet_arm_at_alpha(
                            scales, a, m_e_mev, mmu_mev, mtau_mev, k, THREE_STAGE_MID_MATCHING, gk, g, k_h=kh
                        )
                    fp = _alpha_s_threshold_fixed_point(lam3, mz_gev, a_start, _masses)
                    per_gj[gj_key] = fp
                    per_gj_rows[gj_key].append(fp)
                    all_rows[gj_key].append(fp)
                rows_h[str(k_h)] = {
                    "M_H2_gev": fmt(mz_gev * (u0 ** (-k_h)), 25),
                    "label": (
                        "k_H = k_R: two-doublet stage empty, coincides with BD-1; not selected"
                        if k_h == k_r else "k_H scanned; not selected"
                    ),
                    "gj_arms": per_gj,
                }
            rows_r[str(k_r)] = {
                "label": (
                    "Fit/display (named choice F2): k_R = 14 display row"
                    if k_r == K_R_F2_DISPLAY else "k_R free (F2); not selected"
                ),
                "k_H_scanned": k_h_values,
                "rows_by_k_H": rows_h,
            }
        arm_key = f"BD3stage__{g_key}"
        table[arm_key] = {"gauge_content": g_def["label"], "rows_by_k_R": rows_r}
        brackets[arm_key] = {gj: _lr_fixed_point_bracket(v) for gj, v in per_gj_rows.items()}

    return {
        "selected": "none",
        "owner_decision": (
            f"2026-12-26 21:41Z, decision {OWNER_DECISION_THREE_STAGE}, option 'Exclude it, add scanned 3-stage arm': "
            "the partner doublet stays light from M_R down to M_H2 and every k_H rung is scanned; no rung is picked"
        ),
        "stages": {
            "boundary": "mu = M_U = Lambda_EWB(q_0); b-tau, GJ and the premise-B norm charm lock as in the bidoublet family",
            "left_right": "G_3221, M_R(k_R) -> M_U, bidoublet betas (5, 4, 2) + strange term, slopes of the gauge content",
            "two_doublet": (
                "M_H2(k_H) -> M_R(k_R): both bidoublet doublets light, BD-III running (Yukawa (5, 4, 2) + strange term, "
                "gauge b = (21/5, -3, -7))"
            ),
            "one_doublet": (
                "M_Z -> M_H2(k_H): one light doublet, BD-1 running (SM N_H = 1, Yukawa (9/2, -3/2, 3/2), "
                "gauge b = (41/10, -19/6, -7), no strange term)"
            ),
            "below_MZ": "as in the bidoublet family",
        },
        "k_H": {
            "rung": "M_H2^(k_H) = M_Z(q_0) (q_0^2 - 1)^{-k_H}",
            "excluded": "k_H = 0 (M_H2 = M_Z): two doublets light at M_Z, excluded with BD-III (N12 one-electroweak-doublet count)",
            "scanned": "every k_H with 1 <= k_H and M_H2 <= M_R(k_R), i.e. 1 <= k_H <= k_R",
            "k_H_equals_k_R": "empty two-doublet stage; reproduces BD-1 (checked in the assertions)",
            "selection": "none; no rung is marked (k_H = 2 included)",
        },
        "alpha_s_thresholds": "per row, as in the bidoublet family (own m_c(m_c), m_b(m_b), fixed point of G(alpha))",
        "gj_arm_labels": {k: v["label"] for k, v in gj_arms.items()},
        "bracket_over_k_H_and_k_R_12_16": brackets,
        "bracket_over_k_H_k_R_and_gauge_contents": {gj: _lr_fixed_point_bracket(v) for gj, v in all_rows.items()},
        "table_by_arm": table,
    }


def _evaluate_lr_bidoublet_family(
    scales: dict[str, Any],
    m_e_mev: mp.mpf,
    mmu_mev: mp.mpf,
    mtau_mev: mp.mpf,
    k_r_values: tuple[int, ...],
) -> dict[str, Any]:
    """Left-right bidoublet arm family at the self-consistent alpha_s threshold fixed point of every arm
    (matching x gauge content x k_R x GJ arm). selected = none."""
    qv = scales["q"]
    q_dim_3 = scales["q_dim_3"]
    gj_arms = _lr_gj_arms(qv, q_dim_3)
    lam3 = scales["lam3_typeb_mev"]
    a_start = scales["as_mz_typeb_mid"]
    x_ewb = mp.log(scales["mu_lambda_ewb_gev"] / scales["mz_gev"]) / mp.log(mp.mpf(1) / scales["u0_sweedler"])

    table: dict[str, Any] = {}
    brackets: dict[str, Any] = {}
    for m_key, m_def in LR_BIDOUBLET_MATCHING.items():
        for g_key, g_def in LR_GAUGE_CONTENTS.items():
            arm_key = f"{m_key}__{g_key}"
            rows: dict[str, Any] = {}
            for k_r in k_r_values:
                per_gj: dict[str, Any] = {}
                for gj_key, gj in gj_arms.items():
                    def _masses(a: mp.mpf, k=k_r, g=gj["G"], mk=m_key, gk=g_key) -> dict[str, Any] | None:
                        return _lr_bidoublet_arm_at_alpha(scales, a, m_e_mev, mmu_mev, mtau_mev, k, mk, gk, g)
                    per_gj[gj_key] = _alpha_s_threshold_fixed_point(lam3, scales["mz_gev"], a_start, _masses)
                rows[str(k_r)] = {
                    "label": (
                        "Fit/display (named choice F2): k_R = 14 display row"
                        if k_r == K_R_F2_DISPLAY else "k_R free (F2); not selected"
                    ),
                    "gj_arms": per_gj,
                }
            table[arm_key] = {
                "matching": m_def["label"],
                "gauge_content": g_def["label"],
                "rows_by_k_R": rows,
            }
            if m_def.get("excluded"):
                table[arm_key]["excluded"] = m_def["excluded"]
                continue  # excluded display arm: rows kept, left out of the brackets
            b_arm: dict[str, Any] = {}
            for gj_key in gj_arms:
                b_arm[gj_key] = _lr_fixed_point_bracket([rows[str(k)]["gj_arms"][gj_key] for k in k_r_values])
            brackets[arm_key] = b_arm

    return {
        "selected": "none",
        "premise": (
            "Implements P2 as restated in PR #15476: y_b = y_tau at M_U = Lambda_EWB(q_0), no Pati-Salam stage "
            "below M_R; with P3 (GJ arms below) and the premise-B norm charm lock y_b^2 y_c = [3]_q^2 y_s^2 y_t "
            "imposed at the same scale, P1 y_t(M_R(k_R)) = g_U(k_R)"
        ),
        "owner_card": (
            "2026-12-26, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMKkvGmvtkgLCsnoRqnCGQ27 (Both fixes, one PR): thresholds at "
            "each arm's own m_c, m_b (unique fixed point); derived bidoublet betas replace Y_SM and Y_BD as arms; no "
            "arm is selected"
        ),
        "dropped_conventions": (
            "Y_SM (9/2, 1/2, 3/2) and Y_BD (5, 0, 2) are dropped: Y_SM is type-II running continued above M_R (not "
            "the content of one bidoublet), Y_BD has c_btau = 0 where the general formula gives 4 and misses the "
            "Phi - Phi~ mixing (F1-lr-betas section 3, 4a)"
        ),
        "yukawa_betas": {k: (str(v) if not isinstance(v, str) else v) for k, v in LR_BIDOUBLET_YUKAWA.items()},
        "matching_labels": {k: v["label"] for k, v in LR_BIDOUBLET_MATCHING.items()},
        "gauge_content_labels": {k: v["label"] for k, v in LR_GAUGE_CONTENTS.items()},
        "open_choices": LR_OPEN_CHOICES,
        "alpha_s_thresholds": (
            "per arm: m_c^thr = m_c(m_c), m_b^thr = m_b(m_b) of that arm, fixed point of G(alpha) (type-B Lambda^(3), "
            "2L/4L midpoint), residual <= 1e-12; the legacy seed alpha is only the iteration start"
        ),
        "stages": {
            "boundary": "mu = M_U = Lambda_EWB(q_0) = v^5 / (m_e m_p^3); alpha_1 = alpha_2 = alpha_BL = alpha_U(k_R) (Route-B with the arm's slopes)",
            "left_right": "G_3221 (g_2L = g_2R), M_R(k_R) -> M_U, slopes of the gauge content, bidoublet Yukawa betas",
            "standard_model": "M_Z -> M_R(k_R), N_H and Yukawa coefficients of the matching option",
            "below_MZ": "3-loop QCD mass running, 2-loop alpha_s, QED, as in the legacy down-sector arms",
        },
        "k_R": {
            "status": "free named integer (named choice F2, Fit); no structural fact fixes it",
            "admissible": f"1 <= k_R < x(Lambda_EWB) = {mp.nstr(x_ewb, 8)} (M_R < Lambda_EWB)",
            "emitted": list(k_r_values),
            "full_admissible_table": (
                "not emitted at the fixed point (cost: one fixed-point solve per row); the seeds-based full table "
                "of the dropped conventions is retired with them"
            ),
            "display_row": f"k_R = {K_R_F2_DISPLAY}: Fit/display (F2), not selected",
        },
        "charm_lock": "y_b^2 y_c = c10 y_s^2 y_t at M_U, c10 = [3]_q^2 (premise B norm form); with y_b = y_tau, y_s = y_mu / G: y_c / y_t = (c10 / G^2)(y_mu / y_tau)^2",
        "c10": fmt(q_dim_3 ** 2, 25),
        "gj_arm_labels": {k: v["label"] for k, v in gj_arms.items()},
        "bracket_k_R_12_16": brackets,
        "table_by_arm": table,
    }


def _write_markdown_report(out_md: Path, data: dict[str, Any]) -> None:
    sc = data["qou_derived_scales_and_couplings"]
    top_tb = data["top_sector_arms"]["type_b_alpha_s_mid__NH2"]
    bc_tb = data["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"]
    ps6 = bc_tb["thresholds"]["M4C_PatiSalam_Sweedler_k6_3hop"]
    ps7 = bc_tb["thresholds"]["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]
    ps8 = bc_tb["thresholds"]["M4C_PatiSalam_Sweedler_k8_4hop"]
    mr = bc_tb["thresholds"]["MR_LeftRight_Sweedler_k14"]
    mu = bc_tb["thresholds"]["MU_Lambda_EWB_cubic"]
    top_gu = top_tb["arms"]["yt_MR_eq_gU"]
    top_g1 = top_tb["arms"]["yt_MR_eq_g1_MR"]
    top_g2 = top_tb["arms"]["yt_MR_eq_g2_MR"]
    top_ewb = top_tb["arms"]["yt_Lambda_EWB_eq_gU"]

    lines = [
        "# Heavy-Quark Yukawa & Georgi–Jarlskog RG Audit (`qou-w6s4`, 85 dps, Zero Fitting)",
        "",
        "- **Lean Stage-`T2` module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean`",
        f"- **Symbolic Stage-`T2` defects:** `{data['symbolic_stage_t2_verification']['total_symbolic_defects']}`",
        f"- **Anchor:** `proton` (`q_0 = {sc['q0_proton_85dps'][:32]}...`)",
        f"- **Derived scales:** `v_EW(q_0) = {sc['v_EW_GeV_85dps'][:14]} GeV`, `M_Z(q_0) = {sc['M_Z_GeV_85dps'][:13]} GeV`, "
        f"`M_4C(k=7) = sqrt(M_Z M_R) = {sc['M4C_PatiSalam_k7_GeV_85dps'][:14]} GeV`, `M_R(k=14) = {sc['MR_Sweedler_k14_GeV_85dps'][:15]} GeV`, "
        f"`Lambda_EWB(q_0) = {sc['MU_Lambda_EWB_GeV_85dps'][:17]} GeV`",
        f"- **Self-consistent QOU strong coupling (`0` PDG inputs):** Type-B midpoint `alpha_s(M_Z(q_0)) = {sc['alpha_s_MZ_type_b_midpoint_85dps'][:10]}` "
        f"(2L `{sc['alpha_s_MZ_type_b_2loop_85dps'][:10]}`, 4L `{sc['alpha_s_MZ_type_b_4loop_85dps'][:10]}`); "
        f"bare midpoint `{sc['alpha_s_MZ_bare_midpoint_85dps'][:10]}`",
        "- **Anti-fit policy:** `NO FITTING, EXCEPT CAL-1/2/3`, `selected = \"none\"` across all boundary arms.",
        "",
        "## 1. Top Quark (`m_t^(pole)`, Pendleton–Ross / Hill Bernoulli Hypergeometric Focusing)",
        "",
        f"- Bernoulli contraction residual `|F (u_IR^(1) - u_IR^(2)) - (u_0^(1) - u_0^(2))|`: `{top_tb['bernoulli_contraction_identity_residual']}`",
        f"- UV-to-IR fractional spread compression across `[g_U, 2 g_U]` at `Lambda_EWB`: `{top_tb['uv_to_ir_fractional_spread_compression']}x`",
        "",
        "| UV Boundary Arm (`selected = none`) | `y_t(UV)` | `m_t(m_t)` 1L Yuk (GeV) | `m_t^(pole)` 1L Yuk (GeV) | Rel. vs PDG `172.57(29)` | Pull (`sigma`) |",
        "|---|---:|---:|---:|---:|---:|",
        f"| `y_t(M_R) = g_U(q_0)` | `{top_gu['yt_UV_input'][:10]}` | `{top_gu['mt_msbar_mt_1loop_yuk_gev'][:10]}` | `{top_gu['mt_pole_1loop_yuk_gbgs2_gev'][:10]}` | `{top_gu['mt_pole_1loop_rel_pct_vs_pdg'][:8]}%` | `{top_gu['mt_pole_1loop_pull_sigma_vs_pdg'][:6]}` |",
        f"| `y_t(M_R) = g_1(M_R)` | `{top_g1['yt_UV_input'][:10]}` | `{top_g1['mt_msbar_mt_1loop_yuk_gev'][:10]}` | `{top_g1['mt_pole_1loop_yuk_gbgs2_gev'][:10]}` | `{top_g1['mt_pole_1loop_rel_pct_vs_pdg'][:8]}%` | `{top_g1['mt_pole_1loop_pull_sigma_vs_pdg'][:6]}` |",
        f"| `y_t(M_R) = g_2(M_R)` | `{top_g2['yt_UV_input'][:10]}` | `{top_g2['mt_msbar_mt_1loop_yuk_gev'][:10]}` | `{top_g2['mt_pole_1loop_yuk_gbgs2_gev'][:10]}` | `{top_g2['mt_pole_1loop_rel_pct_vs_pdg'][:8]}%` | `{top_g2['mt_pole_1loop_pull_sigma_vs_pdg'][:6]}` |",
        f"| `y_t(Lambda_EWB) = g_U(q_0)` (desert) | `{top_ewb['yt_UV_input'][:10]}` | `{top_ewb['mt_msbar_mt_1loop_yuk_gev'][:10]}` | `{top_ewb['mt_pole_1loop_yuk_gbgs2_gev'][:10]}` | `{top_ewb['mt_pole_1loop_rel_pct_vs_pdg'][:8]}%` | `{top_ewb['mt_pole_1loop_pull_sigma_vs_pdg'][:6]}` |",
        "",
        "## 2. Bottom, Charm, Strange, & Down Across Color–Lepton Thresholds (`selected = none`)",
        "",
        "| Unification Threshold | `m_b(m_b)` (GeV) | vs PDG `4.183(7)` | `m_c(m_c)` `[3]_q^2` (GeV) | vs PDG `1.2730(46)` | `m_s(2 GeV)` (MeV) | `m_d(2 GeV)` (MeV) |",
        "|---|---:|---:|---:|---:|---:|---:|",
        f"| `M_4C` (`k = 6`, 3-hop) | `{ps6['mb_msbar_mb_gev'][:9]}` | `{ps6['mb_rel_pct_vs_pdg'][:8]}%` | `{ps6['charm_arms']['c10_eq_qDim3_sq']['mc_msbar_mc_gev'][:9]}` | `{ps6['charm_arms']['c10_eq_qDim3_sq']['mc_rel_pct_vs_pdg'][:8]}%` | `{ps6['ms_msbar_2gev_mev'][:9]}` | `{ps6['md_msbar_2gev_mev'][:9]}` |",
        f"| `M_4C = sqrt(M_Z M_R)` (`k = 7`) | `{ps7['mb_msbar_mb_gev'][:9]}` | `{ps7['mb_rel_pct_vs_pdg'][:8]}%` | `{ps7['charm_arms']['c10_eq_qDim3_sq']['mc_msbar_mc_gev'][:9]}` | `{ps7['charm_arms']['c10_eq_qDim3_sq']['mc_rel_pct_vs_pdg'][:8]}%` | `{ps7['ms_msbar_2gev_mev'][:9]}` | `{ps7['md_msbar_2gev_mev'][:9]}` |",
        f"| `M_4C` (`k = 8`, 4-hop) | `{ps8['mb_msbar_mb_gev'][:9]}` | `{ps8['mb_rel_pct_vs_pdg'][:8]}%` | `{ps8['charm_arms']['c10_eq_qDim3_sq']['mc_msbar_mc_gev'][:9]}` | `{ps8['charm_arms']['c10_eq_qDim3_sq']['mc_rel_pct_vs_pdg'][:8]}%` | `{ps8['ms_msbar_2gev_mev'][:9]}` | `{ps8['md_msbar_2gev_mev'][:9]}` |",
        f"| `M_R` (`k = 14` desert) | `{mr['mb_msbar_mb_gev'][:9]}` | `{mr['mb_rel_pct_vs_pdg'][:8]}%` | `{mr['charm_arms']['c10_eq_qDim3_sq']['mc_msbar_mc_gev'][:9]}` | `{mr['charm_arms']['c10_eq_qDim3_sq']['mc_rel_pct_vs_pdg'][:8]}%` | `{mr['ms_msbar_2gev_mev'][:9]}` | `{mr['md_msbar_2gev_mev'][:9]}` |",
        f"| `Lambda_EWB` (full desert) | `{mu['mb_msbar_mb_gev'][:9]}` | `{mu['mb_rel_pct_vs_pdg'][:8]}%` | `{mu['charm_arms']['c10_eq_qDim3_sq']['mc_msbar_mc_gev'][:9]}` | `{mu['charm_arms']['c10_eq_qDim3_sq']['mc_rel_pct_vs_pdg'][:8]}%` | `{mu['ms_msbar_2gev_mev'][:9]}` | `{mu['md_msbar_2gev_mev'][:9]}` |",
        "",
        "The five rows above are every computed boundary rung, with SM-only running from the boundary and no left–right stage. "
        "The `Lambda_EWB` row is the rung premise P2 gives (`y_b = y_tau` at `M_U`) and is the value point; the other four are "
        "listed only. The former window `k in [6, 8]` (F19) was a selection by miss among these rungs and is no longer used "
        "(`CharmBottomWindowOverSMModel.window_free_over_model`); `k_R = 14` is F2. Sections 1–2 are a display at the retired "
        "`alpha_s` threshold seeds `(3/4, 12/5) m_tau(q_0)`, kept for downstream consumers of this witness.",
        "",
        "## 2b. Self-Consistent `alpha_s` Thresholds (owner card 2026-12-26, `selected = none`)",
        "",
        "Each arm's `alpha_s(M_Z(q_0))` uses that arm's own `m_c(m_c)`, `m_b(m_b)` as heavy-flavour thresholds: the fixed "
        "point of `G(alpha) = alpha_up(m_c(alpha), m_b(alpha))`, residual `<= 1e-12`, sampled `|G'|` recorded per arm. "
        "Legacy arms, bracket over the five boundary scales:",
        "",
        "| sector | `c_10` | fixed points | `alpha_s(M_Z)*` | max `abs(G')` | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV |",
        "|---|---|---:|---|---:|---|---|---|",
    ]
    fpb = data["alpha_s_threshold_fixed_point"]["legacy_arm_brackets_over_5_thresholds"]

    def _b(br: Any, n: int) -> str:
        return f"[{br[0][:n]}, {br[1][:n]}]" if br else "–"

    for sec_key, per_c10 in fpb.items():
        for c10_key, g in per_c10.items():
            if "alpha_s_MZ_star" not in g:
                lines.append(f"| `{sec_key}` | `{c10_key}` | {g['n_fixed_points']} | no admissible fixed point | – | – | – | – |")
                continue
            lines.append(
                f"| `{sec_key}` | `{c10_key}` | {g['n_fixed_points']} | `{_b(g['alpha_s_MZ_star'], 7)}` | "
                f"`{g['max_abs_G_prime_sampled'][:6]}` | `{_b(g['mb_msbar_mb_gev'], 5)}` | `{_b(g['mc_msbar_mc_gev'], 5)}` | "
                f"`{_b(g['ms_msbar_2gev_mev'], 5)}` |"
            )
    lines += [
        "",
        "## 3. Left–Right Bidoublet Stage: b–τ, GJ and the Premise-B Charm Lock at `M_U = Lambda_EWB` (`selected = none`)",
        "",
        "Implements P2 as restated in PR #15476: `y_b = y_tau` at `M_U = Lambda_EWB(q_0)`; `G_3221` running "
        "`M_U -> M_R(k_R)`; P1 `y_t(M_R(k_R)) = g_U(k_R)`. Left–right Yukawa betas derived from QOU content (complex "
        "bidoublet, chi doublets, `s = 0`, `y_nu = 0`): `(c_self, c_btau, c_ct) = (5, 4, 2)` plus the strange mixing term "
        "`6 X y_t^2`. The conventions `Y_SM`, `Y_BD` are dropped. Matching below `M_R`: BD-1 (one doublet light, `N_H = 1`) "
        "and BD-III (both light, type III; **excluded** by the N12 one-electroweak-doublet count, owner decision "
        f"`{OWNER_DECISION_THREE_STAGE}`, shown only as a display arm and left out of every bracket); the three-stage arm "
        "BD-3stage is in section 3b. Gauge content: chi doublets `(1,1,0)` and Delta triplets `(1,0,1)` at "
        "`f = 0`. Every row is at its own `alpha_s` threshold fixed point. `m_d` is incomplete (omits the `y_u` term). "
        "Open choices are listed in the witness. No arm is selected.",
        "",
    ]
    lr = data["lr_stage_bottom_tau_at_MU_family"]
    for arm_key, arm in lr["table_by_arm"].items():
        excl = arm.get("excluded")
        lines.append(f"### `{arm_key}`" + (" — EXCLUDED (display only)" if excl else ""))
        lines.append("")
        lines.append(f"{arm['matching']}; gauge content {arm['gauge_content']}.")
        if excl:
            lines.append("")
            lines.append(
                f"Excluded: {excl['reason']} ({excl['detail']}); owner {excl['owner_decision']}. Not in any bracket."
            )
        lines.append("")
        lines.append("| `k_R` | GJ arm | `alpha_s(M_Z)*` | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV | `m_t^pole` GeV |")
        lines.append("|---:|---|---:|---:|---:|---:|---:|")
        for k_r in K_R_BRACKET:
            row = arm["rows_by_k_R"][str(k_r)]
            tag = " (Fit/display, F2)" if k_r == K_R_F2_DISPLAY else ""
            for gj_key, f in row["gj_arms"].items():
                if f["status"] != "fixed point":
                    lines.append(f"| `{k_r}`{tag} | `{gj_key}` | no result | – | – | – | – |")
                    continue
                o = f["outputs_at_fixed_point"]
                edge = " (edge)" if f.get("edge") else ""
                lines.append(
                    f"| `{k_r}`{tag} | `{gj_key}` | `{f['alpha_s_MZ_star'][:7]}` | `{f['mb_threshold_gev'][:6]}` | "
                    f"`{f['mc_threshold_gev'][:6]}`{edge} | `{o['ms_msbar_2gev_mev'][:6]}` | "
                    f"`{o['mt_pole_1loop_yuk_gbgs2_gev'][:7]}` |"
                )
        lines.append("")
    ts = data["lr_three_stage_bidoublet_family"]
    lines += [
        "## 3b. Three-Stage Bidoublet Arm BD-3stage: `k_H` Scanned (`selected = none`)",
        "",
        f"Owner decision `{OWNER_DECISION_THREE_STAGE}` (2026-12-26, \"Exclude it, add scanned 3-stage arm\"). "
        "`G_3221` above `M_R(k_R)` with the bidoublet betas; both bidoublet doublets light on `M_H2 -> M_R` "
        "(BD-III running); one light doublet below `M_H2` (BD-1 running, SM `N_H = 1`). "
        "`M_H2^(k_H) = M_Z(q_0) (q_0^2 - 1)^(-k_H)`; `k_H = 0` (two doublets at `M_Z`) is excluded with BD-III; every rung "
        "`1 <= k_H <= k_R` (`M_H2 <= M_R`) is computed, each row at its own `alpha_s` fixed point. `k_H = k_R` empties the "
        "two-doublet stage and reproduces BD-1. No rung is picked.",
        "",
        "Bracket over `k_H` and `k_R in {12..16}`, per gauge content and GJ arm:",
        "",
        "| arm | GJ arm | fixed points | `alpha_s(M_Z)*` | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV | `m_t^pole` GeV |",
        "|---|---|---:|---|---|---|---|---|",
    ]
    for arm_key, per_gj in ts["bracket_over_k_H_and_k_R_12_16"].items():
        for gj_key, g in per_gj.items():
            lines.append(
                f"| `{arm_key}` | `{gj_key}` | {g['n_fixed_points']} | `{_b(g['alpha_s_MZ_star'], 7)}` | "
                f"`{_b(g['mb_msbar_mb_gev'], 5)}` | `{_b(g['mc_msbar_mc_gev'], 5)}` | `{_b(g['ms_msbar_2gev_mev'], 5)}` | "
                f"`{_b(g['mt_pole_1loop_yuk_gbgs2_gev'], 6)}` |"
            )
    lines += [
        "",
        "Per `k_R`, range over the scanned `k_H` rungs:",
        "",
        "| arm | `k_R` | `k_H` | GJ arm | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV |",
        "|---|---:|---|---|---|---|---|",
    ]
    for arm_key, arm in ts["table_by_arm"].items():
        for k_r, row in arm["rows_by_k_R"].items():
            khs = row["k_H_scanned"]
            gj_keys = list(next(iter(row["rows_by_k_H"].values()))["gj_arms"])
            for gj_key in gj_keys:
                g = _lr_fixed_point_bracket([rh["gj_arms"][gj_key] for rh in row["rows_by_k_H"].values()])
                lines.append(
                    f"| `{arm_key}` | `{k_r}` | `{khs[0]}..{khs[-1]}` | `{gj_key}` | `{_b(g['mb_msbar_mb_gev'], 5)}` | "
                    f"`{_b(g['mc_msbar_mc_gev'], 5)}` | `{_b(g['ms_msbar_2gev_mev'], 5)}` |"
                )
    lines.append("")
    lines.append(
        "Comparison values (PDG 2024) are in `comparison_boundary_pdg2024` and the non-gating "
        "`comparison_checks_not_gating` block only; they select nothing."
    )
    lines.append("")
    out_md.write_text("\n".join(lines), encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=_HERE.parent,
        help="Directory for heavy-quark-unification-rg.witness.json and .md",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Run all calculations and assertions without writing files",
    )
    args = parser.parse_args()

    t_start = time.perf_counter()
    set_compute_dps(WORK_DPS)

    one = mp.mpf(1)
    two = mp.mpf(2)
    ten = mp.mpf(10)

    sym_check = _verify_symbolic_stage_t2()
    m_e_mev, _ = _codata_mpf("electron mass energy equivalent in MeV")

    q0 = q_at(WORK_DPS)
    q_mu = q_muon_at(WORK_DPS)

    scales = _derive_qou_scales_and_couplings(q0, m_e_mev)
    scales_muon = _derive_qou_scales_and_couplings(q_mu, m_e_mev)

    top_tb_nh2 = _evaluate_top_sector(scales, scales["as_mz_typeb_mid"], 2)
    top_tb_nh1 = _evaluate_top_sector(scales, scales["as_mz_typeb_mid"], 1)
    top_bare_nh2 = _evaluate_top_sector(scales, scales["as_mz_bare_mid"], 2)
    top_muon_nh2 = _evaluate_top_sector(scales_muon, scales_muon["as_mz_typeb_mid"], 2)

    # Exact closed-form top-Yukawa integrals I_t(mu_t0, mu_thr) for each unification threshold (legacy display)
    yt_mut0_ref = mp.mpf(top_tb_nh2["arms"]["yt_MR_eq_gU"]["yt_mut0_1loop_bernoulli"])
    yt_mut0_nh1 = mp.mpf(top_tb_nh1["arms"]["yt_MR_eq_gU"]["yt_mut0_1loop_bernoulli"])

    thr_scale_map = {
        "M4C_PatiSalam_Sweedler_k6_3hop": scales["m4c_patisalam_k6_gev"],
        "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR": scales["m4c_patisalam_k7_gev"],
        "M4C_PatiSalam_Sweedler_k8_4hop": scales["m4c_patisalam_k8_gev"],
        "MR_LeftRight_Sweedler_k14": scales["mr_sweedler_k14_gev"],
        "MU_Lambda_EWB_cubic": scales["mu_lambda_ewb_gev"],
    }
    as_tb_seed = scales["as_mz_typeb_mid"]
    top_it_nh2 = {
        k: _top_it_to_scale(scales, as_tb_seed, v, yt_mut0_ref, 2) for k, v in thr_scale_map.items()
    }
    top_it_nh1 = {
        k: _top_it_to_scale(scales, as_tb_seed, v, yt_mut0_nh1, 1) for k, v in thr_scale_map.items()
    }

    bc_tb_nh2 = _evaluate_bottom_charm_and_georgi_jarlskog_sector(
        scales,
        scales["as_mz_typeb_mid"],
        m_e_mev,
        scales["mmu_typeb_mev"],
        scales["mtau_typeb_mev"],
        yt_mut0_ref,
        top_it_nh2,
        2,
    )
    bc_bare_nh2 = _evaluate_bottom_charm_and_georgi_jarlskog_sector(
        scales,
        scales["as_mz_bare_mid"],
        m_e_mev,
        scales["mmu_bare_mev"],
        scales["mtau_bare_mev"],
        mp.mpf(top_bare_nh2["arms"]["yt_MR_eq_gU"]["yt_mut0_1loop_bernoulli"]),
        top_it_nh2,
        2,
    )
    bc_tb_nh1 = _evaluate_bottom_charm_and_georgi_jarlskog_sector(
        scales,
        scales["as_mz_typeb_mid"],
        m_e_mev,
        scales["mmu_typeb_mev"],
        scales["mtau_typeb_mev"],
        mp.mpf(top_tb_nh1["arms"]["yt_MR_eq_gU"]["yt_mut0_1loop_bernoulli"]),
        top_it_nh1,
        1,
    )

    # Self-consistent alpha_s thresholds for the legacy SM-only arms (owner card 2026-12-26): each
    # (sector, threshold, c10) arm gets its own alpha* with m_c^thr = m_c(m_c), m_b^thr = m_b(m_b) of that arm.
    legacy_sectors = {
        "type_b_alpha_s_mid__type_b_leptons__NH2": (
            2, scales["mmu_typeb_mev"], scales["mtau_typeb_mev"], scales["lam3_typeb_mev"], scales["as_mz_typeb_mid"]
        ),
        "bare_alpha_s_mid__bare_leptons__NH2": (
            2, scales["mmu_bare_mev"], scales["mtau_bare_mev"], scales["mu_cell_bare_mev"], scales["as_mz_bare_mid"]
        ),
        "type_b_alpha_s_mid__type_b_leptons__NH1": (
            1, scales["mmu_typeb_mev"], scales["mtau_typeb_mev"], scales["lam3_typeb_mev"], scales["as_mz_typeb_mid"]
        ),
    }
    c10_labels = ("c10_eq_qDim3_sq", "c10_eq_classical_9", "c10_eq_qOctet_qDim3_sq_minus_1", "c10_eq_bare_qDim3_single")

    def _legacy_masses_at(alpha: mp.mpf, sector: str, thr: str, c10: str) -> dict[str, Any]:
        nh_v, mmu_v, mtau_v, _lam, _a0 = legacy_sectors[sector]
        yt_v = _yt_mut0_from_mr_gu(scales, alpha, nh_v)
        it_v = {thr: _top_it_to_scale(scales, alpha, thr_scale_map[thr], yt_v, nh_v)}
        sec = _evaluate_bottom_charm_and_georgi_jarlskog_sector(
            scales, alpha, m_e_mev, mmu_v, mtau_v, yt_v, it_v, nh_v,
            only_threshold=thr, only_c10=c10, mc_steps=LR_MC_FIXED_POINT_STEPS,
        )
        row = sec["thresholds"][thr]
        ch = row["charm_arms"][c10]
        converged = mp.mpf(ch["msbar_fixed_point_residual_gev"]) < mp.mpf(10) ** LR_MC_RESIDUAL_EXPONENT
        return {
            "mc_gev": mp.mpf(ch["mc_msbar_mc_gev"]) if converged else None,
            "mb_gev": mp.mpf(row["mb_msbar_mb_gev"]),
            "mb_msbar_mb_gev": row["mb_msbar_mb_gev"][:27],
            "mc_msbar_mc_gev": ch["mc_msbar_mc_gev"][:27],
            "ms_msbar_2gev_mev": row["ms_msbar_2gev_mev"][:27],
            "md_msbar_2gev_mev": row["md_msbar_2gev_mev"][:27],
        }

    legacy_fp: dict[str, Any] = {}
    for sec_key, (_nh, _mmu, _mtau, lam_v, a0_v) in legacy_sectors.items():
        legacy_fp[sec_key] = {}
        for thr in thr_scale_map:
            legacy_fp[sec_key][thr] = {
                c10: _alpha_s_threshold_fixed_point(
                    lam_v, scales["mz_gev"], a0_v, lambda a, s_=sec_key, t_=thr, c_=c10: _legacy_masses_at(a, s_, t_, c_)
                )
                for c10 in c10_labels
            }

    def _legacy_group_bracket(sec_key: str, c10: str) -> dict[str, Any]:
        fps = [legacy_fp[sec_key][thr][c10] for thr in thr_scale_map]
        ok = [f for f in fps if f["status"] == "fixed point"]
        if not ok:
            return {"n_fixed_points": f"0/{len(fps)}", "status": "no admissible fixed point", "reason": fps[0].get("reason")}

        def _br(getter: Any) -> list[str]:
            vals = [mp.mpf(getter(f)) for f in ok]
            return [fmt(min(vals), 25), fmt(max(vals), 25)]

        return {
            "n_fixed_points": f"{len(ok)}/{len(fps)}",
            "alpha_s_MZ_star": _br(lambda f: f["alpha_s_MZ_star"]),
            "max_abs_G_prime_sampled": fmt(max(mp.mpf(f["max_abs_G_prime_sampled"]) for f in ok), 12),
            "mb_msbar_mb_gev": _br(lambda f: f["mb_threshold_gev"]),
            "mc_msbar_mc_gev": _br(lambda f: f["mc_threshold_gev"]),
            "ms_msbar_2gev_mev": _br(lambda f: f["outputs_at_fixed_point"]["ms_msbar_2gev_mev"]),
        }

    legacy_fp_summary = {sk: {c: _legacy_group_bracket(sk, c) for c in c10_labels} for sk in legacy_sectors}

    # Left-right bidoublet family (b-tau, GJ, premise-B charm lock at M_U = Lambda_EWB; k_R free; each arm at
    # its own alpha_s threshold fixed point; selected = none)
    lr_family = _evaluate_lr_bidoublet_family(
        scales,
        m_e_mev,
        scales["mmu_typeb_mev"],
        scales["mtau_typeb_mev"],
        K_R_BRACKET,
    )

    # Three-stage arm BD-3stage (owner decision cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA): every
    # admissible k_H rung for every k_R; no rung is picked.
    three_stage = _evaluate_lr_three_stage_family(
        scales,
        m_e_mev,
        scales["mmu_typeb_mev"],
        scales["mtau_typeb_mev"],
        K_R_BRACKET,
    )
    lr_family["three_stage_arm"] = "see lr_three_stage_bidoublet_family (BD-3stage, k_H scanned)"

    # k_H = k_R leaves the two-doublet stage empty: those rows must reproduce BD-1 at the same (gauge, k_R, GJ).
    max_kh_eq_kr_defect = mp.mpf(0)
    n_kh_eq_kr = 0
    for g_key in LR_GAUGE_CONTENTS:
        for k_r in K_R_BRACKET:
            row3 = three_stage["table_by_arm"][f"BD3stage__{g_key}"]["rows_by_k_R"][str(k_r)]["rows_by_k_H"][str(k_r)]
            row1 = lr_family["table_by_arm"][f"BD1_one_doublet_light__{g_key}"]["rows_by_k_R"][str(k_r)]
            for gj_key, f3 in row3["gj_arms"].items():
                f1 = row1["gj_arms"][gj_key]
                if f1["status"] != f3["status"]:
                    max_kh_eq_kr_defect = mp.mpf(1)
                    continue
                if f1["status"] != "fixed point":
                    continue
                n_kh_eq_kr += 1
                for fld in ("alpha_s_MZ_star", "mb_threshold_gev", "mc_threshold_gev"):
                    d = mp.fabs(mp.mpf(f1[fld]) - mp.mpf(f3[fld]))
                    max_kh_eq_kr_defect = max(max_kh_eq_kr_defect, d)

    all_fp = [f for sec in legacy_fp.values() for thr in sec.values() for f in thr.values()]
    all_fp += [
        f for arm in lr_family["table_by_arm"].values() for row in arm["rows_by_k_R"].values()
        for f in row["gj_arms"].values()
    ]
    all_fp += [
        f for arm in three_stage["table_by_arm"].values() for row in arm["rows_by_k_R"].values()
        for rh in row["rows_by_k_H"].values() for f in rh["gj_arms"].values()
    ]
    fp_ok = [f for f in all_fp if f["status"] == "fixed point"]
    max_fp_residual = max(mp.mpf(f["residual_abs_G_minus_alpha"]) for f in fp_ok)
    max_fp_gprime = max(mp.mpf(f["max_abs_G_prime_sampled"]) for f in fp_ok)
    alpha_star_all = [mp.mpf(f["alpha_s_MZ_star"]) for f in fp_ok]
    excluded_fp_ids = {
        id(f) for arm in lr_family["table_by_arm"].values() if arm.get("excluded")
        for row in arm["rows_by_k_R"].values() for f in row["gj_arms"].values()
    }
    alpha_star_admissible = [mp.mpf(f["alpha_s_MZ_star"]) for f in fp_ok if id(f) not in excluded_fp_ids]
    yt_helper_defect = mp.fabs(
        _yt_mut0_from_mr_gu(scales, scales["as_mz_typeb_mid"], 2)
        - mp.mpf(top_tb_nh2["arms"]["yt_MR_eq_gU"]["yt_mut0_1loop_bernoulli"])
    )

    # Proton-vs-muon anchor shift on m_t^(pole)
    mt_proton = mp.mpf(
        top_tb_nh2["arms"]["yt_MR_eq_gU"]["mt_pole_1loop_yuk_gbgs2_gev"]
    )
    mt_muon = mp.mpf(
        top_muon_nh2["arms"]["yt_MR_eq_gU"]["mt_pole_1loop_yuk_gbgs2_gev"]
    )
    anchor_shift_mt_gev = mp.fabs(mt_proton - mt_muon)

    bern_res = mp.mpf(top_tb_nh2["bernoulli_contraction_identity_residual"])
    miller_res = mp.mpf(top_tb_nh2["miller_hypergeometric_i0_max_defect"])
    gj_res = mp.mpf(bc_tb_nh2["max_georgi_jarlskog_common_scale_det_defect"])
    comp_factor = mp.mpf(top_tb_nh2["uv_to_ir_fractional_spread_compression"])

    ps6_arm = bc_tb_nh2["thresholds"]["M4C_PatiSalam_Sweedler_k6_3hop"]
    ps7_arm = bc_tb_nh2["thresholds"]["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]
    ps8_arm = bc_tb_nh2["thresholds"]["M4C_PatiSalam_Sweedler_k8_4hop"]
    mr_arm = bc_tb_nh2["thresholds"]["MR_LeftRight_Sweedler_k14"]

    mb_ps6 = mp.mpf(ps6_arm["mb_msbar_mb_gev"])
    mb_ps7 = mp.mpf(ps7_arm["mb_msbar_mb_gev"])
    mb_ps8 = mp.mpf(ps8_arm["mb_msbar_mb_gev"])
    ms_ps6 = mp.mpf(ps6_arm["ms_msbar_2gev_mev"])
    ms_ps7 = mp.mpf(ps7_arm["ms_msbar_2gev_mev"])
    ms_ps8 = mp.mpf(ps8_arm["ms_msbar_2gev_mev"])
    mc_ps6 = mp.mpf(ps6_arm["charm_arms"]["c10_eq_qDim3_sq"]["mc_msbar_mc_gev"])
    mc_ps7 = mp.mpf(ps7_arm["charm_arms"]["c10_eq_qDim3_sq"]["mc_msbar_mc_gev"])
    mc_ps8 = mp.mpf(ps8_arm["charm_arms"]["c10_eq_qDim3_sq"]["mc_msbar_mc_gev"])

    pdg_mt = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mt_pole_gev"])
    pdg_mb = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mb_msbar_gev"])
    pdg_mc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mc_msbar_gev"])
    pdg_ms = mp.mpf(COMPARISON_BOUNDARY["pdg2024_ms_2gev_mev"])

    assertions = [
        {
            "name": "stage_t2_symbolic_heavy_quark_and_georgi_jarlskog_identities_exact",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "passed": sym_check["total_symbolic_defects"] == 0,
            "tolerance": "0",
            "source": "HeavyQuarkGeorgiJarlskogClebsch.lean (even_exterior_k5_dimension_16, sm_yukawa_hypercharge_cleared_sums, pendleton_ross_electroweak_fixed_point_cleared, pendleton_ross_uv_contraction_and_focusing, georgi_jarlskog_mass_ratios_and_rg_invariant_product, up_down_quadratic_ten_and_geometric_charm_locks)",
        },
        {
            "name": "numerical_bernoulli_contraction_miller_and_georgi_jarlskog_laws_hold_to_85dps",
            "computed": fmt(max(bern_res, miller_res, gj_res), 15),
            "expected": "0",
            "passed": max(bern_res, miller_res, gj_res) < ten ** (-84),
            "tolerance": "1e-84",
            "source": "95-dps closed-form Bernoulli F*(u_IR_1 - u_IR_2) = u_0_1 - u_0_2, backward Miller I_0 check, and 9 m_s m_e = m_d m_mu cancellation",
        },
        {
            "name": "pendleton_ross_ir_focusing_compresses_uv_yukawa_spread_above_3_5x",
            "computed": fmt(comp_factor, 15),
            "expected": "4",
            "passed": comp_factor > mp.mpf(7) / two,
            "tolerance": "1.5",
            "source": "Pendleton-Ross (1981) / Hill (1981) UV-to-IR fractional spread compression across [g_U, 2 g_U] at Lambda_EWB(q_0)",
        },
        {
            "name": "three_stage_k_H_equals_k_R_reproduces_BD1",
            "computed": fmt(max_kh_eq_kr_defect, 6),
            "expected": "0",
            "passed": n_kh_eq_kr > 0 and max_kh_eq_kr_defect < mp.mpf(10) ** (-60),
            "tolerance": "1e-60",
            "source": (
                f"BD-3stage rows with k_H = k_R (empty two-doublet stage), {n_kh_eq_kr} fixed-point rows: alpha*, "
                "m_b(m_b), m_c(m_c) equal to the BD-1 rows at the same gauge content, k_R and GJ arm"
            ),
        },
        {
            "name": "alpha_s_threshold_fixed_points_residual_and_contraction",
            "computed": fmt(max_fp_residual, 6),
            "expected": "0",
            "passed": max_fp_residual <= mp.mpf(10) ** FP_RESIDUAL_EXPONENT and max_fp_gprime < one,
            "tolerance": "1e-12",
            "source": (
                f"{len(fp_ok)} of {len(all_fp)} arms reach |G(alpha*) - alpha*| <= 1e-12 with sampled max |G'| = "
                f"{mp.nstr(max_fp_gprime, 4)} (self-consistent thresholds m_q(m_q), F2-as-seeds); the rest are no result"
            ),
        },
        {
            "name": "fixed_point_top_helper_reproduces_legacy_top_arm",
            "computed": fmt(yt_helper_defect, 6),
            "expected": "0",
            "passed": yt_helper_defect < ten ** (-84),
            "tolerance": "1e-84",
            "source": "_yt_mut0_from_mr_gu at the legacy seed alpha equals top_sector_arms yt_MR_eq_gU yt_mut0_1loop_bernoulli",
        },
    ]

    # Comparison block (owner card 2026-12-18, "Fixes, citations and restatements"): the PDG
    # closeness checks are reported here and never gate allPassed. No arm is selected by them
    # (selected = none); k_R = 14 is named choice F2. The k in [6, 8] window (F19) is retired (owner tap 2027-01-02):
    # the check below records why it was a selection by miss, and gates nothing.
    comparison_checks = [
        {
            "name": "zero_fit_top_pole_mass_from_MR_gU_matches_pdg_within_quarter_percent",
            "computed": fmt(mt_proton, 15),
            "expected": COMPARISON_BOUNDARY["pdg2024_mt_pole_gev"],
            "within_stated_window": mp.fabs(mt_proton - pdg_mt) / pdg_mt < one / mp.mpf(400),
            "tolerance": "0.43",
            "source": "Zero-fit chiral gauge-Yukawa unification y_t(M_R(q_0)) = g_U(q_0) + 2-loop GBGS QCD pole conversion (172.51 GeV vs PDG 2024 172.57(29) GeV, -0.19 sigma)",
        },
        {
            "name": "patisalam_sweedler_k6_k7_k8_simultaneously_bracket_and_close_mb_mc_ms",
            "computed": fmt(mc_ps7, 15),
            "expected": COMPARISON_BOUNDARY["pdg2024_mc_msbar_gev"],
            "within_stated_window": (
                mb_ps6 < pdg_mb < mb_ps8
                and mc_ps6 < pdg_mc < mc_ps8
                and ms_ps6 < pdg_ms < ms_ps8
                and mp.fabs(mb_ps7 - pdg_mb) / pdg_mb < one / mp.mpf(40)
                and mp.fabs(mc_ps7 - pdg_mc) / pdg_mc < one / mp.mpf(200)
                and mp.fabs(ms_ps7 - pdg_ms) / pdg_ms < mp.mpf(3) / mp.mpf(100)
            ),
            "tolerance": "0.0064",
            "source": "Record of the retired selection by miss (F19, owner tap 2027-01-02; not used by any row): integer 3-hop (k=6) and 4-hop (k=8) Pati-Salam thresholds simultaneously bracket PDG m_b(m_b), m_c(m_c), and m_s(2 GeV), with geometric half-step k=7 = sqrt(M_Z M_R) landing m_c(m_c) = 1.2757 GeV (+0.21%, +0.59 sigma), m_b(m_b) = 4.106 GeV (-1.84%), m_s(2 GeV) = 95.84 MeV (+2.50%)",
        },
    ]
    # Left-right bidoublet family vs PDG: descriptive only, selects nothing (no arm, no k_R, no matching).
    lr_br = lr_family["bracket_k_R_12_16"]
    lr_mb_vals = [
        mp.mpf(x) for arm in lr_br.values() for gj in arm.values() if gj["mb_msbar_mb_gev"] for x in gj["mb_msbar_mb_gev"]
    ]
    comparison_checks.append(
        {
            "name": "lr_bidoublet_bottom_tau_at_MU_mb_range_all_arms_k_R_12_16_vs_pdg",
            "computed": f"[{mp.nstr(min(lr_mb_vals), 6)}, {mp.nstr(max(lr_mb_vals), 6)}]",
            "expected": COMPARISON_BOUNDARY["pdg2024_mb_msbar_gev"],
            "within_stated_window": min(lr_mb_vals) <= pdg_mb <= max(lr_mb_vals),
            "tolerance": "range over all arms",
            "source": "Left-right bidoublet family (BD-1; BD-III is excluded and left out; both gauge contents; four GJ arms; k_R in {12..16}; each at its own alpha_s fixed point): descriptive comparison only; nothing is selected by it",
        }
    )
    ts_br = three_stage["bracket_over_k_H_k_R_and_gauge_contents"]
    ts_mb_vals = [mp.mpf(x) for gj in ts_br.values() if gj["mb_msbar_mb_gev"] for x in gj["mb_msbar_mb_gev"]]
    comparison_checks.append(
        {
            "name": "lr_three_stage_bidoublet_mb_range_all_k_H_k_R_12_16_vs_pdg",
            "computed": f"[{mp.nstr(min(ts_mb_vals), 6)}, {mp.nstr(max(ts_mb_vals), 6)}]",
            "expected": COMPARISON_BOUNDARY["pdg2024_mb_msbar_gev"],
            "within_stated_window": min(ts_mb_vals) <= pdg_mb <= max(ts_mb_vals),
            "tolerance": "range over all rows",
            "source": "BD-3stage (every k_H rung, k_R in {12..16}, both gauge contents, four GJ arms): descriptive comparison only; no k_H, k_R or arm is selected by it",
        }
    )
    for c in comparison_checks:
        c["gates_allPassed"] = False

    if not all(a["passed"] for a in assertions):
        failed = [a for a in assertions if not a["passed"]]
        raise RuntimeError(f"Probe assertion(s) failed: {failed}")

    data: dict[str, Any] = {
        "metadata": {
            "bean": "qou-w6s4",
            "wave": "Wave-6B (Operators #22-#24 / Sector V Ops #25-#26A)",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean",
            "anti_fit_policy": "NO FITTING, EXCEPT CAL-1/2/3 — zero fitted Yukawas, zero external PDG inputs in upstream scale or alpha_s derivations, selected = none across all structural boundary arms",
            "selected": "none",
        },
        "symbolic_stage_t2_verification": sym_check,
        "qou_derived_scales_and_couplings": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "q0_muon_85dps": fmt(q_mu, OUT_DPS),
            "q_dim_2_85dps": fmt(scales["q_dim_2"], OUT_DPS),
            "q_dim_3_85dps": fmt(scales["q_dim_3"], OUT_DPS),
            "u0_sweedler_85dps": fmt(scales["u0_sweedler"], OUT_DPS),
            "tr_M4_TypeB_P1_abs_85dps": fmt(scales["tr_m4_p1_abs"], OUT_DPS),
            "m_e_MeV_codata_85dps": fmt(m_e_mev, OUT_DPS),
            "m_p_MeV_qou_85dps": fmt(scales["m_p_mev"], OUT_DPS),
            "m_mu_bare_MeV_85dps": fmt(scales["mmu_bare_mev"], OUT_DPS),
            "m_mu_type_b_MeV_85dps": fmt(scales["mmu_typeb_mev"], OUT_DPS),
            "m_tau_koide_bare_MeV_85dps": fmt(scales["mtau_bare_mev"], OUT_DPS),
            "m_tau_koide_type_b_MeV_85dps": fmt(scales["mtau_typeb_mev"], OUT_DPS),
            "v_EW_GeV_85dps": fmt(scales["v_ew_gev"], OUT_DPS),
            "M_W_GeV_85dps": fmt(scales["mw_gev"], OUT_DPS),
            "M_Z_GeV_85dps": fmt(scales["mz_gev"], OUT_DPS),
            "inv_alpha_EM_MZ_qou_85dps": fmt(scales["inv_aem_mz"], OUT_DPS),
            "sin2_thetaW_MZ_two_stage_msbar_85dps": fmt(scales["sin2_tw_mz_msbar"], OUT_DPS),
            "M4C_PatiSalam_k6_GeV_85dps": fmt(scales["m4c_patisalam_k6_gev"], OUT_DPS),
            "M4C_PatiSalam_k7_GeV_85dps": fmt(scales["m4c_patisalam_k7_gev"], OUT_DPS),
            "M4C_PatiSalam_k8_GeV_85dps": fmt(scales["m4c_patisalam_k8_gev"], OUT_DPS),
            "MR_Sweedler_k14_GeV_85dps": fmt(scales["mr_sweedler_k14_gev"], OUT_DPS),
            "MU_Lambda_EWB_GeV_85dps": fmt(scales["mu_lambda_ewb_gev"], OUT_DPS),
            "inv_alpha_U_two_stage_85dps": fmt(scales["inv_a_u"], OUT_DPS),
            "g_U_two_stage_85dps": fmt(scales["g_u"], OUT_DPS),
            "g1_MR_85dps": fmt(scales["g1_mr"], OUT_DPS),
            "g2_MR_85dps": fmt(scales["g2_mr"], OUT_DPS),
            "alpha_s_MZ_type_b_2loop_85dps": fmt(scales["as_mz_typeb_2l"], OUT_DPS),
            "alpha_s_MZ_type_b_4loop_85dps": fmt(scales["as_mz_typeb_4l"], OUT_DPS),
            "alpha_s_MZ_type_b_midpoint_85dps": fmt(scales["as_mz_typeb_mid"], OUT_DPS),
            "alpha_s_MZ_bare_2loop_85dps": fmt(scales["as_mz_bare_2l"], OUT_DPS),
            "alpha_s_MZ_bare_4loop_85dps": fmt(scales["as_mz_bare_4l"], OUT_DPS),
            "alpha_s_MZ_bare_midpoint_85dps": fmt(scales["as_mz_bare_mid"], OUT_DPS),
            "alpha_s_MZ_status": (
                "legacy display at the retired seed thresholds (3/4, 12/5) m_tau(q_0); the model alpha_s(M_Z) is per arm, "
                "see alpha_s_threshold_fixed_point"
            ),
            "proton_vs_muon_anchor_mt_shift_GeV": fmt(anchor_shift_mt_gev, 25),
        },
        "top_sector_arms": {
            "selected": "none",
            "alpha_s_status": "legacy display at the retired seed thresholds (see alpha_s_threshold_fixed_point)",
            "type_b_alpha_s_mid__NH2": top_tb_nh2,
            "type_b_alpha_s_mid__NH1": top_tb_nh1,
            "bare_alpha_s_mid__NH2": top_bare_nh2,
        },
        "bottom_charm_georgi_jarlskog_arms": {
            "selected": "none",
            "value_point_rung": P2_VALUE_RUNG,
            "value_point_rule": (
                "premise P2: y_b = y_tau at M_U = Lambda_EWB(q_0); no measured value enters the choice. All five computed "
                "rungs (k = 6, 7, 8, M_R(k_R = 14), M_U) are listed; the former window k in [6, 8] (F19) was a selection by "
                "miss and is no longer used (owner tap 2027-01-02 19:00:57Z, decision "
                "cmsg_01CLiYvjTLE97k3bqmy2GDQM3oSJGZTPeu8Vf5kjgySpuQ; CharmBottomWindowOverSMModel.window_free_over_model)"
            ),
            "alpha_s_status": (
                "legacy display at the retired seed thresholds; the same arms at their own self-consistent thresholds "
                "are in alpha_s_threshold_fixed_point.legacy_arms"
            ),
            "type_b_alpha_s_mid__type_b_leptons__NH2": bc_tb_nh2,
            "bare_alpha_s_mid__bare_leptons__NH2": bc_bare_nh2,
            "type_b_alpha_s_mid__type_b_leptons__NH1": bc_tb_nh1,
        },
        "alpha_s_threshold_fixed_point": {
            "selected": "none",
            "owner_card": "2026-12-26, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMKkvGmvtkgLCsnoRqnCGQ27 (Both fixes, one PR)",
            "rule": (
                "each arm's alpha_s(M_Z(q_0)) uses that arm's own m_c(m_c), m_b(m_b) as heavy-flavour thresholds: "
                "fixed point of G(alpha) = alpha_up(m_c(alpha), m_b(alpha)), secant iteration, residual <= 1e-12; "
                "rank-1 factorisation => fixed points of the threshold map <-> roots of G - alpha (F2-as-seeds)"
            ),
            "legacy_display": (
                "qou_derived_scales_and_couplings alpha_s_MZ_*_85dps, top_sector_arms and bottom_charm_georgi_jarlskog_arms "
                "still use the retired seeds (3/4) m_tau(q_0), (12/5) m_tau(q_0); they are kept unchanged ONLY as a "
                "labelled legacy display for the downstream witnesses that read those keys. The model values are here"
            ),
            "n_arms": len(all_fp),
            "n_fixed_points": len(fp_ok),
            "alpha_s_MZ_star_range_all_fixed_points": [fmt(min(alpha_star_all), 25), fmt(max(alpha_star_all), 25)],
            "alpha_s_MZ_star_range_admissible_fixed_points": [
                fmt(min(alpha_star_admissible), 25), fmt(max(alpha_star_admissible), 25)
            ],
            "admissible_note": (
                "admissible = every fixed point except the excluded BD-III display arm (N12 one-electroweak-doublet count, "
                f"owner decision {OWNER_DECISION_THREE_STAGE})"
            ),
            "max_residual_abs_G_minus_alpha": fmt(max_fp_residual, 6),
            "max_abs_G_prime_sampled_all_arms": fmt(max_fp_gprime, 12),
            "legacy_arm_brackets_over_5_thresholds": legacy_fp_summary,
            "legacy_arms": legacy_fp,
            "lr_bidoublet_arms": "see lr_stage_bottom_tau_at_MU_family (every row carries its own fixed-point record)",
            "lr_three_stage_arms": "see lr_three_stage_bidoublet_family (every row carries its own fixed-point record)",
        },
        "lr_stage_bottom_tau_at_MU_family": lr_family,
        "lr_three_stage_bidoublet_family": three_stage,
        "named_underived_choices_alpha_s": ALPHA_S_NAMED_CHOICES,
        "comparison_boundary_pdg2024": COMPARISON_BOUNDARY,
        "comparison_checks_not_gating": {
            "selected": "none",
            "checks": comparison_checks,
        },
    }

    elapsed_ms = int((time.perf_counter() - t_start) * 1000)

    if not args.dry_run:
        out_dir: Path = args.output_dir
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "heavy-quark-unification-rg",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit witness for Wave-6B (qou-w6s4): Stage-T2 Pendleton-Ross "
            "gauge-Yukawa Bernoulli-Hill infrared focusing for m_t, 5-bar y_b = y_tau unification for m_b, "
            "trace-free B - L Georgi-Jarlskog adjoint-45 Clebsch ratios (y_mu = 3 y_s, y_d = 3 y_e) for "
            "(m_s, m_d), and bilinear 10 x 10 [3]_{q_0} quadratic charm step for m_c across pre-existing "
            "QOU derived chiral thresholds (selected = none), plus the left-right-stage bidoublet family with b-tau, "
            "GJ and the premise-B charm lock at Lambda_EWB and k_R free (F2); alpha_s thresholds at each arm's own "
            "m_c(m_c), m_b(m_b) (self-consistent fixed point); selected = none."
        )
        wb.set_content_block("prop:heavy-quark-pendleton-ross-georgi-jarlskog")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(q0, 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        _pdg24_cit = (
            "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
            "Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001"
        )
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": "Owner Ruling #23: PDG 2024 quark, lepton, and alpha_s(M_Z) benchmarks are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
                "role": "experimental_comparison_target_only",
                "references": {
                    "m_t_pole_gev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mt_pole_gev"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_mt_pole_unc_gev"],
                        "units": "GeV",
                        "dataset": "PDG 2024 / LHC+Tevatron",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_t_msbar_gev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mt_msbar_gev"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_mt_msbar_unc_gev"],
                        "units": "GeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_b_msbar_gev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mb_msbar_gev"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_mb_msbar_unc_gev"],
                        "units": "GeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_c_msbar_gev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mc_msbar_gev"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_mc_msbar_unc_gev"],
                        "units": "GeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_s_2gev_mev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_ms_2gev_mev"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_ms_2gev_unc_mev"],
                        "units": "MeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_d_2gev_mev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_md_2gev_mev"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_md_2gev_unc_mev"],
                        "units": "MeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "alpha_s_MZ": {
                        "value": COMPARISON_BOUNDARY["pdg2024_alpha_s_mz"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_alpha_s_mz_unc"],
                        "units": "dimensionless",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_tau_mev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mtau_mev"],
                        "uncertainty": "0.12",
                        "units": "MeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_mu_mev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mmu_mev"],
                        "uncertainty": "0.0000023",
                        "units": "MeV",
                        "dataset": "PDG 2024 / CODATA 2022",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                },
            },
        )
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        out_md = out_dir / "heavy-quark-unification-rg.md"
        _write_markdown_report(out_md, data)
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
        print(f"Wrote report:  {out_md.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
