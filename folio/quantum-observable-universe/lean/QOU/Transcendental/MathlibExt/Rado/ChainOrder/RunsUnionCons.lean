/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainOrder.CutRun

/-!
# Cutting along a path in pieces: `runsUnion_cons`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainOrder`.

Archimedean step: T3 `runsUnion_cons`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane} (hs : Sys p)

include hs

/-- The points of a list of paths. -/
def runsUnion (Qs : List (List (E × Bool) × Plane × Plane)) : Set Plane :=
  {z | ∃ Q ∈ Qs, z ∈ pset p Q.1}

omit hs in
theorem runsUnion_cons (Q : List (E × Bool) × Plane × Plane) (Qs) :
    runsUnion (p := p) (Q :: Qs) = pset p Q.1 ∪ runsUnion (p := p) Qs := by
  ext z; simp [runsUnion]

end Chain

end MathlibExt.Rado
