#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-01-per-braid-tower.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    OUT_DPS,
    fmt85,
    h3_per_generator_channels_95,
    init_85dps,
    markov_trace_mpmath,
    mp,
    phi_q_95,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    atoms = [
        ("D", 1, 1),
        ("3He", 2, 1),
        ("3H_tritium", 1, 2),
        ("4He", 2, 2),
    ]

    tr_p_base = mp.fabs(markov_trace_mpmath(1, 0, q_val=q0, precision=OUT_DPS, include_inter=False)[0])
    tr_n_base = mp.fabs(markov_trace_mpmath(0, 1, q_val=q0, precision=OUT_DPS, include_inter=False)[0])
    tr_pp_base = mp.fabs(markov_trace_mpmath(2, 0, q_val=q0, precision=OUT_DPS, include_inter=True)[0])
    tr_nn_base = mp.fabs(markov_trace_mpmath(0, 2, q_val=q0, precision=OUT_DPS, include_inter=True)[0])
    tr_pn_base = mp.fabs(markov_trace_mpmath(1, 1, q_val=q0, precision=OUT_DPS, include_inter=True)[0])

    results = []
    desc_by_name: dict[str, mp.mpf] = {}
    all_conv = True
    for name, Z, N in atoms:
        A = Z + N
        desc = mp.fabs(markov_trace_mpmath(Z, N, q_val=q0, precision=OUT_DPS, include_inter=True)[0])
        desc_by_name[name] = desc

        tr_p = tr_p_base if Z > 0 else mp.mpf(0)
        tr_n = tr_n_base if N > 0 else mp.mpf(0)
        tr_pp = tr_pp_base if Z >= 2 else mp.mpf(0)
        tr_nn = tr_nn_base if N >= 2 else mp.mpf(0)
        tr_pn = tr_pn_base if (Z >= 1 and N >= 1) else mp.mpf(0)

        single = mp.mpf(0)
        if Z > 0 and tr_p > 0:
            single += mp.mpf(Z) * phi_q_95(tr_p, q0, qi0)
        if N > 0 and tr_n > 0:
            single += mp.mpf(N) * phi_q_95(tr_n, q0, qi0)

        n_pp = Z * (Z - 1) // 2
        n_nn = N * (N - 1) // 2
        n_pn = Z * N
        cross = mp.mpf(0)
        if n_pp > 0 and tr_pp > 0:
            cross += mp.mpf(n_pp) * phi_q_95(tr_pp, q0, qi0)
        if n_nn > 0 and tr_nn > 0:
            cross += mp.mpf(n_nn) * phi_q_95(tr_nn, q0, qi0)
        if n_pn > 0 and tr_pn > 0:
            cross += mp.mpf(n_pn) * phi_q_95(tr_pn, q0, qi0)
        cross *= z_d * z_d

        total = desc + single + cross
        h3_tot = h3_per_generator_channels_95(Z, N, q0, qi0, z_d, include_inter=True)["total"]

        sub_max = max(tr_p, tr_n, tr_pp, tr_nn, tr_pn)
        conv_ok = bool(sub_max < q0)
        all_conv = all_conv and conv_ok

        results.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": A,
            "descended": fmt85(desc),
            "single_tower": fmt85(single),
            "cross_tower": fmt85(cross),
            "total_per_braid": fmt85(total),
            "h3_per_generator_total": fmt85(h3_tot),
            "level_1_traces": {
                "proton": fmt85(tr_p) if tr_p != 0 else "0",
                "neutron": fmt85(tr_n) if tr_n != 0 else "0",
            },
            "level_2_traces": {
                "pp_pair": fmt85(tr_pp) if tr_pp != 0 else "0",
                "nn_pair": fmt85(tr_nn) if tr_nn != 0 else "0",
                "pn_pair": fmt85(tr_pn) if tr_pn != 0 else "0",
            },
            "level_2_multiplicities": {
                "n_pp": int(n_pp),
                "n_nn": int(n_nn),
                "n_pn": int(n_pn),
            },
            "phi_q_convergence_ok": conv_ok,
            "max_sub_braid_trace": fmt85(sub_max),
        })

    iso_eq = bool(desc_by_name["3He"] == desc_by_name["3H_tritium"])
    assertions = [
        {
            "name": "phi_q_convergence_ok_for_all_atoms",
            "computed": 1 if all_conv else 0,
            "expected": 1,
            "passed": bool(all_conv),
            "tolerance": 0,
            "source": "framework convergence claim per atom",
        },
        {
            "name": "n_atoms_tested",
            "computed": len(results),
            "expected": 4,
            "passed": len(results) == 4,
            "tolerance": 0,
            "source": "self-witness: number of atoms in this tower probe",
        },
        {
            "name": "isospin_T_3He_descended_equal",
            "computed": 1 if iso_eq else 0,
            "expected": 1,
            "passed": iso_eq,
            "tolerance": 0,
            "source": "isospin-symmetry expectation T == 3He at q=1 MN descended level",
        },
    ]

    out_path = AUDITS_DIR / "2026-05-01-per-braid-tower.witness.json"
    payload = {
        "audit": "Per-braid mass tower (P2.2a-deeper)",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "framework": (
            "𝔪(K) = |tr_M(W)| + Σ_{ξ∈S_1} Φ_q(|tr_M(ξ)|) + z² Σ_{(ξ,ξ')∈S_2} Φ_q(|tr_M(ξ ξ')|). "
            "S_1 = per-nucleon sub-braids (A elements). S_2 = per-nucleon-pair sub-braids "
            "(A(A-1)/2 elements). Each tr_M computed via the H_{3A} Schur-Weyl path in 85-dps "
            "mpmath under convention D (z = q³/(q²+1))."
        ),
        "atoms": results,
        "interpretation": (
            "Per-braid tower replaces the per-generator V̂_i^full (3A-1 terms per atom) with "
            "per-sub-braid Markov traces (A nucleons + A(A-1)/2 pairs), ensuring |tr_M(ξ)| < q_0 "
            "and Φ_q convergence across light nuclei in 85-dps mpmath."
        ),
        "assertions": assertions,
        "allPassed": all(a["passed"] for a in assertions),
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
