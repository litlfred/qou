/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.OsgoodLemma.Defs

/-!
# Cauchy's formula as an integral over the parameter interval

Archimedean step: T3 `cauchy_formula_circleParam`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex

attribute [local instance] Measure.Subtype.measureSpace

/-- Cauchy's formula as an integral over the parameter interval. -/
theorem cauchy_formula_circleParam {g : ℂ → ℂ} {c z : ℂ} {r : ℝ} (hz : z ∈ ball c r)
    (hg : DiffContOnCl ℂ g (ball c r)) :
    g z = (2 * Real.pi * I)⁻¹ * ∫ θ : CircleParam, (circleMap c r θ - z)⁻¹ * (circleMap 0 r θ * I * g (circleMap c r θ)) := by
  have h := hg.two_pi_i_inv_smul_circleIntegral_sub_inv_smul hz
  rw [← h, circleIntegral, smul_eq_mul, intervalIntegral.integral_of_le Real.two_pi_pos.le,
    ← integral_Icc_eq_integral_Ioc,
    integral_subtype (s := Icc (0:ℝ) (2 * Real.pi)) measurableSet_Icc
      (fun θ : ℝ => (circleMap c r θ - z)⁻¹ * (circleMap 0 r θ * I * g (circleMap c r θ)))]
  congr 1
  refine integral_congr_ae (Eventually.of_forall fun θ => ?_)
  simp only [deriv_circleMap, smul_eq_mul]; ring

end Complex
