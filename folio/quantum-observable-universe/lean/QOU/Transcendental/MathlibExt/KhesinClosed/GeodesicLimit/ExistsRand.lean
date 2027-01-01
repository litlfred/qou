import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicLimit.AesmOrbitSum

/-!
# Shortest geodesics give the same limit: `exists_rand`

One step towards `geodesic_limit`; see `GeodesicLimit.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}
  {k : OpenPartialHomeomorph M R3}

/-- **A random point of the unit ball of a chart.** -/
theorem exists_rand [IsFiniteMeasure ν] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) :
    ∃ (π : Measure M) (C : ℝ≥0∞), IsProbabilityMeasure π ∧ C ≠ ⊤ ∧ Rand ν k 1 C π := by
  have hm := measurableSet_chartCBall k 1
  have h0 : ν (chartCBall k 1) ≠ 0 := fun h => by
    obtain ⟨C, hC, h1⟩ := exists_density_ge hI hμ hν hk 1
    have h2 := h1 _ hm
    rw [h, mul_zero] at h2
    have h3 : IsOpen {z : R3 | nrm z < 1} := isOpen_lt continuous_nrm continuous_const
    have h4 : 0 < volume {z : R3 | nrm z < 1} := h3.measure_pos _ ⟨0, by
      change nrm 0 < 1
      exact lt_of_pow_lt_pow_left₀ 2 zero_le_one (by rw [nrm_sq]; simp)⟩
    refine absurd (h4.trans_le ((measure_mono fun z hz => ?_).trans h2)) (lt_irrefl _)
    have hz' : nrm z ≤ 1 := le_of_lt hz
    refine ⟨⟨hk.symm_mem z, ?_⟩, hz'⟩
    change nrm (k (k.symm z)) ≤ 1
    rwa [hk.right_inv]
  refine ⟨ν[|chartCBall k 1], (ν (chartCBall k 1))⁻¹, cond_isProbabilityMeasure h0,
    ENNReal.inv_ne_top.2 h0, fun A hA => ?_, ae_cond_mem hm⟩
  rw [cond_apply hm]
  exact mul_le_mul_right (measure_mono inter_subset_right) _

end

end MathlibExt.KhesinClosed
