import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.HalfPow

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `dual_exp_eq`

A step of `ThetaDual`.

Archimedean step: T2 dual_exp_eq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem dual_exp_eq (N m : ℕ) (t : ℂ) : exp (-(I * rate N * m * t⁻¹)) =
    exp (2 * π * I * m * (-1 / (4 * N ^ 2 * t))) := by
  congr 1; rw [rate]; push_cast
  rcases eq_or_ne t 0 with rfl | ht
  · simp
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · simp
  have : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  field_simp; ring

end MathlibExt.PartialTheta
