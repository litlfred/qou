import Mathlib.Tactic
import QOU.Core.BraneTowerResolvent

/-!
# BraneTowerResolvent: the archimedean step

The algebraic part of this module lives in `QOU.Core.BraneTowerResolvent` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `alternatingTower_hasSum` (kept with it, because their statements or proofs are analytic or use it: `resolventMode_sub_le`, `plusTower_not_summable`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 alternatingTower_hasSum
-/
namespace QOU.Observations.BraneTowerResolvent

theorem resolventMode_sub_le (x : ℝ) (hx : 0 ≤ x) :
    |resolventMode x - x| ≤ x ^ 2 := by
  unfold resolventMode
  have h1 : (0 : ℝ) < 1 + x := by linarith
  have heq : x / (1 + x) - x = -(x ^ 2 / (1 + x)) := by
    field_simp
    ring
  rw [heq, abs_neg, abs_of_nonneg (by positivity)]
  rw [div_le_iff₀ h1]
  nlinarith [sq_nonneg x]

/-- For `0 ≤ x < 1`, the alternating tower `Σ_{n≥0} (−1)ⁿ x^{n+1}` sums to `x/(1+x)`. -/
theorem alternatingTower_hasSum (x : ℝ) (hx : 0 ≤ x) (hx1 : x < 1) :
    HasSum (fun n : ℕ => (-1) ^ n * x ^ (n + 1)) (resolventMode x) := by
  have habs : |(-x)| < 1 := by rw [abs_neg, abs_of_nonneg hx]; exact hx1
  have hg := (hasSum_geometric_of_abs_lt_one habs).mul_left x
  have hfun : (fun n : ℕ => x * (-x) ^ n) = fun n : ℕ => (-1) ^ n * x ^ (n + 1) := by
    funext n
    rw [neg_pow, pow_succ]
    ring
  rw [hfun] at hg
  have hval : x * (1 - -x)⁻¹ = resolventMode x := by
    unfold resolventMode
    rw [sub_neg_eq_add, div_eq_mul_inv]
  rwa [hval] at hg

/-- With all-plus signs the tower on a mode with `x ≥ 1` does not converge. -/
theorem plusTower_not_summable (x : ℝ) (hx : 1 ≤ x) :
    ¬ Summable (fun n : ℕ => x ^ n) := by
  rw [summable_geometric_iff_norm_lt_one, Real.norm_eq_abs, abs_of_nonneg (by linarith)]
  linarith

end QOU.Observations.BraneTowerResolvent
