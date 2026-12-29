import QOU.Transcendental.MathlibExt.StraightBlochWigner.IdealIntegralMap

/-!
# The straight class on two by two matrices, step 5 of 9: `area_base`

The overview is in `QOU.Transcendental.MathlibExt.StraightBlochWigner`.

Archimedean step: T3 `MathlibExt.GeneralLinear.area_base`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology OrderedClique

open QOU.Archimedean MathlibExt.BlochSuslinAndGoncharovB3 TensorProduct PlaneBlochMap Finsupp

variable {R : Type} [CommRing R]

attribute [local instance] PlaneConfiguration.leftMul

/-- The two columns of the base point are a basis. -/
theorem area_base (n : ℕ) : area ![(1 : ℂ), 0] ![0, (cornerScale n : ℂ)] ≠ 0 := by
  have h : cornerScale n ≠ 0 := (Nat.one_div_pos_of_nat (α := ℝ) (n := n)).ne'
  simpa [area] using h

end MathlibExt.GeneralLinear
