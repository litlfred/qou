import QOU.Transcendental.MathlibExt.KhesinClosed.Fill.DenseOffCurves

/-!
# Filling a loop by small cells: `exists_avoiding_edges`

One step towards `exists_cells`; see `Fill.lean`.

Archimedean step: T2 exists_avoiding_edges
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

section

variable [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  {J : Type*} [Finite J] {c : J → ℝ → M} (hc : ∀ j, PiecewiseC1 I (c j) 1)
include hI hc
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

end

end MathlibExt.KhesinClosed
