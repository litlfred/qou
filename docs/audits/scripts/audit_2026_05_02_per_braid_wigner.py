#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 85-dps mpmath Hoefsmit audit producer at q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-per-braid-wigner.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    BlockCacheMP,
    C,
    ame_atomic_mass_mev_mp,
    fmt85,
    init_85dps,
    m_e_mev_mp,
    mp,
    per_braid_mass_hybrid_95,
    q_int_95,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    me = m_e_mev_mp()
    block_cache = BlockCacheMP(q0, q0 - qi0)
    sub_q1_cache = {}
    pair_qh_cache = {}
    desc_qh_cache = {}

    q2 = q_int_95(2, q0)
    q3 = q_int_95(3, q0)
    q4 = q_int_95(4, q0)

    wigner_unit = me * q3 * (q2 ** 2)
    asym_unit = me * q4 * q2
    pairing_unit = me * q2

    atoms = [
        ("D", 1, 1),
        ("3He", 2, 1),
        ("3H", 1, 2),
        ("4He", 2, 2),
        ("6Li", 3, 3),
        ("7Li", 3, 4),
        ("9Be", 4, 5),
        ("12C", 6, 6),
        ("16O", 8, 8),
        ("40Ca", 20, 20),
    ]

    rows = []
    bare_list: list[mp.mpf] = []
    w_list: list[mp.mpf] = []
    wa_list: list[mp.mpf] = []
    full_list: list[mp.mpf] = []

    for name, Z, N in atoms:
        A = Z + N
        out = per_braid_mass_hybrid_95(
            Z, N, q0, qi0, z_d, block_cache, sub_q1_cache, pair_qh_cache, desc_qh_cache
        )
        pred = out["total"]
        ame_mp = ame_atomic_mass_mev_mp(Z, N)

        cal_bare = (ame_mp / pred) / me
        bare_list.append(cal_bare)

        dw = -wigner_unit * mp.mpf(min(Z, N)) / mp.mpf(A) if (A >= 2 and Z >= 1 and N >= 1) else mp.mpf(0)
        pred_w = pred + dw / me
        cal_w = (ame_mp / pred_w) / me
        w_list.append(cal_w)

        da = asym_unit * mp.mpf((N - Z) ** 2) / mp.mpf(A)
        pred_wa = pred_w + da / me
        cal_wa = (ame_mp / pred_wa) / me
        wa_list.append(cal_wa)

        if Z % 2 == 0 and N % 2 == 0:
            dp = -pairing_unit / mp.sqrt(mp.mpf(A))
        elif Z % 2 == 1 and N % 2 == 1:
            dp = pairing_unit / mp.sqrt(mp.mpf(A))
        else:
            dp = mp.mpf(0)
        pred_full = pred_wa + dp / me
        cal_full = (ame_mp / pred_full) / me
        full_list.append(cal_full)

        rows.append({
            "atom": name,
            "Z": Z,
            "N": N,
            "A": A,
            "pred_hecke": fmt85(pred),
            "delta_wigner_mev": fmt85(dw) if dw != 0 else "0",
            "delta_asymmetry_mev": fmt85(da) if da != 0 else "0",
            "delta_pairing_mev": fmt85(dp) if dp != 0 else "0",
            "cal_over_me_bare": fmt85(cal_bare),
            "cal_over_me_W": fmt85(cal_w),
            "cal_over_me_WA": fmt85(cal_wa),
            "cal_over_me_full": fmt85(cal_full),
        })

    def _stats(vals: list[mp.mpf]) -> dict[str, str]:
        m_val = mp.fsum(vals) / mp.mpf(len(vals))
        s_val = (max(vals) - min(vals)) / m_val * mp.mpf(100)
        return {"mean": fmt85(m_val), "spread_pct": fmt85(s_val)}

    out_path = AUDITS_DIR / "2026-05-02-per-braid-wigner.witness.json"
    payload = {
        "audit": "Per-braid + Coulomb + Wigner asymmetry + Pairing probe",
        "generated": datetime.now(timezone.utc).isoformat(),
        "q_0": fmt85(q0),
        "m_e_mev": C.M_E_MEV_STR,
        "wigner_unit_mev": fmt85(wigner_unit),
        "pairing_unit_mev": fmt85(pairing_unit),
        "atoms": rows,
        "stats": {
            "bare": _stats(bare_list),
            "wigner": _stats(w_list),
            "wigner_asymmetry": _stats(wa_list),
            "full_W_A_P": _stats(full_list),
        },
        "interpretation": (
            "Evaluates categorical hook-product Wigner (-m_e·H_q((2,2))·min(Z,N)/A), "
            "asymmetry (m_e·H_q((3,1))·(N-Z)²/A), and pairing (±m_e·[2]_q/√A) corrections "
            "on top of the 85-dps Coulomb-aware per-braid hybrid tower."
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
