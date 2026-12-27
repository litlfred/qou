import QOU.Transcendental.MathlibExt.KhesinClosed.Cones

/-!
# Paths from all points into an open set

There are paths from all points of the manifold into a given open set, chosen measurably, that are
spread out over the manifold (`exists_legs`). They are glued from finitely many systems of paths
(`exists_moves`).

Archimedean step: T1 a compact space has a finite cover by balls
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- A measurable choice from a finite cover. -/
lemma exists_index {X : Type*} [MeasurableSpace X] {n : ℕ} {B : ℕ → Set X}
    (hB : ∀ i, MeasurableSet (B i)) (hcov : ∀ x, ∃ i, i < n ∧ x ∈ B i) :
    ∃ j : X → ℕ, Measurable j ∧ ∀ x, j x < n ∧ x ∈ B (j x) := by
  have h1 : ∀ x, ∃ i, x ∈ B i ∧ ∀ l < i, x ∉ B l := fun x => by
    obtain ⟨i, -, hi⟩ := hcov x
    obtain ⟨l, hl, hmin⟩ := Nat.lt_wfRel.wf.has_min {i | x ∈ B i} ⟨i, hi⟩
    exact ⟨l, hl, fun l' h h' => hmin l' h' h⟩
  choose j hj hmin using h1
  refine ⟨j, measurable_to_countable' fun i => ?_, fun x => ⟨?_, hj x⟩⟩
  · have h2 : j ⁻¹' {i} = B i \ ⋃ l ∈ Finset.range i, B l := by
      ext x
      simp only [mem_preimage, mem_singleton_iff, mem_diff, mem_iUnion, Finset.mem_range,
        exists_prop, not_exists, not_and]
      constructor
      · rintro rfl; exact ⟨hj x, hmin x⟩
      · rintro ⟨h3, h4⟩
        rcases lt_trichotomy (j x) i with h | h | h
        · exact absurd (hj x) (h4 _ h)
        · exact h
        · exact absurd h3 (hmin x _ h)
    rw [h2]
    exact (hB i).diff (Finset.measurableSet_biUnion _ fun l _ => hB l)
  · obtain ⟨i, hi, hx⟩ := hcov x
    by_contra h
    exact hmin x i (hi.trans_le (not_lt.1 h)) hx

lemma measurable_glue {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y] {j : X → ℕ}
    (hj : Measurable j) {F : ℕ → X → Y} {S : ℕ → Set X} (hS : ∀ i, MeasurableSet (S i))
    (hjS : ∀ x, x ∈ S (j x)) (hF : ∀ i, Measurable ((S i).restrict (F i))) :
    Measurable fun x => F (j x) x := fun A hA => by
  have h1 : (fun x => F (j x) x) ⁻¹' A = ⋃ i,
      j ⁻¹' {i} ∩ (Subtype.val '' ((S i).restrict (F i) ⁻¹' A)) := by
    ext x
    simp only [mem_preimage, mem_iUnion, mem_inter_iff, mem_singleton_iff, mem_image,
      Subtype.exists, restrict_apply]
    constructor
    · intro h; exact ⟨j x, rfl, x, hjS x, h, rfl⟩
    · rintro ⟨i, h2, y, hy, h3, rfl⟩; rw [h2]; exact h3
  rw [h1]
  exact MeasurableSet.iUnion fun i => (hj (measurableSet_singleton i)).inter
    ((MeasurableEmbedding.subtype_coe (hS i)).measurableSet_image.2 (hF i hA))

lemma exists_min_pos (n : ℕ) {δ : ℕ → ℝ} (h : ∀ i, 0 < δ i) : ∃ d > 0, ∀ i < n, d ≤ δ i := by
  induction n with
  | zero => exact ⟨1, one_pos, fun i hi => absurd hi (Nat.not_lt_zero i)⟩
  | succ n ih =>
    obtain ⟨d, hd, h1⟩ := ih
    refine ⟨min d (δ n), lt_min hd (h n), fun i hi => ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h2 | rfl
    · exact (min_le_left _ _).trans (h1 i h2)
    · exact min_le_right _ _

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma PiecewiseC1_congr {c c' : ℝ → M} (h : PiecewiseC1 I c 1)
    (he : ∀ t ∈ Icc (0 : ℝ) 1, c' t = c t) : PiecewiseC1 I c' 1 := by
  obtain ⟨S, hS⟩ := h
  exact ⟨S, fun s t hs hst ht hd => (hS s t hs hst ht hd).congr fun r hr =>
    he r ⟨hs.trans hr.1, hr.2.trans ht⟩⟩

lemma speed_congr (ℓ : Gauge I M) {c c' : ℝ → M} {C : ℝ}
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C)
    (he : ∀ t ∈ Icc (0 : ℝ) 1, c' t = c t) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c' t) (vel c' t) ≤ C := by
  have h3 : ∀ᵐ t : ℝ, t ∉ ({0, 1} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 (((countable_singleton 1).insert _).measure_zero _)
  filter_upwards [h, h3] with t g1 g3 ht
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at g3
  refine (gauge_vel_congr ℓ ?_).trans_le (g1 ht)
  filter_upwards [Icc_mem_nhds (lt_of_le_of_ne ht.1 (Ne.symm g3.1)) (lt_of_le_of_ne ht.2 g3.2)]
    with r hr using he r hr

end

variable {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} {P : Type*}

/-- The time, cut off to the unit interval. -/
def cut (t : ℝ) : ℝ := max 0 (min 1 t)

lemma cut_mem (t : ℝ) : cut t ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

lemma cut_eq {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : cut t = t := by
  rw [cut, min_eq_right ht.2, max_eq_right ht.1]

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
