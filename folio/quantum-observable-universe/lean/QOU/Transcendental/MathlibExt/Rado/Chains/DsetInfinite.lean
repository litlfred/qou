/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsCycleMemSrc

/-!
# Paths and cycles of arcs in the plane: `dset_infinite`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `dset_infinite`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem dset_infinite (d : E × Bool) : (dset p d).Infinite :=
  (Set.Icc_infinite (zero_lt_one' ℝ)).image (hs.inj d.1)

end Chain

end MathlibExt.Rado
