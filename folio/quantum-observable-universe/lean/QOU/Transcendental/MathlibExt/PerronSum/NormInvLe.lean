import MathlibExt.HalfPlaneNorm
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Decay of `1/(s (s + 1))`

Step of `QOU.Transcendental.MathlibExt.PerronSum`; bean qou-pddf.

Archimedean step: T2 norm_inv_le
-/

set_option autoImplicit false

namespace PerronSum

open Complex

/-- On `Re s ≥ a > 0`, `1/(s (s + 1))` is `O((1 + |Im s|)^{-2})`. -/
theorem norm_inv_le {a : ℝ} (ha : 0 < a) {s : ℂ} (hs : a ≤ s.re) :
    ‖(s * (s + 1))⁻¹‖ ≤ ((1 + a) / a) ^ 2 * (1 + |s.im|) ^ (-2 : ℝ) := by
  have h1 := norm_ge ha hs
  have h2 := norm_ge ha (s := s + 1) (by simp; linarith)
  have h3 : (s + 1).im = s.im := by simp
  rw [h3] at h2
  have hp : 0 < 1 + |s.im| := by positivity
  rw [norm_inv, norm_mul, Real.rpow_neg hp.le, Real.rpow_two]
  rw [show ((1 + a) / a) ^ 2 * ((1 + |s.im|) ^ 2)⁻¹
    = (a / (1 + a) * (1 + |s.im|) * (a / (1 + a) * (1 + |s.im|)))⁻¹ by field_simp]
  exact inv_anti₀ (by positivity) (mul_le_mul h1 h2 (by positivity) (norm_nonneg _))

end PerronSum
