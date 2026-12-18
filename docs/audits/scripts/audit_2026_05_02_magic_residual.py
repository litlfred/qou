#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-magic-residual.witness.json (bean qou-irzg)."""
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
    pearson_r_mp,
    triple_stratum_term6_mp,
)
from enumerate_self_conjugate_partitions import (  # noqa: E402
    all_self_conjugate_partitions,
    content_sum,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402

MAGIC = (2, 8, 20, 28, 50, 82, 126)


def _shell_distance(Z: int, N: int) -> int:
    return min(abs(Z - mz) + abs(N - mn) for mz in MAGIC for mn in MAGIC)


def _parity_class(Z: int, N: int) -> int:
    pz, pn = Z % 2, N % 2
    if pz == 0 and pn == 0:
        return 1
    if pz == 1 and pn == 1:
        return -1
    return 0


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
    valid_records = []
    xs_norm: list[mp.mpf] = []
    ys_ba: list[mp.mpf] = []
    for name, Z, N in atoms:
        info = triple_stratum_term6_mp(Z, N, q0, qi0, z_d, sub_cache)
        A = Z + N
        t6_mp = info["term6_mp"]
        if A < 3 or t6_mp == 0:
            continue
        ba_mp = ame_ba_mev_mp(Z, N)
        norm_mp = t6_mp / (mp.mpf(A) ** 3)
        xs_norm.append(norm_mp)
        ys_ba.append(ba_mp)
        valid_records.append((name, Z, N, A, t6_mp, norm_mp, ba_mp, ame_ba_mev_str(Z, N)))

    ols = ols_fit_mp(xs_norm, ys_ba)
    slope = ols["slope"]
    intercept = ols["intercept"]

    rows = []
    resids_mp: list[mp.mpf] = []
    var_series: dict[str, list[mp.mpf]] = {
        "abs_NZ": [],
        "n_self_conj": [],
        "n_kappa_0": [],
        "shell_distance": [],
        "parity_class": [],
    }
    for name, Z, N, A, t6_mp, norm_mp, ba_mp, ba_str in valid_records:
        pred = slope * norm_mp + intercept
        resid = ba_mp - pred
        sc_parts = all_self_conjugate_partitions(3 * A)
        n_sc = len(sc_parts)
        n_k0 = sum(1 for lam in sc_parts if content_sum(lam) == 0)
        sd = _shell_distance(Z, N)
        pc = _parity_class(Z, N)
        abs_nz = abs(N - Z)

        resids_mp.append(resid)
        var_series["abs_NZ"].append(mp.mpf(abs_nz))
        var_series["n_self_conj"].append(mp.mpf(n_sc))
        var_series["n_kappa_0"].append(mp.mpf(n_k0))
        var_series["shell_distance"].append(mp.mpf(sd))
        var_series["parity_class"].append(mp.mpf(pc))

        rows.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": A,
            "B_over_A": ba_str,
            "predicted": fmt85(pred),
            "residual": fmt85(resid),
            "abs_NZ": int(abs_nz),
            "n_self_conj": int(n_sc),
            "n_kappa_0": int(n_k0),
            "shell_distance": int(sd),
            "parity_class": int(pc),
            "Term6": fmt85(t6_mp),
        })

    correlations = {
        var: (fmt85(pearson_r_mp(vals, resids_mp)) if len(set(vals)) > 1 else None)
        for var, vals in var_series.items()
    }

    out_path = AUDITS_DIR / "2026-05-02-magic-residual.witness.json"
    payload = {
        "computation": "magic-residual-probe",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "fit_used": {
            "slope": fmt85(slope),
            "intercept": fmt85(intercept),
            "form": "B/A = slope · (Term6/A³) + intercept",
        },
        "atoms": rows,
        "correlations": correlations,
        "interpretation": (
            "Extracts per-atom residuals from the 85-dps mpmath Term6/A³ OLS fit against "
            "single-source AME2020 B/A and correlates against structural shell, self-conjugate "
            "partition, asymmetry, and parity indicators."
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
