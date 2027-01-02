import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.PhiDifferentiableAt

/-!
# Poles and growth of the `q`-Borel transform of the square: `summable_phiTerm`

A step of `Poles`.

Archimedean step: T2 summable_phiTerm
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

theorem summable_phiTerm (hq : 1 < ‖q‖) (ξ : ℂ) : Summable (phiTerm q ξ) := by
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt (2 * (‖ξ‖ + 1)) hq
  refine (summable_nat_add_iff N).1 (Summable.of_norm_bounded
    (((summable_nat_add_iff N).2 (summable_gauss hq (norm_nonneg ξ))).mul_left (1 + 2 / 1))
        fun n => ?_)
  have h1 := norm_sub_norm_le (q ^ (n + N)) ξ
  have h2 : ‖q‖ ^ N ≤ ‖q ^ (n + N)‖ :=
      by rw [norm_pow]; exact pow_le_pow_right₀ hq.le (Nat.le_add_left _ _)
  have h3 := norm_nonneg ξ
  refine norm_phiTerm_le hq one_pos _ (by linarith) fun h0 => ?_
  rw [h0] at h2; linarith

end MathlibExt.TwoLevel
