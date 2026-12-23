import QOU.Transcendental.Observations.CoulombGap.CombDense

/-!
# Below zero, only the ladder

For `q > 0` off the ladder (`q (n + ν) ≠ b` for all `n`) the operator `1 − (c − q²) K` is bounded below
on the whole form space (`defect_bounded_below`). On the Laguerre functions `S_n` of scale `q` it is
diagonal, with entries `2 (q (n + ν) − b) ∫ S_n²/r`. The absolute values of these entries are at least
a fixed multiple of `2 q (n + ν) ∫ S_n²/r`, which is the energy norm of the operator without the
`1/r` term. Changing the signs of the coefficients turns the first list into its absolute values.

Archimedean step: T3 defect_bounded_below
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombGap

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- **Off the ladder `1 − (c − q²) K` is bounded below.** -/
theorem defect_bounded_below (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q)
    (hn : ∀ n : ℕ, q * (n + ((ℓ : ℝ) + 1)) ≠ ((ℓ : ℝ) + 1) * β) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ v : formSpace ℓ β κ,
      ρ * ‖v‖ ≤ ‖v - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) v‖ := by
  obtain ⟨ρ, hρ, hr⟩ : ∃ ρ : ℝ, 0 < ρ ∧ ∀ n, ρ * defect ℓ 0 q n ≤ |defect ℓ β q n| := by
    obtain ⟨ρ, m, hρ, hm, h⟩ := defect_ratio hq hn
    exact ⟨ρ / m, div_pos hρ hm, fun n => by rw [div_mul_eq_mul_div, div_le_iff₀ hm]; linarith [h n]⟩
  set T := change (ℓ := ℓ) (β := 0) hq.ne' β κ with hT
  set M : ℝ := ‖T‖ + 1 with hM
  have hM0 : 0 < M := by positivity
  have hle : ∀ w, ‖T w‖ ≤ M * ‖w‖ := fun w =>
    (T.le_opNorm w).trans (mul_le_mul_of_nonneg_right (by linarith) (norm_nonneg _))
  refine ⟨ρ / M ^ 2, by positivity, fun v => ?_⟩
  refine (comb_dense (ℓ := ℓ) (β := β) hκ hq).induction (P := fun v =>
    ρ / M ^ 2 * ‖v‖ ≤ ‖v - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) v‖) ?_
    (isClosed_le (by fun_prop) (by fun_prop)) v
  rintro _ ⟨F, a, rfl⟩
  set D := comb ℓ β κ hq F a
    - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) (comb ℓ β κ hq F a) with hD
  let σ : ℕ → ℝ := fun n => SignType.sign (defect ℓ β q n)
  have hσ : ∀ n, |σ n| = 1 ∧ σ n * defect ℓ β q n = |defect ℓ β q n| := by
    intro n
    have h1 : defect ℓ β q n ≠ 0 := mul_ne_zero two_ne_zero (sub_ne_zero.2 (hn n))
    refine ⟨?_, sign_mul_self _⟩
    rcases lt_or_gt_of_ne h1 with h | h
    · simp [σ, sign_neg h]
    · simp [σ, sign_pos h]
  set t := ‖comb ℓ 0 q hq F a‖ with ht
  have ht' : ‖comb ℓ 0 q hq F fun n => (σ n : ℂ) * a n‖ = t := by
    refine (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 ?_
    rw [comb_norm, comb_norm]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, (hσ n).1, one_mul]
  have h1 : (⟪comb ℓ β κ hq F fun n => (σ n : ℂ) * a n, D⟫).re
      = ∑ n ∈ F, ‖a n‖ ^ 2 * (|defect ℓ β q n| * radWt ℓ hq n) := by
    rw [hD, comb_defect hκ, Complex.re_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [map_mul, Complex.conj_ofReal, mul_assoc, mul_assoc, Complex.re_ofReal_mul, ← mul_assoc,
      show (starRingEnd ℂ) (a n) * a n = ((‖a n‖ ^ 2 : ℝ) : ℂ) by
        rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq],
      ← Complex.ofReal_mul, Complex.ofReal_re, ← (hσ n).2]
    ring
  have h2 : ρ * t ^ 2 ≤ (⟪comb ℓ β κ hq F fun n => (σ n : ℂ) * a n, D⟫).re := by
    rw [h1, ht, comb_norm, Finset.mul_sum]
    refine Finset.sum_le_sum fun n _ => ?_
    have := mul_le_mul_of_nonneg_left (hr n)
      (mul_nonneg (sq_nonneg ‖a n‖) (radWt_pos (ℓ := ℓ) hq n).le)
    calc _ = ‖a n‖ ^ 2 * radWt ℓ hq n * (ρ * defect ℓ 0 q n) := by ring
      _ ≤ _ := this
      _ = _ := by ring
  have h3 : (⟪comb ℓ β κ hq F fun n => (σ n : ℂ) * a n, D⟫).re ≤ M * t * ‖D‖ := by
    refine (Complex.re_le_norm _).trans ((norm_inner_le_norm _ _).trans ?_)
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    rw [← change_comb hq, ← ht']
    exact hle _
  have h4 : ‖comb ℓ β κ hq F a‖ ≤ M * t := by rw [← change_comb hq]; exact hle _
  have h0 : 0 ≤ t := norm_nonneg _
  show ρ / M ^ 2 * ‖comb ℓ β κ hq F a‖ ≤ ‖D‖
  rcases h0.eq_or_lt with h | h
  · have : ‖comb ℓ β κ hq F a‖ = 0 := le_antisymm (by rw [← h, mul_zero] at h4; exact h4)
      (norm_nonneg _)
    rw [this, mul_zero]; exact norm_nonneg _
  · have h5 : ρ * t ≤ M * ‖D‖ := by
      refine le_of_mul_le_mul_right ?_ h
      calc ρ * t * t = ρ * t ^ 2 := by ring
        _ ≤ _ := h2.trans h3
        _ = _ := by ring
    calc ρ / M ^ 2 * ‖comb ℓ β κ hq F a‖ ≤ ρ / M ^ 2 * (M * t) :=
          mul_le_mul_of_nonneg_left h4 (by positivity)
      _ = ρ * t / M := by field_simp
      _ ≤ ‖D‖ := by rw [div_le_iff₀ hM0]; linarith

end QOU.Transcendental.Observations.CoulombGap
