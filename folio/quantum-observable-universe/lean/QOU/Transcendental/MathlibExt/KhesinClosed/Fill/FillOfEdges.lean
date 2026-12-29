import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums

/-!
# Filling a loop by small cells: `fill_of_edges`

One step towards `exists_cells`; see `Fill.lean`.

Archimedean step: T2 fill_of_edges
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

end MathlibExt.KhesinClosed
