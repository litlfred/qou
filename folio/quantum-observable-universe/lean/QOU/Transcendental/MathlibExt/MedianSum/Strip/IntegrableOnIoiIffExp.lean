import QOU.Transcendental.MathlibExt.MedianSum.Strip.IntegralIoiEqExp

/-!
# Integrals along rays, in logarithmic coordinates: `integrableOn_Ioi_iff_exp`

A step of `Strip`.

Archimedean step: T2 integrableOn_Ioi_iff_exp
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- Integrability over the half-line, in the coordinate `r = eˣ`. -/
theorem integrableOn_Ioi_iff_exp (g : ℝ → ℂ) :
    IntegrableOn g (Ioi (0 : ℝ)) ↔ Integrable fun x : ℝ => (Real.exp x : ℂ) * g (Real.exp x) := by
  have h := integrableOn_image_iff_integrableOn_abs_deriv_smul (s := univ) (f := Real.exp)
    (f' := Real.exp) MeasurableSet.univ (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)
    Real.exp_injective.injOn g
  rw [image_univ, Real.range_exp, integrableOn_univ] at h
  rw [h]
  exact integrable_congr (.of_forall fun x => by simp [abs_of_pos (Real.exp_pos x)])

end MathlibExt.MedianSum
