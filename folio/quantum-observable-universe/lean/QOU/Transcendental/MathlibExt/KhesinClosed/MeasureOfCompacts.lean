import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Topology.MetricSpace.ThickenedIndicator
import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# A homeomorphism that preserves integrals of Lipschitz functions preserves the measure

`m` is a locally finite measure on a proper metric space, and `h` a homeomorphism that preserves
`∫ φ dm` for every Lipschitz function `φ` with compact support. Then `h` preserves `m`
(`measurePreserving_of_integral`).

Archimedean step: T2 approximation of a compact set by Lipschitz functions
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal

namespace MathlibExt.KhesinClosed

variable {X : Type*} [MetricSpace X] [ProperSpace X] [MeasurableSpace X] [BorelSpace X]
  {m : Measure X} [IsLocallyFiniteMeasure m]

/-- One inequality, for a compact set. -/
lemma measure_preimage_le_of_integral {h : X ≃ₜ X}
    (hi : ∀ (φ : X → ℝ) (L : ℝ≥0), LipschitzWith L φ → HasCompactSupport φ →
      ∫ x, φ (h x) ∂m = (∫ x, φ x ∂m)) {A : Set X} (hA : IsCompact A) : m (h ⁻¹' A) ≤ m A := by
  have hlim : Tendsto (fun r => m (Metric.thickening r A)) (𝓝[>] 0) (𝓝 (m A)) := by
    have := tendsto_measure_thickening (μ := m) (s := A)
      ⟨1, one_pos, (hA.isBounded.thickening (δ := 1)).measure_lt_top.ne⟩
    rwa [hA.isClosed.closure_eq] at this
  refine ge_of_tendsto hlim ?_
  filter_upwards [self_mem_nhdsWithin] with r hr
  have hr0 : 0 < r := hr
  let φ : X → ℝ := fun x => (thickenedIndicator hr0 A x : ℝ)
  have hφL : LipschitzWith r.toNNReal⁻¹ φ := by
    have hc : LipschitzWith 1 ((↑) : ℝ≥0 → ℝ) :=
      LipschitzWith.of_dist_le_mul fun a b => by rw [NNReal.coe_one, one_mul]; exact le_rfl
    have := hc.comp (lipschitzWith_thickenedIndicator hr0 A)
    simpa using this
  have hz : ∀ x ∉ Metric.thickening r A, φ x = 0 := fun x hx => by
    simp only [φ]; rw [thickenedIndicator_zero hr0 A hx]; rfl
  have hφs : HasCompactSupport φ :=
    HasCompactSupport.intro (hA.isBounded.thickening (δ := r)).isCompact_closure
      fun x hx => hz x fun h => hx (subset_closure h)
  have hφ0 : ∀ x, 0 ≤ φ x := fun x => NNReal.coe_nonneg _
  have hφ1 : ∀ x, φ x ≤ 1 := fun x => by exact_mod_cast thickenedIndicator_le_one hr0 A x
  have i1 : Integrable φ m := hφL.continuous.integrable_of_hasCompactSupport hφs
  have i2 : Integrable (fun x => φ (h x)) m :=
    (hφL.continuous.comp h.continuous).integrable_of_hasCompactSupport (hφs.comp_homeomorph h)
  have hl : ∫⁻ x, ENNReal.ofReal (φ (h x)) ∂m = ∫⁻ x, ENNReal.ofReal (φ x) ∂m := by
    rw [← ofReal_integral_eq_lintegral_ofReal i2 (Eventually.of_forall fun x => hφ0 _),
      ← ofReal_integral_eq_lintegral_ofReal i1 (Eventually.of_forall hφ0), hi φ _ hφL hφs]
  have hAm : MeasurableSet (h ⁻¹' A) := hA.measurableSet.preimage h.continuous.measurable
  calc m (h ⁻¹' A) = ∫⁻ x, (h ⁻¹' A).indicator 1 x ∂m := (lintegral_indicator_one hAm).symm
    _ ≤ ∫⁻ x, ENNReal.ofReal (φ (h x)) ∂m := by
        refine lintegral_mono fun x => ?_
        by_cases hx : x ∈ h ⁻¹' A
        · rw [indicator_of_mem hx]
          simp only [φ]
          rw [thickenedIndicator_one hr0 A hx]; simp
        · rw [indicator_of_notMem hx]; exact zero_le _
    _ = ∫⁻ x, ENNReal.ofReal (φ x) ∂m := hl
    _ ≤ ∫⁻ x, (Metric.thickening r A).indicator 1 x ∂m := by
        refine lintegral_mono fun x => ?_
        by_cases hx : x ∈ Metric.thickening r A
        · rw [indicator_of_mem hx]; exact ENNReal.ofReal_le_one.2 (hφ1 x)
        · rw [hz x hx]; simp
    _ = _ := lintegral_indicator_one Metric.isOpen_thickening.measurableSet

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
