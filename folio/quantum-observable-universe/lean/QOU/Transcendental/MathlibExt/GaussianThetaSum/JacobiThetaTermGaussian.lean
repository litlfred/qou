import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# `GaussianThetaSum`, step 1 of 9: `jacobiTheta₂_term_gaussian`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaSum` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 jacobiTheta₂_term_gaussian
-/

namespace MathlibExt

open Complex Real

/-- The `jacobiTheta₂` term at `τ = ia/π`, `z = −iac/π` is a shifted Gaussian:
`exp(2πinz + πin²τ) = e^{ac²}·e^{−a(n−c)²}`. -/
theorem jacobiTheta₂_term_gaussian (a c : ℝ) (n : ℤ) :
    jacobiTheta₂_term n (-(Complex.I * a * c / π)) (Complex.I * a / π)
      = Complex.exp ((a : ℂ) * c ^ 2) * Complex.exp (-(a : ℂ) * ((n : ℂ) - c) ^ 2) := by
  unfold jacobiTheta₂_term
  rw [← Complex.exp_add]
  congr 1
  have hπ : (π : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  field_simp; ring_nf; simp [Complex.I_sq]; ring
end MathlibExt
