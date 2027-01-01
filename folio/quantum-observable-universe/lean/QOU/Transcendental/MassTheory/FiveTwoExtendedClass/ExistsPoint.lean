import QOU.MassTheory.FiveTwoUniversalClass
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoShapeCubic

/-!
# The complex point of `5₂` exists

The geometric shape `y` of `5₂` is the cube of `ε = y² − y + 1`, and `ε` has a logarithm. So the statements
of this folder are not empty.

Archimedean step: T2 exists_point
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoExtendedClass

open Complex QOU.Archimedean.FiveTwoUniversalClass
  QOU.Knot.FiveTwoVolume

/-- **There is a complex point with the geometric shape.** -/
theorem exists_point :
    ∃ ε : ℂ, ε ^ 3 + ε ^ 2 - 1 = 0 ∧ ε ^ 3 = fiveTwoShape ∧ ∃ ℓ, exp ℓ = ε := by
  have h1 := cube_eq fiveTwoShape_cubic
  have h2 : (fiveTwoShape ^ 2 - fiveTwoShape + 1) ^ 2 = 1 - fiveTwoShape := by
    linear_combination fiveTwoShape * fiveTwoShape_cubic
  refine ⟨fiveTwoShape ^ 2 - fiveTwoShape + 1, by linear_combination h1 + h2, h1, _,
    exp_log fun h0 => ?_⟩
  rw [h0] at h1
  have h3 := fiveTwoShape_im_pos
  rw [← h1] at h3
  simp at h3

end QOU.Archimedean.FiveTwoExtendedClass
