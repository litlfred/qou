import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.VolumeHomothety

/-!
# Cones over spread points

The segments of a chart from the points `u p x` to a fixed point `m`, for maps `u p` that spread the
measure by at most a constant, are a family that is spread out off `m` (`fam_cone`).

Archimedean step: T2 fam_cone homothety with ratio `r` multiplies volumes by `r³`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} {P : Type*}

/-- **The segments to a point of a chart.** -/
theorem fam_cone (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {r : ℝ} {u : P → M → M} (hum : ∀ p, Measurable (u p))
    (hur : ∀ p x, u p x ∈ k.source ∧ nrm (k (u p x)) ≤ r) {c : ℝ≥0∞} (hc0 : c ≠ ⊤)
    (hc : ∀ p, ∀ A, MeasurableSet A → ν {x | u p x ∈ A} ≤ c * ν A) (z₁ : R3) :
    Fam I ν (k.symm z₁) fun p x => cseg k (k (u p x)) z₁ := by
  let R := max r (nrm z₁)
  have hR : ∀ p x, nrm (k (u p x)) ≤ R := fun p x => (hur p x).2.trans (le_max_left _ _)
  have hku : ∀ p, Measurable fun x => k (u p x) := fun p => by
    have h2 : (fun x => k (u p x)) = fun x => (chartCBall k r).indicator k (u p x) := by
      funext x; exact (indicator_of_mem (show u p x ∈ chartCBall k r from hur p x) _).symm
    rw [h2]; exact (measurable_indicator_chart k r).comp (hum p)
  have hcs := hk.smooth_symm.continuous
  refine ⟨fun p x => piecewiseC1_cseg hk _ _, fun p t _ => ?_, fun U hU => ?_, fun p e he hem => ?_,
    fun ℓ hℓ => ?_, fun ε hε => ?_⟩
  · exact hcs.measurable.comp ((hku p).add ((measurable_const.sub (hku p)).const_smul t))
  · obtain ⟨δ, hδ, hδU⟩ := Metric.mem_nhds_iff.1 (hcs.continuousAt.preimage_mem_nhds hU)
    let l := min (1 / 2) (δ / (2 * (2 * R + 1)))
    have hR0 : 0 ≤ R := (nrm_nonneg _).trans (le_max_right _ _)
    have hl : 0 < l := lt_min (by norm_num) (by positivity)
    obtain ⟨C, hC, h1⟩ := exists_density_le hI hμ hν hk r
    obtain ⟨D, hD, h2⟩ := exists_density_ge hI hμ hν hk R
    refine ⟨c * (C * (ENNReal.ofReal (l ^ 3)⁻¹ * D)), ENNReal.mul_ne_top hc0 (ENNReal.mul_ne_top hC
      (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hD)), fun p t ht => ?_⟩
    rcases le_or_gt (1 - t) l with h3 | h3
    · left
      intro x
      refine hδU (mem_ball_iff_norm.2 ?_)
      have h4 : k (u p x) + t • (z₁ - k (u p x)) - z₁ = (1 - t) • (k (u p x) + -z₁) := by
        ext i
        simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Pi.neg_apply]; ring
      rw [h4]
      refine (norm_le_nrm _).trans_lt ?_
      rw [nrm_smul, abs_of_nonneg (by linarith [ht.2])]
      have h5 := nrm_add_le (k (u p x)) (-z₁)
      rw [nrm_neg] at h5
      have h6 : nrm (k (u p x) + -z₁) ≤ 2 * R := by linarith [hR p x, le_max_right r (nrm z₁)]
      have h7 : l * (2 * R) < δ := by
        have h8 : l * (2 * (2 * R + 1)) ≤ δ := by
          have := min_le_right (1 / 2) (δ / (2 * (2 * R + 1)))
          rwa [le_div_iff₀ (by positivity)] at this
        nlinarith
      exact (mul_le_mul h3 h6 (nrm_nonneg _) hl.le).trans_lt h7
    · right
      intro A hA
      let φ : R3 → R3 := fun z => z + t • (z₁ - z)
      have hφ : Continuous φ := by fun_prop
      let Z : Set R3 := φ ⁻¹' (k.symm ⁻¹' A) ∩ {z | nrm z ≤ r}
      have hZ : MeasurableSet Z := ((hcs.comp hφ).measurable hA).inter
        (measurableSet_le continuous_nrm.measurable measurable_const)
      have hZm := measurableSet_chart_preimage k r hZ
      calc ν {x | cseg k (k (u p x)) z₁ t ∈ A}
          ≤ ν {x | u p x ∈ k.source ∩ k ⁻¹' (Z ∩ {z | nrm z ≤ r})} :=
            measure_mono fun x hx => ⟨(hur p x).1, ⟨hx, (hur p x).2⟩, (hur p x).2⟩
        _ ≤ c * (C * volume Z) := (hc p _ hZm).trans (mul_le_mul_left' (h1 Z hZ) _)
        _ ≤ c * (C * (ENNReal.ofReal ((1 - t) ^ 3)⁻¹ * (D * ν A))) := by
            refine mul_le_mul_left' (mul_le_mul_left' ?_ _) _
            refine le_trans ?_ (mul_le_mul_left' (h2 A hA) _)
            rw [← volume_homothety (by linarith) z₁]
            refine measure_mono fun z hz => ⟨hz.1, ?_⟩
            exact nrm_segment_le (hz.2.trans (le_max_left _ _)) (le_max_right _ _) ht
        _ ≤ c * (C * (ENNReal.ofReal (l ^ 3)⁻¹ * (D * ν A))) := by
            refine mul_le_mul_left' (mul_le_mul_left' (mul_le_mul_right' ?_ _) _) _
            refine ENNReal.ofReal_le_ofReal (inv_anti₀ (by positivity) ?_)
            exact pow_le_pow_left₀ hl.le h3.le 3
        _ = _ := by ring
  · have h1 := ae_avoid (p := z₁) (q := z₁) hk he hem hem
    filter_upwards [ae_of_volume hI hμ hν hk (hur p) (hc p) h1] with x hx s hs t ht h
    refine hx ((1 - s) / 2) t ht (Eq.trans ?_ h)
    rw [bent_of_le (by linarith [hs.1]), cseg]
    congr 1
    ext i
    simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
  · obtain ⟨C, hC, h1⟩ := speed_cseg hℓ hk R
    exact ⟨C, hC, fun p x => Eventually.of_forall fun t ht => h1 _ _ (hR p x) (le_max_right _ _) t
        ht⟩
  · obtain ⟨δ, hδ, h1⟩ := Metric.uniformContinuousOn_iff.1
      ((isCompact_nrm_le R).uniformContinuousOn_of_continuous hcs.continuousOn) ε hε
    have hR0 : 0 ≤ R := (nrm_nonneg _).trans (le_max_right _ _)
    refine ⟨δ / (2 * R + 1), by positivity, fun p x s hs t ht hd => h1 _
      (nrm_segment_le (hR p x) (le_max_right _ _) hs) _
        (nrm_segment_le (hR p x) (le_max_right _ _) ht) ?_⟩
    rw [dist_add_left, dist_eq_norm, ← sub_smul]
    refine (norm_le_nrm _).trans_lt ?_
    rw [nrm_smul, ← Real.dist_eq]
    have h5 := nrm_add_le z₁ (-k (u p x))
    rw [nrm_neg, ← sub_eq_add_neg] at h5
    rw [lt_div_iff₀ (by positivity)] at hd
    have h6 : nrm (z₁ - k (u p x)) ≤ 2 * R + 1 := by linarith [hR p x, le_max_right r (nrm z₁)]
    exact (mul_le_mul_of_nonneg_left h6 dist_nonneg).trans_lt hd

end

end

end MathlibExt.KhesinClosed
