import QOU.Transcendental.MathlibExt.StraightBlochWigner.DilogRatTmul

/-!
# The straight class on two by two matrices, step 3 of 9: `isBasis_map`

The overview is in `QOU.Transcendental.MathlibExt.StraightBlochWigner`.

Archimedean step: T3 `MathlibExt.GeneralLinear.isBasis_map`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology OrderedClique

open QOU.Archimedean MathlibExt.BlochSuslinAndGoncharovB3 TensorProduct PlaneBlochMap Finsupp

variable {R : Type} [CommRing R]

/-- A basis of the plane over the ring maps to a basis of the complex plane. -/
theorem isBasis_map (σ : R →+* ℂ) {v w : Fin 2 → R} (h : IsBasis v w) : area (σ ∘ v) (σ ∘ w) ≠ 0 := by
  have : area (σ ∘ v) (σ ∘ w) = σ (area v w) := by simp only [area, Function.comp_apply, map_sub, map_mul]
  rw [this]
  exact (h.map σ).ne_zero

end MathlibExt.GeneralLinear
