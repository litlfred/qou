import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.KernelBound

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `kernel_analytic`

A step of `BorelKernel`.

Archimedean step: T2 kernel_analytic
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem kernel_analytic (q : ℝ) {x : ℂ} (hx : 1 - x ∈ slitPlane) :
    AnalyticAt ℂ (fun x : ℂ => (1 - x) ^ ((-q : ℝ) : ℂ)) x :=
  (analyticAt_const.sub analyticAt_id).cpow analyticAt_const hx

end MathlibExt.PartialTheta
