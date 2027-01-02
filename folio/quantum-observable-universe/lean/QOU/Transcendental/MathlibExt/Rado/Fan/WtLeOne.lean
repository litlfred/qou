/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.WtNonneg
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `wt_le_one`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `wt_le_one`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

theorem wt_le_one (hm : 0 < m) (v : Fin m) (θ : Real.Angle) : wt v θ ≤ 1 := by
  unfold wt
  refine max_le zero_le_one ?_
  have : 0 ≤ ‖θ - (((v : ℕ) : ℝ) * α m : ℝ)‖ / α m :=
    div_nonneg (norm_nonneg _) (α_pos hm).le
  linarith

end Fan

end MathlibExt.Rado
