#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-w-lambda-level1-bb.witness.json (bean qou-irzg)."""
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
    mp,
    q_dim_95,
    q_fact_95,
    q_hook_product_95,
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


def _frobenius_rank(lam: tuple[int, ...]) -> int:
    return sum(1 for i, part in enumerate(lam) if part > i)


def _removable_corners(lam: tuple[int, ...]) -> int:
    return sum(1 for i in range(len(lam)) if i == len(lam) - 1 or lam[i] > lam[i + 1])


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
    variants = ("V1_rank", "V2_inv_hook", "V3_corners")

    rows = []
    for variant in variants:
        for name, Z, N in atoms:
            A = Z + N
            n_strands = 3 * A
            word = atomic_braid_word(Z, N, include_inter=True)
            perm = permutation_from_braid_word(word, n_strands)
            cyc = cycle_type_of_permutation(perm)
            nfac = q_fact_95(n_strands, q0)
            sc_parts = all_self_conjugate_partitions(n_strands)

            total = mp.mpf(0)
            for lam_list in sc_parts:
                lam = tuple(lam_list)
                if content_sum(lam) != 0:
                    continue
                chi = int(mn_character(lam, cyc))
                if chi == 0:
                    continue
                dq = q_dim_95(lam, q0)
                w = (dq * dq) / nfac
                if variant == "V1_rank":
                    mult = mp.mpf(_frobenius_rank(lam))
                elif variant == "V2_inv_hook":
                    mult = mp.mpf(1) / q_hook_product_95(lam, q0)
                else:
                    mult = mp.mpf(_removable_corners(lam))
                total += w * mult * mp.mpf(chi)

            rows.append({
                "Z": Z,
                "N": N,
                "A": A,
                "variant": variant,
                "total": fmt85(total),
                "abs_total": fmt85(mp.fabs(total)),
                "atom": name,
                "binding_per_nucleon_AME": ame_ba_mev_str(Z, N),
            })

    out_path = AUDITS_DIR / "2026-05-02-w-lambda-level1-bb.witness.json"
    payload = {
        "computation": "volume-shell-w-lambda-level1-bb-probe",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "q0": fmt85(q0),
        "ansatz_summary": (
            "w_λ^(1)_BB = w_λ^(0) · M(λ) · δ(c(λ)=0); three M(λ) variants:\n"
            "  V1 = Frobenius rank,  V2 = 1/H_q(λ),  V3 = #removable corners.\n"
            "Each tests breaking the magic-atom MN character cancellation."
        ),
        "atoms": rows,
        "interpretation": (
            "Path (b) BB-grade multipliers on self-conjugate Plancherel weights evaluated "
            "in 85-dps mpmath across V1 (Frobenius rank), V2 (inverse q-hook product), and "
            "V3 (removable corner count): confirms character-level magic-shell vanishing "
            "persists whenever χ^λ_MN(σ_atom) = 0 on every self-conjugate partition."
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
