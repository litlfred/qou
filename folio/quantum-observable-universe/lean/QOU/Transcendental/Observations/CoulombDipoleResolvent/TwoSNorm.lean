import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledState
import QOU.Transcendental.Observations.CoulombDipoleResolvent.PolyExpIntegral

/-!
# The Coulomb dipole resolvent: `dipTwo_norm`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 dipTwo_norm
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `‖v‖² = 1/(4p³)` for the 2s dipole, the same as for 1s at the same scale. -/
theorem dipTwo_norm {p : ℝ} (hp : 0 < p) : ∫ r in Ioi (0:ℝ), dipTwo p r ^ 2 = 1 / (4 * p ^ 3) := by
  have h := fun n => integral_pow_exp n (by positivity : 0 < 2 * p)
  have e : ∀ r ∈ Ioi (0:ℝ), dipTwo p r ^ 2 = 4 * (r ^ 2 * exp (-(2 * p * r)))
      - 4 * p * (r ^ 3 * exp (-(2 * p * r))) + p ^ 2 * (r ^ 4 * exp (-(2 * p * r))) := by
    intro r _
    have : exp (-(2 * p * r)) = exp (-(p * r)) ^ 2 := by rw [← exp_nat_mul]; congr 1; push_cast; ring
    rw [this, dipTwo]; ring
  have i : IntegrableOn (fun r => 4 * (r ^ 2 * exp (-(2 * p * r)))
      - 4 * p * (r ^ 3 * exp (-(2 * p * r)))) (Ioi 0) :=
    ((h 2).1.const_mul _).sub ((h 3).1.const_mul _)
  rw [setIntegral_congr_fun measurableSet_Ioi e, MeasureTheory.integral_add i ((h 4).1.const_mul _),
    MeasureTheory.integral_sub ((h 2).1.const_mul _) ((h 3).1.const_mul _),
    MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul,
    MeasureTheory.integral_const_mul, (h 2).2, (h 3).2, (h 4).2]
  norm_num [Nat.factorial]
  field_simp
  norm_num

end QOU.Observations.CoulombDipoleResolvent
