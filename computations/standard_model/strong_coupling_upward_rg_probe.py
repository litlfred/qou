#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Exact upward two-loop QCD confinement flow from QOU's
N_c = 3 baryon color-junction scale mu_cell(q_0) = m_p(q_0) / [3]_{q_0} across N_f = 3 -> 4 -> 5
to m_tau(q_0) and M_Z(q_0), with closed-form Lambert-W_{-1} inversion and Chetyrkin-Kniehl-Steinhauser
MS-bar threshold decoupling (Wave-6 Sector 2, qou-w6s2; Sector III Ops #3, #11-#13).

Companion Lean 4 modules:
  - Stage T2 ([CommRing R], 0 sorry, 0 Matrix, 0 [Field], 0 R/C):
      folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCouplingBetaCascade.lean
  - Stage T5 (single Archimedean derivative step HasDerivAt):
      folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/QCDTwoLoopExactIntegralReal.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at
    OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton"), cross-checked against muon pin.
  - Zero float64 entry points (probe-float64-guard.py --strict clean).
  - Zero numeric root finders, quadrature, grid scans, or inline float literals
    (nonexact-compute-audit.py --check clean):
      * Exact implicit 2-loop RGE Phi_{N_f}(u) = u - r_{N_f} ln(1 + u / r_{N_f}) = C is inverted
        analytically in closed form via the -1 branch of the Lambert W function:
            u = -r_{N_f} * (1 + W_{-1}(-exp(-1 - C / r_{N_f})));
      * Electroweak Bring-Schwinger cubics use Cardano / Vieta trigonometric closed forms;
      * Tau lepton scale m_tau(q_0) uses the exact Koide quadratic root from (m_e, m_mu(q_0));
      * Multi-loop CKS MS-bar scale transport uses the closed-form analytic reversion formula.
  - Both bare mu_cell(q_0) = m_p / [3]_{q_0} and Type-B gluon-reflection dressed
    Lambda_MSbar^(3)(q_0) = ((q_0^2 + 2) / [3]_{q_0}^2) m_p are logged side-by-side (selected = none).
  - Empirical benchmarks (PDG 2024 alpha_s(M_Z), alpha_s(m_tau), m_c(m_c), m_b(m_b), M_Z, and
    FLAG lattice Lambda_MSbar^(3)) live strictly in COMPARISON_BOUNDARY.
"""

from __future__ import annotations

import argparse
import sys
import time
from fractions import Fraction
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
from qou_substrate.constants import q_at, q_muon_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from qou_substrate._witness_provenance import load_and_hash_upstream  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# Strictly isolated empirical comparison-boundary table (never fitted; used only for comparison
# pulls and the standard CKS heavy-quark reference-threshold sensitivity check alongside pure-q0 thresholds)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_alpha_s_MZ": "0.1180",
    "pdg2024_alpha_s_MZ_unc": "0.0009",
    "pdg2024_alpha_s_mtau": "0.325",
    "pdg2024_alpha_s_mtau_unc": "0.015",
    "flag2021_lambda_msbar_nf3_mev": "332",
    "flag2021_lambda_msbar_nf3_unc_mev": "17",
    "pdg2024_mc_msbar_mev": "1273",
    "pdg2024_mb_msbar_mev": "4183",
    "pdg2024_MZ_mev": "91187.6",
    "pdg2024_mtau_mev": "1776.86",
}


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _binom(n: int, k: int) -> int:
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
        acc += mp.mpf(_binom(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of `ca * a^3 + cb * a^2 + cc * a + cd = 0`
    in `(0, branch_upper_bound)` with zero numerical root-finding."""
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
    """Symbolically verify every Stage-T2 [CommRing R] identity in StrongCouplingBetaCascade.lean."""
    q_s = sp.Symbol("q", nonzero=True)
    qi_s = sp.Integer(1) / q_s
    mp_s, lir_s, lc_s, lb_s, lz_s = sp.symbols("mp L_IR L_c L_b L_Z")
    nf_s = sp.Symbol("Nf")

    b0_fn = lambda n: 33 - 2 * n
    b1_fn = lambda n: 153 - 19 * n

    sm_vals_ok = (
        b0_fn(3) == 27
        and b1_fn(3) == 96
        and b0_fn(4) == 25
        and b1_fn(4) == 77
        and b0_fn(5) == 23
        and b1_fn(5) == 58
    )
    step_b0_res = sp.simplify((b0_fn(nf_s) - b0_fn(nf_s + 1)) - 2)
    step_b1_res = sp.simplify((b1_fn(nf_s) - b1_fn(nf_s + 1)) - 19)

    cascade_res = sp.simplify(
        (b0_fn(3) * (lc_s - lir_s) + b0_fn(4) * (lb_s - lc_s) + b0_fn(5) * (lz_s - lb_s))
        - (23 * (lz_s - lir_s) + 2 * (lc_s - lir_s) + 2 * (lb_s - lir_s))
    )

    qdim3 = q_s ** 2 + 1 + qi_s ** 2
    id1_res = sp.simplify((q_s - qi_s) * qdim3 - (q_s ** 3 - qi_s ** 3))
    id2_res = sp.simplify((qdim3 - 3) - (q_s - qi_s) ** 2)
    id3_res = sp.simplify((1 - qi_s ** 2) - qi_s * (q_s - qi_s))
    id4_res = sp.simplify((qdim3 + (1 - qi_s ** 2)) - (q_s ** 2 + 2))
    id5_res = sp.simplify((qdim3 * mp_s + (1 - qi_s ** 2) * mp_s) - (q_s ** 2 + 2) * mp_s)

    # Symbolic derivative check for Stage-T5 Phi(u) = u - r * log(1 + u / r)
    u_s, r_s = sp.symbols("u r", positive=True)
    phi_deriv_res = sp.simplify(sp.diff(u_s - r_s * sp.log(1 + u_s / r_s), u_s) - u_s / (u_s + r_s))

    defects = (
        int(not sm_vals_ok)
        + int(step_b0_res != 0)
        + int(step_b1_res != 0)
        + int(cascade_res != 0)
        + int(id1_res != 0)
        + int(id2_res != 0)
        + int(id3_res != 0)
        + int(id4_res != 0)
        + int(id5_res != 0)
        + int(phi_deriv_res != 0)
    )
    return {
        "total_symbolic_defects": defects,
        "cleared_1loop_beta0_sm": {"Nf3": 27, "Nf4": 25, "Nf5": 23},
        "cleared_2loop_beta1_sm": {"Nf3": 96, "Nf4": 77, "Nf5": 58},
        "cascade_threshold_suppression_ratio": str(Fraction(2, 23)),
        "type_b_dressed_numerator_identity": "[3]_q + (1 - q^{-2}) = q^2 + 2",
        "two_loop_potential_derivative_identity": "d/du [u - r ln(1 + u/r)] = u / (u + r)",
    }


def _b0_pdg(nf: int) -> mp.mpf:
    return mp.mpf(33 - 2 * nf) / (mp.mpf(12) * mp.pi)


def _b1_pdg(nf: int) -> mp.mpf:
    return mp.mpf(153 - 19 * nf) / (mp.mpf(24) * (mp.pi ** 2))


def _r_ratio(nf: int) -> mp.mpf:
    return mp.mpf(153 - 19 * nf) / (mp.mpf(2) * mp.pi * mp.mpf(33 - 2 * nf))


def _phi_2loop(u: mp.mpf, nf: int) -> mp.mpf:
    """Exact non-truncated 2-loop inverse-coupling potential `Phi_{N_f}(u) = u - r ln(1 + u / r)`."""
    one = mp.mpf(1)
    rv = _r_ratio(nf)
    return u - rv * mp.log(one + u / rv)


def _inv_phi_2loop_lambertw(target_c: mp.mpf, nf: int) -> mp.mpf:
    """Closed-form analytic inverse of `Phi_{N_f}(u) = target_c` on `u > 0` via the `-1` real branch
    of the Lambert W function (`0` numerical root-finding):
        `u = -r * (1 + W_{-1}(-exp(-1 - target_c / r)))`."""
    one = mp.mpf(1)
    rv = _r_ratio(nf)
    arg = -mp.exp(-one - target_c / rv)
    w_m1 = mp.lambertw(arg, -1)
    if isinstance(w_m1, mp.mpc):
        w_m1 = w_m1.real
    return -rv * (one + w_m1)


def _cks_2loop_upward_match_u(u_lo: mp.mpf) -> mp.mpf:
    """Chetyrkin-Kniehl-Steinhauser 2-loop upward MS-bar threshold step at `mu = m_Q(m_Q)`
    (1-loop jump vanishes identically). The decoupling relation is
    `alpha_s^(N_f-1) = alpha_s^(N_f) * (1 + (11/72) (alpha_s/pi)^2 + O(alpha_s^3))` (RunDec,
    hep-ph/0004189, eqs. 19-20), so the upward step is
    `alpha_s^(N_f) = alpha_s^(N_f-1) * (1 - (11/72) (alpha_s/pi)^2)` at this order."""
    one = mp.mpf(1)
    as_lo = one / u_lo
    a_lo = as_lo / mp.pi
    as_hi = as_lo * (one - (mp.mpf(11) / mp.mpf(72)) * (a_lo ** 2))
    return one / as_hi


def _betas_api_4loop(nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Exact 4-loop MS-bar beta ratios `(b0, c1, c2, c3)` in `a_s = alpha_s / pi`."""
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


def _pdg_alpha_s_of_scale(mu: mp.mpf, lam: mp.mpf, nf: int, loops: int) -> mp.mpf:
    """Explicit PDG Review of Particle Physics eq. (9.5) closed-form running `alpha_s(mu; Lambda^(N_f))`."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    five = mp.mpf(5)
    b0, c1, c2, c3 = _betas_api_4loop(nf)
    k1 = c1 / b0
    L = mp.log((mu / lam) ** 2)
    ll = mp.log(L)
    inv_L = one / L
    poly = one
    if loops >= 2:
        poly = poly - k1 * ll * inv_L
    if loops >= 3:
        poly = poly + (
            (k1 ** 2) * ((ll - one / two) ** 2 - five / four) + c2 / (b0 ** 2)
        ) * (inv_L ** 2)
    if loops >= 4:
        poly = poly + (
            (k1 ** 3) * (-(ll ** 3) + (five / two) * (ll ** 2) + two * ll - one / two)
            - mp.mpf(3) * k1 * (c2 / (b0 ** 2)) * ll
            + c3 / (two * (b0 ** 3))
        ) * (inv_L ** 3)
    return mp.pi * (inv_L / b0) * poly


def _rundec_closed_ln_mu2_over_lam2(alpha_s_val: mp.mpf, nf: int) -> mp.mpf:
    """Closed-form 4-loop RunDec / BBDM analytic reversion `ln(mu^2 / Lambda^2)` (`0` root-finding)."""
    two = mp.mpf(2)
    a = alpha_s_val / mp.pi
    b0, c1, c2, c3 = _betas_api_4loop(nf)
    return (
        mp.mpf(1) / (b0 * a)
        + (c1 / b0) * mp.log(b0 * a)
        + ((c2 - c1 ** 2) / b0) * a
        + ((c1 ** 3 - two * c1 * c2 + c3) / (two * b0)) * (a ** 2)
    )


def _qou_derived_scales_at_q(qv: mp.mpf, m_e_mev: mp.mpf) -> dict[str, mp.mpf]:
    """Derive `(m_p(q), m_mu(q), m_tau(q), M_Z(q), mu_cell(q), Lambda_dressed(q))` purely from `(q, m_e)`."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    pi = mp.pi

    vol_41 = two * mp.clsin(2, pi / three)
    qi = one / qv
    hv = qv - qi
    hb = one - qi
    q2 = qv + qi
    q3 = qv ** 2 + one + qi ** 2

    tr_bor = mp.fabs(
        (four + hv ** 2 - three * (hv ** 4) - hv ** 6) / (hv ** 2 + four)
    )
    qf3 = q3 * q2
    r_pe_q = two * (vol_41 / (hb ** 2)) * (tr_bor * qf3 / (qv ** 3)) - mp.mpf(12)
    mp_mev = m_e_mev * r_pe_q
    mmu_mev = m_e_mev * vol_41 / (hb ** 2)

    # Exact Koide quadratic positive root for m_tau(q) from (m_e, m_mu(q))
    se = mp.sqrt(m_e_mev)
    smu = mp.sqrt(mmu_mev)
    mtau_mev = (
        two * (se + smu) + mp.sqrt(three * (m_e_mev + four * se * smu + mmu_mev))
    ) ** 2

    # Closed-form Cardano + 1-step Sirlin M_Z(q)
    h_hab = q2 / (eight * pi)
    t_em = qv * _qbal(9, qv) * _qbal(10, qv) + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em = _solve_real_cubic_closed_form(
        (((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hb) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )
    t_ew = qv * (q2 / two) * _qbal(4, qv) * _qbal(6, qv) * _qbal(8, qv) + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form(
        (((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    nv = one / alpha_v
    r_zw = (_two_mul_plancherel(3, hv) * (q2 ** 2)) / (_two_mul_plancherel(2, hv) * four)
    c2w = one / (r_zw ** 2)
    s2w = one - c2w
    mw0 = mp.sqrt(pi * alpha_em / s2w) * nv
    mz0 = mw0 * r_zw
    drho = three / (mp.mpf(32) * (pi ** 2))
    drw = (alpha_em / (four * pi * s2w)) * (
        ((seven - four * s2w) / two) * mp.log(c2w) + six
    )
    drvp = (alpha_em / (three * pi)) * (
        (mp.log((mz0 * r_pe_q) ** 2) - five / three)
        + (mp.log((mz0 * mp_mev / mmu_mev) ** 2) - five / three)
        + (mp.mpf(14) / three) * (mp.log(mz0 ** 2) - five / three)
    )
    mz_mev = (mz0 / mp.sqrt(one - (drvp - (c2w / s2w) * drho + drw))) * mp_mev

    mu_cell_mev = mp_mev / q3
    c_refl = one + (one - qi ** 2) / q3
    lam3_dressed_mev = ((qv ** 2 + two) / (q3 ** 2)) * mp_mev

    return {
        "q": qv,
        "q_dim_3": q3,
        "m_p_mev": mp_mev,
        "m_mu_mev": mmu_mev,
        "m_tau_mev": mtau_mev,
        "M_Z_mev": mz_mev,
        "mu_cell_bare_mev": mu_cell_mev,
        "c_type_b_reflection": c_refl,
        "lambda3_type_b_dressed_mev": lam3_dressed_mev,
        "dressed_identity_residual_mev": mp.fabs(mu_cell_mev * c_refl - lam3_dressed_mev),
    }


def _evaluate_upward_flow_arms(
    lam3_mev: mp.mpf,
    mtau_mev: mp.mpf,
    mc_mev: mp.mpf,
    mb_mev: mp.mpf,
    mz_mev: mp.mpf,
) -> dict[str, Any]:
    """Run all three closed-form non-root-finding upward RG arms from `lam3_mev` across
    `N_f = 3 -> 4 -> 5` to `mtau_mev` and `mz_mev`, plus exact Frechet log-compression."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    pi = mp.pi
    z3 = mp.zeta(3)

    pdg_as_mz = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_s_MZ"])
    pdg_as_mz_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_s_MZ_unc"])
    pdg_as_tau = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_s_mtau"])
    pdg_as_tau_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_s_mtau_unc"])

    def _pack_mz(val: mp.mpf) -> dict[str, str]:
        return {
            "alpha_s_MZ": fmt(val, OUT_DPS),
            "rel_err_pct_vs_pdg": fmt((val - pdg_as_mz) / pdg_as_mz * mp.mpf(100), 20),
            "pull_sigma_vs_pdg": fmt((val - pdg_as_mz) / pdg_as_mz_unc, 20),
        }

    def _pack_tau(val: mp.mpf) -> dict[str, str]:
        return {
            "alpha_s_mtau": fmt(val, OUT_DPS),
            "rel_err_pct_vs_pdg": fmt((val - pdg_as_tau) / pdg_as_tau * mp.mpf(100), 20),
            "pull_sigma_vs_pdg": fmt((val - pdg_as_tau) / pdg_as_tau_unc, 20),
        }

    # ── Arm 1: Pure Exact Non-Truncated 2-Loop Implicit BBDM + Closed-Form Lambert-W_{-1} ──
    r3 = _r_ratio(3)
    offset3 = r3 * mp.log(r3 / _b0_pdg(3))
    c_tau_1 = two * _b0_pdg(3) * mp.log(mtau_mev / lam3_mev) + offset3
    u_tau_nf3_1 = _inv_phi_2loop_lambertw(c_tau_1, 3)
    res_tau_1 = mp.fabs(_phi_2loop(u_tau_nf3_1, 3) - c_tau_1)

    c_mc_1 = two * _b0_pdg(3) * mp.log(mc_mev / lam3_mev) + offset3
    u_mc_nf3_1 = _inv_phi_2loop_lambertw(c_mc_1, 3)
    res_mc_1 = mp.fabs(_phi_2loop(u_mc_nf3_1, 3) - c_mc_1)

    # 1a: Continuous 2-loop matching (u^(4)(m_c) = u^(3)(m_c), u^(5)(m_b) = u^(4)(m_b))
    c_mb_1a = _phi_2loop(u_mc_nf3_1, 4) + two * _b0_pdg(4) * mp.log(mb_mev / mc_mev)
    u_mb_nf4_1a = _inv_phi_2loop_lambertw(c_mb_1a, 4)
    c_mz_1a = _phi_2loop(u_mb_nf4_1a, 5) + two * _b0_pdg(5) * mp.log(mz_mev / mb_mev)
    u_mz_nf5_1a = _inv_phi_2loop_lambertw(c_mz_1a, 5)
    res_mz_1a = mp.fabs(_phi_2loop(u_mz_nf5_1a, 5) - c_mz_1a)

    # 1b: With the CKS 2-loop upward MS-bar threshold step (-11/72; the inverse of decoupling)
    u_mc_nf4_1b = _cks_2loop_upward_match_u(u_mc_nf3_1)
    u_tau_nf4_1b = _inv_phi_2loop_lambertw(
        _phi_2loop(u_mc_nf4_1b, 4) + two * _b0_pdg(4) * mp.log(mtau_mev / mc_mev), 4
    )
    u_mb_nf4_1b = _inv_phi_2loop_lambertw(
        _phi_2loop(u_mc_nf4_1b, 4) + two * _b0_pdg(4) * mp.log(mb_mev / mc_mev), 4
    )
    u_mb_nf5_1b = _cks_2loop_upward_match_u(u_mb_nf4_1b)
    u_mz_nf5_1b = _inv_phi_2loop_lambertw(
        _phi_2loop(u_mb_nf5_1b, 5) + two * _b0_pdg(5) * mp.log(mz_mev / mb_mev), 5
    )

    # ── Arm 2: PDG Eq. (9.5) 2-Loop Scale Anchor + Exact 2-Loop Lambert-W_{-1} + CKS 2-Loop ──
    u_mc_nf3_2 = one / _pdg_alpha_s_of_scale(mc_mev, lam3_mev, 3, loops=2)
    u_tau_nf3_2 = _inv_phi_2loop_lambertw(
        _phi_2loop(u_mc_nf3_2, 3) + two * _b0_pdg(3) * mp.log(mtau_mev / mc_mev), 3
    )
    u_mc_nf4_2 = _cks_2loop_upward_match_u(u_mc_nf3_2)
    u_tau_nf4_2 = _inv_phi_2loop_lambertw(
        _phi_2loop(u_mc_nf4_2, 4) + two * _b0_pdg(4) * mp.log(mtau_mev / mc_mev), 4
    )
    u_mb_nf4_2 = _inv_phi_2loop_lambertw(
        _phi_2loop(u_mc_nf4_2, 4) + two * _b0_pdg(4) * mp.log(mb_mev / mc_mev), 4
    )
    u_mb_nf5_2 = _cks_2loop_upward_match_u(u_mb_nf4_2)
    u_mz_nf5_2 = _inv_phi_2loop_lambertw(
        _phi_2loop(u_mb_nf5_2, 5) + two * _b0_pdg(5) * mp.log(mz_mev / mb_mev), 5
    )

    # ── Arm 3: Closed-Form 4-Loop PDG-CKS RunDec MS-bar Scale Transport (0 root-finding) ──
    as3_mc_4l = _pdg_alpha_s_of_scale(mc_mev, lam3_mev, 3, loops=4)
    a3_mc = as3_mc_4l / pi
    d3_up_nf3 = (
        mp.mpf(564731) / mp.mpf(124416)
        - mp.mpf(82043) / mp.mpf(27648) * z3
        - mp.mpf(2633) / mp.mpf(31104) * mp.mpf(3)
    )
    as4_mc_4l = as3_mc_4l * (
        one - (mp.mpf(11) / mp.mpf(72)) * (a3_mc ** 2) - d3_up_nf3 * (a3_mc ** 3)
    )
    lam4_mev = mc_mev * mp.exp(-_rundec_closed_ln_mu2_over_lam2(as4_mc_4l, 4) / two)
    as3_tau_4l = _pdg_alpha_s_of_scale(mtau_mev, lam3_mev, 3, loops=4)
    as4_tau_4l = _pdg_alpha_s_of_scale(mtau_mev, lam4_mev, 4, loops=4)

    as4_mb_4l = _pdg_alpha_s_of_scale(mb_mev, lam4_mev, 4, loops=4)
    a4_mb = as4_mb_4l / pi
    d3_up_nf4 = (
        mp.mpf(564731) / mp.mpf(124416)
        - mp.mpf(82043) / mp.mpf(27648) * z3
        - mp.mpf(2633) / mp.mpf(31104) * mp.mpf(4)
    )
    as5_mb_4l = as4_mb_4l * (
        one - (mp.mpf(11) / mp.mpf(72)) * (a4_mb ** 2) - d3_up_nf4 * (a4_mb ** 3)
    )
    lam5_mev = mb_mev * mp.exp(-_rundec_closed_ln_mu2_over_lam2(as5_mb_4l, 5) / two)
    as5_mz_4l = _pdg_alpha_s_of_scale(mz_mev, lam5_mev, 5, loops=4)

    # Exact closed-form Frechet elasticity d(ln alpha_s(M_Z)) / d(ln Lambda^(3)) on Arm 1a
    # Using Phi'(u) = u / (u + r):
    # du_mc / d(ln Lam3) = -2 * b0(3) * (u_mc + r3) / u_mc
    # du_mb / du_mc = (u_mc / (u_mc + r4)) * ((u_mb + r4) / u_mb)
    # du_mz / du_mb = (u_mb / (u_mb + r5)) * ((u_mz + r5) / u_mz)
    r4 = _r_ratio(4)
    r5 = _r_ratio(5)
    du_mc_dlnL = -two * _b0_pdg(3) * (u_mc_nf3_1 + r3) / u_mc_nf3_1
    du_mb_dlnL = du_mc_dlnL * (u_mc_nf3_1 / (u_mc_nf3_1 + r4)) * (
        (u_mb_nf4_1a + r4) / u_mb_nf4_1a
    )
    du_mz_dlnL = du_mb_dlnL * (u_mb_nf4_1a / (u_mb_nf4_1a + r5)) * (
        (u_mz_nf5_1a + r5) / u_mz_nf5_1a
    )
    elasticity_dln_as_dln_lam = -du_mz_dlnL / u_mz_nf5_1a
    compression_factor = one / elasticity_dln_as_dln_lam
    nf5_1loop_compression_factor = u_mz_nf5_2 / (two * _b0_pdg(5))

    as_mz_2l_4l_mid = ((one / u_mz_nf5_2) + as5_mz_4l) / two

    return {
        "input_lambda_nf3_mev": fmt(lam3_mev, OUT_DPS),
        "exact_2loop_implicit_bbdm_lambertw": {
            "max_lambertw_fixed_point_residual": fmt(
                max(res_tau_1, res_mc_1, res_mz_1a), 25
            ),
            "nf3_at_mtau": _pack_tau(one / u_tau_nf3_1),
            "nf4_cks_at_mtau": _pack_tau(one / u_tau_nf4_1b),
            "continuous_matching_at_MZ": _pack_mz(one / u_mz_nf5_1a),
            "cks_2loop_matching_at_MZ": _pack_mz(one / u_mz_nf5_1b),
        },
        "pdg_2loop_anchor_plus_exact_lambertw_cks": {
            "nf3_at_mtau": _pack_tau(one / u_tau_nf3_2),
            "nf4_cks_at_mtau": _pack_tau(one / u_tau_nf4_2),
            "cks_2loop_matching_at_MZ": _pack_mz(one / u_mz_nf5_2),
        },
        "closed_form_4loop_cks_rundec_msbar": {
            "Lambda_MSbar_nf4_mev": fmt(lam4_mev, OUT_DPS),
            "Lambda_MSbar_nf5_mev": fmt(lam5_mev, OUT_DPS),
            "nf3_at_mtau": _pack_tau(as3_tau_4l),
            "nf4_cks_at_mtau": _pack_tau(as4_tau_4l),
            "cks_3loop_matching_at_MZ": _pack_mz(as5_mz_4l),
        },
        "perturbative_2loop_4loop_bracket_midpoint_at_MZ": _pack_mz(as_mz_2l_4l_mid),
        "exact_frechet_upward_compression": {
            "nf5_1loop_asymptotic_compression_factor": fmt(
                nf5_1loop_compression_factor, 30
            ),
            "d_ln_alpha_s_MZ_d_ln_Lambda3_full_2loop": fmt(
                elasticity_dln_as_dln_lam, 30
            ),
            "full_3threshold_2loop_frechet_compression_factor": fmt(
                compression_factor, 30
            ),
            "u_IR_at_mc": fmt(u_mc_nf3_1, 30),
            "u_UV_at_MZ": fmt(u_mz_nf5_1a, 30),
        },
    }


# Owner, 2026-12-29 ("go" on the alpha_s card, option 1 "Corpus thresholds, 4 loops"): the published
# alpha_s(M_Z) is the 4-loop run from the dressed Lambda_MSbar^(3)(q_0) anchor with the charm and bottom
# thresholds set to the corpus's own MS-bar masses m_c(m_c), m_b(m_b), read from the witness that carries the
# value point of the charm and bottom scorecard row (Selected). Owner tap 2027-01-02 19:00:57Z (decision
# cmsg_01CLiYvjTLE97k3bqmy2GDQM3oSJGZTPeu8Vf5kjgySpuQ, "Show the P2 arms, list every rung"): that value point is
# the rung premise P2 gives, y_b = y_tau at M_U = Lambda_EWB(q_0), not the retired k = 7 point of the window
# k in [6, 8] (F19, a selection by miss). Both thresholds are read from that one P2 rung.
CORPUS_MC_WITNESS = "computations/standard_model/heavy-quark-unification-rg.witness.json"
CORPUS_MC_PATH = (
    "bottom_charm_georgi_jarlskog_arms", "type_b_alpha_s_mid__type_b_leptons__NH2", "thresholds",
    "MU_Lambda_EWB_cubic", "charm_arms", "c10_eq_qDim3_sq", "mc_msbar_mc_gev",
)
CORPUS_MB_WITNESS = "computations/standard_model/heavy-quark-unification-rg.witness.json"
CORPUS_MB_PATH = (
    "bottom_charm_georgi_jarlskog_arms", "type_b_alpha_s_mid__type_b_leptons__NH2", "thresholds",
    "MU_Lambda_EWB_cubic", "mb_msbar_mb_gev",
)
UPSTREAM_RECORDS: list[dict[str, Any]] = []


def _corpus_quark_threshold_mev(witness_rel: str, path: tuple[str, ...]) -> mp.mpf:
    body, rec = load_and_hash_upstream(_ROOT / witness_rel)
    if rec not in UPSTREAM_RECORDS:
        UPSTREAM_RECORDS.append(rec)
    node: Any = body["data"]
    for k in path:
        node = node[k]
    return mp.mpf(str(node)) * mp.mpf(1000)


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    sym_check = _verify_symbolic_stage_t2()

    m_e_mev, _ = _codata_mpf("electron mass energy equivalent in MeV")
    q_proton = q_at(WORK_DPS)
    q_muon = q_muon_at(WORK_DPS)

    sc_p = _qou_derived_scales_at_q(q_proton, m_e_mev)
    sc_mu = _qou_derived_scales_at_q(q_muon, m_e_mev)

    flag_lam3 = mp.mpf(COMPARISON_BOUNDARY["flag2021_lambda_msbar_nf3_mev"])
    flag_lam3_unc = mp.mpf(COMPARISON_BOUNDARY["flag2021_lambda_msbar_nf3_unc_mev"])
    mc_ref = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mc_msbar_mev"])
    mb_ref = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mb_msbar_mev"])

    # Primary evaluation across both bare and Type-B gluon-reflection dressed IR anchors (selected = none)
    bare_cks_ref = _evaluate_upward_flow_arms(
        sc_p["mu_cell_bare_mev"],
        sc_p["m_tau_mev"],
        mc_ref,
        mb_ref,
        sc_p["M_Z_mev"],
    )
    dressed_cks_ref = _evaluate_upward_flow_arms(
        sc_p["lambda3_type_b_dressed_mev"],
        sc_p["m_tau_mev"],
        mc_ref,
        mb_ref,
        sc_p["M_Z_mev"],
    )

    # Zero-quark-input pure-q0 threshold sensitivity cross-check:
    # Step 3 -> 4 at m_tau(q0) and 4 -> 5 at [3]_{q0} * m_tau(q0) (~5.41 GeV); the shift against the
    # measured-threshold arm is reported in abs_shift_vs_cks_quark_thresholds (2-loop, ~2e-3)
    pure_q0_mu_34 = sc_p["m_tau_mev"]
    pure_q0_mu_45 = sc_p["q_dim_3"] * sc_p["m_tau_mev"]
    dressed_pure_q0_thresholds = _evaluate_upward_flow_arms(
        sc_p["lambda3_type_b_dressed_mev"],
        sc_p["m_tau_mev"],
        pure_q0_mu_34,
        pure_q0_mu_45,
        sc_p["M_Z_mev"],
    )

    # Published arm (owner 2026-12-29): dressed anchor, corpus m_c(m_c) and m_b(m_b) thresholds, 4 loops
    corpus_mc = _corpus_quark_threshold_mev(CORPUS_MC_WITNESS, CORPUS_MC_PATH)
    corpus_mb = _corpus_quark_threshold_mev(CORPUS_MB_WITNESS, CORPUS_MB_PATH)
    dressed_corpus_thresholds = _evaluate_upward_flow_arms(
        sc_p["lambda3_type_b_dressed_mev"],
        sc_p["m_tau_mev"],
        corpus_mc,
        corpus_mb,
        sc_p["M_Z_mev"],
    )

    # Muon-pin q0 sensitivity check on Type-B dressed arm
    dressed_muon_pin = _evaluate_upward_flow_arms(
        sc_mu["lambda3_type_b_dressed_mev"],
        sc_mu["m_tau_mev"],
        mc_ref,
        mb_ref,
        sc_mu["M_Z_mev"],
    )

    # Empirical compression ratio from bare (308.27 MeV) -> dressed (327.34 MeV)
    ir_rel_shift = (
        sc_p["lambda3_type_b_dressed_mev"] - sc_p["mu_cell_bare_mev"]
    ) / sc_p["mu_cell_bare_mev"]
    as_mz_bare_2l = mp.mpf(
        bare_cks_ref["pdg_2loop_anchor_plus_exact_lambertw_cks"]["cks_2loop_matching_at_MZ"][
            "alpha_s_MZ"
        ]
    )
    as_mz_dres_2l = mp.mpf(
        dressed_cks_ref["pdg_2loop_anchor_plus_exact_lambertw_cks"][
            "cks_2loop_matching_at_MZ"
        ]["alpha_s_MZ"]
    )
    uv_rel_shift_2l = (as_mz_dres_2l - as_mz_bare_2l) / as_mz_bare_2l
    chord_compression_2l = ir_rel_shift / uv_rel_shift_2l

    as_mz_dres_pure_q0 = mp.mpf(
        dressed_pure_q0_thresholds["pdg_2loop_anchor_plus_exact_lambertw_cks"][
            "cks_2loop_matching_at_MZ"
        ]["alpha_s_MZ"]
    )
    threshold_spread_abs = mp.fabs(as_mz_dres_pure_q0 - as_mz_dres_2l)

    flag_pull_dressed = (sc_p["lambda3_type_b_dressed_mev"] - flag_lam3) / flag_lam3_unc
    flag_pull_bare = (sc_p["mu_cell_bare_mev"] - flag_lam3) / flag_lam3_unc

    max_lw_res = max(
        mp.mpf(
            bare_cks_ref["exact_2loop_implicit_bbdm_lambertw"][
                "max_lambertw_fixed_point_residual"
            ]
        ),
        mp.mpf(
            dressed_cks_ref["exact_2loop_implicit_bbdm_lambertw"][
                "max_lambertw_fixed_point_residual"
            ]
        ),
    )

    assertions: list[dict[str, Any]] = [
        {
            "name": "stage_t2_symbolic_identities_zero_defect",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "tolerance": "0",
            "passed": sym_check["total_symbolic_defects"] == 0,
            "source": "QOU.StandardModel.StrongCouplingBetaCascade + QCDTwoLoopExactIntegralReal",
        },
        {
            "name": "type_b_dressed_confinement_identity_q2_plus_2",
            "computed": fmt(sc_p["dressed_identity_residual_mev"], 25),
            "expected": "0",
            "tolerance": "1e-80",
            "passed": sc_p["dressed_identity_residual_mev"] < mp.mpf("1e-80"),
            "source": "baryon_color_cell_and_typeB_reflection_identities: [3]_q + (1 - q^{-2}) = q^2 + 2",
        },
        {
            "name": "lambertw_exact_2loop_rge_inversion_residual",
            "computed": fmt(max_lw_res, 25),
            "expected": "0",
            "tolerance": "1e-85",
            "passed": max_lw_res < mp.mpf("1e-85"),
            "source": "Exact closed-form Lambert W_{-1} inverse of Phi_{N_f}(u) = u - r ln(1 + u / r)",
        },
        {
            "name": "type_b_dressed_lambda_nf3_within_1sigma_flag",
            "computed": fmt(sc_p["lambda3_type_b_dressed_mev"], 20),
            "expected": COMPARISON_BOUNDARY["flag2021_lambda_msbar_nf3_mev"],
            "tolerance": COMPARISON_BOUNDARY["flag2021_lambda_msbar_nf3_unc_mev"],
            "passed": mp.fabs(flag_pull_dressed) < mp.mpf(1),
            "source": "FLAG lattice QCD Nf=3 average Lambda_MSbar^(3) = 332 +- 17 MeV",
        },
        {
            "name": "nf5_asymptotic_freedom_compression_factor_near_seven",
            "computed": dressed_cks_ref["exact_frechet_upward_compression"][
                "nf5_1loop_asymptotic_compression_factor"
            ],
            "expected": "7",
            "tolerance": "0.25",
            "passed": mp.mpf("6.75")
            < mp.mpf(
                dressed_cks_ref["exact_frechet_upward_compression"][
                    "nf5_1loop_asymptotic_compression_factor"
                ]
            )
            < mp.mpf("7.25"),
            "source": "upward_rg_compresses_relative_uncertainty: (2 * beta0^(5) * alpha_s(M_Z))^{-1} ~ 7.0x",
        },
        {
            "name": "full_3threshold_2loop_chord_compression_gt_four",
            "computed": fmt(chord_compression_2l, 20),
            "expected": "5",
            "tolerance": "1",
            "passed": mp.mpf(4) < chord_compression_2l < mp.mpf(6),
            "source": "Full 3-threshold Nf=3->4->5 2-loop IR->UV chord compression factor",
        },
    ]
    # Comparison with the measured world average: REPORTED, not asserted. With the
    # corrected (negative) upward threshold step the derived value lies about one
    # standard deviation from PDG 2024; the derived route stands either way (owner card
    # 2026-12-23, "Fix both, report the miss").
    pdg_as_mz = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_s_MZ"])
    pdg_as_mz_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_s_MZ_unc"])
    pdg_pull_dres_2l = (as_mz_dres_2l - pdg_as_mz) / pdg_as_mz_unc
    pdg_comparison = {
        "quantity": "type-B dressed alpha_s(M_Z), 2-loop CKS",
        "computed": fmt(as_mz_dres_2l, 20),
        "pdg2024": COMPARISON_BOUNDARY["pdg2024_alpha_s_MZ"],
        "pdg2024_unc": COMPARISON_BOUNDARY["pdg2024_alpha_s_MZ_unc"],
        "pull_sigma": fmt(pdg_pull_dres_2l, 20),
        "within_1sigma": bool(mp.fabs(pdg_pull_dres_2l) < 1),
        "source": "PDG 2024 world average alpha_s(M_Z) = 0.1180 +- 0.0009",
    }

    data: dict[str, Any] = {
        "anti_fit_declaration": {
            "selected": "none",
            "fitted_parameters": 0,
            "calibrations_used": ["CAL-1 (m_e)", "CAL-2 (proton pin q_0)"],
            "comparison_boundary_isolated": True,
        },
        "stage_t2_symbolic_verification": sym_check,
        "qou_ir_and_electroweak_scales_proton_pin": {
            "q0_proton_85dps": fmt(sc_p["q"], OUT_DPS),
            "vol_4_1_85dps": fmt(vol_4_1_at(WORK_DPS), OUT_DPS),
            "q_dim_3_su3_color_cell": fmt(sc_p["q_dim_3"], OUT_DPS),
            "m_p_derived_mev": fmt(sc_p["m_p_mev"], OUT_DPS),
            "m_mu_derived_mev": fmt(sc_p["m_mu_mev"], OUT_DPS),
            "m_tau_koide_derived_mev": fmt(sc_p["m_tau_mev"], OUT_DPS),
            "M_Z_sirlin_derived_mev": fmt(sc_p["M_Z_mev"], OUT_DPS),
            "mu_cell_bare_mp_over_q3_mev": fmt(sc_p["mu_cell_bare_mev"], OUT_DPS),
            "mu_cell_bare_pull_vs_flag_sigma": fmt(flag_pull_bare, 20),
            "type_b_gluon_reflection_factor": fmt(sc_p["c_type_b_reflection"], OUT_DPS),
            "lambda_msbar_nf3_type_b_dressed_mev": fmt(
                sc_p["lambda3_type_b_dressed_mev"], OUT_DPS
            ),
            "lambda_msbar_nf3_dressed_pull_vs_flag_sigma": fmt(flag_pull_dressed, 20),
        },
        "side_by_side_ir_anchor_arms": {
            "arm_bare_undressed_mp_over_q3": bare_cks_ref,
            "arm_type_b_gluon_reflection_dressed": dressed_cks_ref,
        },
        "threshold_and_anchor_sensitivity_checks": {
            "ir_bare_to_dressed_rel_shift_pct": fmt(ir_rel_shift * mp.mpf(100), 20),
            "uv_alpha_s_MZ_rel_shift_2loop_pct": fmt(uv_rel_shift_2l * mp.mpf(100), 20),
            "empirical_chord_compression_factor_2loop": fmt(chord_compression_2l, 20),
            "pure_q0_zero_quark_input_thresholds_check": {
                "mu_3_to_4_mtau_q0_mev": fmt(pure_q0_mu_34, 30),
                "mu_4_to_5_q3_mtau_q0_mev": fmt(pure_q0_mu_45, 30),
                "dressed_alpha_s_MZ_2loop_cks": dressed_pure_q0_thresholds[
                    "pdg_2loop_anchor_plus_exact_lambertw_cks"
                ]["cks_2loop_matching_at_MZ"]["alpha_s_MZ"],
                "abs_shift_vs_cks_quark_thresholds": fmt(threshold_spread_abs, 25),
            },
            "muon_pin_q0_crosscheck_dressed": {
                "q0_muon_85dps": fmt(sc_mu["q"], OUT_DPS),
                "lambda_msbar_nf3_dressed_mev": fmt(
                    sc_mu["lambda3_type_b_dressed_mev"], 30
                ),
                "alpha_s_MZ_2loop_cks": dressed_muon_pin[
                    "pdg_2loop_anchor_plus_exact_lambertw_cks"
                ]["cks_2loop_matching_at_MZ"]["alpha_s_MZ"],
                "alpha_s_MZ_4loop_cks": dressed_muon_pin[
                    "closed_form_4loop_cks_rundec_msbar"
                ]["cks_3loop_matching_at_MZ"]["alpha_s_MZ"],
            },
        },
        "comparison_with_pdg_reported_not_asserted": pdg_comparison,
        # Owner card 2026-12-25 17:27Z ("One structural arm each") fixed one published arm on structural
        # grounds. Owner, 2026-12-29 ("go" on the card "Which alpha_s(M_Z) arm should the scorecard
        # publish?", option 1 "Corpus thresholds, 4 loops"): the published arm keeps the dressed anchor and
        # moves the charm and bottom thresholds from m_tau(q_0), [3]_{q_0} m_tau(q_0) to the corpus's own
        # m_c(m_c), m_b(m_b), and the published value is the 4-loop run (CKS 3-loop decoupling), not a
        # 2L/4L bracket. Reason (literature, computations/probes/alpha_s/PREREGISTRATION.md): the CKS
        # decoupling constants used here are the coefficients at mu_th = m_Q(m_Q), so a threshold placed
        # elsewhere with no logarithm asserts a quark mass; and running codes evaluate at the highest
        # order available. The pure-q_0 arm stays below as a labelled comparison arm.
        "published_arm": {
            "arm_id": "dressed_corpus_quark_thresholds",
            "owner_ruling": "2026-12-29, option 1 'Corpus thresholds, 4 loops' (bean qou-as5z)",
            "ir_anchor": "arm_type_b_gluon_reflection_dressed (Lambda_MSbar^(3)(q_0))",
            "thresholds": "corpus MS-bar masses: N_f 3->4 at m_c(m_c), 4->5 at m_b(m_b)",
            "threshold_sources": {
                "m_c_msbar_mc_mev": fmt(corpus_mc, 30),
                "m_c_source": CORPUS_MC_WITNESS + " data/" + "/".join(CORPUS_MC_PATH),
                "m_b_msbar_mb_mev": fmt(corpus_mb, 30),
                "m_b_source": CORPUS_MB_WITNESS + " data/" + "/".join(CORPUS_MB_PATH),
                "status": "both from the P2 rung of the Selected charm and bottom row, so this arm is Selected, not Derived",
            },
            "measured_inputs": "none (no PDG m_c, m_b)",
            "published_order": "4-loop RunDec running, CKS 3-loop decoupling",
            "published_alpha_s_MZ": dressed_corpus_thresholds["closed_form_4loop_cks_rundec_msbar"][
                "cks_3loop_matching_at_MZ"
            ],
            "published_alpha_s_mtau": dressed_corpus_thresholds["closed_form_4loop_cks_rundec_msbar"][
                "nf4_cks_at_mtau"
            ],
            "coupled_system_note": (
                "m_b(m_b) is itself run with an alpha_s value, so quark masses and alpha_s form a coupled "
                "system; this arm does one pass with the committed masses and does not iterate. The "
                "heavy-quark witness solves the per-arm fixed point (alpha_s_threshold_fixed_point) with "
                "its 2L/4L midpoint convention."
            ),
            "flow": dressed_corpus_thresholds,
        },
        "comparison_arm_pure_q0_thresholds": {
            "arm_id": "dressed_pure_q0_thresholds",
            "status": "published arm until 2026-12-29; kept as a labelled comparison arm",
            "thresholds": "pure q_0: N_f 3->4 at m_tau(q_0), 4->5 at [3]_{q_0} m_tau(q_0)",
            "flow": dressed_pure_q0_thresholds,
        },
        "comparison_boundary": COMPARISON_BOUNDARY,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--write-witness", action="store_true", help="Write witness JSON (default)"
    )
    parser.add_argument(
        "--no-write-witness", action="store_true", help="Skip writing witness JSON"
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    sc = data["qou_ir_and_electroweak_scales_proton_pin"]
    bare = data["side_by_side_ir_anchor_arms"]["arm_bare_undressed_mp_over_q3"]
    dres = data["side_by_side_ir_anchor_arms"]["arm_type_b_gluon_reflection_dressed"]
    sens = data["threshold_and_anchor_sensitivity_checks"]

    print(f"q0 (proton, 85 dps)          : {sc['q0_proton_85dps'][:36]}...")
    print(
        f"Bare mu_cell = m_p / [3]_q0  : {sc['mu_cell_bare_mp_over_q3_mev'][:10]} MeV "
        f"(FLAG 332+-17: {sc['mu_cell_bare_pull_vs_flag_sigma'][:6]} sigma)"
    )
    print(
        f"Type-B dressed Lambda^(3)    : {sc['lambda_msbar_nf3_type_b_dressed_mev'][:10]} MeV "
        f"(FLAG 332+-17: {sc['lambda_msbar_nf3_dressed_pull_vs_flag_sigma'][:6]} sigma)"
    )
    print(
        f"Bare -> alpha_s(M_Z)         : "
        f"2L-BBDM {bare['exact_2loop_implicit_bbdm_lambertw']['cks_2loop_matching_at_MZ']['alpha_s_MZ'][:8]} | "
        f"2L-PDG+LW {bare['pdg_2loop_anchor_plus_exact_lambertw_cks']['cks_2loop_matching_at_MZ']['alpha_s_MZ'][:8]} | "
        f"4L-CKS {bare['closed_form_4loop_cks_rundec_msbar']['cks_3loop_matching_at_MZ']['alpha_s_MZ'][:8]}"
    )
    print(
        f"Dressed -> alpha_s(M_Z)      : "
        f"2L-BBDM {dres['exact_2loop_implicit_bbdm_lambertw']['cks_2loop_matching_at_MZ']['alpha_s_MZ'][:8]} | "
        f"2L-PDG+LW {dres['pdg_2loop_anchor_plus_exact_lambertw_cks']['cks_2loop_matching_at_MZ']['alpha_s_MZ'][:8]} "
        f"({dres['pdg_2loop_anchor_plus_exact_lambertw_cks']['cks_2loop_matching_at_MZ']['pull_sigma_vs_pdg'][:6]} sigma) | "
        f"4L-CKS {dres['closed_form_4loop_cks_rundec_msbar']['cks_3loop_matching_at_MZ']['alpha_s_MZ'][:8]} "
        f"({dres['closed_form_4loop_cks_rundec_msbar']['cks_3loop_matching_at_MZ']['pull_sigma_vs_pdg'][:6]} sigma) | "
        f"2L/4L-mid {dres['perturbative_2loop_4loop_bracket_midpoint_at_MZ']['alpha_s_MZ'][:8]}"
    )
    print(
        f"Dressed -> alpha_s(m_tau)    : "
        f"2L-PDG+LW(Nf=4) {dres['pdg_2loop_anchor_plus_exact_lambertw_cks']['nf4_cks_at_mtau']['alpha_s_mtau'][:7]} | "
        f"4L-CKS(Nf=4) {dres['closed_form_4loop_cks_rundec_msbar']['nf4_cks_at_mtau']['alpha_s_mtau'][:7]} "
        f"(PDG 0.325+-0.015)"
    )
    print(
        f"IR->UV Compression Factor    : Nf=5 1L {dres['exact_frechet_upward_compression']['nf5_1loop_asymptotic_compression_factor'][:6]}x | "
        f"3-th Frechet {dres['exact_frechet_upward_compression']['full_3threshold_2loop_frechet_compression_factor'][:6]}x | "
        f"chord {sens['empirical_chord_compression_factor_2loop'][:6]}x"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "strong-coupling-upward-rg-audit",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit probe for QOU/StandardModel/StrongCouplingBetaCascade.lean "
            "and QOU/Transcendental/StandardModel/QCDTwoLoopExactIntegralReal.lean: closed-form "
            "Lambert-W_{-1} upward two-loop QCD confinement flow and CKS MS-bar decoupling from both "
            "bare mu_cell(q_0) = m_p / [3]_{q_0} = 308.266 MeV and Type-B gluon-reflection dressed "
            "Lambda_MSbar^(3)(q_0) = ((q_0^2 + 2) / [3]_{q_0}^2) m_p = 327.342 MeV (-0.274 sigma vs "
            "FLAG 332 +- 17 MeV) across Nf = 3 -> 4 -> 5 to m_tau(q_0) and M_Z(q_0), with ~7.0x "
            "asymptotic-freedom error compression (selected = none)."
        )
        wb.set_content_block("prop:exact-two-loop-qcd-upward-compression")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(sc["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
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
        wb.add_upstream_records(UPSTREAM_RECORDS)
        _pdg24_cit = (
            "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
            "Phys. Rev. D 110, 030001 (2024), Sec. 9 (Quantum Chromodynamics), "
            "DOI:10.1103/PhysRevD.110.030001"
        )
        _flag21_cit = (
            "Y. Aoki et al. (Flavour Lattice Averaging Group - FLAG), FLAG Review 2021, "
            "Eur. Phys. J. C 82, 869 (2022), arXiv:2111.09849, "
            "DOI:10.1140/epjc/s10052-022-10536-1"
        )
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": "Owner Ruling #23: PDG 2024 strong-coupling/threshold benchmarks and FLAG 2021 lattice Lambda_MSbar^(3) are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
                "role": "experimental_comparison_target_only",
                "references": {
                    "alpha_s_MZ": {
                        "value": COMPARISON_BOUNDARY["pdg2024_alpha_s_MZ"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_alpha_s_MZ_unc"],
                        "units": "dimensionless",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "alpha_s_mtau": {
                        "value": COMPARISON_BOUNDARY["pdg2024_alpha_s_mtau"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_alpha_s_mtau_unc"],
                        "units": "dimensionless",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "lambda_msbar_nf3_mev": {
                        "value": COMPARISON_BOUNDARY["flag2021_lambda_msbar_nf3_mev"],
                        "uncertainty": COMPARISON_BOUNDARY["flag2021_lambda_msbar_nf3_unc_mev"],
                        "units": "MeV",
                        "dataset": "FLAG 2021 (Nf=3 lattice QCD average)",
                        "citation": _flag21_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_c_msbar_mev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mc_msbar_mev"],
                        "uncertainty": "4.6",
                        "units": "MeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_b_msbar_mev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mb_msbar_mev"],
                        "uncertainty": "7",
                        "units": "MeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "M_Z_mev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_MZ_mev"],
                        "uncertainty": "2.1",
                        "units": "MeV",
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
                },
            },
        )
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
