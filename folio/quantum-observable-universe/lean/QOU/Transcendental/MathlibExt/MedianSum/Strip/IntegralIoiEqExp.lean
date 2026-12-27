import QOU.Transcendental.MathlibExt.MedianSum.Strip.ExpCoshBound

/-!
# Integrals along rays, in logarithmic coordinates: `integral_Ioi_eq_exp`

A step of `Strip`.

Archimedean step: T2 integral_Ioi_eq_exp
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- An integral over the half-line, in the coordinate `r = eˣ`. -/
theorem integral_Ioi_eq_exp (g : ℝ → ℂ) :
    ∫ r in Ioi (0 : ℝ), g r = ∫ x : ℝ, (Real.exp x : ℂ) * g (Real.exp x) := by
  have h := integral_image_eq_integral_abs_deriv_smul (s := univ) (f := Real.exp) (f' := Real.exp)
    MeasurableSet.univ (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)
    Real.exp_injective.injOn g
  rw [image_univ, Real.range_exp] at h
  rw [h, setIntegral_univ]
  exact integral_congr_ae (.of_forall fun x => by simp [abs_of_pos (Real.exp_pos x)])

end MathlibExt.MedianSum
