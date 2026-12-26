import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums

/-!
# Filling a loop by small cells

`IsFill`: finitely many small cells fill the loop `b`. A number that is attached to curves, vanishes
for constant curves and adds up over the pieces of `b`, is for `b` the sum over the boundaries of
the cells. A contractible loop has a filling whose edges come from a given system of short edges
(`fill_of_edges`); the number of cells is the same for near loops. Every loop has a filling whose
edges avoid finitely many given curves (`exists_cells`).

Archimedean step: T2 a cone over a curve is a null set of `ℝ³`
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

variable (I) in
/-- A subdivision `t` of `[0, 1]` and cells with the edges `e q 0`, `e q 1`, `e q 2`, `e q 3`, of
size `ε`, that fill the loop `b`. -/
structure IsFill (b : ℝ → M) (ε : ℝ) (K : ℕ) (t : ℕ → ℝ) {ι : Type} [Fintype ι]
    (e : ι → Fin 4 → ℝ → M) : Prop where
  t0 : t 0 = 0
  tK : t K = 1
  mem : ∀ j, t j ∈ Icc (0 : ℝ) 1
  lt : ∀ j < K, t j < t (j + 1)
  pieces : ∀ j < K, ∃ q, e q 0 = piece b (t j) (t (j + 1))
  ends : ∀ q, CellEnds (e q 0) (e q 1) (e q 2) (e q 3)
  smooth : ∀ q i, PiecewiseC1 I (e q i) 1
  small : ∀ q, ∃ x, ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, dist (e q i s) x < ε
  sum : ∀ N : (ℝ → M) → ℝ, (∀ P, N (fun _ => P) = 0) →
    N b = ∑ j ∈ Finset.range K, N (piece b (t j) (t (j + 1))) →
      N b = ∑ q, (N (e q 0) + N (e q 1) - N (e q 2) - N (e q 3))

/-- **Filling by edges of a given system.** -/
theorem fill_of_edges {T : Set M} (hT : Dense T) {δ ε : ℝ} (hδ : 0 < δ) {E : M → M → ℝ → M}
    (hE : ∀ P ∈ T, ∀ Q ∈ T, dist P Q < δ → E P Q 0 = P ∧ E P Q 1 = Q ∧ PiecewiseC1 I (E P Q) 1 ∧
      ∀ s ∈ Icc (0 : ℝ) 1, dist (E P Q s) P < ε) (hself : ∀ P ∈ T, E P P = fun _ => P)
    {Φ : ℝ × ℝ → M} (hΦ : ContinuousOn Φ (Icc 0 1 ×ˢ Icc 0 1))
    (hp : ∀ τ ∈ Icc (0 : ℝ) 1, Φ (τ, 1) = Φ (τ, 0)) {c : M}
    (hc : ∀ t ∈ Icc (0 : ℝ) 1, Φ (1, t) = c) :
    ∃ (N : ℕ) (ρ : ℝ), 0 < ρ ∧ ∀ b : ℝ → M, IsLoop I b →
      (∀ t ∈ Icc (0 : ℝ) 1, dist (b t) (Φ (0, t)) ≤ δ / 6) → ∀ (K : ℕ) (t : ℕ → ℝ), t 0 = 0 →
      t K = 1 → (∀ j, t j ∈ Icc (0 : ℝ) 1) →
      (∀ j < K, t j < t (j + 1) ∧ dist (t (j + 1)) (t j) < ρ) → (∀ j, b (t j) ∈ T) →
      (∀ j < K, ∀ s ∈ Icc (0 : ℝ) 1, dist (piece b (t j) (t (j + 1)) s) (b (t j)) < min ε δ) →
      ∃ e : Fin K ⊕ Fin N × Fin K → Fin 4 → ℝ → M, IsFill I b (2 * ε) K t e ∧
        ∀ q i, (∃ P ∈ T, ∃ Q ∈ T, dist P Q < δ ∧ e q i = E P Q) ∨ (∃ P ∈ T, e q i = fun _ => P) ∨
          ∃ j < K, e q i = piece b (t j) (t (j + 1)) := by
  obtain ⟨N, ρ, hρ, h⟩ := sum_loop_eq hT hδ hΦ hp hc
  refine ⟨N, ρ, hρ, fun b hb hbΦ K t t0 tK ht hstep hbT hps => ?_⟩
  obtain ⟨P, hP, P0, hd, hsum⟩ := h b hbΦ hb.closed K t t0 tK ht (fun j hj => (hstep j hj).2) hbT
  have hone : ∀ j < K, dist (b (t j)) (b (t (j + 1))) < δ := fun j hj => by
    have h1 := hps j hj 1 ⟨zero_le_one, le_rfl⟩
    rw [piece_one, dist_comm] at h1
    exact h1.trans_le (min_le_right _ _)
  let e : Fin K ⊕ Fin N × Fin K → Fin 4 → ℝ → M := fun q => match q with
    | Sum.inl j => ![piece b (t j) (t (j + 1)), fun _ => b (t (j + 1)),
        E (b (t j)) (b (t (j + 1))), fun _ => b (t j)]
    | Sum.inr (i, j) => ![E (P i j) (P i (j + 1)), E (P i (j + 1)) (P (i + 1) (j + 1)),
        E (P (i + 1) j) (P (i + 1) (j + 1)), E (P i j) (P (i + 1) j)]
  have hεP : ∀ j < K, 0 < ε := fun j hj => by
    have h1 := hps j hj 0 ⟨le_rfl, zero_le_one⟩
    exact dist_nonneg.trans_lt (h1.trans_le (min_le_left _ _))
  refine ⟨e, ⟨t0, tK, ht, fun j hj => (hstep j hj).1, fun j hj => ⟨Sum.inl ⟨j, hj⟩, rfl⟩,
    ?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro (⟨j, hj⟩ | ⟨⟨i, hi⟩, ⟨j, hj⟩⟩)
    · obtain ⟨a1, a2, -⟩ := hE _ (hbT j) _ (hbT (j + 1)) (hone j hj)
      exact ⟨piece_one _ _ _, a2.symm, a1, (piece_zero b (t j) (t (j + 1))).symm⟩
    · obtain ⟨d1, d2, d3, d4⟩ := hd i hi j hj
      obtain ⟨a1, b1, -⟩ := hE _ (hP _ _) _ (hP _ _) d1
      obtain ⟨a2, b2, -⟩ := hE _ (hP _ _) _ (hP _ _) d2
      obtain ⟨a3, b3, -⟩ := hE _ (hP _ _) _ (hP _ _) d3
      obtain ⟨a4, b4, -⟩ := hE _ (hP _ _) _ (hP _ _) d4
      exact ⟨b1.trans a2.symm, b2.trans b4.symm, a4.trans b3.symm, a3.trans a1.symm⟩
  · rintro (⟨j, hj⟩ | ⟨⟨i, hi⟩, ⟨j, hj⟩⟩) l
    · obtain ⟨-, -, a3, -⟩ := hE _ (hbT j) _ (hbT (j + 1)) (hone j hj)
      fin_cases l
      · exact piecewiseC1_piece hb.piecewise (ht j).1 (hstep j hj).1 (ht (j + 1)).2
      · exact piecewiseC1_const _
      · exact a3
      · exact piecewiseC1_const _
    · obtain ⟨d1, d2, d3, d4⟩ := hd i hi j hj
      fin_cases l
      · exact (hE _ (hP _ _) _ (hP _ _) d1).2.2.1
      · exact (hE _ (hP _ _) _ (hP _ _) d2).2.2.1
      · exact (hE _ (hP _ _) _ (hP _ _) d4).2.2.1
      · exact (hE _ (hP _ _) _ (hP _ _) d3).2.2.1
  · rintro (⟨j, hj⟩ | ⟨⟨i, hi⟩, ⟨j, hj⟩⟩)
    · obtain ⟨-, -, -, a4⟩ := hE _ (hbT j) _ (hbT (j + 1)) (hone j hj)
      have h0 := hεP j hj
      refine ⟨b (t j), fun l s hs => ?_⟩
      fin_cases l
      · exact ((hps j hj s hs).trans_le (min_le_left _ _)).trans (by linarith)
      · have h1 := (hps j hj 1 ⟨zero_le_one, le_rfl⟩).trans_le (min_le_left _ _)
        rw [piece_one] at h1
        exact h1.trans (by linarith)
      · exact (a4 s hs).trans (by linarith)
      · change dist (b (t j)) (b (t j)) < 2 * ε
        rw [dist_self]; linarith
    · obtain ⟨d1, d2, d3, d4⟩ := hd i hi j hj
      have h0 := hεP j hj
      obtain ⟨-, b1, -, a1⟩ := hE _ (hP _ _) _ (hP _ _) d1
      obtain ⟨-, -, -, a2⟩ := hE _ (hP _ _) _ (hP _ _) d2
      obtain ⟨-, b3, -, a3⟩ := hE _ (hP _ _) _ (hP _ _) d3
      obtain ⟨-, -, -, a4⟩ := hE _ (hP _ _) _ (hP _ _) d4
      have e1 := a1 1 ⟨zero_le_one, le_rfl⟩
      have e3 := a3 1 ⟨zero_le_one, le_rfl⟩
      rw [b1] at e1
      rw [b3] at e3
      refine ⟨P i j, fun l s hs => ?_⟩
      fin_cases l
      · exact (a1 s hs).trans (by linarith)
      · exact (dist_triangle (E (P i (j + 1)) (P (i + 1) (j + 1)) s) (P i (j + 1))
          (P i j)).trans_lt (by linarith [a2 s hs])
      · exact (dist_triangle (E (P (i + 1) j) (P (i + 1) (j + 1)) s) (P (i + 1) j)
          (P i j)).trans_lt (by linarith [a4 s hs])
      · exact (a3 s hs).trans (by linarith)
  · intro N₁ hN hNb
    have h1 := hsum (fun P Q => N₁ (E P Q)) fun P hP => by
      beta_reduce; rw [hself P hP]; exact hN P
    rw [Fintype.sum_sum_type, Fintype.sum_prod_type]
    have h2 : ∑ q : Fin K, (N₁ (e (Sum.inl q) 0) + N₁ (e (Sum.inl q) 1) - N₁ (e (Sum.inl q) 2) -
        N₁ (e (Sum.inl q) 3)) = ∑ j ∈ Finset.range K, (N₁ (piece b (t j) (t (j + 1))) -
          N₁ (E (b (t j)) (b (t (j + 1))))) := by
      rw [← Fin.sum_univ_eq_sum_range (fun j => N₁ (piece b (t j) (t (j + 1))) -
          N₁ (E (b (t j)) (b (t (j + 1)))))]
      refine Finset.sum_congr rfl fun j _ => ?_
      change N₁ (piece b (t j) (t (j + 1))) + N₁ (fun _ => b (t (j + 1))) -
        N₁ (E (b (t j)) (b (t (j + 1)))) - N₁ (fun _ => b (t j)) = _
      rw [hN, hN, add_zero, sub_zero]
    have h3 : ∑ i : Fin N, ∑ j : Fin K, (N₁ (e (Sum.inr (i, j)) 0) + N₁ (e (Sum.inr (i, j)) 1) -
        N₁ (e (Sum.inr (i, j)) 2) - N₁ (e (Sum.inr (i, j)) 3)) =
          ∑ j ∈ Finset.range K, N₁ (E (b (t j)) (b (t (j + 1)))) := by
      rw [h1, ← Fin.sum_univ_eq_sum_range (fun i => ∑ j ∈ Finset.range K,
        (N₁ (E (P i j) (P i (j + 1))) + N₁ (E (P i (j + 1)) (P (i + 1) (j + 1))) -
          N₁ (E (P (i + 1) j) (P (i + 1) (j + 1))) - N₁ (E (P i j) (P (i + 1) j))))]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [← Fin.sum_univ_eq_sum_range (fun j => N₁ (E (P i j) (P i (j + 1))) +
        N₁ (E (P i (j + 1)) (P (i + 1) (j + 1))) - N₁ (E (P (i + 1) j) (P (i + 1) (j + 1))) -
          N₁ (E (P i j) (P (i + 1) j)))]
      rfl
    rw [h2, h3, Finset.sum_sub_distrib, sub_add_cancel]
    exact hNb
  · rintro (⟨j, hj⟩ | ⟨⟨i, hi⟩, ⟨j, hj⟩⟩) l
    · fin_cases l
      · exact Or.inr (Or.inr ⟨j, hj, rfl⟩)
      · exact Or.inr (Or.inl ⟨_, hbT (j + 1), rfl⟩)
      · exact Or.inl ⟨_, hbT j, _, hbT (j + 1), hone j hj, rfl⟩
      · exact Or.inr (Or.inl ⟨_, hbT j, rfl⟩)
    · obtain ⟨d1, d2, d3, d4⟩ := hd i hi j hj
      fin_cases l
      · exact Or.inl ⟨_, hP _ _, _, hP _ _, d1, rfl⟩
      · exact Or.inl ⟨_, hP _ _, _, hP _ _, d2, rfl⟩
      · exact Or.inl ⟨_, hP _ _, _, hP _ _, d4, rfl⟩
      · exact Or.inl ⟨_, hP _ _, _, hP _ _, d3, rfl⟩

/-! ### Edges that avoid given curves -/

lemma piecewiseC1_bent {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (p m q : R3) :
    PiecewiseC1 I (fun t => k.symm (bent p m q t)) 1 := by
  refine ⟨{1 / 2}, fun s t _ hst _ hd => ?_⟩
  have h1 : t ≤ 1 / 2 ∨ 1 / 2 ≤ s := by
    by_contra h
    rw [not_or, not_le, not_le] at h
    exact disjoint_left.1 hd ⟨h.2, h.1⟩ (by simp)
  refine hk.smooth_symm.comp_contMDiffOn (contMDiffOn_iff_contDiffOn.2 ?_)
  rcases h1 with h1 | h1
  · have h2 : ContDiff ℝ 1 fun t : ℝ => p + (2 * t) • (m - p) := by fun_prop
    exact h2.contDiffOn.congr fun r hr => bent_of_le (hr.2.trans h1)
  · have h2 : ContDiff ℝ 1 fun t : ℝ => q + (2 - 2 * t) • (m - q) := by fun_prop
    exact h2.contDiffOn.congr fun r hr => bent_of_ge (h1.trans hr.1)

/-- Almost every edge from `p` to `q` avoids a curve that misses the end points. -/
lemma ae_avoid {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {c : ℝ → M}
    (hc : PiecewiseC1 I c 1) {p q : R3} (hp : ∀ t ∈ Icc (0 : ℝ) 1, c t ≠ k.symm p)
    (hq : ∀ t ∈ Icc (0 : ℝ) 1, c t ≠ k.symm q) :
    ∀ᵐ m : R3, ∀ s, ∀ t ∈ Icc (0 : ℝ) 1, k.symm (bent p m q s) ≠ c t := by
  obtain ⟨C, hC, hCd⟩ := exists_countable_mdiff hc
  let S : Set ℝ := {t | t ∈ Icc (0 : ℝ) 1 ∧ c t ∈ k.source}
  have h1 : ∀ p : R3, volume {m | ∃ t ∈ S, ∃ l : ℝ, m = p + l • (k (c t) - p)} = 0 := fun p =>
    volume_cone p (γ := fun t => k (c t)) hC fun t ht => mdifferentiableAt_iff_differentiableAt.1
      ((hk.mdiff ht.1.2).comp t (hCd t ⟨ht.1.1, ht.2⟩))
  have key : ∀ (p m : R3), (∀ t ∈ Icc (0 : ℝ) 1, c t ≠ k.symm p) →
      m ∉ {m | ∃ t ∈ S, ∃ l : ℝ, m = p + l • (k (c t) - p)} → ∀ r : ℝ, ∀ t ∈ Icc (0 : ℝ) 1,
        k.symm (p + r • (m - p)) ≠ c t := fun p m hp hm r t ht h => by
    have h2 : c t ∈ k.source := by rw [← h]; exact hk.symm_mem _
    have h3 : k (c t) = p + r • (m - p) := by rw [← h, hk.right_inv]
    have hr : r ≠ 0 := by
      rintro rfl
      rw [zero_smul, add_zero] at h
      exact hp t ht h.symm
    exact hm ⟨t, ⟨ht, h2⟩, r⁻¹, by rw [h3, add_sub_cancel_left, inv_smul_smul₀ hr,
      add_sub_cancel]⟩
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 (h1 p), measure_eq_zero_iff_ae_notMem.1 (h1 q)]
    with m m1 m2 s t ht
  rcases le_total s (1 / 2) with hs | hs
  · rw [bent_of_le hs]; exact key p m hp m1 _ t ht
  · rw [bent_of_ge hs]; exact key q m hq m2 _ t ht

/-- The points off finitely many curves. -/
def offCurves {J : Type*} (c : J → ℝ → M) : Set M := {x | ∀ j, ∀ t ∈ Icc (0 : ℝ) 1, x ≠ c j t}

section

variable [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  {J : Type*} [Finite J] {c : J → ℝ → M} (hc : ∀ j, PiecewiseC1 I (c j) 1)

include hI hc

lemma dense_offCurves : Dense (offCurves c) := by
  intro x
  refine mem_closure_iff_nhds.2 fun O hO => ?_
  obtain ⟨k, hk, -, hkO⟩ := exists_smoothChart (hI x) hO
  have h1 : ∀ j, ∀ᵐ m : R3, ∀ t ∈ Icc (0 : ℝ) 1, k.symm m ≠ c j t := fun j => by
    obtain ⟨C, hC, hCd⟩ := exists_countable_mdiff (hc j)
    have h2 := volume_cone 0 (γ := fun t => k (c j t))
      (S := {t | t ∈ Icc (0 : ℝ) 1 ∧ c j t ∈ k.source}) hC fun t ht =>
        mdifferentiableAt_iff_differentiableAt.1
          ((hk.mdiff ht.1.2).comp t (hCd t ⟨ht.1.1, ht.2⟩))
    filter_upwards [measure_eq_zero_iff_ae_notMem.1 h2] with m hm t ht h
    refine hm ⟨t, ⟨ht, by rw [← h]; exact hk.symm_mem m⟩, 1, ?_⟩
    rw [← h, hk.right_inv]; simp
  obtain ⟨m, hm⟩ := (ae_all_iff.2 h1).exists
  exact ⟨k.symm m, hkO (hk.symm_mem m), hm⟩

variable [CompactSpace M]

/-- **Short edges that avoid finitely many curves.** -/
theorem exists_avoiding_edges {ε : ℝ} (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∃ E : M → M → ℝ → M,
    ∀ P ∈ offCurves c, (E P P = fun _ => P) ∧ ∀ Q ∈ offCurves c, dist P Q < δ →
      (E P Q 0 = P ∧ E P Q 1 = Q ∧ PiecewiseC1 I (E P Q) 1 ∧
        ∀ s ∈ Icc (0 : ℝ) 1, dist (E P Q s) P < ε) ∧ ∀ j, Apart (E P Q) (c j) := by
  obtain ⟨δ, hδ, h⟩ := exists_chart_radius (I := I) (M := M) hI hε
  have key : ∀ P Q : M, ∃ e : ℝ → M, (P = Q → e = fun _ => P) ∧ (P ∈ offCurves c →
      Q ∈ offCurves c → dist P Q < δ → (e 0 = P ∧ e 1 = Q ∧ PiecewiseC1 I e 1 ∧
        ∀ s ∈ Icc (0 : ℝ) 1, dist (e s) P < ε) ∧ ∀ j, Apart e (c j)) := fun P Q => by
    by_cases hPQ : P = Q
    · subst hPQ
      exact ⟨fun _ => P, fun _ => rfl, fun hP _ _ => ⟨⟨rfl, rfl, piecewiseC1_const P,
        fun _ _ => by rwa [dist_self]⟩, fun j s _ t ht => hP j t ht⟩⟩
    by_cases hh : P ∈ offCurves c ∧ Q ∈ offCurves c ∧ dist P Q < δ
    swap
    · exact ⟨fun _ => P, fun _ => rfl, fun h1 h2 h3 => absurd ⟨h1, h2, h3⟩ hh⟩
    obtain ⟨hP, hQ, hd⟩ := hh
    obtain ⟨k, hk, h1, h2⟩ := h P
    have eP := k.left_inv (h1 (Metric.mem_ball_self hδ))
    have eQ := k.left_inv (h1 (by rwa [Metric.mem_ball, dist_comm] : Q ∈ Metric.ball P δ))
    obtain ⟨m, hm⟩ := (ae_all_iff.2 fun j => ae_avoid (p := k P) (q := k Q) hk (hc j)
      (fun t ht h => hP j t ht (by rw [h, eP])) fun t ht h => hQ j t ht (by rw [h, eQ])).exists
    refine ⟨fun t => k.symm (bent (k P) m (k Q) t), fun h => absurd h hPQ, fun _ _ _ =>
      ⟨⟨by beta_reduce; rw [bent_zero, eP], by beta_reduce; rw [bent_one, eQ],
        piecewiseC1_bent hk _ _ _, fun s _ => h2 (hk.symm_mem _)⟩, fun j s _ t ht => hm j s t ht⟩⟩
  choose E hE1 hE2 using key
  exact ⟨δ, hδ, E, fun P hP => ⟨hE1 P P rfl, fun Q hQ hd => hE2 P Q hP hQ hd⟩⟩

/-- **Every loop has a filling by small cells whose edges avoid finitely many given curves.** -/
theorem exists_cells [SimplyConnectedSpace M] {b : ℝ → M} (hb : IsLoop I b)
    (hbc : ∀ j, Apart b (c j)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (ι : Type) (_ : Fintype ι) (K : ℕ) (t : ℕ → ℝ) (e : ι → Fin 4 → ℝ → M),
      IsFill I b ε K t e ∧ ∀ q i j, Apart (e q i) (c j) := by
  obtain ⟨δ, hδ, E, hE⟩ := exists_avoiding_edges hI hc (show 0 < ε / 2 by linarith)
  have hbcont := continuousOn_of_piecewise hb.piecewise
  obtain ⟨Φ, hΦ, Φb, Φp, Φc⟩ := exists_contraction hbcont hb.closed
  obtain ⟨N, ρ, hρ, h⟩ := fill_of_edges (I := I) (dense_offCurves hI hc) hδ
    (fun P hP Q hQ hd => ((hE P hP).2 Q hQ hd).1) (fun P hP => (hE P hP).1) hΦ.continuousOn
    (fun τ _ => Φp τ) fun t _ => Φc t
  obtain ⟨ρ', hρ', hunif⟩ := Metric.uniformContinuousOn_iff.1
    (isCompact_Icc.uniformContinuousOn_of_continuous hbcont) (min (ε / 2) δ)
    (lt_min (by linarith) hδ)
  obtain ⟨K, t, t0, tK, ht, hstep, -⟩ := exists_subdivision (Z := ∅) finite_empty
    (notMem_empty _) (notMem_empty _) (lt_min hρ hρ')
  have hbT : ∀ s ∈ Icc (0 : ℝ) 1, b s ∈ offCurves c := fun s hs j r hr => hbc j s hs r hr
  obtain ⟨e, he, hee⟩ := h b hb (fun t ht => by rw [Φb t ht, dist_self]; linarith) K t t0 tK ht
    (fun j hj => ⟨(hstep j hj).1, (hstep j hj).2.trans_le (min_le_left _ _)⟩)
    (fun j => hbT _ (ht j)) fun j hj s hs => by
      have h1 := piece_mem (hstep j hj).1.le hs
      have h2 := (hstep j hj).2.trans_le (min_le_right _ _)
      rw [Real.dist_eq, abs_of_pos (sub_pos.2 (hstep j hj).1)] at h2
      refine hunif _ ⟨(ht j).1.trans h1.1, h1.2.trans (ht (j + 1)).2⟩ _ (ht j) ?_
      rw [Real.dist_eq, abs_of_nonneg (by linarith [h1.1])]
      linarith [h1.2]
  rw [show 2 * (ε / 2) = ε by ring] at he
  refine ⟨_, inferInstance, K, t, e, he, fun q i j => ?_⟩
  rcases hee q i with ⟨P, hP, Q, hQ, hd, h1⟩ | ⟨P, hP, h1⟩ | ⟨l, hl, h1⟩
  · rw [h1]; exact ((hE P hP).2 Q hQ hd).2 j
  · rw [h1]; exact fun s _ t ht => hP j t ht
  · rw [h1]
    refine fun s hs r hr => hbc j _ ?_ r hr
    have h2 := piece_mem (hstep l hl).1.le hs
    exact ⟨(ht l).1.trans h2.1, h2.2.trans (ht (l + 1)).2⟩

end

end MathlibExt.KhesinClosed
