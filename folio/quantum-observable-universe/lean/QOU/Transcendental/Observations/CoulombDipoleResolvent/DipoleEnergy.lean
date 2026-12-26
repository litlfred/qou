import QOU.Transcendental.Observations.CoulombDipoleResolvent

/-!
# The Coulomb dipole resolvent: `dip_energy`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 dip_energy
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `(H − E)v = (2/r) e^{−pr}` for the 1s dipole `v = r e^{−pr}`. -/
theorem dip_energy {p : ℝ} {r : ℝ} (hr : 0 < r) :
    ∃ v' : ℝ → ℝ, ∃ v'' : ℝ, (∀ x, HasDerivAt (dip p) (v' x) x) ∧ HasDerivAt v' v'' r ∧
      -v'' + 2 / r ^ 2 * dip p r - 2 * p / r * dip p r + p ^ 2 * dip p r
        = 2 / r * exp (-(p * r)) := by
  have he : ∀ x : ℝ, HasDerivAt (fun x => exp (-(p * x))) (exp (-(p * x)) * -(p * 1)) x :=
    fun x => (((hasDerivAt_id x).const_mul p).neg).exp
  refine ⟨fun x => 1 * exp (-(p * x)) + x * (exp (-(p * x)) * -(p * 1)), _,
    fun x => (hasDerivAt_id x).mul (he x),
    ((he r).const_mul 1).add ((hasDerivAt_id r).mul ((he r).mul_const _)), ?_⟩
  simp only [dip, id]
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
