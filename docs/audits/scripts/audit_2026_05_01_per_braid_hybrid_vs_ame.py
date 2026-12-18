#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath Hoefsmit audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-per-braid-hybrid-vs-ame.witness.json (bean qou-irzg)."""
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
    results = []
    ratios: list[mp.mpf] = []
    tot_by_name: dict[str, mp.mpf] = {}
    ame_by_name: dict[str, mp.mpf] = {}
    cal_by_name: dict[str, mp.mpf] = {}

    for name, Z, N in atoms:
        t_atom_ns = time.perf_counter_ns()
        out = per_braid_mass_hybrid_95(
            Z, N, q0, qi0, z_d, block_cache, sub_q1_cache, pair_qh_cache, desc_qh_cache
        )
        total = out["total"]
        ame_mp = ame_atomic_mass_mev_mp(Z, N)
        ame_str = ame_atomic_mass_mev_str(Z, N)
        cal_over_me = (ame_mp / total) / me

        ratios.append(cal_over_me)
        tot_by_name[name] = total
        ame_by_name[name] = ame_mp
        cal_by_name[name] = cal_over_me
        dt_mp = mp.mpf(time.perf_counter_ns() - t_atom_ns) / mp.mpf(10 ** 9)

        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": Z + N,
            "descended_q_hecke": fmt85(out["desc_q_hecke"]),
            "single_tower_q1": fmt85(out["single"]),
            "cross_tower_q1": fmt85(out["cross"]),
            "total": fmt85(total),
            "ame_mass_mev": ame_str,
            "cal_over_me": fmt85(cal_over_me),
            "time_seconds": mp.nstr(dt_mp, 6),
        })

    mean_ratio = mp.fsum(ratios) / mp.mpf(len(ratios))
    spread = (max(ratios) - min(ratios)) / mean_ratio * mp.mpf(100)

    diff = mp.fabs(tot_by_name["3He"] - tot_by_name["3H"])
    rel = diff / max(tot_by_name["3He"], tot_by_name["3H"])
    phys_diff = mp.fabs(ame_by_name["3He"] - ame_by_name["3H"])
    cal_diff = mp.fabs(cal_by_name["3He"] - cal_by_name["3H"])

    out_path = AUDITS_DIR / "2026-05-01-per-braid-hybrid-vs-ame.witness.json"
    payload = {
        "audit": "Per-braid HYBRID (q-Hecke descended + q=1 MN tower) vs AME",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "m_e_mev": C.M_E_MEV_STR,
        "atoms": results,
        "mean_cal_over_me": fmt85(mean_ratio),
        "spread_percent": fmt85(spread),
        "splitting": {
            "diff": fmt85(diff),
            "rel": fmt85(rel),
            "physical_mev": fmt85(phys_diff),
            "cal_diff": fmt85(cal_diff),
        },
        "interpretation": (
            "Hybrid per-braid tower in 85-dps mpmath: q-Hecke Hoefsmit character with "
            "per-crossing (c, d) for the descended level-0 trace and per-pair traces, "
            "combined with q=1 MN for single-nucleon Φ_q tower terms."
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
