#!/usr/bin/env python3
"""Closed-form LP solves with an exact dual certificate (bean qou-ysqm).

Three paper-cited producers solved small LPs with float64
``scipy.optimize.linprog`` (HiGHS) and read the duals back from the solver:
``benzene_assembly_spine.py``, ``co_bond_order_active_set.py`` and
``rho_k_h3a_lp_dual.py``. Each LP has one of three shapes whose optimum is
known in closed form, so no iterative solve is needed. This module writes
each optimum down, builds the dual solution explicitly, and checks the KKT
conditions (primal feasibility, dual feasibility, complementary slackness and
equal objectives) in the arithmetic of the input:

* ``fractions.Fraction`` or ``int`` input: every check is exact, in Q.
* ``mpmath.mpf`` input: the data are themselves values at the working
  precision, so the checks hold to a tolerance of a few units in the last
  place at ``mp.dps``; the certificate records that tolerance.

No float64 enters any value path. The three shapes:

1. ``unit_knapsack_lp(w, cap)``:  max Σ wᵢxᵢ  s.t. Σ xᵢ ≤ cap, 0 ≤ xᵢ ≤ 1.
   Optimum: xᵢ = 1 on the ``cap`` largest positive weights. Dual:
   min cap·y₀ + Σ uᵢ  s.t. y₀ + uᵢ ≥ wᵢ, y₀, uᵢ ≥ 0, solved by
   y₀ = max(w₍cap+1₎, 0) (the (cap+1)-th largest weight) and
   uᵢ = max(wᵢ − y₀, 0). The optimum is a unique vertex exactly when the
   cap-th and (cap+1)-th largest positive weights differ.

2. ``box_lp(c, u)``:  max Σ cᵢyᵢ  s.t. 0 ≤ yᵢ ≤ uᵢ.
   Optimum: yᵢ = uᵢ where cᵢ > 0, else 0. Dual: upper-bound prices
   max(cᵢ, 0), lower-bound prices max(−cᵢ, 0).

3. ``weighted_l1_single_equality(a, t, b)``:  min Σ tᵢ|xᵢ|  s.t. Σ aᵢxᵢ = b,
   tᵢ > 0 (the split form Δ = Δ⁺ − Δ⁻ used by basis pursuit). Optimum:
   pick i* minimising rᵢ = tᵢ/|aᵢ| over aᵢ ≠ 0, set x_{i*} = b/a_{i*}.
   Dual: max b·y₀ s.t. |aᵢ y₀| ≤ tᵢ, solved by y₀ = sign(b)·r_{i*}.
   Reduced costs tᵢ ∓ aᵢy₀ ≥ 0. The vertex is unique exactly when the
   minimum ratio is attained once.

Field names follow the qou LP-dual witness schema (``y0_star``, ``y_star``,
``active_set``, ``primal_obj``, ``dual_obj``, ``duality_gap``; skill
``qou-qa-gates`` § LP / SDP duals).
"""
from __future__ import annotations

from fractions import Fraction
from numbers import Rational

try:  # mpmath is a declared substrate dependency; only mpf input needs it.
    import mpmath as _mp
except ImportError:  # pragma: no cover
    _mp = None


def _is_exact(values) -> bool:
    return all(isinstance(v, (int, Fraction, Rational)) and not isinstance(v, bool)
               for v in values)


def _tolerance(values):
    """Zero for rational data; else a few ulps at the working mp precision,
    scaled by the largest input magnitude."""
    if _is_exact(values):
        return 0
    if _mp is None:  # pragma: no cover
        raise RuntimeError("mpf input needs mpmath")
    scale = max([_mp.mpf(1)] + [abs(_mp.mpf(v)) for v in values])
    return scale * _mp.mpf(10) ** (-(_mp.mp.dps - 5))


def _le(x, y, tol) -> bool:
    return x <= y + tol


def _eq(x, y, tol) -> bool:
    return abs(x - y) <= tol


def _certificate(checks: dict, tol) -> dict:
    exact = (tol == 0)
    return {
        "arithmetic": "exact rational (Q)" if exact else
                      f"mpmath at {_mp.mp.dps} dps, tolerance {_mp.nstr(tol, 3)}",
        "checks": checks,
        "verified": all(checks.values()),
    }


def _require(cert: dict, what: str) -> None:
    if not cert["verified"]:
        failed = [k for k, ok in cert["checks"].items() if not ok]
        raise ArithmeticError(f"{what}: KKT certificate failed: {failed}")


# ── 1. unit-capacity knapsack ────────────────────────────────────────

def unit_knapsack_lp(w, cap: int) -> dict:
    """max Σ wᵢxᵢ s.t. Σ xᵢ ≤ cap, 0 ≤ xᵢ ≤ 1, solved in closed form."""
    n = len(w)
    if cap < 0:
        raise ValueError("cap must be ≥ 0")
    zero = w[0] * 0 if n else 0
    order = sorted(range(n), key=lambda i: (-w[i], i))
    chosen = [i for i in order[:cap] if w[i] > 0]
    x = [zero + (1 if i in chosen else 0) for i in range(n)]
    # (cap+1)-th largest weight, clipped at 0: the price of one more unit of
    # capacity. If cap ≥ n every weight is taken and the price is 0.
    y0 = max(w[order[cap]], zero) if cap < n else zero
    u = [max(wi - y0, zero) for wi in w]
    primal = sum((w[i] * x[i] for i in range(n)), zero)
    dual = cap * y0 + sum(u, zero)
    tol = _tolerance(list(w))
    positive = sorted((wi for wi in w if wi > 0), reverse=True)
    # Unique iff the cap-th largest positive weight beats the next one
    # (or capacity is never binding on the positive weights).
    unique_vertex = (cap == 0 or len(positive) <= cap
                     or positive[cap - 1] > positive[cap] + tol)
    checks = {
        "primal_feasible": (_le(sum(x, zero), cap, tol)
                            and all(0 <= xi <= 1 for xi in x)),
        "dual_feasible": (y0 >= 0 and all(ui >= 0 for ui in u)
                          and all(_le(w[i], y0 + u[i], tol) for i in range(n))),
        # x_i > 0 ⇒ y0 + u_i = w_i ; x_i < 1 ⇒ u_i = 0 ; Σx < cap ⇒ y0 = 0
        "complementary_slackness": (
            all(_eq(y0 + u[i], w[i], tol) for i in range(n) if x[i] > 0)
            and all(_eq(u[i], zero, tol) for i in range(n) if x[i] < 1)
            and (_eq(y0, zero, tol) or _eq(sum(x, zero), cap, tol))),
        "strong_duality": _eq(primal, dual, tol),
    }
    cert = _certificate(checks, tol)
    _require(cert, "unit_knapsack_lp")
    return {
        "x_star": x,
        "active_set": sorted(chosen),
        "unique_vertex": bool(unique_vertex),
        "y0_star": y0,
        "y_star": u,
        "primal_obj": primal,
        "dual_obj": dual,
        "duality_gap": abs(primal - dual),
        "certificate": cert,
    }


# ── 2. box LP ────────────────────────────────────────────────────────

def box_lp(c, u) -> dict:
    """max Σ cᵢyᵢ s.t. 0 ≤ yᵢ ≤ uᵢ (uᵢ ≥ 0), solved in closed form."""
    n = len(c)
    if len(u) != n or any(ui < 0 for ui in u):
        raise ValueError("need len(u) == len(c) and every uᵢ ≥ 0")
    zero = (c[0] * 0 + u[0] * 0) if n else 0
    y = [u[i] if c[i] > 0 else zero for i in range(n)]
    upper_price = [max(ci, zero) for ci in c]    # multiplier of yᵢ ≤ uᵢ
    lower_price = [max(-ci, zero) for ci in c]   # multiplier of yᵢ ≥ 0
    primal = sum((c[i] * y[i] for i in range(n)), zero)
    dual = sum((upper_price[i] * u[i] for i in range(n)), zero)
    tol = _tolerance(list(c) + list(u))
    checks = {
        "primal_feasible": all(zero <= y[i] <= u[i] for i in range(n)),
        "dual_feasible": all(p >= 0 for p in upper_price + lower_price)
                         and all(_eq(upper_price[i] - lower_price[i], c[i], tol)
                                 for i in range(n)),
        "complementary_slackness": all(
            _eq(upper_price[i] * (u[i] - y[i]), zero, tol)
            and _eq(lower_price[i] * y[i], zero, tol) for i in range(n)),
        "strong_duality": _eq(primal, dual, tol),
    }
    cert = _certificate(checks, tol)
    _require(cert, "box_lp")
    return {
        "y_star": y,
        "upper_bound_prices": upper_price,
        "lower_bound_prices": lower_price,
        "primal_obj": primal,
        "dual_obj": dual,
        "duality_gap": abs(primal - dual),
        "certificate": cert,
    }


# ── 3. weighted ℓ¹ on one equality ───────────────────────────────────

def weighted_l1_single_equality(a, t, b) -> dict:
    """min Σ tᵢ|xᵢ| s.t. Σ aᵢxᵢ = b, every tᵢ > 0, solved in closed form.

    Returns the primal x, the split parts x⁺/x⁻, the equality price y₀, the
    reduced costs rc⁺ᵢ = tᵢ − aᵢy₀ and rc⁻ᵢ = tᵢ + aᵢy₀ of x⁺ᵢ, x⁻ᵢ ≥ 0,
    ``y_star[i] = min(rc⁺ᵢ, rc⁻ᵢ) = tᵢ − |aᵢy₀|``, and the margin between the
    smallest and second-smallest ratio tᵢ/|aᵢ| (positive ⇔ unique vertex).
    """
    n = len(a)
    if len(t) != n or n == 0:
        raise ValueError("need len(t) == len(a) > 0")
    if any(ti <= 0 for ti in t):
        raise ValueError("every cost tᵢ must be > 0 (else the LP is unbounded)")
    zero = a[0] * 0 + t[0] * 0 + b * 0
    support = [i for i in range(n) if a[i] != 0]
    if not support:
        if b != 0:
            raise ValueError("infeasible: every aᵢ = 0 but b ≠ 0")
        support = []
    ratios = {i: t[i] / abs(a[i]) for i in support}
    ranked = sorted(support, key=lambda i: (ratios[i], i))
    x = [zero] * n
    if b != 0:
        i_star = ranked[0]
        x[i_star] = b / a[i_star]
        y0 = ratios[i_star] if b > 0 else -ratios[i_star]
    else:
        i_star = None
        y0 = zero
    margin = (ratios[ranked[1]] - ratios[ranked[0]]) if len(ranked) > 1 else None
    x_plus = [max(xi, zero) for xi in x]
    x_minus = [max(-xi, zero) for xi in x]
    rc_plus = [t[i] - a[i] * y0 for i in range(n)]
    rc_minus = [t[i] + a[i] * y0 for i in range(n)]
    y_star = [min(rc_plus[i], rc_minus[i]) for i in range(n)]
    primal = sum((t[i] * (x_plus[i] + x_minus[i]) for i in range(n)), zero)
    dual = b * y0
    tol = _tolerance(list(a) + list(t) + [b])
    checks = {
        "primal_feasible": _eq(sum((a[i] * x[i] for i in range(n)), zero), b, tol),
        "dual_feasible": all(_le(zero, rc_plus[i], tol) and _le(zero, rc_minus[i], tol)
                             for i in range(n)),
        "complementary_slackness": all(
            _eq(rc_plus[i] * x_plus[i], zero, tol)
            and _eq(rc_minus[i] * x_minus[i], zero, tol) for i in range(n)),
        "strong_duality": _eq(primal, dual, tol),
    }
    cert = _certificate(checks, tol)
    _require(cert, "weighted_l1_single_equality")
    tol_m = tol if tol else 0
    return {
        "x_star": x,
        "x_plus": x_plus,
        "x_minus": x_minus,
        "i_star": i_star,
        "y0_star": y0,
        "rc_plus": rc_plus,
        "rc_minus": rc_minus,
        "y_star": y_star,
        "ratio_margin": margin,
        "unique_vertex": margin is None or margin > tol_m,
        "primal_obj": primal,
        "dual_obj": dual,
        "duality_gap": abs(primal - dual),
        "certificate": cert,
    }


def _selftest() -> None:
    F = Fraction
    # knapsack: weights 10^6 − i (exact rescaling of 1 − 10⁻⁶·i), cap 3 of 4
    r = unit_knapsack_lp([F(10**6 - i) for i in range(4)], 3)
    assert r["x_star"] == [1, 1, 1, 0] and r["unique_vertex"]
    assert r["y0_star"] == 10**6 - 3 and r["duality_gap"] == 0
    r = unit_knapsack_lp([F(10**6 - i) for i in range(4)], 1)
    assert r["active_set"] == [0] and r["primal_obj"] == 10**6
    # tie at the cap boundary is reported, not hidden
    assert not unit_knapsack_lp([F(1), F(1)], 1)["unique_vertex"]
    # box LP
    r = box_lp([1, 2, 3, -1], [F(1, 2), F(0), F(7, 3), F(5)])
    assert r["y_star"] == [F(1, 2), 0, F(7, 3), 0] and r["duality_gap"] == 0
    assert r["primal_obj"] == F(1, 2) + 7
    # weighted l1: ratios 2/1, 1/4, 3/3 → i* = 1
    r = weighted_l1_single_equality([F(1), F(-4), F(3)], [F(2), F(1), F(3)], F(-2))
    assert r["i_star"] == 1 and r["x_star"] == [0, F(1, 2), 0]
    assert r["y0_star"] == F(-1, 4) and r["primal_obj"] == F(1, 2) == r["dual_obj"]
    assert r["y_star"] == [F(7, 4), 0, F(9, 4)] and r["ratio_margin"] == F(3, 4)
    # agreement with a brute-force vertex enumeration on random rational data
    import random
    rng = random.Random(20261211)
    for _ in range(200):
        n = rng.randint(1, 6)
        a = [F(rng.randint(-9, 9), rng.randint(1, 5)) for _ in range(n)]
        if all(v == 0 for v in a):
            a[0] = F(1)
        t = [F(rng.randint(1, 9), rng.randint(1, 5)) for _ in range(n)]
        b = F(rng.randint(-9, 9), rng.randint(1, 5))
        r = weighted_l1_single_equality(a, t, b)
        best = min((t[i] * abs(b / a[i]) for i in range(n) if a[i] != 0))
        assert r["primal_obj"] == best, (a, t, b)
    if _mp is not None:
        with _mp.workdps(50):
            a = [_mp.mpf(1) / 3, -_mp.sqrt(2)]
            t = [_mp.mpf(1), _mp.mpf(1)]
            r = weighted_l1_single_equality(a, t, _mp.pi)
            assert r["i_star"] == 1 and r["certificate"]["verified"]
            assert r["duality_gap"] < _mp.mpf(10) ** -45
    print("lp_closed_form selftest: OK")


if __name__ == "__main__":
    _selftest()
