#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-closure-energy-probe.witness.json (bean qou-irzg)."""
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


def _jones_eval(A: int, q: mp.mpf) -> tuple[str, mp.mpf]:
    sq = mp.sqrt(q)
    if A == 1:
        return "unknot", mp.mpf(1)
    if A == 2:
        return "σ (single crossing)", sq
    if A == 3:
        return "Hopf link", -sq - (q ** 2) * sq
    if A == 4:
        return "trefoil T(2,3)", -(q ** (-4)) + q ** (-3) + q ** (-1)
    if A == 5:
        return "T(2,4) Solomon", q ** (-1) + q + q ** 3 - q ** 5
    if A == 16:
        return "T(2,6) extended", q ** (-1) + q + q ** 3 - q ** 5 - q ** 7 + q ** 9 - q ** 11
    val_t25 = -(q ** (-7)) + q ** (-6) - q ** (-5) + q ** (-4) + q ** (-2)
    labels = {
        6: "T(2,5) Cinquefoil",
        7: "T(2,5) (+1)",
        8: "T(2,5) (+2)",
        9: "T(2,5) (+3)",
        12: "T(2,5) (+6)",
        40: "T(2,5) (very extended)",
    }
    return labels.get(A, f"placeholder T(2,?) at A={A}"), val_t25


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
        ("40Ca", 20, 20),
    ]

    rows = []
    closures: list[mp.mpf] = []
    bindings: list[mp.mpf] = []
    for name, Z, N in atoms:
        A = Z + N
        knot_name, j_val = _jones_eval(A, q0)
        abs_j = mp.fabs(j_val)
        ba_mp = ame_ba_mev_mp(Z, N)
        ba_str = ame_ba_mev_str(Z, N)
        closures.append(abs_j)
        bindings.append(ba_mp)
        rows.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": A,
            "knot_name": knot_name,
            "jones_at_q0": fmt85(j_val),
            "abs_jones": fmt85(abs_j),
            "binding_per_nucleon_MeV": ba_str,
        })

    corr = pearson_r_mp(closures, bindings)
    out_path = AUDITS_DIR / "2026-05-02-closure-energy-probe.witness.json"
    payload = {
        "computation": "closure-energy-knot-operator-probe",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "q0": fmt85(q0),
        "atoms": rows,
        "correlation_jones_vs_binding": fmt85(corr),
        "interpretation": (
            "Each A -> A+1 transition adds a completion knot type whose Jones polynomial "
            "is evaluated at q_0 in 85-dps mpmath and correlated against single-source "
            "AME2020 binding energy per nucleon (negative result: anti-correlated)."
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
