import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleChart

/-!
# `integral_indicator_eq_period`

The integral over the line of a function that is supported in one period.

Archimedean step: T1 integral_indicator_eq_period
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology Function
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The integral over the line of a function that is supported in one period. -/
theorem integral_indicator_eq_period {g : ℝ → ℂ} (hg : Periodic g 1) {T : Set ℝ} {x₀ : ℝ} (hT : ∀ x ∈ T, |x - x₀| < 1 / 2)
    (h : ∀ x, |x - x₀| ≤ 1 / 2 → g x ≠ 0 → x ∈ T) : ∫ x, T.indicator g x = ∫ x in (0 : ℝ)..1, g x := by
  have h1 : T.indicator g = (Ioc (x₀ - 1 / 2) (x₀ - 1 / 2 + 1)).indicator g := by
    funext x
    by_cases hx : x ∈ T
    · have := abs_lt.1 (hT x hx)
      rw [indicator_of_mem hx, indicator_of_mem (show x ∈ Ioc _ _ from ⟨by linarith, by linarith⟩)]
    · rw [indicator_of_notMem hx]
      by_cases hx' : x ∈ Ioc (x₀ - 1 / 2) (x₀ - 1 / 2 + 1)
      · rw [indicator_of_mem hx']
        by_contra h2
        exact hx (h x (abs_le.2 ⟨by linarith [hx'.1], by linarith [hx'.2]⟩) (Ne.symm h2))
      · rw [indicator_of_notMem hx']
  rw [h1, integral_indicator measurableSet_Ioc, ← intervalIntegral.integral_of_le (by linarith), hg.intervalIntegral_add_eq _ 0, zero_add]

end QOU.HyperbolicVolume.Neumann
