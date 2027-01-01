import QOU.Transcendental.MassTheory.FigureEightConeVolume.ConeLength
import QOU.MassTheory.FigureEightConeCurve
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# The path `(−e^{± ℓ(θ)}, e^{iθ/2})` lies on the A-polynomial curve of the figure-eight knot

Archimedean step: T3 `A41_cone_path`
-/

set_option autoImplicit false

namespace QOU.Mass.FigureEightConeVolume

open Real QOU.Mass.FourOneAPolynomialFromGluing

/-- For `0 ≤ θ ≤ 2π/3` the points `(L, M) = (−e^{ℓ(θ)}, e^{iθ/2})` and `(−e^{−ℓ(θ)}, e^{iθ/2})` lie on
the curve `A41 L M = 0`, and `ℓ(θ) = log |L|` at the first. -/
theorem A41_cone_path {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * π / 3) :
    A41 (-Complex.exp (coneLength θ)) (Complex.exp (θ / 2 * Complex.I)) = 0 ∧
      A41 (-Complex.exp (-coneLength θ)) (Complex.exp (θ / 2 * Complex.I)) = 0 ∧
      Real.log ‖-Complex.exp (coneLength θ)‖ = coneLength θ := by
  have hπ := pi_pos
  have hlow : -(1 / 2 : ℝ) ≤ cos θ := by
    have h := cos_le_cos_of_nonneg_of_le_pi h0 (by linarith : 2 * π / 3 ≤ π) h1
    have h' : cos (2 * π / 3) = -(1 / 2) := by
      rw [show 2 * π / 3 = π - π / 3 by ring, cos_pi_sub, cos_pi_div_three]
    linarith
  have hc : 1 ≤ 1 + cos θ - cos (2 * θ) := by
    rw [cos_two_mul]
    nlinarith [mul_nonneg (sub_nonneg.mpr (cos_le_one θ)) (by linarith : 0 ≤ 2 * cos θ + 1)]
  have hexp : exp (coneLength θ) + exp (-coneLength θ) = 2 * (1 + cos θ - cos (2 * θ)) := by
    unfold coneLength
    generalize 1 + cos θ - cos (2 * θ) = c at *
    have hs := sqrt_nonneg (c ^ 2 - 1)
    have hs2 := sq_sqrt (by nlinarith : (0 : ℝ) ≤ c ^ 2 - 1)
    have hpos : 0 < c + √(c ^ 2 - 1) := by linarith
    rw [exp_neg, exp_log hpos,
      inv_eq_of_mul_eq_one_right (by linear_combination -hs2 :
        (c + √(c ^ 2 - 1)) * (c - √(c ^ 2 - 1)) = 1)]
    ring
  have hexpC : Complex.exp (coneLength θ) + Complex.exp (-coneLength θ)
      = 2 * (1 + Complex.cos θ - Complex.cos (2 * θ)) := by exact_mod_cast hexp
  have hM : Complex.exp (θ / 2 * Complex.I) * Complex.exp (-(θ / 2 * Complex.I)) = 1 := by
    rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
  have hX : Complex.exp (coneLength θ) * Complex.exp (-coneLength θ) = 1 := by
    rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
  have h2 : Complex.exp (θ / 2 * Complex.I) ^ 2 + Complex.exp (-(θ / 2 * Complex.I)) ^ 2
      = 2 * Complex.cos θ := by
    rw [Complex.cos, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul]
    push_cast; ring_nf
  have h4 : Complex.exp (θ / 2 * Complex.I) ^ 4 + Complex.exp (-(θ / 2 * Complex.I)) ^ 4
      = 2 * Complex.cos (2 * θ) := by
    rw [Complex.cos, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul]
    push_cast; ring_nf
  refine ⟨?_, ?_, ?_⟩
  · rw [FigureEightConeCurve.A41_neg_eq_zero_iff hM hX, hexpC, h2, h4]; ring
  · rw [FigureEightConeCurve.A41_neg_eq_zero_iff hM ((mul_comm _ _).trans hX),
      add_comm, hexpC, h2, h4]; ring
  · rw [norm_neg, Complex.norm_exp, Complex.ofReal_re, log_exp]

end QOU.Mass.FigureEightConeVolume
