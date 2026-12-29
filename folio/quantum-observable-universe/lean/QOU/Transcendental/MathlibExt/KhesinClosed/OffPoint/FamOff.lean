import QOU.Transcendental.MathlibExt.KhesinClosed.Legs

/-!
# The mean of the kernel over two families of curves: `Fam.off`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 Fam.off
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [MeasurableSpace M] {ν₀ ν : Measure M} {P Q : Type*} {m : M}

/-- The family `e` of curves is spread out near the point `m`, with the starting points weighed by
`ν₀` and the target sets by `ν`. `Off` is the case `ν₀ = ν`. -/
def Off2 (ν₀ ν : Measure M) (m : M) (e : Q → M → ℝ → M) : Prop :=
  ∃ U ∈ 𝓝 m, ∃ c : ℝ≥0∞, c ≠ ⊤ ∧ ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A → A ⊆ U →
    ν₀ {y | e q y t ∈ A} ≤ c * ν A

/-- The family `e` of curves is spread out near the point `m`. -/
abbrev Off (ν : Measure M) (m : M) (e : Q → M → ℝ → M) : Prop := Off2 ν ν m e

lemma Fam2.off [ChartedSpace H M] {m' : M} {b : Q → M → ℝ → M} (h : Fam2 I ν₀ ν m' b)
    (hm : m ≠ m') : Off2 ν₀ ν m b := by
  have hr : 0 < dist m m' / 2 := half_pos (dist_pos.2 hm)
  obtain ⟨C, hC, h1⟩ := h.spread _ (Metric.ball_mem_nhds m' hr)
  refine ⟨_, Metric.ball_mem_nhds m hr, C, hC, fun q t ht A hA hAU => ?_⟩
  rcases h1 q t ht with h2 | h2
  · have h3 : {y | b q y t ∈ A} = ∅ := eq_empty_iff_forall_notMem.2 fun y hy => by
      have h4 := hAU hy
      have h5 := h2 y
      rw [Metric.mem_ball] at h4 h5
      rw [dist_comm] at h4
      linarith [dist_triangle m (b q y t) m']
    rw [h3, measure_empty]; exact zero_le _
  · exact h2 A hA


lemma Fam.off [ChartedSpace H M] {m' : M} {b : Q → M → ℝ → M} (h : Fam I ν m' b) (hm : m ≠ m') :
    Off ν m b :=
  Fam2.off h hm

end

end MathlibExt.KhesinClosed
