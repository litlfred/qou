import QOU.Transcendental.MathlibExt.KhesinClosed.Rungs.NearOfSource

/-!
# Short segments to a fixed point: `offFam_rung`

One step towards `rung_misses`; see `Rungs.lean`.

Archimedean step: T2 offFam_rung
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

omit [CompactSpace M] in
/-- **Segments to a point off `m`** are spread out near `m`. -/
theorem offFam_rung : OffFam ν m fun q y => cseg k (k (u q y)) (k p) := by
  have hcs := hk.smooth_symm.continuous
  have hε : 0 < ε := by
    have h := hkε hp.1
    exact dist_nonneg.trans_lt (Metric.mem_ball.1 h)
  have hku := fun q => measurable_chart_comp (hum q) (hur q)
  refine ⟨?_, fun q t _ => hcs.measurable.comp ((hku q).add
    ((measurable_const.sub (hku q)).const_smul t)), fun q y =>
      (contMDiff_cseg hk _ _).continuous.continuousOn⟩
  have hd : 0 < dist p m / 2 := half_pos (dist_pos.2 hpm)
  obtain ⟨l, hl, -, hnear⟩ := cseg_near hk hp.2 hd
  rw [k.left_inv hp.1] at hnear
  obtain ⟨C, hC, h1⟩ := exists_density_le hI hμ hν hk ρ
  obtain ⟨D, hD, h2⟩ := exists_density_ge hI hμ hν hk ρ
  refine ⟨Metric.ball m (min ε (dist p m / 2)), Metric.ball_mem_nhds m (lt_min hε hd),
    c * (C * (ENNReal.ofReal (l ^ 3)⁻¹ * D)), ENNReal.mul_ne_top hc0 (ENNReal.mul_ne_top hC
      (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hD)), fun q t ht A hA hAU => ?_⟩
  rcases le_or_gt (1 - t) l with h3 | h3
  · have h4 : {y | cseg k (k (u q y)) (k p) t ∈ A} = ∅ := eq_empty_iff_forall_notMem.2
      fun y hy => by
        have h5 := Metric.mem_ball.1 (hAU hy)
        have h6 := hnear _ (hur q y).2 t ht h3
        rw [dist_comm] at h6
        linarith [dist_triangle p (cseg k (k (u q y)) (k p) t) m,
          h5.trans_le (min_le_right _ _)]
    rw [h4, measure_empty]; exact zero_le _
  · let φ : R3 → R3 := fun z => z + t • (k p - z)
    have hφ : Continuous φ := by fun_prop
    let Z : Set R3 := φ ⁻¹' (k.symm ⁻¹' A) ∩ {z | nrm z ≤ ρ}
    have hZ : MeasurableSet Z := ((hcs.comp hφ).measurable hA).inter
      (measurableSet_le continuous_nrm.measurable measurable_const)
    have hZm := ((measurableSet_chart_preimage k ρ hZ).inter
      (Metric.isOpen_ball (x := m) (ε := 3 * ε)).measurableSet).diff (measurableSet_singleton p)
    have hpA : p ∉ A := fun h => by
      have h5 := (Metric.mem_ball.1 (hAU h)).trans_le (min_le_right _ _)
      linarith
    calc ν {x | cseg k (k (u q x)) (k p) t ∈ A}
        ≤ ν {x | u q x ∈ (k.source ∩ k ⁻¹' (Z ∩ {z | nrm z ≤ ρ}) ∩
            Metric.ball m (3 * ε)) \ {p}} :=
          measure_mono fun x hx => ⟨⟨⟨(hur q x).1, ⟨hx, (hur q x).2⟩, (hur q x).2⟩,
            near_of_source hkε (hur q x).1 (hk.symm_mem _)
              ((Metric.mem_ball.1 (hAU hx)).trans_le (min_le_left _ _))⟩, fun h => hpA (by
                have hx' : cseg k (k (u q x)) (k p) t ∈ A := hx
                rwa [mem_singleton_iff.1 h, cseg_self, k.left_inv hp.1] at hx')⟩
      _ ≤ c * (C * volume Z) := (hc q _ hZm (diff_subset.trans inter_subset_right)
            fun h => h.2 rfl).trans (mul_le_mul_left' ((measure_mono
              (diff_subset.trans inter_subset_left)).trans (h1 Z hZ)) _)
      _ ≤ c * (C * (ENNReal.ofReal ((1 - t) ^ 3)⁻¹ * (D * ν A))) := by
          refine mul_le_mul_left' (mul_le_mul_left' ?_ _) _
          refine le_trans ?_ (mul_le_mul_left' (h2 A hA) _)
          rw [← volume_homothety (by linarith) (k p)]
          exact measure_mono fun z hz => ⟨hz.1, nrm_segment_le hz.2 hp.2 ht⟩
      _ ≤ c * (C * (ENNReal.ofReal (l ^ 3)⁻¹ * (D * ν A))) := by
          refine mul_le_mul_left' (mul_le_mul_left' (mul_le_mul_right' ?_ _) _) _
          refine ENNReal.ofReal_le_ofReal (inv_anti₀ (by positivity) ?_)
          exact pow_le_pow_left₀ hl.le h3.le 3
      _ = _ := by ring

end

end MathlibExt.KhesinClosed
