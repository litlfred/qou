import QOU.Transcendental.MathlibExt.CompactSurface.Differential.RegularMem

/-!
# The quotient of a holomorphic 1-form by `dF`: `mk_regular`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 mk_regular
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

theorem mk_regular (F : Mero X.X) : mk ⟨regular F, regular_mem F⟩ = F := by
  conv_rhs => rw [← mk_rep F]
  exact mk_eq.2 fun x => (regular_spec F (mk_rep F) x).1

end CompactSurface
