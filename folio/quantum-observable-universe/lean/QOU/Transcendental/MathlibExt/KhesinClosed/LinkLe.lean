import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss

/-!
# A bound for the linking numbers of all loops of bounded speed

For two sets of loops with bounded speeds there are finitely many charts and times for which the
linking number of a loop `a` of the first set with a loop `b` of the second one is at most a
constant times one plus the absolute Gauss integrals of `a` and `b` in the charts and the swings of
`a` around the points of `b` at these times (`link_le`).

Archimedean step: T1 a compact space has finite nets
-/

set_option autoImplicit false

universe u

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The swing of the curve `a` around the point `p`, if `p` is in the ball of the chart. -/
def swingAt {M : Type*} [TopologicalSpace M] (κ : OpenPartialHomeomorph M R3) (r : ℝ) (a : ℝ → M)
    (p : M) : ℝ≥0∞ := (chartCBall κ r).indicator (fun p => swing κ r a (κ p)) p

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]

/-- Small balls lie in balls of small charts inside the charts of the atlas. -/
theorem exists_net_chart (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    {ε : ℝ} (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ x : M, ∃ (k : OpenPartialHomeomorph M R3) (ρ : ℝ),
      SmoothChart I k ∧ (∃ x₀, InChart I k x₀) ∧ Metric.ball x δ ⊆ chartCBall k ρ ∧
        k.source ⊆ Metric.ball x ε := by
  have h1 := fun x : M => exists_inChart (hI x) (Metric.ball_mem_nhds x (half_pos hε))
  choose k hk hx hs hi using h1
  obtain ⟨δ, hδ, h2⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := M))
    (fun x => (k x).open_source) fun x _ => mem_iUnion.2 ⟨x, hx x⟩
  refine ⟨δ / 2, half_pos hδ, fun x => ?_⟩
  obtain ⟨y, hy⟩ := h2 x (mem_univ x)
  have h3 : Metric.closedBall x (δ / 2) ⊆ (k y).source :=
    (Metric.closedBall_subset_ball (half_lt_self hδ)).trans hy
  obtain ⟨ρ, hρ⟩ := (Metric.isClosed_closedBall.isCompact (s := Metric.closedBall x
    (δ / 2))).exists_bound_of_continuousOn (f := fun z => nrm (k y z))
      (continuous_nrm.comp_continuousOn ((k y).continuousOn.mono h3))
  refine ⟨k y, ρ, hk y, ⟨y, hi y⟩, fun z hz => ⟨h3 (Metric.ball_subset_closedBall hz),
    (le_abs_self _).trans (hρ z (Metric.ball_subset_closedBall hz))⟩,
      (hs y).trans (Metric.ball_subset_ball' ?_)⟩
  have h4 := Metric.mem_ball.1 (hs y (hy (Metric.mem_ball_self hδ)))
  rw [dist_comm] at h4
  linarith

variable [SimplyConnectedSpace M] [MeasurableSpace M]
  [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]

/-- **A bound for the linking numbers of the loops of two sets of loops with bounded speeds.** -/
theorem link_le (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {𝒜 ℬ : Set (ℝ → M)} (h𝒜 : Loops I 𝒜)
    (hℬ : Loops I ℬ) : ∃ (ι : Type u) (_ : Fintype ι) (l κ : ι → OpenPartialHomeomorph M R3)
      (R : ι → ℝ) (r : ℝ) (t : ι → ℝ) (C : ℝ≥0∞), C ≠ ⊤ ∧ 1 ≤ r ∧ (∀ i, SmoothChart I (l i)) ∧
        (∀ i, ∃ x₀, InChart I (l i) x₀) ∧ (∀ i, SmoothChart I (κ i)) ∧
          (∀ i, ∃ x₀, InChart I (κ i) x₀) ∧ (∀ i, t i ∈ Icc (0 : ℝ) 1) ∧
            ∀ a ∈ 𝒜, ∀ b ∈ ℬ, ∀ n : ℤ, Link μ a b n → ENNReal.ofReal |(n : ℝ)| ≤
              C * (1 + ∑ i, (dG (l i) (R i) a b + swingAt (κ i) r a (b (t i)))) := by
  obtain ⟨d, hd, hl⟩ := exists_net_chart (I := I) (M := M) hI one_pos
  choose l ρ hls hlx hlb _ using hl
  obtain ⟨δ', hδ', hκ⟩ := exists_net_chart (I := I) (M := M) hI (ε := d / 5) (by positivity)
  choose κ ρ' hκs hκx hκb hκε using hκ
  let δ := min δ' (d / 5)
  have hδ : 0 < δ := lt_min hδ' (by positivity)
  have hδd : δ ≤ d / 5 := min_le_right _ _
  -- the times
  obtain ⟨η₁, hη₁, eq₁⟩ := h𝒜.equi (d / 5) (by positivity)
  obtain ⟨η₂, hη₂, eq₂⟩ := hℬ.equi (d / 5) (by positivity)
  obtain ⟨K', hK'⟩ := exists_nat_one_div_lt (lt_min hη₁ hη₂)
  let K := K' + 2
  have hK : 0 < K := by omega
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  have hKη : (1 : ℝ) / K < min η₁ η₂ := lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity)
    (by simp only [K]; push_cast; linarith)) hK'
  have hstep : ∀ c : ℝ → M, (∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < min η₁ η₂ →
      dist (c s) (c t) < d / 5) → ∀ j : Fin K, ∀ s ∈ Icc (0 : ℝ) 1,
        dist (piece c (grid K j) (grid K (j + 1)) s) (c (grid K j)) < d / 5 := fun c hc j s hs => by
    have h1 := piece_mem (grid_lt hK j.2).le hs
    refine hc _ ⟨(grid_mem _).1.trans h1.1, h1.2.trans (grid_mem _).2⟩ _ (grid_mem _) ?_
    rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.2 h1.1)]
    have h2 := grid_step hK j.2
    linarith [h1.2]
  have st₁ := fun a (ha : a ∈ 𝒜) => hstep a fun s hs t ht h =>
    eq₁ a ha s hs t ht (h.trans_le (min_le_left _ _))
  have st₂ := fun b (hb : b ∈ ℬ) => hstep b fun s hs t ht h =>
    eq₂ b hb s hs t ht (h.trans_le (min_le_right _ _))
  -- the finite net
  obtain ⟨s, hsf, hs⟩ := Metric.totallyBounded_iff.1 (isCompact_univ (X := M)).totallyBounded δ hδ
  haveI := hsf.fintype
  have near : ∀ c : ℝ → M, (∀ j : Fin K, ∀ s ∈ Icc (0 : ℝ) 1,
      dist (piece c (grid K j) (grid K (j + 1)) s) (c (grid K j)) < d / 5) → ∀ σ : Fin K → s,
        (∀ j : Fin K, dist (c (grid K j)) (σ j) < δ) → NearNet d δ (fun j => (σ j : M)) c :=
    fun c hc σ hσ => ⟨hσ, fun j s hs => by
      have h1 := dist_triangle (piece c (grid K j) (grid K (j + 1)) s) (c (grid K j)) (σ j)
      have h2 := hc j s hs
      have h3 := hσ j
      rw [Metric.mem_ball]; linarith⟩
  have net : ∀ c : ℝ → M, (∀ j : Fin K, ∀ s ∈ Icc (0 : ℝ) 1,
      dist (piece c (grid K j) (grid K (j + 1)) s) (c (grid K j)) < d / 5) → c 1 = c 0 →
        ∀ σ : Fin K → s, NearNet d δ (fun j => (σ j : M)) c →
          Net I hK d δ (d / 5) (fun j => (σ j : M)) (fun j => l (σ j)) (fun j => κ (σ j))
            (fun j => ρ (σ j)) fun j => ρ' (σ j) := fun c hc hcl σ hσ =>
    { two := by omega
      pos := hδ
      le := hδd
      hl := fun j => hls _
      hκ := fun j => hκs _
      lx := fun j => hlx _
      κx := fun j => hκx _
      lb := fun j => hlb _
      κb := fun j => (Metric.ball_subset_ball (min_le_left _ _)).trans (hκb _)
      κs := fun j => hκε _
      adj := fun j => by
        have h1 := Metric.mem_ball.1 (hσ.at_grid (wrap K hK (j + 1)))
        rw [loop_wrap hK grid_zero (grid_self hK) hcl j.2, dist_comm] at h1
        have h2 := hc j 1 ⟨zero_le_one, le_rfl⟩
        rw [piece_one] at h2
        have h3 := Metric.mem_ball.1 (hσ.at_grid j)
        have h4 := dist_triangle4 (σ (wrap K hK (j + 1)) : M) (c (grid K (j + 1)))
          (c (grid K j)) (σ j)
        linarith }
  let r : ℝ := 1 + ∑ z : s, |ρ' z|
  have hr : 1 ≤ r := le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => abs_nonneg _)
  have hr' : ∀ z : s, ρ' z ≤ r := fun z => by
    have h1 := Finset.single_le_sum (f := fun z : s => |ρ' z|) (fun _ _ => abs_nonneg _)
      (Finset.mem_univ z)
    have h2 := le_abs_self (ρ' z)
    simp only [r]; dsimp only at h1; linarith
  have key : ∀ σ σ' : Fin K → s, ∃ (R : Fin K → ℝ) (C : ℝ≥0∞), C ≠ ⊤ ∧ (∀ j, ρ (σ j) < R j) ∧
      ∀ a ∈ 𝒜, NearNet d δ (fun j => (σ' j : M)) a → ∀ b ∈ ℬ, NearNet d δ (fun j => (σ j : M)) b →
        ∀ n : ℤ, Link μ a b n → ENNReal.ofReal |(n : ℝ)| ≤
          C * (1 + turning (fun j => l (σ j)) (fun j => κ (σ j)) R r a b) := fun σ σ' => by
    by_cases h : ∃ a ∈ 𝒜, ∃ b ∈ ℬ, NearNet d δ (fun j => (σ' j : M)) a ∧
        NearNet d δ (fun j => (σ j : M)) b
    · obtain ⟨a, ha, b, hb, na, nb⟩ := h
      exact (net b (st₂ b hb) (hℬ.loop b hb).closed σ nb).class_le hI hμ hν
        (net a (st₁ a ha) (h𝒜.loop a ha).closed σ' na) h𝒜 hℬ hr fun m => hr' _
    · exact ⟨fun j => ρ (σ j) + 1, 0, by simp, fun j => lt_add_one _, fun a ha na b hb nb =>
        absurd ⟨a, ha, b, hb, na, nb⟩ h⟩
  choose R C hC hR hle using key
  refine ⟨(Fin K → s) × (Fin K → s) × Fin K, inferInstance, fun i => l (i.1 i.2.2),
    fun i => κ (i.1 i.2.2), fun i => R i.1 i.2.1 i.2.2, r, fun i => grid K i.2.2,
      ∑ σ, ∑ σ', C σ σ', ENNReal.sum_ne_top.2 fun σ _ => ENNReal.sum_ne_top.2 fun σ' _ => hC σ σ',
        hr, fun i => hls _, fun i => hlx _, fun i => hκs _, fun i => hκx _, fun i => grid_mem _,
          fun a ha b hb n hn => ?_⟩
  have hcov : ∀ c : ℝ → M, ∃ σ : Fin K → s, ∀ j : Fin K, dist (c (grid K j)) (σ j) < δ :=
      fun c => by
    have h3 : ∀ j : Fin K, ∃ z : s, dist (c (grid K j)) z < δ := fun j => by
      obtain ⟨z, hz, h4⟩ := mem_iUnion₂.1 (hs (mem_univ (c (grid K j))))
      exact ⟨⟨z, hz⟩, h4⟩
    choose σ hσ using h3
    exact ⟨σ, hσ⟩
  obtain ⟨σ', hσ'⟩ := hcov a
  obtain ⟨σ, hσ⟩ := hcov b
  have na := near a (st₁ a ha) σ' hσ'
  have nb := near b (st₂ b hb) σ hσ
  refine (hle σ σ' a ha na b hb nb n hn).trans (mul_le_mul' ?_ (add_le_add le_rfl ?_))
  · exact (Finset.single_le_sum (f := fun σ' => C σ σ') (fun _ _ => zero_le _)
      (Finset.mem_univ σ')).trans (Finset.single_le_sum (f := fun σ => ∑ σ', C σ σ')
        (fun _ _ => zero_le _) (Finset.mem_univ σ))
  · let f : (Fin K → s) × (Fin K → s) × Fin K → ℝ≥0∞ := fun i =>
      dG (l (i.1 i.2.2)) (R i.1 i.2.1 i.2.2) a b + swingAt (κ (i.1 i.2.2)) r a (b (grid K i.2.2))
    have h1 : turning (fun j => l (σ j)) (fun j => κ (σ j)) (R σ σ') r a b ≤
        ∑ j, f (σ, σ', j) := by
      rw [turning, ← Finset.sum_add_distrib]
      refine Finset.sum_le_sum fun j _ => add_le_add ?_ ?_
      · refine absGauss_piece_le a b (grid_mem _).1 (grid_lt hK j.2) (grid_mem _).2 fun t ht => ?_
        have h2 := hlb _ (nb.step j t ht)
        exact ⟨h2.1, lt_of_le_of_lt h2.2 (hR σ σ' j)⟩
      · have h2 := hκb _ (Metric.ball_subset_ball (min_le_left _ _) (nb.at_grid j))
        have h3 : b (grid K j) ∈ chartCBall (κ (σ j)) r := ⟨h2.1, le_trans h2.2 (hr' _)⟩
        exact (indicator_of_mem h3 fun p => swing (κ (σ j)) r a (κ (σ j) p)).ge
    refine h1.trans ?_
    change _ ≤ ∑ i, f i
    rw [Fintype.sum_prod_type]
    refine le_trans ?_ (Finset.single_le_sum (f := fun σ => ∑ y : (Fin K → s) × Fin K, f (σ, y))
      (fun _ _ => zero_le _) (Finset.mem_univ σ))
    beta_reduce
    rw [Fintype.sum_prod_type]
    exact Finset.single_le_sum (f := fun σ' => ∑ j, f (σ, σ', j)) (fun _ _ => zero_le _)
      (Finset.mem_univ σ')

end

end MathlibExt.KhesinClosed
