/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.MemPset

/-!
# Paths and cycles of arcs in the plane: `dset_flip`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `dset_flip`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

@[simp] theorem dset_flip (d : E × Bool) : dset p (flip d) = dset p d := rfl

end Chain

end MathlibExt.Rado
