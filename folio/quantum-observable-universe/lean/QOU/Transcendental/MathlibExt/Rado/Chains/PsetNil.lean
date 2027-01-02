/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Cutting
import MathlibExt.Rado.DirectedList

/-!
# Paths and cycles of arcs in the plane: `pset_nil`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `pset_nil`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

/-- An edge system: each edge an arc, and two edges meet only at ends. -/
structure Sys : Prop where
  cont : ∀ e, ContinuousOn (p e) I
  inj : ∀ e, InjOn (p e) I
  meet : ∀ e e', e ≠ e' → ∀ z ∈ p e '' I, z ∈ p e' '' I → z = p e 0 ∨ z = p e 1

/-- The start of a directed edge. -/
def src (d : E × Bool) : Plane := if d.2 then p d.1 0 else p d.1 1

/-- The end of a directed edge. -/
def tgt (d : E × Bool) : Plane := if d.2 then p d.1 1 else p d.1 0

/-- The points of a directed edge. -/
def dset (d : E × Bool) : Set Plane := p d.1 '' I

/-- The points of a list of directed edges. -/
def pset : List (E × Bool) → Set Plane
  | [] => ∅
  | d :: r => dset p d ∪ pset r

/-- A path from `a` to `b`. -/
def IsPath : List (E × Bool) → Plane → Plane → Prop
  | [], _, _ => False
  | [d], a, b => src p d = a ∧ tgt p d = b
  | d :: d' :: r, a, b => src p d = a ∧ IsPath (d' :: r) (tgt p d) b ∧
      a ∉ pset p (d' :: r) ∧ d.1 ∉ (d' :: r).map Prod.fst

/-- A cycle: a directed edge followed by a path back to its start. -/
def IsCycle : List (E × Bool) → Prop
  | [] => False
  | d :: r => IsPath p r (tgt p d) (src p d) ∧ d.1 ∉ r.map Prod.fst

variable {p}

@[simp] theorem pset_nil : pset p [] = ∅ := rfl

end Chain

end MathlibExt.Rado
