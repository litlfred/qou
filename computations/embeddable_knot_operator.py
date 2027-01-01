#!/usr/bin/env python3
"""Generic embeddable knot operator with geometric overlap weighting.

Reusable infrastructure for lateral-vs-axial channel weighting — the
categorical expression of σ > π bond strength. Import it from any example
that decomposes binding into orthogonal embedded channels (diatomics,
aromatic rings, shell closures, …) and supply the per-channel overlap
weights from the embedding geometry.

## Model

A knot operator (a covalent channel, a linking sub-braid, …) embeds into
the ambient 3-manifold along a direction relative to the bond axis.
Its binding contribution scales by an OVERLAP WEIGHT w ∈ (0, 1] set by that
embedding geometry:

  * AXIAL (σ-type):       w = 1            (head-on, maximal overlap)
  * TRANSVERSE (π-type):  w = w_perp < 1   (lateral overlap)

The total binding of a composite is the overlap-weighted sum over its
embeddable operators. Two invariants worth stating:

  * CARDINALITY is unchanged by weighting — every channel with w > 0 is
    still "occupied", so the active-set = bond-order result is untouched.
  * Weighting only corrects the ENERGY, which the equal-channel (all w=1)
    model would leave unchanged. (With the computed CO sigma channel the
    equal-channel total already UNDERbinds the observed triple bonds, so
    weighting w < 1 widens that gap; owner card 2026-12-11.)

`w_perp` is the transverse/axial overlap ratio — a GEOMETRIC property of
the embedding (the orbital overlap integral, per system), NOT a fitted
universal constant.

Content block: def:embeddable-knot-operator
"""
from __future__ import annotations

from dataclasses import dataclass
from typing import Iterable, List


@dataclass(frozen=True)
class EmbeddableKnotOperator:
    """A knot operator embedded into the 3-manifold with a geometric overlap weight."""

    label: str
    base_binding: float          # un-embedded channel binding (energy units)
    overlap_weight: float        # geometric overlap factor in (0, 1]; 1 = axial/σ

    def __post_init__(self) -> None:
        if not (0.0 < self.overlap_weight <= 1.0 + 1e-12):
            raise ValueError(
                f"overlap_weight must be in (0, 1]; got {self.overlap_weight}"
            )

    def binding(self) -> float:
        """Embedded binding contribution = base × geometric overlap weight."""
        return self.base_binding * self.overlap_weight


def axial(label: str, base: float) -> EmbeddableKnotOperator:
    """σ-type channel: full (head-on) overlap, w = 1."""
    return EmbeddableKnotOperator(label, base, 1.0)


def transverse(label: str, base: float, w_perp: float) -> EmbeddableKnotOperator:
    """π-type channel: lateral overlap, w = w_perp < 1."""
    return EmbeddableKnotOperator(label, base, w_perp)


def total_binding(ops: Iterable[EmbeddableKnotOperator]) -> float:
    """Overlap-weighted total binding of a composite of embeddable operators."""
    return sum(o.binding() for o in ops)


def multiple_bond(base_sigma: float, order: int, w_perp: float) -> List[EmbeddableKnotOperator]:
    """An order-k bond as 1 axial σ + (k−1) transverse π embeddable operators.

    The cardinality (number of operators) equals the bond order; the energy
    is total_binding = base_sigma · (1 + (order−1)·w_perp).
    """
    if order < 1:
        raise ValueError("bond order must be >= 1")
    ops = [axial("sigma", base_sigma)]
    for i in range(order - 1):
        ops.append(transverse(f"pi_{i + 1}", base_sigma, w_perp))
    return ops


# ── Demo / witness (not imported; runs the σ+2π triple-bond example) ──────
if __name__ == "__main__":
    import sys
    from pathlib import Path

    sys.path.insert(0, str(Path(__file__).parent))
    import _path_bridge  # noqa: F401
    import mpmath as mp
    from experimental_constants import D0_N2_EV
    from qou_substrate.precision import fmt, set_compute_dps
    from witness_base import WitnessBuilder

    HERE = Path(__file__).parent
    w = WitnessBuilder("embeddable-knot-operator", engine="python")
    w.set_description(
        "Generic embeddable knot operator with geometric overlap weighting "
        "(axial σ w=1, transverse π w=w_perp<1). Demonstrates the lateral-π "
        "energy reduction on the σ+2π triple bond; reusable downstream."
    )
    w.set_content_block("def:embeddable-knot-operator")

    # De-hardcoded: source the single-channel σ binding from the computed
    # CO bond-order witness. add_upstream records its sha256 + commit-SHA
    # under data.upstream_witness_hashes so witness_dependency_drift.py flags
    # this witness as stale if the CO witness changes (Copilot review).
    co_w = w.add_upstream(HERE / "co-bond-order-active-set.witness.json")
    # Read at full precision (bean qou-c45y): the CO witness stores a decimal
    # string at the working precision, not a binary64.
    set_compute_dps()
    sigma_b = mp.mpf(co_w["data"]["sigma_channel_eV"])    # computed, drift-tracked
    d0_n2 = mp.mpf(str(D0_N2_EV))                         # labelled experimental reference

    print("=" * 68)
    print("EMBEDDABLE KNOT OPERATOR — lateral-π overlap weighting")
    print("=" * 68)
    print(f"single axial (σ) channel binding b_σ = {mp.nstr(sigma_b, 5)} eV (computed)")
    print(f"reference D_0(N≡N, pure-covalent triple) = {D0_N2_EV} eV\n")

    print(f"{'w_perp':>8} {'E(σ+2π) eV':>12} {'vs D_0(N2)':>12}  note")
    print("-" * 56)
    sweep = {}
    # Exact sweep weights 10/10, 7/10, 5/10, 3/10 (not binary64 decimals).
    W_SWEEP = {"1.00": mp.mpf(1), "0.70": mp.mpf(7) / 10,
               "0.50": mp.mpf(1) / 2, "0.30": mp.mpf(3) / 10}
    for key, w_perp in W_SWEEP.items():
        ops = multiple_bond(sigma_b, order=3, w_perp=w_perp)
        E = total_binding(ops)
        sweep[key] = E
        note = ("equal-channel" if key == "1.00"
                else "lateral-reduced")
        print(f"{key:>8} {mp.nstr(E, 5):>12} {mp.nstr(E / d0_n2, 3):>11}x  {note}")
    print()
    under = sweep["1.00"] < d0_n2
    print("Reading: the equal-channel model (w=1) gives "
          f"{mp.nstr(sweep['1.00'], 3)} eV, {mp.nstr(sweep['1.00'] / d0_n2, 3)}x D_0(N2).")
    if under:
        print("It UNDERbinds. E = b_sigma(1 + 2 w_perp) <= 3 b_sigma for every")
        print("w_perp <= 1, so no lateral weight closes the gap: the energy is open.")
    else:
        print("It overbinds; a lateral weight w_perp < 1 lowers it toward D_0.")
    print("Cardinality (3 channels = bond order 3) is independent of w_perp.")

    w.add_parameter("sigma_channel_eV", fmt(sigma_b))
    w.add_parameter("D0_N2_eV", D0_N2_EV)
    w.add_data("equal_channel_over_D0_N2", fmt(sweep["1.00"] / d0_n2))
    w.add_data("equal_channel_underbinds", bool(under))
    w.add_data("triple_bond_energy_vs_w_perp",
               {k: fmt(v) for k, v in sweep.items()})
    w.add_assertion(
        "lateral weighting (w_perp<1) lowers the equal-channel energy",
        computed=bool(sweep["0.50"] < sweep["1.00"]),
        expected=True,
        source="E(σ+2π) = b_σ·(1 + 2·w_perp) is monotone increasing in w_perp",
    )
    w.add_assertion(
        "cardinality (3 channels) independent of overlap weight",
        computed=len(multiple_bond(sigma_b, 3, W_SWEEP["0.30"])) == len(multiple_bond(sigma_b, 3, W_SWEEP["1.00"])),
        expected=True,
        source="multiple_bond builds order operators regardless of w_perp",
    )
    w.save(extra={
        "q0Anchor": "proton",
        "q0AnchorReason": "Reads proton-pinned upstream witness co-bond-order-active-set.witness.json.",
    })
    print("\nDone. Witness saved.")
