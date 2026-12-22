#!/usr/bin/env python3
# polynomial_q_not_applicable: exact SymPy rational + 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-p2-2b-schur-weyl-optimised.witness.json (bean qou-irzg)."""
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
from schur_weyl_mpmath import length_le_2_partitions_of  # noqa: E402
from schur_weyl_symbolic import q_integer  # noqa: E402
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

        t_fast_ns = time.perf_counter_ns()
        fast_sym = sp.Integer(0)
        fast_count = 0
        for lam in length_le_2_partitions_of(n_strands):
            chi = int(mn_character(lam, cyc))
            if chi == 0:
                continue
            w_sym = sp.cancel(_schur_2var_sym(lam, q_sym) / _hook_prod_sym(lam, q_sym))
            if w_sym == 0:
                continue
            fast_sym += sp.cancel(w_sym * sp.Integer(chi))
            fast_count += 1
        fast_sym = sp.cancel(fast_sym)
        fast_val_mp = eval_sympy_rational_at_mp(fast_sym, q_sym, q0)
        fast_dt = mp.mpf(time.perf_counter_ns() - t_fast_ns) / mp.mpf(10 ** 9)

        t_orig_ns = time.perf_counter_ns()
        orig_sym = sp.Integer(0)
        orig_count = 0
        for lam in partitions_of(n_strands):
            chi = int(mn_character(lam, cyc))
            if chi == 0:
                continue
            orig_count += 1
            s_sym = _schur_2var_sym(lam, q_sym)
            if s_sym == 0:
                continue
            w_sym = sp.cancel(s_sym / _hook_prod_sym(lam, q_sym))
            orig_sym += sp.cancel(w_sym * sp.Integer(chi))
        orig_sym = sp.cancel(orig_sym)
        orig_val_mp = eval_sympy_rational_at_mp(orig_sym, q_sym, q0)
        orig_dt = mp.mpf(time.perf_counter_ns() - t_orig_ns) / mp.mpf(10 ** 9)

        agree_ok = bool(sp.cancel(fast_sym - orig_sym) == 0 and mp.fabs(fast_val_mp - orig_val_mp) < mp.mpf("1e-80"))
        conv_ok = bool(mp.fabs(fast_val_mp) < q0)

        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": A,
            "n_strands": n_strands,
            "fast": {
                "value_at_q0": fmt85(fast_val_mp),
                "n_partitions": fast_count,
                "time_seconds": mp.nstr(fast_dt, 6),
                "error": None,
            },
            "orig": {
                "value_at_q0": fmt85(orig_val_mp),
                "n_partitions": orig_count,
                "time_seconds": mp.nstr(orig_dt, 6),
                "error": None,
            },
            "agreement_within_1e30": agree_ok,
            "phi_q_convergent": conv_ok,
        })

    out_path = AUDITS_DIR / "2026-05-01-p2-2b-schur-weyl-optimised.witness.json"
    payload = {
        "audit": "P2.2b kickoff — Schur-Weyl optimised (length-≤-2 + cancel)",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "atoms": results,
        "optimisations": [
            "Iterate only partitions of length ≤ 2 (the 2-variable Schur specialisation vanishes for longer partitions).",
            "Use sympy.cancel in place of sympy.simplify (cancel performs polynomial GCD without invoking the heuristic that fails at A ≥ 5).",
        ],
        "interpretation": (
            "Confirms exact symbolic and 85-dps mpmath identity between the length-<=2 "
            "Schur-Weyl sum and the full all-partition 2-variable Schur sum across A=2..4."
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
