/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `pset_cons`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `pset_cons`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

@[simp] theorem pset_cons (d : E × Bool) (r : List (E × Bool)) :
    pset p (d :: r) = dset p d ∪ pset p r := rfl

end Chain

end MathlibExt.Rado
