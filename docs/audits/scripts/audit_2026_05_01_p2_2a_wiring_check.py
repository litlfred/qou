#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-p2-2a-wiring-check.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    OUT_DPS,
    fmt85,
    init_85dps,
    markov_trace_mpmath,
    mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, _qi0, _zd = init_85dps()
    atoms = [("D", 1, 1), ("3He", 2, 1), ("4He", 2, 2)]
    results = []
    for name, Z, N in atoms:
        tr_val, _parts, _cyc = markov_trace_mpmath(Z, N, q_val=q0, precision=OUT_DPS, include_inter=True)
        mag = mp.fabs(tr_val)
        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": Z + N,
            "desc_post_fix": fmt85(mag),
            "phi_q_convergent_at_q0": bool(mag < q0),
        })

    out_path = AUDITS_DIR / "2026-05-01-p2-2a-wiring-check.witness.json"
    payload = {
        "computation": "p2-2a-wiring-check",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "description": (
            "Descended-term values from proper Schur-Weyl at H_{3A} in 85-dps mpmath. "
            "Compare to docs/audits/2026-05-01-p2-2a-schur-weyl-low-a.witness.json proper-SW values."
        ),
        "q0": fmt85(q0),
        "results": results,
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
