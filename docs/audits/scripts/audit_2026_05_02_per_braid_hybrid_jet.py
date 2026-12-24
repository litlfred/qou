#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath Hoefsmit audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-per-braid-hybrid-jet.witness.json (bean qou-irzg)."""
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
    all_partitions_tuple,
    ame_atomic_mass_mev_mp,
    ame_atomic_mass_mev_str,
    fmt85,
    init_85dps,
    m_e_mev_mp,
    mp,
    per_braid_mass_hybrid_95,
    phi_q_95,
    q_dim_95,
    q_fact_95,
    q_int_95,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def _removable_corners(lam: tuple[int, ...]) -> list[int]:
    return [i for i in range(len(lam)) if i == len(lam) - 1 or lam[i] > lam[i + 1]]


def _qplancherel_avg_t_95(n: int, q0: mp.mpf, z_d: mp.mpf, t_cache: dict[int, mp.mpf]) -> mp.mpf:
    if n in t_cache:
        return t_cache[n]
    if n + 1 > 14:
        bracket = q_int_95(n + 1, q0)
        t_val = min(z_d, mp.mpf(1) / bracket)
        t_cache[n] = t_val
        return t_val
    parts = all_partitions_tuple(n + 1)
    nfac = q_fact_95(n + 1, q0)
    q_np1 = q_int_95(n + 1, q0)
    total = mp.mpf(0)
    for lam in parts:
        dq_lam = q_dim_95(lam, q0)
        if dq_lam == 0:
            continue
        w_lam = (dq_lam * dq_lam) / nfac
        t_lam = mp.mpf(0)
        for ci in _removable_corners(lam):
            lam_list = list(lam)
            lam_list[ci] -= 1
            if lam_list[ci] == 0:
                lam_list = lam_list[:ci]
            dq_prime = q_dim_95(tuple(lam_list), q0)
            if dq_prime != 0:
                t_lam += dq_prime / (q_np1 * dq_lam)
        total += w_lam * t_lam
    t_val = min(total, z_d)
    t_cache[n] = t_val
    return t_val


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    me = m_e_mev_mp()
    hbar_q = mp.mpf(1) - qi0
    hbar_q_sq = hbar_q * hbar_q
    block_cache = BlockCacheMP(q0, q0 - qi0)

    sub_q1_cache: dict[tuple[int, int, bool], mp.mpf] = {}
    pair_qh_cache: dict[tuple[int, int], mp.mpf] = {}
    desc_qh_cache: dict[tuple[int, int], mp.mpf] = {}
    t_cache: dict[int, mp.mpf] = {}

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
    # Pre-populate level0 cache across all 10 atoms once
    level0_map: dict[tuple[int, int], dict[str, mp.mpf]] = {}
    for _name, Z, N in atoms:
        level0_map[(Z, N)] = per_braid_mass_hybrid_95(
            Z, N, q0, qi0, z_d, block_cache, sub_q1_cache, pair_qh_cache, desc_qh_cache
        )

    t_pair = _qplancherel_avg_t_95(2, q0, z_d, t_cache)
    n_jet_values = [0, 1, 2]
    results_by_n_jet: dict[str, dict] = {}

    for n_jet in n_jet_values:
        atom_rows = []
        ratios: list[mp.mpf] = []
        for name, Z, N in atoms:
            A = Z + N
            lvl0 = level0_map[(Z, N)]
            m_lvl0 = lvl0["total_q1_mn"]
            t_3a = _qplancherel_avg_t_95(3 * A, q0, z_d, t_cache)

            tr_pp = sub_q1_cache[(2, 0, True)] if Z >= 2 else mp.mpf(0)
            tr_nn = sub_q1_cache[(0, 2, True)] if N >= 2 else mp.mpf(0)
            tr_pn = sub_q1_cache[(1, 1, True)] if (Z >= 1 and N >= 1) else mp.mpf(0)
            n_pp = Z * (Z - 1) // 2
            n_nn = N * (N - 1) // 2
            n_pn = Z * N

            jet_total = mp.mpf(0)
            for n_lvl in range(1, n_jet + 1):
                desc_n = lvl0["desc_q_hecke"] * ((z_d * t_3a) ** n_lvl)
                scale_pair = t_pair ** n_lvl
                cross_n = mp.mpf(0)
                if n_pp > 0 and tr_pp > 0:
                    cross_n += mp.mpf(n_pp) * phi_q_95(tr_pp * scale_pair, q0, qi0)
                if n_nn > 0 and tr_nn > 0:
                    cross_n += mp.mpf(n_nn) * phi_q_95(tr_nn * scale_pair, q0, qi0)
                if n_pn > 0 and tr_pn > 0:
                    cross_n += mp.mpf(n_pn) * phi_q_95(tr_pn * scale_pair, q0, qi0)
                cross_n *= z_d * z_d
                m_n = mp.fabs(desc_n) + cross_n - lvl0["cross_q1_mn"]
                jet_total += m_n

            tail = mp.fabs(m_lvl0) * (hbar_q_sq ** (n_jet + 1)) / (mp.mpf(1) - hbar_q_sq)
            tot_with_jet = m_lvl0 + jet_total + tail
            ame_mp = ame_atomic_mass_mev_mp(Z, N)
            ame_str = ame_atomic_mass_mev_str(Z, N)
            cal_over_me = (ame_mp / tot_with_jet) / me
            ratios.append(cal_over_me)

            atom_rows.append({
                "atom": name,
                "Z": Z,
                "N": N,
                "A": A,
                "level_0_total": fmt85(m_lvl0),
                "jet_corrections": fmt85(jet_total) if jet_total != 0 else "0",
                "tail_bound": fmt85(tail),
                "total_with_jet": fmt85(tot_with_jet),
                "ame_mass_mev": ame_str,
                "cal_over_me": fmt85(cal_over_me),
                "T_3A": fmt85(t_3a),
                "scale_desc_per_level": fmt85(z_d * t_3a),
            })

        mean_ratio = mp.fsum(ratios) / mp.mpf(len(ratios))
        spread = (max(ratios) - min(ratios)) / mean_ratio * mp.mpf(100)
        results_by_n_jet[str(n_jet)] = {
            "atoms": atom_rows,
            "mean_cal_over_me": fmt85(mean_ratio),
            "spread_percent": fmt85(spread),
        }

    out_path = AUDITS_DIR / "2026-05-02-per-braid-hybrid-jet.witness.json"
    payload = {
        "audit": "Per-braid HYBRID jet-level extension (A.3 of truncation audit)",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "hbar_q_sq": fmt85(hbar_q_sq),
        "z_mark": fmt85(z_d),
        "m_e_mev": C.M_E_MEV_STR,
        "n_jet_values": n_jet_values,
        "results_by_n_jet": results_by_n_jet,
        "interpretation": (
            "A.3 scaffold evaluated in 85-dps mpmath: uses q-Plancherel-descent transition "
            "factors T_q(n) on sub-braid traces across N_jet in {0, 1, 2} to test whether "
            "multiplicative jet scaling narrows the cal/m_e spread across A=2..40."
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
