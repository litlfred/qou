/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.SrcFlip
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `tgt_flip`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `tgt_flip`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

@[simp] theorem tgt_flip (d : E × Bool) : tgt p (flip d) = src p d := by
  cases d with | mk e b => cases b <;> rfl

end Chain

end MathlibExt.Rado
