import QOU.Transcendental.MassTheory.CrewPartialTheta.HalfPlane.ToUpperBoundary

/-!
# Resurgence of partial theta series: the right half-plane: `toUpper_involutive`

A step of `HalfPlane`.

Archimedean step: T2 toUpper_involutive
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem toUpper_involutive {b : ℕ} (hb : 0 < b) (x : ℂ) : I / (2 * π * b * toUpper b x) = x := by
  have h1 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have h3 : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  rcases eq_or_ne x 0 with rfl | hx
  · simp [toUpper]
  rw [toUpper]; field_simp

end MathlibExt.PartialTheta
