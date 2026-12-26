import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.FieldSimp

/-!
# The Coulomb dipole resolvent: `polyExp_ode`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 polyExp_ode
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real Set Filter Topology

/-- The radial operator on `(ar + br²) e^{−pr}`, for any centrifugal term `l` and coupling `c`. -/
theorem polyExp_ode (a b p l c κ : ℝ) {r : ℝ} (hr : 0 < r) :
    ∃ f' : ℝ → ℝ, ∃ f'' : ℝ,
      (∀ x, HasDerivAt (fun r => (a * r + b * r ^ 2) * exp (-(p * r))) (f' x) x) ∧
      HasDerivAt f' f'' r ∧
      -f'' + (l / r ^ 2 - c / r + κ ^ 2) * ((a * r + b * r ^ 2) * exp (-(p * r)))
        = (l * a / r + (l * b - 2 * b + 2 * p * a - c * a) + (4 * p - c) * b * r
            + (κ ^ 2 - p ^ 2) * (a * r + b * r ^ 2)) * exp (-(p * r)) := by
  have hE : ∀ x, HasDerivAt (fun x : ℝ => exp (-(p * x))) (exp (-(p * x)) * -p) x := fun x => by
    simpa using (((hasDerivAt_id x).const_mul p).neg).exp
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => a * x + b * x ^ 2) (a + 2 * b * x) x := fun x => by
    refine (((hasDerivAt_id x).const_mul a).add ((hasDerivAt_pow 2 x).const_mul b)).congr_deriv ?_
    simp; ring
  have h3 : HasDerivAt (fun x : ℝ => a + 2 * b * x) (2 * b) r := by
    simpa using ((hasDerivAt_id r).const_mul (2 * b)).const_add a
  refine ⟨fun x => (a + 2 * b * x) * exp (-(p * x)) + (a * x + b * x ^ 2) * (exp (-(p * x)) * -p), _,
    fun x => (h2 x).mul (hE x), ((h3.mul (hE r)).add ((h2 r).mul ((hE r).mul_const (-p)))), ?_⟩
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
