/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.AbsDeriv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.DistanceDistribution
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Distances
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.KernelDerivNonneg
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.RadialIntegral

/-!
# DeTurck–Gluck on `S³` and `H³`: the kernel over a ball about its pole

Archimedean step: T3 `lintegral_ball_absDeriv`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

variable {M : Type*} [PseudoMetricSpace M] [MeasurableSpace M] [BorelSpace M]

/-- `∫_{B(x, R)} |φ'(d(y, x))| dy = N(R)`. -/
theorem lintegral_ball_absDeriv {g : Geometry} {μ : Measure M} {x : M} {R : ℝ} (hR : 0 < R)
    (hRπ : g = .sphere → R ≤ π)
    (hv : ∀ r, 0 < r → r ≤ R → μ (Metric.ball x r) = ENNReal.ofReal (ballVolume g r)) :
    ∫⁻ y in Metric.ball x R, ENNReal.ofReal |deriv (kernel g) (dist y x)| ∂μ
      = ENNReal.ofReal (normBound g R) := by
  have hcont : Continuous (sphereArea g) := by
    cases g with
    | sphere =>
      change Continuous fun r => 4 * π * sin r ^ 2
      fun_prop
    | hyperbolic =>
      change Continuous fun r => 4 * π * sinh r ^ 2
      exact continuous_const.mul (continuous_sinh.pow 2)
  have hd : Measurable fun y : M => dist y x := (continuous_id.dist continuous_const).measurable
  have hk : Measurable fun r => ENNReal.ofReal |deriv (kernel g) r| :=
    (continuous_abs.measurable.comp (measurable_deriv _)).ennreal_ofReal
  have hw : Measurable fun r => ENNReal.ofReal (sphereArea g r) :=
    hcont.measurable.ennreal_ofReal
  rw [← lintegral_map (f := fun r => ENNReal.ofReal |deriv (kernel g) r|) hk hd,
    map_dist_restrict_ball hR hv, lintegral_withDensity_eq_lintegral_mul _ hw hk,
    ← lintegral_kernelDeriv_area g hR hRπ]
  refine setLIntegral_congr_fun measurableSet_Ioo fun r hr => ?_
  have hm := mem_distances_of_lt hr.1 hr.2 hRπ
  simp only [Pi.mul_apply]
  rw [absDeriv_eq g hm, mul_comm, ENNReal.ofReal_mul (kernelDeriv_nonneg g hm)]

end QOU.FluidDynamics.DeTurckGluck
