import Mathlib.Analysis.SpecificLimits.Normed
import QCalculus.GGMFigureEightAllIndices

/-!
# The figure-eight series converge for `|q| < 1`

`s` is a nonzero element of a complete normed field with `‖s‖ < 1`, and `t_{m,n}(s)`, `H_n(s)` are the
terms and the harmonic sums of `QCalculus.GGMFigureEight.AllIndices`. For every integer `m` the series
`Σ_n t_{m,n}(s)` and `Σ_n t_{m,n}(s) H_n(s)` converge absolutely, by the ratio test: the quotient of
consecutive terms is `-s^{m+n+1}/(1 - s^{n+1})²`, which tends to `0`.

-- Ref: [garoufalidis-gu-marino2023peacock] eq. (51), §3.1

Archimedean step: T3 summable_term
-/

set_option autoImplicit false

open Filter Topology QCalculus.GGMFigureEight.AllIndices

namespace QOU.QCalculus.GGMFigureEightNumeric

/-- The sum `G⁰_m(s) = Σ_n t_{m,n}(s)` of eq. (51), in a topological ring. -/
noncomputable def G0 {A : Type*} [CommRing A] [TopologicalSpace A] (s : Aˣ) (m : ℤ) : A :=
  ∑' n, term s m n

/-- The sum `G¹_m(s; e) = Σ_n t_{m,n}(s) (2m + e + 2 H_n(s))` of eq. (51), in a topological ring. -/
noncomputable def G1 {A : Type*} [CommRing A] [TopologicalSpace A] (s : Aˣ) (e : A) (m : ℤ) : A :=
  ∑' n, term s m n * (2 * (m : A) + e + 2 * harm s n)

/-- **Absolute convergence** of `Σ_n t_{m,n}(s)` and `Σ_n t_{m,n}(s) H_n(s)` for `0 < ‖s‖ < 1`. -/
theorem summable_term {𝕜 : Type*} [NormedField 𝕜] (s : 𝕜ˣ) (hs : ‖(s : 𝕜)‖ < 1)
    (m : ℤ) :
    Summable (fun n => ‖term s m n‖) ∧ Summable fun n => ‖term s m n * harm s n‖ := by
  set r := ‖(s : 𝕜)‖ with hr
  have hr0 : 0 < r := norm_pos_iff.2 s.ne_zero
  have h1r : 0 < 1 - r := sub_pos.2 hs
  have hpow : ∀ n : ℕ, r ^ (n + 1) ≤ r := fun n => pow_le_of_le_one hr0.le hs.le n.succ_ne_zero
  have hlow : ∀ n : ℕ, 1 - r ≤ ‖1 - (s : 𝕜) ^ (n + 1)‖ := fun n => by
    have h := norm_sub_norm_le (1 : 𝕜) ((s : 𝕜) ^ (n + 1))
    rw [norm_one, norm_pow] at h
    linarith [hpow n]
  have hinv : ∀ n : ℕ, ‖Ring.inverse (1 - (s : 𝕜) ^ (n + 1))‖ ≤ (1 - r)⁻¹ := fun n => by
    rw [Ring.inverse_eq_inv', norm_inv]
    exact inv_anti₀ h1r (hlow n)
  have hK : 0 < (1 - r)⁻¹ := inv_pos.2 h1r
  -- the ratio of consecutive terms
  have hstep : ∀ n : ℕ, ‖term s m (n + 1)‖ ≤ r ^ (m + 1) * (1 - r)⁻¹ ^ 2 * r ^ n * ‖term s m n‖ := by
    intro n
    have hc : (n + 1 + 1).choose 2 = (n + 1).choose 2 + (n + 1) := by
      rw [Nat.choose_succ_succ' (n + 1) 1, Nat.choose_one_right]; ring
    have he : ((s ^ (((n + 1 + 1).choose 2 : ℤ) + m * ((n + 1 : ℕ) : ℤ)) : 𝕜ˣ) : 𝕜) =
        ((s ^ (((n + 1).choose 2 : ℤ) + m * n) : 𝕜ˣ) : 𝕜) * ((s ^ (m + 1) : 𝕜ˣ) : 𝕜) *
          (s : 𝕜) ^ n := by
      rw [show (s : 𝕜) ^ n = ((s ^ (n : ℤ) : 𝕜ˣ) : 𝕜) by rw [zpow_natCast]; push_cast; rfl,
        ← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add, hc]
      congr 2
      push_cast
      ring
    have hz : ‖((s ^ (m + 1) : 𝕜ˣ) : 𝕜)‖ = r ^ (m + 1) := by
      rw [Units.val_zpow_eq_zpow_val, norm_zpow]
    have e : term s m (n + 1) = -(((s ^ (m + 1) : 𝕜ˣ) : 𝕜) *
        Ring.inverse (1 - (s : 𝕜) ^ (n + 1)) ^ 2 * (s : 𝕜) ^ n * term s m n) := by
      unfold term
      rw [he, Finset.prod_range_succ]
      ring
    rw [e, norm_neg, norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, hz, ← hr]
    gcongr
    exact hinv n
  -- the harmonic sums grow at most linearly
  have hharm : ∀ n : ℕ, ‖harm s n‖ ≤ n * (2 * (1 - r)⁻¹) := fun n => by
    refine (norm_sum_le _ _).trans ?_
    refine (Finset.sum_le_sum (g := fun _ => 2 * (1 - r)⁻¹) fun i _ => ?_).trans (by simp)
    rw [norm_mul]
    refine mul_le_mul ?_ (hinv i) (norm_nonneg _) zero_le_two
    refine (norm_add_le _ _).trans ?_
    rw [norm_one, norm_pow]
    linarith [hpow i]
  -- the majorant `(n + 1) ‖t_{m,n}‖`
  have hmaj : Summable fun n : ℕ => ((n : ℝ) + 1) * ‖term s m n‖ := by
    have hlim : Tendsto (fun n : ℕ => 2 * (r ^ (m + 1) * (1 - r)⁻¹ ^ 2) * r ^ n) atTop (𝓝 0) := by
      have h := (tendsto_pow_atTop_nhds_zero_of_lt_one hr0.le hs).const_mul
        (2 * (r ^ (m + 1) * (1 - r)⁻¹ ^ 2))
      rwa [mul_zero] at h
    refine summable_of_ratio_norm_eventually_le (r := 1 / 2) (by norm_num) ?_
    filter_upwards [hlim.eventually (ge_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))] with n hn
    have hn0 : (0 : ℝ) ≤ n := n.cast_nonneg
    have ht := norm_nonneg (term s m n)
    have ht' := norm_nonneg (term s m (n + 1))
    rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity)]
    push_cast
    calc ((n : ℝ) + 1 + 1) * ‖term s m (n + 1)‖
        ≤ (2 * ((n : ℝ) + 1)) * (r ^ (m + 1) * (1 - r)⁻¹ ^ 2 * r ^ n * ‖term s m n‖) :=
          mul_le_mul (by linarith) (hstep n) ht' (by positivity)
      _ = (2 * (r ^ (m + 1) * (1 - r)⁻¹ ^ 2) * r ^ n) * (((n : ℝ) + 1) * ‖term s m n‖) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hn (by positivity)
  refine ⟨hmaj.of_nonneg_of_le (fun _ => norm_nonneg _) fun n => ?_,
    (hmaj.mul_left (2 * (1 - r)⁻¹)).of_nonneg_of_le (fun _ => norm_nonneg _) fun n => ?_⟩
  · exact le_mul_of_one_le_left (norm_nonneg _) (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])
  · rw [norm_mul]
    calc ‖term s m n‖ * ‖harm s n‖ ≤ ‖term s m n‖ * (((n : ℝ) + 1) * (2 * (1 - r)⁻¹)) := by
          refine mul_le_mul_of_nonneg_left ((hharm n).trans ?_) (norm_nonneg _)
          exact mul_le_mul_of_nonneg_right (by linarith) (by positivity)
      _ = _ := by ring

end QOU.QCalculus.GGMFigureEightNumeric
