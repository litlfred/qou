import QOU.Transcendental.MathlibExt.KhesinClosed.LinkPolygon

/-!
# A bound for the linking number of loops near two nets: `Net.mean_ladder_pol`

One step towards `Net.class_le`; see `ClassLe.lean`.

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

end

end MathlibExt.KhesinClosed
