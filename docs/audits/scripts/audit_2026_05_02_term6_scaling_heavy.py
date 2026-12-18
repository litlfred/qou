#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-Term6-scaling-heavy.witness.json (bean qou-irzg)."""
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
    ols_fit_mp,
    triple_stratum_term6_mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402

MAGIC = (2, 8, 20, 28, 50, 82, 126)


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    panel = [
        ("D", 1, 1),
        ("3He", 2, 1),
        ("3H", 1, 2),
        ("4He", 2, 2),
        ("6Li", 3, 3),
        ("7Li", 3, 4),
        ("9Be", 4, 5),
        ("12C", 6, 6),
        ("16O", 8, 8),
        ("20Ne", 10, 10),
        ("24Mg", 12, 12),
        ("28Si", 14, 14),
        ("32S", 16, 16),
        ("40Ca", 20, 20),
        ("48Ca", 20, 28),
        ("56Ni", 28, 28),
        ("58Ni", 28, 30),
    ]

    sub_cache: dict[tuple[int, int, bool], mp.mpf] = {}
    rows = []
    fit_xs: list[mp.mpf] = []
    fit_ys: list[mp.mpf] = []
    for name, Z, N in panel:
        A = Z + N
        t6_info = triple_stratum_term6_mp(Z, N, q0, qi0, z_d, sub_cache)
        t6_mp = t6_info["term6_mp"]
        norm_mp = t6_mp / (mp.mpf(A) ** 3)
        ba_mp = ame_ba_mev_mp(Z, N)
        ba_str = ame_ba_mev_str(Z, N)
        magic_flag = 1 if (Z in MAGIC and N in MAGIC) else 0
        if norm_mp > 0:
            fit_xs.append(norm_mp)
            fit_ys.append(ba_mp)
        rows.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": A,
            "term6": fmt85(t6_mp) if t6_mp != 0 else "0",
            "term6_over_A3": fmt85(norm_mp) if norm_mp != 0 else "0",
            "binding_per_nucleon": ba_str,
            "is_magic_pair": magic_flag,
        })

    ols = ols_fit_mp(fit_xs, fit_ys)
    out_path = AUDITS_DIR / "2026-05-02-Term6-scaling-heavy.witness.json"
    payload = {
        "computation": "Term6-scaling-heavy-nuclei",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "panel_atoms": [r["atom"] for r in rows],
        "n_atoms_in_fit": len(fit_xs),
        "fit": {
            "alpha_MeV": fmt85(ols["slope"]),
            "beta_MeV": fmt85(ols["intercept"]),
            "R_sq": fmt85(ols["R_sq"]),
            "residual_std_MeV": fmt85(ols["residual_std"]),
            "max_abs_resid_MeV": fmt85(ols["max_abs_resid"]),
        },
        "atoms": rows,
        "interpretation": (
            "Tests Term6/A³ binding formula scaling beyond A=16 in 85-dps mpmath against "
            "single-source AME2020 B/A across 17 nuclides up to 58Ni (falsifying the "
            "retracted 82*E_0 pattern-match)."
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
