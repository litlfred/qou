import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.RandBall

/-!
# Random polygons: `Net.ball_ne`

One step towards `Net.mean_dbl_edge`; see `RandomPolygon.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

section random

variable [CompactSpace M] [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M]
  {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')
include hI hμ hν N

omit [CompactSpace M] [IsFiniteMeasure ν] in
lemma Net.ball_ne (j : Fin K) : ν (Metric.ball (x j) δ) ≠ 0 := fun h => by
  obtain ⟨C, hC, h1⟩ := exists_density_ge hI hμ hν (N.hl j) (ρ j + 1)
  have h2 := h1 _ (Metric.isOpen_ball (x := x j) (ε := δ)).measurableSet
  rw [h, mul_zero] at h2
  have h3 : IsOpen ((l j).symm ⁻¹' Metric.ball (x j) δ ∩ {z | nrm z < ρ j + 1}) :=
    (Metric.isOpen_ball.preimage (N.hl j).smooth_symm.continuous).inter
      (isOpen_lt continuous_nrm continuous_const)
  have h4 := N.ball_l j (Metric.mem_ball_self N.pos)
  have h5 : 0 < volume ((l j).symm ⁻¹' Metric.ball (x j) δ ∩ {z | nrm z < ρ j + 1}) :=
    h3.measure_pos _ ⟨l j (x j), by
      rw [mem_preimage, (l j).left_inv h4.1]; exact Metric.mem_ball_self N.pos,
      show nrm (l j (x j)) < ρ j + 1 from lt_of_le_of_lt h4.2 (lt_add_one _)⟩
  exact absurd (h5.trans_le ((measure_mono (inter_subset_inter_right _ fun z hz =>
    le_of_lt (show nrm z < ρ j + 1 from hz))).trans h2)) (lt_irrefl _)

end random

end

end MathlibExt.KhesinClosed
