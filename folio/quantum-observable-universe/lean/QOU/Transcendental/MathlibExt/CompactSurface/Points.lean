import QOU.Transcendental.MathlibExt.CompactSurface.Points.OrdMem

/-!
# The order at a point is a discrete valuation

`const_of_ord_nonneg`: a function without poles is constant. `finite_gaps`: only finitely many
pole orders are missing at a point. `ord_mem`: `ord P` is a normalised discrete valuation, trivial
on `ℂ`. `ord_injective`: different points have different valuations.

Archimedean step: T3 ord_injective
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
variable [CompactSpace X] [ConnectedSpace X]

/-- The points are separated. -/
theorem ord_injective : Function.Injective (ord : X → Mero X → ℤ) := fun P Q h => by
  by_contra hne
  obtain ⟨N, hN⟩ := (finite_gaps P).bddAbove
  obtain ⟨F, h1, h2⟩ : ∃ F : Mero X, (∀ x, x ≠ P → 0 ≤ ord x F) ∧ ord P F =
      -(((N + 1 : ℕ) : ℤ) + 1) := by
    by_contra h
    exact absurd (hN h) (by omega)
  have h3 := h1 Q (Ne.symm hne)
  rw [← congrFun h F, h2] at h3
  omega

end CompactSurface
