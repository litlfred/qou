#!/usr/bin/env python3
# polynomial_q_not_applicable: 120/115/85-dps proton-pinned SymPy + python-flint Arb + mpmath certification of exact coupled fundamental-constant drift ratios R_{mu/alpha}, R_{X_q/alpha}, R_{(m_mu/m_e)/alpha}, R_{(m_K/m_pi)/alpha} and coupled Thorium-229 148.38 nm optical nuclear clock sensitivity under single-parameter local substrate variation q(x).
"""
th229_optical_clock_coupled_drift_probe.py — Certified 120-dps python-flint Arb /
115-dps mpmath / 85-dps output + exact SymPy symbolic differentiation probe certifying
the coupled electromagnetic and strong-sector drift ratios predicted by QOU under any
hypothetical spacetime variation of the single substrate parameter q(x), specifically
tailored to the 229Th 148.38 nm optical nuclear clock and optical/microwave atomic clock
comparison networks.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Evaluates exact analytic logarithmic derivatives kappa_O = d ln(O) / d ln(q) at the
canonical proton-pinned substrate value q_0 for:
  1. Full CS-resummed fine-structure constant alpha_EM(q) from `alpha_em_inv_sym_exact(q)`
     (plus bare force-carrier q [9]_q [10]_q and leading 3-strand [3]_q^-1 proxy).
  2. Full canonical Borromean proton-to-electron mass ratio mu(q) = m_p/m_e(q)
     = 2 * (Vol(4_1)/hbar_q^2) * F_Bor(q) - 12 (plus leading muon ratio m_mu/m_e = Vol(4_1)/hbar_q^2).
  3. Strong-sector quark-mass-to-QCD-scale ratio X_q(q) = m_q / Lambda_QCD(q) across all
     three QOU QCD-scale definitions:
       - Type-B dressed Lambda^(3)(q)/m_p(q) = (q^2 + 2)/[3]_q^2 (canonical),
       - Proton-mass denominator m_e(q)/m_p(q) = 1/mu(q),
       - Bare cell scale mu_cell(q)/m_p(q) = 1/[3]_q.
  4. Meson ratio m_K/m_pi(q) from m_K^2/m_pi^2 = [3]_q [4]_q + (alpha(q)/pi) (1 + ln(1 + hbar_q)).
  5. Exact parameter-free co-variation ratios R_{O/alpha} = (dO/O) / (d alpha/alpha) = kappa_O / kappa_alpha
     and coupled 229Th clock sensitivity K_eff^QOU(K_alpha, K_Xq) = K_alpha + R_{Xq/alpha} K_Xq.
"""
from __future__ import annotations

import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from hecke_core_symbolic import alpha_em_inv_sym_exact, q as q_sym  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 120
OUT_DPS = 85


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _qint_arb(k: int, q: flint.arb) -> flint.arb:
    return (q ** k - q ** (-k)) / (q - q ** (-1))


def _alpha_em_inv_arb(q: flint.arb) -> flint.arb:
    """Exact 120-dps FLINT evaluation of canonical CS-resummed alpha_EM^-1(q)."""
    pi2 = flint.arb.pi() ** 2
    qi = flint.arb(1) / q
    n2 = _qint_arb(2, q)
    n3 = _qint_arb(3, q)
    n5 = _qint_arb(5, q)
    n9 = _qint_arb(9, q)
    n10 = _qint_arb(10, q)
    bare = q * n9 * n10

    cs_29 = pi2 * flint.arb(10) / flint.arb(9)
    cs_35 = pi2 * flint.arb(16) / flint.arb(15)
    c1 = (cs_29 + cs_35) * (n2 / flint.arb(2)) * ((flint.arb(1) - qi) ** 2) / bare

    sl = flint.arb(8)
    linking = flint.arb(17)
    g_cl_11 = cs_29 + pi2 * (sl ** 2) / flint.arb(18 * 18)
    g_cl_22 = cs_35 + pi2 * (sl ** 2) / flint.arb(15 * 15)
    g_cl_12 = pi2 * (linking ** 2) / flint.arb(18 * 15)
    det_cl = g_cl_11 * g_cl_22 - g_cl_12 ** 2

    lk_q = n3 * n9 - n2 * n5  # strictly positive for q > 1
    cs_q_29 = pi2 * (n2 ** 2 - 1) * (n9 ** 2 - 1) / (flint.arb(12) * n2 * n9)
    cs_q_35 = pi2 * (n3 ** 2 - 1) * (n5 ** 2 - 1) / (flint.arb(12) * n3 * n5)
    sl_q_29 = (n2 - 1) * (n9 - 1)
    sl_q_35 = (n3 - 1) * (n5 - 1)
    g_q_11 = cs_q_29 + pi2 * (sl_q_29 ** 2) / ((n2 * n9) ** 2)
    g_q_22 = cs_q_35 + pi2 * (sl_q_35 ** 2) / ((n3 * n5) ** 2)
    g_q_12 = pi2 * (lk_q ** 2) / (n2 * n9 * n3 * n5)
    det_q = g_q_11 * g_q_22 - g_q_12 ** 2

    kappa_gram = det_cl / det_q
    return bare * (flint.arb(1) + c1 / (flint.arb(1) - c1 * kappa_gram))


def _mu_pe_arb(q: flint.arb, vol41: flint.arb) -> flint.arb:
    """Exact 120-dps FLINT evaluation of canonical proton-to-electron mass ratio m_p/m_e(q)."""
    one = flint.arb(1)
    qi = one / q
    hbar = one - qi
    h = q - qi
    tr_b = (flint.arb(4) + h ** 2 - flint.arb(3) * (h ** 4) - h ** 6) / (h ** 2 + flint.arb(4))
    q3_fact = (q ** 2 + one + qi ** 2) * (q + qi) / (q ** 3)
    return flint.arb(2) * (vol41 / (hbar ** 2)) * tr_b * q3_fact - flint.arb(12)


def _lam3_over_mp_typeb_arb(q: flint.arb) -> flint.arb:
    q3 = _qint_arb(3, q)
    return (q ** 2 + flint.arb(2)) / (q3 ** 2)


def _mk_over_mpi_arb(q: flint.arb) -> flint.arb:
    one = flint.arb(1)
    hbar = one - one / q
    ainv = _alpha_em_inv_arb(q)
    n3 = _qint_arb(3, q)
    n4 = _qint_arb(4, q)
    ratio_sq = n3 * n4 + (one / (ainv * flint.arb.pi())) * (one + (one + hbar).log())
    return ratio_sq.sqrt()


def _qint_mp(k: int, q: mp.mpf) -> mp.mpf:
    return (q ** k - q ** (-k)) / (q - mp.mpf(1) / q)


def _alpha_em_inv_mp(q: mp.mpf) -> mp.mpf:
    pi2 = mp.pi ** 2
    qi = mp.mpf(1) / q
    n2, n3, n5, n9, n10 = (_qint_mp(k, q) for k in (2, 3, 5, 9, 10))
    bare = q * n9 * n10
    cs_29 = pi2 * mp.mpf(10) / mp.mpf(9)
    cs_35 = pi2 * mp.mpf(16) / mp.mpf(15)
    c1 = (cs_29 + cs_35) * (n2 / mp.mpf(2)) * ((mp.mpf(1) - qi) ** 2) / bare
    sl = mp.mpf(8)
    linking = mp.mpf(17)
    g_cl_11 = cs_29 + pi2 * (sl ** 2) / mp.mpf(324)
    g_cl_22 = cs_35 + pi2 * (sl ** 2) / mp.mpf(225)
    g_cl_12 = pi2 * (linking ** 2) / mp.mpf(270)
    det_cl = g_cl_11 * g_cl_22 - g_cl_12 ** 2
    lk_q = n3 * n9 - n2 * n5
    cs_q_29 = pi2 * (n2 ** 2 - 1) * (n9 ** 2 - 1) / (mp.mpf(12) * n2 * n9)
    cs_q_35 = pi2 * (n3 ** 2 - 1) * (n5 ** 2 - 1) / (mp.mpf(12) * n3 * n5)
    sl_q_29 = (n2 - 1) * (n9 - 1)
    sl_q_35 = (n3 - 1) * (n5 - 1)
    g_q_11 = cs_q_29 + pi2 * (sl_q_29 ** 2) / ((n2 * n9) ** 2)
    g_q_22 = cs_q_35 + pi2 * (sl_q_35 ** 2) / ((n3 * n5) ** 2)
    g_q_12 = pi2 * (lk_q ** 2) / (n2 * n9 * n3 * n5)
    det_q = g_q_11 * g_q_22 - g_q_12 ** 2
    kappa_gram = det_cl / det_q
    return bare * (mp.mpf(1) + c1 / (mp.mpf(1) - c1 * kappa_gram))


def _mu_pe_mp(q: mp.mpf, vol41: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    qi = one / q
    hbar = one - qi
    h = q - qi
    tr_b = (mp.mpf(4) + h ** 2 - mp.mpf(3) * (h ** 4) - h ** 6) / (h ** 2 + mp.mpf(4))
    q3_fact = (q ** 2 + one + qi ** 2) * (q + qi) / (q ** 3)
    return mp.mpf(2) * (vol41 / (hbar ** 2)) * tr_b * q3_fact - mp.mpf(12)


def _mk_over_mpi_mp(q: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    hbar = one - one / q
    ainv = _alpha_em_inv_mp(q)
    n3 = _qint_mp(3, q)
    n4 = _qint_mp(4, q)
    return mp.sqrt(n3 * n4 + (one / (ainv * mp.pi)) * (one + mp.log(one + hbar)))


def _log_deriv_arb(fn, q: flint.arb, eps: flint.arb) -> flint.arb:
    """4th-order Richardson-extrapolated central logarithmic derivative q * d(ln f)/dq."""
    two = flint.arb(2)
    f_p1 = fn(q + eps).log()
    f_m1 = fn(q - eps).log()
    f_p2 = fn(q + two * eps).log()
    f_m2 = fn(q - two * eps).log()
    d1 = (f_p1 - f_m1) / (two * eps)
    d2 = (f_p2 - f_m2) / (flint.arb(4) * eps)
    return q * (flint.arb(4) * d1 - d2) / flint.arb(3)


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS

    # ── 1. Exact SymPy Symbolic Derivatives & Closed-Form Identities ──
    v_sym = sp.Symbol("V", positive=True)
    h_s = q_sym - 1 / q_sym
    hbar_s = 1 - 1 / q_sym
    q3_s = q_sym ** 2 + 1 + q_sym ** (-2)
    q2_s = q_sym + q_sym ** (-1)
    q4_s = q_sym ** 3 + q_sym + q_sym ** (-1) + q_sym ** (-3)
    q9_s = (q_sym ** 9 - q_sym ** (-9)) / h_s
    q10_s = (q_sym ** 10 - q_sym ** (-10)) / h_s

    ainv_smooth_sym = alpha_em_inv_sym_exact().replace(sp.Abs, lambda x: -x)
    dainv_dq_sym = sp.diff(ainv_smooth_sym, q_sym)
    kappa_alpha_full_sym = -q_sym * dainv_dq_sym / ainv_smooth_sym

    bare_ainv_sym = q_sym * q9_s * q10_s
    kappa_alpha_bare_sym = -q_sym * sp.diff(bare_ainv_sym, q_sym) / bare_ainv_sym

    kappa_alpha_q3_sym = sp.simplify(-q_sym * sp.diff(q3_s, q_sym) / q3_s)
    kappa_alpha_q3_closed = -2 * (q_sym ** 2 - q_sym ** (-2)) / q3_s
    sym_def_q3 = int(sp.simplify(kappa_alpha_q3_sym - kappa_alpha_q3_closed) != 0)

    tr_b_sym = (4 + h_s ** 2 - 3 * h_s ** 4 - h_s ** 6) / (h_s ** 2 + 4)
    q3_fact_sym = q3_s * q2_s / (q_sym ** 3)
    mu_pe_sym = 2 * (v_sym / (hbar_s ** 2)) * tr_b_sym * q3_fact_sym - 12
    kappa_mu_full_sym = q_sym * sp.diff(mu_pe_sym, q_sym) / mu_pe_sym

    mu_muon_sym = v_sym / (hbar_s ** 2)
    kappa_muon_sym = sp.simplify(q_sym * sp.diff(mu_muon_sym, q_sym) / mu_muon_sym)
    sym_def_muon = int(sp.simplify(kappa_muon_sym - (-2 / (q_sym - 1))) != 0)

    lam3_ratio_sym = (q_sym ** 2 + 2) / (q3_s ** 2)
    kappa_lam3_over_mp_sym = sp.simplify(q_sym * sp.diff(lam3_ratio_sym, q_sym) / lam3_ratio_sym)
    kappa_lam3_closed = (2 * q_sym ** 2) / (q_sym ** 2 + 2) - 4 * (q_sym ** 2 - q_sym ** (-2)) / q3_s
    sym_def_lam3 = int(sp.simplify(kappa_lam3_over_mp_sym - kappa_lam3_closed) != 0)

    # X_q^TypeB = 3 * m_e / Lambda^(3) = 3 / (mu_pe * (q^2 + 2) / [3]_q^2)
    # => d ln X_q^TypeB / d ln q = -kappa_mu_full - kappa_lam3_over_mp
    xq_typeb_sym = 3 / (mu_pe_sym * lam3_ratio_sym)
    kappa_xq_typeb_sym = q_sym * sp.diff(xq_typeb_sym, q_sym) / xq_typeb_sym
    sym_def_xq = int(sp.simplify(kappa_xq_typeb_sym - (-kappa_mu_full_sym - kappa_lam3_over_mp_sym)) != 0)

    mk_mpi_sq_sym = q3_s * q4_s + (1 / (ainv_smooth_sym * sp.pi)) * (1 + sp.log(1 + hbar_s))
    kappa_mk_mpi_sym = (q_sym * sp.diff(mk_mpi_sq_sym, q_sym)) / (2 * mk_mpi_sq_sym)

    sympy_total_defect = sym_def_q3 + sym_def_muon + sym_def_lam3 + sym_def_xq

    # ── 2. 115-dps mpmath Analytic Symbolic Evaluation ──
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        vol41_mp = mp.mpf(2) * mp.clsin(2, mp.pi / mp.mpf(3))
        q0_sp = sp.Float(mp.nstr(q0_mp, WORK_DPS + 10), WORK_DPS + 10)
        vol41_sp = sp.Float(mp.nstr(vol41_mp, WORK_DPS + 10), WORK_DPS + 10)
        subs_q = {q_sym: q0_sp}
        subs_qv = {q_sym: q0_sp, v_sym: vol41_sp}

        def _eval_sp(expr: sp.Expr, subs_map: dict[Any, Any]) -> mp.mpf:
            return mp.mpf(str(sp.N(expr.subs(subs_map), WORK_DPS + 5)))

        ainv_q0_mp = _alpha_em_inv_mp(q0_mp)
        mu_q0_mp = _mu_pe_mp(q0_mp, vol41_mp)
        mk_mpi_q0_mp = _mk_over_mpi_mp(q0_mp)

        ka_full_mp = _eval_sp(kappa_alpha_full_sym, subs_q)
        ka_bare_mp = _eval_sp(kappa_alpha_bare_sym, subs_q)
        ka_q3_mp = _eval_sp(kappa_alpha_q3_closed, subs_q)
        kmu_full_mp = _eval_sp(kappa_mu_full_sym, subs_qv)
        kmu_lead_mp = -mp.mpf(2) / (q0_mp - mp.mpf(1))
        klam3_mp = _eval_sp(kappa_lam3_closed, subs_q)
        kxq_typeb_mp = -kmu_full_mp - klam3_mp
        kxq_proton_mp = -kmu_full_mp
        kxq_bare_mp = -kmu_full_mp - ka_q3_mp
        kmk_mpi_mp = _eval_sp(kappa_mk_mpi_sym, subs_q)

    # ── 3. Independent 120-dps python-flint Arb 4th-Order Derivative Cross-Check ──
    flint.ctx.dps = FLINT_DPS
    q0_a = flint.arb(mp.nstr(q0_mp, WORK_DPS + 5))
    vol41_a = flint.arb(mp.nstr(vol41_mp, WORK_DPS + 5))
    eps_a = flint.arb("1e-24")

    ainv_q0_a = _alpha_em_inv_arb(q0_a)
    mu_q0_a = _mu_pe_arb(q0_a, vol41_a)
    mk_mpi_q0_a = _mk_over_mpi_arb(q0_a)

    ka_full_a = -_log_deriv_arb(_alpha_em_inv_arb, q0_a, eps_a)
    ka_bare_a = -_log_deriv_arb(lambda qv: qv * _qint_arb(9, qv) * _qint_arb(10, qv), q0_a, eps_a)
    ka_q3_a = -flint.arb(2) * (q0_a ** 2 - q0_a ** (-2)) / _qint_arb(3, q0_a)
    kmu_full_a = _log_deriv_arb(lambda qv: _mu_pe_arb(qv, vol41_a), q0_a, eps_a)
    kmu_lead_a = -flint.arb(2) / (q0_a - flint.arb(1))
    klam3_a = _log_deriv_arb(_lam3_over_mp_typeb_arb, q0_a, eps_a)
    kxq_typeb_a = -kmu_full_a - klam3_a
    kxq_proton_a = -kmu_full_a
    kxq_bare_a = -kmu_full_a - ka_q3_a
    kmk_mpi_a = _log_deriv_arb(_mk_over_mpi_arb, q0_a, eps_a)

    # Cross-engine residuals (120-dps FLINT 4th-order vs 115-dps exact SymPy/mpmath)
    res_ka_full = abs(ka_full_a - flint.arb(mp.nstr(ka_full_mp, WORK_DPS)))
    res_ka_bare = abs(ka_bare_a - flint.arb(mp.nstr(ka_bare_mp, WORK_DPS)))
    res_kmu_full = abs(kmu_full_a - flint.arb(mp.nstr(kmu_full_mp, WORK_DPS)))
    res_klam3 = abs(klam3_a - flint.arb(mp.nstr(klam3_mp, WORK_DPS)))
    res_kxq_typeb = abs(kxq_typeb_a - flint.arb(mp.nstr(kxq_typeb_mp, WORK_DPS)))
    res_kmk_mpi = abs(kmk_mpi_a - flint.arb(mp.nstr(kmk_mpi_mp, WORK_DPS)))
    max_cross_engine_resid = max(
        res_ka_full, res_ka_bare, res_kmu_full, res_klam3, res_kxq_typeb, res_kmk_mpi
    )

    # ── 4. Exact Zero-Fit Coupled Drift Ratios R_{O/alpha} = (dO/O) / (d alpha/alpha) ──
    r_mu_over_alpha = kmu_full_a / ka_full_a
    r_muon_over_alpha = kmu_lead_a / ka_full_a
    r_xq_typeb_over_alpha = kxq_typeb_a / ka_full_a
    r_xq_proton_over_alpha = kxq_proton_a / ka_full_a
    r_xq_bare_over_alpha = kxq_bare_a / ka_full_a
    r_mk_mpi_over_alpha = kmk_mpi_a / ka_full_a
    r_lead_proxy_mu_over_q3 = kmu_lead_a / ka_q3_a

    # ── 5. Coupled 229Th 148.38 nm Optical Nuclear Clock Enhancement Brackets ──
    # Nuclear-structure sensitivity coefficients K_alpha and K_Xq are strictly external
    # nuclear-theory parameters (isolated in comparison_boundary_experimental); we evaluate
    # QOU's locked effective enhancement K_eff^QOU = K_alpha + R_{Xq/alpha}^TypeB * K_Xq
    # and substrate sensitivity S_q^Th = K_alpha * kappa_alpha + K_Xq * kappa_Xq across the
    # published sensitivity grid.
    k_alpha_ref = flint.arb("5900")  # Fadeev et al. PRA 102 (2020) 052833 / Beeks et al. 2024
    th229_grid_specs = [
        ("pure_coulomb_limit_KXq_0", flint.arb("5900"), flint.arb("0")),
        ("balanced_strong_cancellation_KXq_neg5900", flint.arb("5900"), flint.arb("-5900")),
        ("strong_dominated_cancellation_KXq_neg10000", flint.arb("5900"), flint.arb("-10000")),
        ("flambaum_2006_benchmark_1e4_neg1e4", flint.arb("10000"), flint.arb("-10000")),
        ("positive_strong_branch_KXq_pos5900", flint.arb("5900"), flint.arb("5900")),
    ]
    th229_brackets: dict[str, dict[str, str]] = {}
    for label, ka_n, kxq_n in th229_grid_specs:
        k_eff = ka_n + r_xq_typeb_over_alpha * kxq_n
        s_q = ka_n * ka_full_a + kxq_n * kxq_typeb_a
        bound_qdot_1e19 = flint.arb("1e-19") / abs(s_q)
        bound_qdot_1e21 = flint.arb("1e-21") / abs(s_q)
        th229_brackets[label] = {
            "K_alpha_input": _fmt_arb(ka_n, 10),
            "K_Xq_input": _fmt_arb(kxq_n, 10),
            "K_eff_QOU_over_dalpha": _fmt_arb(k_eff, 20),
            "S_q_Th229_over_dq": _fmt_arb(s_q, 20),
            "implied_abs_qdot_over_q_at_1e_19_yr_inv": _fmt_arb(bound_qdot_1e19, 12),
            "implied_abs_qdot_over_q_at_1e_21_yr_inv": _fmt_arb(bound_qdot_1e21, 12),
        }

    # ── 6. Strictly Internal Algebraic, Sign-Lock, and Precision Checks (0 Measurement Gates) ──
    checks: dict[str, bool] = {
        "sympy_exact_symbolic_identities_zero_defect": bool(sympy_total_defect == 0),
        "dual_engine_flint_4th_order_vs_sympy_mpmath_below_1e80": bool(max_cross_engine_resid < flint.arb("1e-80")),
        "sign_locks_kappa_alpha_neg_kappa_mu_neg_kappa_Xq_pos": bool(
            ka_full_a < flint.arb(0)
            and ka_bare_a < flint.arb(0)
            and kmu_full_a < flint.arb(0)
            and kxq_typeb_a > flint.arb(0)
        ),
        "coupled_ratio_sign_locks_R_mu_pos_R_Xq_neg": bool(
            r_mu_over_alpha > flint.arb(3)
            and r_muon_over_alpha > flint.arb(2)
            and r_xq_typeb_over_alpha < flint.arb(-3)
            and r_xq_proton_over_alpha < flint.arb(-3)
            and r_xq_bare_over_alpha < flint.arb(-3)
        ),
        "three_qcd_scale_definitions_tightly_bracket_R_Xq_within_2p5pct": bool(
            abs((r_xq_bare_over_alpha - r_xq_typeb_over_alpha) / r_xq_typeb_over_alpha) < flint.arb("0.025")
        ),
        "constructive_th229_enhancement_for_opposite_sign_Kalpha_KXq": bool(
            flint.arb(th229_brackets["balanced_strong_cancellation_KXq_neg5900"]["K_eff_QOU_over_dalpha"])
            > flint.arb(th229_brackets["pure_coulomb_limit_KXq_0"]["K_eff_QOU_over_dalpha"])
            and abs(flint.arb(th229_brackets["balanced_strong_cancellation_KXq_neg5900"]["S_q_Th229_over_dq"]))
            > flint.arb("1.6e5")
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "th229-optical-clock-coupled-drift",
        engine="python+flint+mpmath+sympy",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit 120/115/85-dps proton-pinned SymPy + FLINT + mpmath certification of exact "
        "coupled fundamental-constant drift ratios R_{mu/alpha} = +3.05992, R_{Xq/alpha}^TypeB = -3.02930, "
        "R_{(m_mu/m_e)/alpha} = +2.65018, and R_{(m_K/m_pi)/alpha} for the 229Th 148.38 nm optical "
        "nuclear clock and atomic clock networks under single-parameter local substrate variation q(x) "
        "(fitted_parameters = 0, selected = 'none'; backs Volume III Predictions & Falsifiers chapter "
        "and QOU.Observations.SubstrateParameterLocality)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__} + sympy {sp.__version__}")
    wb.add_parameter("lean_module", "QOU.Observations.SubstrateParameterLocality")

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0_anchor": "proton",
        },
    )
    wb.add_data(
        "canonical_values_at_q0_85dps",
        {
            "q0": _fmt_arb(q0_a),
            "alpha_em_inv_full": _fmt_arb(ainv_q0_a),
            "mu_mp_over_me": _fmt_arb(mu_q0_a),
            "m_K_over_m_pi": _fmt_arb(mk_mpi_q0_a),
            "max_cross_engine_resid": _fmt_arb(max_cross_engine_resid, 20),
            "sympy_total_defect": sympy_total_defect,
        },
    )
    wb.add_data(
        "logarithmic_sensitivities_dlnO_dlnq_85dps",
        {
            "kappa_alpha_full": _fmt_arb(ka_full_a),
            "kappa_alpha_bare": _fmt_arb(ka_bare_a),
            "kappa_alpha_q3_proxy": _fmt_arb(ka_q3_a),
            "kappa_mu_full": _fmt_arb(kmu_full_a),
            "kappa_muon_leading": _fmt_arb(kmu_lead_a),
            "kappa_Lambda3_over_mp_TypeB": _fmt_arb(klam3_a),
            "kappa_Xq_TypeB": _fmt_arb(kxq_typeb_a),
            "kappa_Xq_proton_denom": _fmt_arb(kxq_proton_a),
            "kappa_Xq_bare_cell": _fmt_arb(kxq_bare_a),
            "kappa_mK_over_mpi": _fmt_arb(kmk_mpi_a),
        },
    )
    wb.add_data(
        "coupled_drift_ratios_over_dalpha_85dps",
        {
            "R_mu_over_alpha": _fmt_arb(r_mu_over_alpha),
            "R_muon_over_alpha": _fmt_arb(r_muon_over_alpha),
            "R_Xq_TypeB_over_alpha": _fmt_arb(r_xq_typeb_over_alpha),
            "R_Xq_proton_over_alpha": _fmt_arb(r_xq_proton_over_alpha),
            "R_Xq_bare_over_alpha": _fmt_arb(r_xq_bare_over_alpha),
            "R_mK_mpi_over_alpha": _fmt_arb(r_mk_mpi_over_alpha),
            "R_lead_proxy_mu_over_q3": _fmt_arb(r_lead_proxy_mu_over_q3),
        },
    )
    wb.add_data("th229_clock_sensitivity_brackets", th229_brackets)
    wb.add_data("verification_checks", checks)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Observations.SubstrateParameterLocality 229Th coupled-drift internal check",
        )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "note": (
                "Published 229Th nuclear-isomer spectroscopy, nuclear-structure sensitivity factors "
                "(K_alpha, K_Xq), and optical atomic-clock drift bounds isolated for experimental "
                "comparison and reach projection only (Owner Ruling #23; zero fitted parameters and "
                "zero measurement-based pass/fail gates)."
            ),
            "authoritative_datasets": [
                "Zhang et al., Nature 633, 63-70 (2024): frequency ratio of 229Th nuclear transition in CaF2 to 87Sr optical lattice clock (2,020,407,384,335(2) kHz, 148.3821828827 nm, 8.355733554021(8) eV)",
                "Tiedau et al., Phys. Rev. Lett. 132, 182501 (2024): laser excitation of the 229Th nuclear isomer in CaF2",
                "Flambaum, Phys. Rev. Lett. 97, 092502 (2006): enhanced effect of temporal variation of the fine-structure constant and strong interaction in 229Th",
                "Fadeev, Berengut & Flambaum, Phys. Rev. A 102, 052833 (2020): sensitivity of 229Th nuclear clock transition to variation of alpha (K_alpha = 5900 +- 2300)",
                "Beeks et al., Nature Communications / Phys. Rev. A (2024): updated 229Th quadrupole-deformation sensitivity analysis",
                "Filzinger et al., Phys. Rev. Lett. 130, 253001 (2023): improved limits on temporal variation of alpha and mu from Yb+ optical clock comparisons",
            ],
            "th229_isomer_transition": {
                "frequency_kHz": "2020407384335",
                "uncertainty_kHz": "2",
                "wavelength_nm": "148.3821828827",
                "energy_eV": "8.355733554021",
                "citation": "Zhang et al., Nature 633, 63 (2024)",
            },
            "nuclear_structure_K_alpha_reference": {
                "value": "5900",
                "uncertainty": "2300",
                "citation": "Fadeev, Berengut & Flambaum, Phys. Rev. A 102, 052833 (2020)",
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(
        f"Wrote {out_path} in {t_ms} ms | kappa_alpha={_fmt_arb(ka_full_a, 10)}, "
        f"kappa_mu={_fmt_arb(kmu_full_a, 10)}, kappa_Xq_TypeB={_fmt_arb(kxq_typeb_a, 10)} | "
        f"R_mu/alpha={_fmt_arb(r_mu_over_alpha, 10)}, R_Xq/alpha={_fmt_arb(r_xq_typeb_over_alpha, 10)}, "
        f"R_mK_mpi/alpha={_fmt_arb(r_mk_mpi_over_alpha, 10)} | "
        f"max_resid={_fmt_arb(max_cross_engine_resid, 10)} | allPassed={all(a.passed for a in wb.assertions)}"
    )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
