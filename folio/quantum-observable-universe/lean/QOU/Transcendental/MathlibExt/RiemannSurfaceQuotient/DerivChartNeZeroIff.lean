/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.CoeffPullback

set_option autoImplicit false

/-!
# The points where a holomorphic map is not branched

Let the holomorphic map `q : X → Y` be the function `C` in charts. Then `C'(z)` is zero exactly when the derivative of `q` is zero at
the point with coordinate `z`.

Archimedean step: T3 `deriv_chart_ne_zero_iff`
-/

open Filter Topology

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace RiemannSurfaceField

variable {X Y : CompactRiemannSurface}

/-- The derivative of `q` at `p`, in the charts at `p` and `q p`. -/
noncomputable def slope (q : X.X → Y.X) (p : X.X) : ℂ := (mfderiv 𝓘(ℂ) 𝓘(ℂ) q p : ℂ →L[ℂ] ℂ) (1 : ℂ)

theorem deriv_chart_ne_zero_iff {q : X.X → Y.X} (hq : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q) {x₀ : X.X} {y₀ : Y.X} {z : ℂ}
    (hz : z ∈ (chartAt ℂ x₀).target) (hy : q ((chartAt ℂ x₀).symm z) ∈ (chartAt ℂ y₀).source) :
    deriv (fun z => chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z))) z ≠ 0 ↔ slope q ((chartAt ℂ x₀).symm z) ≠ 0 := by
  let η : ∀ y : Y.X, TangentSpace 𝓘(ℂ) y →L[ℂ] ℂ := fun _ => ContinuousLinearMap.id ℂ ℂ
  have h1 := (coeff_pullback hq η hz hy).2
  have hw := (chartAt ℂ y₀).map_source hy
  rw [CompactSurface.coeff_eq _ hz, CompactSurface.coeff_eq _ hw] at h1
  have h2 := CompactSurface.change_deriv_ne_zero (X := X) hz (mem_chart_source ℂ ((chartAt ℂ x₀).symm z))
  have h3 := CompactSurface.change_deriv_ne_zero (X := Y) hw
    (mem_chart_source ℂ ((chartAt ℂ y₀).symm (chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z)))))
  have h4 : deriv (CompactSurface.change X x₀ ((chartAt ℂ x₀).symm z)) z * slope q ((chartAt ℂ x₀).symm z) =
      deriv (CompactSurface.change Y y₀ ((chartAt ℂ y₀).symm (chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z)))))
        (chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z))) * 1 * deriv (fun z => chartAt ℂ y₀ (q ((chartAt ℂ x₀).symm z))) z := h1
  rw [mul_one] at h4
  constructor
  · intro h h0
    rw [h0, mul_zero] at h4
    exact mul_ne_zero h3 h h4.symm
  · intro h h0
    rw [h0, mul_zero] at h4
    exact mul_ne_zero h2 h h4

end RiemannSurfaceField
