#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-Term6-normalization.witness.json (bean qou-irzg)."""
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
    fmt85,
    init_85dps,
    mp,
    ols_fit_mp,
    triple_stratum_term6_mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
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

    sub_cache = {}
    valid_a: list[int] = []
    t6_vals: list[mp.mpf] = []
    ba_vals: list[mp.mpf] = []
    for _name, Z, N in atoms:
        info = triple_stratum_term6_mp(Z, N, q0, qi0, z_d, sub_cache)
        if info["term6_mp"] > 0:
            valid_a.append(Z + N)
            t6_vals.append(info["term6_mp"])
            ba_vals.append(ame_ba_mev_mp(Z, N))

    two_thirds = mp.mpf(2) / mp.mpf(3)
    norms: list[tuple[str, list[mp.mpf]]] = [
        ("raw_T6", list(t6_vals)),
        ("T6_over_A", [t / mp.mpf(a) for t, a in zip(t6_vals, valid_a)]),
        ("T6_over_C(A,3)", [t / mp.mpf(max(a * (a - 1) * (a - 2) // 6, 1)) for t, a in zip(t6_vals, valid_a)]),
        ("T6_over_A23", [t / mp.power(mp.mpf(a), two_thirds) for t, a in zip(t6_vals, valid_a)]),
        ("T6_over_A2", [t / (mp.mpf(a) ** 2) for t, a in zip(t6_vals, valid_a)]),
        ("T6_over_A3", [t / (mp.mpf(a) ** 3) for t, a in zip(t6_vals, valid_a)]),
    ]

    fits = []
    best_r2 = mp.mpf(-1)
    best_fit = None
    for norm_name, xs in norms:
        ols = ols_fit_mp(xs, ba_vals)
        rec = {
            "name": norm_name,
            "slope": fmt85(ols["slope"]),
            "intercept": fmt85(ols["intercept"]),
            "R": fmt85(ols["R"]),
            "R_sq": fmt85(ols["R_sq"]),
            "residual_std": fmt85(ols["residual_std"]),
            "max_abs_resid": fmt85(ols["max_abs_resid"]),
        }
        fits.append(rec)
        if ols["R_sq"] > best_r2:
            best_r2 = ols["R_sq"]
            best_fit = dict(rec)

    out_path = AUDITS_DIR / "2026-05-02-Term6-normalization.witness.json"
    payload = {
        "computation": "gs-filtration-Term6-normalization",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "normalizations": [r["name"] for r in fits],
        "fits": fits,
        "best_fit": best_fit,
        "interpretation": (
            "Tests six A-power and binomial normalizations of GS Term 6 against "
            "single-source AME2020 binding energy per nucleon in 85-dps mpmath."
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
