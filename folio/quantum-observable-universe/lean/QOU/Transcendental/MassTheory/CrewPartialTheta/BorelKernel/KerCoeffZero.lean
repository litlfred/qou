import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.BorelFnEq

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `kerCoeff_zero`

A step of `BorelKernel`.

Archimedean step: T2 kerCoeff_zero
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem kerCoeff_zero (N : ℕ) (g : ℤ → ℂ) : kerCoeff N g 0 = 0 := by simp [kerCoeff]

end MathlibExt.PartialTheta
