/-
Copyright (c) 2026 Quantum Observable Universe Contributors.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Schoenflies.JordanSchoenflies
import Schoenflies.BoundaryContinuity2

/-!
# `MathlibExt.Rado.JordanDisc` — a closed Jordan region is a closed square

Bean `qou-0nr6`, step P2 of the Radó plan. For a Jordan curve `C` in the plane, the closed
region `C ∪ inside C` is homeomorphic to the closed unit square. The proof is the
Jordan–Schoenflies theorem of `schoenflies-lean`, in its closed-interior form
(`Schoenflies.square_reduction`), applied to a homeomorphism of `C` onto the boundary of the
square.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Schoenflies

/-- An unbundled pair of mutually inverse maps, continuous on the two sets, as a bundled
homeomorphism of the subtypes. -/
noncomputable def homeomorphOfIsHomeoOn {f g : Plane → Plane} {S T : Set Plane}
    (h : IsHomeoOn f g S T) : S ≃ₜ T where
  toFun x := ⟨f x, h.mapsTo x.2⟩
  invFun y := ⟨g y, h.mapsTo_inv y.2⟩
  left_inv x := Subtype.ext (h.invOn.1 x.2)
  right_inv y := Subtype.ext (h.invOn.2 y.2)
  continuous_toFun := (continuousOn_iff_continuous_domRestrict.1 h.continuousOn).subtype_mk _
  continuous_invFun := (continuousOn_iff_continuous_domRestrict.1 h.continuousOn_inv).subtype_mk _

/-- The model curve together with its inside is the closed unit square. -/
theorem modelCurve_union_inside : modelCurve ∪ inside modelCurve = Plane.closedSquare 0 1 := by
  rw [inside_modelCurve]
  ext x
  simp only [mem_union, modelCurve, mem_setOf_eq, Plane.openSquare, Plane.closedSquare,
    Plane.supDist, sub_zero]
  constructor
  · rintro (h | h)
    · exact h.le
    · exact h.le
  · intro h
    rcases h.lt_or_eq with h | h
    · exact Or.inr h
    · exact Or.inl h

/-- **A closed Jordan region is a closed square.** -/
theorem nonempty_homeomorph_closedSquare {C : Set Plane} (hC : IsJordanCurve C) :
    Nonempty (↥(C ∪ inside C) ≃ₜ ↥(Plane.closedSquare 0 1)) := by
  obtain ⟨e⟩ := hC.homeomorph_modelCurve
  obtain ⟨f, g, hfg, -⟩ := exists_isHomeoOn_of_homeomorph e
  obtain ⟨F, G, hFG, -⟩ := square_reduction squareExtension hC isJordanCurve_modelCurve hfg
  rw [← modelCurve_union_inside]
  exact ⟨homeomorphOfIsHomeoOn hFG⟩

end MathlibExt.Rado
