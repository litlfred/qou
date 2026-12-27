import QOU.Transcendental.MathlibExt.KhesinClosed.Fill

/-!
# The linking number is additive: `exists_crossFun`

One step towards `link_fill_left`; see `LinkSums.lean`.

Archimedean step: T2 exists_crossFun
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]

/-- A number for every curve of the family `c`, additive over edges. -/
structure IsEdgeSum {J : Type*} (c : J → ℝ → M) (N : (ℝ → M) → ℝ) : Prop where
  const : ∀ P, N (fun _ => P) = 0
  join : ∀ i j l, c i 1 = c j 0 → c l = jn (c i) (c j) → N (c l) = N (c i) + N (c j)
  reverse : ∀ i j, c j = rev 1 (c i) → N (c j) = -N (c i)
  pieces : ∀ i (K : ℕ) (t : ℕ → ℝ), t 0 = 0 → t K = 1 → (∀ j, t j ∈ Icc (0 : ℝ) 1) →
    (∀ j < K, t j < t (j + 1)) → (∀ j < K, ∃ l, c l = piece (c i) (t j) (t (j + 1))) →
      N (c i) = ∑ j ∈ Finset.range K, N (piece (c i) (t j) (t (j + 1)))

section

variable (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
  (hμ : IsVolumeForm μ)

include hI hμ

/-- **The number of crossings with one disc.** -/
theorem exists_crossFun {a : ℝ → M} (ha : IsLoop I a) {J : Type*} [Finite J] {c : J → ℝ → M}
    (hc : ∀ j, PiecewiseC1 I (c j) 1) (hd : ∀ j, Apart a (c j)) :
    ∃ N : (ℝ → M) → ℝ, IsEdgeSum c N ∧ ∀ j, IsLoop I (c j) → ∀ n, Link μ a (c j) n →
      N (c j) = n := by
  obtain ⟨G, hG, hs, hX⟩ := exists_link_disc hI hμ ha hc hd
  have hex : ∀ e : ℝ → M, ∃ x : ℝ, (∀ X, MCross μ G e 1 X → x = mSum μ G e X) ∧
      ((∃ P, e = fun _ => P) → x = 0) := fun e => by
    by_cases h : ∃ X, MCross μ G e 1 X
    · obtain ⟨X, h⟩ := h
      refine ⟨mSum μ G e X, fun X' h' => by rw [h.unique h'], ?_⟩
      rintro ⟨P, rfl⟩
      have h1 : X = ∅ := h.unique (mcross_const μ (h.ends (Or.inl rfl)))
      rw [h1, mSum, Finset.sum_empty, Int.cast_zero]
    · exact ⟨0, fun X h' => absurd ⟨X, h'⟩ h, fun _ => rfl⟩
  choose N hN hN0 using hex
  choose X hX using hX
  have hval : ∀ j, N (c j) = mSum μ G (c j) (X j) := fun j => hN _ _ (hX j)
  refine ⟨N, ⟨fun P => hN0 _ ⟨P, rfl⟩, fun i j l h1 h2 => ?_, fun i j h => ?_,
    fun i K t t0 tK ht hlt hp => ?_⟩, fun j hj n hn => ?_⟩
  · have h3 := hX l
    rw [hval i, hval j, h2, hN _ _ (h2 ▸ h3), mSum_jn h1 (hX i) (hX j) (h2 ▸ h3), Int.cast_add]
  · have h3 := hX j
    rw [hval i, h, hN _ _ (h ▸ h3), mSum_rev (hX i) (h ▸ h3), Int.cast_neg]
  · have hpc : ∀ j < K, ∃ Y, MCross μ G (piece (c i) (t j) (t (j + 1))) 1 Y := fun j hj => by
      obtain ⟨l, hl⟩ := hp j hj
      exact ⟨X l, hl ▸ hX l⟩
    have hoff : ∀ j ≤ K, c i (t j) ∉ G '' Metric.closedBall 0 1 := fun j hj => by
      rcases Nat.eq_zero_or_pos j with rfl | hj0
      · rw [t0]; exact (hX i).ends (Or.inl rfl)
      · obtain ⟨Y, hY⟩ := hpc (j - 1) (by omega)
        have h1 := hY.ends (Or.inr rfl)
        rwa [piece_one, Nat.sub_add_cancel hj0] at h1
    have hXt : ∀ p ∈ X i, ∀ j ≤ K, p.2 ≠ t j := fun p hp j hj h => by
      have h1 := (hX i).inner p hp
      have h2 := ((hX i).mem p.1 (Metric.ball_subset_closedBall h1.1) p.2
        (Ioo_subset_Icc_self h1.2)).2 hp
      rw [h] at h2
      exact hoff j hj ⟨p.1, Metric.ball_subset_closedBall h1.1, h2⟩
    rw [hval i, mSum_pieces (hX i) t0 tK hlt hXt, Int.cast_sum]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hj' := Finset.mem_range.1 hj
    obtain ⟨Y, hY, sY⟩ := (hX i).piece (ht j).1 (hlt j hj') (ht (j + 1)).2
      (fun p hp => hXt p hp j hj'.le) fun p hp => hXt p hp (j + 1) hj'
    rw [hN _ _ hY, sY]
  · rw [hval j, Link.unique hI hμ hj hn ⟨hd j, G, X j, hG, hs, hX j, rfl⟩]

end

end MathlibExt.KhesinClosed
