import QOU.Transcendental.MathlibExt.KhesinClosed.Rungs.MeasurableChartComp

/-!
# Short segments to a fixed point: `cseg_near`

One step towards `rung_misses`; see `Rungs.lean`.

Archimedean step: T2 cseg_near
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {ν : Measure M} {Q : Type*} {m : M} {μ : ThreeForm I M}

omit [IsManifold I ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M] in
/-- Segments are near their end point at late times. -/
lemma cseg_near {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {ρ : ℝ} {z₁ : R3}
    (hz₁ : nrm z₁ ≤ ρ) {ε : ℝ} (hε : 0 < ε) : ∃ l : ℝ, 0 < l ∧ l ≤ 1 ∧ ∀ z, nrm z ≤ ρ →
      ∀ t ∈ Icc (0 : ℝ) 1, 1 - t ≤ l → dist (cseg k z z₁ t) (k.symm z₁) < ε := by
  obtain ⟨δ, hδ, h1⟩ := Metric.uniformContinuousOn_iff.1
    ((isCompact_nrm_le ρ).uniformContinuousOn_of_continuous
      hk.smooth_symm.continuous.continuousOn) ε hε
  have hρ : 0 ≤ ρ := (nrm_nonneg _).trans hz₁
  refine ⟨min 1 (δ / (2 * ρ + 1)), by positivity, min_le_left _ _, fun z hz t ht h2 => ?_⟩
  refine h1 _ (nrm_segment_le hz hz₁ ht) _ hz₁ ?_
  have h4 : z + t • (z₁ - z) - z₁ = (1 - t) • (z + -z₁) := by
    ext i
    simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Pi.neg_apply]; ring
  rw [dist_eq_norm, h4]
  refine (norm_le_nrm _).trans_lt ?_
  rw [nrm_smul, abs_of_nonneg (by linarith [ht.2])]
  have h5 := nrm_add_le z (-z₁)
  rw [nrm_neg] at h5
  have h6 := (h2.trans (min_le_right _ _))
  rw [le_div_iff₀ (by positivity)] at h6
  have h7 : (1 - t) * nrm (z + -z₁) ≤ (1 - t) * (2 * ρ) :=
    mul_le_mul_of_nonneg_left (by linarith) (by linarith [ht.2])
  rcases eq_or_lt_of_le ht.2 with h8 | h8
  · rw [h8, sub_self, zero_mul]; exact hδ
  · nlinarith

end

end MathlibExt.KhesinClosed
