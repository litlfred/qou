#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-alpha-categorical-probe.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    C,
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
    q0, qi0, _zd = init_85dps()
    me = m_e_mev_mp()
    mu_over_me = mass_ratio_mu_e_mp()
    q_beta = q_neutron_mev_mp()

    h_q = q0 - qi0
    delta_net = mp.fabs(h_q * (h_q - mp.mpf(2)) / mp.mpf(2))
    e0_mev = q_beta / delta_net
    v_bor = mp.mpf(8) * mp.catalan

    alpha_fit_str = "342.5"
    alpha_fit_mp = mp.mpf(685) / mp.mpf(2)

    q_ints = {k: q_int_95(k, q0) for k in range(2, 11)}
    raw_cands = [
        ("m_e · [3]_q · [4]_q · [5]_q · [5]_q", me * q_ints[3] * q_ints[4] * (q_ints[5] ** 2)),
        ("2 · m_e · [3]_q · [4]_q · [5]_q²", mp.mpf(2) * me * q_ints[3] * q_ints[4] * (q_ints[5] ** 2)),
        ("m_e · [3]_q · [4]_q · [5]_q · [6]_q", me * q_ints[3] * q_ints[4] * q_ints[5] * q_ints[6]),
        ("m_e · [4]_q · [5]_q · [6]_q · [7]_q", me * q_ints[4] * q_ints[5] * q_ints[6] * q_ints[7]),
        ("m_e · [3]_q² · [4]_q² · [5]_q", me * (q_ints[3] ** 2) * (q_ints[4] ** 2) * q_ints[5]),
        ("m_e · [3]_q · [4]_q · [5]_q · [6]_q · [7]_q / [2]_q", me * q_ints[3] * q_ints[4] * q_ints[5] * q_ints[6] * q_ints[7] / q_ints[2]),
        ("E_0 · 82 (Pb shell)", e0_mev * mp.mpf(82)),
        ("E_0 · 80", e0_mev * mp.mpf(80)),
        ("E_0 · [82]_q^(1/2)", e0_mev * mp.sqrt(q_int_95(82, q0))),
        ("E_0 · 4 · 20 (Z·N at 4×20)", e0_mev * mp.mpf(80)),
        ("m_e · m_μ/m_e · [3]_q", me * mu_over_me * q_ints[3]),
        ("m_e · m_μ/m_e", me * mu_over_me),
        ("m_e · m_μ/m_e · [3]_q / 2", me * mu_over_me * q_ints[3] / mp.mpf(2)),
        ("V_Bor · m_e · m_μ/m_e / [3]_q", v_bor * me * mu_over_me / q_ints[3]),
        ("V_Bor² · m_e · 2", (v_bor ** 2) * me * mp.mpf(2)),
        ("m_e · [5]_q!", me * q_fact_95(5, q0)),
        ("m_e · [4]_q! · [3]_q", me * q_fact_95(4, q0) * q_ints[3]),
        ("m_e · [4]_q! · [4]_q", me * q_fact_95(4, q0) * q_ints[4]),
        ("[7]_q · [8]_q · [9]_q (·1 MeV implicit)", q_ints[7] * q_ints[8] * q_ints[9]),
        ("[10]_q · [9]_q · [4]_q", q_ints[10] * q_ints[9] * q_ints[4]),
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

    out_path = AUDITS_DIR / "2026-05-02-alpha-categorical-probe.witness.json"
    payload = {
        "computation": "alpha-categorical-probe",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "alpha_fit_MeV": alpha_fit_str,
        "fit_uncertainty_pct": "~5-10",
        "constants": {
            "q_0": fmt85(q0),
            "m_e_MeV": C.M_E_MEV_STR,
            "m_mu_over_m_e": C.MASS_RATIO_MU_E_STR,
            "E_0_MeV": fmt85(e0_mev),
        },
        "q_integers": {f"[{k}]_q": fmt85(q_ints[k]) for k in range(2, 11)},
        "candidates": [item[1] for item in scored],
        "interpretation": (
            "Probe enumerates candidate categorical expressions in 85-dps mpmath for the "
            "7-atom OLS slope α ≈ 342.5 MeV in the Term6/A³ binding-energy formula and "
            "ranks by % error (exploratory pattern check, retracted as non-derivation)."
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
