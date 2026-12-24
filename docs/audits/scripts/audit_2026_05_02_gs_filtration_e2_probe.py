#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-gs-filtration-E2-probe.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    ame_ba_mev_str,
    fmt85,
    init_85dps,
    triple_stratum_term6_mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    atoms = [
        ("D", 1, 1),
        ("3He", 2, 1),
        ("3H", 1, 2),
        ("4He", 2, 2),
        ("6Li", 3, 3),
        ("9Be", 4, 5),
        ("12C", 6, 6),
        ("16O", 8, 8),
    ]

    sub_cache = {}
    rows = []
    for name, Z, N in atoms:
        info = triple_stratum_term6_mp(Z, N, q0, qi0, z_d, sub_cache)
        t6_val = info["term6_mp"]
        rows.append({
            "Z": Z,
            "N": N,
            "A": info["A"],
            "z3_factor": fmt85(info["z3_factor"]),
            "tr_p3": fmt85(info["tr_p3"]) if info["tr_p3"] != 0 else "0",
            "tr_n3": fmt85(info["tr_n3"]) if info["tr_n3"] != 0 else "0",
            "tr_pp6": fmt85(info["tr_pp6"]) if info["tr_pp6"] != 0 else "0",
            "tr_nn6": fmt85(info["tr_nn6"]) if info["tr_nn6"] != 0 else "0",
            "tr_pn6": fmt85(info["tr_pn6"]) if info["tr_pn6"] != 0 else "0",
            "tr_ppp9": fmt85(info["tr_ppp9"]) if info["tr_ppp9"] != 0 else "0",
            "tr_nnn9": fmt85(info["tr_nnn9"]) if info["tr_nnn9"] != 0 else "0",
            "tr_ppn9": fmt85(info["tr_ppn9"]) if info["tr_ppn9"] != 0 else "0",
            "tr_pnn9": fmt85(info["tr_pnn9"]) if info["tr_pnn9"] != 0 else "0",
            "n_triples": info["n_triples"],
            "term6_z3_sum_PhiQ": fmt85(t6_val) if t6_val != 0 else "0",
            "contributors": info["contributors"],
            "atom": name,
            "binding_per_nucleon": ame_ba_mev_str(Z, N),
        })

    out_path = AUDITS_DIR / "2026-05-02-gs-filtration-E2-probe.witness.json"
    payload = {
        "computation": "gs-filtration-E2-page-probe",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "q0": fmt85(q0),
        "atoms": rows,
        "interpretation": (
            "Probes the level-3 triple-nucleon stratum of the GS spectral sequence in "
            "85-dps mpmath, summing z³·Φ_q(|tr_M|) over ppp/nnn/ppn/pnn 9-strand sub-braids "
            "against single-source AME2020 binding energy per nucleon."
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
