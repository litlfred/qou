import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The logarithm of the infinite `q`-Pochhammer product, over `ℂ`

For complex `w`, `r` with `|w| < 1` and `|r| < 1`,

    Σ_{k ≥ 0} -log(1 - w rᵏ) = Σ_{n ≥ 1} wⁿ / (n (1 - rⁿ)),

the series on the right converges absolutely, and its exponential is `Π_{k ≥ 0} (1 - w rᵏ)⁻¹`.

Archimedean step: T2 hasSum_neg_log_one_sub_mul_pow

**Why.** Expand each logarithm in powers of `w`. The double series converges absolutely, so it may be
summed over `k` first, which is a geometric series for each `n`.
-/

set_option autoImplicit false

namespace MathlibExt.LogQPochhammer

open Complex

/-- **The logarithm of `Π (1 - w rᵏ)⁻¹`** as a power series in `w`. -/
theorem hasSum_neg_log_one_sub_mul_pow {w r : ℂ} (hw : ‖w‖ < 1) (hr : ‖r‖ < 1) :
    (Summable fun n : ℕ => w ^ (n + 1) / ((n + 1) * (1 - r ^ (n + 1)))) ∧
    HasSum (fun k : ℕ => -log (1 - w * r ^ k))
      (∑' n : ℕ, w ^ (n + 1) / ((n + 1) * (1 - r ^ (n + 1)))) ∧
    HasProd (fun k : ℕ => (1 - w * r ^ k)⁻¹)
      (exp (∑' n : ℕ, w ^ (n + 1) / ((n + 1) * (1 - r ^ (n + 1))))) := by
  have hk1 : ∀ k : ℕ, ‖w * r ^ k‖ < 1 := fun k => by
    rw [norm_mul, norm_pow]
    exact (mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) hr.le)).trans_lt hw
  let a : ℕ × ℕ → ℂ := fun x => (w * r ^ x.1) ^ (x.2 + 1) / ((x.2 : ℂ) + 1)
  have hnorm : ∀ x, ‖a x‖ ≤ ‖r‖ ^ x.1 * ‖w‖ ^ x.2 := by
    rintro ⟨k, n⟩
    have h1 : ‖(n : ℂ) + 1‖ = (n : ℝ) + 1 := by
      rw [← Nat.cast_succ, norm_natCast]; push_cast; rfl
    have h0 : (0 : ℝ) ≤ ‖r‖ ^ k := by positivity
    have h2 : ‖r‖ ^ k ≤ 1 := pow_le_one₀ (norm_nonneg _) hr.le
    simp only [a]
    rw [norm_div, mul_pow, norm_mul, norm_pow, norm_pow, norm_pow, h1]
    calc ‖w‖ ^ (n + 1) * (‖r‖ ^ k) ^ (n + 1) / ((n : ℝ) + 1)
        ≤ ‖w‖ ^ (n + 1) * (‖r‖ ^ k) ^ (n + 1) :=
          div_le_self (by positivity) (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
      _ ≤ ‖w‖ ^ n * ‖r‖ ^ k := by
          refine mul_le_mul ?_ ?_ (by positivity) (by positivity)
          · rw [pow_succ]; exact mul_le_of_le_one_right (by positivity) hw.le
          · rw [pow_succ]; exact mul_le_of_le_one_left h0 (pow_le_one₀ h0 h2)
      _ = _ := mul_comm _ _
  have hs1 : Summable fun k : ℕ => ‖r‖ ^ k := summable_geometric_of_lt_one (norm_nonneg _) hr
  have hs2 : Summable fun n : ℕ => ‖w‖ ^ n := summable_geometric_of_lt_one (norm_nonneg _) hw
  have ha : Summable a := Summable.of_norm_bounded
    (hs1.mul_of_nonneg hs2 (fun k => pow_nonneg (norm_nonneg _) k)
      fun n => pow_nonneg (norm_nonneg _) n) hnorm
  have hrow : ∀ k : ℕ, HasSum (fun n => a (k, n)) (-log (1 - w * r ^ k)) := fun k => by
    have h := (hasSum_nat_add_iff' 1).2 (hasSum_taylorSeries_neg_log (hk1 k))
    simpa [a] using h
  have hcol : ∀ n : ℕ, HasSum (fun k => a (k, n))
      (w ^ (n + 1) / ((n + 1) * (1 - r ^ (n + 1)))) := fun n => by
    have hrn : ‖r ^ (n + 1)‖ < 1 := by
      rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hr (Nat.succ_ne_zero n)
    have h := (hasSum_geometric_of_norm_lt_one hrn).mul_left (w ^ (n + 1) / ((n : ℂ) + 1))
    convert h using 1
    · funext k
      simp only [a]
      rw [mul_pow, pow_right_comm r k (n + 1)]; ring
    · rw [div_eq_mul_inv, div_eq_mul_inv, mul_inv]; ring
  have h2 := ((Equiv.prodComm ℕ ℕ).hasSum_iff.2 ha.hasSum).prod_fiberwise
    (g := fun n : ℕ => w ^ (n + 1) / ((n + 1) * (1 - r ^ (n + 1)))) hcol
  have hsum : HasSum (fun k : ℕ => -log (1 - w * r ^ k))
      (∑' n : ℕ, w ^ (n + 1) / ((n + 1) * (1 - r ^ (n + 1)))) := by
    rw [h2.tsum_eq]; exact ha.hasSum.prod_fiberwise hrow
  refine ⟨h2.summable, hsum, (congrArg (HasProd · _ _) (funext fun k => ?_)).mp hsum.cexp⟩
  have h0 : 1 - w * r ^ k ≠ 0 := fun h => by
    have hk := hk1 k
    rw [← sub_eq_zero.1 h, norm_one] at hk
    exact lt_irrefl _ hk
  rw [Function.comp, exp_neg, exp_log h0]

end MathlibExt.LogQPochhammer
