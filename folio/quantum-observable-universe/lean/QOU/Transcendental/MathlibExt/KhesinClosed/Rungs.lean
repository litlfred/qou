import QOU.Transcendental.MathlibExt.KhesinClosed.Rungs.OffFamRung

/-!
# Short segments to a fixed point

Let `u` be a map into a small chart that is spread out near the point `m`, and let `p ≠ m` be a
point of the chart. Then the segments of the chart from `u(y)` to `p` are spread out near `m`
(`offFam_rung`), and for almost every `y` they do not meet `m` (`rung_misses`).

Archimedean step: T2 rung_misses under a homothety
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
variable (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
  (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {ρ ε : ℝ}
  {x₀ p : M} (hkε : k.source ⊆ Metric.ball x₀ ε) {u : Q → M → M} (hum : ∀ q, Measurable (u q))
  (hur : ∀ q y, u q y ∈ k.source ∧ nrm (k (u q y)) ≤ ρ) {c : ℝ≥0∞} (hc0 : c ≠ ⊤)
  (hc : ∀ q, ∀ A, MeasurableSet A → A ⊆ Metric.ball m (3 * ε) → p ∉ A →
    ν {y | u q y ∈ A} ≤ c * ν A)
  (hp : p ∈ k.source ∧ nrm (k p) ≤ ρ) (hpm : p ≠ m)
include hI hμ hν hk hkε hum hur hc0 hc hp hpm

omit hum hc0 in
/-- **Almost no segment meets `m`.** -/
theorem rung_misses (q : Q) : ∀ᵐ y ∂ν, ∀ t ∈ Icc (0 : ℝ) 1, cseg k (k (u q y)) (k p) t ≠ m := by
  have hε : 0 < ε := dist_nonneg.trans_lt (Metric.mem_ball.1 (hkε hp.1))
  have hp' : ∀ t ∈ Icc (0 : ℝ) 1, (fun _ : ℝ => m) t ≠ k.symm (k p) := fun t _ => by
    rw [k.left_inv hp.1]; exact hpm.symm
  have h1 := ae_avoid (p := k p) (q := k p) hk (piecewiseC1_const m) hp' hp'
  obtain ⟨C, hC, h2⟩ := exists_density_le hI hμ hν hk ρ
  let N : Set R3 := {z | ¬ ∀ s, ∀ t ∈ Icc (0 : ℝ) 1, k.symm (bent (k p) z (k p) s) ≠ m}
  let T := toMeasurable volume N
  have hT : volume T = 0 := (measure_toMeasurable N).trans h1
  have hT' : MeasurableSet T := measurableSet_toMeasurable _ _
  have hZm := ((measurableSet_chart_preimage k ρ hT').inter
    (Metric.isOpen_ball (x := m) (ε := 3 * ε)).measurableSet).diff (measurableSet_singleton p)
  have h3 := (hc q _ hZm (diff_subset.trans inter_subset_right) fun h => h.2 rfl).trans
    (mul_le_mul_left' ((measure_mono (diff_subset.trans inter_subset_left)).trans (h2 T hT')) _)
  rw [hT, mul_zero, mul_zero, nonpos_iff_eq_zero] at h3
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h3] with y hy s hs h
  have h5 : m ∈ k.source := h ▸ hk.symm_mem _
  refine hy ⟨⟨⟨(hur q y).1, subset_toMeasurable _ _ fun h4 => ?_, (hur q y).2⟩,
    near_of_source hkε (hur q y).1 h5 (by rw [dist_self]; exact hε)⟩, fun h6 => hpm (by
      rwa [mem_singleton_iff.1 h6, cseg_self, k.left_inv hp.1] at h)⟩
  refine h4 ((1 - s) / 2) 0 ⟨le_rfl, zero_le_one⟩ (Eq.trans ?_ h)
  rw [bent_of_le (by linarith [hs.1]), cseg]
  congr 1
  ext i
  simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

end

end MathlibExt.KhesinClosed
