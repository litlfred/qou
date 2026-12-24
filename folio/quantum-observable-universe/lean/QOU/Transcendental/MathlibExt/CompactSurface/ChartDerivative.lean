import QOU.Transcendental.BringsSurface.ReyesCaroccaCorrected
import QOU.Transcendental.MathlibExt.CompactSurface.Points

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

/-- The tangent vector of the coordinate, in the chart at the point. -/
theorem mfderiv_symm {x₀ : X.X} {u : ℂ} (hu : u ∈ (chartAt ℂ x₀).target) :
    (mfderiv 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ x₀).symm u : ℂ →L[ℂ] ℂ) (1 : ℂ) =
      deriv (change X x₀ ((chartAt ℂ x₀).symm u)) u := by
  have h : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ x₀).symm u :=
    (mdifferentiable_chart x₀).mdifferentiableAt_symm hu
  refine (congrArg (fun L : ℂ →L[ℂ] ℂ => L (1 : ℂ)) (MDifferentiableAt.mfderiv h)).trans ?_
  simp only [writtenInExtChartAt, extChartAt, mfld_simps, fderivWithin_univ]
  rfl

/-- The coefficient of a form in the chart at `x₀`, from its coefficients at the points. -/
theorem coeff_eq (η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) {x₀ : X.X} {u : ℂ}
    (hu : u ∈ (chartAt ℂ x₀).target) :
    coeff X η x₀ u = deriv (change X x₀ ((chartAt ℂ x₀).symm u)) u *
      (η ((chartAt ℂ x₀).symm u) : ℂ →L[ℂ] ℂ) (1 : ℂ) := by
  rw [coeff, mfderiv_symm hu]
  have := (η ((chartAt ℂ x₀).symm u) : ℂ →L[ℂ] ℂ).map_smul
    (deriv (change X x₀ ((chartAt ℂ x₀).symm u)) u) (1 : ℂ)
  rw [smul_eq_mul, mul_one] at this
  exact this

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
