/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.JordanDisc
import Schoenflies.ArcComplementPrep
import Schoenflies.SquareMover
import Mathlib.Analysis.Convex.GaugeRescale

/-!
# `MathlibExt.Rado.ConvexDisc` — closed Jordan regions onto convex bodies, boundary prescribed: `convex_closedSquare`

One step of `QOU.Transcendental.MathlibExt.Rado.ConvexDisc`.

Archimedean step: T3 `convex_closedSquare`
-/

namespace MathlibExt.Rado

open Set Schoenflies Metric

/-- The closed square is convex: it is an intersection of four half-planes. -/
theorem convex_closedSquare (c : Plane) (r : ℝ) : Convex ℝ (Plane.closedSquare c r) := by
  rw [Plane.closedSquare_eq_inter]
  have h0 : IsLinearMap ℝ (fun x : Plane => x 0) :=
    (EuclideanSpace.proj (𝕜 := ℝ) (0 : Fin 2)).isLinear
  have h1 : IsLinearMap ℝ (fun x : Plane => x 1) :=
    (EuclideanSpace.proj (𝕜 := ℝ) (1 : Fin 2)).isLinear
  exact ((convex_halfSpace_ge h0 _).inter (convex_halfSpace_le h0 _)).inter
    ((convex_halfSpace_ge h1 _).inter (convex_halfSpace_le h1 _))

end MathlibExt.Rado
