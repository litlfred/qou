import QOU.Transcendental.BraidsAndKnots.SmallHbar.NormSubOneLe
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 11 of 12: `norm_Φ_sub_one_lt_half`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_Φ_sub_one_lt_half
-/

namespace QOU.KZ.SmallHbar
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ
section Associator
open QOU.KZ.KZPentagon
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R] [NormOneClass R]

/-- **Explicit radius.** If `‖A‖, ‖B‖ ≤ 1/12`, then `‖Φ(A, B) − 1‖ < 1/2`. -/
theorem norm_Φ_sub_one_lt_half (A B : R) (hA : NonResonant A) (hB : NonResonant B) {a : ℝ}
    (hAa : ‖A‖ ≤ a) (hBa : ‖B‖ ≤ a) (ha : a ≤ 1 / 12) :
    ‖Φ A B hA hB - 1‖ < 1 / 2 := by
  have ha0 : 0 ≤ a := (norm_nonneg _).trans hAa
  refine (norm_Φ_sub_one_le A B hA hB hAa hBa (by linarith)).trans_lt ?_
  have hl : Real.log 2 ≤ 1 := by
    have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 2 by norm_num); linarith
  have he : Real.exp (Real.log 2 * a) ≤ 12 / 11 := by
    have hx : Real.log 2 * a ≤ 1 / 12 := by nlinarith [Real.log_nonneg one_le_two]
    have hx0 : 0 ≤ Real.log 2 * a := mul_nonneg (Real.log_nonneg one_le_two) ha0
    rcases hx0.eq_or_lt with h | h
    · rw [← h, Real.exp_zero]; norm_num
    · calc Real.exp (Real.log 2 * a) ≤ 1 / (1 - Real.log 2 * a) :=
            (Real.exp_bound_div_one_sub_of_interval' h (by linarith)).le
        _ ≤ 12 / 11 := by rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith
  have h1 : a / (1 - 3 * a) ≤ 1 / 9 := by
    rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith
  have h2 : a / (1 - 4 * a) ≤ 1 / 8 := by
    rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith
  have he1 : 0 ≤ 1 + (Real.exp (Real.log 2 * a) - 1) := by linarith [Real.exp_pos (Real.log 2 * a)]
  have hp1 : 0 ≤ 1 + a / (1 - 4 * a) := by have := div_nonneg ha0 (show (0:ℝ) ≤ 1 - 4 * a by linarith); linarith
  have hp2 : 0 ≤ 1 + a / (1 - 3 * a) := by have := div_nonneg ha0 (show (0:ℝ) ≤ 1 - 3 * a by linarith); linarith
  calc (1 + (Real.exp (Real.log 2 * a) - 1)) * (1 + a / (1 - 4 * a)) * (1 + a / (1 - 3 * a)) *
        (1 + (Real.exp (Real.log 2 * a) - 1)) - 1
      ≤ (12 / 11) * (1 + 1 / 8) * (1 + 1 / 9) * (12 / 11) - 1 := by
        gcongr <;> linarith
    _ < 1 / 2 := by norm_num

end Associator

end QOU.KZ.SmallHbar
