import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.LaplaceAddFun

/-!
# The two transforms and their difference equations: `laplace_const_mul`

A step of `Equation`.

Archimedean step: T2 laplace_const_mul
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem laplace_const_mul (c : ℂ) (h : ℂ → ℂ) (w : ℂ) : L.laplace (fun u => c * h u) w = c *
    L.laplace h w := by
  simp only [LaplaceKernel.laplace, ← integral_const_mul]
  congr 1; ext s; ring

end MathlibExt.TwoLevel.LaplaceKernel
