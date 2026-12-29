import QOU.Transcendental.MathlibExt.KhesinClosed.Legs.SpeedCongr
import MathlibExt.CurvePieces.Times

/-!
# Paths from all points into an open set

There are paths from all points of the manifold into a given open set, chosen measurably, that are
spread out over the manifold (`exists_legs`). They are glued from finitely many systems of paths
(`exists_moves`).

Archimedean step: T1 exists_legs compact space has a finite cover by balls
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} {P : Type*}

/-- **Paths from all points into an open set**, spread out over the manifold. -/
theorem exists_legs [PreconnectedSpace M] [CompactSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {W : Set M} (hW : IsOpen W)
    (hne : W.Nonempty) : ∃ ρ : M → ℝ → M, (∀ x, ρ x 0 = x) ∧ (∀ x, ρ x 1 ∈ W) ∧
      (∀ x t, ρ x t = ρ x (cut t)) ∧
      (∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A →
        ν {x | ρ x t ∈ A} ≤ C * ν A) ∧
      ∀ m, Fam I ν m fun (_ : P) x => ρ x := by
  choose V hV hxV σ hσ using fun x => exists_moves hμ hν hI hW hne x
  -- smaller closed neighbourhoods
  have hB : ∀ x, ∃ r > 0, Metric.closedBall x r ⊆ V x := fun x =>
    Metric.nhds_basis_closedBall.mem_iff.1 ((hV x).mem_nhds (hxV x))
  choose r hr hrV using hB
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x => Metric.ball x (r x))
    (fun x => Metric.isOpen_ball) fun x _ => mem_iUnion.2 ⟨x, Metric.mem_ball_self (hr x)⟩
  let e := s.equivFin
  let n := s.card
  let c : ℕ → M := fun i => if h : i < n then (e.symm ⟨i, h⟩ : s) else hne.some
  have hcov : ∀ x : M, ∃ i, i < n ∧ x ∈ Metric.closedBall (c i) (r (c i)) := fun x => by
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hs (mem_univ x))
    refine ⟨e ⟨y, hy⟩, (e ⟨y, hy⟩).2, ?_⟩
    have h1 : c (e ⟨y, hy⟩) = y := by
      simp only [c]
      rw [dif_pos (e ⟨y, hy⟩).2]
      simp
    rw [h1]; exact Metric.ball_subset_closedBall hxy
  obtain ⟨j, hj, hjn⟩ := exists_index (fun i => Metric.isClosed_closedBall.measurableSet) hcov
  have hjV : ∀ x, x ∈ V (c (j x)) := fun x => hrV _ (hjn x).2
  let ρ : M → ℝ → M := fun x t => σ (c (j x)) (cut t) x
  have hρ : ∀ x, ∀ t ∈ Icc (0 : ℝ) 1, ρ x t = σ (c (j x)) t x := fun x t ht => by
    simp only [ρ, cut_eq ht]
  have hsp : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A →
      ν {x | ρ x t ∈ A} ≤ C * ν A := by
    choose C hC h1 using fun x => (hσ x).spread
    refine ⟨∑ i ∈ Finset.range n, C (c i), ENNReal.sum_ne_top.2 fun i _ => hC _,
      fun t ht A hA => ?_⟩
    calc ν {x | ρ x t ∈ A} ≤ ν (⋃ i ∈ Finset.range n, V (c i) ∩ σ (c i) t ⁻¹' A) := by
          refine measure_mono fun x hx =>
              mem_iUnion₂.2 ⟨j x, Finset.mem_range.2 (hjn x).1, hjV x, ?_⟩
          rw [mem_preimage, ← hρ x t ht]; exact hx
      _ ≤ ∑ i ∈ Finset.range n, ν (V (c i) ∩ σ (c i) t ⁻¹' A) := measure_biUnion_finset_le _ _
      _ ≤ ∑ i ∈ Finset.range n, C (c i) * ν A := Finset.sum_le_sum fun i _ => h1 _ t ht A hA
      _ = _ := (Finset.sum_mul _ _ _).symm
  refine ⟨ρ, fun x => ?_, fun x => ?_, fun x t => ?_, hsp, fun m => ?_⟩
  · rw [hρ x 0 ⟨le_rfl, zero_le_one⟩]; exact (hσ _).zero x (hjV x)
  · rw [hρ x 1 ⟨zero_le_one, le_rfl⟩]; exact (hσ _).mem x (hjV x)
  · simp only [ρ, cut_eq (cut_mem t)]
  refine ⟨fun _ x => PiecewiseC1_congr ((hσ _).path x (hjV x)) (hρ x), fun _ t ht => ?_,
    fun U _ => ?_, fun _ b hb _ => ?_, fun ℓ hℓ => ?_, fun ε hε => ?_⟩
  · refine measurable_glue hj (F := fun i x => σ (c i) (cut t) x) (S := fun i => V (c i))
      (fun i => (hV _).measurableSet) hjV fun i => ?_
    have h1 : ContinuousOn (σ (c i) (cut t)) (V (c i)) :=
      (hσ _).cont.comp (f := fun x : M => (cut t, x)) (by fun_prop) fun x hx => ⟨cut_mem t, hx⟩
    exact h1.restrict.measurable
  · obtain ⟨C, hC, h1⟩ := hsp
    exact ⟨C, hC, fun _ t ht => Or.inr (h1 t ht)⟩
  · have h1 : ∀ᵐ x ∂ν, ∀ i : ℕ, ¬ (x ∈ V (c i) ∧ ∃ s ∈ Icc (0 : ℝ) 1, ∃ t ∈ Icc (0 : ℝ) 1,
        σ (c i) s x = b t) := ae_all_iff.2 fun i => measure_eq_zero_iff_ae_notMem.1
          ((hσ (c i)).misses b 1 hb)
    filter_upwards [h1] with x hx s hs t ht h2
    exact hx (j x) ⟨hjV x, s, hs, t, ht, by rw [← hρ x s hs]; exact h2⟩
  · choose C hC h1 using fun x => (hσ x).speed ℓ hℓ
    refine ⟨∑ i ∈ Finset.range n, C (c i), Finset.sum_nonneg fun i _ => hC _, fun _ x => ?_⟩
    have h2 := speed_congr ℓ (h1 _ x (hjV x)) (hρ x)
    filter_upwards [h2] with t h3 ht
    exact (h3 ht).trans (Finset.single_le_sum (f := fun i => C (c i)) (fun i _ => hC _)
      (Finset.mem_range.2 (hjn x).1))
  · have h1 : ∀ i, ∃ δ > 0, ∀ p ∈ Icc (0 : ℝ) 1 ×ˢ Metric.closedBall (c i) (r (c i)),
        ∀ q ∈ Icc (0 : ℝ) 1 ×ˢ Metric.closedBall (c i) (r (c i)), dist p q < δ →
          dist (σ (c i) p.1 p.2) (σ (c i) q.1 q.2) < ε := fun i =>
      Metric.uniformContinuousOn_iff.1 ((isCompact_Icc.prod
        Metric.isClosed_closedBall.isCompact).uniformContinuousOn_of_continuous
          ((hσ (c i)).cont.mono (prod_mono_right (hrV _)))) ε hε
    choose δ hδ h2 using h1
    obtain ⟨d, hd, h3⟩ := exists_min_pos n hδ
    refine ⟨d, hd, fun _ x s hs t ht hst => ?_⟩
    rw [hρ x s hs, hρ x t ht]
    refine h2 (j x) (s, x) ⟨hs, (hjn x).2⟩ (t, x) ⟨ht, (hjn x).2⟩ ?_
    rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg]
    exact hst.trans_le (h3 _ (hjn x).1)

end

end MathlibExt.KhesinClosed
