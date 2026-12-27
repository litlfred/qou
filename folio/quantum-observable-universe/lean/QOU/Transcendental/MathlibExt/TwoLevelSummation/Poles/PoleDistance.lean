import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.PhiRegDifferentiableAt

/-!
# Poles and growth of the `q`-Borel transform of the square: `pole_distance`

A step of `Poles`.

Archimedean step: T2 pole_distance
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

/-- A disc about `q^m` whose boundary stays away from all poles. -/
theorem pole_distance (hq : 1 < ‖q‖) : ∃ r : ℝ, 0 < r ∧ r ≤ 1 / 2 ∧ ∀ (m n : ℕ) (ξ : ℂ),
    ‖ξ - q ^ m‖ ≤ r * ‖q‖ ^ m → (n ≠ m → r / 8 * ‖ξ‖ ≤ ‖ξ - q ^ n‖ ∧ ξ ≠ q ^ n) := by
  set Q := ‖q‖
  set r := min (1 / 2) ((Q - 1) / 4) with hr
  have r0 : 0 < r := by rw [hr]; have : 0 < Q - 1 := by linarith
                        positivity
  have r1 : r ≤ 1 / 2 := min_le_left _ _
  have r2 : r ≤ (Q - 1) / 4 := min_le_right _ _
  have hQ : (1 + r) ^ 2 ≤ Q := by nlinarith
  refine ⟨r, r0, r1, fun m n ξ hξ hn => ?_⟩
  have hm : 0 < Q ^ m := by positivity
  have h1 : ‖ξ‖ ≤ (1 + r) * Q ^ m := by
    have := norm_sub_norm_le ξ (q ^ m); rw [norm_pow] at this; linarith
  have h2 : (1 - r) * Q ^ m ≤ ‖ξ‖ := by
    have := norm_sub_norm_le (q ^ m) ξ; rw [norm_pow, norm_sub_rev] at this; linarith
  have key : r / 8 * ‖ξ‖ ≤ ‖ξ - q ^ n‖ := by
    rcases lt_or_gt_of_ne hn with h | h
    · have h3 : Q * Q ^ n ≤ Q ^ m := by rw [← pow_succ']; exact pow_le_pow_right₀ hq.le h
      have h4 := norm_sub_norm_le ξ (q ^ n)
      rw [norm_pow] at h4
      have h5 : (1 + r) ^ 2 * Q ^ n ≤ Q ^ m :=
          (mul_le_mul_of_nonneg_right hQ (by positivity)).trans h3
      have h6 : 0 < Q ^ n := by positivity
      change r / 8 * ‖ξ‖ ≤ _
      have h7 : Q ^ n ≤ (1 - r / 8) * ((1 - r) * Q ^ m) := by
        have : 1 ≤ (1 - r / 8) * (1 - r) * (1 + r) ^ 2 :=
            by nlinarith [mul_pos r0 r0, mul_pos (mul_pos r0 r0) r0]
        nlinarith [mul_nonneg (mul_nonneg (by linarith : (0:ℝ) ≤ 1 - r / 8)
            (by linarith : (0:ℝ) ≤ 1 - r)) (sub_nonneg.2 h5)]
      nlinarith
    · have h3 : Q * Q ^ m ≤ Q ^ n := by rw [← pow_succ']; exact pow_le_pow_right₀ hq.le h
      have h4 := norm_sub_norm_le (q ^ n) ξ
      rw [norm_pow, norm_sub_rev] at h4
      have h5 : (1 + r) ^ 2 * Q ^ m ≤ Q ^ n :=
          (mul_le_mul_of_nonneg_right hQ (by positivity)).trans h3
      nlinarith [mul_pos r0 hm, mul_pos (mul_pos r0 r0) hm]
  refine ⟨key, fun h0 => ?_⟩
  rw [h0, sub_self, norm_zero, ← h0] at key
  have : 0 < ‖ξ‖ := lt_of_lt_of_le (by nlinarith) h2
  nlinarith

end MathlibExt.TwoLevel
