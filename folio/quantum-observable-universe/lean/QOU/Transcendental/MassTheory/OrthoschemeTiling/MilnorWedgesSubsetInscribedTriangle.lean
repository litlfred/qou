import QOU.Transcendental.MassTheory.OrthoschemeTiling.CosSubCosTwoMulAdd

/-!
# `OrthoschemeTiling`, step 12 of 19: `milnorWedges_subset_inscribedTriangle`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T3 milnorWedges_subset_inscribedTriangle
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 5. `⊆` — the three wedges lie in the triangle -/

/-- **Milnor's three wedges lie inside the inscribed triangle.**

Nine containments; each is one application of `wedgeAt_lt_chord_next` or
`wedgeAt_lt_chord_prev`, except the three that are a wedge's own chord (by
definition).  Two of the nine cross the first vertex and pick up the `2π`
shift — the only place periodicity is used. -/
theorem milnorWedges_subset_inscribedTriangle {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ)
    (hα : α < π / 2) (hβ : β < π / 2) (hγ : γ < π / 2) (hsum : α + β + γ = π) :
    milnorWedges R t α β γ ⊆ inscribedTriangle R t α β γ := by
  rintro w ((hw | hw) | hw)
  · -- W₁ = wedgeAt R (t+γ) γ
    refine ⟨⟨hw.1, ?_⟩, ?_⟩
    · have h := wedgeAt_lt_chord_next hγ0 hγ hα0 hα w hw
      rwa [show t + γ + γ + α = t + 2 * γ + α by ring] at h
    · have h := wedgeAt_lt_chord_prev hγ0 hγ hβ0 hβ w hw
      rwa [show t + γ - γ - β = t + 2 * γ + 2 * α + β - 2 * π by linarith,
        Real.cos_sub_two_pi, Real.sin_sub_two_pi] at h
  · -- W₂ = wedgeAt R (t+2γ+α) α
    refine ⟨⟨?_, hw.1⟩, ?_⟩
    · have h := wedgeAt_lt_chord_prev hα0 hα hγ0 hγ w hw
      rwa [show t + 2 * γ + α - α - γ = t + γ by ring] at h
    · have h := wedgeAt_lt_chord_next hα0 hα hβ0 hβ w hw
      rwa [show t + 2 * γ + α + α + β = t + 2 * γ + 2 * α + β by ring] at h
  · -- W₃ = wedgeAt R (t+2γ+2α+β) β
    refine ⟨⟨?_, ?_⟩, hw.1⟩
    · have h := wedgeAt_lt_chord_next hβ0 hβ hγ0 hγ w hw
      rwa [show t + 2 * γ + 2 * α + β + β + γ = t + γ + 2 * π by linarith,
        Real.cos_add_two_pi, Real.sin_add_two_pi] at h
    · have h := wedgeAt_lt_chord_prev hβ0 hβ hα0 hα w hw
      rwa [show t + 2 * γ + 2 * α + β - β - α = t + 2 * γ + α by ring] at h

end QOU.Archimedean.HyperbolicVolume
