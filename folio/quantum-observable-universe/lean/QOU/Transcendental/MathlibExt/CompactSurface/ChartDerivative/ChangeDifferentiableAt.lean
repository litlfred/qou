import QOU.Transcendental.BringsSurface.ReyesCaroccaCorrected
import QOU.Transcendental.MathlibExt.CompactSurface.Points

/-!
# Derivatives in different charts: `change_differentiableAt`

One step towards `deriv_coordinate`; see `ChartDerivative.lean`.

Archimedean step: T3 change_differentiableAt
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable (X : CompactRiemannSurface)

instance : IsManifold 𝓘(ℂ) 1 X.X := IsManifold.of_le (n := ∞) (by exact_mod_cast le_top)

/-- The change of coordinates from the chart at `x₀` to the chart at `y`. -/
noncomputable def change (x₀ y : X.X) (u : ℂ) : ℂ := chartAt ℂ y ((chartAt ℂ x₀).symm u)

variable {X}

theorem change_differentiableAt {x₀ y : X.X} {u : ℂ} (hu : u ∈ (chartAt ℂ x₀).target)
    (hy : (chartAt ℂ x₀).symm u ∈ (chartAt ℂ y).source) :
    DifferentiableAt ℂ (change X x₀ y) u :=
  mdifferentiableAt_iff_differentiableAt.1
    (((mdifferentiable_chart y).mdifferentiableAt hy).comp u
      ((mdifferentiable_chart x₀).mdifferentiableAt_symm hu))

end CompactSurface
