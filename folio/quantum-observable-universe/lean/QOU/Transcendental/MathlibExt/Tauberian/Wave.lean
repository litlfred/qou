import Mathlib.Analysis.Fourier.FourierTransform

/-!
# The waves of the Fourier transform

`wave t x = exp (-2 π i t x)`, and the Fourier transform as the integral against these waves.

Archimedean step: T3 `fourier_eq`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Filter Topology Set

/-- The wave `exp (-2 π i t x)`. -/
noncomputable def wave (t x : ℝ) : ℂ := cexp (↑(-2 * Real.pi * t * x) * I)

/-- The Fourier transform as the integral against the waves. -/
theorem fourier_eq (h : ℝ → ℂ) (x : ℝ) : 𝓕 h x = ∫ t, wave t x * h t := by
  rw [Real.fourierIntegral_real_eq_integral_exp_smul]; rfl

end Tauberian
