import QOU.Transcendental.Nuclear.C1ConnectionAlgebraicIdentities.NotForallIsQGevreyOrderImpLe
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
# `C1ConnectionAlgebraicIdentities`, step 3 of 3: `lacunarySlopeKCoeff_orderLE_sharp`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAlgebraicIdentities` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lacunarySlopeKCoeff_orderLE_sharp
-/

set_option autoImplicit false


namespace QOU.QBeta.C1ConnectionAlgebra

open scoped BigOperators Polynomial
open Polynomial Filter Topology

section BoundFormQGevrey

open QGevreyOrder


/-- **Sharp RSZ §1.3.2 bound-form order `1 / k` (level `k`) on the full lacunary sequence:**
1. `IsQGevreyOrderLE q (1 / k) (lacunarySlopeKCoeff q k)` holds unconditionally with `C = 1, A = 1`;
2. No `s < 1 / k` bounds `lacunarySlopeKCoeff q k` (`¬ IsQGevreyOrderLE q s (lacunarySlopeKCoeff q k)`).
Thus the full solution sequence of `L_k = z^k σ - 1` has exact RSZ order `1 / k` and level `k`
without any subsequence dodge. -/
theorem lacunarySlopeKCoeff_orderLE_sharp (q : ℝ) (hq : 1 < q) (k : ℕ) (hk : 1 ≤ k) :
    IsQGevreyOrderLE q (1 / (k : ℝ)) (lacunarySlopeKCoeff q k) ∧
    (∀ s : ℝ, s < 1 / (k : ℝ) → ¬ IsQGevreyOrderLE q s (lacunarySlopeKCoeff q k)) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hlogq : 0 < Real.log q := Real.log_pos hq
  have hk_pos : (0 : ℝ) < (k : ℝ) := by exact_mod_cast hk
  have hk_ne : k ≠ 0 := by omega
  refine ⟨⟨1, one_pos, 1, one_pos, fun m => ?_⟩, fun s hs hle => ?_⟩
  · simp only [one_pow, one_mul, lacunarySlopeKCoeff]
    split_ifs with hdvd
    · obtain ⟨j, rfl⟩ := hdvd
      rw [Nat.mul_div_cancel_left j (by omega : 0 < k)]
      have hd_pos : 0 < slopeKCoeff q k j := slopeKCoeff_pos q hq0 k j
      rw [Real.norm_of_nonneg hd_pos.le]
      have hlog_eq := logb_slopeKCoeff q hq k j
      have hlog_d : Real.log (slopeKCoeff q k j) =
          ((k : ℝ) * ((j : ℝ) * j - j) / 2) * Real.log q := by
        have h1 : Real.log (slopeKCoeff q k j) / Real.log q =
            (k : ℝ) * ((j : ℝ) * j - j) / 2 := hlog_eq
        exact (div_eq_iff hlogq.ne').mp h1
      rw [← Real.exp_log hd_pos, hlog_d, Real.rpow_def_of_pos hq0]
      apply Real.exp_le_exp.mpr
      have hcast : ((k * j : ℕ) : ℝ) = (k : ℝ) * (j : ℝ) := by push_cast; ring
      rw [hcast]
      have hexp_le : (k : ℝ) * ((j : ℝ) * j - j) / 2 ≤
          1 / (k : ℝ) * ((k : ℝ) * (j : ℝ)) ^ 2 / 2 := by
        have hsimpl : 1 / (k : ℝ) * ((k : ℝ) * (j : ℝ)) ^ 2 / 2 =
            (k : ℝ) * ((j : ℝ) * j) / 2 := by
          field_simp [hk_pos.ne']
        rw [hsimpl]
        have hj_nn : (0 : ℝ) ≤ (j : ℝ) := Nat.cast_nonneg j
        nlinarith [mul_nonneg hk_pos.le hj_nn]
      rw [mul_comm (Real.log q)]
      exact mul_le_mul_of_nonneg_right hexp_le hlogq.le
    · rw [norm_zero]
      exact (Real.rpow_pos_of_pos hq0 _).le
  · obtain ⟨C, hC, A, hA, hbd⟩ := hle
    -- Along `m = k * j`, `2 log_q(lacunarySlopeKCoeff q k (k*j)) / (k*j)² → 1 / k > s`,
    -- whereas `hbd` forces the `atTop` limit to be `≤ s`.
    set δ : ℝ := (1 / (k : ℝ) - s) / 2 with hδdef
    have hδ_pos : 0 < δ := by linarith
    have hord := slopeKCoeff_order q hq k hk
    have hev1 : ∀ᶠ j : ℕ in atTop,
        1 / (k : ℝ) - δ ≤ 2 * (Real.log (slopeKCoeff q k j) / Real.log q) / (((k : ℝ) * j) ^ 2) := by
      have hmem : ∀ᶠ y : ℝ in 𝓝 (1 / (k : ℝ)), 1 / (k : ℝ) - δ ≤ y := by
        filter_upwards [Ioi_mem_nhds (show 1 / (k : ℝ) - δ < 1 / (k : ℝ) by linarith)] with y hy
          using le_of_lt hy
      exact hord.eventually hmem
    -- Upper bound along `j` from `hbd (k * j)`:
    set aC : ℝ := Real.log C / Real.log q
    set aA : ℝ := Real.log A / Real.log q
    have ht1 : Tendsto (fun j : ℕ => 2 * aC / (((k : ℝ) * j) ^ 2)) atTop (𝓝 0) := by
      have hsq : Tendsto (fun j : ℕ => ((k : ℝ) * j) ^ 2) atTop atTop :=
        (tendsto_pow_atTop (by norm_num : (2 : ℕ) ≠ 0)).comp
          (Tendsto.const_mul_atTop hk_pos tendsto_natCast_atTop_atTop)
      simpa [div_eq_mul_inv] using (tendsto_inv_atTop_zero.comp hsq).const_mul (2 * aC)
    have ht2 : Tendsto (fun j : ℕ => 2 * aA / ((k : ℝ) * j)) atTop (𝓝 0) := by
      have hlin : Tendsto (fun j : ℕ => (k : ℝ) * j) atTop atTop :=
        Tendsto.const_mul_atTop hk_pos tendsto_natCast_atTop_atTop
      simpa [div_eq_mul_inv] using (tendsto_inv_atTop_zero.comp hlin).const_mul (2 * aA)
    have ht_sum : Tendsto
        (fun j : ℕ => 2 * aC / (((k : ℝ) * j) ^ 2) + 2 * aA / ((k : ℝ) * j)) atTop (𝓝 0) := by
      simpa using ht1.add ht2
    have hev2 : ∀ᶠ j : ℕ in atTop,
        2 * aC / (((k : ℝ) * j) ^ 2) + 2 * aA / ((k : ℝ) * j) < δ :=
      ht_sum.eventually (gt_mem_nhds hδ_pos)
    obtain ⟨j, hj1, hj2, hj_ge1⟩ := (hev1.and (hev2.and (eventually_ge_atTop 1))).exists
    have hj_pos : (0 : ℝ) < (j : ℝ) := by exact_mod_cast (by omega : 0 < j)
    have hkj_pos : (0 : ℝ) < (k : ℝ) * j := mul_pos hk_pos hj_pos
    have hkj2_pos : (0 : ℝ) < ((k : ℝ) * j) ^ 2 := pow_pos hkj_pos 2
    have hspec := hbd (k * j)
    have hlac : lacunarySlopeKCoeff q k (k * j) = slopeKCoeff q k j := by
      simp [lacunarySlopeKCoeff, Nat.mul_div_cancel_left j (by omega : 0 < k)]
    rw [hlac] at hspec
    have hd_pos : 0 < slopeKCoeff q k j := slopeKCoeff_pos q hq0 k j
    rw [Real.norm_of_nonneg hd_pos.le] at hspec
    have hlog_le := Real.log_le_log hd_pos hspec
    have hArhs_pos : 0 < C * A ^ (k * j) := mul_pos hC (pow_pos hA _)
    have hQrhs_pos : 0 < q ^ (s * ((k * j : ℕ) : ℝ) ^ 2 / 2) := Real.rpow_pos_of_pos hq0 _
    rw [Real.log_mul hArhs_pos.ne' hQrhs_pos.ne',
        Real.log_mul hC.ne' (pow_pos hA _).ne', Real.log_pow, Real.log_rpow hq0] at hlog_le
    have hcast : ((k * j : ℕ) : ℝ) = (k : ℝ) * j := by push_cast; ring
    rw [hcast] at hlog_le
    have hdiv_q : Real.log (slopeKCoeff q k j) / Real.log q ≤
        aC + ((k : ℝ) * j) * aA + s * ((k : ℝ) * j) ^ 2 / 2 := by
      rw [div_le_iff₀ hlogq]
      have hexp_rhs : (aC + ((k : ℝ) * j) * aA + s * ((k : ℝ) * j) ^ 2 / 2) * Real.log q =
          Real.log C + ((k : ℝ) * j) * Real.log A +
            s * ((k : ℝ) * j) ^ 2 / 2 * Real.log q := by
        dsimp [aC, aA]
        field_simp [hlogq.ne']
      linarith [hlog_le, hexp_rhs]
    have hdiv_kj2 : 2 * (Real.log (slopeKCoeff q k j) / Real.log q) / (((k : ℝ) * j) ^ 2) ≤
        2 * aC / (((k : ℝ) * j) ^ 2) + 2 * aA / ((k : ℝ) * j) + s := by
      rw [div_le_iff₀ hkj2_pos]
      have hrhs_eq :
          (2 * aC / (((k : ℝ) * j) ^ 2) + 2 * aA / ((k : ℝ) * j) + s) * (((k : ℝ) * j) ^ 2) =
            2 * (aC + ((k : ℝ) * j) * aA + s * ((k : ℝ) * j) ^ 2 / 2) := by
        field_simp [hkj_pos.ne']
      nlinarith [hdiv_q, hrhs_eq]
    linarith [hj1, hj2, hdiv_kj2]


end BoundFormQGevrey
end QOU.QBeta.C1ConnectionAlgebra
