/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `norm_angle_mul`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `norm_angle_mul`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

/-- The norm of an angle that is a multiple of a sector, in sector units. -/
theorem norm_angle_mul (hm : 0 < m) (t : ℝ) :
    ‖(((t * α m : ℝ)) : Real.Angle)‖ = α m * |t - round (t / m) * m| := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have h := AddCircle.norm_eq (p := 2 * Real.pi) (x := t * α m)
  change ‖((t * α m : ℝ) : AddCircle (2 * Real.pi))‖ = _
  rw [h]
  have e1 : (2 * Real.pi)⁻¹ * (t * α m) = t / m := by
    unfold α; field_simp
  have e2 : t * α m - round (t / m) * (2 * Real.pi) = α m * (t - round (t / m) * m) := by
    unfold α; field_simp
  rw [e1, e2, abs_mul, abs_of_pos (α_pos hm)]

end Fan

end MathlibExt.Rado
