/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SwapInvariance.IntegrandSwapPeriods

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lineIntegral_swapPeriods`

The state integral is compatible with the exchange of the periods.

Archimedean step: T3 `lineIntegral_swapPeriods`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem lineIntegral_swapPeriods {d : ℂ} {p : StateParam ι} (hs : p.2 ∈ slitPlane) (ho : ∀ s : ℝ, OffPoles p.1.2.1 p.1.2.2 p.2 (0 + s * d)) :
    lineIntegral d p = p.2 * lineIntegral (d / p.2) (swapPeriods p) := by
  have hτ := slitPlane_ne_zero hs
  unfold lineIntegral stateLine
  rw [← integral_const_mul]
  refine integral_congr_ae (Eventually.of_forall fun s => ?_)
  simp only
  rw [← integrand_swapPeriods hs (ho s), show (0 + s * d) / p.2 = 0 + s * (d / p.2) by ring]
  simp only [swapPeriods]; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
