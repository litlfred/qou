import QOU.Transcendental.MathlibExt.CompactSurface.Differential.CoeffAnalytic

/-!
# The quotient of a holomorphic 1-form by `dF`: `quot_eventually`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 quot_eventually
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

theorem quot_eventually (F : Mero X.X) (η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (x : X.X) :
    ∀ᶠ w in 𝓝[≠] (chartAt ℂ x x),
      quot F η ((chartAt ℂ x).symm w) = coeff X η x w / dF F x w :=
  (eventually_holomorphic F x (mem_chart_target ℂ x)).mono fun _ hw => quot_eq η hw.1 hw.2

end CompactSurface
