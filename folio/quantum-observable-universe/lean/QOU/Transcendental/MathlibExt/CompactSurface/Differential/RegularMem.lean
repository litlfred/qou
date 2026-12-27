import QOU.Transcendental.MathlibExt.CompactSurface.Differential.MeromorphicAtInChart

/-!
# The quotient of a holomorphic 1-form by `dF`: `regular_mem`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 regular_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

theorem regular_mem (F : Mero X.X) : regular F ∈ merFun X.X := fun x =>
  (((rep F).2 x).congr ((eventually_coordinate (mem_chart_source ℂ x)).2
    ((regular_spec F (mk_rep F) x).1.mono fun _ h => h.symm)) :)

end CompactSurface
