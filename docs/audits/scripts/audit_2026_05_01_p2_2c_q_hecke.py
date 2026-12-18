#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath Hoefsmit audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-p2-2c-q-hecke.witness.json (bean qou-irzg)."""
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
    build_signed_braid_crossings_95,
    fmt85,
    hoefsmit_trace_sparse_arb_95,
    init_85dps,
    length_le_2_partitions_of,
    mp,
    schur_weyl_weight_mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, _zd = init_85dps()
    h_q = q0 - qi0
    block_cache = BlockCacheMP(q0, h_q)

    atoms = [("D", 1, 1, 2), ("3He", 2, 1, 3), ("3H", 1, 2, 3), ("4He", 2, 2, 4)]
    results = []
    val_by_name: dict[str, mp.mpf] = {}
    for name, Z, N, A in atoms:
        t_atom_ns = time.perf_counter_ns()
        n_strands = 3 * A
        crossings, word_len = build_signed_braid_crossings_95(Z, N, h_q, include_inter=True)

        total = mp.mpf(0)
        parts_used = []
        for lam in length_le_2_partitions_of(n_strands):
            w_mp = schur_weyl_weight_mp(lam, q0)
            if w_mp == 0:
                continue
            chi_mp = hoefsmit_trace_sparse_arb_95(lam, crossings, q0, qi0, block_cache)
            if chi_mp == 0:
                continue
            contrib = w_mp * chi_mp
            total += contrib
            parts_used.append({
                "partition": list(lam),
                "weight": fmt85(w_mp),
                "chi_q": fmt85(chi_mp),
                "contribution": fmt85(contrib),
            })

        mag = mp.fabs(total)
        val_by_name[name] = mag
        dt_mp = mp.mpf(time.perf_counter_ns() - t_atom_ns) / mp.mpf(10 ** 9)
        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": A,
            "n_strands": n_strands,
            "word_length": int(word_len),
            "n_partitions_used": len(parts_used),
            "abs_value_at_q0": fmt85(mag),
            "phi_q_convergent": bool(mag < q0),
            "time_seconds": mp.nstr(dt_mp, 6),
            "partitions": parts_used,
        })

    diff = val_by_name["3He"] - val_by_name["3H"]
    results.append({
        "comparison": "3He vs 3H splitting",
        "3He_value": fmt85(val_by_name["3He"]),
        "3H_value": fmt85(val_by_name["3H"]),
        "diff": fmt85(diff) if diff != 0 else "0",
        "diff_abs": fmt85(mp.fabs(diff)) if diff != 0 else "0",
    })

    out_path = AUDITS_DIR / "2026-05-01-p2-2c-q-hecke.witness.json"
    payload = {
        "audit": "P2.2c — q-deformed Hecke character path",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "atoms": results,
        "interpretation": (
            "Evaluates the q-deformed Hecke character χ^λ_q(T_w) via 85-dps Hoefsmit "
            "seminormal representations on signed braid words (without per-crossing (c, d) "
            "quark weights, confirming signed-word symmetry between 3He and 3H motivating P2.2c-v2)."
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
