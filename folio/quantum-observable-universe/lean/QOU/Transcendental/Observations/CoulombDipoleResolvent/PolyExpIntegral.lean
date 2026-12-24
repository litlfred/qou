import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic.Positivity

/-!
# The Coulomb dipole resolvent: `integral_pow_exp`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 integral_pow_exp
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `rⁿ e^{−cr}` is integrable on `(0, ∞)` with integral `n!/c^{n+1}`. -/
theorem integral_pow_exp (n : ℕ) {c : ℝ} (hc : 0 < c) :
    IntegrableOn (fun r : ℝ => r ^ n * exp (-(c * r))) (Ioi 0) ∧
      ∫ r in Ioi (0:ℝ), r ^ n * exp (-(c * r)) = n.factorial / c ^ (n + 1) := by
  have h : ∫ r in Ioi (0:ℝ), r ^ n * exp (-(c * r)) = n.factorial / c ^ (n + 1) := by
    have h := integral_rpow_mul_exp_neg_mul_Ioi (a := n + 1) (r := c) (by positivity) hc
    rw [Gamma_nat_eq_factorial, add_sub_cancel_right] at h
    simp only [rpow_natCast] at h
    rw [h, show ((n:ℝ) + 1) = ((n + 1 : ℕ) : ℝ) by push_cast; ring, rpow_natCast, one_div,
      inv_pow]
    ring
  refine ⟨?_, h⟩
  by_contra hn
  rw [integral_undef hn] at h
  have : (0:ℝ) < n.factorial / c ^ (n + 1) := by positivity
  linarith

end QOU.Observations.CoulombDipoleResolvent
