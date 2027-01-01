import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords.VolumeCone

/-!
# Almost every chord from a point crosses a disc transversally: `IsDisc.mdiff`

One step towards `ae_chord`; see `GeneralChords.lean`.

Archimedean step: T2 IsDisc.mdiff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable (I) in
/-- A disc: continuous on the closed unit disc, `C¹` inside, and with a boundary curve that is
differentiable off a countable set. -/
structure IsDisc (G : ℂ → M) : Prop where
  cont : ContinuousOn G (Metric.closedBall 0 1)
  smooth : ContMDiffOn 𝓘(ℝ, ℂ) I 1 G (Metric.ball 0 1)
  bdry : ∃ C : Set ℝ, C.Countable ∧ ∀ s ∈ Icc (0 : ℝ) 1 \ C,
    MDifferentiableAt 𝓘(ℝ, ℝ) I (fun s => G (ring 0 1 s)) s

lemma IsDisc.mdiff {G : ℂ → M} (hG : IsDisc I G) {w : ℂ} (hw : w ∈ Metric.ball (0 : ℂ) 1) :
    MDifferentiableAt 𝓘(ℝ, ℂ) I G w :=
  (hG.smooth.contMDiffAt (Metric.isOpen_ball.mem_nhds hw)).mdifferentiableAt one_ne_zero

end MathlibExt.KhesinClosed
