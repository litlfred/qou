import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.DifferentiableAtSub

/-!
# Poles and growth of the `q`-Borel transform of the square: `phi_differentiableAt`

A step of `Poles`.

Archimedean step: T2 phi_differentiableAt
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

theorem phi_differentiableAt (hq : 1 < ‖q‖) {ξ : ℂ} (h : ∀ n : ℕ, ξ ≠ q ^ n) :
    DifferentiableAt ℂ (phi q) ξ := by
  have := differentiableAt_sub hq Set.univ (ξ₀ := ξ) fun n _ => h n
  simp only [Set.indicator_univ] at this; exact this

end MathlibExt.TwoLevel
