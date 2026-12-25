import QOU.Transcendental.MathlibExt.TaylorRemainder.AbsIntegralSqWeightMulLe
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `TaylorRemainder`, step 3 of 4: `taylor_two_integral_remainder`

Split from `QOU.Transcendental.MathlibExt.TaylorRemainder` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 taylor_two_integral_remainder
-/


namespace MathlibExt

open Real MeasureTheory intervalIntegral


/-- **Taylor to second order, integral remainder.**  One FTC against
`F t = f t + f₁ t (b−t) + f₂ t (b−t)²/2`. -/
theorem taylor_two_integral_remainder {f f₁ f₂ f₃ : ℝ → ℝ} {a b : ℝ}
    (hf : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f₁ x) x)
    (hf1 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₁ (f₂ x) x)
    (hf2 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₂ (f₃ x) x)
    (hc : ContinuousOn f₃ (Set.uIcc a b)) :
    f b = f a + f₁ a * (b - a) + f₂ a * ((b - a) ^ 2 / 2)
      + ∫ t in a..b, f₃ t * ((b - t) ^ 2 / 2) := by
  have hF : ∀ x ∈ Set.uIcc a b,
      HasDerivAt (fun s : ℝ => f s + f₁ s * (b - s) + f₂ s * ((b - s) ^ 2 / 2))
        (f₃ x * ((b - x) ^ 2 / 2)) x := by
    intro x hx
    have hbx : HasDerivAt (fun s : ℝ => b - s) (-1) x := by
      simpa using (hasDerivAt_id x).const_sub b
    have hbx2 : HasDerivAt (fun s : ℝ => (b - s) ^ 2 / 2) (-(b - x)) x := by
      have h2 : HasDerivAt (fun s : ℝ => (b - s) ^ 2) (2 * (b - x) * (-1)) x := by
        simpa [Pi.pow_def] using hbx.pow 2
      have := h2.div_const 2
      convert this using 1
      ring
    have hterm := ((hf x hx).add ((hf1 x hx).mul hbx)).add ((hf2 x hx).mul hbx2)
    convert hterm using 1
    ring
  have hwc : ContinuousOn (fun t : ℝ => (b - t) ^ 2 / 2) (Set.uIcc a b) := by fun_prop
  have hint : IntervalIntegrable (fun x => f₃ x * ((b - x) ^ 2 / 2)) volume a b :=
    (hc.mul hwc).intervalIntegrable ..
  have hftc := integral_eq_sub_of_hasDerivAt hF hint
  -- `F b = f b`: the `(b−b)` factors vanish, so only the `a` end survives
  simp only [sub_self, mul_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    zero_pow, zero_div, add_zero] at hftc
  linarith [hftc]


end MathlibExt
