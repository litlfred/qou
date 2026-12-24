import QOU.Transcendental.MassTheory.OrthoschemeTiling.MilnorWedgesAeEqInscribedTriangle

/-!
# `OrthoschemeTiling`, step 18 of 19: `hypVolume_chimney_inscribedTriangle`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T3 hypVolume_chimney_inscribedTriangle
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **Milnor's Λ-sum, on the inscribed triangle.**

    Vol(chimney (inscribedTriangle R t α β γ) R)  =  Λ(α) + Λ(β) + Λ(γ)

The H4 tier's target, now stated on a triangle rather than on a union of three
wedges.  The hypotheses are Milnor's: three positive acute angles summing to
`π`.

The base is a.e. inside the open disk rather than pointwise inside it — the
closed inscribed triangle has its three vertices ON the circle, where the fibre
mass is `⊤`.  That is exactly the a.e. form H4-2 was stated in
(`hypVolume_chimney_of_ae_lt`), and here is where it is spent. -/
theorem hypVolume_chimney_inscribedTriangle {R t α β γ : ℝ} (hR : 0 < R)
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < π / 2) (hβ : β < π / 2) (hγ : γ < π / 2) (hsum : α + β + γ = π) :
    hypVolume (chimney (inscribedTriangle R t α β γ) R)
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  have hae := milnorWedges_ae_eq_inscribedTriangle
    (R := R) (t := t) hα0 hβ0 hγ0 hα hβ hγ hsum
  have hMmeas : MeasurableSet (milnorWedges R t α β γ) :=
    ((measurableSet_wedgeAt _ _ _).union (measurableSet_wedgeAt _ _ _)).union
      (measurableSet_wedgeAt _ _ _)
  have hMsub : ∀ w ∈ milnorWedges R t α β γ, w.1 ^ 2 + w.2 ^ 2 < R ^ 2 := by
    rintro w ((hw | hw) | hw)
    · exact wedgeAt_subset_disk hγ0 hγ w hw
    · exact wedgeAt_subset_disk hα0 hα w hw
    · exact wedgeAt_subset_disk hβ0 hβ w hw
  have hres : (volume : Measure (ℝ × ℝ)).restrict (inscribedTriangle R t α β γ)
      = (volume : Measure (ℝ × ℝ)).restrict (milnorWedges R t α β γ) :=
    Measure.restrict_congr_set hae.symm
  rw [hypVolume_chimney_of_ae_lt (measurableSet_inscribedTriangle R t α β γ)
      (by rw [hres]; exact (ae_restrict_iff' hMmeas).mpr (Filter.Eventually.of_forall hMsub)),
    setLIntegral_congr hae.symm,
    ← hypVolume_chimney_of_subset_disk hMmeas hMsub]
  exact hypVolume_chimney_milnorWedges hR hα0 hβ0 hγ0 hα hβ hγ hsum

end QOU.Archimedean.HyperbolicVolume
