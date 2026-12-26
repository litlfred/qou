import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledState
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The Coulomb dipole resolvent: `twoP_ode`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 twoP_ode
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `r² e^{−pr}` is the 2p state: `(H − E) r² e^{−pr} = 0`, so the resolvent acts on it as the number `1/(κ² − p²)`. -/
theorem twoP_ode (p κ : ℝ) {r : ℝ} (hr : 0 < r) :
    ∃ f' : ℝ → ℝ, ∃ f'' : ℝ, (∀ x, HasDerivAt (fun r => r ^ 2 * exp (-(p * r))) (f' x) x) ∧
      HasDerivAt f' f'' r ∧
      -f'' + 2 / r ^ 2 * (r ^ 2 * exp (-(p * r))) - 4 * p / r * (r ^ 2 * exp (-(p * r)))
          + κ ^ 2 * (r ^ 2 * exp (-(p * r)))
        = (κ ^ 2 - p ^ 2) * (r ^ 2 * exp (-(p * r))) := by
  have hE : ∀ x, HasDerivAt (fun x : ℝ => exp (-(p * x))) (exp (-(p * x)) * -p) x := fun x => by
    simpa using (((hasDerivAt_id x).const_mul p).neg).exp
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := fun x => by
    simpa using hasDerivAt_pow 2 x
  refine ⟨fun x => (2 * x) * exp (-(p * x)) + x ^ 2 * (exp (-(p * x)) * -p), _,
    fun x => (h2 x).mul (hE x),
    ((((hasDerivAt_id r).const_mul 2).mul (hE r)).add ((h2 r).mul ((hE r).mul_const (-p)))), ?_⟩
  simp only [id]
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
