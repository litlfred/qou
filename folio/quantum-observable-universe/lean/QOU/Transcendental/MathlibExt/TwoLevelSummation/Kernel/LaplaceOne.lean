import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.IntegrableExpPowMul

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `laplace_one`

A step of `Kernel`.

Archimedean step: T2 laplace_one
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

theorem laplace_one {w : ℂ} (hw : w ∈ L.D) : L.laplace (fun _ => 1) w = 1 := by
  simp only [laplace, mul_one, L.integral_K w hw]

end LaplaceKernel

end MathlibExt.TwoLevel
