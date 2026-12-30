/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Cutting.CutStep

/-!
# Cutting a Jordan domain along finitely many arcs: `arcsUnion_nil`

One step of `QOU.Transcendental.MathlibExt.Rado.Cutting`.

Archimedean step: T3 `arcsUnion_nil`
-/

namespace MathlibExt.Rado

open Set Schoenflies

/-- The union of the arcs of a list. -/
def arcsUnion (L : List (Set Plane × Plane × Plane)) : Set Plane := {z | ∃ a ∈ L, z ∈ a.1}

@[simp] theorem arcsUnion_nil : arcsUnion [] = ∅ := by simp [arcsUnion]

end MathlibExt.Rado
