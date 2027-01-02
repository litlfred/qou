/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.TgtFlip

/-!
# Paths and cycles of arcs in the plane: `pset_rev`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `pset_rev`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

theorem pset_rev (ds : List (E × Bool)) : pset p (rev ds) = pset p ds := by
  induction ds with
  | nil => rfl
  | cons d r ih =>
    simp only [rev, List.map_cons, List.reverse_cons, pset_append, pset_cons] at ih ⊢
    rw [ih]; simp [union_comm]

end Chain

end MathlibExt.Rado
