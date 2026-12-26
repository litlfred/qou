import QOU.Transcendental.MathlibExt.RealizationAttach.IsClosedIffAttach

/-!
# RealizationAttach: `total`

* `total`: the map from the disjoint union of `|F|` and the simplex.
* `isQuotientMap_total`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

omit h in
/-- The map from the disjoint union of `|F|` and the simplex. -/
noncomputable def total (f : F ⟶ K) (y : K _⦋m⦌) : toTop.obj F ⊕ simplex.{u} m → toTop.obj K :=
  Sum.elim (toTop.map f) (pointOf y)

theorem isQuotientMap_total : IsQuotientMap (total f y) := by
  refine isQuotientMap_iff_isClosed.mpr ⟨fun p => ?_, fun C => ?_⟩
  · rcases h.exists_point p with ⟨a, ha⟩ | ⟨t, _, ht⟩
    · exact ⟨Sum.inl a, ha⟩
    · exact ⟨Sum.inr t, ht⟩
  · rw [h.isClosed_iff_attach, isClosed_sum_iff]; rfl

end IsAttach

end SSet
