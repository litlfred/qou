import QOU.Transcendental.MathlibExt.MedianSum.Binom.BcEqGamma

/-!
# The binomial series of `(1 - x)^p` and its remainder: `rem_small`

A step of `Binom`.

Archimedean step: T2 rem_small
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

/-- The remainder of the binomial series after `ℓ` terms. -/
noncomputable def rem (p : ℝ) (ℓ : ℕ) (x : ℂ) : ℂ :=
  (1 - x) ^ (p : ℂ) - ∑ j ∈ Finset.range ℓ, bc p j * x ^ j

theorem rem_small (p : ℝ) (ℓ : ℕ) :
    ∃ C, 0 ≤ C ∧ ∀ x : ℂ, ‖x‖ ≤ 1 / 2 → ‖rem p ℓ x‖ ≤ C * ‖x‖ ^ ℓ := by
  have hs := (summable_nat_add_iff ℓ).2 (summable_norm_bc p)
  refine ⟨2 ^ ℓ * ∑' n, ‖bc p (n + ℓ)‖ * (1 / 2 : ℝ) ^ (n + ℓ),
    mul_nonneg (by positivity) (tsum_nonneg fun n => by positivity), fun x hx => ?_⟩
  have h1 := (hasSum_nat_add_iff' ℓ).2 (hasSum_bc p (x := x) (by linarith))
  rw [rem, ← h1.tsum_eq, mul_right_comm, ← tsum_mul_left]
  refine tsum_of_norm_bounded (hs.mul_left _).hasSum fun n => ?_
  rw [norm_mul, norm_pow, pow_add]
  have h2 : ‖x‖ ^ n ≤ (1 / 2 : ℝ) ^ n := by gcongr
  calc
    ‖bc p (n + ℓ)‖ * (‖x‖ ^ n * ‖x‖ ^ ℓ) ≤
        ‖bc p (n + ℓ)‖ * ((1 / 2 : ℝ) ^ n * ‖x‖ ^ ℓ) := by gcongr
    _ = _ := by
      rw [pow_add, one_div, inv_pow, inv_pow]
      field_simp

end MathlibExt.MedianSum
