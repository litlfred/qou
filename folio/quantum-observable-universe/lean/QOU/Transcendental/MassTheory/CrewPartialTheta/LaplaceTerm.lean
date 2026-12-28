import QOU.Transcendental.MassTheory.CrewPartialTheta.LaplaceTerm.MedConstNePrime

/-!
# Resurgence of partial theta series: one term of the Laplace integral

A step of `Theorem12`.

Archimedean step: T2 medCoeff_eq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem medCoeff_eq (hN : 0 < N) (l : ℕ) :
    2 / medConst (-3 / 2) * (dualCoeff N g (l * l) / (I * rate N * (l * l : ℕ))) = medCoeff N g l
        := by
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have hp : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have h2 : (Real.sqrt 2 : ℂ) * Real.sqrt 2 = 2 := by
    rw [← ofReal_mul, Real.mul_self_sqrt (by norm_num)]; norm_num
  have h20 : (Real.sqrt 2 : ℂ) ≠ 0 := fun h => by rw [h] at h2; norm_num at h2
  have he : exp (π / 4 * I) * exp (π / 4 * I) = I := by
    rw [← exp_add, show (π / 4 * I + π / 4 * I : ℂ) = π / 2 * I by ring, exp_pi_div_two_mul_I]
  have he0 := exp_ne_zero (π / 4 * I)
  rcases Nat.eq_zero_or_pos l with rfl | hl
  · simp [medCoeff]
  have hl' : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
  rw [medConst_eq, dualCoeff, sq_sq, medCoeff, rate, exp_neg]
  generalize exp (π / 4 * I) = E at *
  push_cast
  field_simp
  linear_combination (four N g l) * (-8 : ℂ) * he + 4 * four N g l * I * h2

end MathlibExt.PartialTheta
