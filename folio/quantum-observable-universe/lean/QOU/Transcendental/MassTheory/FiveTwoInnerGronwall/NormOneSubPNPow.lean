import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall.NormPNPow

/-!
# `FiveTwoInnerGronwall`, step 4 of 11: `norm_one_sub_pN_pow`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerGronwall` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerGronwall.lean`.

Archimedean step: T3 norm_one_sub_pN_pow
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem norm_one_sub_pN_pow {N k : ℕ} (hk : k ≤ 2 * N) :
    ‖1 - pN N ^ k‖ = 2 * Real.sin ((k : ℝ) * π / ((2 * N : ℕ) : ℝ)) := by
  rw [pN_pow, QOU.Knot.norm_one_sub_exp_ofReal_mul_I]
  rcases Nat.eq_zero_or_pos N with h | h
  · subst h; simp
  have hNR : (0 : ℝ) < N := by exact_mod_cast h
  have hx : -((k : ℝ) * π / N) / 2 = -((k : ℝ) * π / ((2 * N : ℕ) : ℝ)) := by
    push_cast; field_simp
  rw [hx, Real.sin_neg, abs_neg, abs_of_nonneg]
  apply Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
  have hk' : (k : ℝ) ≤ 2 * N := by exact_mod_cast hk
  rw [div_le_iff₀ (by push_cast; positivity)]; push_cast; nlinarith [Real.pi_pos]

end QOU.Knot.FiveTwoHorn
