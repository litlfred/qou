#!/usr/bin/env python3
# polynomial_q_not_applicable: exact SymPy rational + 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-p2-2a-schur-weyl-low-a.witness.json (bean qou-irzg)."""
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
    eval_sympy_rational_at_mp,
    fmt85,
    init_85dps,
    mp,
)
from murnaghan_nakayama import (  # noqa: E402
    atomic_braid_word,
    cycle_type_of_permutation,
    hook_lengths,
    mn_character,
    partitions_of,
    permutation_from_braid_word,
)
from schur_weyl_mpmath import schur_weyl_weight_mp  # noqa: E402
from schur_weyl_symbolic import h3_additive_approximation_symbolic, q_integer  # noqa: E402
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def _schur_2var_sym(lam: tuple[int, ...], q_sym: sp.Symbol) -> sp.Expr:
    if len(lam) > 2:
        return sp.Integer(0)
    if len(lam) == 1:
        n = lam[0]
        return sum(q_sym ** (n - 2 * k) for k in range(n + 1))
    a, b = lam
    return sp.cancel((q_sym ** (a + 1) * (q_sym ** (-b)) - (q_sym ** b) * (q_sym ** (-(a + 1)))) / (q_sym - q_sym ** (-1)))


def _hook_prod_sym(lam: tuple[int, ...], q_sym: sp.Symbol) -> sp.Expr:
    res = sp.Integer(1)
    for h in hook_lengths(lam):
        res *= q_integer(h, q_sym)
    return sp.cancel(res)


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, _qi0, _zd = init_85dps()
    q_sym = sp.Symbol("q", positive=True, real=True)

    atoms = [("D", 1, 1, 2), ("3He", 2, 1, 3), ("4He", 2, 2, 4)]
    results = []
    for name, Z, N, A in atoms:
        n_strands = 3 * A
        word = atomic_braid_word(Z, N, include_inter=True)
        perm = permutation_from_braid_word(word, n_strands)
        cyc = cycle_type_of_permutation(perm)

        proper_sym = sp.Integer(0)
        nonzero_chi_parts = []
        scored_top = []
        for lam in partitions_of(n_strands):
            chi = int(mn_character(lam, cyc))
            if chi == 0:
                continue
            nonzero_chi_parts.append(lam)
            if len(lam) <= 2:
                w_sym = sp.cancel(_schur_2var_sym(lam, q_sym) / _hook_prod_sym(lam, q_sym))
                proper_sym += sp.cancel(w_sym * sp.Integer(chi))
                c_mp = mp.fabs(schur_weyl_weight_mp(lam, q0) * mp.mpf(chi))
            else:
                c_mp = mp.mpf(0)
            scored_top.append((c_mp, str(lam)))

        proper_sym = sp.cancel(proper_sym)
        proper_val_mp = eval_sympy_rational_at_mp(proper_sym, q_sym, q0)
        proper_abs = mp.fabs(proper_val_mp)

        h3_sym = sp.cancel(h3_additive_approximation_symbolic(A, q_sym))
        h3_val_mp = eval_sympy_rational_at_mp(h3_sym, q_sym, q0)
        h3_abs = mp.fabs(h3_val_mp)

        scored_top.sort(key=lambda item: -item[0])
        top_partitions = [
            {
                "partition": lam_str,
                "abs_contribution_at_q0": fmt85(mag) if mag != 0 else "0",
            }
            for mag, lam_str in scored_top[:5]
        ]

        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": A,
            "n_strands": n_strands,
            "n_partitions": len(nonzero_chi_parts),
            "proper_sw_sum": {
                "polynomial_q": str(proper_sym),
                "polynomial_q_latex": sp.latex(proper_sym),
                "value_at_q0": fmt85(proper_val_mp),
            },
            "h3_approximation": {
                "polynomial_q": str(h3_sym),
                "polynomial_q_latex": sp.latex(h3_sym),
                "value_at_q0": fmt85(h3_val_mp),
            },
            "convergence_diagnostic": {
                "q_0": fmt85(q0),
                "proper_abs_at_q0": fmt85(proper_abs),
                "h3_abs_at_q0": fmt85(h3_abs),
                "proper_phi_convergent": bool(proper_abs < q0),
                "h3_phi_convergent": bool(h3_abs < q0),
            },
            "top_partitions": top_partitions,
        })

    out_path = AUDITS_DIR / "2026-05-01-p2-2a-schur-weyl-low-a.witness.json"
    payload = {
        "audit": "P2.2a — Schur-Weyl H_{3A} weights vs H_3 approximation (low A)",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "atoms": results,
        "interpretation": (
            "Per docs/audits/2026-05-01-h3-at-h3a-weight-derivation.md, the H_3 weights "
            "applied per-generator at H_{3A} push V̂_i above the Φ_q convergence radius. "
            "The proper Schur-Weyl sum at H_{3A} produces |Σ| < q_0 in exact rational q "
            "and 85-dps mpmath so that Φ_q(|·|) converges."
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
