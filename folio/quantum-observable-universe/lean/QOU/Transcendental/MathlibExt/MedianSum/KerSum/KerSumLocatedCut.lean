import QOU.Transcendental.MathlibExt.MedianSum.KerSum.KerSumTermLe
import QOU.Transcendental.Core.InvSquareRateLocatedCut.ConvergesToTsumOfAbsLeInvSq
import Mathlib.Analysis.PSeries

/-!
# A kernel sum is a pair of located cuts

If `|b_m| m^{-ℓ-1} ≤ B / (m + 1)²`, the terms of `kerSum b α R u` with `2|u| ≤ |α|` are at most a
constant times `1 / (m + 1)²`. So the partial sums converge with an explicit rate.

Archimedean step: T2 convergesTo_kerSum
-/

set_option autoImplicit false

open Complex QOU.Core.CutLimit QOU.Transcendental.InvSquareRateLocatedCut

namespace MathlibExt.MedianSum

/-- **`kerSum` is a pair of located cuts**, after division by a constant `D > 0` which bounds the
terms, with the inverse-square rate. -/
theorem convergesTo_kerSum {b : ℕ → ℂ} (hb0 : b 0 = 0) {α : ℂ} (hα : α ≠ 0) {R : ℂ → ℂ} {ℓ : ℕ}
    {C B D : ℝ} (hR : ∀ x : ℂ, ‖x‖ ≤ 1 / 2 → ‖R x‖ ≤ C * ‖x‖ ^ ℓ)
    (hb : ∀ m : ℕ, ‖b m‖ / (m : ℝ) ^ (ℓ + 1) ≤ B / ((m : ℝ) + 1) ^ 2) {u : ℂ}
    (hu : 2 * ‖u‖ ≤ ‖α‖) (hD0 : 0 < D) (hD : |C| * ‖u‖ ^ ℓ / ‖α‖ ^ (ℓ + 1) * B ≤ D) :
    ConvergesTo (fun N => ∑ m ∈ Finset.range N, (b m / (α * m) * R (u / (α * m)) / D).re)
      (kerSum b α R u / D).re ∧
    ConvergesTo (fun N => ∑ m ∈ Finset.range N, (b m / (α * m) * R (u / (α * m)) / D).im)
      (kerSum b α R u / D).im := by
  have hle : ∀ m : ℕ, ‖b m / (α * m) * R (u / (α * m)) / D‖ ≤ 1 / ((m : ℝ) + 1) ^ 2 := fun m => by
    rw [norm_div, Complex.norm_real, Real.norm_of_nonneg hD0.le, div_le_iff₀ hD0]
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp [hb0, hD0.le]
    have h1 := kerSum_term_le hb0 hα hR (le_refl ‖u‖) (m := m) (hu.trans (by
      have : (1 : ℝ) ≤ m := by exact_mod_cast h0
      nlinarith [norm_nonneg α]))
    refine h1.trans ((mul_le_mul_of_nonneg_left (hb m) (by positivity)).trans ?_)
    rw [← mul_div_assoc, one_div, inv_mul_eq_div]
    exact div_le_div_of_nonneg_right hD (by positivity)
  have hs : Summable fun m : ℕ => b m / (α * m) * R (u / (α * m)) / D := by
    refine Summable.of_norm_bounded ?_ hle
    have h1 := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 one_lt_two)
    exact h1.congr fun m => by push_cast; rfl
  have hk : kerSum b α R u / D = ∑' m : ℕ, b m / (α * m) * R (u / (α * m)) / D := by
    rw [kerSum, tsum_div_const]
  rw [hk, re_tsum hs, im_tsum hs]
  exact ⟨convergesTo_tsum_of_abs_le_inv_sq fun m =>
    (abs_re_le_norm _).trans (hle m),
    convergesTo_tsum_of_abs_le_inv_sq fun m =>
    (abs_im_le_norm _).trans (hle m)⟩

end MathlibExt.MedianSum
