/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.TaylorRemainder
import QOU.Transcendental.MathlibExt.TaylorRemainder.AbsTaylorTwoLe
import QOU.Transcendental.MathlibExt.TaylorRemainderFour.TaylorFourIntegralRemainder

/-!
# Taylor's theorem to fourth order, in the `HasDerivAt`-chain shape

The order-4 analogue of `MathlibExt.TaylorRemainder` (same single-FTC proof, against
`F t = Σ_{i≤4} fᵢ t (b−t)^i/i!`, whose derivative telescopes to `f₅ t (b−t)⁴/24`).
The weight `(b−t)⁴/24` is nonnegative on both sides of `a`, so the bound has the same
shape as the order-2 one, with the sharp constant `1/120`.

Archimedean step: T3 abs_taylor_four_le
-/

namespace MathlibExt

open Real MeasureTheory intervalIntegral




/-- **Taylor to fourth order, with an explicit `O(|b−a|⁵)` bound.** -/
theorem abs_taylor_four_le {f f₁ f₂ f₃ f₄ f₅ : ℝ → ℝ} {a b M : ℝ}
    (hf : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f₁ x) x)
    (hf1 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₁ (f₂ x) x)
    (hf2 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₂ (f₃ x) x)
    (hf3 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₃ (f₄ x) x)
    (hf4 : ∀ x ∈ Set.uIcc a b, HasDerivAt f₄ (f₅ x) x)
    (hc : ContinuousOn f₅ (Set.uIcc a b))
    (hM : ∀ x ∈ Set.uIcc a b, |f₅ x| ≤ M) :
    |f b - (f a + f₁ a * (b - a) + f₂ a * ((b - a) ^ 2 / 2) + f₃ a * ((b - a) ^ 3 / 6)
        + f₄ a * ((b - a) ^ 4 / 24))| ≤ M * |b - a| ^ 5 / 120 := by
  have hid := taylor_four_integral_remainder hf hf1 hf2 hf3 hf4 hc
  have hsub : f b - (f a + f₁ a * (b - a) + f₂ a * ((b - a) ^ 2 / 2)
        + f₃ a * ((b - a) ^ 3 / 6) + f₄ a * ((b - a) ^ 4 / 24))
      = ∫ t in a..b, f₅ t * ((b - t) ^ 4 / 24) := by linarith [hid]
  rw [hsub]
  exact abs_integral_four_weight_mul_le hM hc

end MathlibExt
