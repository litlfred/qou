import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges

/-!
# Pieces of a curve and their crossings: `ae_off_disc`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 ae_off_disc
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

end dense

end MathlibExt.KhesinClosed
