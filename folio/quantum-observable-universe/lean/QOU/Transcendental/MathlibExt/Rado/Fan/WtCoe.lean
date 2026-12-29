/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.NormAngleMul
import MathlibExt.Rado.FloorRound
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `wt_coe`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `wt_coe`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

/-- The tent weight at an angle `(k + s)` sectors, as a plain real expression. -/
theorem wt_coe (hm : 0 < m) (v : Fin m) (t : ℝ) :
    wt v (((t * α m : ℝ)) : Real.Angle) =
      max 0 (1 - |(t - v) - round ((t - v) / m) * m|) := by
  unfold wt
  rw [← Real.Angle.coe_sub, ← sub_mul, norm_angle_mul hm,
    mul_div_cancel_left₀ _ (α_pos hm).ne']

end Fan

end MathlibExt.Rado
