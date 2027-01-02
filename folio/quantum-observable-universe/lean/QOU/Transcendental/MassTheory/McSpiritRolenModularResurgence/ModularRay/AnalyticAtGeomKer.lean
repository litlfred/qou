import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ModularRay.GeomKerSmall

/-!
# The series of ray integrals is modular resurgent: `analyticAt_geomKer`

A step of `ModularRay`.

Archimedean step: T2 analyticAt_geomKer
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

theorem analyticAt_geomKer (ℓ : ℕ) {x : ℂ} (hx : x ≠ 1) : AnalyticAt ℂ (geomKer ℓ) x := by
  have h1 : AnalyticAt ℂ (fun x : ℂ => 1 - x) x := by fun_prop
  exact (by fun_prop : AnalyticAt ℂ (fun x : ℂ => x ^ ℓ) x).mul (h1.inv (sub_ne_zero.2 hx.symm))

end QOU.MassTheory.McSpiritRolenModularResurgence
