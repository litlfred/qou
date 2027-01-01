/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.WtEq
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `wt_nonneg`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `wt_nonneg`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

theorem wt_nonneg (v : Fin m) (θ : Real.Angle) : 0 ≤ wt v θ := le_max_left _ _

end Fan

end MathlibExt.Rado
