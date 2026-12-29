import QOU.Transcendental.MassTheory.CrewPartialTheta.CosineTransform.FourBound

/-!
# `hasSum_class`

A step of `CosineTransform`.

Archimedean step: T2 hasSum_class
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- One residue class: Jacobi's transformation. -/
theorem hasSum_class {N : ℕ} (hN : 0 < N) (m : ℤ) {t : ℂ} (ht : 0 < t.im) :
    HasSum (fun j : ℤ => exp (2 * π * I * (m + N * j) ^ 2 * t))
      (1 / (-I * (2 * N ^ 2 * t)) ^ (1 / 2 : ℂ) *
        jacobiTheta₂ (m / N) (-1 / (2 * N ^ 2 * t))) := by
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have ht0 : t ≠ 0 := fun h => by simp [h] at ht
  have him : 0 < (2 * N ^ 2 * t : ℂ).im := by
    rw [show (2 * N ^ 2 * t : ℂ) = ((2 * N ^ 2 : ℝ) : ℂ) * t by push_cast; ring, im_ofReal_mul]
    have : (0 : ℝ) < N := by exact_mod_cast hN
    positivity
  have h := (hasSum_jacobiTheta₂_term (2 * m * N * t) him).mul_left (exp (2 * π * I * m ^ 2 * t))
  rw [jacobiTheta₂_functional_equation] at h
  have e1 : (2 * m * N * t / (2 * N ^ 2 * t) : ℂ) = m / N := by field_simp
  have e2 : exp (2 * π * I * m ^ 2 * t) * (1 / (-I * (2 * N ^ 2 * t)) ^ (1 / 2 : ℂ) *
      exp (-π * I * (2 * m * N * t) ^ 2 / (2 * N ^ 2 * t)) *
        jacobiTheta₂ (m / N) (-1 / (2 * N ^ 2 * t))) =
      1 / (-I * (2 * N ^ 2 * t)) ^ (1 / 2 : ℂ) * jacobiTheta₂ (m / N) (-1 / (2 * N ^ 2 * t)) := by
    have : exp (-π * I * (2 * m * N * t) ^ 2 / (2 * N ^ 2 * t)) =
        (exp (2 * π * I * m ^ 2 * t))⁻¹ := by
      rw [← exp_neg]; congr 1; field_simp
    rw [this]
    have := exp_ne_zero (2 * π * I * m ^ 2 * t)
    field_simp
  rw [e1, e2] at h
  refine h.congr_fun fun j => ?_
  rw [jacobiTheta₂_term, ← exp_add]; congr 1; ring

end MathlibExt.PartialTheta
