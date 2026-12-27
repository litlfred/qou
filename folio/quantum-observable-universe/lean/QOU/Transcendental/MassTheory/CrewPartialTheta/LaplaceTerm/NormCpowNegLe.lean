import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay

/-!
# Resurgence of partial theta series: one term of the Laplace integral: `norm_cpow_neg_le`

A step of `LaplaceTerm`.

Archimedean step: T2 norm_cpow_neg_le
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem norm_cpow_neg_le {z : ℂ} {c q : ℝ} (hc : 0 < c) (h : c ≤ ‖z‖) (hq : 0 ≤ q) :
    ‖z ^ ((-q : ℝ) : ℂ)‖ ≤ c ^ (-q) := by
  rw [norm_cpow_real]
  exact Real.rpow_le_rpow_of_nonpos hc h (by linarith)

end MathlibExt.PartialTheta
