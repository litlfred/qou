import QOU.Transcendental.MassTheory.CrewPartialTheta.Source.QserSmul

/-!
# Resurgence of partial theta series: the functions of the source

A step of `Theorem12`.

Archimedean step: T2 pow_split
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

/-- The product of the two powers in formula (3) of the source. -/
theorem pow_split {α : ℝ} (hα : α ≠ 0) {y : ℝ} (hy : 0 < y) :
    I * exp (π / 4 * I) / ((I * α) ^ (3 / 2 : ℂ) * (1 / α + I * y) ^ (3 / 2 : ℂ)) =
      (1 + I * α * y) ^ ((-3 / 2 : ℝ) : ℂ) := by
  have hac : (α : ℂ) ≠ 0 := by exact_mod_cast hα
  set P : ℂ := I * α
  set Q : ℂ := 1 / α + I * y with hQ
  set Z : ℂ := 1 + I * α * y with hZ
  have hπ := Real.pi_pos
  have hQi : 0 < Q.im := by
    rw [hQ, show (1 / α + I * y : ℂ) = ((1 / α : ℝ) : ℂ) + I * y by push_cast; rfl]; simpa using hy
  have hQr : Q.re = 1 / α := by
    rw [hQ, show (1 / α + I * y : ℂ) = ((1 / α : ℝ) : ℂ) + I * y by push_cast; rfl]; simp
  have hZr : Z.re = 1 := by
    rw [hZ, show (1 + I * α * y : ℂ) = 1 + I * ((α * y : ℝ) : ℂ) by push_cast; ring]; simp
  have hP0 : P ≠ 0 := mul_ne_zero I_ne_zero hac
  have hQ0 : Q ≠ 0 := fun h => by simp [h] at hQi
  have hZ0 : Z ≠ 0 := fun h => by simp [h] at hZr
  have hPQ : P * Q = I * Z := by simp only [P, hQ, hZ]; field_simp
  have hZa := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (Or.inl (by rw [hZr]; norm_num : 0 < Z.re)))
  have hQa : 0 ≤ Q.arg := arg_nonneg_iff.2 hQi.le
  have hQp := arg_le_pi Q
  have l1 : log (P * Q) = log P + log Q := by
    refine (log_mul_eq_add_log_iff hP0 hQ0).2 ?_
    rcases lt_or_gt_of_ne hα with h | h
    · have : P.arg = -(π / 2) := by
        rw [arg_eq_neg_pi_div_two_iff]; exact ⟨by simp [P], by simpa [P] using h⟩
      rw [this]; constructor <;> linarith
    · have : P.arg = π / 2 := by
        rw [arg_eq_pi_div_two_iff]; exact ⟨by simp [P], by simpa [P] using h⟩
      have h3 := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2
        (Or.inl (by rw [hQr]; positivity : 0 < Q.re)))
      rw [this]; constructor <;> linarith
  have l2 : log (I * Z) = π / 2 * I + log Z := by
    rw [(log_mul_eq_add_log_iff I_ne_zero hZ0).2 (by rw [arg_I]; constructor <;> linarith), log_I]
  have e : exp (3 / 2 * (π / 2 * I)) = I * exp (π / 4 * I) := by
    rw [show (3 / 2 * (π / 2 * I) : ℂ) = π / 2 * I + π / 4 * I by ring, exp_add,
      exp_pi_div_two_mul_I]
  have hI : I * exp (π / 4 * I) ≠ 0 := mul_ne_zero I_ne_zero (exp_ne_zero _)
  rw [cpow_def_of_ne_zero hP0, cpow_def_of_ne_zero hQ0, cpow_def_of_ne_zero hZ0, ← exp_add,
    show log P * (3 / 2) + log Q * (3 / 2) = 3 / 2 * (π / 2 * I) + 3 / 2 * log Z by
      linear_combination (-3 / 2) * l1 + (3 / 2) * (congrArg log hPQ) + (3 / 2) * l2, exp_add, e,
    show log Z * ((-3 / 2 : ℝ) : ℂ) = -(3 / 2 * log Z) by push_cast; ring, exp_neg]
  field_simp

end QOU.MassTheory.CrewPartialTheta
