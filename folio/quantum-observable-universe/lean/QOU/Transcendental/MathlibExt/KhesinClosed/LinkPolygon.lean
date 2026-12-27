import QOU.Transcendental.MathlibExt.KhesinClosed.PolygonMeans
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSymmetry

/-!
# Linking numbers with random polygons

Let `𝒜` be a set of loops with bounded speeds. For the loops of `𝒜` near a net there are, with a
probability that is bounded below, polygons for which the linking number is bounded
(`Net.pol_link`). So the linking number of a loop `a` in `𝒜` with a loop `b` of bounded speed is
bounded by the absolute Gauss integrals of `a` and the pieces of `b`, and by the swing of `a` around
finitely many points of `b` (`Net.class_le`).

Archimedean step: T1 Markov's inequality
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

variable (I) in
/-- A set of loops with bounded speeds. -/
structure Loops (𝒜 : Set (ℝ → M)) : Prop where
  loop : ∀ a ∈ 𝒜, IsLoop I a
  speed : ∀ ℓ : Gauge I M, IsGauge ℓ → ∃ C : ℝ, 0 ≤ C ∧ ∀ a ∈ 𝒜, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
    ℓ (a t) (vel a t) ≤ C
  equi : ∀ ε > 0, ∃ δ > 0, ∀ a ∈ 𝒜, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
    dist (a s) (a t) < ε

omit [ChartedSpace H M] in
lemma absGauss_congr_right {k : OpenPartialHomeomorph M R3} {R : ℝ} {a e e' : ℝ → M}
    (h : ∀ t ∈ Icc (0 : ℝ) 1, e t = e' t) : absGauss k R a e = absGauss k R a e' := by
  have h1 : ∀ x v, gaussL k e x v = gaussL k e' x v := fun x v => lineL_congr h
  simp only [absGauss, h1]

/-- The speeds of the pieces of the loops in the charts of a net. -/
lemma Loops.piece_speed [CompactSpace M] {𝒜 : Set (ℝ → M)} (h : Loops I 𝒜) {K : ℕ} (hK : 0 < K)
    {d δ ε : ℝ} {x : Fin K → M} {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ}
    (N : Net I hK d δ ε x l κ ρ ρ') : ∃ A : Fin K → ℝ, (∀ j, 0 ≤ A j) ∧ ∀ a ∈ 𝒜, NearNet d δ x a →
      ∀ j : Fin K, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
        nrm (deriv (fun t => l j (piece a (grid K j) (grid K (j + 1)) t)) t) ≤ A j := by
  choose A hA h1 using fun j => h.speed _ (isGauge_chart (N.hl j) (ρ j))
  refine ⟨A, hA, fun a ha hn j => ?_⟩
  have h2 := speed_piece (isGauge_chart (N.hl j) (ρ j)) (h.loop a ha).piecewise (hA j) (h1 j a ha)
    (grid_mem j).1 (grid_lt hK j.2) (grid_mem (j + 1)).2
  filter_upwards [chart_speed (N.hl j) (piecewiseC1_piece (h.loop a ha).piecewise (grid_mem j).1
    (grid_lt hK j.2) (grid_mem (j + 1)).2) h2] with t h3 ht
  have h4 := N.lb j (hn.step j t ht)
  exact h3 ht h4.1 h4.2

namespace Net

variable [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] [MeasurableSpace M]
  [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')
  {K' : ℕ} {hK' : 0 < K'} {d' δ' ε' : ℝ} {x' : Fin K' → M}
  {l' κ' : Fin K' → OpenPartialHomeomorph M R3} {r r' : Fin K' → ℝ}
  (N' : Net I hK' d' δ' ε' x' l' κ' r r')

include hI hμ hν N N'

omit [SimplyConnectedSpace M] [CompactSpace M] in
/-- The ladder between two loops, in the mean over the random polygons. -/
lemma mean_ladder (A R : Fin K' → ℝ) (hR : ∀ j, r j < R j) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a a₀ : ℝ → M,
    PiecewiseC1 I a 1 → PiecewiseC1 I a₀ 1 → NearNet d' δ' x' a → NearNet d' δ' x' a₀ →
      (∀ j : Fin K', ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
        nrm (deriv (fun t => l' j (piece a (grid K' j) (grid K' (j + 1)) t)) t) ≤ A j) →
      (∀ j : Fin K', ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
        nrm (deriv (fun t => l' j (piece a₀ (grid K' j) (grid K' (j + 1)) t)) t) ≤ A j) →
      ∃ F : (Fin K → M) → ℝ≥0∞, Measurable F ∧ ∫⁻ v, F v ∂(ranV ν x δ) ≤ C ∧
        ∀ v, (∀ j, v j ∈ Metric.ball (x j) δ) →
          ladG hK' l' κ' R (pol hK l ρ v) a a₀ ≤ F v := by
  obtain ⟨E, hE, hsp⟩ := N'.exists_rung_speed
  choose C hC h using fun j => N.mean_pol hI hμ hν (N'.hl j) (R j) (max (A j) (E j))
  refine ⟨∑ j, 4 * (C j + C j + C j + C j), ENNReal.sum_ne_top.2 fun j _ => by
    have := hC j; finiteness, fun a a₀ ha ha₀ na na₀ sa sa₀ => ?_⟩
  have hsub : ∀ j, chartCBall (l' j) (r j) ⊆ chartCBall (l' j) (R j) := fun j y hy =>
    ⟨hy.1, le_trans hy.2 (hR j).le⟩
  have r1 : ∀ j t, rungP κ' a a₀ j t ∈ chartCBall (l' j) (r j) := fun j t =>
    N'.lb j (Metric.ball_subset_ball (N'.εd j) (N'.rung_mem a a₀ j t))
  have r2 : ∀ j : Fin K', ∀ t, rungP κ' a a₀ (wrap K' hK' (j + 1)) t ∈ chartCBall (l' j) (r j) :=
    fun j t => N'.lb j (Metric.ball_subset_ball' (by linarith [N'.adj j])
      (N'.rung_mem a a₀ (wrap K' hK' (j + 1)) t))
  have c1 : ∀ m, nrm (κ' m (a (grid K' m))) ≤ r' m := fun m => (N'.κb m (na.at_grid m)).2
  have c2 : ∀ m, nrm (κ' m (a₀ (grid K' m))) ≤ r' m := fun m => (N'.κb m (na₀.at_grid m)).2
  have cp : ∀ {b : ℝ → M}, PiecewiseC1 I b 1 → ∀ j : Fin K',
      ContinuousOn (piece b (grid K' j) (grid K' (j + 1))) (Icc 0 1) := fun hb j =>
    continuousOn_of_piecewise (piecewiseC1_piece hb (grid_mem j).1 (grid_lt hK' j.2)
      (grid_mem (j + 1)).2)
  have cr : ∀ m, ContinuousOn (rungP κ' a a₀ m) (Icc 0 1) := fun m =>
    continuousOn_of_piecewise (piecewiseC1_cseg (N'.hκ m) _ _)
  choose F₁ m₁ i₁ b₁ using fun j => h j _ (cp ha j) (fun t ht => hsub j (N'.lb j (na.step j t ht)))
    ((sa j).mono fun t h1 ht => (h1 ht).trans (le_max_left _ _))
  choose F₂ m₂ i₂ b₂ using fun j => h j _ (cr (wrap K' hK' (j + 1))) (fun t _ => hsub j (r2 j t))
    ((hsp j (wrap K' hK' (j + 1)) _ _ (c1 _) (c2 _)).mono fun t h1 ht =>
      (h1 ht (r2 j t)).trans (le_max_right _ _))
  choose F₃ m₃ i₃ b₃ using fun j => h j _ (cp ha₀ j)
    (fun t ht => hsub j (N'.lb j (na₀.step j t ht)))
      ((sa₀ j).mono fun t h1 ht => (h1 ht).trans (le_max_left _ _))
  choose F₄ m₄ i₄ b₄ using fun j => h j _ (cr j) (fun t _ => hsub j (r1 j t))
    ((hsp j j _ _ (c1 _) (c2 _)).mono fun t h1 ht =>
      (h1 ht (r1 j t)).trans (le_max_right _ _))
  have hm : ∀ j, Measurable fun v => F₁ j v + F₂ j v + F₃ j v + F₄ j v := fun j =>
    (((m₁ j).add (m₂ j)).add (m₃ j)).add (m₄ j)
  refine ⟨fun v => ∑ j, 4 * (F₁ j v + F₂ j v + F₃ j v + F₄ j v),
    Finset.measurable_sum _ fun j _ => (hm j).const_mul _, ?_, fun v hv =>
      Finset.sum_le_sum fun j _ => mul_le_mul_left' (add_le_add (add_le_add (add_le_add
        (b₁ j v hv) (b₂ j v hv)) (b₃ j v hv)) (b₄ j v hv)) _⟩
  rw [lintegral_finset_sum _ fun j _ => (hm j).const_mul _]
  refine Finset.sum_le_sum fun j _ => ?_
  rw [lintegral_const_mul _ (hm j), lintegral_add_right _ (m₄ j), lintegral_add_right _ (m₃ j),
    lintegral_add_right _ (m₂ j)]
  exact mul_le_mul_left' (add_le_add (add_le_add (add_le_add (i₁ j) (i₂ j)) (i₃ j)) (i₄ j)) _

/-- **Many polygons have a bounded linking number** with the loops near a net. -/
theorem pol_link {𝒜 : Set (ℝ → M)} (h𝒜 : Loops I 𝒜) : ∃ C g : ℝ≥0∞, C ≠ ⊤ ∧ g ≠ 0 ∧ g ≠ ⊤ ∧
    ∀ a ∈ 𝒜, NearNet d' δ' x' a → ∃ G : Set (Fin K → M), g ≤ ranV ν x δ G ∧ ∀ v ∈ G,
      ∀ n : ℤ, Link μ (pol hK l ρ v) a n → ENNReal.ofReal |(n : ℝ)| ≤ C := by
  haveI := N.prob hI hμ hν
  haveI : IsProbabilityMeasure (ranV ν x δ) := by unfold ranV; infer_instance
  by_cases h0 : ∃ a₀ ∈ 𝒜, NearNet d' δ' x' a₀
  swap
  · exact ⟨0, 1, by simp, by simp, by simp, fun a ha hn => absurd ⟨a, ha, hn⟩ h0⟩
  obtain ⟨a₀, ha₀, na₀⟩ := h0
  obtain ⟨A, hA, hsp⟩ := h𝒜.piece_speed hK' N'
  obtain ⟨R, hR, hlad⟩ := N'.ladder_bound hI hμ A hA
  obtain ⟨C₁, hC₁, hmean⟩ := N.mean_ladder hI hμ hν N' A R hR
  have la₀ := h𝒜.loop a₀ ha₀
  -- the polygons with a bounded linking number with `a₀`
  let S : ℕ → Set (Fin K → M) := fun m =>
    {v | ∀ n : ℤ, Link μ (pol hK l ρ v) a₀ n → |(n : ℝ)| ≤ m}
  have hS : ⋃ m, S m = univ := eq_univ_of_forall fun v => by
    by_cases h1 : ∃ n : ℤ, Link μ (pol hK l ρ v) a₀ n
    · obtain ⟨n, hn⟩ := h1
      refine mem_iUnion.2 ⟨n.natAbs, fun n' hn' => ?_⟩
      rw [Link.unique hI hμ la₀ hn' hn, Nat.cast_natAbs, Int.cast_abs]
    · exact mem_iUnion.2 ⟨0, fun n hn => absurd ⟨n, hn⟩ h1⟩
  obtain ⟨m, hm⟩ : ∃ m, ranV ν x δ (S m) ≠ 0 := by
    by_contra h1
    push Not at h1
    have h2 := measure_iUnion_null h1
    rw [hS, measure_univ] at h2
    exact one_ne_zero h2
  set g := ranV ν x δ (S m) with hg
  have hg1 : g ≠ ⊤ := measure_ne_top _ _
  refine ⟨m + 2 * (C₁ + 1) / g, g / 2, by
    have := ENNReal.div_ne_top (x := 2 * (C₁ + 1)) (by finiteness) hm; finiteness,
    (ENNReal.div_pos hm (by norm_num)).ne', ENNReal.div_ne_top hg1 (by norm_num),
      fun a ha na => ?_⟩
  have la := h𝒜.loop a ha
  obtain ⟨F, hF, hFi, hFb⟩ := hmean a a₀ la.piecewise la₀.piecewise na na₀ (hsp a ha na)
    (hsp a₀ ha₀ na₀)
  have hae : ∀ᵐ v ∂(ranV ν x δ), (∀ j, v j ∈ Metric.ball (x j) δ) ∧
      (∀ j, Apart a (edgeP hK l ρ v j)) ∧ (∀ j, Apart a₀ (edgeP hK l ρ v j)) ∧
        ∀ i j, Apart (rungP κ' a a₀ i) (edgeP hK l ρ v j) := by
    filter_upwards [N.ae_good hI hμ hν, N.ae_edges_miss hI hμ hν la.piecewise,
      N.ae_edges_miss hI hμ hν la₀.piecewise, ae_all_iff.2 fun i =>
        N.ae_edges_miss hI hμ hν (piecewiseC1_cseg (N'.hκ i) (κ' i (a (grid K' i)))
          (κ' i (a₀ (grid K' i))))] with v h1 h2 h3 h4 using ⟨h1, h2, h3, h4⟩
  refine ⟨_, half_le_good hm hg1 hg.le hF hC₁ hFi hae, fun v hv n hn => ?_⟩
  obtain ⟨hvS, ⟨h1, h2, h3, h4⟩, h5⟩ := hv
  have lp := N.isLoop_pol h1
  obtain ⟨n', hn'⟩ := exists_link hI hμ lp la₀ (N.pol_apart h1 h3).symm
  refine (hlad _ a a₀ lp la la₀ na.at_grid na₀.at_grid (fun j t ht => N'.lb j (na.step j t ht))
    (fun j t ht => N'.lb j (na₀.step j t ht)) (hsp a ha na) (hsp a₀ ha₀ na₀)
      (N.pol_apart h1 h2).symm (N.pol_apart h1 h3).symm (fun i => (N.pol_apart h1 (h4 i)).symm)
        n n' hn hn').trans (add_le_add ?_ ((hFb v h1).trans h5))
  rw [← ENNReal.ofReal_natCast]
  exact ENNReal.ofReal_le_ofReal (hvS n' hn')

end Net

end

end MathlibExt.KhesinClosed
