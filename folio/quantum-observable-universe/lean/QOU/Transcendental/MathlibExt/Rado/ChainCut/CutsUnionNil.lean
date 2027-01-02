/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains

/-!
# Cutting a cycle of arcs along paths of arcs: `cutsUnion_nil`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainCut`.

Archimedean step: T3 `cutsUnion_nil`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

/-- The points of a list of paths. -/
def cutsUnion (L : List (List (E × Bool))) : Set Plane := {z | ∃ P ∈ L, z ∈ pset p P}

/-- A list of cuts of the inside of `J`, the head being the last cut: each path runs, apart from
its ends, through the part not cut by the paths after it in the list, and its ends lie on `J` or
on those paths. -/
def ValidChainCuts (J : Set Plane) : List (List (E × Bool)) → Prop
  | [] => True
  | P :: L => ValidChainCuts J L ∧ ∃ a b, IsPath p P a b ∧
      pset p P \ {a, b} ⊆ inside J \ cutsUnion p L ∧
      a ∈ J ∪ cutsUnion p L ∧ b ∈ J ∪ cutsUnion p L

variable {p}

@[simp] theorem cutsUnion_nil : cutsUnion p [] = ∅ := by simp [cutsUnion]

end Chain

end MathlibExt.Rado
