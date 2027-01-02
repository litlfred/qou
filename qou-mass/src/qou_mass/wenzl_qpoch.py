from __future__ import annotations

import hashlib
import json
import os
from pathlib import Path

import mpmath as mp
import sympy as sp

# Exact layer (bean qou-sdx6, milestone qou-sdx0): every quantity here is an element of
# Q(q) (in fact Z[q, q^-1]); it is built exactly and evaluated at the pinned q0 only at
# the end, as one closed-form cut.
Q_SYM = sp.Symbol("q", positive=True)


def q_pochhammer_exact(k: int) -> sp.Expr:
    """(q; q)_k as an exact polynomial in Z[q]."""
    return sp.expand(sp.prod([1 - Q_SYM ** i for i in range(1, k + 1)]))


def q_integer_exact(m: int) -> sp.Expr:
    """Balanced quantum integer [m] = (q^m - q^-m)/(q - q^-1), a Laurent polynomial in Z[q^±1]."""
    return sp.expand(sum(Q_SYM ** (m - 1 - 2 * j) for j in range(m)))


def wenzl_p2_trace_exact(N: int = 2) -> sp.Expr:
    """Markov trace of p_2^{JW} in the N-dimensional rep: the q-dimension of Sym^2,
    [N][N+1]/[2]. Exact element of Z[q^±1] (the division is exact)."""
    num = q_integer_exact(N) * q_integer_exact(N + 1)
    return sp.expand(sp.cancel(num / q_integer_exact(2)))


def _eval_at(expr: sp.Expr, q_mp: mp.mpf) -> mp.mpf:
    """The single closed-form cut: evaluate an exact Laurent polynomial at q."""
    f = sp.lambdify(Q_SYM, expr, modules="mpmath")
    return mp.mpf(f(q_mp))


def _canonical_q0() -> mp.mpf:
    try:
        from ._internal.q_parameter import Q_50_DIGIT_STR  # noqa: PLC0415
    except ImportError:
        import sys  # noqa: PLC0415
        sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
        from qou_mass._internal.q_parameter import Q_50_DIGIT_STR  # noqa: PLC0415
    with mp.workdps(max(80, mp.mp.dps)):
        return mp.mpf(Q_50_DIGIT_STR)


def q_pochhammer(q, k) -> mp.mpf:
    """(q; q)_k at q: the exact polynomial q_pochhammer_exact(k), cut at q."""
    with mp.workdps(max(80, mp.mp.dps)):
        q_mp = q if isinstance(q, mp.mpf) else mp.mpf(str(q))
        return _eval_at(q_pochhammer_exact(k), q_mp)


def wenzl_p2_trace(q, N=2) -> mp.mpf:
    """Markov trace of the Wenzl projector p_2^{JW} at q: wenzl_p2_trace_exact(N), cut at q."""
    with mp.workdps(max(80, mp.mp.dps)):
        q_mp = q if isinstance(q, mp.mpf) else mp.mpf(str(q))
        return _eval_at(wenzl_p2_trace_exact(N), q_mp)


def c2_positive_proof(N: int) -> str:
    """Exact reason c_2 = tr(p_2^{JW}) (q;q)_2 is never -1 for real q > 0, q != 1.

    tr(p_2^{JW}) is a Laurent polynomial with nonnegative integer coefficients, so it is
    positive at q > 0; (q;q)_2 = (1 - q)(1 - q^2) is a product of two factors of the same
    sign for q > 0, q != 1. Hence c_2 > 0 > -1. The coefficient check is exact.
    """
    tr = sp.Poly(sp.expand(wenzl_p2_trace_exact(N) * Q_SYM ** (2 * N)), Q_SYM)
    assert all(c >= 0 for c in tr.all_coeffs()) and any(c > 0 for c in tr.all_coeffs())
    assert sp.factor(q_pochhammer_exact(2)) == sp.factor((1 - Q_SYM) * (1 - Q_SYM ** 2))
    return (f"tr(p_2) = {sp.simplify(wenzl_p2_trace_exact(N))} has nonnegative coefficients; "
            "(q;q)_2 = (1-q)(1-q^2) > 0 for q > 0, q != 1; so c_2 > 0")


if __name__ == "__main__":
    q0 = _canonical_q0()
    print("Testing Composite 4 (Wenzl x q-Pochhammer) at q0 =", mp.nstr(q0, 18))

    results = {}
    with mp.workdps(80):  # the one cut at the pinned q0; everything above it is exact
        for N in [2, 3, 4, 5]:
            tr_p2 = wenzl_p2_trace(q0, N)
            qp_2 = q_pochhammer(q0, 2)
            c2 = tr_p2 * qp_2
            proof = c2_positive_proof(N)
            print(f"  N={N}: tr_M(p_2^{{JW}}) = {mp.nstr(tr_p2, 10)}, (q;q)_2 = {mp.nstr(qp_2, 10)}, c_2 = {mp.nstr(c2, 10)}")
            print(f"        exact: {proof}")
            results[f"N={N}"] = {
                "tr_p2_exact": str(sp.simplify(wenzl_p2_trace_exact(N))),
                "q_poch_2_exact": str(sp.factor(q_pochhammer_exact(2))),
                "c2_never_minus_one": proof,
                "tr_p2": mp.nstr(tr_p2, 50),
                "q_poch_2": mp.nstr(qp_2, 50),
                "c2": mp.nstr(c2, 50),
            }

    witness_path = os.path.join(os.path.dirname(__file__), "..", "..", "..", "computations", "qbeta", "qbeta-chain4-wenzl-qpoch.witness.json")
    with open(__file__, "rb") as f:
        script_hash = hashlib.sha256(f.read()).hexdigest()[:12]

    witness_data = {
        "scriptFile": "qou-mass/src/qou_mass/wenzl_qpoch.py",
        "script_hash": script_hash,
        "q0": mp.nstr(q0, 50),
        "results": results,
        "conclusion": "NEGATIVE, exact: c_2 > 0 for every real q > 0, q != 1, so it is never -1 (N = 2..5)",
    }
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    WitnessBuilder.stamp_staleness_metadata(
        witness_data, script_path=__file__, engine="python+mpmath", q0_anchor=None
    )

    with open(witness_path, "w") as f:
        json.dump(witness_data, f, indent=2)
    print(f"Witness saved to {witness_path}")
