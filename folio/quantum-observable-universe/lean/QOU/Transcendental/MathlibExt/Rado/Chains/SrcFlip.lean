/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.DsetFlip
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `src_flip`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `src_flip`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

@[simp] theorem src_flip (d : E × Bool) : src p (flip d) = tgt p d := by
  cases d with | mk e b => cases b <;> rfl

end Chain

end MathlibExt.Rado
