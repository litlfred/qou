import QOU.Transcendental.MathlibExt.CompactSurface.ChartDerivative
import QOU.Transcendental.MathlibExt.CompactSurface.DerivOrder
import QOU.Transcendental.MathlibExt.CompactSurface.Values

/-!
# The quotient of a holomorphic 1-form by `dF`: `meromorphicAt_inChart`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 meromorphicAt_inChart
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

/-- A function in the chart at `x`. -/
noncomputable def inChart (f : X.X → ℂ) (x : X.X) (w : ℂ) : ℂ := f ((chartAt ℂ x).symm w)

theorem meromorphicAt_inChart (f : merFun X.X) (x : X.X) {u : ℂ} (hu : u ∈ (chartAt ℂ x).target) :
    MeromorphicAt (inChart (f : X.X → ℂ) x) u := by
  have hs := (chartAt ℂ x).map_target hu
  have h := (ordAt_eq (mdifferentiable_chart x) (mdifferentiable_chart ((chartAt ℂ x).symm u)) hs
    (mem_chart_source ℂ _) (f.2 ((chartAt ℂ x).symm u))).1
  rw [MerAt, (chartAt ℂ x).right_inv hu] at h
  exact h

end CompactSurface
