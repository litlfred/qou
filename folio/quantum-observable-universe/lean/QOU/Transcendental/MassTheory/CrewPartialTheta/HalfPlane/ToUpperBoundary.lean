import QOU.Transcendental.MassTheory.CrewPartialTheta.HalfPlane.ConeRe

/-!
# Resurgence of partial theta series: the right half-plane: `toUpper_boundary`

A step of `HalfPlane`.

Archimedean step: T2 toUpper_boundary
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The boundary point with coordinate `r` in the upper half-plane. -/
theorem toUpper_boundary {b : ℕ} (hb : 0 < b) {r : ℝ} (hr : r ≠ 0) :
    toUpper b (I / (2 * π * b * r)) = r := by
  have h1 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have h2 : (r : ℂ) ≠ 0 := by exact_mod_cast hr
  have h3 : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  rw [toUpper]; field_simp

end MathlibExt.PartialTheta
