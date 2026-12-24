import QOU.Transcendental.MassTheory.OrthoschemeTiling.VolumePerpLine

/-!
# `OrthoschemeTiling`, step 17 of 19: `milnorWedges_ae_eq_inscribedTriangle`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T3 milnorWedges_ae_eq_inscribedTriangle
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 8. H4-5c-ii(b) — the tiling, and the Λ-sum on a triangle -/

/-- **THE TILING.**  Milnor's three wedges are the inscribed triangle, up to a
null set. -/
theorem milnorWedges_ae_eq_inscribedTriangle {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < π / 2) (hβ : β < π / 2) (hγ : γ < π / 2) (hsum : α + β + γ = π) :
    milnorWedges R t α β γ =ᵐ[(volume : Measure (ℝ × ℝ))] inscribedTriangle R t α β γ := by
  have hsub := milnorWedges_subset_inscribedTriangle
    (R := R) (t := t) hα0 hβ0 hγ0 hα hβ hγ hsum
  rw [ae_eq_set]
  constructor
  · simp [Set.diff_eq_empty.mpr hsub]
  · -- the leftover lies in the union of the three edge lines
    refine measure_mono_null ?_
      (measure_union_null (measure_union_null (volume_perpLine t)
        (volume_perpLine (t + 2 * γ))) (volume_perpLine (t + (2 * γ + 2 * α))))
    intro w hw
    by_contra hcon
    simp only [Set.mem_union, Set.mem_setOf_eq, not_or] at hcon
    exact hw.2 (inscribedTriangle_subset_milnorWedges_of_ne hα0 hβ0 hγ0 hα hβ hγ hsum
      hw.1 hcon.1.1 hcon.1.2 hcon.2)

end QOU.Archimedean.HyperbolicVolume
