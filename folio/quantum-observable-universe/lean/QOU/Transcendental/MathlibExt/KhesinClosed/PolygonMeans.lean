import QOU.Transcendental.MathlibExt.KhesinClosed.NetLadder
import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing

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

/-- **Markov's inequality on a set of positive measure**, which need not be measurable. -/
lemma half_le_good {Ω : Type*} [MeasurableSpace Ω] {π : Measure Ω} {G : Set Ω} {g : ℝ≥0∞}
    (hg : g ≠ 0) (hg1 : g ≠ ⊤) (hG : g ≤ π G) {F : Ω → ℝ≥0∞} (hF : Measurable F) {C : ℝ≥0∞}
    (hC : C ≠ ⊤) (h : ∫⁻ v, F v ∂π ≤ C) {p : Ω → Prop} (hp : ∀ᵐ v ∂π, p v) :
    g / 2 ≤ π (G ∩ {v | p v ∧ F v ≤ 2 * (C + 1) / g}) := by
  set T := 2 * (C + 1) / g with hT
  have hTg : T * g = 2 * (C + 1) := ENNReal.div_mul_cancel hg hg1
  have h1 : T * π {v | T ≤ F v} ≤ C := (mul_meas_ge_le_lintegral hF T).trans h
  have h2 : π {v | T ≤ F v} ≤ g / 2 := by
    have hT0 : T ≠ 0 := by
      intro h0; rw [h0, zero_mul] at hTg
      exact absurd hTg.symm (by simp)
    have hT1 : T ≠ ⊤ := ENNReal.div_ne_top (by finiteness) hg
    have h3 : T * (g / 2) = C + 1 := by
      rw [← mul_div_assoc, hTg, mul_comm, mul_div_assoc, ENNReal.div_self (by norm_num) (by simp),
        mul_one]
    have h4 : T * π {v | T ≤ F v} ≤ T * (g / 2) := h1.trans (by rw [h3]; exact le_self_add)
    exact (ENNReal.mul_le_mul_left hT0 hT1).1 h4
  have h5 : π G ≤ π (G ∩ {v | p v ∧ F v ≤ T}) + π {v | T ≤ F v} := by
    refine le_trans (measure_mono_ae ?_) (measure_union_le _ _)
    filter_upwards [hp] with v hv hvG
    rcases le_total (F v) T with h6 | h6
    · exact Or.inl ⟨hvG, hv, h6⟩
    · exact Or.inr h6
  have h6 : g / 2 + g / 2 ≤ π (G ∩ {v | p v ∧ F v ≤ T}) + g / 2 := by
    rw [ENNReal.add_halves]
    exact (hG.trans h5).trans (add_le_add le_rfl h2)
  exact (ENNReal.add_le_add_iff_right (ENNReal.div_ne_top hg1 (by norm_num))).1 h6

section

variable {M : Type*} [MetricSpace M] [MeasurableSpace M] [BorelSpace M]

lemma dbl_symm (k : OpenPartialHomeomorph M R3) (R : ℝ) {a e : ℝ → M}
    (ha : ContinuousOn a (Icc 0 1)) (he : ContinuousOn e (Icc 0 1)) :
    dbl k R a e = dbl k R e a := by
  have hc : ∀ {a : ℝ → M}, ContinuousOn a (Icc 0 1) → Measurable fun t => a (cut t) := fun ha =>
    (ha.comp_continuous (by unfold cut; fun_prop) cut_mem).measurable
  have hm : Measurable fun p : ℝ × ℝ => kap k R (a (cut p.1)) (e (cut p.2)) := by
    refine Measurable.comp (g := fun p : M × M => kap k R p.1 p.2) ?_
      (((hc ha).comp measurable_fst).prodMk ((hc he).comp measurable_snd))
    exact measurable_kap k R
  rw [dbl_cut, dbl_cut, lintegral_lintegral_swap hm.aemeasurable]
  exact lintegral_congr fun s => lintegral_congr fun t => kap_symm _ _ _

omit [MeasurableSpace M] [BorelSpace M] in
/-- An integral along a curve is at most the sum over its pieces. -/
lemma lineL_pieces_le {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞} (hF : Homog F) {K : ℕ}
    (hK : 0 < K) (b : ℝ → M) :
    lineL k F b ≤ ∑ j : Fin K, lineL k F (piece b (grid K j) (grid K (j + 1))) := by
  refine (lintegral_pieces_le hK _).trans (Finset.sum_le_sum fun j _ => le_of_eq ?_)
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  have h2 := lintegral_affine (k := k) hF b (α := 1 / K) (β := (j : ℝ) / K) (by positivity)
    (Icc ((j : ℝ) / K) (((j : ℝ) + 1) / K))
  rw [← h2]
  have h3 : (fun t : ℝ => 1 / (K : ℝ) * t + (j : ℝ) / K) ⁻¹' Icc ((j : ℝ) / K) (((j : ℝ) + 1) / K) =
      Icc 0 1 := by
    ext t
    rw [mem_preimage, mem_Icc, mem_Icc, le_add_iff_nonneg_left, add_div, add_comm ((j : ℝ) / K),
      add_le_add_iff_right, mul_nonneg_iff_of_pos_left (by positivity),
      mul_le_iff_le_one_right (by positivity)]
  have h4 : piece b (grid K j) (grid K (j + 1)) = fun t => b (1 / (K : ℝ) * t + (j : ℝ) / K) :=
    funext fun t => by
      rw [piece, grid_step hK j.2, grid_of_le hK j.2.le]; congr 1; ring
  rw [h3, h4, lineL]

end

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

/-- **A random polygon and a curve in a chart.** -/
theorem mean_pol {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R E : ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ e : ℝ → M, ContinuousOn e (Icc 0 1) →
      (∀ t ∈ Icc (0 : ℝ) 1, e t ∈ chartCBall k R) →
        (∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e t)) t) ≤ E) →
          ∃ F : (Fin K → M) → ℝ≥0∞, Measurable F ∧ ∫⁻ v, F v ∂(ranV ν x δ) ≤ C ∧
            ∀ v, (∀ j, v j ∈ Metric.ball (x j) δ) → absGauss k R (pol hK l ρ v) e ≤ F v := by
  obtain ⟨D, hD, h⟩ := N.mean_dbl_edge hI hμ hν hk R
  choose B hB h2 using fun m => speed_cseg (isGauge_chart hk R) (N.hl m) (ρ m)
  let c : Fin K → ℝ≥0∞ := fun m => ENNReal.ofReal (6 * (B m * E))
  refine ⟨∑ m, c m * D, ENNReal.sum_ne_top.2 fun m _ => ENNReal.mul_ne_top ENNReal.ofReal_ne_top hD,
    fun e he hin hE => ⟨fun v => ∑ m, c m * dbl k R (edgeP hK l ρ v m) e,
      Finset.measurable_sum _ fun m _ => ((h e he m).1.const_mul _), ?_, fun v hv => ?_⟩⟩
  · rw [lintegral_finset_sum _ fun m _ => ((h e he m).1.const_mul _)]
    refine Finset.sum_le_sum fun m _ => ?_
    rw [lintegral_const_mul _ (h e he m).1]
    exact mul_le_mul_left' (h e he m).2 _
  · refine (lineL_pieces_le (homog_gaussL k e R) hK _).trans (Finset.sum_le_sum fun m _ => ?_)
    rw [lineL_congr (N.pol_piece hv m)]
    refine absGauss_le_kap (continuousOn_of_piecewise (N.edge_smooth v m))
      (chart_speed hk (N.edge_smooth v m) (Eventually.of_forall fun t ht =>
        h2 m _ _ (nrm_coo (N.ρ0 m) _) (nrm_coo (N.ρ0 m) _) t ht)) hin hE

/-- **A curve and a random edge.** -/
theorem mean_edge_right (j : Fin K) {R : ℝ} (hR : ρ j ≤ R) (A : ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, ContinuousOn a (Icc 0 1) →
      (∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ (l j).source → nrm (l j (a s)) ≤ R →
        nrm (deriv (fun t => l j (a t)) s) ≤ A) →
          ∃ F : (Fin K → M) → ℝ≥0∞, Measurable F ∧ ∫⁻ v, F v ∂(ranV ν x δ) ≤ C ∧
            ∀ v, absGauss (l j) R a (edgeP hK l ρ v j) ≤ F v := by
  obtain ⟨D, hD, h⟩ := N.mean_dbl_edge hI hμ hν (N.hl j) R
  refine ⟨ENNReal.ofReal (6 * (A * (2 * ρ j))) * D, ENNReal.mul_ne_top ENNReal.ofReal_ne_top hD,
    fun a ha hA => ⟨fun v => ENNReal.ofReal (6 * (A * (2 * ρ j))) * dbl (l j) R (edgeP hK l ρ v j)
        a,
      (h a ha j).1.const_mul _, ?_, fun v => ?_⟩⟩
  · rw [lintegral_const_mul _ (h a ha j).1]
    exact mul_le_mul_left' (h a ha j).2 _
  · beta_reduce
    rw [dbl_symm _ _ (continuousOn_of_piecewise (N.edge_smooth v j)) ha]
    exact absGauss_le_kap ha hA (fun t ht => ⟨(N.edge_in v j t ht).1,
      le_trans (N.edge_in v j t ht).2 hR⟩)
        (Eventually.of_forall fun t _ => N.edge_speed v j t)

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
