import QOU.Transcendental.MathlibExt.KhesinClosed.Wind

/-!
# Two loops joined by a ladder

If the loops `b` and `b'` are joined by rungs at finitely many times, then the linking numbers of a
loop `a` with `b` and with `b'` differ by the sum of the linking numbers with the cells of the ladder
(`ladder_sum`).

Archimedean step: T1 the angle along a curve
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]

/-- The four edges of the cell `j` of a ladder. -/
noncomputable def ladder {Y : Type*} (b b' : ℝ → Y) (t : ℕ → ℝ) (r : ℕ → ℝ → Y) (j : ℕ) :
    Fin 4 → ℝ → Y :=
  ![piece b (t j) (t (j + 1)), r (j + 1), piece b' (t j) (t (j + 1)), r j]

omit [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [SimplyConnectedSpace M] in
lemma ladder_ends {b b' : ℝ → M} {t : ℕ → ℝ} {r : ℕ → ℝ → M} {j : ℕ}
    (h0 : r j 0 = b (t j)) (h1 : r j 1 = b' (t j)) (h0' : r (j + 1) 0 = b (t (j + 1)))
    (h1' : r (j + 1) 1 = b' (t (j + 1))) : CellEnds (ladder b b' t r j 0) (ladder b b' t r j 1)
      (ladder b b' t r j 2) (ladder b b' t r j 3) :=
  ⟨(piece_one _ _ _).trans h0'.symm, h1'.trans (piece_one _ _ _).symm,
    (piece_zero _ _ _).trans h1.symm, h0.trans (piece_zero _ _ _).symm⟩

/-- **The linking numbers of two loops that are joined by a ladder.** -/
theorem ladder_sum (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
    (hμ : IsVolumeForm μ) {a b b' : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) (hb' : IsLoop I b')
    {K : ℕ} {t : ℕ → ℝ} (t0 : t 0 = 0) (tK : t K = 1) (ht : ∀ j, t j ∈ Icc (0 : ℝ) 1)
    (hlt : ∀ j < K, t j < t (j + 1)) {r : ℕ → ℝ → M} (hr : ∀ j ≤ K, PiecewiseC1 I (r j) 1)
    (hrK : r K = r 0) (r0 : ∀ j ≤ K, r j 0 = b (t j)) (r1 : ∀ j ≤ K, r j 1 = b' (t j))
    (hab : Apart a b) (hab' : Apart a b') (har : ∀ j ≤ K, Apart a (r j)) {n n' : ℤ}
    (hn : Link μ a b n) (hn' : Link μ a b' n') {l : Fin K → ℤ}
    (hl : ∀ j : Fin K, Link μ a (bdry (ladder b b' t r j 0) (ladder b b' t r j 1)
      (ladder b b' t r j 2) (ladder b b' t r j 3)) (l j)) : n = n' + ∑ j, l j := by
  let c : Bool ⊕ Fin (K + 1) → ℝ → M := Sum.elim (fun i => cond i b b') fun j => r j
  obtain ⟨N, hN⟩ := exists_wind (c := c) hI hμ ha
    (by
      rintro ((_ | _) | j)
      exacts [hb'.piecewise, hb.piecewise, hr _ (Nat.lt_succ_iff.1 j.2)])
    (by
      rintro ((_ | _) | j)
      exacts [hab', hab, har _ (Nat.lt_succ_iff.1 j.2)])
  set S := ⋃ j, c j '' Icc 0 1
  have hS : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, c i s ∈ S := fun i s hs => mem_iUnion.2 ⟨i, s, hs, rfl⟩
  have Sb : InS S b := ⟨continuousOn_of_piecewise hb.piecewise, hS (Sum.inl true)⟩
  have Sb' : InS S b' := ⟨continuousOn_of_piecewise hb'.piecewise, hS (Sum.inl false)⟩
  have Sr : ∀ j ≤ K, InS S (r j) := fun j hj =>
    ⟨continuousOn_of_piecewise (hr j hj), hS (Sum.inr ⟨j, Nat.lt_succ_iff.2 hj⟩)⟩
  have h1 : ∀ j : Fin K, (l j : ℝ) = N (piece b (t j) (t (j + 1))) -
      N (piece b' (t j) (t (j + 1))) + (N (r (j + 1)) - N (r j)) := fun j => by
    have hj := j.2
    have hc := ladder_ends (r0 _ hj.le) (r1 _ hj.le) (r0 _ hj) (r1 _ hj)
    have e0 := Sb.piece (ht j).1 (hlt j hj).le (ht (j + 1)).2
    have e2 := Sb'.piece (ht j).1 (hlt j hj).le (ht (j + 1)).2
    have h2 : IsLoop I (bdry (ladder b b' t r j 0) (ladder b b' t r j 1) (ladder b b' t r j 2)
        (ladder b b' t r j 3)) := isLoop_bdry hc
      (piecewiseC1_piece hb.piecewise (ht j).1 (hlt j hj) (ht (j + 1)).2) (hr _ hj)
      (piecewiseC1_piece hb'.piecewise (ht j).1 (hlt j hj) (ht (j + 1)).2) (hr _ hj.le)
    obtain ⟨j1, j2⟩ := bdry_joints hc
    have h3 := hN.link _ h2 ((e0.jn (Sr _ hj) hc.h₁).jn (e2.rev.jn (Sr _ hj.le).rev j1) j2) _ (hl j)
    rw [hN.bdry hc e0 (Sr _ hj) e2 (Sr _ hj.le)] at h3
    rw [← h3]
    change N (piece b _ _) + N (r _) - N (piece b' _ _) - N (r _) = _
    ring
  have h2 : (n : ℝ) = n' + ∑ j, (l j : ℝ) := by
    rw [← hN.link b hb Sb n hn, ← hN.link b' hb' Sb' n' hn', hN.pieces b Sb K t t0 tK ht hlt,
      hN.pieces b' Sb' K t t0 tK ht hlt, Finset.sum_congr rfl fun j _ => h1 j,
      Finset.sum_add_distrib, Finset.sum_sub_distrib,
      Fin.sum_univ_eq_sum_range (fun j => N (piece b (t j) (t (j + 1)))),
      Fin.sum_univ_eq_sum_range (fun j => N (piece b' (t j) (t (j + 1)))),
      Fin.sum_univ_eq_sum_range (fun j => N (r (j + 1)) - N (r j)),
      Finset.sum_range_sub (fun j => N (r j)), hrK]
    ring
  exact_mod_cast h2

end MathlibExt.KhesinClosed
