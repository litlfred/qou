/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SwapInvariance.LineIntegralSwapPeriods

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `splitIntegral_eq`

The state integral is compatible with the exchange of the periods.

Archimedean step: T3 `splitIntegral_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem splitIntegral_eq [Nonempty ι] {d : ℂ} {p : StateParam ι} (h : LineRegularTwo d p) (hp : p.2.im ≠ 0) (ho : ∀ s : ℝ, OffPoles p.1.2.1 p.1.2.2 p.2 (0 + s * d)) :
    splitIntegral p.1 p.2 = -(lineIntegral d p / (2 * Real.pi * I)) := by
  have hτ : p.2 ≠ 0 := by intro h0; rw [h0] at hp; simp at hp
  rcases lt_or_gt_of_ne hp with h1 | h1
  · have hi : 0 < (swapPeriods p).2.im := by
      simp only [swapPeriods]; rw [inv_im]; exact div_pos (by linarith) (normSq_pos.2 hτ)
    simp only [splitIntegral, if_neg (not_lt.2 h1.le)]
    rw [upperIntegral_eq_lineIntegral ((h.sw hτ).reg hi), lineIntegral_swapPeriods (Or.inr hp) ho]; ring
  · simp only [splitIntegral, if_pos h1]; exact upperIntegral_eq_lineIntegral (h.reg h1)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
