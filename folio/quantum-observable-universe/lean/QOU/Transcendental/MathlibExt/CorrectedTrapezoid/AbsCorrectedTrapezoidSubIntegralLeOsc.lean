import QOU.Transcendental.MathlibExt.CorrectedTrapezoid.AbsIntegralWeightSqDeriv2MulLe
import QOU.Transcendental.MathlibExt.TrapezoidRule

/-!
# `CorrectedTrapezoid`, step 9 of 9: `abs_corrected_trapezoid_sub_integral_le_osc`

Split from `QOU.Transcendental.MathlibExt.CorrectedTrapezoid` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_corrected_trapezoid_sub_integral_le_osc
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-- **The order-2 error bound driven by the oscillation of `g″`.**

    |trapezoid − B₂-correction − ∫| ≤ (b−a)³·D/12   when |g″ − g″(a)| ≤ D.

Compare `abs_corrected_trapezoid_sub_integral_le`, which needs `sup|g⁗|`.  This
version needs only how much `g″` MOVES across the cell, which is what telescopes
when `g″` is monotone. -/
theorem abs_corrected_trapezoid_sub_integral_le_osc
    {g g₁ g₂ : ℝ → ℝ} {a b D : ℝ} (hab : a ≤ b)
    (hg : ∀ x ∈ Set.uIcc a b, HasDerivAt g (g₁ x) x)
    (hg1 : ∀ x ∈ Set.uIcc a b, HasDerivAt g₁ (g₂ x) x)
    (hc2 : ContinuousOn g₂ (Set.uIcc a b))
    (hD : ∀ x ∈ Set.uIcc a b, |g₂ x - g₂ a| ≤ D) :
    |(b - a) / 2 * (g a + g b) - (b - a) ^ 2 / 12 * (g₁ b - g₁ a)
        - ∫ x in a..b, g x|
      ≤ (b - a) ^ 3 * D / 12 := by
  have hid := integral_eq_corrected_trapezoid_sub_deriv2 hg hg1 hc2
  have hbd := abs_integral_weight_sq_deriv2_mul_le hab hc2 hD
  have hrw : (b - a) / 2 * (g a + g b) - (b - a) ^ 2 / 12 * (g₁ b - g₁ a)
      - ∫ x in a..b, g x
      = -(1 / 24) * ∫ x in a..b,
          (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * g₂ x := by
    rw [hid]; ring
  rw [hrw, abs_mul]
  have h24 : |-(1 : ℝ) / 24| = 1 / 24 := by norm_num
  rw [show -(1 / 24 : ℝ) = -(1 : ℝ) / 24 by norm_num, h24]
  linarith

end MathlibExt
