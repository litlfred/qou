/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.TaylorRemainderFour.AbsIntegralFourWeightMulLe

/-!
# `TaylorRemainderFour`, step 3: `taylor_four_integral_remainder`

Split from `QOU.Transcendental.MathlibExt.TaylorRemainderFour` so that each module carries one archimedean step.

Archimedean step: T3 taylor_four_integral_remainder
-/

namespace MathlibExt

open Real MeasureTheory intervalIntegral

/-- **Taylor to fourth order, integral remainder.** -/
theorem taylor_four_integral_remainder {f f₁ f₂ f₃ f₄ f₅ : ℝ → ℝ} {a b : ℝ}
    (hf : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f₁ x) x)
    (hf1 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₁ (f₂ x) x)
    (hf2 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₂ (f₃ x) x)
    (hf3 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₃ (f₄ x) x)
    (hf4 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₄ (f₅ x) x)
    (hc : ContinuousOn f₅ (Set.uIcc a b)) :
    f b = f a + f₁ a * (b - a) + f₂ a * ((b - a) ^ 2 / 2) + f₃ a * ((b - a) ^ 3 / 6)
      + f₄ a * ((b - a) ^ 4 / 24)
      + ∫ t in a..b, f₅ t * ((b - t) ^ 4 / 24) := by
  have hF : ∀ x ∈ Set.uIcc a b,
      HasDerivAt (fun s : ℝ => f s + f₁ s * (b - s) + f₂ s * ((b - s) ^ 2 / 2)
          + f₃ s * ((b - s) ^ 3 / 6) + f₄ s * ((b - s) ^ 4 / 24))
        (f₅ x * ((b - x) ^ 4 / 24)) x := by
    intro x hx
    have hbx : HasDerivAt (fun s : ℝ => b - s) (-1) x := by
      simpa using (hasDerivAt_id x).const_sub b
    have hp : ∀ n : ℕ, HasDerivAt (fun s : ℝ => (b - s) ^ (n + 1))
        ((n + 1 : ℕ) * (b - x) ^ n * (-1)) x := fun n => by first | exact hbx.pow (n + 1) | simpa [Function.comp_def] using hbx.pow (n + 1) | (convert hbx.pow (n + 1) using 2 <;> simp [Function.comp_def])
    have h2 := (hp 1).div_const 2
    have h3 := (hp 2).div_const 6
    have h4 := (hp 3).div_const 24
    have hterm := ((((hf x hx).add ((hf1 x hx).mul hbx)).add ((hf2 x hx).mul h2)).add
      ((hf3 x hx).mul h3)).add ((hf4 x hx).mul h4)
    convert hterm using 1
    push_cast
    ring
  have hwc : ContinuousOn (fun t : ℝ => (b - t) ^ 4 / 24) (Set.uIcc a b) := by fun_prop
  have hint : IntervalIntegrable (fun x => f₅ x * ((b - x) ^ 4 / 24)) volume a b :=
    (hc.mul hwc).intervalIntegrable ..
  have hftc := integral_eq_sub_of_hasDerivAt hF hint
  simp only [sub_self, mul_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    zero_pow, zero_div, add_zero] at hftc
  linarith [hftc]

end MathlibExt
