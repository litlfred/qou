import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.ExistsChartRadius

/-!
# Pieces of a curve and their crossings

Points off two discs are dense (`dense_off_discs`). The crossings of a curve with a disc are
distributed over the pieces of a subdivision (`mSum_pieces`). In a compact manifold two near points
off the discs are joined by a short edge that crosses both discs transversally
(`exists_edges`).

Archimedean step: T2 exists_edges image of a disc is a null set of a chart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section edges

variable {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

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
