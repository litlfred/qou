/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PeriodSwap.RegularOff

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `integrand_swapPeriods`

The state integral is compatible with the exchange of the periods.

Archimedean step: T3 `integrand_swapPeriods`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- exchange of the periods in the integrand -/
theorem integrand_swapPeriods {z τ y : ℂ} {A B : ι → ℂ} (h : τ ∈ slitPlane) (ho : OffPoles A B τ y) :
    integrand (z / τ) (fun i => A i / τ) (fun i => B i / τ) τ⁻¹ (y / τ) = integrand z A B τ y := by
  have hτ := slitPlane_ne_zero h
  unfold integrand
  congr 1
  · refine Finset.prod_congr rfl fun i _ => ?_
    have hG := faddeevPhi_symm h (y := (1 + τ) / 2) (not_cone_of_re h (half_in h).1)
    rw [← add_div, ← add_div, faddeevPhi_symm h (ho i).1]
    congr 1
    unfold faddeevRecip
    rw [show 1 + τ⁻¹ - (y + B i) / τ = (1 + τ - (y + B i)) / τ by field_simp; ring, faddeevPhi_symm h (ho i).2,
      show (1 + τ⁻¹) / 2 = (1 + τ) / 2 / τ by field_simp; ring, hG]
    congr 2; field_simp
  · congr 1; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
