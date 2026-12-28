import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianRay.HasGermPolyAddKerSum

/-!
# `analyticAt_rem`

A step of `MedianRay`.

Archimedean step: T2 analyticAt_rem
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

theorem analyticAt_rem (p : ℝ) (ℓ : ℕ) {x : ℂ} (hx : 1 - x ∈ slitPlane) :
    AnalyticAt ℂ (rem p ℓ) x := by
  have h1 : AnalyticAt ℂ (fun x : ℂ => 1 - x) x := by fun_prop
  refine (h1.cpow analyticAt_const hx).sub ?_
  fun_prop

end QOU.MassTheory.McSpiritRolenModularResurgence
