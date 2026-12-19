#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-phi-q-average-attempt.witness.json (bean qou-irzg)."""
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
    phi_q_95,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    c_raw, _parts, _cyc = markov_trace_mpmath(2, 1, q_val=q0, precision=OUT_DPS, include_inter=True)
    c_val = mp.fabs(c_raw)
    phi_full = phi_q_95(c_val, q0, qi0)
    asym_1st = mp.mpf(1) + c_val / (q0 - mp.mpf(1))
    log_2 = c_val / (q0 - mp.mpf(1)) + (c_val ** 2) / (mp.mpf(2) * (q0 ** 2 - mp.mpf(1)))
    asym_2nd = mp.exp(log_2)
    term6_asym = (z_d ** 3) / mp.mpf(6) * phi_full

    out_path = AUDITS_DIR / "2026-05-02-phi-q-average-attempt.witness.json"
    payload = {
        "computation": "phi-q-average-derivation-attempt",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "z": fmt85(z_d),
        "c_universal_triple_trace": fmt85(c_val),
        "phi_q_c_full": fmt85(phi_full),
        "phi_q_c_1st_order": fmt85(asym_1st),
        "phi_q_c_2nd_order": fmt85(asym_2nd),
        "term6_over_A3_asymptotic": fmt85(term6_asym),
        "alpha_prediction_modulo_B_sat": "α = (B/A_∞ - β) / (z³/6 · Φ_q(c))",
        "framework_gaps": [
            "B/A_∞ saturation density (empirically ~8.5 MeV)",
            "β intercept (empirically ~1.14 MeV)",
            "c universal triple-type Markov trace at q=1 MN",
        ],
        "interpretation": (
            "Reduces the α derivation to three framework-side quantities, all currently "
            "empirical. Closes the structural reduction (α IS analytically expressible "
            "in terms of c, B/A_∞, β); the quantitative derivation awaits framework "
            "derivations of these three inputs."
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
