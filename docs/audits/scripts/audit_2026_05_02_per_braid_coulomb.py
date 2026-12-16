#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath Hoefsmit audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-per-braid-coulomb.witness.json (bean qou-irzg)."""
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
    C,
    ame_atomic_mass_mev_mp,
    ame_atomic_mass_mev_str,
    fmt85,
    init_85dps,
    m_e_mev_mp,
    mp,
    per_braid_mass_hybrid_95,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    me = m_e_mev_mp()
    block_cache = BlockCacheMP(q0, q0 - qi0)
    sub_q1_cache = {}
    pair_qh_cache = {}
    desc_qh_cache = {}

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
    ratios_q1: list[mp.mpf] = []
    ratios_cb: list[mp.mpf] = []
    for name, Z, N in atoms:
        out = per_braid_mass_hybrid_95(
            Z, N, q0, qi0, z_d, block_cache, sub_q1_cache, pair_qh_cache, desc_qh_cache
        )
        ame_mp = ame_atomic_mass_mev_mp(Z, N)
        ame_str = ame_atomic_mass_mev_str(Z, N)
        total_q1 = out["total_q1_mn"]
        total_cb = out["total"]
        cal_q1 = (ame_mp / total_q1) / me
        cal_cb = (ame_mp / total_cb) / me
        delta_ppm = (cal_cb - cal_q1) * mp.mpf(10 ** 6)
        ratios_q1.append(cal_q1)
        ratios_cb.append(cal_cb)

        rows.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": Z + N,
            "level0_q1_total": fmt85(total_q1),
            "level0_coulomb_total": fmt85(total_cb),
            "ame_mass_mev": ame_str,
            "cal_over_me_q1": fmt85(cal_q1),
            "cal_over_me_coulomb": fmt85(cal_cb),
            "delta_ppm": fmt85(delta_ppm),
        })

    mean_q1 = mp.fsum(ratios_q1) / mp.mpf(len(ratios_q1))
    mean_cb = mp.fsum(ratios_cb) / mp.mpf(len(ratios_cb))
    spread_q1 = (max(ratios_q1) - min(ratios_q1)) / mean_q1 * mp.mpf(100)
    spread_cb = (max(ratios_cb) - min(ratios_cb)) / mean_cb * mp.mpf(100)

    out_path = AUDITS_DIR / "2026-05-02-per-braid-coulomb.witness.json"
    payload = {
        "audit": "Per-braid + Coulomb (q-Hecke per-pair traces)",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "m_e_mev": C.M_E_MEV_STR,
        "qhecke_pair_traces": {
            "pp": fmt85(pair_qh_cache[(2, 0)]),
            "nn": fmt85(pair_qh_cache[(0, 2)]),
            "pn": fmt85(pair_qh_cache[(1, 1)]),
        },
        "atoms": rows,
        "mean_cal_q1": fmt85(mean_q1),
        "mean_cal_coulomb": fmt85(mean_cb),
        "spread_q1_pct": fmt85(spread_q1),
        "spread_coulomb_pct": fmt85(spread_cb),
        "spread_change_pct": fmt85(spread_cb - spread_q1),
        "interpretation": (
            "Compares q=1 MN per-pair traces against 85-dps q-Hecke Hoefsmit per-pair "
            "traces (pp, pn, nn) in the cross tower across 10 nuclides up to 40Ca."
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
