import QOU.Transcendental.MassTheory.GaussMassPolarSplit.AngleLengthEq

/-!
# `GaussMassPolarSplit`, step 2 of 6: `gaussMass_polar`

Split from `QOU.Transcendental.MassTheory.GaussMassPolarSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassPolarSplit.lean`.

Archimedean step: T3 gaussMass_polar
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassPolarSplit

open Real MeasureTheory Set
open HeatKernelLeadingCoeffGaussian

/-- `M(t)` in polar coordinates. -/
theorem gaussMass_polar (t : ℝ) :
    gaussMass t = ∫ p in polarCoord.target, p.1 * Real.exp (-(p.1 ^ 2) / (4 * t)) := by
  unfold gaussMass
  simp_rw [gaussMass_integrand]
  rw [← integral_comp_polarCoord_symm]
  refine setIntegral_congr_fun polarCoord.open_target.measurableSet fun p _ => ?_
  simp only [polarCoord_symm_apply, smul_eq_mul]
  congr 2
  have := Real.cos_sq_add_sin_sq p.2
  linear_combination (-(p.1 ^ 2) / (4 * t)) * this

end GaussMassPolarSplit
end QOU.Archimedean
