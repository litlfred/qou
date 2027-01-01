/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Glue.IsClosedSimplex

/-!
# `MathlibExt.Rado.Glue` — gluing triangulated pieces: `isCompact_realization`

One step of `QOU.Transcendental.MathlibExt.Rado.Glue`.

Archimedean step: T3 `isCompact_realization`
-/

namespace MathlibExt.Rado

open Set

variable {V : Type} [Fintype V] [DecidableEq V]

theorem isCompact_realization (K : Finset (Finset V)) : IsCompact (realization K) :=
  K.isCompact_biUnion fun s _ => isCompact_simplex s

end MathlibExt.Rado
