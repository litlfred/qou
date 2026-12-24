/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Order.Ring.Defs

/-!
# A point lies in at most one of a family of disjoint sets

If the sets `{y | β c y < 0}` are disjoint for different `c`, then for each point `y` the values `β c y`
are bounded below. For signed distances to disjoint horoballs this says that each point has a depth.
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

/-- The values at one point are bounded below. -/
theorem exists_le_of_disjoint {R S Y : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {β : S → Y → R} (h : ∀ c c' y, β c y < 0 → β c' y < 0 → c = c') (y : Y) : ∃ r, ∀ c, -r ≤ β c y := by
  by_cases hy : ∃ c, β c y < 0
  · obtain ⟨c, hc⟩ := hy
    refine ⟨-β c y, fun c' => ?_⟩
    rw [neg_neg]
    by_cases h' : β c' y < 0
    · rw [h c' c y h' hc]
    · exact hc.le.trans (not_lt.1 h')
  · exact ⟨0, fun c => by simpa using not_lt.1 fun hc => hy ⟨c, hc⟩⟩

end MathlibExt.CuspChains
