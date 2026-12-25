import QOU.Transcendental.Nuclear.C1SeriesConvergence.NormZeroSideTailLe
import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.C1SeriesCoeffs

/-!
# `C1SeriesConvergence`, step 3 of 9: `summable_of_two_step_geometric`

Split from `QOU.Transcendental.Nuclear.C1SeriesConvergence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_of_two_step_geometric
-/

namespace QOU.QBeta.C1Series

/-! ### Entire series from a two-step recursion with vanishing coefficients -/

/-- **A two-step recursion whose coefficients vanish geometrically is entire.**

If `‖a (k+2)‖ ≤ Dρᵏ · max ‖a (k+1)‖ ‖a k‖` for `k ≥ K`, with `0 < ρ < 1`, then
`∑ aₖ uᵏ` converges for **every** `u` — the radius of convergence is `∞`.

The majorant is `M · ∏_{j<k} (c σʲ)` with `σ = √ρ`: the two-step lag costs
exactly a square root, and `σ² = ρ` is what makes the induction close with a
constant `c` rather than a `k`-dependent one. -/
theorem summable_of_two_step_geometric {a : ℕ → ℂ} {D ρ : ℝ} {K : ℕ}
    (hD : 0 < D) (hρ0 : 0 < ρ) (hρ1 : ρ < 1)
    (h : ∀ k, K ≤ k → ‖a (k + 2)‖ ≤ D * ρ ^ k * max ‖a (k + 1)‖ ‖a k‖) (u : ℂ) :
    Summable (fun k => a k * u ^ k) := by
  set σ : ℝ := Real.sqrt ρ with hσdef
  have hσ0 : 0 < σ := Real.sqrt_pos.mpr hρ0
  have hσσ : σ * σ = ρ := Real.mul_self_sqrt hρ0.le
  have hσ1 : σ < 1 := by nlinarith
  set c : ℝ := max 1 (D / σ) with hcdef
  have hc1 : (1:ℝ) ≤ c := le_max_left _ _
  have hc0 : 0 < c := lt_of_lt_of_le zero_lt_one hc1
  have hcσ : D ≤ c * σ := by
    have : D / σ ≤ c := le_max_right _ _
    calc D = (D / σ) * σ := by field_simp
      _ ≤ c * σ := mul_le_mul_of_nonneg_right this hσ0.le
  set P : ℕ → ℝ := fun k => ∏ j ∈ Finset.range k, (c * σ ^ j) with hPdef
  have hP0 : ∀ k, 0 < P k := by
    intro k; rw [hPdef]; exact Finset.prod_pos fun j _ => mul_pos hc0 (pow_pos hσ0 j)
  have hPsucc : ∀ k, P (k + 1) = P k * (c * σ ^ k) := by
    intro k; rw [hPdef]; exact Finset.prod_range_succ _ _
  -- the majorant constant absorbs the terms below the threshold
  set M : ℝ := ∑ j ∈ Finset.range (K + 2), ‖a j‖ / P j with hMdef
  have hM0 : 0 ≤ M :=
    Finset.sum_nonneg fun j _ => div_nonneg (norm_nonneg _) (hP0 j).le
  have hbase : ∀ k, k < K + 2 → ‖a k‖ ≤ M * P k := by
    intro k hk
    have hle : ‖a k‖ / P k ≤ M :=
      Finset.single_le_sum (f := fun j => ‖a j‖ / P j)
        (fun j _ => div_nonneg (norm_nonneg _) (hP0 j).le) (Finset.mem_range.mpr hk)
    rw [div_le_iff₀ (hP0 k)] at hle
    exact hle
  clear_value M P c σ
  clear hMdef hPdef hcdef hσdef
  have key : ∀ k, ‖a k‖ ≤ M * P k := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
      by_cases hk : k < K + 2
      · exact hbase k hk
      · push_neg at hk
        obtain ⟨n, rfl⟩ : ∃ n, k = n + 2 := ⟨k - 2, by omega⟩
        have hnK : K ≤ n := by omega
        have h1 := ih (n + 1) (by omega)
        have h2 := ih n (by omega)
        have hmax : max ‖a (n + 1)‖ ‖a n‖ ≤ M * (P n * max (c * σ ^ n) 1) := by
          rw [max_le_iff]
          refine ⟨?_, ?_⟩
          · calc ‖a (n + 1)‖ ≤ M * P (n + 1) := h1
              _ = M * (P n * (c * σ ^ n)) := by rw [hPsucc]
              _ ≤ M * (P n * max (c * σ ^ n) 1) :=
                  mul_le_mul_of_nonneg_left
                    (mul_le_mul_of_nonneg_left (le_max_left _ _) (hP0 n).le) hM0
          · calc ‖a n‖ ≤ M * P n := h2
              _ = M * (P n * 1) := by ring
              _ ≤ M * (P n * max (c * σ ^ n) 1) :=
                  mul_le_mul_of_nonneg_left
                    (mul_le_mul_of_nonneg_left (le_max_right _ _) (hP0 n).le) hM0
        -- the arithmetic core: D ρⁿ · max(cσⁿ, 1) ≤ (cσⁿ)(cσⁿ⁺¹)
        have hcore : D * ρ ^ n * max (c * σ ^ n) 1 ≤ (c * σ ^ n) * (c * σ ^ (n + 1)) := by
          have hρn : ρ ^ n = (σ ^ n) * (σ ^ n) := by rw [← mul_pow, hσσ]
          have hσn0 : 0 < σ ^ n := pow_pos hσ0 n
          have hσn1 : σ ^ n ≤ 1 := pow_le_one₀ hσ0.le hσ1.le
          rcases le_total (c * σ ^ n) 1 with hcase | hcase
          · rw [max_eq_right hcase, mul_one, hρn, pow_succ]
            have hDc2 : D ≤ c * (c * σ) := by
              nlinarith [mul_le_mul_of_nonneg_left hcσ hc0.le, hc1, hD]
            calc D * (σ ^ n * σ ^ n) ≤ (c * (c * σ)) * (σ ^ n * σ ^ n) :=
                  mul_le_mul_of_nonneg_right hDc2 (by positivity)
              _ = c * σ ^ n * (c * (σ ^ n * σ)) := by ring
          · rw [max_eq_left hcase, hρn, pow_succ]
            have hstep : D * σ ^ n ≤ c * σ := by nlinarith [hD, hσn1, hσn0, hcσ]
            calc D * (σ ^ n * σ ^ n) * (c * σ ^ n)
                = (D * σ ^ n) * (σ ^ n * (c * σ ^ n)) := by ring
              _ ≤ (c * σ) * (σ ^ n * (c * σ ^ n)) :=
                  mul_le_mul_of_nonneg_right hstep (by positivity)
              _ = c * σ ^ n * (c * (σ ^ n * σ)) := by ring
        calc ‖a (n + 2)‖
            ≤ D * ρ ^ n * max ‖a (n + 1)‖ ‖a n‖ := h n hnK
          _ ≤ D * ρ ^ n * (M * (P n * max (c * σ ^ n) 1)) := by
              have : (0:ℝ) ≤ D * ρ ^ n := by positivity
              exact mul_le_mul_of_nonneg_left hmax this
          _ = (M * P n) * (D * ρ ^ n * max (c * σ ^ n) 1) := by ring
          _ ≤ (M * P n) * ((c * σ ^ n) * (c * σ ^ (n + 1))) := by
              exact mul_le_mul_of_nonneg_left hcore (mul_nonneg hM0 (hP0 n).le)
          _ = M * P (n + 2) := by rw [hPsucc, hPsucc]; ring
  -- the majorant is summable, by the ratio test
  have hmaj : Summable (fun k => M * P k * ‖u‖ ^ k) := by
    have htend : Filter.Tendsto (fun k : ℕ => c * σ ^ k * ‖u‖) Filter.atTop (nhds 0) := by
      have := (tendsto_pow_atTop_nhds_zero_of_lt_one hσ0.le hσ1).const_mul c
      simpa using this.mul_const ‖u‖
    have hev : ∀ᶠ k in Filter.atTop, c * σ ^ k * ‖u‖ < 1 / 2 :=
      htend.eventually (gt_mem_nhds (by norm_num))
    refine summable_of_ratio_norm_eventually_le (r := 1 / 2) (by norm_num) ?_
    filter_upwards [hev] with k hk
    have hnn : (0:ℝ) ≤ M * P k * ‖u‖ ^ k :=
      mul_nonneg (mul_nonneg hM0 (hP0 k).le) (pow_nonneg (norm_nonneg u) k)
    have hnn2 : (0:ℝ) ≤ M * P (k + 1) * ‖u‖ ^ (k + 1) :=
      mul_nonneg (mul_nonneg hM0 (hP0 (k + 1)).le) (pow_nonneg (norm_nonneg u) (k + 1))
    rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg hnn, abs_of_nonneg hnn2]
    have hrw : M * P (k + 1) * ‖u‖ ^ (k + 1)
        = (c * σ ^ k * ‖u‖) * (M * P k * ‖u‖ ^ k) := by
      rw [hPsucc, pow_succ]; ring
    rw [hrw]
    exact mul_le_mul_of_nonneg_right hk.le hnn
  refine Summable.of_norm_bounded (g := fun k => M * P k * ‖u‖ ^ k) hmaj ?_
  intro k
  rw [norm_mul, norm_pow]
  exact mul_le_mul_of_nonneg_right (key k) (pow_nonneg (norm_nonneg u) k)
end QOU.QBeta.C1Series
