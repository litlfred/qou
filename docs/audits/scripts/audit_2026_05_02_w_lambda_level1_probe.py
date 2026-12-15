#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-w-lambda-level1-probe.witness.json (bean qou-irzg)."""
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
    mn_character,
    permutation_from_braid_word,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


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
        ("12C", 6, 6),
        ("16O", 8, 8),
    ]

    rows = []
    levels: list[mp.mpf] = []
    binds: list[mp.mpf] = []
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
        scored_contribs = []
        for lam_list in sc_parts:
            lam = tuple(lam_list)
            if content_sum(lam) != 0:
                continue
            chi = int(mn_character(lam, cyc))
            if chi == 0:
                continue
            dq = q_dim_95(lam, q0)
            w = (dq * dq) / nfac
            c_val = w * mp.mpf(chi)
            total += c_val
            scored_contribs.append((mp.fabs(c_val), {
                "partition": list(lam),
                "weight": fmt85(w),
                "character": chi,
                "contribution": fmt85(c_val),
            }))

        scored_contribs.sort(key=lambda item: -item[0])
        abs_total = mp.fabs(total)
        ba_mp = ame_ba_mev_mp(Z, N)
        ba_str = ame_ba_mev_str(Z, N)
        elapsed_mp = mp.mpf(time.perf_counter_ns() - t_atom_ns) / mp.mpf(10 ** 9)

        levels.append(abs_total)
        binds.append(ba_mp)
        rows.append({
            "Z": Z,
            "N": N,
            "A": A,
            "n_strands": n_strands,
            "n_self_conj_partitions": len(sc_parts),
            "total_level1": fmt85(total),
            "abs_level1": fmt85(abs_total),
            "top_contributions": [item[1] for item in scored_contribs[:5]],
            "atom": name,
            "binding_per_nucleon_AME": ba_str,
            "time_s": mp.nstr(elapsed_mp, 6),
        })

    corr = pearson_r_mp(levels, binds)
    out_path = AUDITS_DIR / "2026-05-02-w-lambda-level1-probe.witness.json"
    payload = {
        "computation": "volume-shell-w-lambda-level1-probe",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "q0": fmt85(q0),
        "ansatz": "w_λ^(1) = (d_q(λ)² / [n]_q!) · δ(c(λ)=0)",
        "atoms": rows,
        "correlation_level1_vs_binding": fmt85(corr),
        "interpretation": (
            "Tests in 85-dps mpmath whether the Plancherel weight restricted to "
            "self-conjugate partitions of 3A captures level-1 binding-energy structure "
            "(informative negative result: exact MN cancellation at magic shells requires "
            "full spectral-sequence weights rather than bare self-conjugate Plancherel)."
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
