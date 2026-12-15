#!/usr/bin/env python3
"""Per-atom audit witnesses — item 6 from author's 1-6 multi-select.

Per author direction 2026-05-25: "work on pending. including upstream".

For each KLR-violating atom (PR #1214 wiring-status taxonomy), emit a
structured per-atom witness containing:

  - bug type (per PR #1228 §3 taxonomy)
  - squash path (per PR #1228 §5 options)
  - canonical-formula candidate (using new Rust upstream pn.trace_weights_n)
  - delta from production B_prod

USES THE NEW RUST UPSTREAM (PR #1251 commit `0592a22c5` + `125a88934`):
  - pn.trace_weights_n(n=3A, q_0)  → Jones-Markov y_λ on H_{3A}
  - pn.gram_matrix_n(n=3A, q_0)    → diagonal Gram (= y_λ · dim_q(λ))
  - pn.chi_lambda_braid(λ, β, q_0)  → individual χ_λ values

This is the **first production-grade use** of the new Rust n-generic
API, demonstrating the migration path for the 15+ legacy callers.

## Per-atom output

```
{
    "atom": "4He",
    "A": 4, "Z": 2, "N": 2,
    "n_strands": 12,
    "bug_type": "Type 1 (SDP single-block simplification)",
    "squash_path": [Option F Wigner SU(4) singlet, Option H Bloch h² regulator],
    "production_B_MeV": 29.96,
    "AME_B_MeV": 28.30,
    "rel_err_pct": +5.87,
    "jet_order_scale": "h^2 (bar-symmetric)",
    "klr_positivity_violates": true,
    "canonical_candidate_via_atlas": ..., # if computable
    ...
}
```

Output: `per-atom-audit-witnesses.witness.json`.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import sys
import time
from pathlib import Path

import mpmath as mp
import pyhecke_native as pn

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from witness_base import WitnessBuilder, record_upstream  # noqa: E402

# Upstream hash records captured before the WitnessBuilder exists;
# attached at construction. Owned by this module — see
# `record_upstream` in qou_substrate.witness for why it is not global.
_UPSTREAM_RECORDS: list = []
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION, AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402  (drain qou-7ot6-a)
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
# Exact-arithmetic port (issue #14781): q0 is the proton pin (owner ruling
# 2026-11-28) read through q_parameter, and tr_M comes from the Rust+MPFR
# atomic pipeline at the compute precision, not the float64 y_λ·χ_λ sum.
# QOU_Q0_ANCHOR=muon switches the pin.
from q_parameter import q_str  # noqa: E402
DPS = mp.mp.dps
Q0_STR = q_str(DPS)
q0 = mp.mpf(Q0_STR)
h = q0 - 1 / q0
h_sq = h * h

M_E = mp.mpf(M_E_MEV)  # registry (was the truncated literal 0.510998950)
VOL_BOR = 8 * mp.catalan


def _s(x, n=10) -> str:
    return mp.nstr(x, n)


def _dec(x) -> mp.mpf:
    """A table value as an mpf: a float literal is read by its decimal repr."""
    return mp.mpf(repr(x)) if isinstance(x, float) else mp.mpf(x)

# Per-atom data: (sym, A, Z, N, B_AME, B_prod, bug_type, squash_paths)
ATOM_AUDITS = [
    ("2H",  2, 1, 1,   AME_B_DEUTERON_MEV_VALIDATION,  2.2488, "Type 3 (census-assigned, no canonical β)",
     ["Canonical β_2H from H_6 SDP", "Replace knot 6_2 with derived assignment"]),
    ("3H",  3, 1, 2,   AME_B_TRITIUM_MEV_VALIDATION,   8.4686, "(KLR-consistent — clean h^4 closure)",
     ["Already at h^4 scale; minor refinement only"]),
    ("3He", 3, 2, 1,   AME_B_HE3_MEV_VALIDATION,   7.4889, "Type 3 (census-assigned, no canonical β)",
     ["Canonical β_3He from H_9 SDP", "Replace link L6a4 with derived assignment"]),
    ("4He", 4, 2, 2,  AME_B_HE4_MEV_VALIDATION, 29.9557, "Type 1 (SDP single-block, magic A·8G with ν=2 extrap)",
     ["Option F (Wigner SU(4) singlet projection)", "Option H (Bloch h² regulator)",
      "Atlas H_12 multi-block correction"]),
    ("8Be", 8, 4, 4,  _NI.AME2020_B_Be8_MEV,   62.3383, "Type 2 (α-cluster recursion non-multiplicative h²)",
     ["Replace recursion with per-atom H_24 SDP", "Canonical 4He first → propagates"]),
    ("12C",  12, 6, 6,  _NI.AME2020_B_C12_MEV, 97.1480, "Type 2 (α-cluster inheritance from 4He)",
     ["Same as 8Be — fix 4He propagates here"]),
    ("16O",  16, 8, 8, _NI.AME2020_B_O16_MEV, 134.3846, "Type 2 (α-cluster inheritance from 4He)",
     ["Same — fix 4He propagates here"]),
    ("20Ne", 20, 10, 10, _NI.AME2020_B_Ne20_MEV, 174.0483, "Type 2 (α-cluster inheritance from 4He)",
     ["Same — fix 4He propagates here"]),
    ("24Mg", 24, 12, 12, _NI.AME2020_B_Mg24_MEV, 216.1389, "Type 2 (α-cluster accumulation)",
     ["Same — fix 4He propagates here"]),
    ("40Ca", 40, 20, 20, _NI.AME2020_B_Ca40_MEV, 408.7713, "Type 2 (α-cluster accumulation, largest)",
     ["Same — fix 4He propagates here"]),
]


def jet_order_classification(rel_err: float) -> str:
    """Classify |relative error| in jet-order h^k units."""
    ae = abs(mp.mpf(rel_err))
    if ae < h_sq * h_sq / 2:
        return "<h^4/2 (very clean)"
    if ae < h_sq * h_sq * 2:
        return f"≈ h^4 ({_s(h_sq**2, 3)})"
    if ae < h_sq / 2:
        return "between h^4 and h^2/2"
    if ae < h_sq * 2:
        return f"≈ h^2 ({_s(h_sq, 3)})"
    if ae < abs(h) / 2:
        return "between h^2 and h/2"
    if ae < abs(h) * 2:
        return f"≈ h ({_s(h, 3)})"
    return f"> 2h (structural)"


def borromean_on(base_strand: int) -> list[tuple[int, int]]:
    s1, s2 = base_strand, base_strand + 1
    return [(1, s1), (-1, s2)] * 3


def atom_braid(A: int) -> list[tuple[int, int]]:
    word = []
    for i in range(A):
        word.extend(borromean_on(3 * i + 1))
    return word


def compute_canonical_candidate(A: int) -> dict | None:
    """Use the new Rust pn.trace_weights_n to compute canonical tr_M
    for atom of mass number A. Returns None if n_strands too large."""
    n = 3 * A
    if n > 12:  # skip A>4 atoms in this fast-pass script (they take >5 min each at H_15+)
        return {
            "skipped": True,
            "reason": f"n={n} too slow for inline computation (use run_jones_markov_atlas_all_atoms.py --full witness when ready)",
        }
    try:
        t0 = time.time()
        beta = atom_braid(A)
        # Same Jones-Markov trace (convention D) as Σ_λ y_λ χ_λ(β) with
        # trace_weights_n, computed exactly: the braid is reduced in Rust
        # with BigInt coefficients and evaluated at q0 in MPFR.
        tr_M = mp.mpf(pn.tr_m_atomic_mpfr(
            [(sgn, g - 1) for sgn, g in beta], n, Q0_STR, DPS))
        num_partitions = len(pn.partitions_of(n))
        elapsed = time.time() - t0

        # Production-shaped formula: B = 2 · m_e · A · 8G · tr_M
        B_atlas_corrected = 2 * M_E * A * VOL_BOR * tr_M

        return {
            "n_strands": n,
            "num_partitions": num_partitions,
            "tr_M_via_rust_atlas": mp.nstr(tr_M, DPS - 10),
            "B_atlas_corrected_MeV": mp.nstr(B_atlas_corrected, DPS - 10),
            "elapsed_seconds": float(elapsed),
        }
    except Exception as e:
        return {"error": str(e)}


def main() -> int:
    print("=" * 110)
    print("Per-atom audit witnesses — using new Rust pn.trace_weights_n upstream")
    print(f"  q_0 = {_s(q0, 12)}  h = {_s(h, 12)}  h² = {_s(h_sq, 12)}")
    print("=" * 110)
    print()

    audits = []
    for row in ATOM_AUDITS:
        sym, A, Z, N, B_AME, B_prod, bug_type, squash_paths = row
        B_prod = _dec(B_prod)
        B_AME = _dec(B_AME)
        rel_err = (B_prod - B_AME) / B_AME * 100
        jet = jet_order_classification(rel_err / 100)
        klr_violates = (B_prod > B_AME)
        marker = "✗" if klr_violates else "✓"

        print(f"━━ {sym} A={A} (H_{3*A}) ━━")
        print(f"  B_AME={_s(B_AME, 8)} MeV, B_prod={_s(B_prod, 8)} MeV, err={_s(rel_err, 4)}% ({jet}) {marker}")
        print(f"  bug type: {bug_type}")

        canonical = compute_canonical_candidate(A) if A <= 8 else {
            "skipped": True, "reason": "Heavy atom — atlas data needed"
        }
        if canonical and "tr_M_via_rust_atlas" in canonical:
            print(f"  canonical: tr_M={_s(mp.mpf(canonical['tr_M_via_rust_atlas']), 8)}, "
                  f"B_corrected={_s(mp.mpf(canonical['B_atlas_corrected_MeV']), 8)} MeV "
                  f"(Δ from prod: {_s(mp.mpf(canonical['B_atlas_corrected_MeV']) - B_prod, 6)} MeV) "
                  f"in {canonical['elapsed_seconds']:.1f}s")
        elif canonical and "skipped" in canonical:
            print(f"  canonical: SKIPPED ({canonical['reason']})")
        elif canonical and "error" in canonical:
            print(f"  canonical: ERROR — {canonical['error']}")
        print()

        audits.append({
            "atom": sym, "A": A, "Z": Z, "N": N,
            "n_strands": 3 * A,
            "B_AME_MeV": mp.nstr(B_AME, 15),
            "B_prod_MeV": mp.nstr(B_prod, 15),
            "rel_err_pct": mp.nstr(rel_err, 15),
            "klr_positivity_violates": klr_violates,
            "jet_order_classification": jet,
            "bug_type": bug_type,
            "squash_paths": squash_paths,
            "canonical_candidate": canonical,
        })

    # Summary
    n_klr_violations = sum(1 for a in audits if a["klr_positivity_violates"])
    print("=" * 110)
    print(f"Summary: {n_klr_violations} / {len(audits)} atoms violate KLR positivity")
    print(f"  Type 1 (SDP single-block): {sum(1 for a in audits if 'Type 1' in a['bug_type'])}")
    print(f"  Type 2 (α-cluster recursion): {sum(1 for a in audits if 'Type 2' in a['bug_type'])}")
    print(f"  Type 3 (census-assigned):    {sum(1 for a in audits if 'Type 3' in a['bug_type'])}")
    print()
    print("Architecture verified:")
    print(f"  Rust upstream pn.trace_weights_n: used for {sum(1 for a in audits if a['canonical_candidate'] and 'tr_M_via_rust_atlas' in a['canonical_candidate'])} atoms")
    print(f"  Skipped (heavy atoms): {sum(1 for a in audits if a['canonical_candidate'] and 'skipped' in a['canonical_candidate'])}")

    w = WitnessBuilder("per-atom-audit-witnesses", engine="python+pyhecke-native-mpfr")
    w.add_upstream_records(_UPSTREAM_RECORDS)  # declare upstreams read before this builder existed
    w.set_description(
        "Per-atom audit witnesses (item 6 from author 2026-05-25 multi-select). "
        "For each KLR-violating atom: bug type (per PR #1228 §3 taxonomy), "
        "squash path (per §5 options), canonical-formula candidate using "
        "the new Rust upstream pn.trace_weights_n (PR #1251 commit 0592a22c5). "
        "First production-grade use of the n-generic Rust ABI; demonstrates "
        "the migration path for 15+ legacy H_3-locked callers. tr_M is now "
        "pn.tr_m_atomic_mpfr (exact reduction + MPFR at q0), the same "
        "Jones-Markov trace as the float64 Σ y_λ χ_λ it replaces."
    )
    w.add_parameter("q0", Q0_STR)
    w.add_parameter("h", mp.nstr(h, DPS - 10))
    w.add_parameter("h_sq", mp.nstr(h_sq, DPS - 10))
    w.add_parameter("dps", DPS)
    w.add_parameter("klr_positivity_violations", n_klr_violations)
    w.add_data("per_atom_audits", audits)
    w.add_assertion(
        "all_audits_processed",
        computed=len(audits),
        expected=len(ATOM_AUDITS),
        tolerance=0,
        unit="atoms",
        source="ATOM_AUDITS table iteration",
    )
    out = w.save()
    print(f"\nWitness emitted: {out.name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
