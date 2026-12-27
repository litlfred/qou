import QOU.Transcendental.MathlibExt.CompactSurface.Differential.QuotEq

/-!
# The quotient of a holomorphic 1-form by `dF`: `coeff_analytic`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 coeff_analytic
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

theorem coeff_analytic {η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} (hη : η ∈ holomorphicForms X)
    (x : X.X) {u : ℂ} (hu : u ∈ (chartAt ℂ x).target) : AnalyticAt ℂ (coeff X η x) u :=
  (hη x).analyticAt ((chartAt ℂ x).open_target.mem_nhds hu)

end CompactSurface
