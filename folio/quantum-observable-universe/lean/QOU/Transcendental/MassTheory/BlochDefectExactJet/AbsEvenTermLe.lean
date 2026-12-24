import QOU.Transcendental.MassTheory.BlochDefectExactJet.AbsJetCoeffEvenLe

/-!
# `BlochDefectExactJet`, step 5 of 6: `abs_evenTerm_le`

Split from `QOU.Transcendental.MassTheory.BlochDefectExactJet` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochDefectExactJet.lean`.

Archimedean step: T3 abs_evenTerm_le
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BlochDefectExactJet

open Real
open QOU.Core.BlochDefectJet
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)

/-- **Term bound.** `|e_{2m+4} x^{2m+4}| ≤ (π² x²/72)·r^{m+1}`, `r = (x/2π)²`. -/
theorem abs_evenTerm_le (x : ℝ) (m : ℕ) :
    |evenTerm x m| ≤ π ^ 2 * x ^ 2 / 72 * ((x / (2 * π)) ^ 2) ^ (m + 1) := by
  unfold evenTerm
  have hpi : 0 < π := pi_pos
  rw [abs_mul, abs_pow]
  have hc := abs_jetCoeff_even_le m
  have hden : (24 : ℝ) ≤ (2 * m + 2) * (2 * m + 3) * (2 * m + 4) := by
    have h0 : (0 : ℝ) ≤ m := m.cast_nonneg
    nlinarith [mul_nonneg h0 h0, mul_nonneg (mul_nonneg h0 h0) h0]
  have hxp : |x| ^ (2 * m + 4) = x ^ 2 * (x ^ 2) ^ (m + 1) := by
    rw [pow_abs, show 2 * m + 4 = 2 * (m + 2) by ring, pow_mul, abs_pow, abs_sq, ← pow_succ']
  rw [hxp]
  have hx0 : 0 ≤ x ^ 2 * (x ^ 2) ^ (m + 1) := by positivity
  calc |(jetCoeff (2 * m + 4) : ℝ)| * (x ^ 2 * (x ^ 2) ^ (m + 1))
      ≤ π ^ 2 / 3 / ((2 * m + 2) * (2 * m + 3) * (2 * m + 4) * (2 * π) ^ (2 * m + 2)) *
          (x ^ 2 * (x ^ 2) ^ (m + 1)) := mul_le_mul_of_nonneg_right hc hx0
    _ ≤ π ^ 2 / 3 / (24 * (2 * π) ^ (2 * m + 2)) * (x ^ 2 * (x ^ 2) ^ (m + 1)) := by
        gcongr
    _ = π ^ 2 * x ^ 2 / 72 * ((x / (2 * π)) ^ 2) ^ (m + 1) := by
        rw [div_pow, div_pow, show 2 * m + 2 = 2 * (m + 1) by ring, pow_mul]
        field_simp
        ring

end BlochDefectExactJet
end QOU.Archimedean
