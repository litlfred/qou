import QOU.Transcendental.MathlibExt.RealizationAttach.MapMemPunctured

/-!
# RealizationAttach: `preHomotopy_mem`

* `toPunctured`: the inclusion of `|F|` in the complement of the centre.
* `preHomotopy`: the homotopy on the disjoint union.
* `preHomotopy_mem`

Archimedean step: T3 `preHomotopy_mem`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

/-- The inclusion of `|F|` in the complement of the centre. -/
noncomputable def toPunctured : toTop.obj F ⟶ of (punctured y) :=
  ofHom ⟨fun p => ⟨toTop.map f p, h.map_mem_punctured p⟩,
    (toTop.map f).hom.continuous.subtype_mk _⟩

omit h in
/-- The homotopy on the disjoint union. -/
noncomputable def preHomotopy (s : I) (z : total f y ⁻¹' punctured y) : toTop.obj K :=
  match z with
  | ⟨Sum.inl a, _⟩ => toTop.map f a
  | ⟨Sum.inr t, ht⟩ => pointOf y (radial s ⟨t, fun e => ht (congrArg (pointOf y) e)⟩)

theorem preHomotopy_mem (s : I) (z : total f y ⁻¹' punctured y) :
    preHomotopy s z ∈ punctured y := by
  obtain ⟨a | t, hz⟩ := z
  · exact h.map_mem_punctured a
  · exact fun e => radial_ne s _ (h.eq_of_interior interior_bary e.symm).symm

end IsAttach

end SSet
