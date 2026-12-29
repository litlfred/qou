import QOU.Transcendental.MathlibExt.KhesinClosed.Fill.ExistsAvoidingEdges

/-!
# Filling a loop by small cells

`IsFill`: finitely many small cells fill the loop `b`. A number that is attached to curves, vanishes
for constant curves and adds up over the pieces of `b`, is for `b` the sum over the boundaries of
the cells. A contractible loop has a filling whose edges come from a given system of short edges
(`fill_of_edges`); the number of cells is the same for near loops. Every loop has a filling whose
edges avoid finitely many given curves (`exists_cells`).

Archimedean step: T2 exists_cells cone over a curve is a null set of `ℝ³`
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
