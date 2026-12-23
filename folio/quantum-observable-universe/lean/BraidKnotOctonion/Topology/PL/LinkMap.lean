/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLPolygonalLink

/-!
# Images of polygons and polygonal links under injective linear maps

Over an ordered commutative ring `𝕜`, a linear map `A : E →ₗ[𝕜] F` sends a polygon to the polygon
with vertices `A ∘ v` (`Polygon.map`). Its edges and point set are the images of those of the
polygon (`Polygon.edge_map`, `Polygon.carrier_map`), and when `A` is injective a simple polygon
goes to a simple polygon (`Polygon.IsSimple.map`) and a polygonal link to a polygonal link
(`PolygonalLink.map`).

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E F : Type*} [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]

namespace Polygon

/-- The image of a polygon under a linear map: the polygon with the image vertices. -/
def map (P : Polygon 𝕜 E) (A : E →ₗ[𝕜] F) : Polygon 𝕜 F := ⟨P.n, P.two_le, fun i => A (P.v i)⟩

variable (P : Polygon 𝕜 E) (A : E →ₗ[𝕜] F)

@[simp] lemma map_n : (P.map A).n = P.n := rfl

@[simp] lemma map_v (i : Fin (P.n + 1)) : (P.map A).v i = A (P.v i) := rfl

lemma edge_map (i : Fin (P.n + 1)) : (P.map A).edge i = A '' P.edge i := by
  simp only [edge, map_v]
  simpa using (image_segment 𝕜 A.toAffineMap (P.v i) (P.v (P.next i))).symm

lemma carrier_map : (P.map A).carrier = A '' P.carrier := by
  simp only [carrier, image_iUnion]
  exact iUnion_congr fun i => P.edge_map A i

/-- **An injective linear map sends a simple polygon to a simple polygon.** -/
theorem IsSimple.map {P : Polygon 𝕜 E} (hP : P.IsSimple) {A : E →ₗ[𝕜] F}
    (hA : Function.Injective A) : (P.map A).IsSimple := by
  refine ⟨hA.comp hP.1, fun i j hij => ?_⟩
  rw [edge_map, edge_map, ← image_inter hA, hP.2 i j hij]
  change _ = if j = P.next i then {A (P.v j)} else if i = P.next j then {A (P.v i)} else ∅
  split_ifs <;> simp

end Polygon

namespace PolygonalLink

/-- The image of a polygonal link under an injective linear map. -/
def map (L : PolygonalLink 𝕜 E) (A : E →ₗ[𝕜] F) (hA : Function.Injective A) :
    PolygonalLink 𝕜 F where
  k := L.k
  comp i := (L.comp i).map A
  simple i := (L.simple i).map hA
  disjoint i j hij := by
    change Disjoint ((L.comp i).map A).carrier ((L.comp j).map A).carrier
    rw [Polygon.carrier_map, Polygon.carrier_map]
    exact (disjoint_image_iff hA).mpr (L.disjoint hij)

variable (L : PolygonalLink 𝕜 E) (A : E →ₗ[𝕜] F) (hA : Function.Injective A)

@[simp] lemma map_k : (L.map A hA).k = L.k := rfl

@[simp] lemma map_comp (i : Fin L.k) : (L.map A hA).comp i = (L.comp i).map A := rfl

lemma carrier_map : (L.map A hA).carrier = A '' L.carrier := by
  simp only [carrier, image_iUnion, map_comp, Polygon.carrier_map]
  rfl

end PolygonalLink

end QOU.MathlibExt.PL
