/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLInscribed

/-!
# The image of a link under an injective map that keeps its edges straight (issue #8902, step 3b)

Step 3b of `docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md`. At a time `t` strictly between
crossing times, the homeomorphism `H_t` of a PL isotopy sends each edge of the refined link onto a
straight segment (step 3a). This file shows that the polygon through the image vertices is then a
simple polygon whose point set is the image, and that the images of the components form a link. So
the vertex lists `H_t ∘ v` *realise* the link `H_t L`, which is what `deltaEquiv_of_preconnected`
needs on the strip.

## What is a THEOREM here

* `Polygon.isSimple_image_of_edge` — if `g` is injective and maps every edge of a simple polygon `P`
  onto the corresponding edge of `P.image g`, then `P.image g` is simple;
* `Polygon.carrier_image_of_edge` — its point set is `g '' P.carrier`;
* `PolygonalLink.imageStraight` — the components `(L.comp i).image g` form a polygonal link.

No continuity or PL hypothesis is used: only injectivity and the edge condition.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

namespace Polygon

variable {g : E → F} {P : Polygon ℝ E}

/-- The point set of `P.image g` is the image of the point set of `P`, when `g` maps edges onto
edges. -/
theorem carrier_image_of_edge (hedge : ∀ i, (P.image g).edge i = g '' P.edge i) :
    (P.image g).carrier = g '' P.carrier := by
  simp only [carrier, image_iUnion]
  exact iUnion_congr hedge

set_option backward.isDefEq.respectTransparency false in
/-- **Simplicity transfers along an injective map that keeps the edges straight.** -/
theorem isSimple_image_of_edge (hg : Function.Injective g)
    (hedge : ∀ i, (P.image g).edge i = g '' P.edge i) (h : P.IsSimple) :
    (P.image g).IsSimple := by
  refine ⟨hg.comp h.1, fun i j hij => ?_⟩
  rw [hedge, hedge, ← image_inter hg, h.2 i j hij]
  simp only [image_next, image_v]
  split_ifs <;> simp

end Polygon

namespace PolygonalLink

/-- **The image link.** If `g` is injective and maps every edge of every component of `L` onto the
corresponding edge of the image polygon, the image polygons form a polygonal link. -/
noncomputable def imageStraight (L : PolygonalLink ℝ E) (g : E → F) (hg : Function.Injective g)
    (hedge : ∀ m i, ((L.comp m).image g).edge i = g '' (L.comp m).edge i) :
    PolygonalLink ℝ F where
  k := L.k
  comp := fun m => (L.comp m).image g
  simple := fun m => Polygon.isSimple_image_of_edge hg (hedge m) (L.simple m)
  disjoint := fun a b hab => by
    show Disjoint _ _
    rw [Polygon.carrier_image_of_edge (hedge a), Polygon.carrier_image_of_edge (hedge b)]
    exact (disjoint_image_iff hg).2 (L.disjoint hab)

@[simp] lemma imageStraight_k (L : PolygonalLink ℝ E) (g : E → F) (hg : Function.Injective g)
    (hedge : ∀ m i, ((L.comp m).image g).edge i = g '' (L.comp m).edge i) :
    (L.imageStraight g hg hedge).k = L.k := rfl

lemma imageStraight_comp (L : PolygonalLink ℝ E) (g : E → F) (hg : Function.Injective g)
    (hedge : ∀ m i, ((L.comp m).image g).edge i = g '' (L.comp m).edge i) (m : Fin L.k) :
    (L.imageStraight g hg hedge).comp m = (L.comp m).image g := rfl

/-- The image link's point set is the image of the link's point set. -/
theorem carrier_imageStraight (L : PolygonalLink ℝ E) (g : E → F) (hg : Function.Injective g)
    (hedge : ∀ m i, ((L.comp m).image g).edge i = g '' (L.comp m).edge i) :
    (L.imageStraight g hg hedge).carrier = g '' L.carrier := by
  simp only [carrier, image_iUnion]
  exact iUnion_congr fun m => Polygon.carrier_image_of_edge (hedge m)

end PolygonalLink

end QOU.MathlibExt.PL
