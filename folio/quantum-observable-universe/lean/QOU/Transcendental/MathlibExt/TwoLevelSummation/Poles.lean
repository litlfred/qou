import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.PhiOrder

/-!
# Poles and growth of the `q`-Borel transform of the square

The function `phi` is analytic off `q^ℕ`, has a simple pole at each `q^m`, and grows at most with order two.

Archimedean step: T2 phi_growth_two
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

/-- The growth order is at most two. -/
theorem phi_growth_two (hq : 1 < ‖q‖) :
    HasQExpGrowth q {ξ | ∀ n : ℕ, ξ ≠ q ^ n} (phi q) 2 := by
  intro ρ hρ
  refine ⟨2 + 2 / ρ, by positivity, 1, one_pos, fun ξ hξ h0 h => ?_⟩
  have hx := norm_pos_iff.2 h0
  set b := ‖q‖ ^ (1 / (2 : ℝ)) with hb
  have hb1 : 1 < b := Real.one_lt_rpow hq (by norm_num)
  have hb2 : b ^ 2 = ‖q‖ := by
    rw [hb, ← Real.rpow_natCast, ← Real.rpow_mul (by linarith)]; norm_num
  rw [one_mul]
  have hs := summable_realTheta hb1 hx
  have hgs := summable_gauss hq (norm_nonneg ξ)
  have hle : ∑' n : ℕ, (‖q‖ ^ n ^ 2)⁻¹ * ‖ξ‖ ^ (2 * n) ≤ realTheta b ‖ξ‖ := by
    refine hgs.tsum_le_tsum_of_inj (fun n : ℕ => (2 * n : ℤ)) (fun a b h => by simpa using h)
      (fun c _ => by positivity) (fun n => ?_) hs
    have e : (2 * n : ℤ) * (2 * n - 1) / 2 = n * (2 * n - 1) := by
      rw [mul_assoc, Int.mul_ediv_cancel_left _ two_ne_zero]
    simp only [e]
    rw [← hb2, ← pow_mul, show ‖ξ‖ ^ (2 * (n : ℤ)) =
        ‖ξ‖ ^ (2 * n) by exact_mod_cast zpow_natCast ‖ξ‖ (2 * n)]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    rw [← zpow_natCast, ← zpow_neg]
    refine zpow_le_zpow_right₀ hb1.le ?_
    push_cast; nlinarith [Int.natCast_nonneg n]
  have hpos : 0 < realTheta b ‖ξ‖ := hs.tsum_pos (fun n => by positivity) 0 (by simp)
  have h1 : ‖phi q ξ‖ ≤ (1 + 2 / ρ) * ∑' n : ℕ, (‖q‖ ^ n ^ 2)⁻¹ * ‖ξ‖ ^ (2 * n) := by
    rw [← tsum_mul_left]
    refine tsum_of_norm_bounded (hgs.mul_left _).hasSum fun n =>
        norm_phiTerm_le hq hρ n ?_ (hξ n).symm
    have h2 := h (q ^ n) (by simp)
    rwa [show 1 - q ^ n / ξ =
        (ξ - q ^ n) / ξ by field_simp, norm_div, le_div_iff₀ hx, norm_sub_rev] at h2
  calc ‖phi q ξ‖ ≤ (1 + 2 / ρ) * realTheta b ‖ξ‖ := h1.trans (by gcongr)
    _ < (2 + 2 / ρ) * realTheta b ‖ξ‖ := by gcongr; norm_num

end MathlibExt.TwoLevel
