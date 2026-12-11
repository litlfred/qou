import QOU.Transcendental.MassTheory.ObtuseTiling.GammaChordOfMemBetaRight

/-!
# `ObtuseTiling`, step 16 of 20: `union_ae_eq_inscribedTriangle_right`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 union_ae_eq_inscribedTriangle_right
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **THE RIGHT-ANGLED TILING.**  At `γ = π/2` the triangle is a.e. the union of
the two surviving wedges — no subtraction, and only ONE null set (the single edge
line the covering needs), because both chord directions are strict here. -/
theorem union_ae_eq_inscribedTriangle_right {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : γ = π / 2) (hsum : α + β + γ = π) :
    (wedgeAt R (t + 2 * γ + α) α ∪ wedgeAt R (t + 2 * γ + 2 * α + β) β
        : Set (ℝ × ℝ))
      =ᵐ[(volume : Measure (ℝ × ℝ))] inscribedTriangle R t α β γ := by
  have hπ : 0 < π := Real.pi_pos
  have hα : α < π / 2 := by linarith
  have hβ : β < π / 2 := by linarith
  rw [ae_eq_set]
  constructor
  · -- `W_α ∪ W_β ⊆ T` is STRICT here: each wedge supplies its own chord, its
    -- neighbour's by `wedgeAt_lt_chord_next`/`_prev`, and the γ-chord by the
    -- certificates above.
    refine measure_mono_null (fun w hw => absurd ?_ hw.2) measure_empty
    rcases hw.1 with hwα | hwβ
    · refine ⟨⟨gamma_chord_of_mem_alpha_right hα0 hβ0 hγ hsum hwα, hwα.1⟩, ?_⟩
      have h := wedgeAt_lt_chord_next hα0 hα hβ0 hβ w hwα
      rwa [show t + 2 * γ + α + α + β = t + 2 * γ + 2 * α + β by ring] at h
    · refine ⟨⟨gamma_chord_of_mem_beta_right hα0 hβ0 hγ hsum hwβ, ?_⟩, hwβ.1⟩
      have h := wedgeAt_lt_chord_prev hβ0 hβ hα0 hα w hwβ
      rwa [show t + 2 * γ + 2 * α + β - β - α = t + 2 * γ + α by ring] at h
  · refine measure_mono_null ?_ (volume_perpLine (t + (2 * γ + 2 * α)))
    intro w hw
    by_contra hcon
    simp only [Set.mem_setOf_eq] at hcon
    exact hw.2 (inscribedTriangle_subset_obtuseWedges_of_ne hα0 hβ0
      (le_of_eq hγ.symm) hsum hw.1 hcon)

end QOU.Archimedean.HyperbolicVolume
