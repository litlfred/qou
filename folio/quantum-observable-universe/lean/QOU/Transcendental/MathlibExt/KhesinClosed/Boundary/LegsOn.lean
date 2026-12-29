import QOU.Transcendental.MathlibExt.KhesinClosed.Legs
import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.PiecewiseC1Const

/-!
# Paths into an open set from the points near a compact set

The compact-set version of `exists_legs`, with no compactness of `M`. Finitely many balls with
compact closures cover a compact set `K`; their union is a measurable set `N ⊇ K`. From each point
of `N` there is a path into `W`, and every point outside `N` stays put. The family is spread out
for the measure `ν` restricted to `N` (`Fam2 I (ν.restrict N) ν`): only the starting points in `N`
matter, and where the paths go is bounded by the full measure `ν`. This is the path input of the
boundary case, applied on the interior submanifold (bean qou-uw6b).

Archimedean step: T1 exists_legs_on a compact set has a finite cover by balls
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

/-- A gauge vanishes on the zero vector. -/
lemma IsGauge.zero {ℓ : Gauge I M} (h : IsGauge ℓ) (x : M) : ℓ x 0 = 0 := by
  have := h.smul x 0 0
  simpa using this

/-- **Paths into an open set from the points near a compact set.** -/
theorem exists_legs_on [PreconnectedSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {W : Set M} (hW : IsOpen W)
    (hne : W.Nonempty) {K : Set M} (hK : IsCompact K) :
    ∃ (N : Set M) (ρ : M → ℝ → M), MeasurableSet N ∧ K ⊆ N ∧ (∀ x, ρ x 0 = x) ∧
      (∀ x ∈ N, ρ x 1 ∈ W) ∧ (∀ x t, ρ x t = ρ x (cut t)) ∧
      (∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A →
        ν.restrict N {x | ρ x t ∈ A} ≤ C * ν A) ∧
      ∀ m, Fam2 I (ν.restrict N) ν m fun (_ : P) x => ρ x := by
  haveI : LocallyCompactSpace M := Manifold.locallyCompact_of_finiteDimensional I
  choose V hV hxV σ hσ using fun x => exists_moves hμ hν hI hW hne x
  -- closed balls inside `V x` and inside a compact neighbourhood
  have hB : ∀ x, ∃ r > 0, Metric.closedBall x r ⊆ V x ∧ IsCompact (Metric.closedBall x r) := by
    intro x
    obtain ⟨L, hLc, hL⟩ := exists_compact_mem_nhds x
    obtain ⟨r, hr, hrs⟩ := Metric.nhds_basis_closedBall.mem_iff.1
      (inter_mem ((hV x).mem_nhds (hxV x)) hL)
    exact ⟨r, hr, fun y hy => (hrs hy).1,
      hLc.of_isClosed_subset Metric.isClosed_closedBall fun y hy => (hrs hy).2⟩
  choose r hr hrV hrc using hB
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun x => Metric.ball x (r x))
    (fun x => Metric.isOpen_ball) fun x _ => mem_iUnion.2 ⟨x, Metric.mem_ball_self (hr x)⟩
  let e := s.equivFin
  let n := s.card
  let c : ℕ → M := fun i => if h : i < n then (e.symm ⟨i, h⟩ : s) else hne.some
  let N : Set M := ⋃ i ∈ Finset.range n, Metric.closedBall (c i) (r (c i))
  have hNm : MeasurableSet N :=
    Finset.measurableSet_biUnion _ fun i _ => Metric.isClosed_closedBall.measurableSet
  have hKN : K ⊆ N := fun x hx => by
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hs hx)
    refine mem_iUnion₂.2 ⟨e ⟨y, hy⟩, Finset.mem_range.2 (e ⟨y, hy⟩).2, ?_⟩
    have h1 : c (e ⟨y, hy⟩) = y := by
      simp only [c]
      rw [dif_pos (e ⟨y, hy⟩).2]
      simp
    rw [h1]; exact Metric.ball_subset_closedBall hxy
  let B : ℕ → Set M := fun i => if i < n then Metric.closedBall (c i) (r (c i)) else Nᶜ
  have hBm : ∀ i, MeasurableSet (B i) := fun i => by
    by_cases h : i < n
    · simp only [B, if_pos h]; exact Metric.isClosed_closedBall.measurableSet
    · simp only [B, if_neg h]; exact hNm.compl
  have hcov : ∀ x : M, ∃ i, i < n + 1 ∧ x ∈ B i := fun x => by
    by_cases hx : x ∈ N
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 hx
      have hi' : i < n := Finset.mem_range.1 hi
      exact ⟨i, by omega, by simp only [B, if_pos hi']; exact hxi⟩
    · exact ⟨n, by omega, by simp only [B, lt_irrefl, if_false]; exact hx⟩
  obtain ⟨j, hj, hjn⟩ := exists_index hBm hcov
  have hjN : ∀ x ∈ N, j x < n ∧ x ∈ Metric.closedBall (c (j x)) (r (c (j x))) := fun x hx => by
    obtain ⟨h1, h2⟩ := hjn x
    by_cases h : j x < n
    · simp only [B, if_pos h] at h2; exact ⟨h, h2⟩
    · simp only [B, if_neg h] at h2; exact (h2 hx).elim
  have hjV : ∀ x ∈ N, x ∈ V (c (j x)) := fun x hx => hrV _ (hjN x hx).2
  classical
  let ρ : M → ℝ → M := fun x t => if x ∈ N then σ (c (j x)) (cut t) x else x
  have hρN : ∀ x ∈ N, ∀ t ∈ Icc (0 : ℝ) 1, ρ x t = σ (c (j x)) t x := fun x hx t ht => by
    simp only [ρ, if_pos hx, cut_eq ht]
  have hρo : ∀ x ∉ N, ∀ t, ρ x t = x := fun x hx t => by simp only [ρ, if_neg hx]
  have hsp : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A →
      ν.restrict N {x | ρ x t ∈ A} ≤ C * ν A := by
    choose C hC h1 using fun x => (hσ x).spread
    refine ⟨∑ i ∈ Finset.range n, C (c i), ENNReal.sum_ne_top.2 fun i _ => hC _,
      fun t ht A hA => ?_⟩
    calc ν.restrict N {x | ρ x t ∈ A} ≤ ν ({x | ρ x t ∈ A} ∩ N) := (Measure.restrict_apply' hNm).le
      _ ≤ ν (⋃ i ∈ Finset.range n, V (c i) ∩ σ (c i) t ⁻¹' A) := by
          refine measure_mono fun x hx => mem_iUnion₂.2
            ⟨j x, Finset.mem_range.2 (hjN x hx.2).1, hjV x hx.2, ?_⟩
          rw [mem_preimage, ← hρN x hx.2 t ht]; exact hx.1
      _ ≤ ∑ i ∈ Finset.range n, ν (V (c i) ∩ σ (c i) t ⁻¹' A) := measure_biUnion_finset_le _ _
      _ ≤ ∑ i ∈ Finset.range n, C (c i) * ν A := Finset.sum_le_sum fun i _ => h1 _ t ht A hA
      _ = _ := (Finset.sum_mul _ _ _).symm
  refine ⟨N, ρ, hNm, hKN, fun x => ?_, fun x hx => ?_, fun x t => ?_, hsp, fun m => ?_⟩
  · by_cases hx : x ∈ N
    · rw [hρN x hx 0 ⟨le_rfl, zero_le_one⟩]; exact (hσ _).zero x (hjV x hx)
    · exact hρo x hx 0
  · rw [hρN x hx 1 ⟨zero_le_one, le_rfl⟩]; exact (hσ _).mem x (hjV x hx)
  · by_cases hx : x ∈ N
    · simp only [ρ, if_pos hx, cut_eq (cut_mem t)]
    · rw [hρo x hx, hρo x hx]
  refine ⟨fun _ x => ?_, fun _ t ht => ?_, fun U _ => ?_, fun _ b hb _ => ?_, fun ℓ hℓ => ?_,
    fun ε hε => ?_⟩
  · by_cases hx : x ∈ N
    · exact PiecewiseC1_congr ((hσ _).path x (hjV x hx)) (hρN x hx)
    · exact PiecewiseC1_congr (piecewiseC1_const x) fun t _ => hρo x hx t
  · -- measurability: glue over the indices, with the identity off `N`
    let F : ℕ → M → M := fun i x => if i < n then σ (c i) (cut t) x else x
    let S : ℕ → Set M := fun i => if i < n then V (c i) ∩ N else Nᶜ
    have hSm : ∀ i, MeasurableSet (S i) := fun i => by
      by_cases h : i < n
      · simp only [S, if_pos h]; exact (hV _).measurableSet.inter hNm
      · simp only [S, if_neg h]; exact hNm.compl
    have hjS : ∀ x, x ∈ S (j x) := fun x => by
      by_cases hx : x ∈ N
      · simp only [S, if_pos (hjN x hx).1]; exact ⟨hjV x hx, hx⟩
      · have h : ¬ j x < n := fun h => by
          have h2 := (hjn x).2
          simp only [B, if_pos h] at h2
          exact hx (mem_iUnion₂.2 ⟨j x, Finset.mem_range.2 h, h2⟩)
        simp only [S, if_neg h]; exact hx
    have hFS : ∀ i, Measurable ((S i).restrict (F i)) := fun i => by
      by_cases h : i < n
      · have h1 : ContinuousOn (σ (c i) (cut t)) (V (c i)) :=
          (hσ _).cont.comp (f := fun x : M => (cut t, x)) (by fun_prop) fun x hx =>
            ⟨cut_mem t, hx⟩
        have h2 : ContinuousOn (F i) (S i) := by
          simp only [F, S, if_pos h]; exact h1.mono inter_subset_left
        exact h2.restrict.measurable
      · have h2 : ContinuousOn (F i) (S i) := by
          simp only [F, if_neg h]; exact continuousOn_id
        exact h2.restrict.measurable
    have h3 := measurable_glue hj hSm hjS hFS
    have he : (fun x => ρ x t) = fun x => F (j x) x := funext fun x => by
      by_cases hx : x ∈ N
      · simp only [F, ρ, if_pos hx, if_pos (hjN x hx).1]
      · have h : ¬ j x < n := fun h => by
          have h2 := (hjn x).2
          simp only [B, if_pos h] at h2
          exact hx (mem_iUnion₂.2 ⟨j x, Finset.mem_range.2 h, h2⟩)
        simp only [F, ρ, if_neg hx, if_neg h]
    rw [he]; exact h3
  · obtain ⟨C, hC, h1⟩ := hsp
    exact ⟨C, hC, fun _ t ht => Or.inr (h1 t ht)⟩
  · have h1 : ∀ᵐ x ∂ν, ∀ i : ℕ, ¬ (x ∈ V (c i) ∧ ∃ s ∈ Icc (0 : ℝ) 1, ∃ t ∈ Icc (0 : ℝ) 1,
        σ (c i) s x = b t) := ae_all_iff.2 fun i => measure_eq_zero_iff_ae_notMem.1
          ((hσ (c i)).misses b 1 hb)
    rw [ae_restrict_iff' hNm]
    filter_upwards [h1] with x hx hxN s hs t ht h2
    exact hx (j x) ⟨hjV x hxN, s, hs, t, ht, by rw [← hρN x hxN s hs]; exact h2⟩
  · choose C hC h1 using fun x => (hσ x).speed ℓ hℓ
    refine ⟨∑ i ∈ Finset.range n, C (c i), Finset.sum_nonneg fun i _ => hC _, fun _ x => ?_⟩
    by_cases hx : x ∈ N
    · have h2 := speed_congr ℓ (h1 _ x (hjV x hx)) (hρN x hx)
      filter_upwards [h2] with t h3 ht
      exact (h3 ht).trans (Finset.single_le_sum (f := fun i => C (c i)) (fun i _ => hC _)
        (Finset.mem_range.2 (hjN x hx).1))
    · have hc : ρ x = fun _ => x := funext (hρo x hx)
      refine Eventually.of_forall fun t _ => ?_
      rw [hc]
      have h0 : vel (I := I) (fun _ : ℝ => x) t = 0 := by
        simp only [vel, mfderiv_const]; rfl
      rw [h0, hℓ.zero]
      exact Finset.sum_nonneg fun i _ => hC _
  · have h1 : ∀ i, ∃ δ > 0, ∀ p ∈ Icc (0 : ℝ) 1 ×ˢ Metric.closedBall (c i) (r (c i)),
        ∀ q ∈ Icc (0 : ℝ) 1 ×ˢ Metric.closedBall (c i) (r (c i)), dist p q < δ →
          dist (σ (c i) p.1 p.2) (σ (c i) q.1 q.2) < ε := fun i =>
      Metric.uniformContinuousOn_iff.1 ((isCompact_Icc.prod
        (hrc (c i))).uniformContinuousOn_of_continuous
          ((hσ (c i)).cont.mono (prod_mono_right (hrV _)))) ε hε
    choose δ hδ h2 using h1
    obtain ⟨d, hd, h3⟩ := exists_min_pos n hδ
    refine ⟨d, hd, fun _ x s hs t ht hst => ?_⟩
    by_cases hx : x ∈ N
    · rw [hρN x hx s hs, hρN x hx t ht]
      refine h2 (j x) (s, x) ⟨hs, (hjN x hx).2⟩ (t, x) ⟨ht, (hjN x hx).2⟩ ?_
      rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg]
      exact hst.trans_le (h3 _ (hjN x hx).1)
    · rw [hρo x hx, hρo x hx, dist_self]; exact hε

end

end MathlibExt.KhesinClosed
