/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `bound_of_off_real`

The maximum principle with a small weight at the two real points of a circle.

Archimedean step: T3 `bound_of_off_real`
-/

open Complex Metric Set

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

/-- Maximum principle with a small weight at the two real points of a circle. -/
theorem bound_of_off_real {τ₀ : ℂ} (h0 : τ₀.im = 0) {d : ℝ} (hd : 0 < d) {r R R₁ : ℝ} (hr : 0 < r) (hR₁ : 0 < R₁)
    (hR : R₁ < R) : ∃ ε > 0, ∀ (M : ℝ) (n : ℕ) (a : ℂ → ℂ), 0 ≤ M → DiffContOnCl ℂ a (ball τ₀ d) →
      (∀ τ ∈ sphere τ₀ d, ‖a τ‖ ≤ M * (r⁻¹) ^ n) → (∀ τ ∈ sphere τ₀ d, ε ≤ |τ.im| → ‖a τ‖ ≤ M * (R⁻¹) ^ n) →
      ∀ τ ∈ closedBall τ₀ (d / 2), ‖a τ‖ ≤ M * (R₁⁻¹) ^ n := by
  have hR0 : 0 < R := hR₁.trans hR
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (16 / 3 : ℝ) ((one_lt_div hR₁).2 hR)
  have hk0 : k ≠ 0 := by rintro rfl; norm_num at hk
  refine ⟨2 * d * (r / R) ^ k, by positivity, fun M n a hM ha h1 h2 τ hτ => ?_⟩
  set p : ℂ → ℂ := fun τ => ((τ - τ₀) ^ 2 - d ^ 2) / (4 * d ^ 2) with hp
  have hdc : (d : ℂ) ≠ 0 := by exact_mod_cast hd.ne'
  have pn : ∀ τ, ‖p τ‖ = ‖(τ - τ₀) ^ 2 - d ^ 2‖ / (4 * d ^ 2) := fun τ => by
    rw [hp]; simp [abs_of_pos hd]
  have ps : ∀ τ ∈ sphere τ₀ d, ‖p τ‖ = |τ.im| / (2 * d) := fun τ hτ => by
    have e1 : ‖τ - τ₀‖ = d := by simpa [dist_eq_norm] using hτ
    have e2 : ((d : ℂ)) ^ 2 = (τ - τ₀) * (starRingEnd ℂ) (τ - τ₀) := by
      rw [mul_conj, normSq_eq_norm_sq, e1]; push_cast; ring
    rw [pn, e2, show (τ - τ₀) ^ 2 - (τ - τ₀) * (starRingEnd ℂ) (τ - τ₀) = (τ - τ₀) * ((τ - τ₀) - (starRingEnd ℂ) (τ - τ₀)) by ring,
      sub_conj, norm_mul, e1]
    simp [h0]; field_simp; ring
  have key : ‖a τ ^ k * p τ ^ n‖ ≤ (M * (R⁻¹) ^ n) ^ k := by
    refine Complex.norm_le_of_forall_mem_frontier_norm_le (U := ball τ₀ d) isBounded_ball
      (f := fun τ => a τ ^ k * p τ ^ n) ?_ ?_ ?_
    · have : DiffContOnCl ℂ p (ball τ₀ d) := (by rw [hp]; fun_prop : Differentiable ℂ p).diffContOnCl
      have q1 : ∀ m : ℕ, DiffContOnCl ℂ (fun τ => a τ ^ m) (ball τ₀ d) := fun m => ⟨ha.1.pow m, ha.2.pow m⟩
      have q2 : DiffContOnCl ℂ (fun τ => p τ ^ n) (ball τ₀ d) := ⟨this.1.pow n, this.2.pow n⟩
      exact ⟨(q1 k).1.mul q2.1, (q1 k).2.mul q2.2⟩
    · intro σ hσ
      rw [frontier_ball _ hd.ne'] at hσ
      rw [norm_mul, norm_pow, norm_pow, ps σ hσ]
      by_cases h : 2 * d * (r / R) ^ k ≤ |σ.im|
      · have hi : |σ.im| ≤ d := by
          have := abs_im_le_norm (σ - τ₀); rw [sub_im, h0, sub_zero] at this
          have e1 : ‖σ - τ₀‖ = d := by simpa [dist_eq_norm] using hσ
          linarith
        have h3 : |σ.im| / (2 * d) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
        calc _ ≤ (M * (R⁻¹) ^ n) ^ k * 1 := by
              gcongr
              · exact h2 σ hσ h
              · exact pow_le_one₀ (by positivity) h3
          _ = _ := mul_one _
      · have h3 : |σ.im| / (2 * d) ≤ (r / R) ^ k := by
          rw [div_le_iff₀ (by positivity)]; push_neg at h; linarith
        calc _ ≤ (M * (r⁻¹) ^ n) ^ k * ((r / R) ^ k) ^ n := by
              gcongr
              exact h1 σ hσ
          _ = _ := by
              rw [div_eq_mul_inv, ← pow_mul, mul_comm k n, pow_mul, ← mul_pow, mul_assoc, ← mul_pow]
              congr 3; field_simp
    · rw [closure_ball _ hd.ne']; exact closedBall_subset_closedBall (by linarith) hτ
  have hpl : 3 / 16 ≤ ‖p τ‖ := by
    have e1 : ‖τ - τ₀‖ ≤ d / 2 := by simpa [dist_eq_norm] using hτ
    have : d ^ 2 - (d / 2) ^ 2 ≤ ‖(τ - τ₀) ^ 2 - d ^ 2‖ := by
      have h3 := norm_sub_norm_le ((d : ℂ) ^ 2) ((τ - τ₀) ^ 2)
      rw [norm_sub_rev ((d : ℂ) ^ 2), norm_pow, norm_pow, norm_real, Real.norm_of_nonneg hd.le] at h3
      have : ‖τ - τ₀‖ ^ 2 ≤ (d / 2) ^ 2 := by gcongr
      linarith
    rw [pn, le_div_iff₀ (by positivity)]; nlinarith
  rw [norm_mul, norm_pow, norm_pow] at key
  have : ‖a τ‖ ^ k ≤ (M * (R₁⁻¹) ^ n) ^ k := by
    have h5 : ‖a τ‖ ^ k * (3 / 16) ^ n ≤ (M * (R⁻¹) ^ n) ^ k := le_trans (by gcongr) key
    have h6 : ‖a τ‖ ^ k ≤ (M * (R⁻¹) ^ n) ^ k * (16 / 3) ^ n := by
      have : (3 / 16 : ℝ) ^ n * (16 / 3) ^ n = 1 := by rw [← mul_pow]; norm_num
      calc ‖a τ‖ ^ k = ‖a τ‖ ^ k * (3 / 16) ^ n * (16 / 3) ^ n := by rw [mul_assoc, this, mul_one]
        _ ≤ _ := by gcongr
    refine h6.trans ?_
    calc _ ≤ (M * (R⁻¹) ^ n) ^ k * ((R / R₁) ^ k) ^ n := by gcongr
      _ = _ := by
        rw [← pow_mul, mul_comm k n, pow_mul, ← mul_pow, mul_assoc, ← mul_pow]
        congr 3; field_simp
  exact le_of_pow_le_pow_left₀ hk0 (by positivity) this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
