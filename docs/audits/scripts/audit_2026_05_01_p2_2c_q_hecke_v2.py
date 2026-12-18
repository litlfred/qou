#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath Hoefsmit audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-p2-2c-q-hecke-v2.witness.json (bean qou-irzg)."""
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
    markov_trace_q_hecke_atomic_95,
    mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, _zd = init_85dps()
    block_cache = BlockCacheMP(q0, q0 - qi0)

    atoms = [("D", 1, 1), ("3He", 2, 1), ("3H", 1, 2), ("4He", 2, 2)]
    results = []
    val_by_name: dict[str, mp.mpf] = {}
    for name, Z, N in atoms:
        t_atom_ns = time.perf_counter_ns()
        total, parts = markov_trace_q_hecke_atomic_95(
            Z, N, q0, qi0, block_cache, include_inter=True, weight_kind="plancherel"
        )
        mag = mp.fabs(total)
        val_by_name[name] = mag
        dt_mp = mp.mpf(time.perf_counter_ns() - t_atom_ns) / mp.mpf(10 ** 9)
        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": Z + N,
            "abs_value_at_q0": fmt85(mag),
            "n_partitions": len(parts),
            "time_seconds": mp.nstr(dt_mp, 6),
            "partitions": parts[:10],
        })

    v_he3 = val_by_name["3He"]
    v_h3 = val_by_name["3H"]
    diff = v_he3 - v_h3
    rel = mp.fabs(diff) / max(v_he3, v_h3)

    out_path = AUDITS_DIR / "2026-05-01-p2-2c-q-hecke-v2.witness.json"
    payload = {
        "audit": "P2.2c v2 — q-deformed Hecke character on atomic braids with (c, d)",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "atoms": results,
        "splitting": {
            "3He_value": fmt85(v_he3),
            "3H_value": fmt85(v_h3),
            "diff": fmt85(diff),
            "rel_diff": fmt85(rel),
        },
        "interpretation": (
            "Each crossing in the atomic braid is c·σ_g + d·I in 85-dps mpmath; (c, d) "
            "distinguishes proton from neutron and splits 3He from 3H via Hoefsmit "
            "seminormal matrix traces."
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
