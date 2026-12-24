import QOU.Transcendental.MathlibExt.CompactSurface.Differential.EventuallyHolomorphic

/-!
# The quotient of a holomorphic 1-form by `dF`: `dF_change`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 dF_change
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

/-- The change of chart for `dF`. -/
theorem dF_change {F : Mero X.X} {x : X.X} {u : ℂ} (hu : u ∈ (chartAt ℂ x).target)
    (h : 0 ≤ ord ((chartAt ℂ x).symm u) F) :
    dF F x u = deriv (change X x ((chartAt ℂ x).symm u)) u *
      dF F ((chartAt ℂ x).symm u) (chartAt ℂ ((chartAt ℂ x).symm u) ((chartAt ℂ x).symm u)) :=
  deriv_coordinate hu (mem_chart_source ℂ _)
    ((regular_spec F (mk_rep F) ((chartAt ℂ x).symm u)).2 h).differentiableAt

end CompactSurface
