import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPState
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledOde

/-!
# The Coulomb dipole resolvent: `resTwo_ode`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resTwo_ode
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **The resolvent on the 2s dipole**: `resTwo` solves the radial equation of the P wave at the coupling of the 2s state, at every photon energy `κ² − p² > 0`. -/
theorem resTwo_ode {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) {r : ℝ} (hr : 0 < r) :
    ∃ u' : ℝ → ℝ, ∃ u'' : ℝ, (∀ x, 0 < x → HasDerivAt (resTwo p κ) (u' x) x) ∧
      HasDerivAt u' u'' r ∧
      -u'' + 2 / r ^ 2 * resTwo p κ r - 4 * p / r * resTwo p κ r + κ ^ 2 * resTwo p κ r
        = dipTwo p r := by
  have hκ0 : 0 < κ := hp.trans hκ
  have hβ : 2 * p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  obtain ⟨a', a'', ha, ha', ea⟩ := resC_ode (β := 2 * p / κ) hp hκ0 hβ hr
  obtain ⟨f', f'', hf, hf', ef⟩ := twoP_ode p κ hr
  have hd : κ ^ 2 - p ^ 2 ≠ 0 := by nlinarith
  refine ⟨fun x => 2 * a' x - p / (κ ^ 2 - p ^ 2) * f' x, _,
    fun x hx => ((ha x hx).const_mul 2).sub ((hf x).const_mul _),
    (ha'.const_mul 2).sub (hf'.const_mul _), ?_⟩
  rw [div_mul_cancel₀ _ hκ0.ne'] at ea
  have hc : p / (κ ^ 2 - p ^ 2) * (κ ^ 2 - p ^ 2) = p := div_mul_cancel₀ _ hd
  simp only [resTwo, dipTwo, dip] at *
  linear_combination 2 * ea - p / (κ ^ 2 - p ^ 2) * ef - r ^ 2 * exp (-(p * r)) * hc

end QOU.Observations.CoulombDipoleResolvent
