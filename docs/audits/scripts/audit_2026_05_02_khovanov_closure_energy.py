#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-khovanov-closure-energy.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    ame_ba_mev_mp,
    ame_ba_mev_str,
    fmt85,
    init_85dps,
    mp,
    pearson_r_mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402

KHOVANOV_TABLE: dict[str, list[tuple[int, int, int]]] = {
    "unknot": [(0, -1, 1), (0, 1, 1)],
    "trefoil_3_1": [(0, 1, 1), (0, 3, 1), (2, 5, 1), (3, 9, 1)],
    "figure_eight_4_1": [(-2, -5, 1), (-1, -1, 1), (0, -1, 1), (0, 1, 1), (1, 1, 1), (2, 5, 1)],
    "cinquefoil_5_1": [(0, 3, 1), (0, 5, 1), (2, 7, 1), (2, 9, 1), (4, 11, 1), (4, 13, 1)],
    "T_2_6_solomon": [(0, -1, 1), (0, 1, 1), (0, 3, 1), (2, 5, 1), (2, 7, 1), (4, 9, 1), (4, 11, 1)],
}

COMPLETION_KNOT: dict[int, str] = {
    1: "unknot",
    2: "unknot",
    3: "trefoil_3_1",
    4: "trefoil_3_1",
    5: "figure_eight_4_1",
    6: "figure_eight_4_1",
    7: "cinquefoil_5_1",
    8: "cinquefoil_5_1",
    9: "cinquefoil_5_1",
    12: "T_2_6_solomon",
    16: "T_2_6_solomon",
    40: "T_2_6_solomon",
}


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, _qi0, _zd = init_85dps()
    atoms = [
        ("D", 1, 1),
        ("3He", 2, 1),
        ("3H", 1, 2),
        ("4He", 2, 2),
        ("6Li", 3, 3),
        ("7Li", 3, 4),
        ("9Be", 4, 5),
        ("12C", 6, 6),
        ("16O", 8, 8),
    ]

    rows = []
    kh1_vals: list[mp.mpf] = []
    kh2_vals: list[mp.mpf] = []
    kh3_vals: list[mp.mpf] = []
    ba_vals: list[mp.mpf] = []
    for name, Z, N in atoms:
        A = Z + N
        kt = COMPLETION_KNOT.get(A, "T_2_6_solomon")
        table = KHOVANOV_TABLE[kt]
        kh1 = sum(d for _i, _j, d in table)
        kh2 = mp.fsum(mp.mpf(d) * (q0 ** j) for _i, j, d in table)
        kh3 = mp.fsum(mp.mpf(d) * (q0 ** j) / mp.mpf(1 + abs(i)) for i, j, d in table)
        ba_mp = ame_ba_mev_mp(Z, N)
        ba_str = ame_ba_mev_str(Z, N)

        kh1_vals.append(mp.mpf(kh1))
        kh2_vals.append(kh2)
        kh3_vals.append(kh3)
        ba_vals.append(ba_mp)
        rows.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": A,
            "knot": kt,
            "kh1_total_dim": int(kh1),
            "kh2_q_graded": fmt85(kh2),
            "kh3_hom_weighted": fmt85(kh3),
            "binding_per_nucleon": ba_str,
        })

    correlations = {
        "kh1_total_dim": fmt85(pearson_r_mp(kh1_vals, ba_vals)),
        "kh2_q_graded": fmt85(pearson_r_mp(kh2_vals, ba_vals)),
        "kh3_hom_weighted": fmt85(pearson_r_mp(kh3_vals, ba_vals)),
    }

    out_path = AUDITS_DIR / "2026-05-02-khovanov-closure-energy.witness.json"
    payload = {
        "computation": "khovanov-closure-energy-probe",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "q0": fmt85(q0),
        "atoms": rows,
        "correlations": correlations,
        "interpretation": (
            "Tests Khovanov homology as alternative closure-energy invariant in 85-dps "
            "mpmath after the Jones polynomial gave negative correlation. Three Kh-derived "
            "invariants probed against single-source AME2020 B/A: total dim, q-graded sum, "
            "and homology-weighted sum."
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
