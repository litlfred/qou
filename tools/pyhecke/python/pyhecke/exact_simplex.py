#!/usr/bin/env python3
# polynomial_q_not_applicable: exact linear programming, no Jones evaluation.
"""
Exact rational simplex with a verified KKT certificate (bean qou-lpdr,
milestone qou-sdx0; replaces float LP solves counted by the `fit` cluster of
`scripts/nonexact-compute-audit.py`).

    min  c . x
    s.t. A_ub x <= b_ub
         A_eq x  = b_eq
         l_j <= x_j <= u_j        (l_j may be None = -inf, u_j None = +inf)

Every input is converted to `fractions.Fraction` with no rounding: a decimal
string is the rational it spells, an mpmath `mpf` its binary
mantissa/exponent, and a float64 its shortest round-trip decimal `repr(x)` --
the same reading the clarabel-MPFR path of `lp_dual_solver` gives a float
(it ships `repr(float(x))` strings), so the two backends solve the same LP.
The solve then answers that LP with no rounding anywhere. Two-phase tableau simplex, Bland's
rule (terminates; no cycling).

The returned solution is CERTIFIED in the original variables, in exact
arithmetic, independently of the tableau that produced it:

  primal_feasible          A_ub x <= b_ub, A_eq x = b_eq, l <= x <= u
  dual_feasible            y_ub <= 0, mu_lower >= 0, mu_upper <= 0 and
                           c = A_eq^T y_eq + A_ub^T y_ub + mu_lower + mu_upper
  complementary_slackness  y_ub_i (b_ub_i - A_ub_i x) = 0,
                           mu_lower_j (x_j - l_j) = 0, mu_upper_j (u_j - x_j) = 0
  zero_duality_gap         b_eq.y_eq + b_ub.y_ub + l.mu_lower + u.mu_upper = c.x

Duals use the scipy/HiGHS marginal convention (d optimum / d rhs):
`eqlin` = y_eq, `ineqlin` = y_ub (<= 0), `lower` = mu_lower (>= 0),
`upper` = mu_upper (<= 0). A failed check raises `CertificateError`; an
infeasible or unbounded LP is reported by `status`, never by a guess.
"""
from __future__ import annotations

from fractions import Fraction

__all__ = ["to_fraction", "frac_str", "simplex_lp", "CertificateError"]


class CertificateError(RuntimeError):
    """The exact KKT certificate of a simplex solution did not verify."""


def to_fraction(v) -> Fraction:
    """Exact rational value of `v` (no rounding)."""
    if isinstance(v, Fraction):
        return v
    if isinstance(v, bool):
        return Fraction(int(v))
    if isinstance(v, int):
        return Fraction(v)
    if isinstance(v, str):
        s = v.strip()
        if "/" in s:
            n, d = s.split("/", 1)
            return Fraction(Fraction(n.strip()), Fraction(d.strip()))
        return Fraction(s)
    mpf_t = getattr(v, "_mpf_", None)  # mpmath.mpf: (sign, man, exp, bc)
    if mpf_t is not None:
        sign, man, exp, bc = mpf_t
        if not man and exp:  # +-inf / nan are encoded with man = 0, exp != 0
            raise ValueError(f"to_fraction: non-finite {v!r}")
        man = -int(man) if sign else int(man)
        exp = int(exp)
        return Fraction(man * 2 ** exp) if exp >= 0 else Fraction(man, 2 ** (-exp))
    p = getattr(v, "p", None)  # sympy Rational / Integer
    q = getattr(v, "q", None)
    if isinstance(p, int) and isinstance(q, int):
        return Fraction(p, q)
    try:
        f = float(v)  # float, numpy scalar
    except (TypeError, ValueError) as e:
        raise TypeError(f"to_fraction: cannot convert {type(v).__name__}") from e
    if f != f or f in (float("inf"), float("-inf")):
        raise ValueError(f"to_fraction: non-finite {v!r}")
    if type(v) is not float and hasattr(v, "dtype") and getattr(v.dtype, "kind", "") not in "fiu":
        raise TypeError(f"to_fraction: unsupported dtype {v.dtype}")
    if hasattr(v, "dtype") and v.dtype.kind in "iu":
        return Fraction(int(v))
    # Shortest round-trip decimal: the value the caller wrote / the
    # clarabel-MPFR path reads, not the binary expansion of the double.
    return Fraction(repr(f))


def frac_str(v, dps: int = 60) -> str:
    """Decimal string of an exact rational, cut at `dps` significant digits
    (the closed-form evaluation step; nothing upstream was rounded)."""
    v = to_fraction(v)
    if v == 0:
        return "0"
    import mpmath
    with mpmath.workdps(dps + 10):
        x = mpmath.mpf(v.numerator) / mpmath.mpf(v.denominator)
        return mpmath.nstr(x, dps, strip_zeros=False)


def _rows(A, n):
    if A is None:
        return []
    out = [[to_fraction(a) for a in row] for row in A]
    for r in out:
        if len(r) != n:
            raise ValueError("simplex_lp: constraint row length != len(c)")
    return out


def _vec(b, m):
    if b is None:
        return []
    out = [to_fraction(v) for v in b]
    if len(out) != m:
        raise ValueError("simplex_lp: rhs length != number of rows")
    return out


def _pivot(T, basis, r, k):
    row = T[r]
    p = row[k]
    if p != 1:
        T[r] = row = [v / p for v in row]
    for i, other in enumerate(T):
        if i != r:
            f = other[k]
            if f:
                T[i] = [a - f * b for a, b in zip(other, row)]
    basis[r] = k


def _run(T, basis, cost, allowed):
    """Bland-rule simplex on tableau T (last column = rhs). Minimises cost.z.

    Returns "optimal" or "unbounded". `allowed[j]` False bars column j from
    entering (artificials in phase II).
    """
    m = len(T)
    ncol = len(cost)
    while True:
        cb = [cost[basis[i]] for i in range(m)]
        enter = None
        for j in range(ncol):
            if not allowed[j]:
                continue
            red = cost[j] - sum((cb[i] * T[i][j] for i in range(m) if T[i][j]), Fraction(0))
            if red < 0:
                enter = j
                break
        if enter is None:
            return "optimal"
        best = None
        for i in range(m):
            a = T[i][enter]
            if a > 0:
                ratio = T[i][-1] / a
                if best is None or ratio < best[0] or (ratio == best[0] and basis[i] < basis[best[1]]):
                    best = (ratio, i)
        if best is None:
            return "unbounded"
        _pivot(T, basis, best[1], enter)


def simplex_lp(c, A_ub=None, b_ub=None, A_eq=None, b_eq=None, bounds=None):
    """Solve the LP exactly; see module docstring. Returns a dict.

    Keys: status ("optimal" | "infeasible" | "unbounded"), success, and on
    success x (list[Fraction]), fun, eqlin, ineqlin, lower, upper (lists of
    Fraction, HiGHS marginal convention), active_ub (indices of tight A_ub
    rows), dual_obj, duality_gap (= 0), certificate (dict of four bools),
    certified (True), method.
    """
    cF = [to_fraction(v) for v in c]
    n = len(cF)
    Aub = _rows(A_ub, n)
    bub = _vec(b_ub, len(Aub))
    Aeq = _rows(A_eq, n)
    beq = _vec(b_eq, len(Aeq))
    if bounds is None:
        bounds = [(0, None)] * n
    elif isinstance(bounds, tuple) and len(bounds) == 2 and not isinstance(bounds[0], (tuple, list)):
        bounds = [bounds] * n
    if len(bounds) != n:
        raise ValueError("simplex_lp: len(bounds) != len(c)")
    lo = [None if b[0] is None else to_fraction(b[0]) for b in bounds]
    hi = [None if b[1] is None else to_fraction(b[1]) for b in bounds]
    for j in range(n):
        if lo[j] is not None and hi[j] is not None and lo[j] > hi[j]:
            return {"status": "infeasible", "success": False,
                    "message": f"empty bound interval on x[{j}]"}

    # Variable substitution x_j = off_j + sum_k S[j][k] z_k, z >= 0.
    zcols = []          # per z column: (j, sign)
    off = [Fraction(0)] * n
    ub_rows_extra = []  # (z column, cap) : z <= cap
    for j in range(n):
        if lo[j] is not None:
            off[j] = lo[j]
            zcols.append((j, 1))
            if hi[j] is not None:
                ub_rows_extra.append((len(zcols) - 1, hi[j] - lo[j]))
        elif hi[j] is not None:
            off[j] = hi[j]
            zcols.append((j, -1))
        else:
            zcols.append((j, 1))
            zcols.append((j, -1))
    nz = len(zcols)

    def z_row(arow):
        return [arow[j] * s for (j, s) in zcols]

    # Rows: original ub rows, bound-cap rows, eq rows. Slack for the first two.
    rows, rhs, kinds = [], [], []
    for i, arow in enumerate(Aub):
        rows.append(z_row(arow))
        rhs.append(bub[i] - sum((arow[j] * off[j] for j in range(n)), Fraction(0)))
        kinds.append("ub")
    for (zc, cap) in ub_rows_extra:
        r = [Fraction(0)] * nz
        r[zc] = Fraction(1)
        rows.append(r)
        rhs.append(cap)
        kinds.append("cap")
    for i, arow in enumerate(Aeq):
        rows.append(z_row(arow))
        rhs.append(beq[i] - sum((arow[j] * off[j] for j in range(n)), Fraction(0)))
        kinds.append("eq")
    m = len(rows)
    n_slack = sum(1 for k in kinds if k != "eq")
    ncol = nz + n_slack + m  # z | slacks | artificials
    T, basis = [], []
    s_idx = 0
    for i in range(m):
        sign = -1 if rhs[i] < 0 else 1
        row = [v * sign for v in rows[i]] + [Fraction(0)] * (n_slack + m) + [rhs[i] * sign]
        if kinds[i] != "eq":
            row[nz + s_idx] = Fraction(sign)
            s_idx += 1
        row[nz + n_slack + i] = Fraction(1)
        T.append(row)
        basis.append(nz + n_slack + i)
    art0 = nz + n_slack

    # Phase I.
    cost1 = [Fraction(0)] * art0 + [Fraction(1)] * m
    _run(T, basis, cost1, [True] * ncol)
    if sum((T[i][-1] for i in range(m) if basis[i] >= art0), Fraction(0)) != 0:
        return {"status": "infeasible", "success": False,
                "message": "phase I optimum > 0: no feasible point"}
    # Drive zero-level artificials out of the basis where possible.
    for i in range(m):
        if basis[i] >= art0:
            for k in range(art0):
                if T[i][k] != 0:
                    _pivot(T, basis, i, k)
                    break
    # Phase II.
    cost2 = [Fraction(0)] * ncol
    for k, (j, s) in enumerate(zcols):
        cost2[k] = cF[j] * s
    allowed = [k < art0 for k in range(ncol)]
    if _run(T, basis, cost2, allowed) == "unbounded":
        return {"status": "unbounded", "success": False,
                "message": "objective unbounded below"}

    z = [Fraction(0)] * ncol
    for i in range(m):
        z[basis[i]] = T[i][-1]
    x = list(off)
    for k, (j, s) in enumerate(zcols):
        x[j] += s * z[k]
    # Row duals pi = c_B B^{-1}, read from the artificial columns (B^{-1}),
    # undone for the row-sign normalisation.
    cb = [cost2[basis[i]] for i in range(m)]
    pi = []
    for r in range(m):
        col = art0 + r
        val = sum((cb[i] * T[i][col] for i in range(m) if T[i][col]), Fraction(0))
        pi.append(val * (-1 if rhs[r] < 0 else 1))
    y_ub = [pi[i] for i in range(m) if kinds[i] == "ub"]
    y_eq = [pi[i] for i in range(m) if kinds[i] == "eq"]

    cert = certify(cF, Aub, bub, Aeq, beq, lo, hi, x, y_ub, y_eq)
    if not cert["certified"]:
        raise CertificateError(f"simplex_lp: certificate failed: {cert['certificate']}")
    return {
        "status": "optimal", "success": True, "x": x,
        "fun": cert["primal_obj"], "dual_obj": cert["dual_obj"],
        "duality_gap": cert["duality_gap"],
        "eqlin": y_eq, "ineqlin": y_ub,
        "lower": cert["mu_lower"], "upper": cert["mu_upper"],
        "active_ub": [i for i in range(len(Aub))
                      if sum((Aub[i][j] * x[j] for j in range(n)), Fraction(0)) == bub[i]],
        "certificate": cert["certificate"], "certified": True,
        "method": "exact rational two-phase simplex (Bland), KKT certificate checked in Q",
    }


def certify(c, Aub, bub, Aeq, beq, lo, hi, x, y_ub, y_eq):
    """Exact KKT check in the original variables. Bound multipliers are the
    residual reduced costs r = c - A_eq^T y_eq - A_ub^T y_ub split by sign."""
    n = len(c)
    Z = Fraction(0)
    checks = {}
    ax_ub = [sum((row[j] * x[j] for j in range(n)), Z) for row in Aub]
    ax_eq = [sum((row[j] * x[j] for j in range(n)), Z) for row in Aeq]
    checks["primal_feasible"] = (
        all(ax_ub[i] <= bub[i] for i in range(len(Aub)))
        and all(ax_eq[i] == beq[i] for i in range(len(Aeq)))
        and all((lo[j] is None or x[j] >= lo[j]) and (hi[j] is None or x[j] <= hi[j])
                for j in range(n)))
    r = list(c)
    for i, row in enumerate(Aub):
        for j in range(n):
            r[j] -= row[j] * y_ub[i]
    for i, row in enumerate(Aeq):
        for j in range(n):
            r[j] -= row[j] * y_eq[i]
    mu_lo = [v if v > 0 else Z for v in r]
    mu_hi = [v if v < 0 else Z for v in r]
    checks["dual_feasible"] = (
        all(v <= 0 for v in y_ub)
        and all(mu_lo[j] == 0 or lo[j] is not None for j in range(n))
        and all(mu_hi[j] == 0 or hi[j] is not None for j in range(n)))
    checks["complementary_slackness"] = (
        all(y_ub[i] * (bub[i] - ax_ub[i]) == 0 for i in range(len(Aub)))
        and all(mu_lo[j] == 0 or x[j] == lo[j] for j in range(n))
        and all(mu_hi[j] == 0 or x[j] == hi[j] for j in range(n)))
    primal = sum((c[j] * x[j] for j in range(n)), Z)
    dual = (sum((beq[i] * y_eq[i] for i in range(len(Aeq))), Z)
            + sum((bub[i] * y_ub[i] for i in range(len(Aub))), Z)
            + sum((lo[j] * mu_lo[j] for j in range(n) if mu_lo[j]), Z)
            + sum((hi[j] * mu_hi[j] for j in range(n) if mu_hi[j]), Z))
    gap = abs(primal - dual)
    checks["zero_duality_gap"] = gap == 0
    return {"certificate": checks, "certified": all(checks.values()),
            "primal_obj": primal, "dual_obj": dual, "duality_gap": gap,
            "mu_lower": mu_lo, "mu_upper": mu_hi}


def _selftest():
    F = Fraction
    # min -x - y  s.t. x + 2y <= 4, 3x + y <= 6, x, y >= 0  -> (8/5, 6/5), -14/5
    r = simplex_lp([-1, -1], A_ub=[[1, 2], [3, 1]], b_ub=[4, 6])
    assert r["certified"] and r["x"] == [F(8, 5), F(6, 5)] and r["fun"] == F(-14, 5)
    assert r["ineqlin"] == [F(-2, 5), F(-1, 5)]
    # equality + free variables + box
    r = simplex_lp([1, 2, 0], A_eq=[[1, 1, 1]], b_eq=[1],
                   bounds=[(-1, 1), (-2, 3), (0, None)])
    assert r["certified"] and r["fun"] == -5 and r["x"] == [-1, -2, 4], r
    r = simplex_lp([2, 1], A_eq=[[1, 1]], b_eq=[1], bounds=[(None, 0), (None, None)])
    assert r["status"] == "unbounded"
    r = simplex_lp([-1, 1], A_eq=[[1, 1]], b_eq=[1], bounds=[(None, 2), (None, None)])
    assert r["certified"] and r["x"] == [2, -1] and r["upper"] == [-2, 0], r
    assert simplex_lp([1], A_eq=[[1]], b_eq=[-1])["status"] == "infeasible"
    assert simplex_lp([-1], bounds=[(0, None)])["status"] == "unbounded"
    import mpmath
    assert to_fraction(mpmath.mpf(-3)) == -3 and to_fraction(mpmath.mpf("-0.375")) == F(-3, 8)
    assert to_fraction(mpmath.mpf(0)) == 0
    # a float input is read as its shortest round-trip decimal
    r = simplex_lp([0.1], A_eq=[[1]], b_eq=[0.1], bounds=[(None, None)])
    assert r["fun"] == F(1, 100)
    # redundant equality rows
    r = simplex_lp([1, 1], A_eq=[[1, 1], [2, 2]], b_eq=[1, 2])
    assert r["certified"] and r["fun"] == 1
    return True


if __name__ == "__main__":
    print("exact_simplex selftest:", _selftest())
