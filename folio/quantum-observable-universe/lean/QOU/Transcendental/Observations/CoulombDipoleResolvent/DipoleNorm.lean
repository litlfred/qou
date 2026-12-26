import QOU.Transcendental.Observations.CoulombDipoleResolvent
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-!
# The Coulomb dipole resolvent: `dip_norm`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 dip_norm
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `‖v‖² = 1/(4p³)`. -/
theorem dip_norm {p : ℝ} (hp : 0 < p) : ∫ r in Ioi (0:ℝ), dip p r ^ 2 = 1 / (4 * p ^ 3) := by
  have h := integral_rpow_mul_exp_neg_mul_Ioi (a := 3) (r := 2 * p) (by norm_num) (by positivity)
  have hG : Gamma 3 = 2 := by
    rw [show (3:ℝ) = ((2:ℕ):ℝ) + 1 by norm_num, Gamma_nat_eq_factorial]; norm_num [Nat.factorial]
  rw [hG, show (3:ℝ) - 1 = ((2:ℕ):ℝ) by norm_num, show (3:ℝ) = ((3:ℕ):ℝ) by norm_num,
    rpow_natCast] at h
  have e : ∫ r in Ioi (0:ℝ), dip p r ^ 2 = ∫ t in Ioi (0:ℝ), t ^ ((2:ℕ):ℝ) * exp (-(2 * p * t)) := by
    refine setIntegral_congr_fun measurableSet_Ioi fun r _ => ?_
    simp only [dip, rpow_natCast]
    rw [mul_pow, ← exp_nat_mul]; congr 2; push_cast; ring
  rw [e, h]; field_simp; norm_num

end QOU.Observations.CoulombDipoleResolvent
