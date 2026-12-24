#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-per-braid-vs-ame.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    C,
    ame_atomic_mass_mev_mp,
    ame_atomic_mass_mev_str,
    fmt85,
    init_85dps,
    m_e_mev_mp,
    mp,
    per_braid_mass_mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    me = m_e_mev_mp()

    atoms = [
        ("D", 1, 1),
        ("3He", 2, 1),
        ("3H", 1, 2),
        ("4He", 2, 2),
        ("12C", 6, 6),
        ("16O", 8, 8),
        ("40Ca", 20, 20),
    ]
    results = []
    ratios: list[mp.mpf] = []
    for name, Z, N in atoms:
        pb = per_braid_mass_mp(Z, N, q0, qi0, z_d)
        total = pb["total"]
        ame_mp = ame_atomic_mass_mev_mp(Z, N)
        ame_str = ame_atomic_mass_mev_str(Z, N)
        cal_const = ame_mp / total
        cal_over_me = cal_const / me
        ratios.append(cal_over_me)
        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": Z + N,
            "per_braid_total": fmt85(total),
            "ame_mass_mev": ame_str,
            "calibration_constant_mev_per_unit": fmt85(cal_const),
            "calibration_over_me_dimensionless": fmt85(cal_over_me),
        })

    mean_ratio = mp.fsum(ratios) / mp.mpf(len(ratios))
    spread = (max(ratios) - min(ratios)) / mean_ratio * mp.mpf(100)

    out_path = AUDITS_DIR / "2026-05-01-per-braid-vs-ame.witness.json"
    payload = {
        "audit": "Per-braid mass prediction vs AME — calibration check",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "m_e_mev": C.M_E_MEV_STR,
        "calibration_discipline": "three-calibration discipline (CAL-1 = m_e)",
        "atoms": results,
        "mean_calibration_over_me": fmt85(mean_ratio),
        "calibration_spread_percent": fmt85(spread),
        "interpretation": (
            f"Per-braid total × ({mp.nstr(mean_ratio, 7)} × m_e) ≈ AME atomic mass. "
            f"Spread {mp.nstr(spread, 4)}% across A=2..40 is the binding-energy "
            "correction not captured by the q=1 MN character."
        ),
        "limitations": [
            "Murnaghan-Nakayama at q=1: proton and neutron sub-braids have identical "
            "permutation cycle structure (S_3 generator action). Per-braid traces do "
            "not distinguish isobars at q=1 MN."
        ],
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
