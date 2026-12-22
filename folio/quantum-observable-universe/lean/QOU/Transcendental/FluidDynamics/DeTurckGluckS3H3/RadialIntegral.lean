/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Distances
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.KernelDerivNonneg
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.NormBoundDeriv

/-!
# DeTurck–Gluck on `S³` and `H³`: the integral over the radius is `N(R)`

Archimedean step: T3 `lintegral_kernelDeriv_area`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

/-- `∫_0^R φ'(r) area(r) dr = N(R)`. -/
theorem lintegral_kernelDeriv_area (g : Geometry) {R : ℝ} (hR : 0 < R)
    (hRπ : g = .sphere → R ≤ π) :
    ∫⁻ r in Ioo 0 R, ENNReal.ofReal (kernelDeriv g r * sphereArea g r)
      = ENNReal.ofReal (normBound g R) := by
  have harea : ∀ r, 0 ≤ sphereArea g r := fun r => by
    cases g <;> simp only [sphereArea] <;> positivity
  have hn0 : normBound g 0 = 0 := by cases g <;> simp [normBound]
  have hnc : Continuous (normBound g) := by
    cases g with
    | sphere =>
      change Continuous fun R => (1 / π) * (2 * (1 - cos R) + (π - R) * sin R)
      fun_prop
    | hyperbolic => exact continuous_sinh
  have hpos : ∀ r ∈ Ioo 0 R, 0 ≤ kernelDeriv g r * sphereArea g r := fun r hr =>
    mul_nonneg (kernelDeriv_nonneg g (mem_distances_of_lt hr.1 hr.2 hRπ)) (harea r)
  have hder : ∀ r ∈ Ioo 0 R, HasDerivAt (normBound g) (kernelDeriv g r * sphereArea g r) r :=
    fun r hr => hasDerivAt_normBound g (mem_distances_of_lt hr.1 hr.2 hRπ)
  have hint : IntegrableOn (fun r => kernelDeriv g r * sphereArea g r) (Ioc 0 R) :=
    intervalIntegral.integrableOn_deriv_of_nonneg hnc.continuousOn hder hpos
  have hval := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hR.le
    hnc.continuousOn hder
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le hR.le).mpr hint)
  rw [hn0, sub_zero, intervalIntegral.integral_of_le hR.le,
    integral_Ioc_eq_integral_Ioo] at hval
  rw [← hval, ofReal_integral_eq_lintegral_ofReal (hint.mono_set Ioo_subset_Ioc_self)
    ((ae_restrict_iff' measurableSet_Ioo).mpr (Filter.Eventually.of_forall hpos))]

end QOU.FluidDynamics.DeTurckGluck
