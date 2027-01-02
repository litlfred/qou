import QOU.Transcendental.MathlibExt.TwoLevelSummation.Transform.AvoidsOfLower

/-!
# The sum of the square, for a general kernel: `Avoids.path`

A step of `Transform`.

Archimedean step: T2 Avoids.path
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- The path stays away from the poles `qⁿ`. -/
theorem Avoids.path (H : L.Avoids) : ∃ ρ > 0, ∀ s, ∀ n : ℕ,
    ρ * ‖Complex.exp (L.ω s)‖ ≤ ‖(Complex.exp L.ℓ ^ 2) ^ n - Complex.exp (L.ω s)‖ ∧
      (Complex.exp L.ℓ ^ 2) ^ n ≠ Complex.exp (L.ω s) := by
  obtain ⟨M, hM⟩ := H.bdd₁
  have hsh : ∀ (s : S) (n : ℕ), ∃ t, L.ω t = L.ω s - n * L.ℓ := fun s n => by
    induction n with
    | zero => exact ⟨s, by simp⟩
    | succ n ih =>
      obtain ⟨t, ht⟩ := ih
      refine ⟨L.τ.symm t, ?_⟩
      have := L.ω_τ (L.τ.symm t)
      rw [MeasurableEquiv.apply_symm_apply, ht] at this
      push_cast; linear_combination -this
  have hq : ∀ n : ℕ, (Complex.exp L.ℓ ^ 2) ^ n ≠ 0 :=
      fun n => pow_ne_zero _ (pow_ne_zero _ (Complex.exp_ne_zero _))
  have key : ∀ s, ∀ n : ℕ, (Complex.exp L.ℓ ^ 2) ^ n - Complex.exp (L.ω s) ≠ 0 ∧
      ‖(Complex.exp L.ℓ ^ 2) ^ n‖ ≤ M * ‖(Complex.exp L.ℓ ^ 2) ^ n - Complex.exp (L.ω s)‖ :=
          fun s n => by
    obtain ⟨t, ht⟩ := hsh s (2 * n)
    have e : (Complex.exp L.ℓ ^ 2) ^ n - Complex.exp (L.ω s) =
        (Complex.exp L.ℓ ^ 2) ^ n * (1 - Complex.exp (L.ω t)) := by
      rw [ht, Complex.exp_sub, Complex.exp_nat_mul, mul_sub, mul_one, pow_mul,
          mul_div_cancel₀ _ (hq n)]
    have h1 := H.ne₁ t
    refine ⟨by rw [e]; exact mul_ne_zero (hq n) h1, ?_⟩
    have h2 := hM t
    rw [norm_inv, inv_le_iff_one_le_mul₀ (norm_pos_iff.2 h1)] at h2
    rw [e, norm_mul]
    nlinarith [norm_nonneg ((Complex.exp L.ℓ ^ 2) ^ n)]
  rcases isEmpty_or_nonempty S with hS | ⟨⟨s₀⟩⟩
  · exact ⟨1, one_pos, fun s => (hS.false s).elim⟩
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM s₀)
  refine ⟨(1 + M)⁻¹, by positivity, fun s n => ⟨?_, sub_ne_zero.1 (key s n).1⟩⟩
  rw [inv_mul_le_iff₀ (by positivity)]
  have := norm_sub_norm_le (Complex.exp (L.ω s)) ((Complex.exp L.ℓ ^ 2) ^ n)
  rw [norm_sub_rev] at this
  linarith [(key s n).2]

end LaplaceKernel

end MathlibExt.TwoLevel
