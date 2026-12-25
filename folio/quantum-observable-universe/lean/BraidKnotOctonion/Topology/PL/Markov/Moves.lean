/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Reverse
import BraidKnotOctonion.Topology.PL.Braided
import Mathlib.Algebra.NoZeroSMulDivisors.Pi

set_option autoImplicit false

/-!
# Markov moves of closed braids in space

Let `𝕜` be a linearly ordered commutative ring. A closed braid is a polygonal link in `𝕜³` all of
whose edges turn positively about the vertical axis (`PolygonalLink.IsBraided`). Two moves change a
closed braid into another:

* `GoodStep` : a Δ-move that replaces a positively turning edge by two positively turning edges
  (or no change of the directed edges at all). It is an isotopy through closed braids.
* `StabStep` : a **stabilisation**. A Δ-move replaces a positively turning edge `(a, b)` by
  `(a, m), (m, b)`, one turning positively and one negatively; then the negative edge is thrown
  across the axis: it is replaced by two positively turning edges. The link winds once more
  around the axis.

Both are stated for all links, because links with other edges of negative turn occur in the proof
of Markov's theorem. `ClosedBraidEquiv` is the equivalence relation they generate **on closed
braids**: every link in the chain is a closed braid.

## What is a THEOREM here

* `PolygonalLink.isBraided_iff` : a link is a closed braid when all its directed edges turn
  positively.
* `ClosedBraidEquiv.deltaEquiv` : equivalent closed braids are Δ-equivalent links, when the order of
  `𝕜` is dense.

Only the order and the ring operations are used. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
  {L L' : PolygonalLink 𝕜 (Fin 3 → 𝕜)}

/-- A link is a closed braid when all its directed edges turn positively. -/
theorem PolygonalLink.isBraided_iff : L.IsBraided ↔ ∀ e ∈ L.dedges, 0 < turn e.1 e.2 := by
  constructor
  · rintro h _ ⟨i, j, rfl⟩; exact h i j
  · exact fun h i j => h _ ⟨i, j, rfl⟩

/-- **An isotopy step**: a Δ-move between positively turning edges, or a relabelling. -/
inductive GoodStep (L L' : PolygonalLink 𝕜 (Fin 3 → 𝕜)) : Prop
  | same (h : L.dedges = L'.dedges) : GoodStep L L'
  | delta (a b x : Fin 3 → 𝕜) (h : IsDelta L L' a b x) (hab : 0 < turn a b) (hax : 0 < turn a x)
      (hxb : 0 < turn x b) : GoodStep L L'

/-- **A stabilisation step.** -/
inductive StabStep (L L' : PolygonalLink 𝕜 (Fin 3 → 𝕜)) : Prop
  /-- The second new edge `(m, b)` turns negatively and is thrown across the axis. -/
  | right (M : PolygonalLink 𝕜 (Fin 3 → 𝕜)) (a b m d : Fin 3 → 𝕜) (h : IsDelta L M a b m)
      (h' : IsDelta M L' m b d) (hab : 0 < turn a b) (ham : 0 < turn a m) (hmb : turn m b < 0)
      (hmd : 0 < turn m d) (hdb : 0 < turn d b) : StabStep L L'
  /-- The first new edge `(a, m)` turns negatively and is thrown across the axis. -/
  | left (M : PolygonalLink 𝕜 (Fin 3 → 𝕜)) (a b m d : Fin 3 → 𝕜) (h : IsDelta L M a b m)
      (h' : IsDelta M L' a m d) (hab : 0 < turn a b) (ham : turn a m < 0) (hmb : 0 < turn m b)
      (had : 0 < turn a d) (hdm : 0 < turn d m) : StabStep L L'

variable (𝕜) in
/-- Closed braids in space. -/
abbrev ClosedBraidLink := {L : PolygonalLink 𝕜 (Fin 3 → 𝕜) // L.IsBraided}

/-- **Markov equivalence of closed braids in space.** -/
def ClosedBraidEquiv : ClosedBraidLink 𝕜 → ClosedBraidLink 𝕜 → Prop :=
  Relation.EqvGen fun B B' => GoodStep B.1 B'.1 ∨ StabStep B.1 B'.1

variable [DenselyOrdered 𝕜]

lemma GoodStep.deltaEquiv (h : GoodStep L L') : DeltaEquiv L L' := by
  cases h with
  | same h => exact deltaEquiv_of_dedges_eq h
  | delta _ _ _ h => exact h.deltaEquiv

lemma StabStep.deltaEquiv (h : StabStep L L') : DeltaEquiv L L' := by
  cases h with
  | right _ _ _ _ _ h h' => exact Relation.EqvGen.trans _ _ _ h.deltaEquiv h'.deltaEquiv
  | left _ _ _ _ _ h h' => exact Relation.EqvGen.trans _ _ _ h.deltaEquiv h'.deltaEquiv

/-- **Equivalent closed braids are Δ-equivalent links.** -/
theorem ClosedBraidEquiv.deltaEquiv {B B' : ClosedBraidLink 𝕜} (h : ClosedBraidEquiv B B') :
    DeltaEquiv B.1 B'.1 := by
  induction h with
  | rel _ _ h => exact h.elim GoodStep.deltaEquiv StabStep.deltaEquiv
  | refl _ => exact Relation.EqvGen.refl _
  | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih ih' => exact Relation.EqvGen.trans _ _ _ ih ih'

end QOU.MathlibExt.PL
