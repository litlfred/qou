#!/usr/bin/env python3
# polynomial_q_not_applicable: exact linear-programming helpers, no Jones evaluation.
"""
Exact solutions + verified dual certificates for the small LP forms used by
paper-cited producers (bean qou-ysqm, epic qou-n72n "exact solutions").

No float64 solver. Each LP form below has a closed-form optimum; the helper
returns it together with an explicit dual solution and CHECKS the certificate
(primal feasibility, dual feasibility, complementary slackness, zero duality
gap) in the arithmetic of the inputs: `fractions.Fraction` (exact rational) or
`mpmath.mpf` (high precision; pass `tol`). The returned dict carries the
lp-sdp-duals fields: x_star, y0_star, y_star, active_set, primal_obj,
dual_obj, duality_gap, plus `certificate` with each check.

Forms
-----
1. box_lp_max(c, ub):
       max Σ c_k y_k   s.t. 0 ≤ y_k ≤ ub_k.
   Optimum y_k = ub_k if c_k > 0 else 0. Dual: min Σ ub_k z_k, z_k ≥ c_k,
   z_k ≥ 0; z_k = max(c_k, 0).

2. capacity_box_lp_max(b, cap):
       max Σ b_i x_i   s.t. Σ x_i ≤ cap, 0 ≤ x_i ≤ 1   (cap a nonnegative integer).
   Optimum: x_i = 1 on the `cap` largest positive b_i (a vertex; unique iff the
   cap-th and (cap+1)-th largest differ). Dual: min cap·y0 + Σ z_i,
   y0 + z_i ≥ b_i, y0, z ≥ 0; y0 = max(0, (cap+1)-th largest b),
   z_i = max(0, b_i − y0).

3. l1_single_equality_min(a, T, t):
       min Σ t_λ |Δ_λ|  s.t. Σ a_λ Δ_λ = T    (t_λ > 0).
   Optimum: Δ supported on λ* = argmin t_λ/|a_λ| (a_λ ≠ 0), Δ_λ* = T/a_λ*.
   Dual: max T·y  s.t. |a_λ y| ≤ t_λ; y = sign(T)·t_λ*/|a_λ*|.

4. psd2_pair_coupling_max(V, tol):
       max Σ x_i  s.t. [[V_i, x_i], [x_i, V_{i+1}]] ⪰ 0,
                       0 ≤ x_i ≤ (V_i + V_{i+1})/2       (V_i > 0).
   Separable 2×2 SDP. Optimum x_i = √(V_i V_{i+1}) (det = 0; the box never
   binds strictly, by AM–GM). Dual: min Σ ⟨Z_i, diag(V_i, V_{i+1})⟩ with
   Z_i = [[a_i, −½], [−½, b_i]] ⪰ 0; a_i = ½√(V_{i+1}/V_i),
   b_i = ½√(V_i/V_{i+1}) (det Z_i = 0, ⟨Z_i, M_i(x*)⟩ = 0). mpmath only.

5. simplex_lp(c, A_ub, b_ub, A_eq, b_eq, bounds):
       min c·x  s.t. A_ub x ≤ b_ub, A_eq x = b_eq, l ≤ x ≤ u
   — any small LP. Exact two-phase rational simplex (Bland) over `Fraction`;
   inputs are converted without rounding (a float64 as its shortest
   round-trip decimal repr, an mpf as its binary value), and
   the KKT certificate is re-checked in ℚ in the original variables. Lives in
   `pyhecke.exact_simplex` (shared with `pyhecke.lp_dual_solver`) and is
   re-exported here.
"""
from __future__ import annotations

import os as _os
import sys as _sys
from fractions import Fraction

try:
    from pyhecke.exact_simplex import (  # noqa: F401  (re-export)
        CertificateError, frac_str, simplex_lp, to_fraction)
except ImportError:  # dev checkout without pyhecke on sys.path
    _sys.path.insert(0, _os.path.normpath(_os.path.join(
        _os.path.dirname(_os.path.abspath(__file__)), "..", "tools", "pyhecke", "python")))
    from pyhecke.exact_simplex import (  # noqa: F401  (re-export)
        CertificateError, frac_str, simplex_lp, to_fraction)


def _zero(x):
    return x - x


def _check(name, ok, checks):
    checks[name] = bool(ok)
    return ok


def box_lp_max(c, ub, tol=0):
    n = len(c)
    if any(u < 0 for u in ub):
        raise ValueError("box_lp_max: every upper bound must be >= 0")
    zero = _zero(c[0])
    y = [ub[k] if c[k] > 0 else zero for k in range(n)]
    z = [c[k] if c[k] > 0 else zero for k in range(n)]
    primal = sum((c[k] * y[k] for k in range(n)), zero)
    dual = sum((ub[k] * z[k] for k in range(n)), zero)
    gap = abs(primal - dual)
    checks = {}
    _check("primal_feasible", all(zero <= y[k] <= ub[k] for k in range(n)), checks)
    _check("dual_feasible", all(z[k] >= c[k] and z[k] >= 0 for k in range(n)), checks)
    _check("complementary_slackness",
           all(abs(z[k] * (ub[k] - y[k])) <= tol and abs(y[k] * (z[k] - c[k])) <= tol
               for k in range(n)), checks)
    _check("zero_duality_gap", gap <= tol, checks)
    return {
        "x_star": y, "y0_star": zero, "y_star": z,
        "active_set": [k for k in range(n) if c[k] > 0 and ub[k] > 0],
        "primal_obj": primal, "dual_obj": dual, "duality_gap": gap,
        "certificate": checks, "certified": all(checks.values()),
        "method": "closed form: y_k = ub_k iff c_k > 0; dual z_k = max(c_k, 0)",
    }


def capacity_box_lp_max(b, cap, tol=0):
    n = len(b)
    if cap < 0 or int(cap) != cap:
        raise ValueError("capacity_box_lp_max: cap must be a nonnegative integer")
    cap = int(cap)
    zero = _zero(b[0])
    one = zero + 1
    order = sorted(range(n), key=lambda i: b[i], reverse=True)
    chosen = [i for i in order[:cap] if b[i] > 0]
    x = [one if i in chosen else zero for i in range(n)]
    nxt = b[order[cap]] if cap < n else zero
    y0 = nxt if nxt > 0 else zero
    z = [b[i] - y0 if b[i] > y0 else zero for i in range(n)]
    primal = sum((b[i] * x[i] for i in range(n)), zero)
    dual = cap * y0 + sum(z, zero)
    gap = abs(primal - dual)
    unique = cap >= n or cap == 0 or b[order[cap - 1]] > b[order[cap]] or b[order[cap - 1]] <= 0
    checks = {}
    _check("primal_feasible",
           sum(x, zero) <= cap and all(zero <= xi <= one for xi in x), checks)
    _check("dual_feasible",
           y0 >= 0 and all(z[i] >= 0 and y0 + z[i] >= b[i] for i in range(n)), checks)
    _check("complementary_slackness",
           abs(y0 * (cap - sum(x, zero))) <= tol
           and all(abs(z[i] * (one - x[i])) <= tol for i in range(n))
           and all(abs(x[i] * (y0 + z[i] - b[i])) <= tol for i in range(n)), checks)
    _check("zero_duality_gap", gap <= tol, checks)
    return {
        "x_star": x, "y0_star": y0, "y_star": z,
        "active_set": sorted(chosen),
        "primal_obj": primal, "dual_obj": dual, "duality_gap": gap,
        "unique_vertex": bool(unique),
        "certificate": checks, "certified": all(checks.values()),
        "method": ("closed form: x_i = 1 on the cap largest positive b_i; dual "
                   "y0 = max(0, (cap+1)-th largest b), z_i = max(0, b_i - y0)"),
    }


def l1_single_equality_min(a, T, t, tol=0):
    d = len(a)
    zero = _zero(T)
    if any(ti <= 0 for ti in t):
        raise ValueError("l1_single_equality_min: costs must be > 0")
    cand = [i for i in range(d) if a[i] != 0]
    if not cand:
        raise ValueError("l1_single_equality_min: infeasible (all a = 0)")
    ratios = {i: t[i] / abs(a[i]) for i in cand}
    star = min(cand, key=lambda i: ratios[i])
    r_star = ratios[star]
    ties = [i for i in cand if i != star and abs(ratios[i] - r_star) <= tol]
    delta = [T / a[i] if i == star else zero for i in range(d)]
    y = r_star if T >= 0 else -r_star
    rc_plus = [t[i] - a[i] * y for i in range(d)]
    rc_minus = [t[i] + a[i] * y for i in range(d)]
    y_star = [min(rc_plus[i], rc_minus[i]) for i in range(d)]
    primal = sum((t[i] * abs(delta[i]) for i in range(d)), zero)
    dual = T * y
    gap = abs(primal - dual)
    residual = abs(sum((a[i] * delta[i] for i in range(d)), zero) - T)
    checks = {}
    _check("primal_feasible", residual <= tol, checks)
    _check("dual_feasible", all(rc_plus[i] >= -tol and rc_minus[i] >= -tol for i in range(d)), checks)
    _check("complementary_slackness",
           all(abs(max(delta[i], zero) * rc_plus[i]) <= tol
               and abs(max(-delta[i], zero) * rc_minus[i]) <= tol for i in range(d)), checks)
    _check("zero_duality_gap", gap <= tol, checks)
    return {
        "x_star": delta, "y0_star": y, "y_star": y_star,
        "active_set": [i for i in range(d) if y_star[i] > tol],
        "selected": star, "ties": ties, "unique": not ties,
        "delta_plus": [max(v, zero) for v in delta],
        "delta_minus": [max(-v, zero) for v in delta],
        "primal_obj": primal, "dual_obj": dual, "duality_gap": gap,
        "constraint_residual": residual,
        "certificate": checks, "certified": all(checks.values()),
        "method": ("closed form: support on argmin t/|a|, Delta = T/a; dual "
                   "y = sign(T) min t/|a|; reduced costs t -+ a y"),
    }


def psd2_pair_coupling_max(V, tol=None, dps=70):
    """Closed form 4 above, with its dual certificate checked at `dps` digits.

    `V` entries are converted to mpmath at `dps` (a float64 as its repr
    decimal, like `simplex_lp`; strings at full width). Raises `CertificateError`
    when the certificate fails and `ValueError` when some V_i <= 0 (then the
    SDP is infeasible (V_i < 0) or its dual is not attained (V_i = 0)).
    """
    import mpmath
    with mpmath.workdps(dps):
        Vm = [v if isinstance(v, mpmath.mpf)
              else mpmath.mpf(repr(v)) if isinstance(v, float) else mpmath.mpf(v)
              for v in V]
        Vm = [+v for v in Vm]
        if tol is None:
            tol = mpmath.mpf(10) ** (-(dps - 10))
        if any(v <= 0 for v in Vm):
            raise ValueError("psd2_pair_coupling_max: needs every V_i > 0")
        n = len(Vm) - 1
        x = [mpmath.sqrt(Vm[i] * Vm[i + 1]) for i in range(n)]
        a = [mpmath.sqrt(Vm[i + 1] / Vm[i]) / 2 for i in range(n)]
        b = [mpmath.sqrt(Vm[i] / Vm[i + 1]) / 2 for i in range(n)]
        half = mpmath.mpf(1) / 2
        det = [Vm[i] * Vm[i + 1] - x[i] ** 2 for i in range(n)]
        cs = [a[i] * Vm[i] - 2 * half * x[i] + b[i] * Vm[i + 1] for i in range(n)]
        primal = mpmath.fsum(x)
        dual = mpmath.fsum(a[i] * Vm[i] + b[i] * Vm[i + 1] for i in range(n))
        gap = abs(primal - dual)
        checks = {}
        _check("primal_feasible",
               all(x[i] >= 0 and x[i] <= (Vm[i] + Vm[i + 1]) / 2 + tol and det[i] >= -tol
                   for i in range(n)), checks)
        _check("dual_feasible",
               all(a[i] >= 0 and b[i] >= 0 and a[i] * b[i] - half ** 2 >= -tol
                   for i in range(n)), checks)
        _check("complementary_slackness", all(abs(v) <= tol for v in cs), checks)
        _check("zero_duality_gap", gap <= tol, checks)
        if not all(checks.values()):
            raise CertificateError(f"psd2_pair_coupling_max: certificate failed: {checks}")
        return {
            "x_star": x, "Z_star": [[a[i], -half, b[i]] for i in range(n)],
            "det_at_optimum": det,
            "box_tight": [Vm[i] == Vm[i + 1] for i in range(n)],
            "primal_obj": primal, "dual_obj": dual, "duality_gap": gap,
            "certificate": checks, "certified": True, "tol": tol,
            "method": ("closed form: x_i = sqrt(V_i V_{i+1}); dual "
                       "Z_i = [[sqrt(V_{i+1}/V_i)/2, -1/2], [-1/2, sqrt(V_i/V_{i+1})/2]]"),
        }


def _selftest():
    F = Fraction
    r = capacity_box_lp_max([F(1) - F(i, 10 ** 6) for i in range(4)], 3)
    assert r["certified"] and r["active_set"] == [0, 1, 2] and r["unique_vertex"]
    r = capacity_box_lp_max([F(1) - F(i, 10 ** 6) for i in range(4)], 2)
    assert r["certified"] and r["active_set"] == [0, 1]
    r = box_lp_max([F(1), F(2), F(-3)], [F(1, 2), F(0), F(5)])
    assert r["certified"] and r["primal_obj"] == F(1, 2)
    r = l1_single_equality_min([F(2), F(-3), F(0)], F(-6), [F(1), F(1), F(1)])
    assert r["certified"] and r["selected"] == 1 and r["x_star"][1] == 2 and r["primal_obj"] == 2
    r = simplex_lp([F(-1), F(-1)], A_ub=[[1, 2], [3, 1]], b_ub=[4, 6])
    assert r["certified"] and r["x"] == [F(8, 5), F(6, 5)]
    r = psd2_pair_coupling_max(["1", "4", "9"])
    assert r["certified"] and r["x_star"] == [2, 6]
    return True


if __name__ == "__main__":
    print("exact_lp selftest:", _selftest())
