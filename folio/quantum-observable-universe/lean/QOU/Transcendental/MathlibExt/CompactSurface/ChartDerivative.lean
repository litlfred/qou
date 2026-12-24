import QOU.Transcendental.MathlibExt.CompactSurface.ChartDerivative.CoeffEq

/-!
# Derivatives in different charts

`change X x₀ y` is the change of coordinates from the chart at `x₀` to the chart at `y`; its
derivative is not zero. `coeff_eq` and `deriv_coordinate` say how a 1-form and the derivative of a
function change.

Archimedean step: T3 deriv_coordinate
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable (X : CompactRiemannSurface)
variable {X}

/-- The derivative of a function in two charts. -/
theorem deriv_coordinate {f : X.X → ℂ} {x₀ y : X.X} {u : ℂ} (hu : u ∈ (chartAt ℂ x₀).target)
    (hy : (chartAt ℂ x₀).symm u ∈ (chartAt ℂ y).source)
    (hf : DifferentiableAt ℂ (fun w => f ((chartAt ℂ y).symm w)) (change X x₀ y u)) :
    deriv (fun w => f ((chartAt ℂ x₀).symm w)) u = deriv (change X x₀ y) u *
      deriv (fun w => f ((chartAt ℂ y).symm w)) (change X x₀ y u) := by
  have h1 : (fun w => f ((chartAt ℂ x₀).symm w)) =ᶠ[𝓝 u]
      (fun w => f ((chartAt ℂ y).symm w)) ∘ change X x₀ y := by
    filter_upwards [((chartAt ℂ x₀).continuousAt_symm hu).eventually
      ((chartAt ℂ y).open_source.mem_nhds hy)] with w hw
    change _ = f ((chartAt ℂ y).symm (chartAt ℂ y ((chartAt ℂ x₀).symm w)))
    rw [(chartAt ℂ y).left_inv hw]
  rw [h1.deriv_eq, mul_comm]
  exact (hf.hasDerivAt.comp u (change_differentiableAt hu hy).hasDerivAt).deriv

end CompactSurface
