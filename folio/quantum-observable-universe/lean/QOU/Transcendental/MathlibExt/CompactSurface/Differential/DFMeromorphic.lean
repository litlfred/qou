import QOU.Transcendental.MathlibExt.CompactSurface.Differential.MkRegular

/-!
# The quotient of a holomorphic 1-form by `dF`: `dF_meromorphic`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 dF_meromorphic
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

/-- The derivative of `F` in the chart at `x`. -/
noncomputable def dF (F : Mero X.X) (x : X.X) : ℂ → ℂ := deriv (inChart (regular F) x)

theorem dF_meromorphic (F : Mero X.X) (x : X.X) {u : ℂ} (hu : u ∈ (chartAt ℂ x).target) :
    MeromorphicAt (dF F x) u :=
  meromorphicAt_deriv (meromorphicAt_inChart ⟨regular F, regular_mem F⟩ x hu)

end CompactSurface
