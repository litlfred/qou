import QOU.Transcendental.MathlibExt.IdealSimplexVolume.IntegrableOnBeta

/-!
# The volume integral of a simplex in three dimensions, step 2 of 7: `integrableOn_volBound`

The overview is in `QOU.Transcendental.MathlibExt.IdealSimplexVolume`.

Archimedean step: T3 `MathlibExt.IdealSimplex.integrableOn_volBound`
-/

set_option autoImplicit false

namespace MathlibExt.IdealSimplex

open MeasureTheory Set

/-- The bound is integrable on the cube. -/
theorem integrableOn_volBound : IntegrableOn volBound openCube := by
  have h₁ := integrableOn_beta (a := -(3 / 4)) (b := -(3 / 4)) (by norm_num) (by norm_num)
  have h₂ := integrableOn_beta (a := -(1 / 2)) (b := -(3 / 4)) (by norm_num) (by norm_num)
  have h₃ := integrableOn_beta (a := 0) (b := -(1 / 2)) (by norm_num) (by norm_num)
  have h := Integrable.mul_prod h₁ (Integrable.mul_prod h₂ h₃)
  rw [Measure.prod_restrict, Measure.prod_restrict] at h
  refine h.congr (Filter.Eventually.of_forall fun x => ?_)
  simp only [volBound, Real.rpow_eq_pow, Real.rpow_zero, one_mul]

end MathlibExt.IdealSimplex
