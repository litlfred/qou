import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledState
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The Coulomb dipole resolvent: `dipTwo_energy`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 dipTwo_energy
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `(H − E)v = (4/r − 4p) e^{−pr}` for the 2s dipole. -/
theorem dipTwo_energy (p : ℝ) {r : ℝ} (hr : 0 < r) :
    ∃ v' : ℝ → ℝ, ∃ v'' : ℝ, (∀ x, HasDerivAt (dipTwo p) (v' x) x) ∧ HasDerivAt v' v'' r ∧
      -v'' + 2 / r ^ 2 * dipTwo p r - 4 * p / r * dipTwo p r + p ^ 2 * dipTwo p r
        = (4 / r - 4 * p) * exp (-(p * r)) := by
  have hE : ∀ x, HasDerivAt (fun x : ℝ => exp (-(p * x))) (exp (-(p * x)) * -p) x := fun x => by
    simpa using (((hasDerivAt_id x).const_mul p).neg).exp
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x * (2 - p * x)) (2 - 2 * p * x) x := fun x => by
    refine ((hasDerivAt_id x).mul (((hasDerivAt_id x).const_mul p).const_sub 2)).congr_deriv ?_
    simp only [id]; ring
  have h3 : HasDerivAt (fun x : ℝ => 2 - 2 * p * x) (-(2 * p)) r := by
    simpa using ((hasDerivAt_id r).const_mul (2 * p)).const_sub 2
  refine ⟨fun x => (2 - 2 * p * x) * exp (-(p * x)) + x * (2 - p * x) * (exp (-(p * x)) * -p), _,
    fun x => (h2 x).mul (hE x), ((h3.mul (hE r)).add ((h2 r).mul ((hE r).mul_const (-p)))), ?_⟩
  simp only [dipTwo]
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
