/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import QOU.Transcendental.MathlibExt.GromovSeminorm
import QOU.Core.LawvereCut

/-!
# The Gromov seminorm as a located cut

Archimedean step: T3 gromovCut_located_contains

The Gromov seminorm of a chain `z` is presented by a Lawvere cut whose probes need no real
number: a lower probe `a` is a lower bound for the ℓ¹ norms of all representatives `z + b`,
and an upper probe `u` is bounded below by the ℓ¹ norm of some representative. The cut is
defined over any linearly ordered commutative ring of coefficients, and `ev` (interval
soundness) holds there with no hypothesis. Over the reals the cut is located and contains
`gromovNorm X n z`, so the infimum is the unique point of an algebraically presented cut.
-/

namespace GromovNorm

open QOU.Core.LawvereCut

/-- The Gromov cut of a chain: lower probes bound every representative from below, upper
probes bound some representative from above. -/
def gromovCut {R : Type} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (X : TopCat.{0}) (n : ℕ) (z : Chain R X n) : Cut R where
  lower a := ∀ b ∈ boundaries R X n, a ≤ l1 (z + b)
  upper u := ∃ b ∈ boundaries R X n, l1 (z + b) ≤ u
  lower_down _ _ h ha b hb := h.trans (ha b hb)
  upper_up _ _ h := fun ⟨b, hb, hu⟩ => ⟨b, hb, hu.trans h⟩
  ev _ _ ha := fun ⟨b, hb, hu⟩ => (ha b hb).trans hu

/-- **The Gromov seminorm is the point of its cut.** Over the reals, the Gromov cut of `z`
is located and contains `gromovNorm X n z`. -/
theorem gromovCut_located_contains (X : TopCat.{0}) (n : ℕ) (z : Chain ℝ X n) :
    (gromovCut X n z).Located ∧ (gromovCut X n z).Contains (gromovNorm X n z) := by
  have hbdd : BddBelow (Set.range fun b : boundaries ℝ X n => l1 (z + (b : Chain ℝ X n))) :=
    ⟨0, by rintro _ ⟨b, rfl⟩; exact l1_nonneg _⟩
  have hlow : ∀ b ∈ boundaries ℝ X n, gromovNorm X n z ≤ l1 (z + b) :=
    fun b hb => ciInf_le hbdd ⟨b, hb⟩
  refine ⟨fun ε hε => ?_, fun a ha => le_ciInf fun b => ha b b.2, fun u ⟨b, hb, hu⟩ =>
    (hlow b hb).trans hu⟩
  have hlt : gromovNorm X n z < gromovNorm X n z + ε := lt_add_of_pos_right _ hε
  obtain ⟨b, hb⟩ := exists_lt_of_ciInf_lt hlt
  exact ⟨gromovNorm X n z, l1 (z + (b : Chain ℝ X n)), hlow, ⟨b, b.2, le_rfl⟩, by linarith⟩

end GromovNorm
