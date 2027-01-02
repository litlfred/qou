import QOU.Transcendental.MathlibExt.StraightBlochWigner.DilogAtPreBlochClass

/-!
# The straight class on two by two matrices, step 2 of 9: `dilogRat_tmul`

The overview is in `QOU.Transcendental.MathlibExt.StraightBlochWigner`.

Archimedean step: T3 `MathlibExt.GeneralLinear.dilogRat_tmul`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology OrderedClique

open QOU.Archimedean MathlibExt.BlochSuslinAndGoncharovB3 TensorProduct PlaneBlochMap Finsupp

variable {R : Type} [CommRing R]

/-- The same with rational coefficients. -/
noncomputable def dilogRat (σ : R →+* ℂ) : ℚ ⊗[ℤ] PreBlochGroup₂ R →ₗ[ℚ] ℝ := LinearMap.liftBaseChange ℚ (dilogAt σ).toIntLinearMap

/-- The value on an element with coefficient one. -/
theorem dilogRat_tmul (σ : R →+* ℂ) (x : PreBlochGroup₂ R) : dilogRat σ (1 ⊗ₜ x) = dilogAt σ x :=
  (LinearMap.liftBaseChange_tmul _ _ _ _).trans (one_smul _ _)

end MathlibExt.GeneralLinear
