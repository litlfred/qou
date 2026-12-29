import QOU.Transcendental.MathlibExt.QDiffSummation.LaurentCoeff

/-!
# Uniqueness of the Laurent expansion

Archimedean step: T1 laurentCoeff_of_hasSum
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Complex Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- If `f(z) = ∑ aₙ zⁿ` on the unit circle, absolutely, then the `aₙ` are the Laurent
coefficients. -/
theorem laurentCoeff_of_hasSum {f : ℂ → E} {a : ℤ → E} (ha : Summable fun n => ‖a n‖)
    (h : ∀ z : ℂ, ‖z‖ = 1 → HasSum (fun n : ℤ => z ^ n • a n) (f z)) (m : ℤ) :
    laurentCoeff f m = a m := by
  have hcm : ∀ t, ‖circleMap 0 1 t‖ = 1 := fun t => by simp
  have hc0 : ∀ t, circleMap 0 1 t ≠ 0 := fun t => by
    rw [← norm_pos_iff, hcm]; exact one_pos
  have hint : HasSum (fun n : ℤ => ∮ z in C(0, 1), z ^ (-m - 1) • z ^ n • a n)
      (∮ z in C(0, 1), z ^ (-m - 1) • f z) := by
    refine intervalIntegral.hasSum_integral_of_dominated_convergence (fun n _ => ‖a n‖)
      (fun n => ?_) (fun n => ?_) ?_ ?_ ?_
    · refine Continuous.aestronglyMeasurable ?_
      have h1 : Continuous fun t => deriv (circleMap 0 1) t := by
        simp only [deriv_circleMap]; fun_prop
      have h2 : ∀ k : ℤ, Continuous fun t => circleMap 0 1 t ^ k := fun k =>
        (continuous_circleMap 0 1).zpow₀ k fun t => Or.inl (hc0 t)
      exact h1.smul ((h2 _).smul ((h2 n).smul continuous_const))
    · refine Filter.Eventually.of_forall fun t _ => le_of_eq ?_
      simp only [norm_smul, norm_zpow, hcm, one_zpow, one_mul, deriv_circleMap, norm_mul, norm_I,
        mul_one]
    · exact Filter.Eventually.of_forall fun _ _ => ha
    · exact intervalIntegrable_const
    · exact Filter.Eventually.of_forall fun t _ =>
        ((h _ (hcm t)).const_smul (circleMap 0 1 t ^ (-m - 1))).const_smul _
  have hterm : ∀ n : ℤ, (∮ z in C(0, 1), z ^ (-m - 1) • z ^ n • a n) =
      if n = m then (2 * Real.pi * I : ℂ) • a m else 0 := by
    intro n
    have h1 : (∮ z in C(0, 1), z ^ (-m - 1) • z ^ n • a n) =
        ∮ z in C(0, 1), (z - 0) ^ (n - m - 1) • a n := by
      refine circleIntegral.integral_congr zero_le_one fun z hz => ?_
      have hz0 : z ≠ 0 := by rintro rfl; simp at hz
      rw [smul_smul, ← zpow_add₀ hz0, sub_zero]
      congr 2; ring
    rw [h1, circleIntegral.integral_smul_const]
    split_ifs with hnm
    · subst hnm
      rw [show n - n - 1 = (-1 : ℤ) by ring]
      simp only [zpow_neg_one]
      rw [circleIntegral.integral_sub_center_inv _ one_ne_zero]
    · rw [circleIntegral.integral_sub_zpow_of_ne (by omega), zero_smul]
  simp_rw [hterm] at hint
  rw [laurentCoeff, hint.unique (hasSum_ite_eq m _), inv_smul_smul₀ two_pi_I_ne_zero]

end MathlibExt.QDiffSummation
