import QOU.Transcendental.MathlibExt.KhesinClosed.DiscExists
import QOU.Transcendental.MathlibExt.KhesinClosed.PerturbDisc

/-!
# Piecewise `C¹` curves as finitely many edges

A piecewise `C¹` curve is differentiable off a finite set (`exists_countable_mdiff`), its pieces are
regular in every chart (`preg_of_piecewise`), and it is covered by finitely many edges, each `C¹` in
a chart (`exists_edge_cover`). So a disc whose boundary misses finitely many such curves can be
moved so that it crosses all of them transversally (`exists_crossing_disc`).

Archimedean step: T1 compactness of the unit interval
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- Around each time there are two short intervals without break points. -/
lemma exists_gap (S : Finset ℝ) (t : ℝ) {ε₀ : ℝ} (hε₀ : 0 < ε₀) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ ε₀ ∧ ∀ s, |s - t| < ε → s ≠ t → s ∉ S := by
  have h1 : ((S.erase t : Finset ℝ) : Set ℝ)ᶜ ∈ 𝓝 t :=
    (S.erase t).finite_toSet.isClosed.isOpen_compl.mem_nhds (by simp)
  obtain ⟨ε, hε, h2⟩ := Metric.mem_nhds_iff.1 h1
  refine ⟨min ε ε₀, lt_min hε hε₀, min_le_right _ _, fun s hs hst hsS => ?_⟩
  exact h2 (Metric.mem_ball.2 (hs.trans_le (min_le_left _ _)))
    (Finset.mem_coe.2 (Finset.mem_erase.2 ⟨hst, hsS⟩))

/-- A property of closed intervals spreads from short intervals without break points to `[0, 1]`:
finitely many intervals with the property cover `[0, 1]`. -/
theorem exists_interval_cover {b : ℝ → M} (hb : PiecewiseC1 I b 1) {P : ℝ → ℝ → Prop}
    (hP : ∀ t ∈ Icc (0 : ℝ) 1, ∃ ε₀ > 0, ∀ u v, 0 ≤ u → u < v → v ≤ 1 → |u - t| ≤ ε₀ →
      |v - t| ≤ ε₀ → ContMDiffOn 𝓘(ℝ, ℝ) I 1 b (Icc u v) → P u v) :
    ∃ F : Set (ℝ × ℝ), F.Finite ∧ (∀ p ∈ F, 0 ≤ p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 1 ∧ P p.1 p.2) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, ∃ p ∈ F, t ∈ Icc p.1 p.2 := by
  obtain ⟨S, hS⟩ := hb
  refine isCompact_Icc.induction_on (p := fun T => ∃ F : Set (ℝ × ℝ), F.Finite ∧
    (∀ p ∈ F, 0 ≤ p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 1 ∧ P p.1 p.2) ∧ ∀ t ∈ T, ∃ p ∈ F, t ∈ Icc p.1 p.2)
    ?_ ?_ ?_ ?_
  · exact ⟨∅, finite_empty, fun _ h => absurd h (notMem_empty _),
      fun _ h => absurd h (notMem_empty _)⟩
  · rintro T T' hT ⟨F, h1, h2, h3⟩
    exact ⟨F, h1, h2, fun t ht => h3 t (hT ht)⟩
  · rintro T T' ⟨F, h1, h2, h3⟩ ⟨F', h1', h2', h3'⟩
    refine ⟨F ∪ F', h1.union h1', fun p hp => hp.elim (h2 p) (h2' p), fun t ht => ?_⟩
    rcases ht with ht | ht
    · obtain ⟨p, hp, h⟩ := h3 t ht
      exact ⟨p, Or.inl hp, h⟩
    · obtain ⟨p, hp, h⟩ := h3' t ht
      exact ⟨p, Or.inr hp, h⟩
  intro t ht
  obtain ⟨ε₀, hε₀, h⟩ := hP t ht
  obtain ⟨ε, hε, hεε, hgap⟩ := exists_gap S t hε₀
  have hl : 0 < t → 0 ≤ max 0 (t - ε / 2) ∧ max 0 (t - ε / 2) < t ∧ t ≤ 1 ∧
      P (max 0 (t - ε / 2)) t := fun h0 => by
    have a1 : max 0 (t - ε / 2) < t := max_lt h0 (by linarith)
    have a2 : t - ε / 2 ≤ max 0 (t - ε / 2) := le_max_right _ _
    refine ⟨le_max_left _ _, a1, ht.2, h _ _ (le_max_left _ _) a1 ht.2 ?_ ?_
      (hS _ _ (le_max_left _ _) a1 ht.2 (disjoint_left.2 fun s hs => hgap s ?_ hs.2.ne))⟩
    · rw [abs_sub_comm, abs_of_nonneg (by linarith)]; linarith
    · rw [sub_self, abs_zero]; exact hε₀.le
    · rw [abs_sub_comm, abs_of_pos (by linarith [hs.2])]; linarith [hs.1]
  have hr : t < 1 → 0 ≤ t ∧ t < min 1 (t + ε / 2) ∧ min 1 (t + ε / 2) ≤ 1 ∧
      P t (min 1 (t + ε / 2)) := fun h0 => by
    have a1 : t < min 1 (t + ε / 2) := lt_min h0 (by linarith)
    have a2 : min 1 (t + ε / 2) ≤ t + ε / 2 := min_le_right _ _
    refine ⟨ht.1, a1, min_le_left _ _, h _ _ ht.1 a1 (min_le_left _ _) ?_ ?_
      (hS _ _ ht.1 a1 (min_le_left _ _) (disjoint_left.2 fun s hs => hgap s ?_ hs.1.ne'))⟩
    · rw [sub_self, abs_zero]; exact hε₀.le
    · rw [abs_of_nonneg (by linarith)]; linarith
    · rw [abs_of_pos (by linarith [hs.1])]; linarith [hs.2]
  have hnh : Icc (t - ε / 2) (t + ε / 2) ∩ Icc 0 1 ∈ 𝓝[Icc 0 1] t :=
    inter_mem (nhdsWithin_le_nhds (Icc_mem_nhds (by linarith) (by linarith))) self_mem_nhdsWithin
  refine ⟨_, hnh, {p | (0 < t ∧ p = (max 0 (t - ε / 2), t)) ∨
    (t < 1 ∧ p = (t, min 1 (t + ε / 2)))}, ?_, ?_, ?_⟩
  · refine ((finite_singleton (max 0 (t - ε / 2), t)).union
      (finite_singleton (t, min 1 (t + ε / 2)))).subset ?_
    rintro p (⟨-, rfl⟩ | ⟨-, rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr rfl
  · rintro p (⟨h0, rfl⟩ | ⟨h0, rfl⟩)
    · exact hl h0
    · exact hr h0
  · rintro s ⟨hs, hs'⟩
    rcases lt_trichotomy s t with h1 | rfl | h1
    · exact ⟨_, Or.inl ⟨hs'.1.trans_lt h1, rfl⟩, max_le hs'.1 hs.1, h1.le⟩
    · rcases hs'.1.lt_or_eq with h0 | h0
      · exact ⟨_, Or.inl ⟨h0, rfl⟩, max_le hs'.1 hs.1, le_rfl⟩
      · exact ⟨_, Or.inr ⟨by rw [← h0]; exact one_pos, rfl⟩, le_rfl, le_min hs'.2 hs.2⟩
    · exact ⟨_, Or.inr ⟨h1.trans_le hs'.2, rfl⟩, h1.le, le_min hs'.2 hs.2⟩

lemma continuousOn_of_piecewise {b : ℝ → M} (hb : PiecewiseC1 I b 1) :
    ContinuousOn b (Icc 0 1) := by
  obtain ⟨F, hF, hF1, hF2⟩ := exists_interval_cover hb (P := fun u v => ContinuousOn b (Icc u v))
    fun t _ => ⟨1, one_pos, fun u v _ _ _ _ _ h => h.continuousOn⟩
  have h1 : ContinuousOn b (⋃ p ∈ F, Icc p.1 p.2) := by
    haveI := hF.to_subtype
    rw [biUnion_eq_iUnion]
    exact (locallyFinite_of_finite _).continuousOn_iUnion (fun _ => isClosed_Icc)
      fun p => (hF1 p p.2).2.2.2
  exact h1.mono fun t ht => by
    obtain ⟨p, hp, h⟩ := hF2 t ht
    exact mem_iUnion₂.2 ⟨p, hp, h⟩

/-- A piecewise `C¹` curve is differentiable off a countable set. -/
lemma exists_countable_mdiff {b : ℝ → M} (hb : PiecewiseC1 I b 1) :
    ∃ C : Set ℝ, C.Countable ∧ ∀ s ∈ Icc (0 : ℝ) 1 \ C, MDifferentiableAt 𝓘(ℝ, ℝ) I b s := by
  obtain ⟨F, hF, hF1, hF2⟩ := exists_interval_cover hb
    (P := fun u v => ContMDiffOn 𝓘(ℝ, ℝ) I 1 b (Icc u v))
    fun t _ => ⟨1, one_pos, fun u v _ _ _ _ _ h => h⟩
  refine ⟨Prod.fst '' F ∪ Prod.snd '' F, ((hF.image _).union (hF.image _)).countable,
    fun s ⟨hs, hsC⟩ => ?_⟩
  obtain ⟨p, hp, h⟩ := hF2 s hs
  rw [mem_union, not_or] at hsC
  have h1 : p.1 < s := lt_of_le_of_ne h.1 fun h => hsC.1 ⟨p, hp, h⟩
  have h2 : s < p.2 := lt_of_le_of_ne h.2 fun h => hsC.2 ⟨p, hp, h.symm⟩
  exact ((hF1 p hp).2.2.2.contMDiffAt (Icc_mem_nhds h1 h2)).mdifferentiableAt le_rfl

/-- In a chart, a `C¹` piece is `C¹`. -/
lemma contDiffOn_chart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {b : ℝ → M}
    {J : Set ℝ} (hb : ContMDiffOn 𝓘(ℝ, ℝ) I 1 b J) (hs : ∀ t ∈ J, b t ∈ k.source) :
    ContDiffOn ℝ 1 (fun t => k (b t)) J :=
  contMDiffOn_iff_contDiffOn.1 (hk.smooth.comp hb hs)

/-- **The pieces of a piecewise `C¹` curve are regular in every chart.** -/
theorem preg_of_piecewise {b : ℝ → M} (hb : PiecewiseC1 I b 1) : PReg I b := by
  intro u v hu huv hv k hk hs
  have hvu : 0 < v - u := sub_pos.2 huv
  have hbc := continuousOn_of_piecewise hb
  have hs' : ∀ r ∈ Icc u v, b r ∈ k.source := fun r hr => by
    have h1 := hs ((r - u) / (v - u)) ⟨div_nonneg (by linarith [hr.1]) hvu.le,
      (div_le_one hvu).2 (by linarith [hr.2])⟩
    have h2 : u + (r - u) / (v - u) * (v - u) = r := by rw [div_mul_cancel₀ _ hvu.ne']; ring
    change b (u + (r - u) / (v - u) * (v - u)) ∈ k.source at h1
    rwa [h2] at h1
  -- a bound for the derivative on `(u, v)`
  obtain ⟨F, hF, hF1, hF2⟩ := exists_interval_cover hb (P := fun x y => ∃ B : ℝ,
      ∀ r ∈ Ioo x y, r ∈ Ioo u v → DifferentiableAt ℝ (fun t => k (b t)) r ∧
        ‖deriv (fun t => k (b t)) r‖ ≤ B) fun t _ => ⟨1, one_pos, fun x y _ _ _ _ _ h => by
    have h1 : ContDiffOn ℝ 1 (fun t => k (b t)) (Icc x y ∩ Icc u v) :=
      contDiffOn_chart hk (h.mono inter_subset_left) fun r hr => hs' r hr.2
    rw [Icc_inter_Icc] at h1
    rcases lt_or_ge (max x u) (min y v) with hlt | hge
    · obtain ⟨B, hB⟩ := isCompact_Icc.exists_bound_of_continuousOn
        (h1.continuousOn_derivWithin (uniqueDiffOn_Icc hlt) le_rfl)
      refine ⟨B, fun r hr hr' => ?_⟩
      have h2 : r ∈ Ioo (max x u) (min y v) := ⟨max_lt hr.1 hr'.1, lt_min hr.2 hr'.2⟩
      have h3 := Icc_mem_nhds h2.1 h2.2
      refine ⟨(h1.contDiffAt h3).differentiableAt le_rfl, ?_⟩
      rw [← derivWithin_of_mem_nhds h3]
      exact hB r (Ioo_subset_Icc_self h2)
    · exact ⟨0, fun r hr hr' => absurd ((max_lt hr.1 hr'.1).trans (lt_min hr.2 hr'.2))
        (not_lt.2 hge)⟩⟩
  have hB : ∃ B : ℝ, ∀ p ∈ F, ∀ r ∈ Ioo p.1 p.2, r ∈ Ioo u v →
      DifferentiableAt ℝ (fun t => k (b t)) r ∧ ‖deriv (fun t => k (b t)) r‖ ≤ B := by
    have h1 : ∀ p ∈ F, ∃ B : ℝ, ∀ r ∈ Ioo p.1 p.2, r ∈ Ioo u v →
      DifferentiableAt ℝ (fun t => k (b t)) r ∧ ‖deriv (fun t => k (b t)) r‖ ≤ B :=
      fun p hp => (hF1 p hp).2.2.2
    choose! B hB using h1
    obtain ⟨B', hB'⟩ := (hF.image B).bddAbove
    exact ⟨B', fun p hp r hr hr' => ⟨(hB p hp r hr hr').1,
      (hB p hp r hr hr').2.trans (hB' ⟨p, hp, rfl⟩)⟩⟩
  obtain ⟨B, hB⟩ := hB
  let C : Set ℝ := Prod.fst '' F ∪ Prod.snd '' F
  have hC : C.Countable := ((hF.image _).union (hF.image _)).countable
  have hinj : Function.Injective fun s : ℝ => u + s * (v - u) := fun s s' h => by
    have : s * (v - u) = s' * (v - u) := by simpa using h
    exact mul_right_cancel₀ hvu.ne' this
  refine ⟨?_, _, hC.preimage hinj, |v - u| * B, fun s hsC => ?_⟩
  · refine k.continuousOn.comp (hbc.comp (by fun_prop) fun s hs => ?_) hs
    have h1 := piece_mem huv.le hs
    exact ⟨hu.trans h1.1, h1.2.trans hv⟩
  · obtain ⟨hs1, hs2⟩ := hsC
    have h1 : u + s * (v - u) ∈ Ioo u v := ⟨by nlinarith [hs1.1], by nlinarith [hs1.2]⟩
    obtain ⟨p, hp, h2⟩ := hF2 (u + s * (v - u)) ⟨hu.trans h1.1.le, h1.2.le.trans hv⟩
    have hs2' : u + s * (v - u) ∉ C := hs2
    rw [mem_union, not_or] at hs2'
    have h3 : p.1 < u + s * (v - u) := lt_of_le_of_ne h2.1 fun h => hs2'.1 ⟨p, hp, h⟩
    have h4 : u + s * (v - u) < p.2 := lt_of_le_of_ne h2.2 fun h => hs2'.2 ⟨p, hp, h.symm⟩
    obtain ⟨h5, h6⟩ := hB p hp _ ⟨h3, h4⟩ h1
    have h7 : HasDerivAt (fun s => u + s * (v - u)) (v - u) s := by
      simpa using ((hasDerivAt_id s).mul_const (v - u)).const_add u
    have h8 := h5.hasDerivAt.scomp s h7
    refine ⟨h8.differentiableAt, ?_⟩
    have h9 : deriv (fun s => k (piece b u v s)) s =
        (v - u) • deriv (fun t => k (b t)) (u + s * (v - u)) := h8.deriv
    rw [h9, norm_smul, Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left h6 (abs_nonneg _)

section edges

variable [IsManifold I ∞ M]

/-- **A piecewise `C¹` curve is covered by finitely many edges.** -/
theorem exists_edge_cover (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {b : ℝ → M}
    (hb : PiecewiseC1 I b 1) : ∃ F : Set (ℝ × ℝ), F.Finite ∧ (∀ p ∈ F, 0 ≤ p.1 ∧ p.1 < p.2 ∧
      p.2 ≤ 1 ∧ ∃ k : OpenPartialHomeomorph M R3, SmoothChart I k ∧
        (∀ t ∈ Icc p.1 p.2, b t ∈ k.source) ∧ ContDiffOn ℝ 1 (fun t => k (b t)) (Icc p.1 p.2)) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, ∃ p ∈ F, t ∈ Icc p.1 p.2 := by
  have hbc := continuousOn_of_piecewise hb
  refine exists_interval_cover hb (P := fun u v => ∃ k : OpenPartialHomeomorph M R3,
    SmoothChart I k ∧ (∀ t ∈ Icc u v, b t ∈ k.source) ∧
      ContDiffOn ℝ 1 (fun t => k (b t)) (Icc u v)) fun t ht => ?_
  obtain ⟨k, hk, hx, -⟩ := exists_smoothChart (hI (b t)) univ_mem
  obtain ⟨ε, hε, h1⟩ := Metric.mem_nhdsWithin_iff.1
    ((hbc t ht).preimage_mem_nhdsWithin (k.open_source.mem_nhds hx))
  refine ⟨ε / 2, by linarith, fun u v hu _ hv h2 h3 h4 => ?_⟩
  have h5 : ∀ r ∈ Icc u v, b r ∈ k.source := fun r hr => h1 ⟨by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have a1 := (abs_le.1 h2).1
    have a2 := (abs_le.1 h3).2
    exact ⟨by linarith [hr.1], by linarith [hr.2]⟩, hu.trans hr.1, hr.2.trans hv⟩
  exact ⟨k, hk, h5, contDiffOn_chart hk h4 h5⟩

variable [T2Space M]

/-- **A disc that crosses finitely many curves transversally**, with a given boundary. -/
theorem exists_crossing_disc (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    {μ : ThreeForm I M} (hμ : IsVolumeForm μ) {G : ℂ → M} (hG : IsDisc I G) {J : Type*} [Finite J]
    {b : J → ℝ → M} (hb : ∀ j, PiecewiseC1 I (b j) 1)
    (hd : ∀ j, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) ≠ b j t) :
    ∃ G', IsDisc I G' ∧ (∀ s, G' (ring 0 1 s) = G (ring 0 1 s)) ∧
      ∀ j, ∃ X, MCross μ G' (b j) 1 X := by
  choose F hF hF1 hF2 using fun j => exists_edge_cover hI (hb j)
  haveI : ∀ j, Finite (F j) := fun j => (hF j).to_subtype
  let ι := Σ j, F j
  choose k hk hks hkc using fun i : ι => (hF1 i.1 i.2 i.2.2).2.2.2
  let u : ι → ℝ := fun i => i.2.1.1
  let v : ι → ℝ := fun i => i.2.1.2
  have huv : ∀ i, 0 ≤ u i ∧ u i < v i ∧ v i ≤ 1 := fun i =>
    ⟨(hF1 i.1 i.2 i.2.2).1, (hF1 i.1 i.2 i.2.2).2.1, (hF1 i.1 i.2 i.2.2).2.2.1⟩
  let γ : ι → ℝ → R3 := fun i t => k i (piece (b i.1) (u i) (v i) t)
  have hγ : ∀ i, ContDiffOn ℝ 1 (γ i) (Icc 0 1) := fun i => by
    have h1 : ContDiff ℝ 1 fun s : ℝ => u i + s * (v i - u i) := by fun_prop
    exact (hkc i).comp h1.contDiffOn fun s hs => piece_mem (huv i).2.1.le hs
  have hγs : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, (k i).symm (γ i t) = piece (b i.1) (u i) (v i) t :=
    fun i t ht => (k i).left_inv (hks i _ (piece_mem (huv i).2.1.le ht))
  have hbd : ∀ i, ∀ w ∈ Metric.closedBall (0 : ℂ) 1, w ∉ Metric.ball (0 : ℂ) 1 →
      ∀ t ∈ Icc (0 : ℝ) 1, G w ≠ (k i).symm (γ i t) := fun i w hw hwb t ht => by
    have h1 : ‖w‖ = 1 := le_antisymm (mem_closedBall_zero_iff.1 hw)
      (not_lt.1 fun h => hwb (mem_ball_zero_iff.2 h))
    obtain ⟨s, hs, rfl⟩ := exists_ring h1
    rw [hγs i t ht]
    have h2 := piece_mem (huv i).2.1.le ht
    exact hd i.1 s hs _ ⟨(huv i).1.trans h2.1, h2.2.trans (huv i).2.2⟩
  obtain ⟨G', h1, h2, h3⟩ := exists_crosses_all hG hk hγ hbd
  have h4 : ∀ s, G' (ring 0 1 s) = G (ring 0 1 s) := fun s => h2 _ fun h => by
    have h6 := norm_ring_sub (z := 0) zero_le_one s
    rw [sub_zero] at h6
    exact (mem_ball_zero_iff.1 h).ne h6
  refine ⟨G', h1, h4, fun j => exists_mcross hI hμ h1.cont (fun w hw => h1.mdiff hw)
    (continuousOn_of_piecewise (hb j)) fun w hw t ht hwt => ?_⟩
  have hwb : w ∈ Metric.ball (0 : ℂ) 1 := by
    by_contra hwb
    have h5 : ‖w‖ = 1 := le_antisymm (mem_closedBall_zero_iff.1 hw)
      (not_lt.1 fun h => hwb (mem_ball_zero_iff.2 h))
    obtain ⟨s, hs, rfl⟩ := exists_ring h5
    rw [h4] at hwt
    exact hd j s hs t ht hwt
  obtain ⟨p, hp, htp⟩ := hF2 j t ht
  let i : ι := ⟨j, p, hp⟩
  have hvu : 0 < v i - u i := sub_pos.2 (huv i).2.1
  have htp' : t ∈ Icc (u i) (v i) := htp
  let r := (t - u i) / (v i - u i)
  have hr : u i + r * (v i - u i) = t := by
    simp only [r]; rw [div_mul_cancel₀ _ hvu.ne']; ring
  have hrI : r ∈ Icc (0 : ℝ) 1 := ⟨div_nonneg (by linarith [htp'.1]) hvu.le,
    (div_le_one hvu).2 (by linarith [htp'.2])⟩
  have hpr : piece (b i.1) (u i) (v i) r = b j t := by
    change b j (u i + r * (v i - u i)) = b j t
    rw [hr]
  obtain ⟨hr', hdet⟩ := h3 i w hw r hrI (by rw [hγs i r hrI, hpr]; exact hwt)
  have ht' : t ∈ Ioo (u i) (v i) := by
    rw [← hr]
    exact ⟨by nlinarith [hr'.1], by nlinarith [hr'.2]⟩
  have hnh := Icc_mem_nhds ht'.1 ht'.2
  have hbs : b j t ∈ (k i).source := hks i t htp'
  have hcd : DifferentiableAt ℝ (fun t => k i (b j t)) t :=
    ((hkc i).contDiffAt hnh).differentiableAt le_rfl
  have hbm : MDifferentiableAt 𝓘(ℝ, ℝ) I (b j) t := by
    have h5 : MDifferentiableAt 𝓘(ℝ, ℝ) I (fun s => (k i).symm (k i (b j s))) t :=
      ((hk i).mdiff_symm _).comp t (mdifferentiableAt_iff_differentiableAt.2 hcd)
    refine h5.congr_of_eventuallyEq ?_
    filter_upwards [hnh] with s hs using ((k i).left_inv (hks i s hs)).symm
  refine ⟨hwb, ⟨(huv i).1.trans_lt ht'.1, ht'.2.trans_le (huv i).2.2⟩, hbm, ?_⟩
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign (hk i) hμ
  rw [edgeSign_eq (hk i) hσ (h1.mdiff hwb) hbm hwt (by rw [hwt]; exact hbs), chartSign]
  refine mul_ne_zero (sign_ne_zero.2 fun h0 => hdet ?_) hσ0
  have h6 : derivWithin (γ i) (Icc 0 1) r = (v i - u i) • deriv (fun t => k i (b j t)) t := by
    rw [derivWithin_of_mem_nhds (Icc_mem_nhds hr'.1 hr'.2)]
    have h7 : HasDerivAt (fun s => u i + s * (v i - u i)) (v i - u i) r := by
      simpa using ((hasDerivAt_id r).mul_const (v i - u i)).const_add (u i)
    have h8 : HasDerivAt (fun t => k i (b j t)) (deriv (fun t => k i (b j t)) t)
        (u i + r * (v i - u i)) := by rw [hr]; exact hcd.hasDerivAt
    exact (h8.scomp r h7).deriv
  rw [h6]
  have h9 : ∀ (p q w : R3) (c : ℝ), det3 p q (c • w) = c * det3 p q w := fun p q w c => by
    simp only [det3_expand, Pi.smul_apply, smul_eq_mul]; ring
  rw [h9, h0, mul_zero]

end edges

end MathlibExt.KhesinClosed
