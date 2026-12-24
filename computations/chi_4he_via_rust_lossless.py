#!/usr/bin/env python3
"""Lossless ⁴He per-λ χ at q₀ via the Rust `chi_q_via_gp` path.

EXPLORATORY/data. Owner directive next-step 3: generate the ⁴He matrix-M χ
cache LOSSLESS (all 77 partitions of S₁₂). The pure-Python matrix-M producer
(`chi_at_q0_via_matrix_m_mpfr.py`) builds the full dim×dim seminormal per
partition — infeasible for n=12 (dims into the hundreds–thousands) in pure
mpmath. The canonical Rust `pyhecke_native.chi_q_via_gp` returns the exact
integer Laurent character per λ in ~20 ms, independent of dim V_λ — so the full
⁴He cache is ~2 s.

The matrix-M backend was verified to MATCH `chi_q_via_gp` to the 50-dps floor
(18/18 partitions D/T/³He/⁴He; PR #2062 §8), so this Rust producer yields the
SAME values the matrix-M producer would — just fast and lossless (no max_dim
cap, no skipped-max-dim placeholders). Output format mirrors the matrix-M cache
so the active-set consumers swap in transparently.

Convention: sign-only crossings (chi_q_via_gp) — matches the D/T/³He lossless
matrix-M caches (#2089). NOT the averaged-crossing binding trace.

Output: chi-helium-4-h12-at-q0-50dps-matrix-m.witness.json
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "substrate"))

from q_parameter import Q_50_DIGIT_STR, q_at  # noqa: E402
from y_lambda_su_n import y_lambda_su_n  # noqa: E402
from per_irrep_pole_atom import parts_of  # noqa: E402
from derived_chi_catalogue_matrix_m import (  # noqa: E402
    ISOSPIN_DEGENERACY_NOTE,
    _word_for_braid_word_3a,
)
from chi_via_rust_lossless import PN_SPLIT_NOTE  # noqa: E402
from derived_chi_catalogue_matrix_m_mpfr import chi_rust_at_q_mpf_batch  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from lean_uniqueness_refs import lean_uniqueness_ref  # noqa: E402
import _path_bridge  # noqa: F401, E402 — flat-namespace bridge
from _precision import set_compute_dps, fmt  # noqa: E402


def main() -> int:
    set_compute_dps()
    dps = 80
    mp.mp.dps = max(mp.mp.dps, dps + 10)
    Z, N = 2, 2
    n = 3 * (Z + N)          # 12
    atom = "helium-4"
    t0 = time.time()
    q = q_at(dps + 10)
    q_dps_str = mp.nstr(q, dps + 2)

    n_strands, word = _word_for_braid_word_3a(Z, N)
    assert n_strands == n
    # Convention D (Wenzl level r = 2) vanishes identically on >2-row shapes
    # (QOU.MassTheory.TwoRowCapDerived.traceSum_eq_twoRow_of_wenzl), while the
    # lossless 77-partition cache must still emit `chi_lambda` for all 77
    # partitions of S_12 (`n_partitions == n_partitions_total == 77`).
    y_table = {tuple(k): v for k, v in y_lambda_su_n(n, q, 2).items()}
    shapes = list(parts_of(n))

    per_partition = []
    running = mp.mpf(0)
    print(f"⁴He n={n}: {len(shapes)} partitions via Rust chi_q_via_gp ({dps} dps, proton pin)", flush=True)
    # One Geck–Pfeiffer reduction for all 77 shapes (bean qou-mtx9): the
    # values are identical to the per-shape call, 466 s → 6.6 s.
    t1 = time.time()
    chis = chi_rust_at_q_mpf_batch([tuple(s) for s in shapes], n_strands, word, q)
    batch_sec = (time.time() - t1) / max(len(shapes), 1)
    for i, (shape, chi) in enumerate(zip(shapes, chis)):
        shape_t = tuple(shape)
        y_lam = mp.mpf(0) if len(shape_t) > 2 else y_table.get(shape_t, mp.mpf(0))
        contrib = y_lam * chi
        running += contrib
        per_partition.append({
            "partition": list(shape_t),
            "y_lambda": "0" if y_lam == 0 else mp.nstr(y_lam, dps),
            "chi_lambda": mp.nstr(chi, dps),
            "contribution": "0" if contrib == 0 else mp.nstr(contrib, dps),
            # wall clock, not a measurement — string keeps raw float64 out
            # of the witness and stops per-run jitter rewriting the file
            "compute_time_sec": f"{batch_sec:.4f}",  # batch wall / 77
        })
        if (i + 1) % 15 == 0:
            print(f"   [{i+1}/{len(shapes)}] {time.time()-t0:.1f}s", flush=True)

    elapsed = time.time() - t0
    payload = {
        "computation": f"chi-{atom}-h{n}-at-q0-50dps-matrix-m",
        "description": (
            f"Lossless per-λ χ^λ(β_atomic({Z},{N}))=⁴He at q_0 (proton pin), {dps} dps, ALL "
            f"{len(per_partition)} partitions of S_{n} via the canonical Rust "
            f"chi_q_via_gp path (sign-only crossings; matches the matrix-M "
            f"backend, PR #2062 §8). No max_dim cap — "
            f"infeasible partitions for pure-Python matrix-M computed in ms "
            f"by Rust, independent of dim V_λ."
        ),
        "producer": "rust-chi-q-via-gp-lossless",
        "convention": "sign-only-crossings",
        "pn_split_carried": False,
        "pn_split_note": PN_SPLIT_NOTE,
        "isospinDegeneracyNote": ISOSPIN_DEGENERACY_NOTE,
        # Hand-rolled payload: the q0_anchor_manifest entry cannot reach it
        # (only WitnessBuilder.build() reads the manifest), so declare the pin.
        "q0Anchor": "proton",
        "q0Value": Q_50_DIGIT_STR,
        "q_0_50dps": Q_50_DIGIT_STR,
        "q_0_dps_str": q_dps_str,
        "dps": dps,
        "n_strands": n,
        "atom": atom,
        "Z": Z, "N": N,
        "n_partitions": len(per_partition),
        "n_partitions_total": len(shapes),
        "max_dim": None,
        "n_skipped_max_dim": 0,
        "tr_M_partial": False,
        "partial": False,
        "compute_time_sec": f"{elapsed:.2f}",
        "tr_M_at_q0": mp.nstr(running, dps),
        "weight_family": "markov_y_lambda_convention_D",
        "by_partition": per_partition,
    }
    out = HERE / f"chi-{atom}-h{n}-at-q0-50dps-matrix-m.witness.json"
    from _witness_owner import check_witness_owner  # noqa: E402
    check_witness_owner(out, __file__)  # bean qou-s5ik
    WitnessBuilder.stamp_staleness_metadata(
        payload, script_path=__file__, engine="mpmath+rust"
    )
    payload["q0Anchor"] = "proton"
    payload["q0Value"] = Q_50_DIGIT_STR
    atomic_write_json(out, payload, indent=2, ensure_ascii=False)

    wb = WitnessBuilder("chi-at-q0-rust-lossless-helium-4", engine="mpmath",
                        start_time=t0)
    wb.set_description(
        f"Lossless ⁴He per-λ χ at q_0 (proton pin, {dps} dps) via Rust chi_q_via_gp "
        "(all 77 partitions, no max_dim cap). Completes the lossless matrix-M "
        "active-set inputs for A≤4. Sign-only convention; matches the matrix-M backend."
    )
    wb.add_parameter("q_0", fmt(q, dps=dps))
    wb.add_parameter("dps", dps)
    wb.add_data("atom", atom)
    wb.add_data("n_strands", n)
    wb.add_data("n_partitions", len(per_partition))
    wb.add_data("tr_M_at_q0", fmt(running, dps=dps))
    wb.add_data("cache_path", str(out))
    wb.add_data("lean_uniqueness_ref", lean_uniqueness_ref("helium-4"))
    wb.add_assertion(
        "all_77_partitions_present",
        computed=str(len(per_partition)),
        expected="77",
        tolerance="0",
        source="p(12) = 77 partitions of S_12 evaluated losslessly via chi_q_via_gp",
    )
    wb.save()

    print(f"\n⁴He LOSSLESS: {len(per_partition)} partitions, "
          f"tr_M(q0)={mp.nstr(running,16)}, {elapsed:.1f}s")
    print(f"Cache: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
