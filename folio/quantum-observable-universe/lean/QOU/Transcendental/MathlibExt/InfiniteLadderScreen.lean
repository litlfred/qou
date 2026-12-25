/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# An infinite ladder `∏ (1 + a_k)` stays within a finite factor of `1`

Backs `prop:infinite-ladder-screen`. For `|a_k| ≤ 1/2` and `∑ |a_k| < ∞` the product converges
unconditionally, is positive, and lies between `Λ⁻¹` and `Λ` for `Λ = ∏ (1 + 2 |a_k|) ≤ exp (2 ∑ |a_k|)`.
The last clause gives the hypothesis for `a_k = c_k uᵏ` when `|c_k| ≤ M rᵏ` and `r |u| < 1`.

Archimedean step: T2 infinite_ladder_screen
-/

set_option autoImplicit false

open Filter Topology

namespace MathlibExt.InfiniteLadderScreen

/-- **The infinite ladder.** -/
theorem infinite_ladder_screen :
    (∀ {ι : Type*} (a : ι → ℝ), (∀ k, |a k| ≤ 1 / 2) → Summable (fun k => |a k|) →
      Multipliable (fun k => 1 + a k) ∧ Multipliable (fun k => 1 + 2 * |a k|) ∧
      0 < ∏' k, (1 + a k) ∧ 1 ≤ (∏' k, (1 + 2 * |a k|)) * ∏' k, (1 + a k) ∧
      ∏' k, (1 + a k) ≤ ∏' k, (1 + 2 * |a k|) ∧
      ∏' k, (1 + 2 * |a k|) ≤ Real.exp (2 * ∑' k, |a k|)) ∧
    ∀ (c : ℕ → ℝ) (M r u : ℝ), 0 ≤ r → (∀ k, |c k| ≤ M * r ^ k) → r * |u| < 1 →
      Summable fun k => |c k * u ^ k| := by
  refine ⟨fun {ι} a ha hs => ?_, fun c M r u hr hc hu => ?_⟩
  · have h1 : Multipliable fun k => 1 + a k := multipliable_one_add_of_summable (by simpa using hs)
    have h2 : Multipliable fun k => 1 + 2 * |a k| :=
      multipliable_one_add_of_summable (by simpa [abs_mul] using hs.mul_left 2)
    have hpos : ∀ k, 0 < 1 + a k := fun k => by
      have := neg_abs_le (a k); have := ha k; linarith
    have h3 : 1 ≤ (∏' k, (1 + 2 * |a k|)) * ∏' k, (1 + a k) := by
      refine ge_of_tendsto (h2.hasProd.mul h1.hasProd) (Eventually.of_forall fun s => ?_)
      refine Finset.prod_induction _ (1 ≤ ·) (fun _ _ => one_le_mul_of_one_le_of_one_le) le_rfl
        fun k _ => ?_
      show 1 ≤ (1 + 2 * |a k|) * (1 + a k)
      have h4 := neg_abs_le (a k)
      have h5 := ha k
      have h6 := abs_nonneg (a k)
      nlinarith
    have h7 : ∏' k, (1 + a k) ≤ ∏' k, (1 + 2 * |a k|) :=
      le_of_tendsto_of_tendsto' h1.hasProd h2.hasProd fun s =>
        Finset.prod_le_prod₀ (fun k _ => (hpos k).le) fun k _ => by
          have := le_abs_self (a k); have := abs_nonneg (a k); linarith
    have h8 : 0 ≤ ∏' k, (1 + a k) :=
      ge_of_tendsto h1.hasProd (Eventually.of_forall fun s => Finset.prod_nonneg fun k _ => (hpos k).le)
    refine ⟨h1, h2, h8.lt_of_ne fun h => ?_, h3, h7, ?_⟩
    · rw [← h, mul_zero] at h3; linarith
    · refine le_of_tendsto h2.hasProd (Eventually.of_forall fun s => ?_)
      calc ∏ k ∈ s, (1 + 2 * |a k|) ≤ ∏ k ∈ s, Real.exp (2 * |a k|) :=
            Finset.prod_le_prod₀ (fun k _ => by positivity) fun k _ => by
              have := Real.add_one_le_exp (2 * |a k|); linarith
        _ = Real.exp (2 * ∑ k ∈ s, |a k|) := by rw [← Real.exp_sum, Finset.mul_sum]
        _ ≤ _ := Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left
            (hs.sum_le_tsum s fun k _ => abs_nonneg _) zero_le_two)
  · refine Summable.of_nonneg_of_le (fun k => abs_nonneg _) (fun k => ?_)
      ((summable_geometric_of_lt_one (by positivity) hu).mul_left M)
    rw [abs_mul, abs_pow, mul_pow, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right (hc k) (by positivity)

end MathlibExt.InfiniteLadderScreen
