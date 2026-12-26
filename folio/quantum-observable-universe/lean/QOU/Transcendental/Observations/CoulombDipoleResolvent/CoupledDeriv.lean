import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledOde

/-!
# The Coulomb dipole resolvent: `resC_deriv`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resC_deriv
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `resC` is twice differentiable, and its second derivative is read off the equation. -/
theorem resC_deriv {β p κ : ℝ} (hp : 0 < p) (hκ0 : 0 < κ) (hβ : β < 2) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (resC β p κ) (deriv (resC β p κ) x) x ∧
      HasDerivAt (deriv (resC β p κ))
        ((2 / x ^ 2 - 2 * (β * κ) / x + κ ^ 2) * resC β p κ x - x * exp (-(p * x))) x := by
  obtain ⟨u', u'', h, h', e⟩ := resC_ode hp hκ0 hβ hx
  have hev : deriv (resC β p κ) =ᶠ[𝓝 x] u' := by
    filter_upwards [Ioi_mem_nhds hx] with y hy using (h y hy).deriv
  refine ⟨(h x hx).differentiableAt.hasDerivAt, (h'.congr_of_eventuallyEq hev).congr_deriv ?_⟩
  unfold dip at e
  linear_combination -e

end QOU.Observations.CoulombDipoleResolvent
