import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledState
import QOU.Transcendental.Observations.CoulombDipoleResolvent.PolyExpIntegral

/-!
# The Coulomb dipole resolvent: `dipTwo_form`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 dipTwo_form
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `⟨v, (H − E)v⟩ = 2/p` for the 2s dipole. -/
theorem dipTwo_form {p : ℝ} (hp : 0 < p) :
    ∫ r in Ioi (0:ℝ), dipTwo p r * ((4 / r - 4 * p) * exp (-(p * r))) = 2 / p := by
  have h := fun n => integral_pow_exp n (by positivity : 0 < 2 * p)
  have e : ∀ r ∈ Ioi (0:ℝ), dipTwo p r * ((4 / r - 4 * p) * exp (-(p * r)))
      = 8 * (r ^ 0 * exp (-(2 * p * r))) - 12 * p * (r ^ 1 * exp (-(2 * p * r)))
        + 4 * p ^ 2 * (r ^ 2 * exp (-(2 * p * r))) := by
    intro r hr
    have hr' : r ≠ 0 := (show (0:ℝ) < r from hr).ne'
    have : exp (-(2 * p * r)) = exp (-(p * r)) ^ 2 := by rw [← exp_nat_mul]; congr 1; push_cast; ring
    rw [this, dipTwo]; field_simp; ring
  have i : IntegrableOn (fun r => 8 * (r ^ 0 * exp (-(2 * p * r)))
      - 12 * p * (r ^ 1 * exp (-(2 * p * r)))) (Ioi 0) :=
    ((h 0).1.const_mul _).sub ((h 1).1.const_mul _)
  rw [setIntegral_congr_fun measurableSet_Ioi e, MeasureTheory.integral_add i ((h 2).1.const_mul _),
    MeasureTheory.integral_sub ((h 0).1.const_mul _) ((h 1).1.const_mul _),
    MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul,
    MeasureTheory.integral_const_mul, (h 0).2, (h 1).2, (h 2).2]
  norm_num [Nat.factorial]
  field_simp
  norm_num

end QOU.Observations.CoulombDipoleResolvent
