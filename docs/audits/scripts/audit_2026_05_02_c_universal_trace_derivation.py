#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath + exact SymPy rational audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-c-universal-trace-derivation.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    fmt85,
    init_85dps,
    mp,
)
from murnaghan_nakayama import (  # noqa: E402
    atomic_braid_word,
    cycle_type_of_permutation,
    mn_character,
    permutation_from_braid_word,
)
from schur_weyl_mpmath import schur_weyl_weight_mp  # noqa: E402
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def _eval_sympy_poly_at_mp(poly_expr: sp.Expr, q_sym: sp.Symbol, q_mp: mp.mpf) -> mp.mpf:
    """Evaluate an integer-coefficient polynomial in q_sym at q_mp in pure 95-dps mpmath."""
    poly = sp.Poly(poly_expr, q_sym)
    acc = mp.mpf(0)
    for (deg,), coeff in poly.terms():
        acc += mp.mpf(int(coeff)) * (q_mp ** int(deg))
    return acc


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, _qi0, _zd = init_85dps()

    Z, N = 3, 0
    n_strands = 3 * (Z + N)
    word = atomic_braid_word(Z, N, include_inter=True)
    perm = permutation_from_braid_word(word, n_strands)
    cyc = cycle_type_of_permutation(perm)

    parts = [(9,), (8, 1), (7, 2), (6, 3), (5, 4)]
    total = mp.mpf(0)
    contribs = []
    for lam in parts:
        w = schur_weyl_weight_mp(lam, q0)
        chi = int(mn_character(lam, cyc))
        c_val = w * mp.mpf(chi)
        total += c_val
        contribs.append({
            "partition": list(lam),
            "w_lambda_q0": fmt85(w),
            "chi_MN": chi,
            "contribution": fmt85(c_val) if chi != 0 else "0",
        })

    q_sym = sp.Symbol("q", positive=True)
    qi_sym = 1 / q_sym

    def _hook_q_sym(lam: tuple[int, ...]) -> sp.Expr:
        rows = len(lam)
        hp = sp.Integer(1)
        for i in range(rows):
            for j in range(lam[i]):
                arm = lam[i] - j - 1
                leg = sum(1 for r in range(i + 1, rows) if lam[r] > j)
                h = arm + leg + 1
                hp *= (q_sym ** h - qi_sym ** h) / (q_sym - qi_sym)
        return hp

    def _schur_2var_sym(lam: tuple[int, ...]) -> sp.Expr:
        if len(lam) == 1:
            n = lam[0]
            return sum(q_sym ** (n - 2 * k) for k in range(n + 1))
        a, b = lam
        return (q_sym ** (a + 1) * qi_sym ** b - q_sym ** b * qi_sym ** (a + 1)) / (q_sym - qi_sym)

    sym_total = sp.Integer(0)
    for lam in parts:
        chi = int(mn_character(lam, cyc))
        if chi == 0:
            continue
        w_sym = sp.cancel(_schur_2var_sym(lam) / _hook_q_sym(lam))
        sym_total += w_sym * sp.Integer(chi)

    sym_simplified = sp.cancel(sym_total)
    numer_expr, denom_expr = sp.fraction(sym_simplified)
    eval_q0_mp = _eval_sympy_poly_at_mp(numer_expr, q_sym, q0) / _eval_sympy_poly_at_mp(denom_expr, q_sym, q0)

    out_path = AUDITS_DIR / "2026-05-02-c-universal-trace-derivation.witness.json"
    payload = {
        "computation": "c-universal-trace-derivation",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "cycle_type": list(cyc),
        "partitions": [list(p) for p in parts],
        "per_partition_contributions": contribs,
        "c_numerical": fmt85(total),
        "c_symbolic_at_q0": fmt85(eval_q0_mp),
        "c_symbolic_form": str(sym_simplified),
        "interpretation": (
            "Closed-form Schur-Weyl sum for the universal triple Markov trace c. "
            "Sum is over length-<=2 partitions of 9 (five partitions) with 2-variable "
            "Schur weights and MN characters on the atom-triple braid cycle type. "
            "Result is a rational Laurent expression in q evaluated at q_0 in 85-dps mpmath."
        ),
        "scriptFile": os.path.basename(__file__),
        "durationMs": int((time.perf_counter_ns() - t0_ns) // 1_000_000),
    }
    WitnessBuilder.stamp_staleness_metadata(
        payload, script_path=__file__, engine="mpmath", q0_anchor="proton"
    )
    atomic_write_json(out_path, payload, indent=2)
    print(f"Wrote {out_path}")


if __name__ == "__main__":
    main()
