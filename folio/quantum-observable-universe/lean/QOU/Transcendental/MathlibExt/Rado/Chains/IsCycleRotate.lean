/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.IsCycleRotateOne

/-!
# Paths and cycles of arcs in the plane: `IsCycle.rotate`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `IsCycle.rotate`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem IsCycle.rotate (ds : List (E × Bool)) (h : IsCycle p ds) : ∀ n, IsCycle p (ds.rotate n)
  | 0 => by simpa using h
  | n + 1 => by
    have ih := IsCycle.rotate ds h n
    rw [← List.rotate_rotate]
    cases hds : ds.rotate n with
    | nil => rw [hds] at ih; exact ih.elim
    | cons d r =>
      rw [hds] at ih
      rw [List.rotate_cons_succ, List.rotate_zero]
      exact ih.rotate_one hs

end Chain

end MathlibExt.Rado
