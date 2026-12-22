#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-p2-2a-descended-wiring.witness.json (bean qou-irzg)."""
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
    h3_per_generator_channels_95,
    init_85dps,
    markov_trace_mpmath,
    mp,
    phi_q_95,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    atoms = [("D", 1, 1), ("3He", 2, 1), ("4He", 2, 2), ("12C", 6, 6)]
    results = []
    for name, Z, N in atoms:
        h3 = h3_per_generator_channels_95(Z, N, q0, qi0, z_d, include_inter=True)
        p1 = h3["std_only_abs"]
        p2 = h3["three_channel_desc_abs"]
        p3 = mp.fabs(markov_trace_mpmath(Z, N, q_val=q0, precision=OUT_DPS, include_inter=True)[0])

        phi1 = phi_q_95(p1, q0, qi0)
        phi2 = phi_q_95(p2, q0, qi0)
        phi3 = phi_q_95(p3, q0, qi0)
        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": Z + N,
            "path_1_h3_std_only": fmt85(p1),
            "path_2_h3_three_channel": fmt85(p2),
            "path_3_schur_weyl_proper": fmt85(p3),
            "phi_q_descended": {
                "path_1": fmt85(phi1),
                "path_2": fmt85(phi2),
                "path_3": fmt85(phi3),
            },
            "all_three_convergent_under_phi_q": bool(
                (not mp.isinf(phi1)) and (not mp.isinf(phi2)) and (not mp.isinf(phi3))
            ),
        })

    out_path = AUDITS_DIR / "2026-05-01-p2-2a-descended-wiring.witness.json"
    payload = {
        "audit": "P2.2a wiring — descended Markov trace via proper Schur-Weyl",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "atoms": results,
        "interpretation": (
            "Three descended-trace paths compared in 85-dps mpmath. Refinement of P2.1a "
            "finding: the Φ_q tower divergence reported there comes from the per-generator "
            "V̂_full at H_3 weights (path 2's tower-term contribution), not from path 2's "
            "descended part. All three descended paths produce convergent values (|·| < q_0). "
            "The proper Schur-Weyl path (3, via length-<=2 Schur-Weyl at H_{3A}) gives values "
            "orders of magnitude smaller than either H_3 path."
        ),
        "next_steps": (
            "P2.2a wiring proper: replace H_3 per-generator descended part with H_{3A} "
            "Schur-Weyl evaluation. Tower terms (Σ Φ_q(|V̂_i|), z² Σ Φ_q(|V̂_i V̂_j|)) "
            "require per-sub-braid Schur-Weyl framing rather than H_3 per-generator weights."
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
