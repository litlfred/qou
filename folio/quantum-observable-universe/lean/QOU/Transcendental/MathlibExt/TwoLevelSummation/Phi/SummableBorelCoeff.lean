import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi.NormBorelCoeffLe

/-!
# The `q`-Borel transform of the square of the `q`-Euler series: `summable_borelCoeff`

A step of `Phi`.

Archimedean step: T2 summable_borelCoeff
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology LaplaceKernel

theorem summable_borelCoeff {q ξ : ℂ} (hq : 1 < ‖q‖) (hξ : ‖ξ‖ < 1) :
    Summable fun m => ‖borelCoeff q m * ξ ^ m‖ := by
  have h1 : Summable fun m : ℕ => ((m : ℝ) + 1) * ‖ξ‖ ^ m := by
    have := (summable_pow_mul_geometric_of_norm_lt_one 1 (r := ‖ξ‖) (by simpa)).add
      (summable_geometric_of_norm_lt_one (x := ‖ξ‖) (by simpa))
    refine this.congr fun m => ?_
    ring
  refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun m => ?_) h1
  rw [norm_mul, norm_pow]
  exact mul_le_mul_of_nonneg_right (norm_borelCoeff_le hq m) (by positivity)

end MathlibExt.TwoLevel
