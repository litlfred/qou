import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.MCrossEnds

/-!
# Crossing numbers and winding numbers add up over edges: `mSum_jn`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 mSum_jn
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section cross

variable {μ : ThreeForm I M} {G : ℂ → M} {e e' : ℝ → M} {X X' Y : Finset (ℂ × ℝ)}

/-- Crossings of joined curves. -/
theorem mSum_jn (he : e 1 = e' 0) (h : MCross μ G e 1 X) (h' : MCross μ G e' 1 X')
    (hY : MCross μ G (jn e e') 1 Y) :
    mSum μ G (jn e e') Y = mSum μ G e X + mSum μ G e' X' := by
  have hhalf : ∀ p ∈ Y, p.2 ≠ 1 / 2 := fun p hp h1 => by
    have h2 := (hY.mem p.1 (Metric.ball_subset_closedBall (hY.inner p hp).1) p.2
      (Ioo_subset_Icc_self (hY.inner p hp).2)).2 hp
    rw [h1, jn_left _ _ le_rfl, show (2 : ℝ) * (1 / 2) = 1 by norm_num] at h2
    exact h.ends (Or.inr rfl) ⟨p.1, Metric.ball_subset_closedBall (hY.inner p hp).1, h2⟩
  have h0 : ∀ p ∈ Y, p.2 ≠ 0 := fun p hp => (hY.inner p hp).2.1.ne'
  have h1 : ∀ p ∈ Y, p.2 ≠ 1 := fun p hp => (hY.inner p hp).2.2.ne
  obtain ⟨Z, hZ, sZ⟩ := hY.piece le_rfl (show (0 : ℝ) < 1 / 2 by norm_num) (by norm_num) h0 hhalf
  obtain ⟨Z', hZ', sZ'⟩ := hY.piece (show (0 : ℝ) ≤ 1 / 2 by norm_num)
    (show (1 / 2 : ℝ) < 1 by norm_num) le_rfl hhalf h1
  obtain ⟨c1, c2⟩ := h.congr (e' := piece (jn e e') 0 (1 / 2)) fun t ht => by
    rw [piece, jn_left _ _ (by linarith [ht.2])]; exact congrArg e (by ring)
  obtain ⟨c1', c2'⟩ := h'.congr (e' := piece (jn e e') (1 / 2) 1) fun t ht => by
    rw [piece, jn_right he (by linarith [ht.1])]; exact congrArg e' (by ring)
  rw [hZ.unique c1, c2] at sZ
  rw [hZ'.unique c1', c2'] at sZ'
  rw [sZ, sZ', ← Finset.sum_union (Finset.disjoint_filter.2 fun p _ h2 h3 =>
    lt_asymm h2.2 h3.1), mSum]
  refine Finset.sum_congr ?_ fun _ _ => rfl
  ext p
  simp only [Finset.mem_union, Finset.mem_filter]
  refine ⟨fun hp => ?_, fun hp => hp.elim (fun h => h.1) fun h => h.1⟩
  rcases lt_or_gt_of_ne (hhalf p hp) with h2 | h2
  · exact Or.inl ⟨hp, (hY.inner p hp).2.1, h2⟩
  · exact Or.inr ⟨hp, h2, (hY.inner p hp).2.2⟩

end cross

end MathlibExt.KhesinClosed
