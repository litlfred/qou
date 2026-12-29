import QOU.Transcendental.MathlibExt.KhesinClosed.MeasureOfCompacts.MeasurePreimageLeOfIntegral

/-!
# A homeomorphism that preserves integrals of Lipschitz functions preserves the measure

`m` is a locally finite measure on a proper metric space, and `h` a homeomorphism that preserves
`∫ φ dm` for every Lipschitz function `φ` with compact support. Then `h` preserves `m`
(`measurePreserving_of_integral`).

Archimedean step: T2 measurePreserving_of_integral of a compact set by Lipschitz functions
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal

namespace MathlibExt.KhesinClosed

variable {X : Type*} [MetricSpace X] [ProperSpace X] [MeasurableSpace X] [BorelSpace X]
  {m : Measure X} [IsLocallyFiniteMeasure m]

/-- **Integrals determine the measure.** -/
theorem measurePreserving_of_integral {h : X ≃ₜ X}
    (hi : ∀ (φ : X → ℝ) (L : ℝ≥0), LipschitzWith L φ → HasCompactSupport φ →
      ∫ x, φ (h x) ∂m = (∫ x, φ x ∂m))
    (hi' : ∀ (φ : X → ℝ) (L : ℝ≥0), LipschitzWith L φ → HasCompactSupport φ →
      ∫ x, φ (h.symm x) ∂m = (∫ x, φ x ∂m)) : MeasurePreserving h m m := by
  refine ⟨h.continuous.measurable, ?_⟩
  have hc : ∀ A : Set X, IsCompact A → m (h ⁻¹' A) = m A := fun A hA => by
    refine le_antisymm (measure_preimage_le_of_integral hi hA) ?_
    have h1 := measure_preimage_le_of_integral hi' (h.isCompact_preimage.2 hA)
    rwa [← preimage_comp, Homeomorph.self_comp_symm, preimage_id] at h1
  have hfin : ∀ K : Set X, IsCompact K → (m.map h) K < ⊤ := fun K hK => by
    rw [Measure.map_apply h.continuous.measurable hK.measurableSet, hc K hK]
    exact hK.measure_lt_top
  haveI : IsFiniteMeasureOnCompacts (m.map h) := ⟨fun K hK => hfin K hK⟩
  ext A hA
  rw [hA.measure_eq_iSup_isCompact, hA.measure_eq_iSup_isCompact]
  refine iSup_congr fun K => iSup_congr fun _ => iSup_congr fun hK => ?_
  rw [Measure.map_apply h.continuous.measurable hK.measurableSet, hc K hK]

end MathlibExt.KhesinClosed
