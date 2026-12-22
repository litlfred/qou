import QOU.Core.QPochhammerResonanceSplit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The regularised log-sum past the branch point, written with completed products

Bean `qou-icx5`. Take `0 < x < 1 < q`. The factors `1 - x qᵏ` are positive while `x qᵏ < 1`
and negative afterwards. `regSum` adds `log (1 - x qᵏ)` over the positive factors and
`log (1 - (x qᵏ)⁻¹)` over the negative ones: a negative factor is `-(x qᵏ)(1 - (x qᵏ)⁻¹)`,
and the regularisation drops the pole `log (x qᵏ)` and the phase `iπ`.

Read both halves outward from the crossing, in powers of `p = q⁻¹ < 1`. The negative half is
a product `∏ (1 - z pʲ)`. The positive half is a truncated product `∏_{j ≤ K} (1 - w pʲ)`,
and the missing part of it is the product with argument `x p`. So each half is made of
products of the kind whose limit is known.
-/

set_option autoImplicit false

namespace QOU.Archimedean
open _root_.QPochhammer
open QOU.QPochhammer.ResonanceSplit
open Finset

/-- The regularised log-sum: `log (1 - x qᵏ)` below the branch point `x qᵏ = 1`, and
`log (1 - (x qᵏ)⁻¹)` above it. -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
noncomputable def regSum (x q : ℝ) (n : ℕ) : ℝ :=
  ∑ k ∈ range n, if x * q ^ k < 1 then Real.log (1 - x * q ^ k)
    else Real.log (1 - (x * q ^ k)⁻¹)

/-- **The exact split.** Let `w = x qᴷ < 1 < x q^(K+1)` and `z = (x q^(K+1))⁻¹`, `p = q⁻¹`.
For every `N`, the regularised sum over `K + m + 2` factors is a combination of three
products with ratio `p` and of three single logarithms. -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
theorem regSum_split {x q p w z : ℝ} {K : ℕ} (hx0 : 0 < x) (hx1 : x < 1) (hq : 1 < q)
    (hp : p = q⁻¹) (hw : w = x * q ^ K) (hz : z = (x * q ^ (K + 1))⁻¹)
    (hw1 : w < 1) (hz1 : z < 1) (m N : ℕ) :
    regSum x q (K + 1 + (m + 1))
      = Real.log (1 - w) + Real.log (1 - z) + Real.log (1 - x)
        + Real.log (partialProductLocal p x (N + 1))
        - Real.log (partialProductLocal p (w * p) (K + N))
        - Real.log (partialProductLocal p (z * p) m) := by
  have hq0 : 0 < q := by linarith
  have hp0 : 0 < p := hp ▸ inv_pos.2 hq0
  have hp1 : p < 1 := hp ▸ inv_lt_one_of_one_lt₀ hq
  have hqp : q * p = 1 := by rw [hp]; exact mul_inv_cancel₀ hq0.ne'
  have hw0 : 0 < w := hw ▸ mul_pos hx0 (pow_pos hq0 _)
  have hz0 : 0 < z := hz ▸ inv_pos.2 (mul_pos hx0 (pow_pos hq0 _))
  have qp : ∀ j : ℕ, q ^ j * p ^ j = 1 := fun j => by rw [← mul_pow, hqp, one_pow]
  have pos : ∀ {y : ℝ}, 0 < y → y < 1 → ∀ j : ℕ, 1 - y * p ^ j ≠ 0 := by
    intro y hy0 hy1 j
    have := mul_le_mul_of_nonneg_left (pow_le_one₀ (n := j) hp0.le hp1.le) hy0.le
    exact (by linarith : 0 < 1 - y * p ^ j).ne'
  have ppos : ∀ {y : ℝ}, 0 < y → y < 1 → ∀ n : ℕ, ∏ j ∈ range n, (1 - y * p ^ j) ≠ 0 :=
    fun h0 h1 n => prod_ne_zero_iff.2 fun j _ => pos h0 h1 j
  have hzp1 : z * p < 1 := mul_lt_one_of_nonneg_of_lt_one_left hz0.le hz1 hp1.le
  have hwp1 : w * p < 1 := mul_lt_one_of_nonneg_of_lt_one_left hw0.le hw1 hp1.le
  have hpx1 : p * x < 1 := mul_lt_one_of_nonneg_of_lt_one_left hp0.le hp1 hx1.le
  have lsum : ∀ {y : ℝ}, 0 < y → y < 1 → ∀ n : ℕ,
      ∑ j ∈ range n, Real.log (1 - y * p ^ j) = Real.log (∏ j ∈ range n, (1 - y * p ^ j)) :=
    fun h0 h1 n => (Real.log_prod _ _ fun j _ => pos h0 h1 j).symm
  -- the positive factors, read downward from the crossing
  have hlow : ∑ k ∈ range (K + 1), (if x * q ^ k < 1 then Real.log (1 - x * q ^ k)
        else Real.log (1 - (x * q ^ k)⁻¹))
      = Real.log (∏ j ∈ range (K + 1), (1 - w * p ^ j)) := by
    rw [← lsum hw0 hw1, ← sum_range_reflect (fun j => Real.log (1 - w * p ^ j)) (K + 1)]
    refine sum_congr rfl fun k hk => ?_
    have hk' : k + (K + 1 - 1 - k) = K := by have := mem_range.1 hk; omega
    have e : w * p ^ (K + 1 - 1 - k) = x * q ^ k := by
      rw [hw, ← hk', pow_add]
      simp only [hk']
      linear_combination x * q ^ k * qp (K + 1 - 1 - k)
    have hle : x * q ^ k < 1 := by
      rw [← e]
      exact mul_lt_one_of_nonneg_of_lt_one_left hw0.le hw1 (pow_le_one₀ hp0.le hp1.le)
    rw [if_pos hle, e]
  -- the negative factors, read upward from the crossing
  have hup : ∑ j ∈ range (m + 1), (if x * q ^ (K + 1 + j) < 1
        then Real.log (1 - x * q ^ (K + 1 + j)) else Real.log (1 - (x * q ^ (K + 1 + j))⁻¹))
      = Real.log (∏ j ∈ range (m + 1), (1 - z * p ^ j)) := by
    rw [← lsum hz0 hz1]
    refine sum_congr rfl fun j _ => ?_
    have e : (x * q ^ (K + 1 + j))⁻¹ = z * p ^ j := by
      rw [hz, hp, inv_pow, ← mul_inv, pow_add, mul_assoc]
    have hP : 0 < x * q ^ (K + 1 + j) := mul_pos hx0 (pow_pos hq0 _)
    have hlt : (x * q ^ (K + 1 + j))⁻¹ < 1 := by
      rw [e]
      exact mul_lt_one_of_nonneg_of_lt_one_left hz0.le hz1 (pow_le_one₀ hp0.le hp1.le)
    rw [if_neg (not_lt.2 ((inv_lt_one₀ hP).1 hlt).le), e]
  have hwx : w * p ^ (K + 1) = p * x := by
    rw [hw, pow_succ]
    linear_combination x * p * qp K
  have hc := congrArg Real.log (lower_complete p w K N)
  rw [hwx, Real.log_mul (ppos hw0 hw1 _) (ppos (mul_pos hp0 hx0) hpx1 _),
    Real.log_mul (by linarith) (ppos (mul_pos hw0 hp0) hwp1 _)] at hc
  have hf := congrArg Real.log (first_factor x p N)
  rw [Real.log_mul (by linarith) (ppos (mul_pos hp0 hx0) hpx1 _)] at hf
  have hg := congrArg Real.log (first_factor z p m)
  rw [mul_comm p z, Real.log_mul (by linarith) (ppos (mul_pos hz0 hp0) hzp1 _)] at hg
  simp only [partialProductLocal, Real.log_inv, denomPolyLocal_eq_prod]
  rw [regSum, sum_range_add, hlow, hup]
  linarith

end QOU.Archimedean
