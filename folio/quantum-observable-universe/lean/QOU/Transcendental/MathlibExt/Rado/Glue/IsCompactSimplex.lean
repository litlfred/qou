/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Triangulation
import Mathlib.Analysis.Convex.Topology
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# `MathlibExt.Rado.Glue` — gluing triangulated pieces: `isCompact_simplex`

One step of `QOU.Transcendental.MathlibExt.Rado.Glue`.

Archimedean step: T3 `isCompact_simplex`
-/

namespace MathlibExt.Rado

open Set

variable {V : Type} [Fintype V] [DecidableEq V]

theorem isCompact_simplex (s : Finset V) : IsCompact (simplex s) := by
  unfold simplex
  exact ((s : Set V).toFinite.image vertexVec).isCompact_convexHull ℝ

end MathlibExt.Rado
