import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges

/-!
# Pieces of a curve and their crossings

Points off two discs are dense (`dense_off_discs`). The crossings of a curve with a disc are
distributed over the pieces of a subdivision (`mSum_pieces`). In a compact manifold two near points
off the discs are joined by a short edge that crosses both discs transversally
(`exists_edges`).

Archimedean step: T2 the image of a disc is a null set of a chart
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section dense

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- Almost no point of a chart lies on a disc. -/
theorem ae_off_disc {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {G : ℂ → M}
    (hG : IsDisc I G) : ∀ᵐ m : R3, k.symm m ∉ G '' Metric.closedBall 0 1 := by
  obtain ⟨C, hC, hCd⟩ := hG.bdry
  let g : ℂ → R3 := fun z => k (G z)
  let O : Set ℂ := Metric.ball 0 1 ∩ G ⁻¹' k.source
  let S : Set ℝ := {s | s ∈ Icc (0 : ℝ) 1 ∧ G (ring 0 1 s) ∈ k.source}
  have h1 : volume {m | ∃ s ∈ S, ∃ l : ℝ, m = 0 + l • (g (ring 0 1 s) - 0)} = 0 :=
    volume_cone 0 (γ := fun s => g (ring 0 1 s)) hC fun s hs =>
      mdifferentiableAt_iff_differentiableAt.1
        ((hk.mdiff hs.1.2).comp s (hCd s ⟨hs.1.1, hs.2⟩))
  have h2 : volume (g '' O) = 0 :=
    volume_plane fun w hw => (mdifferentiableAt_iff_differentiableAt.1
      ((hk.mdiff hw.2).comp w (hG.mdiff hw.1))).differentiableWithinAt
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h1, measure_eq_zero_iff_ae_notMem.1 h2]
    with m n1 n2
  rintro ⟨w, hw, h⟩
  have h4 : G w ∈ k.source := by rw [h]; exact hk.symm_mem m
  have h5 : g w = m := by change k (G w) = m; rw [h, hk.right_inv]
  rcases (mem_closedBall_zero_iff.1 hw).lt_or_eq with h7 | h7
  · exact n2 ⟨w, ⟨mem_ball_zero_iff.2 h7, h4⟩, h5⟩
  · obtain ⟨s, hs, rfl⟩ := exists_ring h7
    exact n1 ⟨s, ⟨hs, h4⟩, 1, by rw [h5]; simp⟩

/-- The points off two discs. -/
def offDiscs (G G' : ℂ → M) : Set M :=
  {x | x ∉ G '' Metric.closedBall 0 1 ∧ x ∉ G' '' Metric.closedBall 0 1}

/-- **The points off two discs are dense.** -/
theorem dense_off_discs [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    {G G' : ℂ → M} (hG : IsDisc I G) (hG' : IsDisc I G') : Dense (offDiscs G G') := by
  intro x
  refine mem_closure_iff_nhds.2 fun O hO => ?_
  obtain ⟨k, hk, -, hkO⟩ := exists_smoothChart (hI x) hO
  obtain ⟨m, h1, h2⟩ := ((ae_off_disc hk hG).and (ae_off_disc hk hG')).exists
  exact ⟨k.symm m, hkO (hk.symm_mem m), h1, h2⟩

end dense

/-! ### Pieces -/

section pieces

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The piece of `b` between the times `u` and `v`, run through in unit time. -/
def piece {Y : Type*} (b : ℝ → Y) (u v s : ℝ) : Y := b (u + s * (v - u))

lemma piece_zero {Y : Type*} (b : ℝ → Y) (u v : ℝ) : piece b u v 0 = b u := by simp [piece]

lemma piece_one {Y : Type*} (b : ℝ → Y) (u v : ℝ) : piece b u v 1 = b v := by simp [piece]

lemma piece_mem {u v s : ℝ} (huv : u ≤ v) (hs : s ∈ Icc (0 : ℝ) 1) : u + s * (v - u) ∈ Icc u v :=
  ⟨by nlinarith [hs.1], by nlinarith [hs.2]⟩

lemma mdiff_piece {b : ℝ → M} {u v s : ℝ}
    (h : MDifferentiableAt 𝓘(ℝ, ℝ) I b (u + s * (v - u))) :
    MDifferentiableAt 𝓘(ℝ, ℝ) I (piece b u v) s ∧
      vel (I := I) (piece b u v) s = (v - u) • (vel (I := I) b (u + s * (v - u))) := by
  have h1 : HasDerivAt (fun s => u + s * (v - u)) (v - u) s := by
    simpa using ((hasDerivAt_id s).mul_const (v - u)).const_add u
  have h2 : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s => u + s * (v - u)) s :=
    mdifferentiableAt_iff_differentiableAt.2 h1.differentiableAt
  refine ⟨h.comp s h2, ?_⟩
  have h3 := mfderiv_comp s h h2
  have h4 := congrArg (fun T => T (1 : ℝ)) h3
  have h5 : mfderiv 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s => u + s * (v - u)) s (1 : ℝ) = v - u := by
    rw [mfderiv_eq_fderiv]; exact h1.deriv
  refine h4.trans ?_
  change mfderiv 𝓘(ℝ, ℝ) I b (u + s * (v - u))
    (mfderiv 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s => u + s * (v - u)) s (1 : ℝ)) = _
  rw [h5]
  have h6 := map_smul (mfderiv 𝓘(ℝ, ℝ) I b (u + s * (v - u))) (v - u) (1 : ℝ)
  have h7 : (v - u) • (1 : ℝ) = v - u := by simp
  rw [h7] at h6
  exact h6

lemma edgeSign_piece {μ : ThreeForm I M} {G : ℂ → M} {b : ℝ → M} {u v s : ℝ} (huv : u < v)
    (h : MDifferentiableAt 𝓘(ℝ, ℝ) I b (u + s * (v - u))) (w : ℂ) :
    edgeSign μ G (piece b u v) w s = edgeSign μ G b w (u + s * (v - u)) := by
  have h1 : ∀ (x : M) (p q r : KhesinCorrected.E3) (c : ℝ),
      triple μ x p q (c • r) = c * triple μ x p q r := fun x p q r c => by
    have h2 := (μ x : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ).map_update_smul ![p, q, r] 2 c r
    have h3 : ∀ z : KhesinCorrected.E3, Function.update ![p, q, r] 2 z = ![p, q, z] := fun z => by
      funext i; fin_cases i <;> rfl
    rw [h3, h3] at h2
    exact h2
  rw [edgeSign, (mdiff_piece h).2]
  refine (congrArg SignType.sign (h1 _ _ _ _ _)).trans ?_
  rw [sign_mul, sign_pos (sub_pos.2 huv), one_mul, edgeSign]

/-- The crossings of a piece. -/
theorem MCross.piece {μ : ThreeForm I M} {G : ℂ → M} {b : ℝ → M} {X : Finset (ℂ × ℝ)}
    (h : MCross μ G b 1 X) {u v : ℝ} (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1)
    (hu' : ∀ p ∈ X, p.2 ≠ u) (hv' : ∀ p ∈ X, p.2 ≠ v) :
    ∃ Y, MCross μ G (piece b u v) 1 Y ∧ mSum μ G (piece b u v) Y =
      ∑ p ∈ X with u < p.2 ∧ p.2 < v, (edgeSign μ G b p.1 p.2 : ℤ) := by
  have hvu : 0 < v - u := sub_pos.2 huv
  let f : ℂ × ℝ → ℂ × ℝ := fun p => (p.1, (p.2 - u) / (v - u))
  have hback : ∀ t, u + (t - u) / (v - u) * (v - u) = t := fun t => by
    rw [div_mul_cancel₀ _ hvu.ne']; ring
  have hf : Function.Injective f := fun p q hpq => by
    have h1 := congrArg Prod.fst hpq
    have h2 := congrArg Prod.snd hpq
    refine Prod.ext h1 ?_
    rw [← hback p.2, ← hback q.2]
    exact congrArg (fun r => u + r * (v - u)) h2
  let X' := X.filter fun p => u < p.2 ∧ p.2 < v
  have hX' : ∀ p ∈ X', p ∈ X ∧ u < p.2 ∧ p.2 < v := fun p hp => Finset.mem_filter.1 hp
  refine ⟨X'.map ⟨f, hf⟩, ⟨fun w hw t ht => ?_, fun p hp => ?_, fun p hp => ?_, fun p hp => ?_⟩, ?_⟩
  · have h1 := piece_mem huv.le ht
    have h2 := h.mem w hw (u + t * (v - u)) ⟨hu.trans h1.1, h1.2.trans hv⟩
    refine h2.trans ⟨fun h3 => ?_, fun h3 => ?_⟩
    · refine Finset.mem_map.2 ⟨_, Finset.mem_filter.2 ⟨h3, lt_of_le_of_ne h1.1 (hu' _ h3).symm,
        lt_of_le_of_ne h1.2 (hv' _ h3)⟩, ?_⟩
      refine Prod.ext rfl ?_
      change (u + t * (v - u) - u) / (v - u) = t
      field_simp; ring
    · obtain ⟨p, hp, h4⟩ := Finset.mem_map.1 h3
      have h5 : p.1 = w := congrArg Prod.fst h4
      have h6 : (p.2 - u) / (v - u) = t := congrArg Prod.snd h4
      have h7 : p = (w, u + t * (v - u)) := Prod.ext h5 (by rw [← h6, hback])
      exact h7 ▸ (hX' p hp).1
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_map.1 hp
    obtain ⟨h1, h2, h3⟩ := hX' q hq
    exact ⟨(h.inner q h1).1, div_pos (sub_pos.2 h2) hvu, (div_lt_one hvu).2 (by linarith)⟩
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_map.1 hp
    refine (mdiff_piece ?_).1
    change MDifferentiableAt 𝓘(ℝ, ℝ) I b (u + (q.2 - u) / (v - u) * (v - u))
    rw [hback]; exact h.diff q (hX' q hq).1
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_map.1 hp
    have h1 := h.diff q (hX' q hq).1
    rw [← hback q.2] at h1
    change edgeSign μ G (KhesinClosed.piece b u v) q.1 ((q.2 - u) / (v - u)) ≠ 0
    rw [edgeSign_piece huv h1, hback]
    exact h.sign q (hX' q hq).1
  · rw [mSum, Finset.sum_map]
    refine Finset.sum_congr rfl fun q hq => ?_
    have h1 := h.diff q (hX' q hq).1
    rw [← hback q.2] at h1
    change (edgeSign μ G (KhesinClosed.piece b u v) q.1 ((q.2 - u) / (v - u)) : ℤ) = _
    rw [edgeSign_piece huv h1, hback]

/-- **The crossings are distributed over the pieces.** -/
theorem mSum_pieces {μ : ThreeForm I M} {G : ℂ → M} {b : ℝ → M} {X : Finset (ℂ × ℝ)}
    (h : MCross μ G b 1 X) {K : ℕ} {t : ℕ → ℝ} (t0 : t 0 = 0) (tK : t K = 1)
    (hlt : ∀ j < K, t j < t (j + 1)) (hX : ∀ p ∈ X, ∀ j ≤ K, p.2 ≠ t j) :
    mSum μ G b X = ∑ j ∈ Finset.range K,
      ∑ p ∈ X with t j < p.2 ∧ p.2 < t (j + 1), (edgeSign μ G b p.1 p.2 : ℤ) := by
  have key : ∀ n ≤ K, 0 ≤ t n ∧ ∑ j ∈ Finset.range n,
      ∑ p ∈ X with t j < p.2 ∧ p.2 < t (j + 1), (edgeSign μ G b p.1 p.2 : ℤ) =
        ∑ p ∈ X with p.2 < t n, (edgeSign μ G b p.1 p.2 : ℤ) := fun n => by
    induction n with
    | zero =>
      refine fun _ => ⟨t0.ge, ?_⟩
      rw [Finset.range_zero, Finset.sum_empty, eq_comm, t0]
      refine Finset.sum_eq_zero fun p hp => ?_
      have h1 := Finset.mem_filter.1 hp
      exact absurd (h.inner p h1.1).2.1 (not_lt.2 h1.2.le)
    | succ n ih =>
      intro hn
      obtain ⟨h1, h2⟩ := ih (by omega)
      have h3 := hlt n (by omega)
      refine ⟨h1.trans h3.le, ?_⟩
      rw [Finset.sum_range_succ, h2]
      simp only [Finset.sum_filter]
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun p hp => ?_
      rcases lt_or_gt_of_ne (hX p hp n (by omega)) with h4 | h4
      · rw [if_pos h4, if_neg fun h5 => lt_asymm h5.1 h4, if_pos (h4.trans h3), add_zero]
      · rw [if_neg (not_lt.2 h4.le), zero_add]
        by_cases h5 : p.2 < t (n + 1)
        · rw [if_pos ⟨h4, h5⟩, if_pos h5]
        · rw [if_neg fun h6 => h5 h6.2, if_neg h5]
  rw [(key K le_rfl).2, tK, Finset.sum_filter, mSum]
  exact Finset.sum_congr rfl fun p hp => by rw [if_pos (h.inner p hp).2.2]

lemma mcross_const (μ : ThreeForm I M) {G : ℂ → M} {P : M}
    (hP : P ∉ G '' Metric.closedBall 0 1) : MCross μ G (fun _ => P) 1 ∅ :=
  ⟨fun w hw _ _ => ⟨fun h => absurd ⟨w, hw, h⟩ hP, fun h => absurd h (Finset.notMem_empty _)⟩,
    fun _ h => absurd h (Finset.notMem_empty _), fun _ h => absurd h (Finset.notMem_empty _),
    fun _ h => absurd h (Finset.notMem_empty _)⟩

end pieces

/-! ### Short edges -/

section edges

variable {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- Small balls lie in small charts. -/
theorem exists_chart_radius (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {ε : ℝ}
    (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ x : M, ∃ k : OpenPartialHomeomorph M R3, SmoothChart I k ∧
      Metric.ball x δ ⊆ k.source ∧ k.source ⊆ Metric.ball x ε := by
  have h1 : ∀ x : M, ∃ k : OpenPartialHomeomorph M R3, SmoothChart I k ∧ x ∈ k.source ∧
      k.source ⊆ Metric.ball x (ε / 2) := fun x =>
    exists_smoothChart (hI x) (Metric.ball_mem_nhds x (by linarith))
  choose k hk hx hs using h1
  obtain ⟨δ, hδ, h2⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := M))
    (fun x => (k x).open_source) fun x _ => mem_iUnion.2 ⟨x, hx x⟩
  refine ⟨δ, hδ, fun x => ?_⟩
  obtain ⟨y, hy⟩ := h2 x (mem_univ x)
  refine ⟨k y, hk y, hy, fun z hz => ?_⟩
  have h3 := hs y hz
  have h4 := hs y (hy (Metric.mem_ball_self hδ))
  rw [Metric.mem_ball] at h3 h4 ⊢
  rw [dist_comm] at h4
  linarith [dist_triangle z y x]

/-- **Short edges between near points, transversal to two discs.** -/
theorem exists_edges (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
    (hμ : IsVolumeForm μ) {G G' : ℂ → M} (hG : IsDisc I G) (hG' : IsDisc I G') {ε : ℝ}
    (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ P ∈ offDiscs G G', ∀ Q ∈ offDiscs G G', dist P Q < δ →
      ∃ (e : ℝ → M) (X X' : Finset (ℂ × ℝ)), e 0 = P ∧ e 1 = Q ∧ MReg I 1 e ∧
        (∀ t ∈ Icc (0 : ℝ) 1, dist (e t) P < ε) ∧ MCross μ G e 1 X ∧ MCross μ G' e 1 X' ∧
          (P = Q → e = fun _ => P) := by
  obtain ⟨δ, hδ, h⟩ := exists_chart_radius (I := I) (M := M) hI hε
  refine ⟨δ, hδ, fun P hP Q hQ hd => ?_⟩
  by_cases hPQ : P = Q
  · subst hPQ
    exact ⟨fun _ => P, ∅, ∅, rfl, rfl, mreg_const 1 P, fun _ _ => by rwa [dist_self],
      mcross_const μ hP.1, mcross_const μ hP.2, fun _ => rfl⟩
  obtain ⟨k, hk, h1, h2⟩ := h P
  have hPk : P ∈ k.source := h1 (Metric.mem_ball_self hδ)
  have hQk : Q ∈ k.source := h1 (by rwa [Metric.mem_ball, dist_comm])
  have eP := k.left_inv hPk
  have eQ := k.left_inv hQk
  obtain ⟨m, ⟨X, hX⟩, X', hX'⟩ := ((ae_mcross_bent (p := k P) (q := k Q) hI hμ hk hG
    (by rw [eP]; exact hP.1) (by rw [eQ]; exact hQ.1)).and
      (ae_mcross_bent (p := k P) (q := k Q) hI hμ hk hG' (by rw [eP]; exact hP.2)
        (by rw [eQ]; exact hQ.2))).exists
  exact ⟨fun t => k.symm (bent (k P) m (k Q) t), X, X',
    by beta_reduce; rw [bent_zero, eP], by beta_reduce; rw [bent_one, eQ],
    mreg_of_chart hk (reg_bent _ _ _ _),
    fun t _ => h2 (hk.symm_mem _), hX, hX', fun h => absurd h hPQ⟩

end edges

end MathlibExt.KhesinClosed
