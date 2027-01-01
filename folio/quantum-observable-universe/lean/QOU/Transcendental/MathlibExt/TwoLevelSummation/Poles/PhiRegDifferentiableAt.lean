import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.PhiRegSelf

/-!
# Poles and growth of the `q`-Borel transform of the square: `phiReg_differentiableAt`

A step of `Poles`.

Archimedean step: T2 phiReg_differentiableAt
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

theorem phiReg_differentiableAt (hq : 1 < ‖q‖) (m : ℕ) {ξ : ℂ} (h : ∀ n : ℕ, n ≠ m → ξ ≠ q ^ n) :
    DifferentiableAt ℂ (phiReg q m) ξ := by
  have h1 : DifferentiableAt ℂ (phiRest q m) ξ := differentiableAt_sub hq {m}ᶜ fun n hn => h n hn
  unfold phiReg
  exact (by fun_prop : DifferentiableAt ℂ (fun ξ => (q ^ m ^ 2)⁻¹ * ξ ^ (2 * m) *
      (q ^ m + ξ)) ξ).add
    ((by fun_prop : DifferentiableAt ℂ (fun ξ => q ^ m - ξ) ξ).mul h1)

end MathlibExt.TwoLevel
