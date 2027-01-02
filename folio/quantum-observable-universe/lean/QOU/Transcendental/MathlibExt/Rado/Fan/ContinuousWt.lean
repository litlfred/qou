/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.WtLeOne
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `continuous_wt`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `continuous_wt`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

theorem continuous_wt (v : Fin m) : Continuous (wt v) := by
  unfold wt; fun_prop

end Fan

end MathlibExt.Rado
