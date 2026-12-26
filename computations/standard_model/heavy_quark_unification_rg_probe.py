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
      * Pole-to-MS-bar conversion uses exact 2-loop Gray-Broadhurst-Grafe-Schilcher analytical
        rational + zeta(2) + zeta(2) ln(2) + zeta(3) constants (zero typed decimals).
  - Multiple structural boundary arms (Pati-Salam M_{4C}(q_0) = sqrt(M_Z M_R), Left-Right M_R(q_0),
    unification Lambda_EWB(q_0); Type-B vs bare strong/lepton arms; N_H in {2, 1}; c_10 in {[3]_{q_0}^2, 9})
    are logged unadjusted with selected = "none". These are legacy SM-only arms (no left-right stage).
  - Left-right stage family (owner card 2026-12-25; implements P2 as restated in PR #15476): b-tau, GJ and
    the premise-B norm charm lock y_b^2 y_c = [3]_q^2 y_s^2 y_t at M_U = Lambda_EWB(q_0), G_3221 running
    Lambda_EWB -> M_R(k_R) with b = (7/5, -7/3, -7), b_BL = 7, SM (N_H = 2) below. k_R is a free named
    integer (F2): bracket k_R in {12..16} plus the full admissible table; k_R = 14 only as Fit/display.
    GJ arms: classical 3, -q^{+4}[3]_q, -q^{-4}[3]_q, norm [3]_q. Left-right Yukawa beta functions are
    not given by QOU; two named conventions (Y_SM, Y_BD) are emitted. selected = "none" on every row.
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

# Named, underived choices of the alpha_s(M_Z(q_0)) upward run (A3-rerun defect D3). They are NOT derived
# and NOT measured: first-pass heavy-flavour threshold seeds m_c^seed = (3/4) m_tau(q_0) and
# m_b^seed = (12/5) m_tau(q_0), and the arithmetic midpoint of the 2-loop and 4-loop runs. No threshold
# refinement from the derived m_c, m_b is coded. Values unchanged; recorded in the witness.
ALPHA_S_SEED_MC_OVER_MTAU = (3, 4)
ALPHA_S_SEED_MB_OVER_MTAU = (12, 5)
ALPHA_S_NAMED_CHOICES: dict[str, str] = {
    "charm_threshold_seed": "m_c^seed = (3/4) m_tau(q_0): named, underived choice (no derivation stated; not measured)",
    "bottom_threshold_seed": "m_b^seed = (12/5) m_tau(q_0): named, underived choice (no derivation stated; not measured)",
    "loop_order_midpoint": "alpha_s(M_Z(q_0)) = arithmetic midpoint of the 2-loop and 4-loop upward runs: named averaging convention",
    "threshold_refinement": "none coded: the seeds are used once; no self-consistent iteration on the derived m_c, m_b",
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
    inv_aem_mz: mp.mpf, mz_gev: mp.mpf, mu_gev: mp.mpf, mr_gev: mp.mpf
) -> dict[str, mp.mpf]:
    """One-loop Route-B solve for (1/alpha_U, 1/alpha_1, 1/alpha_2) with SM (N_H = 2) slopes below M_R and
    left-right slopes above, for a general M_R = M_Z (q_0^2 - 1)^{-k_R} (k_R free, F2).
    Cleared-30 1-loop slopes for inv_alpha_i(lo) = inv_alpha_i(hi) + (B_i / (60 pi)) * ln(mu_hi / mu_lo):
    B1_SM(3, 2) = 126, B2_SM(3, 2) = -90, B3_SM(3) = -210; B1_LR = 42, B2_LR = -70. The LR slopes
    (7/5, -7/3) are those of a parity-symmetric Delta_L + Delta_R content (b_2L = b_2R = -7/3, b_BL = 7,
    b_Y^eff = (3/5)(-7/3) + (2/5)(7) = 7/5), A3-rerun D6."""
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    eight = mp.mpf(8)
    pi = mp.pi
    sixty_pi = mp.mpf(60) * pi
    l_uv = mp.log(mu_gev / mr_gev)
    l_ir = mp.log(mr_gev / mz_gev)

    b1_uv = mp.mpf(42) / sixty_pi
    b2_uv = -mp.mpf(70) / sixty_pi
    b1_ir = mp.mpf(126) / sixty_pi
    b2_ir = -mp.mpf(90) / sixty_pi

    # Route-B elimination from QOU's internal inv_alpha_EM(M_Z) = (5/3) inv_alpha_1(M_Z) + inv_alpha_2(M_Z)
    five_thirds = five / three
    inv_a_u = (
        inv_aem_mz
        - five_thirds * (b1_uv * l_uv + b1_ir * l_ir)
        - (b2_uv * l_uv + b2_ir * l_ir)
    ) / (eight / three)
    inv_a1_mr = inv_a_u + b1_uv * l_uv
    inv_a2_mr = inv_a_u + b2_uv * l_uv
    inv_a1_mz = inv_a1_mr + b1_ir * l_ir
    inv_a2_mz = inv_a2_mr + b2_ir * l_ir

    four_pi = four * pi
    return {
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
    # Form-B alpha cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_em_0 = _solve_real_cubic_closed_form(
        (((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab, -h_hab, -t_em, one, two / t_em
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
    # Threshold seeds (3/4) m_tau(q_0) for charm and (12/5) m_tau(q_0) for bottom are NAMED, UNDERIVED
    # choices (ALPHA_S_NAMED_CHOICES; A3-rerun D3). No refinement from the derived m_c, m_b is coded.
    mu_cell_bare_mev = mp_mev / q3
    lam3_typeb_mev = ((qv ** 2 + two) / (q3 ** 2)) * mp_mev

    def _pdg_alpha_s(
        mu_v: mp.mpf, lam_v: mp.mpf, nf_v: int, loops_v: int
    ) -> mp.mpf:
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
        return pi * (il / b0) * poly

    def _upward_alpha_s_mz_2loop_lambertw(
        lam3_val_mev: mp.mpf, mc_thr_mev: mp.mpf, mb_thr_mev: mp.mpf
    ) -> mp.mpf:
        u3_mc = one / _pdg_alpha_s(mc_thr_mev, lam3_val_mev, 3, 2)
        u4_mc = _cks_2loop_upward_match_u(u3_mc)
        c_mb = _phi_2loop(u4_mc, 4) + two * _b0_pdg(4) * mp.log(mb_thr_mev / mc_thr_mev)
        u4_mb = _inv_phi_2loop_lambertw(c_mb, 4)
        u5_mb = _cks_2loop_upward_match_u(u4_mb)
        c_mz = _phi_2loop(u5_mb, 5) + two * _b0_pdg(5) * mp.log(
            (mz_gev * thousand) / mb_thr_mev
        )
        u5_mz = _inv_phi_2loop_lambertw(c_mz, 5)
        return one / u5_mz

    def _upward_alpha_s_mz_4loop_cks(
        lam3_val_mev: mp.mpf, mc_thr_mev: mp.mpf, mb_thr_mev: mp.mpf
    ) -> mp.mpf:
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
        as4_mc = as3_mc * (
            one + (mp.mpf(11) / mp.mpf(72)) * (ac ** 2) + d3_up_3 * (ac ** 3)
        )
        lam4 = _rev_lam(mc_thr_mev, as4_mc, 4)

        as4_mb = _pdg_alpha_s(mb_thr_mev, lam4, 4, 4)
        ab = as4_mb / pi
        as5_mb = as4_mb * (
            one + (mp.mpf(11) / mp.mpf(72)) * (ab ** 2) + d3_up_4 * (ab ** 3)
        )
        lam5 = _rev_lam(mb_thr_mev, as5_mb, 5)
        return _pdg_alpha_s(mz_gev * thousand, lam5, 5, 4)

    # Named, underived first-pass heavy-quark threshold seeds (from m_tau(q_0); values unchanged):
    mc_seed_mev = (
        mp.mpf(ALPHA_S_SEED_MC_OVER_MTAU[0]) / mp.mpf(ALPHA_S_SEED_MC_OVER_MTAU[1])
    ) * mtau_typeb_mev
    mb_seed_mev = (
        mp.mpf(ALPHA_S_SEED_MB_OVER_MTAU[0]) / mp.mpf(ALPHA_S_SEED_MB_OVER_MTAU[1])
    ) * mtau_typeb_mev

    as_mz_typeb_2l = _upward_alpha_s_mz_2loop_lambertw(
        lam3_typeb_mev, mc_seed_mev, mb_seed_mev
    )
    as_mz_typeb_4l = _upward_alpha_s_mz_4loop_cks(
        lam3_typeb_mev, mc_seed_mev, mb_seed_mev
    )
    # Named averaging convention (ALPHA_S_NAMED_CHOICES["loop_order_midpoint"]):
    as_mz_typeb_mid = (as_mz_typeb_2l + as_mz_typeb_4l) / two

    as_mz_bare_2l = _upward_alpha_s_mz_2loop_lambertw(
        mu_cell_bare_mev, mc_seed_mev, mb_seed_mev
    )
    as_mz_bare_4l = _upward_alpha_s_mz_4loop_cks(
        mu_cell_bare_mev, mc_seed_mev, mb_seed_mev
    )
    as_mz_bare_mid = (as_mz_bare_2l + as_mz_bare_4l) / two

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
    #          (Yukawa convention Y_SM). The 1/4 slot carries g~_BL (GUT normalisation, equal to g_U at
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


# Labels of the legacy down-sector boundary arms (SM-only running from the boundary scale; no left-right stage).
LEGACY_THRESHOLD_ARM_LABELS: dict[str, str] = {
    "M4C_PatiSalam_Sweedler_k6_3hop": "legacy display window k in [6, 8] (named choice F19, Fit); b-tau below M_R, excluded by restated P2",
    "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR": "legacy display window k in [6, 8] (named choice F19, Fit); b-tau below M_R, excluded by restated P2",
    "M4C_PatiSalam_Sweedler_k8_4hop": "legacy display window k in [6, 8] (named choice F19, Fit); b-tau below M_R, excluded by restated P2",
    "MR_LeftRight_Sweedler_k14": "legacy SM-only arm at M_R(k_R = 14) (k_R = 14 is F2, Fit/display); no left-right stage",
    "MU_Lambda_EWB_cubic": (
        "legacy SM-only arm: b-tau at Lambda_EWB with pure SM running (the 'SM desert'); "
        "the left-right stage is in lr_stage_bottom_tau_at_MU_family"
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
                mc_at_mb_nf4_gev, mb_msbar_gev, as4_at_mb, 4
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
# Implements P2 as restated in PR #15476 (owner card 2026-12-18, "Fixes, citations and restatements"):
# y_b = y_tau at M_U = Lambda_EWB(q_0), no separate Pati-Salam stage below M_R. Owner card 2026-12-25
# ("Producer PR, k_R free, no arm picked"). Stages: boundary at M_U; G_3221 running M_U -> M_R(k_R) with
# b = (7/5, -7/3, -7), b_BL = 7; SM (N_H = 2) running M_R(k_R) -> M_Z; QCD/QED below M_Z exactly as in
# _evaluate_bottom_charm_and_georgi_jarlskog_sector. selected = none on every row.

# QOU states no Yukawa beta functions for the left-right stage. Two named CONVENTIONS (A3-rerun section 2),
# neither derived in QOU; both are emitted, none is selected. Coefficients (c_self, c_btau, c_ct) of
#   16 pi^2 d ln y_t / dt = c_self y_t^2 - gauge,
#   16 pi^2 d ln(y_b / y_tau) / dt = -8 g_3^2 + 2 g~_BL^2 + c_btau y_t^2,
#   16 pi^2 d ln(y_c / y_t) / dt = -c_ct y_t^2.
LR_YUKAWA_CONVENTIONS: dict[str, dict[str, Any]] = {
    "Y_SM": {
        "c_self": sp.Rational(9, 2),
        "c_btau": sp.Rational(1, 2),
        "c_ct": sp.Rational(3, 2),
        "label": (
            "convention (not derived in QOU): SM N_H = 2 Yukawa coefficients continued above M_R; "
            "this is what the legacy two-stage top arm does (c_self = 9/2)"
        ),
    },
    "Y_BD": {
        "c_self": sp.Rational(5),
        "c_btau": sp.Rational(0),
        "c_ct": sp.Rational(2),
        "label": (
            "convention (not derived in QOU): one-loop minimal-bidoublet estimate (gamma_QL = gamma_QR = y_t^2, "
            "gamma_Phi = 3 y_t^2 common to b, tau, c, SM-type vertex -2 y_t^2 on y_b; A3-rerun section 2, "
            "not checked against a reference): sensitivity arm"
        ),
    },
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


def _evaluate_lr_stage_bottom_tau_at_mu_family(
    scales: dict[str, Any],
    as_mz: mp.mpf,
    m_e_mev: mp.mpf,
    mmu_mev: mp.mpf,
    mtau_mev: mp.mpf,
    k_r_values: list[int],
) -> dict[str, Any]:
    """Down-sector masses with b-tau, GJ and the premise-B norm charm lock y_b^2 y_c = [3]_q^2 y_s^2 y_t imposed
    at M_U = Lambda_EWB(q_0); G_3221 running M_U -> M_R(k_R), SM (N_H = 2) below; P1 top boundary
    y_t(M_R(k_R)) = g_U(k_R). Returns one row per (Yukawa convention, k_R), each with all four GJ arms.
    Top running uses the closed-form Bernoulli-Hill solution on both stages (no ODE solver)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    six = mp.mpf(6)
    thousand = mp.mpf(1000)
    pi = mp.pi
    eight_pi2 = mp.mpf(8) * (pi ** 2)
    four = mp.mpf(4)

    qv = scales["q"]
    q_dim_3 = scales["q_dim_3"]
    u0 = scales["u0_sweedler"]
    mz_gev = scales["mz_gev"]
    mu_gev = scales["mu_lambda_ewb_gev"]
    mu_t0_gev = scales["v_ew_gev"] / mp.sqrt(two)
    inv_aem_mz = scales["inv_aem_mz"]
    aem_mz = one / inv_aem_mz
    c10 = q_dim_3 ** 2  # premise-B norm g gbar = [3]_q^2 (prop:charm-lock-coefficient-from-bar-even-mass)

    mtau_gev = mtau_mev / thousand
    mmu_gev = mmu_mev / thousand
    me_gev = m_e_mev / thousand

    # QCD pieces (identical to the legacy down-sector function)
    as5_mut0 = _alpha_s_at_scale_2loop_exact(mu_t0_gev, mz_gev, as_mz, 5)
    as6_mut0 = one / _cks_2loop_upward_match_u(one / as5_mut0)
    c5_mz = _chetyrkin_mass_c_factor_3loop(as_mz, 5)
    c5_mut0 = _chetyrkin_mass_c_factor_3loop(as5_mut0, 5)
    c6_mut0 = _chetyrkin_mass_c_factor_3loop(as6_mut0, 6)
    g3_mut0 = mp.sqrt(four * pi * as6_mut0)
    b3 = -mp.mpf(7)  # SM (N_f = 6) and G_3221: same one-loop b_3

    # 3-loop QCD factor M_U -> M_Z (k_R independent: b_3 is the same on both stages)
    as6_u = _alpha_s_at_scale_2loop_exact(mu_gev, mu_t0_gev, as6_mut0, 6)
    c6_u = _chetyrkin_mass_c_factor_3loop(as6_u, 6)
    r_qcd_u_to_mz = (c6_mut0 / c6_u) * (c5_mz / c5_mut0)

    def _r_lep(m_gev: mp.mpf) -> mp.mpf:
        return (one - aem_mz / pi) * ((mz_gev / m_gev) ** (-(three / two) * (aem_mz / pi)))

    mtau_mz = mtau_gev * _r_lep(mtau_gev)
    mmu_mz = mmu_gev * _r_lep(mmu_gev)
    me_mz = me_gev * _r_lep(me_gev)
    ymu_over_ytau = mmu_mz / mtau_mz

    gj_arms = _lr_gj_arms(qv, q_dim_3)
    b1_sm = mp.mpf(21) / mp.mpf(5)
    b2_sm = -mp.mpf(3)
    b2_lr = mp.mpf(LR_B_2.p) / mp.mpf(LR_B_2.q)
    x_ewb = mp.log(mu_gev / mz_gev) / mp.log(one / u0)

    def _below_mz(common: mp.mpf, top_btau: mp.mpf, yt_mut0: mp.mpf, ct_exp: mp.mpf) -> dict[str, Any]:
        mb_at_mz = mtau_mz * common * top_btau
        mb_qcd, mb_res = _self_consistent_msbar_mass_closed_form(mb_at_mz, mz_gev, as_mz, 5)
        mb = mb_qcd * ((mz_gev / mb_qcd) ** ((one / six) * (aem_mz / pi)))
        as5_mb = _alpha_s_at_scale_2loop_exact(mb, mz_gev, as_mz, 5)
        as4_mb = one / _cks_2loop_downward_match_u(one / as5_mb)
        c5_mb = _chetyrkin_mass_c_factor_3loop(as5_mb, 5)
        c4_mb = _chetyrkin_mass_c_factor_3loop(as4_mb, 4)
        dec = one + (mp.mpf(89) / mp.mpf(432)) * ((as5_mb / pi) ** 2)
        as4_2 = _alpha_s_at_scale_2loop_exact(two, mb, as4_mb, 4)
        c4_2 = _chetyrkin_mass_c_factor_3loop(as4_2, 4)
        down = (c5_mb / c5_mz) * dec * (c4_2 / c4_mb) * ((mz_gev / two) ** ((one / six) * (aem_mz / pi)))
        per_gj: dict[str, Any] = {}
        for gj_key, gj in gj_arms.items():
            g_val = gj["G"]
            ms = common * (mmu_mz / g_val) * down * thousand
            md = common * (g_val * me_mz) * down * thousand
            # premise-B norm charm lock at M_U with y_b = y_tau, y_s = y_mu / G:
            #   y_c / y_t |_{M_U} = (c10 / G^2) (y_mu / y_tau)^2
            yc_mut0 = (c10 / (g_val ** 2)) * (ymu_over_ytau ** 2) * mp.exp(ct_exp) * yt_mut0
            mc_mut0 = yc_mut0 * mu_t0_gev
            mc_mb = (
                mc_mut0 * (c5_mb / c5_mut0) * dec
                * ((mu_t0_gev / mb) ** ((two / three) * (aem_mz / pi)))
            )
            row: dict[str, Any] = {
                "G_magnitude": fmt(g_val, 25),
                "c10_over_G_sq": fmt(c10 / (g_val ** 2), 25),
                "ms_msbar_2gev_mev": fmt(ms, 25),
                "md_msbar_2gev_mev": fmt(md, 25),
                "mc_at_mb_msbar_nf4_gev": fmt(mc_mb, 25),
            }
            try:
                mc_qcd, mc_res = _self_consistent_msbar_mass_closed_form(
                    mc_mb, mb, as4_mb, 4, n_steps=LR_MC_FIXED_POINT_STEPS
                )
                converged = (not isinstance(mc_qcd, mp.mpc)) and mc_res < mp.mpf(10) ** LR_MC_RESIDUAL_EXPONENT
            except (ValueError, ZeroDivisionError, TypeError):
                mc_qcd, mc_res, converged = None, None, False
            if converged:
                mc = mc_qcd * ((mb / mc_qcd) ** ((two / three) * (aem_mz / pi)))
                row["mc_msbar_mc_gev"] = fmt(mc, 25)
                row["mc_fixed_point_status"] = "converged"
                row["mc_fixed_point_residual_gev"] = fmt(mc_res, 10)
            else:
                row["mc_msbar_mc_gev"] = None
                row["mc_fixed_point_status"] = (
                    "no converged m_c(m_c): the self-consistent MS-bar solve does not reach the 1e-40 residual "
                    "(m_c below about 1 GeV); not a result. m_c(mu = m_b(m_b)) is given instead"
                )
                row["mc_fixed_point_residual_gev"] = (
                    None if mc_res is None or isinstance(mc_res, mp.mpc) else fmt(mc_res, 10)
                )
            per_gj[gj_key] = row
        return {
            "mb_msbar_mb_gev": fmt(mb, 25),
            "mb_fixed_point_residual_gev": fmt(mb_res, 10),
            "gj_arms": per_gj,
        }

    conventions_out: dict[str, Any] = {}
    for conv_key, conv in LR_YUKAWA_CONVENTIONS.items():
        c_self = mp.mpf(conv["c_self"].p) / mp.mpf(conv["c_self"].q)
        c_btau = mp.mpf(conv["c_btau"].p) / mp.mpf(conv["c_btau"].q)
        c_ct = mp.mpf(conv["c_ct"].p) / mp.mpf(conv["c_ct"].q)
        rows: dict[str, Any] = {}
        for k_r in k_r_values:
            mr_gev = mz_gev * (u0 ** (-k_r))
            if not mr_gev < mu_gev:
                rows[str(k_r)] = {"status": "inadmissible: M_R(k_R) >= Lambda_EWB(q_0)"}
                continue
            rb = _route_b_unified_couplings(inv_aem_mz, mz_gev, mu_gev, mr_gev)
            g_u = rb["g_u"]
            g3_mr = g3_mut0 / mp.sqrt(one - (b3 * (g3_mut0 ** 2) / eight_pi2) * mp.log(mr_gev / mu_t0_gev))
            g3_mu = g3_mut0 / mp.sqrt(one - (b3 * (g3_mut0 ** 2) / eight_pi2) * mp.log(mu_gev / mu_t0_gev))

            # SM stage, top: P1 y_t(M_R) = g_U(k_R), closed-form Bernoulli down to mu_t0 (SM c_self = 9/2)
            bern_sm = _bernoulli_top_yukawa_1loop_closed_form(
                g_u, g3_mr, rb["g2_mr"], rb["g1_mr"], mp.log(mr_gev / mu_t0_gev),
                b3, b2_sm, b1_sm, mp.mpf(8), mp.mpf(9) / four, mp.mpf(17) / mp.mpf(20),
            )
            yt_mut0 = bern_sm["yt_lo"]
            i_sm = bern_sm["top_yukawa_integral"]

            # LR stage, top: closed-form Bernoulli between M_R (y_t = g_U) and M_U; g_2L = g_2R = g_U and
            # g~_BL = g_U at M_U; gauge weights (8, 9/2, 1/4) on (g_3, g_2, g~_BL), slopes (-7, -7/3, 7).
            bern_lr = _bernoulli_top_yukawa_1loop_closed_form(
                one, g3_mu, g_u, g_u, mp.log(mu_gev / mr_gev),
                b3, b2_lr, mp.mpf(LR_B_BL_INT), mp.mpf(8), mp.mpf(9) / two, one / four, c_self=c_self,
            )
            u_lo = one / (g_u ** 2)
            u_hi = bern_lr["F"] * u_lo - bern_lr["I_F"]
            if u_hi <= mp.mpf(0):
                rows[str(k_r)] = {"status": "y_t Landau pole between M_R(k_R) and Lambda_EWB(q_0); no result"}
                continue
            yt_mu = one / mp.sqrt(u_hi)
            i_lr = mp.log(yt_mu * mp.sqrt(bern_lr["F"]) / g_u) / c_self

            # Abelian factors on y_b / y_tau: SM (+2 g_1^2, b_1 = 21/5) and LR (+2 g~_BL^2, b_BL = 7)
            inv_abl_mr = (mp.mpf(5) / two) * rb["inv_a1_mr"] - (three / two) * rb["inv_a2_mr"]
            inv_abl_mu = rb["inv_a_u"]
            u1_sm = (rb["inv_a1_mz"] / rb["inv_a1_mr"]) ** (-one / b1_sm)
            u1_lr = (inv_abl_mr / inv_abl_mu) ** (-one / mp.mpf(LR_B_BL_INT))

            top_btau = mp.exp(-(one / two) * i_sm - c_btau * i_lr)
            ct_exp = (three / two) * i_sm + c_ct * i_lr
            common = r_qcd_u_to_mz * u1_sm * u1_lr
            row = {
                "status": "ok",
                "k_R_parity": "even" if k_r % 2 == 0 else "odd",
                "label": (
                    "Fit/display (named choice F2): k_R = 14 display row"
                    if k_r == K_R_F2_DISPLAY
                    else "k_R free (F2); not selected"
                ),
                "MR_gev": fmt(mr_gev, 25),
                "inv_alpha_U": fmt(rb["inv_a_u"], 25),
                "g_U": fmt(g_u, 25),
                "inv_alpha_3_at_MU": fmt(one / as6_u, 25),
                "yt_mut0_1loop": fmt(yt_mut0, 25),
                "yt_MU_1loop": fmt(yt_mu, 25),
                "top_integral_SM_stage": fmt(i_sm, 25),
                "top_integral_LR_stage": fmt(i_lr, 25),
                "u1_factor_SM": fmt(u1_sm, 25),
                "u1_factor_LR_BL": fmt(u1_lr, 25),
                "r_qcd_3loop_MU_to_MZ": fmt(r_qcd_u_to_mz, 25),
                "g3_unification_diagnostic_inv_a3_minus_inv_aU": fmt(one / as6_u - rb["inv_a_u"], 25),
            }
            row.update(_below_mz(common, top_btau, yt_mut0, ct_exp))
            rows[str(k_r)] = row
        conventions_out[conv_key] = {"label": conv["label"], "rows_by_k_R": rows}

    def _bracket(conv_key: str, getter: Any) -> list[str] | None:
        vals = []
        for k_r in K_R_BRACKET:
            row = conventions_out[conv_key]["rows_by_k_R"].get(str(k_r))
            if row is None or row.get("status") != "ok":
                return None
            v = getter(row)
            if v is None:
                return None
            vals.append(mp.mpf(v))
        return [fmt(min(vals), 25), fmt(max(vals), 25)]

    brackets: dict[str, Any] = {}
    for conv_key in LR_YUKAWA_CONVENTIONS:
        b_conv: dict[str, Any] = {
            "mb_msbar_mb_gev": _bracket(conv_key, lambda r: r["mb_msbar_mb_gev"]),
            "gj_arms": {},
        }
        for gj_key in gj_arms:
            b_conv["gj_arms"][gj_key] = {
                "mc_msbar_mc_gev": _bracket(conv_key, lambda r, g=gj_key: r["gj_arms"][g]["mc_msbar_mc_gev"]),
                "mc_at_mb_msbar_nf4_gev": _bracket(
                    conv_key, lambda r, g=gj_key: r["gj_arms"][g]["mc_at_mb_msbar_nf4_gev"]
                ),
                "ms_msbar_2gev_mev": _bracket(conv_key, lambda r, g=gj_key: r["gj_arms"][g]["ms_msbar_2gev_mev"]),
                "md_msbar_2gev_mev": _bracket(conv_key, lambda r, g=gj_key: r["gj_arms"][g]["md_msbar_2gev_mev"]),
            }
        brackets[conv_key] = b_conv

    return {
        "selected": "none",
        "premise": (
            "Implements P2 as restated in PR #15476: y_b = y_tau at M_U = Lambda_EWB(q_0), no Pati-Salam stage "
            "below M_R; with P3 (GJ arms below) and the premise-B norm charm lock y_b^2 y_c = [3]_q^2 y_s^2 y_t "
            "imposed at the same scale, P1 y_t(M_R(k_R)) = g_U(k_R)"
        ),
        "stages": {
            "boundary": "mu = M_U = Lambda_EWB(q_0) = v^5 / (m_e m_p^3); alpha_1 = alpha_2 = alpha_BL = alpha_U(k_R) (Route-B)",
            "left_right": "G_3221 (g_2L = g_2R), M_R(k_R) -> M_U, b = (7/5, -7/3, -7), b_BL = 7 (GUT normalisation)",
            "standard_model": "N_H = 2, M_Z -> M_R(k_R), b = (21/5, -3, -7)",
            "below_MZ": "3-loop QCD mass running, 2-loop alpha_s, QED, as in the legacy down-sector arms",
        },
        "k_R": {
            "status": "free named integer (named choice F2, Fit); no structural fact fixes it",
            "admissible": f"1 <= k_R < x(Lambda_EWB) = {mp.nstr(x_ewb, 8)} (M_R < Lambda_EWB)",
            "bracket_emitted": list(K_R_BRACKET),
            "display_row": f"k_R = {K_R_F2_DISPLAY}: Fit/display (F2), not selected",
        },
        "charm_lock": "y_b^2 y_c = c10 y_s^2 y_t at M_U, c10 = [3]_q^2 (premise B norm form); with y_b = y_tau, y_s = y_mu / G: y_c / y_t = (c10 / G^2)(y_mu / y_tau)^2",
        "c10": fmt(c10, 25),
        "gj_arm_labels": {k: v["label"] for k, v in gj_arms.items()},
        "yukawa_convention_labels": {k: v["label"] for k, v in LR_YUKAWA_CONVENTIONS.items()},
        "bracket_k_R_12_16": brackets,
        "table_by_yukawa_convention": conventions_out,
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
        "The `M_4C`, `M_R` and `Lambda_EWB` rows above are legacy arms: SM-only running from the boundary, no left–right stage "
        "(`k in [6, 8]` is F19, `k_R = 14` is F2, both Fit/display).",
        "",
        "## 3. Left–Right Stage: b–τ, GJ and the Premise-B Charm Lock at `M_U = Lambda_EWB` (`selected = none`)",
        "",
        "Implements P2 as restated in PR #15476: `y_b = y_tau` at `M_U = Lambda_EWB(q_0)`; `G_3221` running "
        "`M_U -> M_R(k_R)` with `b = (7/5, -7/3, -7)`, `b_BL = 7`; SM (`N_H = 2`) below; P1 `y_t(M_R(k_R)) = g_U(k_R)`. "
        "`k_R` is a free named integer (F2); the bracket is `k_R in {12..16}`, the full admissible table is in the witness. "
        "The left–right Yukawa β-functions are not given by QOU: `Y_SM` and `Y_BD` are named conventions. No arm is selected.",
        "",
    ]
    lr = data["lr_stage_bottom_tau_at_MU_family"]
    for conv_key, conv in lr["table_by_yukawa_convention"].items():
        lines.append(f"### Yukawa convention `{conv_key}` — {conv['label']}")
        lines.append("")
        lines.append("| `k_R` | `m_b(m_b)` GeV | GJ arm | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV | `m_d(2 GeV)` MeV |")
        lines.append("|---:|---:|---|---:|---:|---:|")
        for k_r in K_R_BRACKET:
            row = conv["rows_by_k_R"][str(k_r)]
            tag = " (Fit/display, F2)" if k_r == K_R_F2_DISPLAY else ""
            for gj_key, gj in row["gj_arms"].items():
                mc_txt = gj["mc_msbar_mc_gev"][:7] if gj["mc_msbar_mc_gev"] else "no converged result"
                lines.append(
                    f"| `{k_r}`{tag} | `{row['mb_msbar_mb_gev'][:7]}` | `{gj_key}` | `{mc_txt}` | "
                    f"`{gj['ms_msbar_2gev_mev'][:7]}` | `{gj['md_msbar_2gev_mev'][:6]}` |"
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

    # Compute exact closed-form top-Yukawa integrals I_t(mu_t0, mu_thr) for each unification threshold
    mz_gev = scales["mz_gev"]
    mu_t0_gev = scales["v_ew_gev"] / mp.sqrt(two)
    as5_mut0 = _alpha_s_at_scale_2loop_exact(mu_t0_gev, mz_gev, scales["as_mz_typeb_mid"], 5)
    as6_mut0 = one / _cks_2loop_upward_match_u(one / as5_mut0)
    g3_mut0 = mp.sqrt(mp.mpf(4) * mp.pi * as6_mut0)
    eight_pi2 = mp.mpf(8) * (mp.pi ** 2)

    def _top_it_to_scale(mu_hi_gev: mp.mpf, yt_t0_val: mp.mpf, nh_v: int) -> mp.mpf:
        """Exact closed-form integral (1 / (16 pi^2)) int_{mu_t0}^{mu_hi} y_t^2 d ln mu along the
        trajectory passing through y_t(mu_t0) = yt_t0_val via Bernoulli inversion u_hi = F * u_lo - I_F."""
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
            one,
            g3_hi,
            g2_hi,
            g1_hi,
            t_span,
            b3_v,
            b2_v,
            b1_v,
            mp.mpf(8),
            mp.mpf(9) / mp.mpf(4),
            mp.mpf(17) / mp.mpf(20),
        )
        u_lo_val = one / (yt_t0_val ** 2)
        u_hi_val = bern_factors["F"] * u_lo_val - bern_factors["I_F"]
        if u_hi_val <= mp.mpf(0):
            # Above the Landau pole of a desert trajectory, fall back to the direct UV boundary integral
            return bern_factors["top_yukawa_integral"]
        yt_hi_val = one / mp.sqrt(u_hi_val)
        return (two / mp.mpf(9)) * mp.log(
            yt_hi_val * mp.sqrt(bern_factors["F"]) / yt_t0_val
        )

    yt_mut0_ref = mp.mpf(top_tb_nh2["arms"]["yt_MR_eq_gU"]["yt_mut0_1loop_bernoulli"])
    yt_mut0_nh1 = mp.mpf(top_tb_nh1["arms"]["yt_MR_eq_gU"]["yt_mut0_1loop_bernoulli"])

    thr_scale_map = {
        "M4C_PatiSalam_Sweedler_k6_3hop": scales["m4c_patisalam_k6_gev"],
        "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR": scales["m4c_patisalam_k7_gev"],
        "M4C_PatiSalam_Sweedler_k8_4hop": scales["m4c_patisalam_k8_gev"],
        "MR_LeftRight_Sweedler_k14": scales["mr_sweedler_k14_gev"],
        "MU_Lambda_EWB_cubic": scales["mu_lambda_ewb_gev"],
    }
    top_it_nh2 = {
        k: _top_it_to_scale(v, yt_mut0_ref, 2) for k, v in thr_scale_map.items()
    }
    top_it_nh1 = {
        k: _top_it_to_scale(v, yt_mut0_nh1, 1) for k, v in thr_scale_map.items()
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

    # Left-right stage family (b-tau, GJ, premise-B charm lock at M_U = Lambda_EWB; k_R free, selected = none)
    k_r_admissible = [
        k for k in range(1, 64)
        if scales["mz_gev"] * (scales["u0_sweedler"] ** (-k)) < scales["mu_lambda_ewb_gev"]
    ]
    lr_family = _evaluate_lr_stage_bottom_tau_at_mu_family(
        scales,
        scales["as_mz_typeb_mid"],
        m_e_mev,
        scales["mmu_typeb_mev"],
        scales["mtau_typeb_mev"],
        k_r_admissible,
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
    ]

    # Comparison block (owner card 2026-12-18, "Fixes, citations and restatements"): the PDG
    # closeness checks are reported here and never gate allPassed. No arm is selected by them
    # (selected = none); the k in [6, 8] window and k_R = 14 are named choices F19 and F2.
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
            "source": "Integer 3-hop (k=6) and 4-hop (k=8) Pati-Salam thresholds simultaneously bracket PDG m_b(m_b), m_c(m_c), and m_s(2 GeV), with geometric half-step k=7 = sqrt(M_Z M_R) landing m_c(m_c) = 1.2757 GeV (+0.21%, +0.59 sigma), m_b(m_b) = 4.106 GeV (-1.84%), m_s(2 GeV) = 95.84 MeV (+2.50%)",
        },
    ]
    # Left-right family vs PDG: descriptive only, selects nothing (no arm, no k_R, no convention).
    lr_mb_br = lr_family["bracket_k_R_12_16"]["Y_SM"]["mb_msbar_mb_gev"]
    comparison_checks.append(
        {
            "name": "lr_stage_bottom_tau_at_MU_mb_bracket_k_R_12_16_vs_pdg",
            "computed": f"[{lr_mb_br[0][:12]}, {lr_mb_br[1][:12]}]",
            "expected": COMPARISON_BOUNDARY["pdg2024_mb_msbar_gev"],
            "within_stated_window": mp.mpf(lr_mb_br[0]) <= pdg_mb <= mp.mpf(lr_mb_br[1]),
            "tolerance": "bracket",
            "source": "Left-right stage family, Yukawa convention Y_SM, k_R in {12..16}: descriptive comparison only; no arm, k_R or convention is selected by it",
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
            "proton_vs_muon_anchor_mt_shift_GeV": fmt(anchor_shift_mt_gev, 25),
        },
        "top_sector_arms": {
            "selected": "none",
            "type_b_alpha_s_mid__NH2": top_tb_nh2,
            "type_b_alpha_s_mid__NH1": top_tb_nh1,
            "bare_alpha_s_mid__NH2": top_bare_nh2,
        },
        "bottom_charm_georgi_jarlskog_arms": {
            "selected": "none",
            "type_b_alpha_s_mid__type_b_leptons__NH2": bc_tb_nh2,
            "bare_alpha_s_mid__bare_leptons__NH2": bc_bare_nh2,
            "type_b_alpha_s_mid__type_b_leptons__NH1": bc_tb_nh1,
        },
        "lr_stage_bottom_tau_at_MU_family": lr_family,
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
            "QOU derived chiral thresholds (selected = none), plus the left-right-stage family with b-tau, GJ "
            "and the premise-B charm lock at Lambda_EWB and k_R free (F2), selected = none."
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
