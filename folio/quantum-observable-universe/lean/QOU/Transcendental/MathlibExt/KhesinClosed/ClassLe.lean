import QOU.Transcendental.MathlibExt.KhesinClosed.LinkPolygon

/-!
# A bound for the linking number of loops near two nets

The linking number of loops `a` and `b` near two nets is at most a constant times
`1 + turning`, where the turning is the sum of the absolute Gauss integrals of `a` with the pieces
of `b` in the charts and of the swings of `a` around the points of `b` at the times of the grid
(`Net.class_le`).

Archimedean step: T1 Markov's inequality
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The absolute Gauss integrals and the swings that bound the linking number. -/
def turning {M : Type*} [TopologicalSpace M] {K : ℕ} (l κ : Fin K → OpenPartialHomeomorph M R3)
    (R : Fin K → ℝ) (r : ℝ) (a b : ℝ → M) : ℝ≥0∞ :=
  ∑ j : Fin K, absGauss (l j) (R j) a (piece b (grid K j) (grid K (j + 1))) +
    ∑ j : Fin K, swing (κ j) r a (κ j (b (grid K j)))

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
  [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] [MeasurableSpace M]
  [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')

include hI hμ hν N

omit [SimplyConnectedSpace M] [CompactSpace M] in
/-- The ladder from `b` to a random polygon, in the mean. -/
lemma Net.mean_ladder_pol {𝒜 : Set (ℝ → M)} (h𝒜 : Loops I 𝒜) (R : Fin K → ℝ)
    (hR : ∀ j, ρ j < R j) {r : ℝ} (hr : 1 ≤ r) (hr' : ∀ m, ρ' m ≤ r) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ a ∈ 𝒜, ∀ b : ℝ → M, NearNet d δ x b → Apart a b →
        ∃ F : (Fin K → M) → ℝ≥0∞, Measurable F ∧
          ∫⁻ v, F v ∂(ranV ν x δ) ≤ C * (1 + turning l κ R r a b) ∧
            ∀ v, (∀ j, v j ∈ Metric.ball (x j) δ) →
              ladG hK l κ R a b (pol hK l ρ v) ≤ F v := by
  haveI := N.prob hI hμ hν
  haveI : IsProbabilityMeasure (ranV ν x δ) := by unfold ranV; infer_instance
  choose A hA hsp using fun j => h𝒜.speed _ (isGauge_chart (N.hl j) (R j))
  have s1 : ∀ j m, (κ m).source ⊆ Metric.ball (x j) d → (κ m).source ⊆ chartCBall (l j) (ρ j) :=
    fun j m h => h.trans (N.lb j)
  have t1 : ∀ j, (κ j).source ⊆ chartCBall (l j) (ρ j) := fun j => s1 j j
    ((N.κs j).trans (Metric.ball_subset_ball (N.εd j)))
  have t2 : ∀ j : Fin K, (κ (wrap K hK (j + 1))).source ⊆ chartCBall (l j) (ρ j) := fun j =>
    s1 j _ ((N.κs _).trans (Metric.ball_subset_ball' (by linarith [N.adj j])))
  choose C₁ hC₁ h₁ using fun j => N.mean_rung hI hμ hν j (wrap K hK (j + 1)) (t2 j) (hR j).le (A j)
    hr (hr' _)
  choose C₂ hC₂ h₂ using fun j => N.mean_edge_right hI hμ hν j (hR j).le (A j)
  choose C₃ hC₃ h₃ using fun j => N.mean_rung hI hμ hν j j (t1 j) (hR j).le (A j) hr (hr' _)
  refine ⟨∑ j, 4 * (1 + C₁ j + C₂ j + C₃ j), ENNReal.sum_ne_top.2 fun j _ => by
    have := hC₁ j; have := hC₂ j; have := hC₃ j; finiteness, fun a ha b nb hab => ?_⟩
  have la := h𝒜.loop a ha
  have v1 := fun j => chart_speed (N.hl j) la.piecewise (hsp j a ha)
  have q1 : ∀ m, nrm (κ m (b (grid K m))) ≤ r := fun m =>
    (N.κb m (nb.at_grid m)).2.trans (hr' m)
  have q2 : ∀ m, ∀ s ∈ Icc (0 : ℝ) 1, a s ≠ (κ m).symm (κ m (b (grid K m))) := fun m s hs => by
    rw [(κ m).left_inv (N.κb m (nb.at_grid m)).1]; exact hab s hs _ (grid_mem _)
  choose F₁ m₁ i₁ b₁ using fun j => h₁ j a la.piecewise (v1 j) _ (q1 (wrap K hK (j + 1))) (q2 _)
  choose F₂ m₂ i₂ b₂ using fun j => h₂ j a (continuousOn_of_piecewise la.piecewise) (v1 j)
  choose F₃ m₃ i₃ b₃ using fun j => h₃ j a la.piecewise (v1 j) _ (q1 j) (q2 _)
  let P : Fin K → ℝ≥0∞ := fun j =>
    absGauss (l j) (R j) a (piece b (grid K j) (grid K (j + 1)))
  have hm : ∀ j, Measurable fun v => P j + F₁ j v + F₂ j v + F₃ j v := fun j =>
    ((measurable_const.add (m₁ j)).add (m₂ j)).add (m₃ j)
  refine ⟨fun v => ∑ j, 4 * (P j + F₁ j v + F₂ j v + F₃ j v),
    Finset.measurable_sum _ fun j _ => (hm j).const_mul _, ?_, fun v hv => ?_⟩
  · rw [lintegral_finset_sum _ fun j _ => (hm j).const_mul _, Finset.sum_mul]
    refine Finset.sum_le_sum fun j _ => ?_
    rw [lintegral_const_mul _ (hm j), lintegral_add_right _ (m₃ j), lintegral_add_right _ (m₂ j),
      lintegral_add_right _ (m₁ j), lintegral_const, measure_univ, mul_one, mul_assoc]
    refine mul_le_mul_left' ?_ _
    set X := turning l κ R r a b with hX
    have x1 : P j ≤ 1 * (1 + X) := by
      rw [one_mul]
      refine le_trans ?_ le_add_self
      exact (Finset.single_le_sum (f := P) (fun _ _ => zero_le _) (Finset.mem_univ j)).trans
        le_self_add
    have x2 : ∀ m, swing (κ m) r a (κ m (b (grid K m))) ≤ X := fun m =>
      (Finset.single_le_sum (f := fun m : Fin K => swing (κ m) r a (κ m (b (grid K m))))
        (fun _ _ => zero_le _) (Finset.mem_univ m)).trans le_add_self
    have x3 : ∫⁻ v, F₂ j v ∂(ranV ν x δ) ≤ C₂ j * (1 + X) :=
      (i₂ j).trans (le_mul_of_one_le_right (zero_le _) le_self_add)
    rw [add_mul, add_mul, add_mul]
    exact add_le_add (add_le_add (add_le_add x1 ((i₁ j).trans
      (mul_le_mul_left' (add_le_add le_rfl (x2 _)) _))) x3)
        ((i₃ j).trans (mul_le_mul_left' (add_le_add le_rfl (x2 _)) _))
  · refine Finset.sum_le_sum fun j _ => mul_le_mul_left' (add_le_add (add_le_add (add_le_add
      le_rfl ?_) ?_) ?_) _
    · rw [rungP, N.pol_grid hv]; exact b₁ j v hv
    · rw [absGauss_congr_right (N.pol_piece hv j)]; exact b₂ j v
    · rw [rungP, N.pol_grid hv]; exact b₃ j v hv

/-- **The linking number of loops near two nets.** -/
theorem Net.class_le {K' : ℕ} {hK' : 0 < K'} {d' δ' ε' : ℝ} {x' : Fin K' → M}
    {l' κ' : Fin K' → OpenPartialHomeomorph M R3} {s s' : Fin K' → ℝ}
    (N' : Net I hK' d' δ' ε' x' l' κ' s s') {𝒜 ℬ : Set (ℝ → M)} (h𝒜 : Loops I 𝒜)
    (hℬ : Loops I ℬ) {r : ℝ} (hr : 1 ≤ r) (hr' : ∀ m, ρ' m ≤ r) :
    ∃ (R : Fin K → ℝ) (C : ℝ≥0∞), C ≠ ⊤ ∧ (∀ j, ρ j < R j) ∧ ∀ a ∈ 𝒜, NearNet d' δ' x' a →
      ∀ b ∈ ℬ, NearNet d δ x b → ∀ n : ℤ, Link μ a b n →
        ENNReal.ofReal |(n : ℝ)| ≤ C * (1 + turning l κ R r a b) := by
  haveI := N.prob hI hμ hν
  haveI : IsProbabilityMeasure (ranV ν x δ) := by unfold ranV; infer_instance
  obtain ⟨A, hA, hsp⟩ := hℬ.piece_speed hK N
  obtain ⟨R, hR, hlad⟩ := N.ladder_bound hI hμ (fun j => A j + 2 * ρ j)
    (fun j => by have := N.ρ0 j; have := hA j; positivity)
  obtain ⟨C₀, g, hC₀, hg0, hg1, hpol⟩ := N.pol_link hI hμ hν N' h𝒜
  obtain ⟨C₁, hC₁, hmean⟩ := N.mean_ladder_pol hI hμ hν h𝒜 R hR hr hr'
  have hD : 2 * (C₁ + 1) / g ≠ ⊤ := ENNReal.div_ne_top (by finiteness) hg0
  refine ⟨R, C₀ + 2 * (C₁ + 1) / g + 1, by finiteness, hR, fun a ha na b hb nb n hn => ?_⟩
  set X := turning l κ R r a b
  rcases eq_or_ne X ⊤ with hX | hX
  · rw [hX, add_top, ENNReal.mul_top (by simp)]; exact le_top
  have la := h𝒜.loop a ha
  have lb := hℬ.loop b hb
  obtain ⟨G, hG, hGv⟩ := hpol a ha na
  obtain ⟨F, hF, hFi, hFb⟩ := hmean a ha b nb hn.1
  have hrung : ∀ᵐ v ∂(ranV ν x δ), ∀ m,
      Apart a (cseg (κ m) (κ m (b (grid K m))) (coo (κ m) (ρ' m) (v m))) := by
    refine ae_all_iff.2 fun m => ?_
    have h1 := ae_rung_miss hI hμ hν (N.hκ m) (N.const_ne_top hI hμ hν)
      (rand_ball x δ m _ _ (N.κb m)) la.piecewise (p := κ m (b (grid K m))) fun s hs => by
        rw [(κ m).left_inv (N.κb m (nb.at_grid m)).1]; exact hn.1 s hs _ (grid_mem _)
    exact (measurePreserving_eval (fun j => ν[|Metric.ball (x j) δ]) m).quasiMeasurePreserving.ae h1
  have hae : ∀ᵐ v ∂(ranV ν x δ), (∀ j, v j ∈ Metric.ball (x j) δ) ∧
      (∀ j, Apart a (edgeP hK l ρ v j)) ∧ ∀ m,
        Apart a (cseg (κ m) (κ m (b (grid K m))) (coo (κ m) (ρ' m) (v m))) := by
    filter_upwards [N.ae_good hI hμ hν, N.ae_edges_miss hI hμ hν la.piecewise, hrung]
      with v h1 h2 h3 using ⟨h1, h2, h3⟩
  have hfin : C₁ * (1 + X) ≠ ⊤ := by finiteness
  have key := half_le_good hg0 hg1 hG hF hfin hFi hae
  obtain ⟨v, hvG, ⟨h1, h2, h3⟩, h4⟩ : (G ∩ _).Nonempty := nonempty_of_measure_ne_zero
    (((ENNReal.div_pos hg0 (by norm_num)).trans_le key).ne')
  have lp := N.isLoop_pol h1
  have hap := N.pol_apart h1 h2
  obtain ⟨n', hn'⟩ := exists_link hI hμ la lp hap
  have h5 := hlad a b _ la lb lp nb.at_grid (fun j => by rw [N.pol_grid h1]; exact h1 j)
    (fun j t ht => N.lb j (nb.step j t ht))
    (fun j t ht => by rw [N.pol_piece h1 j t ht]; exact N.edge_in v j t ht)
    (fun j => (hsp b hb nb j).mono fun t h6 ht => (h6 ht).trans (by linarith [N.ρ0 j]))
    (fun j => by
      have h7 : ∀ᵐ t : ℝ, t ∉ ({0, 1} : Set ℝ) :=
        measure_eq_zero_iff_ae_notMem.1 (((countable_singleton 1).insert _).measure_zero _)
      filter_upwards [h7] with t h8 ht
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at h8
      have h9 : (fun t => l j (piece (pol hK l ρ v) (grid K j) (grid K (j + 1)) t)) =ᶠ[𝓝 t]
          fun t => l j (edgeP hK l ρ v j t) := by
        filter_upwards [Ioo_mem_nhds (lt_of_le_of_ne ht.1 (Ne.symm h8.1))
          (lt_of_le_of_ne ht.2 h8.2)] with u hu
        rw [N.pol_piece h1 j u (Ioo_subset_Icc_self hu)]
      rw [h9.deriv_eq]
      exact (N.edge_speed v j t).trans (by linarith [hA j]))
    hn.1 hap (fun m => by
      have h6 := h3 m
      rw [coo_of_mem (N.κb m (h1 m))] at h6
      rw [rungP, N.pol_grid h1]; exact h6) n n' hn hn'
  refine h5.trans ((add_le_add (hGv v hvG n' (Link.symm hI hμ la lp hn'))
    ((hFb v h1).trans h4)).trans ?_)
  have h6 : 2 * (C₁ * (1 + X) + 1) / g ≤ 2 * (C₁ + 1) / g * (1 + X) := by
    rw [div_eq_mul_inv, div_eq_mul_inv, mul_right_comm (2 * (C₁ + 1))]
    refine mul_le_mul_right' ?_ _
    rw [mul_assoc, add_mul, one_mul]
    exact mul_le_mul_left' (add_le_add le_rfl le_self_add) _
  calc C₀ + 2 * (C₁ * (1 + X) + 1) / g ≤ C₀ * (1 + X) + 2 * (C₁ + 1) / g * (1 + X) :=
        add_le_add (le_mul_of_one_le_right (zero_le _) le_self_add) h6
    _ ≤ _ := by rw [← add_mul]; exact mul_le_mul_right' le_self_add _

end

end MathlibExt.KhesinClosed
