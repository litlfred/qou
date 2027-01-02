/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.ContinuousPsi

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `ψ_none`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `ψ_none`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

variable (m)

variable {m}

theorem ψ_none (z : ℂ) : ψ m z none = 1 - ‖z‖ := rfl

end Fan

end MathlibExt.Rado
