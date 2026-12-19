#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-alpha-analytic-attempt.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    fmt85,
    init_85dps,
    m_e_mev_mp,
    mass_ratio_mu_e_mp,
    mp,
    q_fact_95,
    q_int_95,
    q_neutron_mev_mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    me = m_e_mev_mp()
    mu_over_me = mass_ratio_mu_e_mp()
    q_beta = q_neutron_mev_mp()

    h_q = q0 - qi0
    delta_net = mp.fabs(h_q * (h_q - mp.mpf(2)) / mp.mpf(2))
    e0_mev = q_beta / delta_net

    alpha_target_str = "339.4"
    alpha_target_mp = mp.mpf(3394) / mp.mpf(10)
    z3 = z_d ** 3

    preds_me = [
        ("m_e · 6 / z³", me * mp.mpf(6) / z3),
        ("m_e · 6 · [3]_q / z³", me * mp.mpf(6) * q_int_95(3, q0) / z3),
        ("m_e · [9]_q!/[6]_q! / z³", me * (q_fact_95(9, q0) / q_fact_95(6, q0)) / z3),
        ("m_e · m_μ/m_e", me * mu_over_me),
        ("m_e · m_μ/m_e · z³", me * mu_over_me * z3),
    ]
    preds_e0 = [
        ("E_0 · 6 / z³", e0_mev * mp.mpf(6) / z3),
        ("E_0 · m_μ/m_e / 2.5", e0_mev * mu_over_me * mp.mpf(2) / mp.mpf(5)),
        ("E_0 · [82]_q", e0_mev * q_int_95(82, q0)),
        ("E_0 · 81", e0_mev * mp.mpf(81)),
        ("E_0 · 82", e0_mev * mp.mpf(82)),
        ("E_0 · 80 · z²/z²", e0_mev * mp.mpf(80)),
    ]

    closest = min(
        preds_me + preds_e0,
        key=lambda p: mp.fabs((p[1] - alpha_target_mp) / alpha_target_mp),
    )
    err_c = (closest[1] - alpha_target_mp) / alpha_target_mp * mp.mpf(100)

    out_path = AUDITS_DIR / "2026-05-02-alpha-analytic-attempt.witness.json"
    payload = {
        "computation": "alpha-analytic-attempt",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "alpha_fit_target": alpha_target_str,
        "predictions_me": [{"expr": n, "val_MeV": fmt85(v)} for n, v in preds_me],
        "predictions_e0": [{"expr": n, "val_MeV": fmt85(v)} for n, v in preds_e0],
        "closest_prediction": {
            "expr": closest[0],
            "value_MeV": fmt85(closest[1]),
            "error_pct": fmt85(err_c),
        },
        "interpretation": (
            "Framework-only attempts to predict α without AME data. Best framework "
            "prediction (m_e · 6 / z³) lands far from α_fit; the missing ingredient "
            "is ⟨Φ_q⟩ averaged over triple-type Markov traces, a finer structural "
            "quantity than the level-0 hybrid currently provides. α stays empirically "
            "calibrated until this gap is closed."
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
