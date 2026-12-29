import QOU.Transcendental.MathlibExt.KhesinClosed.PolygonMeans.MeanEdgeRight

/-!
# Means over random polygons

The absolute Gauss integrals of a curve with the edges of a random polygon have a bounded mean,
uniformly in the curve (`Net.mean_pol`, `Net.mean_edge_right`). The mean of the integral with a rung
to a random vertex is bounded by the swing of the curve around the start of the rung
(`Net.mean_rung`). Markov's inequality gives polygons for which such means are attained
(`half_le_good`).

Archimedean step: T1 Markov's inequality
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

namespace Net

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  [IsManifold I ∞ M]
  {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')
include hI hμ hν N

/-- **A curve and a rung to a random vertex.** -/
theorem mean_rung (j m : Fin K) (hjm : (κ m).source ⊆ chartCBall (l j) (ρ j)) {R : ℝ}
    (hR : ρ j ≤ R) (A : ℝ) {r : ℝ} (hr : 1 ≤ r) (hr' : ρ' m ≤ r) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, PiecewiseC1 I a 1 →
      (∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ (l j).source → nrm (l j (a s)) ≤ R →
        nrm (deriv (fun t => l j (a t)) s) ≤ A) → ∀ q : R3, nrm q ≤ r →
          (∀ s ∈ Icc (0 : ℝ) 1, a s ≠ (κ m).symm q) →
          ∃ F : (Fin K → M) → ℝ≥0∞, Measurable F ∧
            ∫⁻ v, F v ∂(ranV ν x δ) ≤ C * (1 + swing (κ m) r a q) ∧
              ∀ v, (∀ j, v j ∈ Metric.ball (x j) δ) →
                absGauss (l j) R a (cseg (κ m) q (κ m (v m))) ≤ F v := by
  haveI := N.prob hI hμ hν
  haveI : IsProbabilityMeasure (ranV ν x δ) := by unfold ranV; infer_instance
  obtain ⟨x₀, hx₀⟩ := N.lx j
  obtain ⟨x₁, hx₁⟩ := N.κx m
  obtain ⟨C, hC, h⟩ := rung_right (N.hκ m) (N.hl j) hx₁ hx₀ hr R
  obtain ⟨C', hC', h'⟩ := rungB_mean (N.hκ m) hr
  obtain ⟨D, hD, h2⟩ := map_coord_le hI hμ hν (N.hκ m) (ρ' m) (N.const_ne_top hI hμ hν)
  refine ⟨C * (ENNReal.ofReal A + D * C'), by finiteness, fun a ha hA q hq hne => ?_⟩
  obtain ⟨hm, hB⟩ := h' a (continuousOn_of_piecewise ha) q ((norm_le_nrm q).trans hq) hne
  have hm2 : Measurable fun v : Fin K → M => rungB (κ m) r a q (coo (κ m) (ρ' m) (v m)) :=
    hm.comp (measurable_coo.comp (measurable_pi_apply m))
  refine ⟨fun v => C * (ENNReal.ofReal A + rungB (κ m) r a q (coo (κ m) (ρ' m) (v m))),
    (hm2.const_add _).const_mul _, ?_, fun v hv => ?_⟩
  · rw [lintegral_const_mul _ (hm2.const_add _), lintegral_add_left measurable_const,
      lintegral_const, measure_univ, mul_one, mul_assoc]
    refine mul_le_mul_left' ?_ _
    have h3 : ∫⁻ v, rungB (κ m) r a q (coo (κ m) (ρ' m) (v m)) ∂(ranV ν x δ) ≤
        D * (C' * swing (κ m) r a q) := by
      have hm3 : Measurable fun y : M => rungB (κ m) r a q (coo (κ m) (ρ' m) y) :=
        hm.comp measurable_coo
      calc _ = ∫⁻ y, rungB (κ m) r a q (coo (κ m) (ρ' m) y) ∂(ν[|Metric.ball (x m) δ]) :=
            (measurePreserving_eval (fun j => ν[|Metric.ball (x j) δ]) m).lintegral_comp hm3
        _ = ∫⁻ z, rungB (κ m) r a q z ∂((ν[|Metric.ball (x m) δ]).map (coo (κ m) (ρ' m))) :=
            (lintegral_map hm measurable_coo).symm
        _ ≤ ∫⁻ z, rungB (κ m) r a q z ∂(D • volume.restrict (Metric.closedBall 0 r)) :=
            lintegral_mono' (h2 _ (rand_ball x δ m _ _ (N.κb m)) r hr') le_rfl
        _ = D * ∫⁻ z in Metric.closedBall 0 r, rungB (κ m) r a q z := by
            rw [lintegral_smul_measure, smul_eq_mul]
        _ ≤ _ := mul_le_mul_left' hB _
    calc ENNReal.ofReal A + _ ≤ ENNReal.ofReal A + D * (C' * swing (κ m) r a q) :=
          add_le_add le_rfl h3
      _ ≤ (ENNReal.ofReal A + D * C') + (ENNReal.ofReal A + D * C') * swing (κ m) r a q := by
          refine add_le_add le_self_add ?_
          rw [← mul_assoc]; exact mul_le_mul_right' le_add_self _
      _ = _ := by ring
  · have h3 := N.κb m (hv m)
    beta_reduce
    rw [coo_of_mem h3]
    refine h a ha A ?_ q _ hq (le_trans h3.2 hr') fun t _ => ?_
    · filter_upwards [hA] with s h4 hs hin
      exact (norm_le_nrm _).trans (h4 hs hin.1 hin.2)
    · have h5 := hjm ((N.hκ m).symm_mem (q + t • (κ m (v m) - q)))
      exact ⟨h5.1, le_trans h5.2 hR⟩

end Net

end

end MathlibExt.KhesinClosed
