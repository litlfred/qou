#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-alpha-categorical-derivation.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    all_partitions_tuple,
    fmt85,
    init_85dps,
    m_e_mev_mp,
    mp,
    q_dim_95,
    q_fact_95,
    q_int_95,
)
from enumerate_self_conjugate_partitions import all_self_conjugate_partitions  # noqa: E402
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, _qi0, z_d = init_85dps()
    me = m_e_mev_mp()

    alpha_fit_str = "339.4326"
    alpha_fit_mp = mp.mpf(3394326) / mp.mpf(10000)
    fit_uncert_pct = 3

    parts_9 = all_partitions_tuple(9)
    sc_9 = [tuple(lam) for lam in all_self_conjugate_partitions(9)]
    dim_q_total = mp.fsum(q_dim_95(lam, q0) ** 2 for lam in parts_9)
    dim_q_sum = mp.fsum(q_dim_95(lam, q0) for lam in parts_9)
    sc_dim_q_total = mp.fsum(q_dim_95(lam, q0) ** 2 for lam in sc_9)
    qf9 = q_fact_95(9, q0)
    qf6 = q_fact_95(6, q0)
    qf3 = q_fact_95(3, q0)
    z3 = z_d ** 3
    z_minus_3 = mp.mpf(1) / z3

    raw_cands = [
        ("m_e · [9]_q! / [6]_q!", me * qf9 / qf6),
        ("m_e · Σ_{λ⊢9} dim_q(λ)²", me * dim_q_total),
        ("m_e · Σ_{λ⊢9} dim_q(λ)", me * dim_q_sum),
        ("m_e · Σ_{self-conj} dim_q²", me * sc_dim_q_total),
        ("m_e · [9]_q · z^{-3}", me * q_int_95(9, q0) * z_minus_3),
        ("m_e · [9]_q!/[6]_q! · z^{-3}", me * (qf9 / qf6) * z_minus_3),
        ("m_e · Σ dim_q² / [9]_q!", me * dim_q_total / qf9),
        ("m_e · [7]_q · [8]_q · [9]_q", me * q_int_95(7, q0) * q_int_95(8, q0) * q_int_95(9, q0)),
        ("m_e · [9]_q²", me * (q_int_95(9, q0) ** 2)),
        ("m_e · [9]_q! · z^3 / [3]_q!^3", me * qf9 * z3 / (qf3 ** 3)),
    ]

    scored = []
    for name, val in raw_cands:
        err = (val - alpha_fit_mp) / alpha_fit_mp * mp.mpf(100)
        scored.append((mp.fabs(err), {
            "name": name,
            "value": fmt85(val),
            "err_pct": fmt85(err),
        }))
    scored.sort(key=lambda item: item[0])
    candidates = [item[1] for item in scored]
    in_window = [item[1] for item in scored if item[0] < mp.mpf(fit_uncert_pct)]

    out_path = AUDITS_DIR / "2026-05-02-alpha-categorical-derivation.witness.json"
    payload = {
        "computation": "alpha-categorical-derivation-attempt",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "alpha_fit_MeV": alpha_fit_str,
        "fit_uncert_pct": fit_uncert_pct,
        "structural_quantities": {
            "q_fact_9": fmt85(qf9),
            "q_fact_9_over_6": fmt85(qf9 / qf6),
            "dim_q_total": fmt85(dim_q_total),
            "dim_q_sum": fmt85(dim_q_sum),
            "sc_dim_q_total": fmt85(sc_dim_q_total),
            "z_minus_3": fmt85(z_minus_3),
        },
        "candidates": candidates,
        "in_window": in_window,
        "interpretation": (
            "Candidate categorical expressions for α from H_9(q) structures in 85-dps "
            "mpmath. Search bottom-up (compute candidates from framework objects, then "
            "check vs fit) — pattern matching rather than derivation; a genuine "
            "derivation must predict α prior to any fit."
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
