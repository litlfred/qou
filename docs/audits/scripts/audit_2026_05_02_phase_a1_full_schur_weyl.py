#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath Hoefsmit audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-phase-a1-full-schur-weyl.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    BlockCacheMP,
    fmt85,
    init_85dps,
    markov_trace_full_plancherel_q_hecke_95,
    mp,
    partitions_of,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, _zd = init_85dps()
    block_cache = BlockCacheMP(q0, q0 - qi0)

    atoms = [("D", 1, 1), ("3He", 2, 1), ("3H", 1, 2), ("4He", 2, 2)]
    results = []
    for name, Z, N in atoms:
        t_atom_ns = time.perf_counter_ns()
        n_strands = 3 * (Z + N)
        p_n = len(partitions_of(n_strands))
        total, used, skipped = markov_trace_full_plancherel_q_hecke_95(
            Z, N, q0, qi0, block_cache, include_inter=True, dim_cap=10000
        )
        len_hist: dict[str, int] = {}
        for u in used:
            k = str(len(u["partition"]))
            len_hist[k] = len_hist.get(k, 0) + 1
        dt_mp = mp.mpf(time.perf_counter_ns() - t_atom_ns) / mp.mpf(10 ** 9)
        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": Z + N,
            "n_strands": n_strands,
            "p_n": p_n,
            "n_partitions_used": len(used),
            "n_skipped": len(skipped),
            "abs_value_at_q0": fmt85(mp.fabs(total)),
            "length_distribution": len_hist,
            "time_seconds": mp.nstr(dt_mp, 6),
        })

    out_path = AUDITS_DIR / "2026-05-02-phase-a1-full-schur-weyl.witness.json"
    payload = {
        "audit": "Phase A.1 — Full Schur-Weyl Markov decomposition",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "atoms": results,
        "interpretation": (
            "Sums Plancherel weight × q-Hecke Hoefsmit character in 85-dps mpmath over "
            "ALL partitions of 3A (not just length-<=2), capturing the contribution from "
            "length-3+ partitions across D, 3He, 3H, and 4He."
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
