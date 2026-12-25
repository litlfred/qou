import QOU.Transcendental.Nuclear.C1ConnectionAlgebraicIdentities
import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import QOU.Nuclear.C1DeterminantRelation
import QOU.Nuclear.C1RamifiedLeadingBlocks
import QOU.Transcendental.MathlibExt.QGevreyOrder
import QOU.Transcendental.MathlibExt.QGevreyOrder.CauchyMulOrderNoCancellationInsufficient
import QOU.Core.C1ConnectionAlgebraicIdentities

/-!
# `C1ConnectionAlgebraicIdentities`, step 2 of 3: `not_forall_isQGevreyOrder_imp_le`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAlgebraicIdentities` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 not_forall_isQGevreyOrder_imp_le
-/

set_option autoImplicit false


namespace QOU.QBeta.C1ConnectionAlgebra

open scoped BigOperators Polynomial
open Polynomial Filter Topology

section BoundFormQGevrey

open QGevreyOrder


/-- **Refutation of the unshifted (`ε = 0`) implication:**
`IsQGevreyOrder q s a` does **not** imply `IsQGevreyOrderLE q s a` without `+ ε`: the sub-quadratic
super-linear sequence `a_n = 2^{n √n}` has limit order `0` (`2 n √n / n² = 2 / √n → 0`), yet
exceeds `C · A^n` for every `C, A > 0`. -/
theorem not_forall_isQGevreyOrder_imp_le :
    ¬ ∀ (q s : ℝ) (a : ℕ → ℝ),
        1 < q → IsQGevreyOrder q s a → IsQGevreyOrderLE q s a := by
  intro hall
  let a : ℕ → ℝ := fun n => (2 : ℝ) ^ ((n : ℝ) * Real.sqrt (n : ℝ))
  have ha_ord : IsQGevreyOrder 2 0 a := by
    unfold IsQGevreyOrder
    have hsqrt_top : Tendsto (fun n : ℕ => Real.sqrt (n : ℝ)) atTop atTop := by
      rw [tendsto_atTop]
      intro B
      obtain ⟨M, hM⟩ := exists_nat_gt ((max B 0) ^ 2)
      refine eventually_atTop.mpr ⟨M, fun n hn => ?_⟩
      have hB : B ≤ max B 0 := le_max_left B 0
      have hM_le : (max B 0) ^ 2 ≤ (n : ℝ) := by
        have h1 : (M : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
        linarith
      have hsq : max B 0 = Real.sqrt ((max B 0) ^ 2) :=
        (Real.sqrt_sq (le_max_right B 0)).symm
      calc
        B ≤ max B 0 := hB
        _ = Real.sqrt ((max B 0) ^ 2) := hsq
        _ ≤ Real.sqrt (n : ℝ) := Real.sqrt_le_sqrt hM_le
    have hlim : Tendsto (fun n : ℕ => 2 * (Real.sqrt (n : ℝ))⁻¹) atTop (𝓝 0) := by
      simpa using (tendsto_inv_atTop_zero.comp hsqrt_top).const_mul 2
    refine hlim.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with n hn
    have hn_pos : (0 : ℝ) < (n : ℝ) := by
      have : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
      linarith
    have hsn_pos : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.mpr hn_pos
    have hapos : 0 < a n := Real.rpow_pos_of_pos two_pos _
    have hlog2 : Real.log 2 ≠ 0 := ne_of_gt (Real.log_pos one_lt_two)
    show 2 * (Real.sqrt (n : ℝ))⁻¹ = 2 * (Real.log ‖a n‖ / Real.log 2) / (n : ℝ) ^ 2
    rw [Real.norm_of_nonneg hapos.le]
    dsimp [a]
    rw [Real.log_rpow two_pos, mul_div_cancel_right₀ _ hlog2]
    have hsq : Real.sqrt (n : ℝ) * Real.sqrt (n : ℝ) = (n : ℝ) := Real.mul_self_sqrt hn_pos.le
    field_simp [hn_pos.ne', hsn_pos.ne']
    nlinarith [hsq]
  obtain ⟨C, hC, A, hA, hbd⟩ := hall 2 0 a one_lt_two ha_ord
  have hlog2 : 0 < Real.log 2 := Real.log_pos one_lt_two
  obtain ⟨m, hm⟩ := exists_nat_gt (max 2 (|Real.log C / Real.log 2| + |Real.log A / Real.log 2| + 2))
  have hm2 : (2 : ℝ) < (m : ℝ) := lt_of_le_of_lt (le_max_left _ _) hm
  have hm_pos : (0 : ℝ) < (m : ℝ) := by linarith
  have hm_big : |Real.log C / Real.log 2| + |Real.log A / Real.log 2| + 2 < (m : ℝ) :=
    lt_of_le_of_lt (le_max_right _ _) hm
  have hspec := hbd (m * m)
  simp only [zero_mul, zero_div, Real.rpow_zero, mul_one] at hspec
  have hapos : 0 < a (m * m) := Real.rpow_pos_of_pos two_pos _
  rw [Real.norm_of_nonneg hapos.le] at hspec
  have hlog_le := Real.log_le_log hapos hspec
  dsimp [a] at hlog_le
  rw [Real.log_rpow two_pos, Real.log_mul hC.ne' (pow_pos hA _).ne', Real.log_pow] at hlog_le
  have hcast : ((m * m : ℕ) : ℝ) = (m : ℝ) ^ 2 := by push_cast; ring
  have hsqrt_m2 : Real.sqrt ((m * m : ℕ) : ℝ) = (m : ℝ) := by
    rw [hcast, Real.sqrt_sq hm_pos.le]
  rw [hsqrt_m2, hcast] at hlog_le
  have hdiv : (m : ℝ) ^ 3 ≤ Real.log C / Real.log 2 + (m : ℝ) ^ 2 * (Real.log A / Real.log 2) := by
    have h1 : (m : ℝ) ^ 3 * Real.log 2 ≤ Real.log C + (m : ℝ) ^ 2 * Real.log A := by
      nlinarith [hlog_le]
    have h2 : (Real.log C / Real.log 2 + (m : ℝ) ^ 2 * (Real.log A / Real.log 2)) * Real.log 2 =
        Real.log C + (m : ℝ) ^ 2 * Real.log A := by
      field_simp [hlog2.ne']
    exact le_of_mul_le_mul_right (by linarith [h1, h2]) hlog2
  have hc_abs : Real.log C / Real.log 2 ≤ |Real.log C / Real.log 2| := le_abs_self _
  have ha_abs : Real.log A / Real.log 2 ≤ |Real.log A / Real.log 2| := le_abs_self _
  have hm2_nn : 0 ≤ (m : ℝ) ^ 2 := sq_nonneg _
  have hstep1 : Real.log C / Real.log 2 + (m : ℝ) ^ 2 * (Real.log A / Real.log 2) ≤
      |Real.log C / Real.log 2| + (m : ℝ) ^ 2 * |Real.log A / Real.log 2| := by
    nlinarith [mul_le_mul_of_nonneg_left ha_abs hm2_nn, hc_abs]
  have hc_lt : |Real.log C / Real.log 2| < (m : ℝ) ^ 2 := by
    have h1 : |Real.log C / Real.log 2| < (m : ℝ) := by
      have := abs_nonneg (Real.log A / Real.log 2)
      linarith
    nlinarith [hm2]
  have ha_lt : |Real.log A / Real.log 2| + 2 ≤ (m : ℝ) := by
    have := abs_nonneg (Real.log C / Real.log 2)
    linarith
  nlinarith [hdiv, hstep1, hc_lt, mul_le_mul_of_nonneg_left ha_lt hm2_nn]

/-- **Full lacunary coefficient sequence of `L_k = z^k σ - 1` (`qou-slvl` item 1):**
`c_m = slopeKCoeff q k (m / k)` when `k ∣ m` and `0` otherwise, defined on all `m : ℕ` without
passing to the `m = j k` subsequence. -/
noncomputable def lacunarySlopeKCoeff (q : ℝ) (k m : ℕ) : ℝ :=
  if k ∣ m then slopeKCoeff q k (m / k) else 0


end BoundFormQGevrey
end QOU.QBeta.C1ConnectionAlgebra
