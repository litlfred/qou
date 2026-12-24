import QOU.Transcendental.MathlibExt.CompactSurface.ChartDerivative.ChangeDifferentiableAt

/-!
# Derivatives in different charts: `change_deriv_ne_zero`

One step towards `deriv_coordinate`; see `ChartDerivative.lean`.

Archimedean step: T3 change_deriv_ne_zero
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable (X : CompactRiemannSurface)
variable {X}

theorem change_deriv_ne_zero {x₀ y : X.X} {u : ℂ} (hu : u ∈ (chartAt ℂ x₀).target)
    (hy : (chartAt ℂ x₀).symm u ∈ (chartAt ℂ y).source) : deriv (change X x₀ y) u ≠ 0 := by
  have h1 : change X x₀ y u ∈ (chartAt ℂ y).target := (chartAt ℂ y).map_source hy
  have h2 : (chartAt ℂ y).symm (change X x₀ y u) = (chartAt ℂ x₀).symm u :=
    (chartAt ℂ y).left_inv hy
  refine deriv_ne_zero_of_inverse (σ := change X y x₀) (change_differentiableAt hu hy)
    (change_differentiableAt h1 (by rw [h2]; exact (chartAt ℂ x₀).map_target hu)) ?_
  have h3 : ∀ᶠ w in 𝓝 u, w ∈ (chartAt ℂ x₀).target := (chartAt ℂ x₀).open_target.mem_nhds hu
  have h4 : ∀ᶠ w in 𝓝 u, (chartAt ℂ x₀).symm w ∈ (chartAt ℂ y).source :=
    ((chartAt ℂ x₀).continuousAt_symm hu).eventually ((chartAt ℂ y).open_source.mem_nhds hy)
  filter_upwards [h3, h4] with w hw hw'
  change chartAt ℂ x₀ ((chartAt ℂ y).symm (chartAt ℂ y ((chartAt ℂ x₀).symm w))) = w
  rw [(chartAt ℂ y).left_inv hw', (chartAt ℂ x₀).right_inv hw]

end CompactSurface
