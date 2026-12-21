import QOU.Transcendental.MathlibExt.TaylorRemainder.TaylorTwoIntegralRemainder
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `TaylorRemainder`, step 4 of 4: `abs_taylor_two_le`

Split from `QOU.Transcendental.MathlibExt.TaylorRemainder` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_taylor_two_le
-/


namespace MathlibExt

open Real MeasureTheory intervalIntegral


/-- **Taylor to second order, with an explicit `O(|b−a|³)` bound.** -/
theorem abs_taylor_two_le {f f₁ f₂ f₃ : ℝ → ℝ} {a b M : ℝ}
    (hf : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f₁ x) x)
    (hf1 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₁ (f₂ x) x)
    (hf2 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₂ (f₃ x) x)
    (hc : ContinuousOn f₃ (Set.uIcc a b))
    (hM : ∀ x ∈ Set.uIcc a b, |f₃ x| ≤ M) :
    |f b - (f a + f₁ a * (b - a) + f₂ a * ((b - a) ^ 2 / 2))|
      ≤ M * |b - a| ^ 3 / 6 := by
  have hid := taylor_two_integral_remainder hf hf1 hf2 hc
  have hsub : f b - (f a + f₁ a * (b - a) + f₂ a * ((b - a) ^ 2 / 2))
      = ∫ t in a..b, f₃ t * ((b - t) ^ 2 / 2) := by linarith [hid]
  rw [hsub]
  exact abs_integral_sq_weight_mul_le hM hc


end MathlibExt
