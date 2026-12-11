import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall.NormOneSubPNPow

/-!
# `FiveTwoInnerGronwall`, step 5 of 11: `norm_one_add_pN_pow`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerGronwall` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerGronwall.lean`.

Archimedean step: T3 norm_one_add_pN_pow
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem norm_one_add_pN_pow {N k : ℕ} (hN : N ≠ 0) (hk : k ≤ N) :
    ‖1 + pN N ^ k‖ = 2 * Real.cos ((k : ℝ) * π / (2 * N)) := by
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have h1 : 1 + pN N ^ k = 1 - Complex.exp (((π - (k : ℝ) * π / N) : ℝ) * Complex.I) := by
    rw [pN_pow]
    have : Complex.exp (((π - (k : ℝ) * π / N) : ℝ) * Complex.I)
        = Complex.exp (π * Complex.I) * Complex.exp (((-((k : ℝ) * π / N)) : ℝ) * Complex.I) := by
      rw [← Complex.exp_add]; congr 1; push_cast; ring
    rw [this, Complex.exp_pi_mul_I]; ring
  rw [h1, QOU.Knot.norm_one_sub_exp_ofReal_mul_I]
  have hx : (π - (k : ℝ) * π / N) / 2 = π / 2 - (k : ℝ) * π / (2 * N) := by field_simp
  rw [hx, Real.sin_pi_div_two_sub, abs_of_nonneg]
  apply Real.cos_nonneg_of_mem_Icc
  have hk' : (k : ℝ) ≤ N := by exact_mod_cast hk
  constructor
  · have : 0 ≤ (k : ℝ) * π / (2 * N) := by positivity
    linarith [Real.pi_pos]
  · rw [div_le_iff₀ (by positivity)]; nlinarith [Real.pi_pos]

end QOU.Knot.FiveTwoHorn
