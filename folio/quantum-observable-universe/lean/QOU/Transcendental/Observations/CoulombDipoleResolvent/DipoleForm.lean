import QOU.Transcendental.Observations.CoulombDipoleResolvent
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-!
# The Coulomb dipole resolvent: `dip_form`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 dip_form
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `⟨v, (H − E)v⟩ = 1/p`: the dipole sum rule, evaluated on the state. -/
theorem dip_form {p : ℝ} (hp : 0 < p) :
    ∫ r in Ioi (0:ℝ), dip p r * (2 / r * exp (-(p * r))) = 1 / p := by
  have h := integral_rpow_mul_exp_neg_mul_Ioi (a := 1) (r := 2 * p) (by norm_num) (by positivity)
  rw [Gamma_one, sub_self, rpow_one] at h
  have e : ∫ r in Ioi (0:ℝ), dip p r * (2 / r * exp (-(p * r)))
      = ∫ t in Ioi (0:ℝ), 2 * (t ^ (0:ℝ) * exp (-(2 * p * t))) := by
    refine setIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
    have hr' : r ≠ 0 := (show (0:ℝ) < r from hr).ne'
    have : exp (-(2 * p * r)) = exp (-(p * r)) * exp (-(p * r)) := by rw [← exp_add]; ring_nf
    simp only [dip, rpow_zero, this]; field_simp
  rw [e, MeasureTheory.integral_const_mul, h]; field_simp

end QOU.Observations.CoulombDipoleResolvent
