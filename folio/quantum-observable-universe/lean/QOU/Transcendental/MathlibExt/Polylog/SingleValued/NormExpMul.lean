import QOU.Transcendental.MathlibExt.Polylog.Sign

/-!
# `SingleValued`, `norm_exp_mul_of_norm_one`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 norm_exp_mul_of_norm_one
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- `|eᵗ u| = eᵗ` for `|u| = 1`. -/
theorem norm_exp_mul_of_norm_one {u : ℂ} (hu : ‖u‖ = 1) (t : ℝ) : ‖Complex.exp t * u‖ = Real.exp t := by
  rw [norm_mul, hu, mul_one, Complex.norm_exp_ofReal]

end Polylog
