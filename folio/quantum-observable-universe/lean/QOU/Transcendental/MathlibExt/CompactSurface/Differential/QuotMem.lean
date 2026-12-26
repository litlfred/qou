import QOU.Transcendental.MathlibExt.CompactSurface.Differential.QuotEventually

/-!
# The quotient of a holomorphic 1-form by `dF`: `quot_mem`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 quot_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

theorem quot_mem (F : Mero X.X) {η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ}
    (hη : η ∈ holomorphicForms X) : quot F η ∈ merFun X.X := fun x =>
  (((coeff_analytic hη x (mem_chart_target ℂ x)).meromorphicAt.div
    (dF_meromorphic F x (mem_chart_target ℂ x))).congr
      ((quot_eventually F η x).mono fun _ h => h.symm) :)

end CompactSurface
