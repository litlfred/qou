import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.MeasurableSetChartPreimage

/-!
# Cones over spread points: `ae_of_volume`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 ae_of_volume
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- A property of almost all points of `ℝ³` holds for almost all points of a map that spreads the
measure. -/
lemma ae_of_volume (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {r : ℝ} {u : M → M}
    (hur : ∀ x, u x ∈ k.source ∧ nrm (k (u x)) ≤ r) {c : ℝ≥0∞}
    (hc : ∀ A, MeasurableSet A → ν {x | u x ∈ A} ≤ c * ν A) {Q : R3 → Prop} (hQ : ∀ᵐ z : R3, Q z) :
    ∀ᵐ x ∂ν, Q (k (u x)) := by
  obtain ⟨C, hC, h⟩ := exists_density_le hI hμ hν hk r
  let N : Set R3 := toMeasurable volume {z | ¬ Q z}
  have hN : MeasurableSet N := measurableSet_toMeasurable _ _
  have hN0 : volume N = 0 := by rw [measure_toMeasurable]; exact hQ
  have hm := measurableSet_chart_preimage k r hN
  refine measure_mono_null (t := {x | u x ∈ k.source ∩ k ⁻¹' (N ∩ {z | nrm z ≤ r})}) (fun x hx =>
    ⟨(hur x).1, subset_toMeasurable _ _ hx, (hur x).2⟩) (le_antisymm ?_ (zero_le _))
  refine (hc _ hm).trans ?_
  have h4 := h N hN
  rw [hN0, mul_zero] at h4
  rw [le_antisymm h4 (zero_le _), mul_zero]

end

end

end MathlibExt.KhesinClosed
