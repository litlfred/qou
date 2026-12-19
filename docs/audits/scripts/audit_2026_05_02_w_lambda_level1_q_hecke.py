#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-w-lambda-level1-q-hecke.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
from functools import lru_cache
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
    mp,
    q_dim_95,
    q_fact_95,
)
from enumerate_self_conjugate_partitions import (  # noqa: E402
    all_self_conjugate_partitions,
    content_sum,
)
from murnaghan_nakayama import (  # noqa: E402
    atomic_braid_word,
    cycle_type_of_permutation,
    dim_specht,
    permutation_from_braid_word,
    rim_hooks_of_size,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def _q_mn_character_mp(partition: tuple[int, ...], cycle_type: tuple[int, ...], q0: mp.mpf) -> mp.mpf:
    """Exact 95-dps mpmath q-Murnaghan-Nakayama ribbon-weight recursion w_q(m, h) = (-1)^h * q^{m - 1 - h}."""
    cyc_sorted = tuple(sorted(cycle_type, reverse=True))

    @lru_cache(maxsize=None)
    def _rec(lam: tuple[int, ...], cyc: tuple[int, ...]) -> mp.mpf:
        if sum(lam) != sum(cyc):
            return mp.mpf(0)
        n = sum(lam)
        if cyc == (1,) * n:
            return mp.mpf(int(dim_specht(lam)))
        m = cyc[0]
        rest = cyc[1:]
        acc = mp.mpf(0)
        for mu, height in rim_hooks_of_size(lam, m):
            sign = mp.mpf(-1) if (height % 2 == 1) else mp.mpf(1)
            weight = sign * (q0 ** int(m - 1 - height))
            acc += weight * _rec(tuple(mu), rest)
        return acc

    return _rec(tuple(partition), cyc_sorted)


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, _qi0, _zd = init_85dps()
    atoms = [
        ("D", 1, 1),
        ("3He", 2, 1),
        ("3H", 1, 2),
        ("4He", 2, 2),
        ("6Li", 3, 3),
        ("9Be", 4, 5),
    ]

    rows = []
    for name, Z, N in atoms:
        t_atom_ns = time.perf_counter_ns()
        A = Z + N
        n_strands = 3 * A
        word = atomic_braid_word(Z, N, include_inter=True)
        perm = permutation_from_braid_word(word, n_strands)
        cyc = cycle_type_of_permutation(perm)
        nfac = q_fact_95(n_strands, q0)
        sc_parts = all_self_conjugate_partitions(n_strands)

        total = mp.mpf(0)
        scored = []
        for lam_list in sc_parts:
            lam = tuple(lam_list)
            if content_sum(lam) != 0:
                continue
            chi_q = _q_mn_character_mp(lam, cyc, q0)
            if chi_q == 0:
                continue
            dq = q_dim_95(lam, q0)
            w = (dq * dq) / nfac
            c_val = w * chi_q
            total += c_val
            scored.append((mp.fabs(c_val), {
                "partition": list(lam),
                "weight": fmt85(w),
                "character_q": fmt85(chi_q),
                "contribution": fmt85(c_val),
            }))

        scored.sort(key=lambda item: -item[0])
        elapsed_mp = mp.mpf(time.perf_counter_ns() - t_atom_ns) / mp.mpf(10 ** 9)
        abs_total = mp.fabs(total)
        rows.append({
            "Z": Z,
            "N": N,
            "A": A,
            "n_strands": n_strands,
            "n_self_conj_partitions": len(sc_parts),
            "total_level1_q": fmt85(total) if total != 0 else "0",
            "abs_level1_q": fmt85(abs_total) if abs_total != 0 else "0",
            "top_contributions": [item[1] for item in scored[:5]],
            "atom": name,
            "binding_per_nucleon_AME": ame_ba_mev_str(Z, N),
            "time_s": mp.nstr(elapsed_mp, 6),
        })

    out_path = AUDITS_DIR / "2026-05-02-w-lambda-level1-q-hecke.witness.json"
    payload = {
        "computation": "volume-shell-w-lambda-level1-q-hecke-probe",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "q0": fmt85(q0),
        "ansatz": "w_λ^(1) = (d_q(λ)² / [n]_q!) · δ(c(λ)=0); character = q-deformed Hecke chi^λ_q (vs q=1 MN)",
        "atoms": rows,
        "interpretation": (
            "Path (a) corrective option evaluated in 85-dps mpmath: tests whether the "
            "q-Murnaghan-Nakayama ribbon-weight character breaks the self-conjugate "
            "character cancellations at magic shells (cancellations persist at D, 4He, 6Li)."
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
