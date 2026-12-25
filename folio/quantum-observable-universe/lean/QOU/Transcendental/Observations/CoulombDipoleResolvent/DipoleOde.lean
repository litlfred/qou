import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledOde

/-!
# The Coulomb dipole resolvent: `resS_ode`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resS_ode
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The 1s case: `−χ″ + 2χ/r² − 2pχ/r + κ²χ = r e^{−pr}`. -/
theorem resS_ode {p κ : ℝ} (hp : 0 < p) (hκ : p < 2 * κ) {r : ℝ} (hr : 0 < r) :
    ∃ χ' : ℝ → ℝ, ∃ χ'' : ℝ, (∀ x, 0 < x → HasDerivAt (resS p κ) (χ' x) x) ∧
      HasDerivAt χ' χ'' r ∧
      -χ'' + 2 / r ^ 2 * resS p κ r - 2 * p / r * resS p κ r + κ ^ 2 * resS p κ r = dip p r := by
  have hκ0 : 0 < κ := by linarith
  have h := resC_ode (β := p / κ) hp hκ0 (by rw [div_lt_iff₀ hκ0]; linarith) hr
  rwa [div_mul_cancel₀ _ hκ0.ne'] at h

end QOU.Observations.CoulombDipoleResolvent
