#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-p2-1a-tower-vs-descended.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    fmt85,
    h3_per_generator_channels_95,
    init_85dps,
    mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    atoms = [
        ("D", 1, 1),
        ("3He", 2, 1),
        ("4He", 2, 2),
        ("12C", 6, 6),
        ("16O", 8, 8),
        ("40Ca", 20, 20),
    ]
    results = []
    for name, Z, N in atoms:
        h3 = h3_per_generator_channels_95(Z, N, q0, qi0, z_d, include_inter=True)
        desc_only = h3["std_only_abs"]
        desc = h3["three_channel_desc_abs"]
        single = h3["single"]
        cross = h3["cross"]
        total = h3["total"]

        single_pct = fmt85((single / desc) * mp.mpf(100)) if not mp.isinf(single) else "inf"
        cross_pct = fmt85((cross / desc) * mp.mpf(100)) if not mp.isinf(cross) else "inf"
        total_ratio = fmt85(total / desc) if not mp.isinf(total) else "inf"

        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": Z + N,
            "descended_only": fmt85(desc_only),
            "tower": {
                "desc": fmt85(desc),
                "single": fmt85(single),
                "cross": fmt85(cross),
                "total": fmt85(total),
            },
            "tower_contribution_pct_of_desc": {
                "single": single_pct,
                "cross": cross_pct,
                "total_ratio": total_ratio,
            },
        })

    out_path = AUDITS_DIR / "2026-05-01-p2-1a-tower-vs-descended.witness.json"
    payload = {
        "audit": "P2.1a — descended-only vs full-tower (H_3 weights)",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "wedderburn_weights": "H_3 (not H_{3A} — see workplan P2.2 for H_{3A} replacement)",
        "atoms": results,
        "interpretation": (
            "Per AUDIT-crt-k-level.md: live compute uses descended-only by default; the "
            "tower contribution (single + cross terms) exposes the per-generator H_3 "
            "weight divergence across A=2..40 in 85-dps mpmath. Proper H_{3A} weights "
            "replace the H_3 per-generator approximation in P2.2."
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
