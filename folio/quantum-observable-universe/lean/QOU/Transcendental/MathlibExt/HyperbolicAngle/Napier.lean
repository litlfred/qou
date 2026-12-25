/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Napier's rule for the vertex figure

The dihedral angle `θ` and the face angle `α` at a vertex with `n` faces satisfy
`cos θ = 1 - 2 (1 + cos (2π/n)) / (1 + cos α)` (`MathlibExt.HyperbolicDihedral.dihedral_star`). In
half-angles this is `cos (α/2) sin (θ/2) = cos (π/n)`.

Archimedean step: T3 napier
-/

set_option autoImplicit false

namespace MathlibExt.HyperbolicDihedral

open Real

/-- **Napier's rule**: `cos (α/2) sin (θ/2) = cos (π/n)`. -/
theorem napier {n : ℕ} (hn : 2 ≤ n) {α θ : ℝ} (a0 : 0 ≤ α) (a1 : α ≤ π) (t0 : 0 ≤ θ) (t1 : θ ≤ π)
    (hne : 1 + cos α ≠ 0) (h : cos θ = 1 - 2 * (1 + cos (2 * π / n)) / (1 + cos α)) :
    cos (α / 2) * sin (θ / 2) = cos (π / n) := by
  have hpi := Real.pi_pos
  have hn0 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hκ : 0 ≤ cos (π / n) := by
    refine cos_nonneg_of_mem_Icc ⟨?_, div_le_div_of_nonneg_left hpi.le (by norm_num) hn0⟩
    have : 0 ≤ π / n := by positivity
    linarith
  have hca : 0 ≤ cos (α / 2) := cos_nonneg_of_mem_Icc ⟨by linarith, by linarith⟩
  have hst : 0 ≤ sin (θ / 2) := sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have e1 : cos α = 2 * cos (α / 2) ^ 2 - 1 := by rw [← cos_two_mul]; ring_nf
  have e2 : cos θ = 1 - 2 * sin (θ / 2) ^ 2 := by
    have := cos_two_mul (θ / 2)
    rw [cos_sq'] at this
    rw [show θ = 2 * (θ / 2) by ring, this]; ring_nf
  have e3 : cos (2 * π / n) = 2 * cos (π / n) ^ 2 - 1 := by
    rw [← cos_two_mul, mul_div_assoc]
  have k : 2 * sin (θ / 2) ^ 2 * (1 + cos α) = 2 * (1 + cos (2 * π / n)) := by
    rw [← eq_div_iff hne]; linarith
  rw [← sq_eq_sq₀ (mul_nonneg hca hst) hκ, mul_pow]
  rw [e1, e3] at k
  linarith

end MathlibExt.HyperbolicDihedral
