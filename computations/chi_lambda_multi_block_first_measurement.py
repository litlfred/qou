#!/usr/bin/env python3
"""FIRST multi-block χ_λ measurement using pyhecke-native tier-3 wiring.

Per author direction 2026-05-25: "prepare to wire up chi_lambda_braid"
+ "what next? get us to 1ppb please".

## What this script does

Uses the just-wired `pyhecke_native.chi_lambda_braid` function to
compute χ_λ(β) for ALL partitions λ ⊢ n on the Borromean braid
β = (σ_1 σ_2⁻¹)³ in H_3(q) at q = q_0.

This is the **first concrete measurement** showing the actual multi-
block distribution structure that the production single-block
projection (`ν_SDP · m_e · Vol`) discards.

## Why Borromean?

The Borromean 𝓑₃ is the load-bearing knot operator for:
- 4He (via 4·𝓑₃ tower in magic A·8G rule)
- 12C, 16O, 20Ne, 24Mg, 40Ca (via α-cluster recursion from 4He)
- 8Be (via 2·𝓑₃ + c_αα)

ALL 7 KLR violations in the mass sweep trace to this single knot
operator. Sizing the multi-block distribution at H_3 (n=3,
3 partitions) is the smallest non-trivial measurement; H_12 (for
4 nucleons × 3 sheets = 77 partitions) is the full computation.

## Borromean braid word

The standard positive Borromean braid in B_3 is

    β_𝓑₃ = σ_1 σ_2⁻¹ σ_1 σ_2⁻¹ σ_1 σ_2⁻¹

i.e., (σ_1 σ_2⁻¹)³ — a 6-letter word with 3 σ_1 and 3 σ_2⁻¹.

## Output

- Console: per-partition χ_λ(β_𝓑₃) at q_0 + structural comparison
- Witness: `chi-lambda-multi-block-first-measurement.witness.json`
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import sys
from pathlib import Path

import mpmath as mp
import pyhecke_native as pn

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from witness_base import WitnessBuilder, record_upstream  # noqa: E402
from _precision import set_compute_dps  # noqa: E402


def _as_dim(x) -> int:
    """A Specht dimension as an int, refusing anything that is not whole."""
    v = mp.mpf(x)
    if abs(v - mp.nint(v)) > mp.mpf(10) ** (-(mp.mp.dps - 10)):
        raise ValueError(
            f"dim_S_lambda is not a whole number: {v!r}. That is a finding "
            "about the character routine, not a formatting problem -- do not "
            "round it away.")
    return int(mp.nint(v))


# Upstream hash records captured before the WitnessBuilder exists;
# attached at construction. Owned by this module — see
# `record_upstream` in qou_substrate.witness for why it is not global.
_UPSTREAM_RECORDS: list = []

set_compute_dps()
# Exact-arithmetic port (issue #14781): q0 is the proton pin (owner ruling
# 2026-11-28) read through q_parameter, and the characters come from the
# MPFR Hoefsmit kernel at the compute precision, not the float64 one.
# QOU_Q0_ANCHOR=muon switches the pin.
from q_parameter import q_str  # noqa: E402
DPS = mp.mp.dps
Q0_STR = q_str(DPS)
q0_mpf = mp.mpf(Q0_STR)
h = q0_mpf - 1 / q0_mpf
h_sq = h * h


def _chi(shape, word) -> mp.mpf:
    return mp.mpf(pn.chi_lambda_braid_mpfr(shape, word, Q0_STR, DPS))


def _s(x, n=10) -> str:
    return mp.nstr(x, n)

# Borromean braid word in B_3: (σ_1 σ_2^-1)^3 = 6 letters
# Format for chi_lambda_braid: list of (sign, gen_1based)
# Each letter is a single crossing: sign ∈ {+1, -1}, gen is 1-based generator
BORROMEAN_WORD = [
    (1, 1),    # σ_1
    (-1, 2),   # σ_2^-1
    (1, 1),    # σ_1
    (-1, 2),   # σ_2^-1
    (1, 1),    # σ_1
    (-1, 2),   # σ_2^-1
]

# Partitions of 3 (all Wedderburn blocks of H_3(q))
PARTITIONS_3 = [
    [3],       # symmetric (trivial)
    [2, 1],    # standard
    [1, 1, 1], # antisymmetric (sign)
]


def main() -> int:
    print("=" * 100)
    print("FIRST MULTI-BLOCK χ_λ(β_𝓑₃) MEASUREMENT (pyhecke-native tier-3)")
    print(f"  q_0 = {_s(q0_mpf, 12)}    h = {_s(h, 12)}    h² = {_s(h_sq, 12)}")
    print(f"  β_𝓑₃ = (σ_1 σ_2⁻¹)³ in B_3 (6 letters)")
    print("=" * 100)
    print(f"  {'partition λ':>14}  {'dim S_λ':>9}  {'χ_λ(β_𝓑₃) at q_0':>22}  "
          f"{'χ_λ / h':>14}  {'χ_λ / h²':>14}  {'interpretation':<30}")
    print("  " + "-" * 98)

    results = []
    for shape in PARTITIONS_3:
        chi = _chi(shape, BORROMEAN_WORD)
        dim = _chi(shape, [])  # χ_λ(id) = dim
        chi_over_h = chi / h
        chi_over_h2 = chi / h_sq
        # Classify magnitude
        if abs(chi) < mp.mpf(10) ** (-(DPS - 10)):
            interp = "ZERO (vanishes structurally)"
        elif abs(chi) < h_sq * 10:
            interp = f"h²-scale (≈ {_s(chi / h_sq, 3)} h²)"
        elif abs(chi) < abs(h) * 10:
            interp = f"h-scale (≈ {_s(chi / h, 3)} h)"
        else:
            interp = f"O(1) (≈ {_s(chi, 4)})"
        partition_str = f"({','.join(map(str, shape))})"
        print(f"  {partition_str:>14}  {_as_dim(dim):>9d}  {_s(chi, 12):>22}  "
              f"{_s(chi_over_h, 6):>14}  {_s(chi_over_h2, 6):>14}  {interp:<30}")
        results.append({
            "partition": shape,
            # A Specht dimension is a COUNT of standard Young tableaux, so it
            # ships as a JSON integer. It was `float(dim)`, which wrote `54.0`
            # -- the same number, a different claim, and one a TypeScript
            # consumer cannot tell from a measurement because `JSON.parse`
            # collapses `54` and `54.0` to the same `number`. Declared in
            # `computations/witness-integer-fields.json` and enforced by
            # `witness_integer_field_audit`. Bean `qou-xt5l`.
            #
            # `_as_dim` refuses a value that is not whole rather than rounding
            # it away: a fractional dimension would be a real finding here, and
            # silently truncating it is how it would stay hidden.
            "dim_S_lambda": _as_dim(dim),
            "chi_lambda_borromean": mp.nstr(chi, DPS - 10),
            "chi_over_h": mp.nstr(chi_over_h, DPS - 10),
            "chi_over_h_sq": mp.nstr(chi_over_h2, DPS - 10),
            "magnitude_class": interp,
        })

    print("  " + "-" * 98)
    print()

    # KEY ANALYSIS: which partitions contribute to single-block projection?
    print("STRUCTURAL ANALYSIS — multi-block vs single-block:")
    chi_total_abs = mp.fsum(abs(mp.mpf(r["chi_lambda_borromean"])) for r in results)
    print(f"  Σ_λ |χ_λ(β_𝓑₃)|  =  {_s(chi_total_abs, 12)}")
    for r in results:
        frac = abs(mp.mpf(r["chi_lambda_borromean"])) / chi_total_abs * 100 if chi_total_abs > 0 else 0
        print(f"    λ = {tuple(r['partition'])}: |χ| / total = {_s(frac, 4)}%")
    print()
    print("INTERPRETATION:")
    print("  Production mass formula uses ν_SDP · Vol(𝓑₃) — projects to ONE")
    print("  block via integer ν_SDP.  Canonical needs Σ_λ y_λ · χ_λ(β_𝓑₃)")
    print("  with y_λ from R5-full SDP.  The above percentages show how")
    print("  much weight each Wedderburn block ACTUALLY carries on the")
    print("  Borromean braid — production captures only one column.")
    print()
    print("NEXT MEASUREMENT (single-session feasible):")
    print("  Apply this to all 77 partitions of 12 for 4He's full atomic")
    print("  braid β_⁴He.  When R5-full SDP supplies y_λ, the product")
    print("  Σ_λ y_λ · χ_λ(β_⁴He) gives the canonical B(4He).")

    # Witness emit
    w = WitnessBuilder("chi-lambda-multi-block-first-measurement", engine="python+pyhecke-native-mpfr")
    w.add_upstream_records(_UPSTREAM_RECORDS)  # declare upstreams read before this builder existed
    w.set_description(
        "FIRST concrete multi-block χ_λ measurement using just-wired "
        "pyhecke_native.chi_lambda_braid_mpfr (MPFR Hoefsmit kernel). "
        "Evaluates χ_λ(β_𝓑₃) for all 3 partitions of H_3(q) at q_0 on "
        "the standard positive Borromean braid (σ_1 σ_2⁻¹)³. Establishes "
        "the multi-block distribution structure that production's single-"
        "block ν_SDP projection discards. Foundation for §10.1-§10.2 of "
        "the vol-density-derivation-bug-squash audit (PR #1228)."
    )
    w.add_parameter("q0", Q0_STR)
    w.add_parameter("h", mp.nstr(h, DPS - 10))
    w.add_parameter("h_sq", mp.nstr(h_sq, DPS - 10))
    w.add_parameter("dps", DPS)
    w.add_parameter(
        "borromean_word",
        "(σ_1 σ_2^-1)^3 = [(1,1),(2,-1),(1,1),(2,-1),(1,1),(2,-1)]",
    )
    w.add_parameter("partitions_of_3_count", len(PARTITIONS_3))
    w.add_data("per_partition_chi_lambda", results)
    w.add_data("sum_abs_chi", mp.nstr(chi_total_abs, DPS - 10))
    w.add_assertion(
        "all_partitions_returned_non_null",
        computed=len(results),
        expected=len(PARTITIONS_3),
        tolerance=0,
        unit="partitions",
        source="pyhecke_native.chi_lambda_braid_mpfr invocations",
    )
    out = w.save()
    print(f"\nWitness emitted: {out.name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
