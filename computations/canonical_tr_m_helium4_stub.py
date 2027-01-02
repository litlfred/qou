#!/usr/bin/env python3
# polynomial_q_not_applicable: stub script; no compute output yet.
"""Canonical |tr_M(⁴He)| stub — SUPERSEDED 2026-09-06, no Rust kernel needed.

✅ The value this stub was a placeholder for is computed, three independent
ways agreeing to 51 digits at the proton pin:

    |tr_M(⁴He)| = 0.011237417659767421564199549374410607269662696081261

    Wenzl bridge on atom_braid_word_3A(2,2)    ~17 s   atomic_tr_m_helium4.py (C)
    markov_trace_canonical                      ~1 s   binding-canonical.witness.json
    closed_form_tau_M, bring_color_weighted   0.002 s  atomic_tr_m_helium4_canonical.py

The cost model below is wrong in both factors it names, and neither
implementation path it proposes was needed.

Under production convention D the Wenzl level is r = 2 EXACTLY, so Wenzl's row
cap annihilates every λ with three or more rows (bean `qou-fq0f`). At n = 12
that is 70 of the 77 partitions counted below, and the largest SURVIVING
dimension is 297 — not 7700, which belongs to (5,3,2,1,1), a five-row shape
whose weight is identically zero. The Σ dim² = 12! figure counts the whole
algebra; the trace lives on the two-row (Temperley–Lieb) quotient.

So the fix was not a Rust kernel with rayon parallel partitions, nor a
categorical reduction via Wenzl 1988 LR branching. It was not computing χ^λ for
terms multiplied by zero. Pure Python mpmath does it in ~17 s.

This file is imported nowhere. Kept for the record of what was believed.

──────────────────────────────────────────────────────────────────────────
ORIGINAL (superseded):

Per `atomic-tr-m-helium4.witness.json`'s `convention_status` field
and the PR #564 audit finding, the canonical |tr_M(⁴He)| value
(using `atom_braid_word_3A(2, 2)` — the 47-crossing word with 3
operator-valued interfaces pp/pn/nn at gens 2/5/8) is currently
**intractable** in pure Python mpmath at 50 dps:

  - p(12) = 77 partitions of n=12.
  - Largest f_λ at n=12 is 7700 (partition (5,3,2,1,1)); top 5
    dims are 7700, 5775, 5775, 5632, 5632.
  - Per-partition cost ≈ 47 crossings × dim² (sparse mpmath matmul)
    ≈ 47 × 5.9e7 = 2.8e9 mpf ops at the largest partition.
  - Total cost ≈ Σ 47·dim² ≈ 22·n_strands·Σ dim² with
    Σ dim² = 12! / 1 = 479001600.  Order 10¹³ mpf ops at 50 dps.
  - Wall-clock estimate (Python): ≈ 10⁴ seconds optimistically;
    bu64reus1 (PR #564) timed out at 1800 s before any partition
    completed.

This stub is the **placeholder entry point** that downstream code
(e.g. `atomic_tr_m_helium4.py`) will switch to once the canonical
compute is wired up.  Two viable implementation paths:

(a) **Rust kernel + rayon parallel partitions.**  Extend
    `pyhecke_native.chi_lambda_braid_mpfr` (already used for n≤11
    in the legacy `_deprecated/y_lambda_mpfr_witness.py`) with
    rayon parallelism over partitions and block-sparse Hoefsmit
    MPFR matrices.  Estimated wall-clock at ≈ 10 cores: 30–60 s.

(b) **Wenzl 1988 LR-branching reduction.**  Apply the operator-
    valued branching identity from
    `folio/meqou-foundations/braids-and-knots/
     hecke-branching-trace-decomposition.md`:

         χ^λ(β_p · I · β_p · I · β_n · I · β_n)
           = Σ_{(μ_1,μ_2,μ_3,μ_4)}
               Tr_{V_μ_1 ⊗ ... ⊗ V_μ_4}
                 ( A_branch · ⊗_k ρ_{μ_k}(β_k) )

    where the branching coefficients reduce H_12 partitions to
    products over four H_3 partitions (each p(3)=3 → 81 multi-
    indices; many vanish).  Avoids the H_12 dim-7700 wall.

Until either path lands, ⁴He mass predictions consume
`atomic-tr-m-helium4.witness.json` whose value is the disjoint-
product placeholder (flagged DEPRECATED_DISJOINT in the witness's
`convention_status` field).

NB: the LR-branching proof is already discharged in the manuscript
(it is the operator-valued Sub-lemma 2.1 from
`hecke-branching-trace-decomposition.md`).  Implementing it here
is a code-only task — no new mathematics.

Output: `canonical-tr-m-helium4.witness.json` (placeholder marker;
see `convention_status` field for the deferral state).
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from witness_base import WitnessBuilder  # noqa: E402
from lean_uniqueness_refs import lean_uniqueness_ref  # noqa: E402
from hecke_characters import standard_young_tableaux, partitions_of  # noqa: E402


def main() -> int:
    print("=" * 88)
    print("  Canonical |tr_M(⁴He)| at H_12 — placeholder stub (PR #565+)")
    print("  Status: pending Rust kernel or LR-branching reduction")
    print("=" * 88)

    # Plancherel-weight estimate of the partition-space size for n=12
    # (informational only; not the trace value).
    parts = list(partitions_of(12))
    dims = []
    for p in parts:
        syts, _, _ = standard_young_tableaux(p)
        dims.append((p, len(syts)))
    dims.sort(key=lambda t: -t[1])
    max_dim = dims[0][1]
    sum_dim_sq = sum(d ** 2 for _, d in dims)
    n_partitions = len(dims)
    print(f"\n  Partition-space scan for n=12:")
    print(f"    p(12)         = {n_partitions}")
    print(f"    max f_λ       = {max_dim}  (λ = {dims[0][0]})")
    print(f"    Σ dim²        = {sum_dim_sq}  (= 12! by Plancherel)")
    print(f"    top-5 dims    = {[d for _, d in dims[:5]]}")

    payload = {
        "computation": "canonical-tr-m-helium4",
        "convention_status": (
            "PENDING_RUST_OR_LR_BRANCHING — canonical |tr_M(⁴He)| "
            "at H_12 via the Wenzl-bridge `Σ_λ y_λ χ^λ` over the 47-"
            "crossing canonical word `atom_braid_word_3A(2, 2)` is "
            "intractable in pure Python mpmath at 50 dps "
            f"(p(12)={n_partitions}, max f_λ={max_dim}). Two viable "
            "implementation paths documented in the script docstring:"
            " (a) extend the Rust kernel `pyhecke_native.chi_lambda_"
            "braid_mpfr` with rayon parallel partitions; (b) apply "
            "the Wenzl 1988 LR-branching reduction from `hecke-"
            "branching-trace-decomposition.md` to decompose H_12 "
            "into four H_3 sub-products (avoiding the dim-7700 wall)."
        ),
        "auditOnly": "AUDIT-DEEP-2026-05.md",
        "description": (
            "Placeholder marker for the canonical |tr_M(⁴He)| compute. "
            "The disjoint-product placeholder in atomic-tr-m-helium4."
            "witness.json (DEPRECATED_DISJOINT) is the current "
            "fallback. Replacing it requires either a Rust-kernel "
            "implementation (path a) or the LR-branching reduction "
            "(path b) described in the script docstring."
        ),
        "data": {
            "n_strands": 12,
            "n_partitions": n_partitions,
            "max_dim_lambda": max_dim,
            "max_dim_partition": list(dims[0][0]),
            "sum_dim_squared": sum_dim_sq,
            "top5_dims": [d for _, d in dims[:5]],
            "top5_partitions": [list(p) for p, _ in dims[:5]],
            "estimated_python_mpf_ops": "~2e13",
            "estimated_python_wallclock_seconds": ">10000 (intractable)",
            "implementation_paths": [
                "rust_kernel_pyhecke_native_with_rayon",
                "lr_branching_reduction_wenzl1988",
            ],
        },
        "audit_reference": (
            "AUDIT-DEEP-2026-05.md §3.3a (P4″) + "
            "hecke-branching-trace-decomposition.md (operator-valued "
            "Sub-lemma 2.1)"
        ),
        "pr": "follow-up to #564",
    }

    from _precision import set_compute_dps
    set_compute_dps(70)
    out = (
        _save_silent_witness(WitnessBuilder.wrap_legacy(
            "canonical-tr-m-helium4",
            payload,
            script_path=__file__,
            engine="python",
            output_dir=HERE,
        )
        .add_data("lean_uniqueness_ref", lean_uniqueness_ref("helium-4")))
    )
    print(f"\n  Wrote {out.name}")
    return 0


def _save_silent_witness(_wb):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import _check_raw_float64, atomic_write_json
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if _out_path.exists():
        try:
            _existing = _json.loads(_out_path.read_text(encoding="utf-8"))
            for _k, _v in _existing.items():
                if _k.startswith("q0") and _k not in _payload:
                    _payload[_k] = _v
        except Exception:
            pass
    _payload["q0Anchor"] = "independent"
    _payload["q0AnchorReason"] = "exact algebraic/combinatorial Hecke-Wenzl branching stub; reads no numerical q0"
    if not _payload.get("assertions"):
        _payload.pop("allPassed", None)
        _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    return atomic_write_json(_out_path, _payload)


if __name__ == "__main__":
    sys.exit(main())
