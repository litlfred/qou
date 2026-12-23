-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLPolygonalLink

set_option autoImplicit false

/-!
# Braided polygonal links

A polygonal link in `𝕜³` is **braided** about the vertical axis `{x 0 = x 1 = 0}` when every
edge turns strictly positively about it: for consecutive vertices `a, b`,
`a 0 * b 1 - a 1 * b 0 > 0`. Then no edge meets the axis (a point of the axis on the segment
would make `a` and `b` dependent in the plane), and each component winds around the axis a
positive number of times. Alexander's theorem says every link is Δ-equivalent to a braided one,
and a braided link is the closure of a braid.

## What is a DEFINITION here

* `turn a b` — the planar determinant `a 0 * b 1 - a 1 * b 0`.
* `Polygon.IsBraided P` — every edge of `P` has positive `turn`.
* `PolygonalLink.IsBraided L` — every component is braided.

## What is a THEOREM here

* `turn_swap` — `turn b a = - turn a b`.
* `IsBraided.not_mem_axis` — a braided polygon has no vertex on the axis.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The planar determinant of the projections of `a` and `b` to the first two coordinates:
positive when `b` is reached from `a` by a positive turn about the vertical axis. -/
def turn (a b : Fin 3 → 𝕜) : 𝕜 := a 0 * b 1 - a 1 * b 0

lemma turn_swap (a b : Fin 3 → 𝕜) : turn b a = - turn a b := by unfold turn; ring

namespace Polygon

/-- **A braided polygon**: every edge turns strictly positively about the vertical axis. -/
def IsBraided (P : Polygon 𝕜 (Fin 3 → 𝕜)) : Prop := ∀ i, 0 < turn (P.v i) (P.v (P.next i))

/-- A braided polygon has no vertex on the axis. -/
lemma IsBraided.not_mem_axis {P : Polygon 𝕜 (Fin 3 → 𝕜)} (h : P.IsBraided) (i : Fin (P.n + 1)) :
    ¬ (P.v i 0 = 0 ∧ P.v i 1 = 0) := by
  rintro ⟨h0, h1⟩
  have := h i
  simp [turn, h0, h1] at this

end Polygon

namespace PolygonalLink

/-- **A braided polygonal link**: every component is braided about the vertical axis. -/
def IsBraided (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) : Prop := ∀ i, (L.comp i).IsBraided

end PolygonalLink

end QOU.MathlibExt.PL
