import QOU.Transcendental.MathlibExt.GaussianThetaSum.HasSumGaussianThetaAux
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# `GaussianThetaSum`, step 4 of 9: `jacobiTheta₂_gaussian_functional_equation`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaSum` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 jacobiTheta₂_gaussian_functional_equation
-/

namespace MathlibExt
open Complex Real

/-- `jacobiTheta₂_functional_equation` at `τ = ia/π`, `z = −iac/π`, with the
prefactor `1/(−iτ)^{1/2}` identified as the real `(π/a)^{1/2}`. -/
theorem jacobiTheta₂_gaussian_functional_equation (a c : ℝ) (ha : 0 < a) :
    jacobiTheta₂ (-(Complex.I * a * c / π)) (Complex.I * a / π)
      = ((π / a : ℝ) : ℂ) ^ ((1 : ℂ) / 2) * Complex.exp ((a : ℂ) * c ^ 2)
        * jacobiTheta₂ (-(c : ℂ)) (Complex.I * π / a) := by
  have hπ : (π : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  have haC : (a : ℂ) ≠ 0 := by exact_mod_cast ha.ne'
  have e1 : -Complex.I * (Complex.I * (a : ℂ) / π) = ((a / π : ℝ) : ℂ) := by
    push_cast; field_simp; ring_nf; simp [Complex.I_sq]
  have e2 : -(Complex.I * (a : ℂ) * c / π) / (Complex.I * a / π) = -(c : ℂ) := by
    field_simp
  have e3 : -1 / (Complex.I * (a : ℂ) / π) = Complex.I * π / a := by
    field_simp; ring_nf; simp [Complex.I_sq]
  have e4 : -(π : ℂ) * Complex.I * (-(Complex.I * (a:ℂ) * c / π)) ^ 2 / (Complex.I * a / π)
      = (a : ℂ) * c ^ 2 := by
    field_simp; ring_nf; simp [Complex.I_sq]
  rw [jacobiTheta₂_functional_equation, e1, e2, e3, e4]
  have hcpow : (1 : ℂ) / ((a / π : ℝ) : ℂ) ^ ((1 : ℂ) / 2)
      = ((π / a : ℝ) : ℂ) ^ ((1 : ℂ) / 2) := by
    rw [show ((1:ℂ)/2) = (((1:ℝ)/2 : ℝ) : ℂ) by norm_num]
    rw [← Complex.ofReal_cpow (by positivity), ← Complex.ofReal_cpow (by positivity)]
    rw [← Complex.ofReal_one, ← Complex.ofReal_div, Complex.ofReal_inj]
    rw [show (π / a : ℝ) = (a / π : ℝ)⁻¹ by field_simp]
    rw [Real.inv_rpow (by positivity)]
    simp
  rw [hcpow]
end MathlibExt
