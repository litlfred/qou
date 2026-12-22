#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath Hoefsmit audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-per-braid-q-hecke-vs-ame.witness.json (bean qou-irzg)."""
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
    markov_trace_q_hecke_atomic_95,
    mp,
    phi_q_95,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    me = m_e_mev_mp()
    block_cache = BlockCacheMP(q0, q0 - qi0)

    tr_p = mp.fabs(markov_trace_q_hecke_atomic_95(1, 0, q0, qi0, block_cache, include_inter=False, weight_kind="plancherel")[0])
    tr_n = mp.fabs(markov_trace_q_hecke_atomic_95(0, 1, q0, qi0, block_cache, include_inter=False, weight_kind="plancherel")[0])
    tr_pp = mp.fabs(markov_trace_q_hecke_atomic_95(2, 0, q0, qi0, block_cache, include_inter=True, weight_kind="plancherel")[0])
    tr_nn = mp.fabs(markov_trace_q_hecke_atomic_95(0, 2, q0, qi0, block_cache, include_inter=True, weight_kind="plancherel")[0])
    tr_pn = mp.fabs(markov_trace_q_hecke_atomic_95(1, 1, q0, qi0, block_cache, include_inter=True, weight_kind="plancherel")[0])

    phi_p = phi_q_95(tr_p, q0, qi0)
    phi_n = phi_q_95(tr_n, q0, qi0)
    phi_pp = phi_q_95(tr_pp, q0, qi0)
    phi_nn = phi_q_95(tr_nn, q0, qi0)
    phi_pn = phi_q_95(tr_pn, q0, qi0)

    atoms = [("D", 1, 1), ("3He", 2, 1), ("3H", 1, 2), ("4He", 2, 2)]
    results = []
    ratios: list[mp.mpf] = []
    for name, Z, N in atoms:
        t_atom_ns = time.perf_counter_ns()
        desc = mp.fabs(markov_trace_q_hecke_atomic_95(Z, N, q0, qi0, block_cache, include_inter=True, weight_kind="plancherel")[0])
        single = mp.mpf(Z) * phi_p + mp.mpf(N) * phi_n
        n_pp = Z * (Z - 1) // 2
        n_nn = N * (N - 1) // 2
        n_pn = Z * N
        cross = (mp.mpf(n_pp) * phi_pp + mp.mpf(n_nn) * phi_nn + mp.mpf(n_pn) * phi_pn) * (z_d ** 2)
        total = desc + single + cross

        ame_mp = ame_atomic_mass_mev_mp(Z, N)
        ame_str = ame_atomic_mass_mev_str(Z, N)
        cal_over_me = (ame_mp / total) / me
        ratios.append(cal_over_me)
        dt_mp = mp.mpf(time.perf_counter_ns() - t_atom_ns) / mp.mpf(10 ** 9)

        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": Z + N,
            "per_braid_total": fmt85(total),
            "ame_mass_mev": ame_str,
            "cal_over_me": fmt85(cal_over_me),
            "trace_proton": fmt85(tr_p),
            "trace_neutron": fmt85(tr_n),
            "descended": fmt85(desc),
            "single_tower": fmt85(single),
            "cross_tower": fmt85(cross),
            "total": fmt85(total),
            "time_seconds": mp.nstr(dt_mp, 6),
        })

    mean_ratio = mp.fsum(ratios) / mp.mpf(len(ratios))
    spread = (max(ratios) - min(ratios)) / mean_ratio * mp.mpf(100)

    out_path = AUDITS_DIR / "2026-05-01-per-braid-q-hecke-vs-ame.witness.json"
    payload = {
        "audit": "Per-braid q-Hecke vs AME",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "m_e_mev": C.M_E_MEV_STR,
        "atoms": results,
        "mean_cal_over_me": fmt85(mean_ratio),
        "spread_percent": fmt85(spread),
        "interpretation": (
            "Per-braid mass tower in 85-dps mpmath with q-deformed Hoefsmit Hecke "
            "characters on every sub-braid: confirms per-crossing (c, d) splits 3He from "
            "3H while exposing single-nucleon Φ_q steepness motivating the hybrid tower."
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
