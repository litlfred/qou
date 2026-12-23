/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.Topology.PL.LinkMap
import BraidKnotOctonion.PLListPolygon

/-!
# Links moved by a path of injective linear maps keep their type

If `A x` is an injective linear map of a real normed space for every `x` of a preconnected space
`X`, and depends continuously on `x` pointwise, then the images of a polygonal link `L` under any
two `A x`, `A y` are Δ-equivalent (`PolygonalLink.deltaEquiv_map_of_path`). For a path from the
identity this says that `L` and its image have the same link type; this is how a link is turned
so that a chosen direction becomes the direction of projection.

The proof feeds the vertices `A x (v j)` to `deltaEquiv_of_preconnected`.

Archimedean step: T3 PolygonalLink.deltaEquiv_map_of_path

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink

/-- **A path of injective linear maps moves a link within its type.** -/
theorem deltaEquiv_map_of_path {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    (L : PolygonalLink ℝ E) (A : X → E →ₗ[ℝ] E) (hA : ∀ x, Function.Injective (A x))
    (hcont : ∀ e, Continuous fun x => A x e) (x y : X) :
    DeltaEquiv (L.map (A x) (hA x)) (L.map (A y) (hA y)) := by
  let N : Fin L.k → ℕ := fun i => (L.comp i).n - 2
  have hN : ∀ i, N i + 3 = (L.comp i).n + 1 := fun i => by
    have := (L.comp i).two_le; simp only [N]; omega
  let V : X → (i : Fin L.k) → Fin (N i + 3) → E := fun z i j =>
    A z ((L.comp i).v (Fin.cast (hN i) j))
  have hV : ∀ i, Continuous fun z => V z i := fun i => continuous_pi fun j => hcont _
  have hreal : ∀ z, Realizes (V z) (L.map (A z) (hA z)) := fun z => by
    refine ⟨rfl, fun i => ?_⟩
    refine Polygon.ext' (by change (L.comp i).n = N i + 2; have := hN i; omega)
      fun j => ?_
    simp only [map_comp, Polygon.map_v, polyOf, V]
    congr 2
  exact deltaEquiv_of_preconnected V hV (fun z => ⟨_, hreal z⟩) x y (hreal x) (hreal y)

end PolygonalLink

end QOU.MathlibExt.PL
