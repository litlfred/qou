import QOU.Transcendental.MathlibExt.CompactSurface.ChartDerivative.ChangeDerivNeZero

/-!
# Derivatives in different charts: `mfderiv_symm`

One step towards `deriv_coordinate`; see `ChartDerivative.lean`.

Archimedean step: T3 mfderiv_symm
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable (X : CompactRiemannSurface)
variable {X}

/-- The tangent vector of the coordinate, in the chart at the point. -/
theorem mfderiv_symm {x₀ : X.X} {u : ℂ} (hu : u ∈ (chartAt ℂ x₀).target) :
    (mfderiv 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ x₀).symm u : ℂ →L[ℂ] ℂ) (1 : ℂ) =
      deriv (change X x₀ ((chartAt ℂ x₀).symm u)) u := by
  have h : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ x₀).symm u :=
    (mdifferentiable_chart x₀).mdifferentiableAt_symm hu
  refine (congrArg (fun L : ℂ →L[ℂ] ℂ => L (1 : ℂ)) (MDifferentiableAt.mfderiv h)).trans ?_
  simp only [writtenInExtChartAt, extChartAt, mfld_simps, fderivWithin_univ]
  rfl

end CompactSurface
