import QOU.Transcendental.MathlibExt.CompactSurface.Differential.DFChange

/-!
# The quotient of a holomorphic 1-form by `dF`: `quot_eq`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 quot_eq
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

/-- The quotient `η / dF` of a form. -/
noncomputable def quot (F : Mero X.X) (η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (y : X.X) : ℂ :=
  (η y : ℂ →L[ℂ] ℂ) (1 : ℂ) / dF F y (chartAt ℂ y y)

/-- In every chart, `η / dF` is the quotient of the coefficients. -/
theorem quot_eq {F : Mero X.X} (η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) {x : X.X} {u : ℂ}
    (hu : u ∈ (chartAt ℂ x).target) (h : 0 ≤ ord ((chartAt ℂ x).symm u) F) :
    quot F η ((chartAt ℂ x).symm u) = coeff X η x u / dF F x u := by
  rw [coeff_eq η hu, dF_change hu h, quot,
    mul_div_mul_left _ _ (change_deriv_ne_zero hu (mem_chart_source ℂ _))]

end CompactSurface
