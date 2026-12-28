import QOU.Transcendental.MathlibExt.KhesinClosed.LinkPolygon.LoopsPieceSpeed

/-!
# Linking numbers with random polygons: `mean_ladder`

One step towards `pol_link`; see `LinkPolygon.lean`.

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

end Net

end

end MathlibExt.KhesinClosed
