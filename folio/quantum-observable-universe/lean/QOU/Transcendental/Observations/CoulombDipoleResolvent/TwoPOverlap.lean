import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPChannels
import QOU.Transcendental.Observations.CoulombDipoleResolvent.PolyExpIntegral

/-!
# The Coulomb dipole resolvent: `twoP_oneS_overlap`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 twoP_oneS_overlap
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The overlap of the S part with the 1s state `r e^{−2pr}`, and the norm of that state. Their quotient `16/(729p⁶) · 32p³ = 512/(729p³)` is the weight of the 1s level. -/
theorem twoP_oneS_overlap {p : ℝ} (hp : 0 < p) :
    ∫ r in Ioi (0:ℝ), gradS p r * (r * exp (-(2 * p * r))) = 4 / (27 * p ^ 3) ∧
      ∫ r in Ioi (0:ℝ), (r * exp (-(2 * p * r))) ^ 2 = 1 / (32 * p ^ 3) := by
  have h := fun n => integral_pow_exp n (by positivity : 0 < 3 * p)
  constructor
  · have e : ∀ r ∈ Ioi (0:ℝ), gradS p r * (r * exp (-(2 * p * r)))
        = 3 * (r ^ 2 * exp (-(3 * p * r))) - p * (r ^ 3 * exp (-(3 * p * r))) := by
      intro r _
      rw [gradS, show -(3 * p * r) = -(p * r) + -(2 * p * r) by ring, exp_add]; ring
    rw [setIntegral_congr_fun measurableSet_Ioi e,
      MeasureTheory.integral_sub ((h 2).1.const_mul _) ((h 3).1.const_mul _),
      MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul, (h 2).2, (h 3).2]
    norm_num [Nat.factorial]
    field_simp
    norm_num
  · have e : ∀ r ∈ Ioi (0:ℝ), (r * exp (-(2 * p * r))) ^ 2 = r ^ 2 * exp (-(4 * p * r)) := by
      intro r _
      rw [mul_pow, ← exp_nat_mul]; congr 2; push_cast; ring
    rw [setIntegral_congr_fun measurableSet_Ioi e, (integral_pow_exp 2 (by positivity : 0 < 4 * p)).2]
    norm_num [Nat.factorial]
    field_simp
    norm_num

end QOU.Observations.CoulombDipoleResolvent
