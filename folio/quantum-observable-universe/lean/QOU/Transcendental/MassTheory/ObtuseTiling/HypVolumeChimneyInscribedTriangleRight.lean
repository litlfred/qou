import QOU.Transcendental.MassTheory.ObtuseTiling.UnionAeEqInscribedTriangleRight

/-!
# `ObtuseTiling`, step 17 of 20: `hypVolume_chimney_inscribedTriangle_right`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 hypVolume_chimney_inscribedTriangle_right
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **MILNOR'S Λ-SUM ON A RIGHT-ANGLED TRIANGLE.**  `Λ(π/2) = 0`, so the
identity is just the two wedge volumes — which is what "nothing to subtract"
means analytically. -/
theorem hypVolume_chimney_inscribedTriangle_right {R t α β γ : ℝ} (hR : 0 < R)
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : γ = π / 2) (hsum : α + β + γ = π) :
    hypVolume (chimney (inscribedTriangle R t α β γ) R)
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  have hπ : 0 < π := Real.pi_pos
  have hα : α < π / 2 := by linarith
  have hβ : β < π / 2 := by linarith
  have mα := measurableSet_wedgeAt R (t + 2 * γ + α) α
  have mβ := measurableSet_wedgeAt R (t + 2 * γ + 2 * α + β) β
  have hae := union_ae_eq_inscribedTriangle_right (R := R) (t := t) hα0 hβ0 hγ hsum
  have hUsub : ∀ w ∈ wedgeAt R (t + 2 * γ + α) α ∪ wedgeAt R (t + 2 * γ + 2 * α + β) β,
      w.1 ^ 2 + w.2 ^ 2 < R ^ 2 := by
    rintro w (hw | hw)
    · exact wedgeAt_subset_disk hα0 hα w hw
    · exact wedgeAt_subset_disk hβ0 hβ w hw
  have hres : (volume : Measure (ℝ × ℝ)).restrict (inscribedTriangle R t α β γ)
      = (volume : Measure (ℝ × ℝ)).restrict
          (wedgeAt R (t + 2 * γ + α) α ∪ wedgeAt R (t + 2 * γ + 2 * α + β) β) :=
    Measure.restrict_congr_set hae.symm
  rw [hypVolume_chimney_of_ae_lt (measurableSet_inscribedTriangle R t α β γ)
      (by rw [hres]
          exact (ae_restrict_iff' (mα.union mβ)).mpr
            (Filter.Eventually.of_forall hUsub)),
    setLIntegral_congr hae.symm,
    lintegral_union mβ (disjoint_wedgeAt_adjacent hα0 hα hβ0 hβ (by ring)),
    lintegral_wedgeAt hR hα0 hα, lintegral_wedgeAt hR hβ0 hβ,
    ← ENNReal.ofReal_add (Lob_nonneg_of_lt_pi_div_two hα0 hα)
      (Lob_nonneg_of_lt_pi_div_two hβ0 hβ),
    show Lob α + Lob β + Lob γ = Lob α + Lob β by rw [hγ, Lob_pi_div_two]; ring]

end QOU.Archimedean.HyperbolicVolume
