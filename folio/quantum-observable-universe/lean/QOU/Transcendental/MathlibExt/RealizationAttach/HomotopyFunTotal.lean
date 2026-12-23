import QOU.Transcendental.MathlibExt.RealizationAttach.ContinuousPreHomotopy

/-!
# RealizationAttach: `homotopyFun_total`

* `homotopyFun`: the homotopy that pushes the complement of the centre to `|F|`.
* `homotopyFun_total`

Archimedean step: T3 `homotopyFun_total`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

/-- The homotopy that pushes the complement of the centre to `|F|`. -/
noncomputable def homotopyFun (s : I) (p : punctured y) : toTop.obj K :=
  preHomotopy s ((h.isQuotientMap_total.surjective.restrictPreimage (punctured y) p).choose)

theorem homotopyFun_total (s : I) (z : total f y ⁻¹' punctured y) :
    h.homotopyFun s ⟨total f y z, z.2⟩ = preHomotopy s z := by
  have e : ∀ z z' : total f y ⁻¹' punctured y, total f y z = total f y z' →
      preHomotopy s z = preHomotopy s z' := by
    have bd (a : toTop.obj F) (t : simplex.{u} m) (ht) (e : toTop.map f a = pointOf y t) :
        toTop.map f a = preHomotopy (f := f) (y := y) s ⟨Sum.inr t, ht⟩ := by
      have hi := (h.mem_range_iff t).mp ⟨a, e⟩
      exact e.trans (congrArg (pointOf y) (radial_boundary s ⟨t, _⟩ hi).symm)
    rintro ⟨a | t, hz⟩ ⟨a' | t', hz'⟩ e
    · exact e
    · exact bd a t' hz' e
    · exact (bd a' t hz e.symm).symm
    · by_cases hi : Interior t
      · obtain rfl := h.eq_of_interior hi e; rfl
      · obtain ⟨a, ha⟩ := (h.mem_range_iff t).mpr hi
        exact (bd a t hz ha).symm.trans (bd a t' hz' (ha.trans e))
  have := (h.isQuotientMap_total.surjective.restrictPreimage (punctured y)
    ⟨total f y z, z.2⟩).choose_spec
  exact e _ _ (congrArg Subtype.val this)

end IsAttach

end SSet
