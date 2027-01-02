/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.DiscHomeoApply

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `ψ_zero`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `ψ_zero`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

variable (m)

variable {m}

/-- The centre of the disc goes to the centre vertex. -/
theorem ψ_zero : ψ m 0 = vertexVec none := by
  funext o
  cases o with
  | none => simp [ψ_none, vertexVec]
  | some v => simp [ψ, vertexVec]

end Fan

end MathlibExt.Rado
