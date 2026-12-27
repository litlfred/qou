import QOU.Transcendental.MathlibExt.KhesinClosed.DiscExists
import QOU.Transcendental.MathlibExt.KhesinClosed.PerturbDisc
import MathlibExt.CurvePieces.Times

/-!
# Piecewise `C¹` curves as finitely many edges: `exists_interval_cover`

One step towards `exists_crossing_disc`; see `PiecewiseCurves.lean`.

Archimedean step: T1 exists_interval_cover
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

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

end MathlibExt.KhesinClosed
