import QOU.Transcendental.QCalculus.ExtendedBloch.AltSumEventually

/-!
# Analytic continuation of the lifted five-term sum: `propagate`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- **Continuation along connected families.** If a connected family of lifts of five-term
configurations contains a point satisfying the linear relations, all of them satisfy the
relations, and the alternating sum has the same value throughout. -/
theorem propagate {T : Set (Fin 5 → ℂ × ℂ × ℂ)} (hT : IsPreconnected T)
    (hO : ∀ W ∈ T, OverFT W) {W₀ W : Fin 5 → ℂ × ℂ × ℂ} (h₀ : W₀ ∈ T) (hd : defect W₀ = 0)
    (hW : W ∈ T) : defect W = 0 ∧ altSum W = altSum W₀ := by
  haveI : PreconnectedSpace T := Subtype.preconnectedSpace hT
  have h1 : IsLocallyConstant fun w : T => defect w.1 := by
    refine (IsLocallyConstant.iff_eventually_eq _).mpr fun w => ?_
    have := (continuous_subtype_val.tendsto w).eventually (defect_eventually (hO w.1 w.2))
    exact this.mono fun w' h => h (hO w'.1 w'.2)
  have hzero : ∀ w : T, defect w.1 = 0 := fun w =>
    (h1.apply_eq_of_preconnectedSpace w ⟨W₀, h₀⟩).trans hd
  have h2 : IsLocallyConstant fun w : T => altSum w.1 := by
    refine (IsLocallyConstant.iff_eventually_eq _).mpr fun w => ?_
    have := (continuous_subtype_val.tendsto w).eventually
      (altSum_eventually (hO w.1 w.2) (hzero w))
    exact this.mono fun w' h => h (hO w'.1 w'.2)
  exact ⟨hzero ⟨W, hW⟩, h2.apply_eq_of_preconnectedSpace ⟨W, hW⟩ ⟨W₀, h₀⟩⟩

end ExtendedBloch
