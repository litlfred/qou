import QOU.Transcendental.MathlibExt.CompactSurface.ChartDerivative.MfderivSymm

/-!
# Derivatives in different charts: `coeff_eq`

One step towards `deriv_coordinate`; see `ChartDerivative.lean`.

Archimedean step: T3 coeff_eq
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable (X : CompactRiemannSurface)
variable {X}

/-- The coefficient of a form in the chart at `x₀`, from its coefficients at the points. -/
theorem coeff_eq (η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) {x₀ : X.X} {u : ℂ}
    (hu : u ∈ (chartAt ℂ x₀).target) :
    coeff X η x₀ u = deriv (change X x₀ ((chartAt ℂ x₀).symm u)) u *
      (η ((chartAt ℂ x₀).symm u) : ℂ →L[ℂ] ℂ) (1 : ℂ) := by
  rw [coeff, mfderiv_symm hu]
  have := (η ((chartAt ℂ x₀).symm u) : ℂ →L[ℂ] ℂ).map_smul
    (deriv (change X x₀ ((chartAt ℂ x₀).symm u)) u) (1 : ℂ)
  refine Eq.trans (congrArg (η ((chartAt ℂ x₀).symm u) : ℂ →L[ℂ] ℂ) ?_) this
  exact (mul_one (deriv (change X x₀ ((chartAt ℂ x₀).symm u)) u)).symm

end CompactSurface
