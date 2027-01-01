import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.CrossSignEq
import MathlibExt.CurvePieces.Joined
import MathlibExt.CurvePieces.Times

/-!
# The two ways to write the linking number: `mdiff_pl`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 mdiff_pl
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] {μ : ThreeForm I M}

lemma mdiff_pl {F : KhesinCorrected.E2 → M} (h : ContMDiffOn 𝓘(ℝ, KhesinCorrected.E2) I 1 F
    (Metric.ball 0 1)) {w : ℂ} (hw : w ∈ Metric.ball (0 : ℂ) 1) :
    MDifferentiableAt 𝓘(ℝ, KhesinCorrected.E2) I F (pl w) :=
  (h.contMDiffAt (Metric.isOpen_ball.mem_nhds (pl_mem_ball.2 hw))).mdifferentiableAt one_ne_zero

end

end MathlibExt.KhesinClosed
