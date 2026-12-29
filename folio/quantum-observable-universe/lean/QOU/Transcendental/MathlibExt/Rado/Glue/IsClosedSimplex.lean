/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Glue.IsCompactSimplex

/-!
# `MathlibExt.Rado.Glue` — gluing triangulated pieces: `isClosed_simplex`

One step of `QOU.Transcendental.MathlibExt.Rado.Glue`.

Archimedean step: T3 `isClosed_simplex`
-/

namespace MathlibExt.Rado

open Set

variable {V : Type} [Fintype V] [DecidableEq V]

theorem isClosed_simplex (s : Finset V) : IsClosed (simplex s) :=
  (isCompact_simplex s).isClosed

end MathlibExt.Rado
