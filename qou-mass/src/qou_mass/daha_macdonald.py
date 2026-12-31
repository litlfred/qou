from __future__ import annotations

import hashlib
import json
import os
from pathlib import Path

import mpmath as mp
import sympy as sp

# Exact layer (bean qou-sdx6, milestone qou-sdx0): the principal evaluation is a
# rational function in Q(q, t), built exactly; the pinned q0 enters only at the end.
Q_SYM, T_SYM = sp.symbols("q t")


def _canonical_q0() -> mp.mpf:
    try:
        from ._internal.q_parameter import Q_50_DIGIT_STR  # noqa: PLC0415
    except ImportError:
        import sys  # noqa: PLC0415
        sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
        from qou_mass._internal.q_parameter import Q_50_DIGIT_STR  # noqa: PLC0415
    with mp.workdps(max(80, mp.mp.dps)):
        return mp.mpf(Q_50_DIGIT_STR)


def arm_length(partition, i, j):
    """i, j are 0-indexed row and column"""
    return partition[i] - 1 - j


def leg_length(partition, i, j):
    """i, j are 0-indexed row and column"""
    count = 0
    for r in range(i + 1, len(partition)):
        if partition[r] > j:
            count += 1
        else:
            break
    return count


def macdonald_principal_eval_exact(partition) -> sp.Expr:
    """P_lambda(1, t, t^2, ...; q, t) by the hook-length product, exactly in Q(q, t)."""
    n_lambda = sum(i * partition[i] for i in range(len(partition)))
    res = T_SYM ** n_lambda
    for i, row in enumerate(partition):
        for j in range(row):
            a = arm_length(partition, i, j)
            l = leg_length(partition, i, j)
            res *= (1 - Q_SYM ** a * T_SYM ** (l + 1)) / (1 - Q_SYM ** (a + 1) * T_SYM ** l)
    return sp.factor(sp.cancel(res))


def equals_minus_one_roots(expr_q: sp.Expr) -> list:
    """Exact real roots q > 0, q != 1 of expr_q(q) = -1: algebraic numbers (CRootOf of an
    explicit Z-polynomial), never iterates."""
    num, _den = sp.fraction(sp.cancel(sp.together(expr_q + 1)))
    poly = sp.Poly(num, Q_SYM)
    return [r for r in sp.real_roots(poly) if r > 0 and r != 1]


def macdonald_principal_eval(partition, q, t) -> mp.mpf:
    """Evaluates P_lambda(1, t, t^2, ...) at (q, t): the exact form, cut at the end."""
    with mp.workdps(max(80, mp.mp.dps)):
        q_mp = q if isinstance(q, mp.mpf) else mp.mpf(str(q))
        t_mp = t if isinstance(t, mp.mpf) else mp.mpf(str(t))
        f = sp.lambdify((Q_SYM, T_SYM), macdonald_principal_eval_exact(partition), modules="mpmath")
        return mp.mpf(f(q_mp, t_mp))


if __name__ == "__main__":
    q0 = _canonical_q0()

    # t as an exact monomial in q: each specialisation is a rational function of q alone.
    t_choices = {
        "t = q": Q_SYM,
        "t = q^2": Q_SYM ** 2,
        "t = 1/q": 1 / Q_SYM,
        "t = -q": -Q_SYM,
        "t = -1/q": -1 / Q_SYM,
    }

    results = {}
    print("Testing DAHA/Macdonald principal evaluations for c_2 (partition [2])")

    partition = [2]
    P_exact = macdonald_principal_eval_exact(partition)
    print(f"P_[2](t^rho; q, t) = {P_exact}")
    for label, t_expr in t_choices.items():
        y_exact = sp.factor(sp.cancel(P_exact.subs(T_SYM, t_expr)))
        roots = equals_minus_one_roots(y_exact)
        with mp.workdps(80):  # the one cut at the pinned q0
            y_2 = mp.mpf(sp.lambdify(Q_SYM, y_exact, modules="mpmath")(q0))
            hits_q0 = [str(r) for r in roots if abs(mp.mpf(sp.N(r, 80)) - q0) < mp.mpf("1e-40")]
        print(f"{label}: P_[2] = {y_exact} = {mp.nstr(y_2, 12)} at q0; "
              f"roots q > 0 of P = -1: {[str(r) for r in roots]}; at q0: {hits_q0 or 'none'}")
        results[label] = {
            "exact": str(y_exact),
            "minus_one_roots_q_pos": [str(r) for r in roots],
            "q0_is_root": bool(hits_q0),
            "value_at_q0": mp.nstr(y_2, 50),
        }

    witness_path = os.path.join(os.path.dirname(__file__), "..", "..", "..", "computations", "qbeta", "qbeta-daha-macdonald.witness.json")
    with open(__file__, "rb") as f:
        script_hash = hashlib.sha256(f.read()).hexdigest()[:12]

    witness_data = {
        "scriptFile": "qou-mass/src/qou_mass/daha_macdonald.py",
        "script_hash": script_hash,
        "q0": mp.nstr(q0, 50),
        "results": results,
        "conclusion": "Exact: for each t = ±q^{±1}, q^2, the real roots q > 0 of P_[2] = -1 are listed as algebraic numbers; q0 is compared to them only at the end",
    }
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    WitnessBuilder.stamp_staleness_metadata(
        witness_data, script_path=__file__, engine="python+mpmath", q0_anchor=None
    )

    with open(witness_path, "w") as f:
        json.dump(witness_data, f, indent=2)
    print(f"Witness saved to {witness_path}")
